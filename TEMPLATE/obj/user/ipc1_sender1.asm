
obj/user/ipc1_sender1:     file format elf32-i386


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
  800031:	e8 1e 01 00 00       	call   800154 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
 */
#include <inc/lib.h>
extern volatile bool printStats;

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	81 ec 88 01 00 00    	sub    $0x188,%esp
	printStats = 0;
  800041:	c7 05 00 30 80 00 00 	movl   $0x0,0x803000
  800048:	00 00 00 

	int ret;
	//Env ID
	int envID = myEnv->env_id;
  80004b:	a1 20 30 80 00       	mov    0x803020,%eax
  800050:	8b 00                	mov    (%eax),%eax
  800052:	89 45 f4             	mov    %eax,-0xc(%ebp)
	char myID[NAMELEN];
	ltostr(envID, myID);
  800055:	83 ec 08             	sub    $0x8,%esp
  800058:	8d 45 ac             	lea    -0x54(%ebp),%eax
  80005b:	50                   	push   %eax
  80005c:	ff 75 f4             	pushl  -0xc(%ebp)
  80005f:	e8 68 12 00 00       	call   8012cc <ltostr>
  800064:	83 c4 10             	add    $0x10,%esp

	//Receive the receiverID from the master program
	struct Message msg1;
	msg1.receiverID = envID;
  800067:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80006a:	89 85 1d ff ff ff    	mov    %eax,-0xe3(%ebp)
	msg1.length = MSG_MAX_SIZE;
  800070:	66 c7 45 a2 80 00    	movw   $0x80,-0x5e(%ebp)
	{
		ret = ipc_receive(0, &msg1);
  800076:	83 ec 08             	sub    $0x8,%esp
  800079:	8d 85 19 ff ff ff    	lea    -0xe7(%ebp),%eax
  80007f:	50                   	push   %eax
  800080:	6a 00                	push   $0x0
  800082:	e8 73 1b 00 00       	call   801bfa <ipc_receive>
  800087:	83 c4 10             	add    $0x10,%esp
  80008a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if (ret != 0)
  80008d:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800091:	74 14                	je     8000a7 <_main+0x6f>
			panic("Failed to receive the message");
  800093:	83 ec 04             	sub    $0x4,%esp
  800096:	68 a0 21 80 00       	push   $0x8021a0
  80009b:	6a 1b                	push   $0x1b
  80009d:	68 be 21 80 00       	push   $0x8021be
  8000a2:	e8 29 03 00 00       	call   8003d0 <_panic>
	}
	int receiverID = strtol((char*)msg1.data, NULL, 10);
  8000a7:	83 ec 04             	sub    $0x4,%esp
  8000aa:	6a 0a                	push   $0xa
  8000ac:	6a 00                	push   $0x0
  8000ae:	8d 85 19 ff ff ff    	lea    -0xe7(%ebp),%eax
  8000b4:	83 c0 09             	add    $0x9,%eax
  8000b7:	50                   	push   %eax
  8000b8:	e8 c9 10 00 00       	call   801186 <strtol>
  8000bd:	83 c4 10             	add    $0x10,%esp
  8000c0:	89 45 ec             	mov    %eax,-0x14(%ebp)

	//Send the message (myID) to the receiver
	struct Message msg2 ;
	ret = ipc_create_data_message((uint8*)myID, strlen(myID), &msg2);
  8000c3:	83 ec 0c             	sub    $0xc,%esp
  8000c6:	8d 45 ac             	lea    -0x54(%ebp),%eax
  8000c9:	50                   	push   %eax
  8000ca:	e8 a8 0c 00 00       	call   800d77 <strlen>
  8000cf:	83 c4 10             	add    $0x10,%esp
  8000d2:	0f b7 c0             	movzwl %ax,%eax
  8000d5:	83 ec 04             	sub    $0x4,%esp
  8000d8:	8d 95 86 fe ff ff    	lea    -0x17a(%ebp),%edx
  8000de:	52                   	push   %edx
  8000df:	50                   	push   %eax
  8000e0:	8d 45 ac             	lea    -0x54(%ebp),%eax
  8000e3:	50                   	push   %eax
  8000e4:	e8 0d 1a 00 00       	call   801af6 <ipc_create_data_message>
  8000e9:	83 c4 10             	add    $0x10,%esp
  8000ec:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (ret != 0)
  8000ef:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8000f3:	74 14                	je     800109 <_main+0xd1>
		panic("Failed to create the message");
  8000f5:	83 ec 04             	sub    $0x4,%esp
  8000f8:	68 d2 21 80 00       	push   $0x8021d2
  8000fd:	6a 23                	push   $0x23
  8000ff:	68 be 21 80 00       	push   $0x8021be
  800104:	e8 c7 02 00 00       	call   8003d0 <_panic>
	msg2.senderID = envID;
  800109:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80010c:	89 85 86 fe ff ff    	mov    %eax,-0x17a(%ebp)
	msg2.receiverID = receiverID;
  800112:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800115:	89 85 8a fe ff ff    	mov    %eax,-0x176(%ebp)
	{
		ret = ipc_send(0, &msg2);
  80011b:	83 ec 08             	sub    $0x8,%esp
  80011e:	8d 85 86 fe ff ff    	lea    -0x17a(%ebp),%eax
  800124:	50                   	push   %eax
  800125:	6a 00                	push   $0x0
  800127:	e8 4e 1a 00 00       	call   801b7a <ipc_send>
  80012c:	83 c4 10             	add    $0x10,%esp
  80012f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if (ret != 0)
  800132:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800136:	74 14                	je     80014c <_main+0x114>
			panic("Failed to send the message");
  800138:	83 ec 04             	sub    $0x4,%esp
  80013b:	68 ef 21 80 00       	push   $0x8021ef
  800140:	6a 29                	push   $0x29
  800142:	68 be 21 80 00       	push   $0x8021be
  800147:	e8 84 02 00 00       	call   8003d0 <_panic>
	}

	//Acknowledge the master
	inctst();
  80014c:	e8 21 18 00 00       	call   801972 <inctst>


}
  800151:	90                   	nop
  800152:	c9                   	leave  
  800153:	c3                   	ret    

00800154 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800154:	55                   	push   %ebp
  800155:	89 e5                	mov    %esp,%ebp
  800157:	57                   	push   %edi
  800158:	56                   	push   %esi
  800159:	53                   	push   %ebx
  80015a:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800160:	e8 05 17 00 00       	call   80186a <sys_getenvindex>
  800165:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800168:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80016b:	89 d0                	mov    %edx,%eax
  80016d:	c1 e0 03             	shl    $0x3,%eax
  800170:	01 d0                	add    %edx,%eax
  800172:	c1 e0 05             	shl    $0x5,%eax
  800175:	01 d0                	add    %edx,%eax
  800177:	c1 e0 04             	shl    $0x4,%eax
  80017a:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80017f:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800184:	a1 20 30 80 00       	mov    0x803020,%eax
  800189:	8a 40 10             	mov    0x10(%eax),%al
  80018c:	84 c0                	test   %al,%al
  80018e:	74 0d                	je     80019d <libmain+0x49>
		binaryname = myEnv->prog_name;
  800190:	a1 20 30 80 00       	mov    0x803020,%eax
  800195:	83 c0 10             	add    $0x10,%eax
  800198:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80019d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8001a1:	7e 0a                	jle    8001ad <libmain+0x59>
		binaryname = argv[0];
  8001a3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8001a6:	8b 00                	mov    (%eax),%eax
  8001a8:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  8001ad:	83 ec 08             	sub    $0x8,%esp
  8001b0:	ff 75 0c             	pushl  0xc(%ebp)
  8001b3:	ff 75 08             	pushl  0x8(%ebp)
  8001b6:	e8 7d fe ff ff       	call   800038 <_main>
  8001bb:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8001be:	a1 00 30 80 00       	mov    0x803000,%eax
  8001c3:	85 c0                	test   %eax,%eax
  8001c5:	0f 84 d3 01 00 00    	je     80039e <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8001cb:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001d1:	bb 87 23 80 00       	mov    $0x802387,%ebx
  8001d6:	ba 0e 00 00 00       	mov    $0xe,%edx
  8001db:	89 c7                	mov    %eax,%edi
  8001dd:	89 de                	mov    %ebx,%esi
  8001df:	89 d1                	mov    %edx,%ecx
  8001e1:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001e3:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8001e9:	b9 56 00 00 00       	mov    $0x56,%ecx
  8001ee:	b0 00                	mov    $0x0,%al
  8001f0:	89 d7                	mov    %edx,%edi
  8001f2:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8001f4:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8001fb:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8001fe:	83 ec 08             	sub    $0x8,%esp
  800201:	50                   	push   %eax
  800202:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800208:	50                   	push   %eax
  800209:	e8 5c 18 00 00       	call   801a6a <sys_utilities>
  80020e:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800211:	e8 dc 13 00 00       	call   8015f2 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800216:	83 ec 0c             	sub    $0xc,%esp
  800219:	68 24 22 80 00       	push   $0x802224
  80021e:	e8 7b 04 00 00       	call   80069e <cprintf>
  800223:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800226:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800229:	85 c0                	test   %eax,%eax
  80022b:	74 58                	je     800285 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80022d:	e8 56 18 00 00       	call   801a88 <sys_get_optimal_num_faults>
  800232:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800235:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80023b:	bb eb 23 80 00       	mov    $0x8023eb,%ebx
  800240:	ba 11 00 00 00       	mov    $0x11,%edx
  800245:	89 c7                	mov    %eax,%edi
  800247:	89 de                	mov    %ebx,%esi
  800249:	89 d1                	mov    %edx,%ecx
  80024b:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80024d:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800250:	b9 53 00 00 00       	mov    $0x53,%ecx
  800255:	b0 00                	mov    $0x0,%al
  800257:	89 d7                	mov    %edx,%edi
  800259:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80025b:	83 ec 08             	sub    $0x8,%esp
  80025e:	ff 75 dc             	pushl  -0x24(%ebp)
  800261:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800267:	50                   	push   %eax
  800268:	e8 fd 17 00 00       	call   801a6a <sys_utilities>
  80026d:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800270:	83 ec 08             	sub    $0x8,%esp
  800273:	ff 75 dc             	pushl  -0x24(%ebp)
  800276:	68 4c 22 80 00       	push   $0x80224c
  80027b:	e8 1e 04 00 00       	call   80069e <cprintf>
  800280:	83 c4 10             	add    $0x10,%esp
  800283:	eb 59                	jmp    8002de <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800285:	a1 20 30 80 00       	mov    0x803020,%eax
  80028a:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800290:	a1 20 30 80 00       	mov    0x803020,%eax
  800295:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80029b:	83 ec 04             	sub    $0x4,%esp
  80029e:	52                   	push   %edx
  80029f:	50                   	push   %eax
  8002a0:	68 70 22 80 00       	push   $0x802270
  8002a5:	e8 f4 03 00 00       	call   80069e <cprintf>
  8002aa:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8002ad:	a1 20 30 80 00       	mov    0x803020,%eax
  8002b2:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8002b8:	a1 20 30 80 00       	mov    0x803020,%eax
  8002bd:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8002c3:	a1 20 30 80 00       	mov    0x803020,%eax
  8002c8:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8002ce:	51                   	push   %ecx
  8002cf:	52                   	push   %edx
  8002d0:	50                   	push   %eax
  8002d1:	68 9c 22 80 00       	push   $0x80229c
  8002d6:	e8 c3 03 00 00       	call   80069e <cprintf>
  8002db:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8002de:	a1 20 30 80 00       	mov    0x803020,%eax
  8002e3:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8002e9:	83 ec 08             	sub    $0x8,%esp
  8002ec:	50                   	push   %eax
  8002ed:	68 f9 22 80 00       	push   $0x8022f9
  8002f2:	e8 a7 03 00 00       	call   80069e <cprintf>
  8002f7:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8002fa:	83 ec 0c             	sub    $0xc,%esp
  8002fd:	68 12 23 80 00       	push   $0x802312
  800302:	e8 97 03 00 00       	call   80069e <cprintf>
  800307:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80030a:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800311:	eb 28                	jmp    80033b <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800313:	a1 20 30 80 00       	mov    0x803020,%eax
  800318:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80031b:	81 c2 74 04 00 00    	add    $0x474,%edx
  800321:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800324:	83 ec 04             	sub    $0x4,%esp
  800327:	50                   	push   %eax
  800328:	ff 75 e4             	pushl  -0x1c(%ebp)
  80032b:	68 2e 23 80 00       	push   $0x80232e
  800330:	e8 69 03 00 00       	call   80069e <cprintf>
  800335:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800338:	ff 45 e4             	incl   -0x1c(%ebp)
  80033b:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  80033f:	7e d2                	jle    800313 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800341:	83 ec 0c             	sub    $0xc,%esp
  800344:	68 3d 23 80 00       	push   $0x80233d
  800349:	e8 50 03 00 00       	call   80069e <cprintf>
  80034e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800351:	a1 20 30 80 00       	mov    0x803020,%eax
  800356:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80035c:	83 ec 08             	sub    $0x8,%esp
  80035f:	50                   	push   %eax
  800360:	68 44 23 80 00       	push   $0x802344
  800365:	e8 34 03 00 00       	call   80069e <cprintf>
  80036a:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80036d:	a1 20 30 80 00       	mov    0x803020,%eax
  800372:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800378:	83 ec 08             	sub    $0x8,%esp
  80037b:	50                   	push   %eax
  80037c:	68 64 23 80 00       	push   $0x802364
  800381:	e8 18 03 00 00       	call   80069e <cprintf>
  800386:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800389:	83 ec 0c             	sub    $0xc,%esp
  80038c:	68 24 22 80 00       	push   $0x802224
  800391:	e8 08 03 00 00       	call   80069e <cprintf>
  800396:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800399:	e8 6e 12 00 00       	call   80160c <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80039e:	e8 1f 00 00 00       	call   8003c2 <exit>
}
  8003a3:	90                   	nop
  8003a4:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8003a7:	5b                   	pop    %ebx
  8003a8:	5e                   	pop    %esi
  8003a9:	5f                   	pop    %edi
  8003aa:	5d                   	pop    %ebp
  8003ab:	c3                   	ret    

008003ac <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8003ac:	55                   	push   %ebp
  8003ad:	89 e5                	mov    %esp,%ebp
  8003af:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8003b2:	83 ec 0c             	sub    $0xc,%esp
  8003b5:	6a 00                	push   $0x0
  8003b7:	e8 7a 14 00 00       	call   801836 <sys_destroy_env>
  8003bc:	83 c4 10             	add    $0x10,%esp
}
  8003bf:	90                   	nop
  8003c0:	c9                   	leave  
  8003c1:	c3                   	ret    

008003c2 <exit>:

void
exit(void)
{
  8003c2:	55                   	push   %ebp
  8003c3:	89 e5                	mov    %esp,%ebp
  8003c5:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8003c8:	e8 cf 14 00 00       	call   80189c <sys_exit_env>
}
  8003cd:	90                   	nop
  8003ce:	c9                   	leave  
  8003cf:	c3                   	ret    

008003d0 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8003d0:	55                   	push   %ebp
  8003d1:	89 e5                	mov    %esp,%ebp
  8003d3:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8003d6:	8d 45 10             	lea    0x10(%ebp),%eax
  8003d9:	83 c0 04             	add    $0x4,%eax
  8003dc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8003df:	a1 28 31 80 00       	mov    0x803128,%eax
  8003e4:	85 c0                	test   %eax,%eax
  8003e6:	74 16                	je     8003fe <_panic+0x2e>
		cprintf("%s: ", argv0);
  8003e8:	a1 28 31 80 00       	mov    0x803128,%eax
  8003ed:	83 ec 08             	sub    $0x8,%esp
  8003f0:	50                   	push   %eax
  8003f1:	68 50 24 80 00       	push   $0x802450
  8003f6:	e8 a3 02 00 00       	call   80069e <cprintf>
  8003fb:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8003fe:	a1 04 30 80 00       	mov    0x803004,%eax
  800403:	83 ec 0c             	sub    $0xc,%esp
  800406:	ff 75 0c             	pushl  0xc(%ebp)
  800409:	ff 75 08             	pushl  0x8(%ebp)
  80040c:	50                   	push   %eax
  80040d:	68 58 24 80 00       	push   $0x802458
  800412:	6a 74                	push   $0x74
  800414:	e8 b2 02 00 00       	call   8006cb <cprintf_colored>
  800419:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80041c:	8b 45 10             	mov    0x10(%ebp),%eax
  80041f:	83 ec 08             	sub    $0x8,%esp
  800422:	ff 75 f4             	pushl  -0xc(%ebp)
  800425:	50                   	push   %eax
  800426:	e8 04 02 00 00       	call   80062f <vcprintf>
  80042b:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80042e:	83 ec 08             	sub    $0x8,%esp
  800431:	6a 00                	push   $0x0
  800433:	68 80 24 80 00       	push   $0x802480
  800438:	e8 f2 01 00 00       	call   80062f <vcprintf>
  80043d:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800440:	e8 7d ff ff ff       	call   8003c2 <exit>

	// should not return here
	while (1) ;
  800445:	eb fe                	jmp    800445 <_panic+0x75>

00800447 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800447:	55                   	push   %ebp
  800448:	89 e5                	mov    %esp,%ebp
  80044a:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80044d:	a1 20 30 80 00       	mov    0x803020,%eax
  800452:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800458:	8b 45 0c             	mov    0xc(%ebp),%eax
  80045b:	39 c2                	cmp    %eax,%edx
  80045d:	74 14                	je     800473 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80045f:	83 ec 04             	sub    $0x4,%esp
  800462:	68 84 24 80 00       	push   $0x802484
  800467:	6a 26                	push   $0x26
  800469:	68 d0 24 80 00       	push   $0x8024d0
  80046e:	e8 5d ff ff ff       	call   8003d0 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800473:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80047a:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800481:	e9 c5 00 00 00       	jmp    80054b <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800486:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800489:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800490:	8b 45 08             	mov    0x8(%ebp),%eax
  800493:	01 d0                	add    %edx,%eax
  800495:	8b 00                	mov    (%eax),%eax
  800497:	85 c0                	test   %eax,%eax
  800499:	75 08                	jne    8004a3 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80049b:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80049e:	e9 a5 00 00 00       	jmp    800548 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8004a3:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004aa:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8004b1:	eb 69                	jmp    80051c <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8004b3:	a1 20 30 80 00       	mov    0x803020,%eax
  8004b8:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8004be:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004c1:	89 d0                	mov    %edx,%eax
  8004c3:	01 c0                	add    %eax,%eax
  8004c5:	01 d0                	add    %edx,%eax
  8004c7:	c1 e0 03             	shl    $0x3,%eax
  8004ca:	01 c8                	add    %ecx,%eax
  8004cc:	8a 40 04             	mov    0x4(%eax),%al
  8004cf:	84 c0                	test   %al,%al
  8004d1:	75 46                	jne    800519 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8004d3:	a1 20 30 80 00       	mov    0x803020,%eax
  8004d8:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8004de:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004e1:	89 d0                	mov    %edx,%eax
  8004e3:	01 c0                	add    %eax,%eax
  8004e5:	01 d0                	add    %edx,%eax
  8004e7:	c1 e0 03             	shl    $0x3,%eax
  8004ea:	01 c8                	add    %ecx,%eax
  8004ec:	8b 00                	mov    (%eax),%eax
  8004ee:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8004f1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8004f4:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8004f9:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8004fb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004fe:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800505:	8b 45 08             	mov    0x8(%ebp),%eax
  800508:	01 c8                	add    %ecx,%eax
  80050a:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80050c:	39 c2                	cmp    %eax,%edx
  80050e:	75 09                	jne    800519 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800510:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800517:	eb 15                	jmp    80052e <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800519:	ff 45 e8             	incl   -0x18(%ebp)
  80051c:	a1 20 30 80 00       	mov    0x803020,%eax
  800521:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800527:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80052a:	39 c2                	cmp    %eax,%edx
  80052c:	77 85                	ja     8004b3 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80052e:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800532:	75 14                	jne    800548 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800534:	83 ec 04             	sub    $0x4,%esp
  800537:	68 dc 24 80 00       	push   $0x8024dc
  80053c:	6a 3a                	push   $0x3a
  80053e:	68 d0 24 80 00       	push   $0x8024d0
  800543:	e8 88 fe ff ff       	call   8003d0 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800548:	ff 45 f0             	incl   -0x10(%ebp)
  80054b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80054e:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800551:	0f 8c 2f ff ff ff    	jl     800486 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800557:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80055e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800565:	eb 26                	jmp    80058d <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800567:	a1 20 30 80 00       	mov    0x803020,%eax
  80056c:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800572:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800575:	89 d0                	mov    %edx,%eax
  800577:	01 c0                	add    %eax,%eax
  800579:	01 d0                	add    %edx,%eax
  80057b:	c1 e0 03             	shl    $0x3,%eax
  80057e:	01 c8                	add    %ecx,%eax
  800580:	8a 40 04             	mov    0x4(%eax),%al
  800583:	3c 01                	cmp    $0x1,%al
  800585:	75 03                	jne    80058a <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800587:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80058a:	ff 45 e0             	incl   -0x20(%ebp)
  80058d:	a1 20 30 80 00       	mov    0x803020,%eax
  800592:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800598:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80059b:	39 c2                	cmp    %eax,%edx
  80059d:	77 c8                	ja     800567 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  80059f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005a2:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8005a5:	74 14                	je     8005bb <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8005a7:	83 ec 04             	sub    $0x4,%esp
  8005aa:	68 30 25 80 00       	push   $0x802530
  8005af:	6a 44                	push   $0x44
  8005b1:	68 d0 24 80 00       	push   $0x8024d0
  8005b6:	e8 15 fe ff ff       	call   8003d0 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8005bb:	90                   	nop
  8005bc:	c9                   	leave  
  8005bd:	c3                   	ret    

008005be <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8005be:	55                   	push   %ebp
  8005bf:	89 e5                	mov    %esp,%ebp
  8005c1:	53                   	push   %ebx
  8005c2:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8005c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005c8:	8b 00                	mov    (%eax),%eax
  8005ca:	8d 48 01             	lea    0x1(%eax),%ecx
  8005cd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005d0:	89 0a                	mov    %ecx,(%edx)
  8005d2:	8b 55 08             	mov    0x8(%ebp),%edx
  8005d5:	88 d1                	mov    %dl,%cl
  8005d7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005da:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8005de:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005e1:	8b 00                	mov    (%eax),%eax
  8005e3:	3d ff 00 00 00       	cmp    $0xff,%eax
  8005e8:	75 30                	jne    80061a <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8005ea:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  8005f0:	a0 40 30 80 00       	mov    0x803040,%al
  8005f5:	0f b6 c0             	movzbl %al,%eax
  8005f8:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005fb:	8b 09                	mov    (%ecx),%ecx
  8005fd:	89 cb                	mov    %ecx,%ebx
  8005ff:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800602:	83 c1 08             	add    $0x8,%ecx
  800605:	52                   	push   %edx
  800606:	50                   	push   %eax
  800607:	53                   	push   %ebx
  800608:	51                   	push   %ecx
  800609:	e8 a0 0f 00 00       	call   8015ae <sys_cputs>
  80060e:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800611:	8b 45 0c             	mov    0xc(%ebp),%eax
  800614:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80061a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80061d:	8b 40 04             	mov    0x4(%eax),%eax
  800620:	8d 50 01             	lea    0x1(%eax),%edx
  800623:	8b 45 0c             	mov    0xc(%ebp),%eax
  800626:	89 50 04             	mov    %edx,0x4(%eax)
}
  800629:	90                   	nop
  80062a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80062d:	c9                   	leave  
  80062e:	c3                   	ret    

0080062f <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80062f:	55                   	push   %ebp
  800630:	89 e5                	mov    %esp,%ebp
  800632:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800638:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80063f:	00 00 00 
	b.cnt = 0;
  800642:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800649:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80064c:	ff 75 0c             	pushl  0xc(%ebp)
  80064f:	ff 75 08             	pushl  0x8(%ebp)
  800652:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800658:	50                   	push   %eax
  800659:	68 be 05 80 00       	push   $0x8005be
  80065e:	e8 5a 02 00 00       	call   8008bd <vprintfmt>
  800663:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800666:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  80066c:	a0 40 30 80 00       	mov    0x803040,%al
  800671:	0f b6 c0             	movzbl %al,%eax
  800674:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  80067a:	52                   	push   %edx
  80067b:	50                   	push   %eax
  80067c:	51                   	push   %ecx
  80067d:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800683:	83 c0 08             	add    $0x8,%eax
  800686:	50                   	push   %eax
  800687:	e8 22 0f 00 00       	call   8015ae <sys_cputs>
  80068c:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  80068f:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800696:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80069c:	c9                   	leave  
  80069d:	c3                   	ret    

0080069e <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  80069e:	55                   	push   %ebp
  80069f:	89 e5                	mov    %esp,%ebp
  8006a1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006a4:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  8006ab:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006ae:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8006b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8006b4:	83 ec 08             	sub    $0x8,%esp
  8006b7:	ff 75 f4             	pushl  -0xc(%ebp)
  8006ba:	50                   	push   %eax
  8006bb:	e8 6f ff ff ff       	call   80062f <vcprintf>
  8006c0:	83 c4 10             	add    $0x10,%esp
  8006c3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8006c6:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006c9:	c9                   	leave  
  8006ca:	c3                   	ret    

008006cb <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8006cb:	55                   	push   %ebp
  8006cc:	89 e5                	mov    %esp,%ebp
  8006ce:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006d1:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8006d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8006db:	c1 e0 08             	shl    $0x8,%eax
  8006de:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  8006e3:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006e6:	83 c0 04             	add    $0x4,%eax
  8006e9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8006ec:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006ef:	83 ec 08             	sub    $0x8,%esp
  8006f2:	ff 75 f4             	pushl  -0xc(%ebp)
  8006f5:	50                   	push   %eax
  8006f6:	e8 34 ff ff ff       	call   80062f <vcprintf>
  8006fb:	83 c4 10             	add    $0x10,%esp
  8006fe:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800701:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  800708:	07 00 00 

	return cnt;
  80070b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80070e:	c9                   	leave  
  80070f:	c3                   	ret    

00800710 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800710:	55                   	push   %ebp
  800711:	89 e5                	mov    %esp,%ebp
  800713:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800716:	e8 d7 0e 00 00       	call   8015f2 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80071b:	8d 45 0c             	lea    0xc(%ebp),%eax
  80071e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800721:	8b 45 08             	mov    0x8(%ebp),%eax
  800724:	83 ec 08             	sub    $0x8,%esp
  800727:	ff 75 f4             	pushl  -0xc(%ebp)
  80072a:	50                   	push   %eax
  80072b:	e8 ff fe ff ff       	call   80062f <vcprintf>
  800730:	83 c4 10             	add    $0x10,%esp
  800733:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800736:	e8 d1 0e 00 00       	call   80160c <sys_unlock_cons>
	return cnt;
  80073b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80073e:	c9                   	leave  
  80073f:	c3                   	ret    

00800740 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800740:	55                   	push   %ebp
  800741:	89 e5                	mov    %esp,%ebp
  800743:	53                   	push   %ebx
  800744:	83 ec 14             	sub    $0x14,%esp
  800747:	8b 45 10             	mov    0x10(%ebp),%eax
  80074a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80074d:	8b 45 14             	mov    0x14(%ebp),%eax
  800750:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800753:	8b 45 18             	mov    0x18(%ebp),%eax
  800756:	ba 00 00 00 00       	mov    $0x0,%edx
  80075b:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80075e:	77 55                	ja     8007b5 <printnum+0x75>
  800760:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800763:	72 05                	jb     80076a <printnum+0x2a>
  800765:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800768:	77 4b                	ja     8007b5 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80076a:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80076d:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800770:	8b 45 18             	mov    0x18(%ebp),%eax
  800773:	ba 00 00 00 00       	mov    $0x0,%edx
  800778:	52                   	push   %edx
  800779:	50                   	push   %eax
  80077a:	ff 75 f4             	pushl  -0xc(%ebp)
  80077d:	ff 75 f0             	pushl  -0x10(%ebp)
  800780:	e8 ab 17 00 00       	call   801f30 <__udivdi3>
  800785:	83 c4 10             	add    $0x10,%esp
  800788:	83 ec 04             	sub    $0x4,%esp
  80078b:	ff 75 20             	pushl  0x20(%ebp)
  80078e:	53                   	push   %ebx
  80078f:	ff 75 18             	pushl  0x18(%ebp)
  800792:	52                   	push   %edx
  800793:	50                   	push   %eax
  800794:	ff 75 0c             	pushl  0xc(%ebp)
  800797:	ff 75 08             	pushl  0x8(%ebp)
  80079a:	e8 a1 ff ff ff       	call   800740 <printnum>
  80079f:	83 c4 20             	add    $0x20,%esp
  8007a2:	eb 1a                	jmp    8007be <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8007a4:	83 ec 08             	sub    $0x8,%esp
  8007a7:	ff 75 0c             	pushl  0xc(%ebp)
  8007aa:	ff 75 20             	pushl  0x20(%ebp)
  8007ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b0:	ff d0                	call   *%eax
  8007b2:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8007b5:	ff 4d 1c             	decl   0x1c(%ebp)
  8007b8:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8007bc:	7f e6                	jg     8007a4 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8007be:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8007c1:	bb 00 00 00 00       	mov    $0x0,%ebx
  8007c6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007c9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8007cc:	53                   	push   %ebx
  8007cd:	51                   	push   %ecx
  8007ce:	52                   	push   %edx
  8007cf:	50                   	push   %eax
  8007d0:	e8 6b 18 00 00       	call   802040 <__umoddi3>
  8007d5:	83 c4 10             	add    $0x10,%esp
  8007d8:	05 94 27 80 00       	add    $0x802794,%eax
  8007dd:	8a 00                	mov    (%eax),%al
  8007df:	0f be c0             	movsbl %al,%eax
  8007e2:	83 ec 08             	sub    $0x8,%esp
  8007e5:	ff 75 0c             	pushl  0xc(%ebp)
  8007e8:	50                   	push   %eax
  8007e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ec:	ff d0                	call   *%eax
  8007ee:	83 c4 10             	add    $0x10,%esp
}
  8007f1:	90                   	nop
  8007f2:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007f5:	c9                   	leave  
  8007f6:	c3                   	ret    

008007f7 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8007f7:	55                   	push   %ebp
  8007f8:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007fa:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007fe:	7e 1c                	jle    80081c <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800800:	8b 45 08             	mov    0x8(%ebp),%eax
  800803:	8b 00                	mov    (%eax),%eax
  800805:	8d 50 08             	lea    0x8(%eax),%edx
  800808:	8b 45 08             	mov    0x8(%ebp),%eax
  80080b:	89 10                	mov    %edx,(%eax)
  80080d:	8b 45 08             	mov    0x8(%ebp),%eax
  800810:	8b 00                	mov    (%eax),%eax
  800812:	83 e8 08             	sub    $0x8,%eax
  800815:	8b 50 04             	mov    0x4(%eax),%edx
  800818:	8b 00                	mov    (%eax),%eax
  80081a:	eb 40                	jmp    80085c <getuint+0x65>
	else if (lflag)
  80081c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800820:	74 1e                	je     800840 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800822:	8b 45 08             	mov    0x8(%ebp),%eax
  800825:	8b 00                	mov    (%eax),%eax
  800827:	8d 50 04             	lea    0x4(%eax),%edx
  80082a:	8b 45 08             	mov    0x8(%ebp),%eax
  80082d:	89 10                	mov    %edx,(%eax)
  80082f:	8b 45 08             	mov    0x8(%ebp),%eax
  800832:	8b 00                	mov    (%eax),%eax
  800834:	83 e8 04             	sub    $0x4,%eax
  800837:	8b 00                	mov    (%eax),%eax
  800839:	ba 00 00 00 00       	mov    $0x0,%edx
  80083e:	eb 1c                	jmp    80085c <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800840:	8b 45 08             	mov    0x8(%ebp),%eax
  800843:	8b 00                	mov    (%eax),%eax
  800845:	8d 50 04             	lea    0x4(%eax),%edx
  800848:	8b 45 08             	mov    0x8(%ebp),%eax
  80084b:	89 10                	mov    %edx,(%eax)
  80084d:	8b 45 08             	mov    0x8(%ebp),%eax
  800850:	8b 00                	mov    (%eax),%eax
  800852:	83 e8 04             	sub    $0x4,%eax
  800855:	8b 00                	mov    (%eax),%eax
  800857:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80085c:	5d                   	pop    %ebp
  80085d:	c3                   	ret    

0080085e <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80085e:	55                   	push   %ebp
  80085f:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800861:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800865:	7e 1c                	jle    800883 <getint+0x25>
		return va_arg(*ap, long long);
  800867:	8b 45 08             	mov    0x8(%ebp),%eax
  80086a:	8b 00                	mov    (%eax),%eax
  80086c:	8d 50 08             	lea    0x8(%eax),%edx
  80086f:	8b 45 08             	mov    0x8(%ebp),%eax
  800872:	89 10                	mov    %edx,(%eax)
  800874:	8b 45 08             	mov    0x8(%ebp),%eax
  800877:	8b 00                	mov    (%eax),%eax
  800879:	83 e8 08             	sub    $0x8,%eax
  80087c:	8b 50 04             	mov    0x4(%eax),%edx
  80087f:	8b 00                	mov    (%eax),%eax
  800881:	eb 38                	jmp    8008bb <getint+0x5d>
	else if (lflag)
  800883:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800887:	74 1a                	je     8008a3 <getint+0x45>
		return va_arg(*ap, long);
  800889:	8b 45 08             	mov    0x8(%ebp),%eax
  80088c:	8b 00                	mov    (%eax),%eax
  80088e:	8d 50 04             	lea    0x4(%eax),%edx
  800891:	8b 45 08             	mov    0x8(%ebp),%eax
  800894:	89 10                	mov    %edx,(%eax)
  800896:	8b 45 08             	mov    0x8(%ebp),%eax
  800899:	8b 00                	mov    (%eax),%eax
  80089b:	83 e8 04             	sub    $0x4,%eax
  80089e:	8b 00                	mov    (%eax),%eax
  8008a0:	99                   	cltd   
  8008a1:	eb 18                	jmp    8008bb <getint+0x5d>
	else
		return va_arg(*ap, int);
  8008a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a6:	8b 00                	mov    (%eax),%eax
  8008a8:	8d 50 04             	lea    0x4(%eax),%edx
  8008ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ae:	89 10                	mov    %edx,(%eax)
  8008b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8008b3:	8b 00                	mov    (%eax),%eax
  8008b5:	83 e8 04             	sub    $0x4,%eax
  8008b8:	8b 00                	mov    (%eax),%eax
  8008ba:	99                   	cltd   
}
  8008bb:	5d                   	pop    %ebp
  8008bc:	c3                   	ret    

008008bd <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8008bd:	55                   	push   %ebp
  8008be:	89 e5                	mov    %esp,%ebp
  8008c0:	56                   	push   %esi
  8008c1:	53                   	push   %ebx
  8008c2:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008c5:	eb 17                	jmp    8008de <vprintfmt+0x21>
			if (ch == '\0')
  8008c7:	85 db                	test   %ebx,%ebx
  8008c9:	0f 84 c1 03 00 00    	je     800c90 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8008cf:	83 ec 08             	sub    $0x8,%esp
  8008d2:	ff 75 0c             	pushl  0xc(%ebp)
  8008d5:	53                   	push   %ebx
  8008d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8008d9:	ff d0                	call   *%eax
  8008db:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008de:	8b 45 10             	mov    0x10(%ebp),%eax
  8008e1:	8d 50 01             	lea    0x1(%eax),%edx
  8008e4:	89 55 10             	mov    %edx,0x10(%ebp)
  8008e7:	8a 00                	mov    (%eax),%al
  8008e9:	0f b6 d8             	movzbl %al,%ebx
  8008ec:	83 fb 25             	cmp    $0x25,%ebx
  8008ef:	75 d6                	jne    8008c7 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8008f1:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8008f5:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8008fc:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800903:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80090a:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800911:	8b 45 10             	mov    0x10(%ebp),%eax
  800914:	8d 50 01             	lea    0x1(%eax),%edx
  800917:	89 55 10             	mov    %edx,0x10(%ebp)
  80091a:	8a 00                	mov    (%eax),%al
  80091c:	0f b6 d8             	movzbl %al,%ebx
  80091f:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800922:	83 f8 5b             	cmp    $0x5b,%eax
  800925:	0f 87 3d 03 00 00    	ja     800c68 <vprintfmt+0x3ab>
  80092b:	8b 04 85 b8 27 80 00 	mov    0x8027b8(,%eax,4),%eax
  800932:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800934:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800938:	eb d7                	jmp    800911 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80093a:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80093e:	eb d1                	jmp    800911 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800940:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800947:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80094a:	89 d0                	mov    %edx,%eax
  80094c:	c1 e0 02             	shl    $0x2,%eax
  80094f:	01 d0                	add    %edx,%eax
  800951:	01 c0                	add    %eax,%eax
  800953:	01 d8                	add    %ebx,%eax
  800955:	83 e8 30             	sub    $0x30,%eax
  800958:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80095b:	8b 45 10             	mov    0x10(%ebp),%eax
  80095e:	8a 00                	mov    (%eax),%al
  800960:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800963:	83 fb 2f             	cmp    $0x2f,%ebx
  800966:	7e 3e                	jle    8009a6 <vprintfmt+0xe9>
  800968:	83 fb 39             	cmp    $0x39,%ebx
  80096b:	7f 39                	jg     8009a6 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80096d:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800970:	eb d5                	jmp    800947 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800972:	8b 45 14             	mov    0x14(%ebp),%eax
  800975:	83 c0 04             	add    $0x4,%eax
  800978:	89 45 14             	mov    %eax,0x14(%ebp)
  80097b:	8b 45 14             	mov    0x14(%ebp),%eax
  80097e:	83 e8 04             	sub    $0x4,%eax
  800981:	8b 00                	mov    (%eax),%eax
  800983:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800986:	eb 1f                	jmp    8009a7 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800988:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80098c:	79 83                	jns    800911 <vprintfmt+0x54>
				width = 0;
  80098e:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800995:	e9 77 ff ff ff       	jmp    800911 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  80099a:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8009a1:	e9 6b ff ff ff       	jmp    800911 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8009a6:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8009a7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009ab:	0f 89 60 ff ff ff    	jns    800911 <vprintfmt+0x54>
				width = precision, precision = -1;
  8009b1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8009b4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8009b7:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8009be:	e9 4e ff ff ff       	jmp    800911 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8009c3:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8009c6:	e9 46 ff ff ff       	jmp    800911 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8009cb:	8b 45 14             	mov    0x14(%ebp),%eax
  8009ce:	83 c0 04             	add    $0x4,%eax
  8009d1:	89 45 14             	mov    %eax,0x14(%ebp)
  8009d4:	8b 45 14             	mov    0x14(%ebp),%eax
  8009d7:	83 e8 04             	sub    $0x4,%eax
  8009da:	8b 00                	mov    (%eax),%eax
  8009dc:	83 ec 08             	sub    $0x8,%esp
  8009df:	ff 75 0c             	pushl  0xc(%ebp)
  8009e2:	50                   	push   %eax
  8009e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e6:	ff d0                	call   *%eax
  8009e8:	83 c4 10             	add    $0x10,%esp
			break;
  8009eb:	e9 9b 02 00 00       	jmp    800c8b <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8009f0:	8b 45 14             	mov    0x14(%ebp),%eax
  8009f3:	83 c0 04             	add    $0x4,%eax
  8009f6:	89 45 14             	mov    %eax,0x14(%ebp)
  8009f9:	8b 45 14             	mov    0x14(%ebp),%eax
  8009fc:	83 e8 04             	sub    $0x4,%eax
  8009ff:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800a01:	85 db                	test   %ebx,%ebx
  800a03:	79 02                	jns    800a07 <vprintfmt+0x14a>
				err = -err;
  800a05:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800a07:	83 fb 64             	cmp    $0x64,%ebx
  800a0a:	7f 0b                	jg     800a17 <vprintfmt+0x15a>
  800a0c:	8b 34 9d 00 26 80 00 	mov    0x802600(,%ebx,4),%esi
  800a13:	85 f6                	test   %esi,%esi
  800a15:	75 19                	jne    800a30 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800a17:	53                   	push   %ebx
  800a18:	68 a5 27 80 00       	push   $0x8027a5
  800a1d:	ff 75 0c             	pushl  0xc(%ebp)
  800a20:	ff 75 08             	pushl  0x8(%ebp)
  800a23:	e8 70 02 00 00       	call   800c98 <printfmt>
  800a28:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800a2b:	e9 5b 02 00 00       	jmp    800c8b <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800a30:	56                   	push   %esi
  800a31:	68 ae 27 80 00       	push   $0x8027ae
  800a36:	ff 75 0c             	pushl  0xc(%ebp)
  800a39:	ff 75 08             	pushl  0x8(%ebp)
  800a3c:	e8 57 02 00 00       	call   800c98 <printfmt>
  800a41:	83 c4 10             	add    $0x10,%esp
			break;
  800a44:	e9 42 02 00 00       	jmp    800c8b <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800a49:	8b 45 14             	mov    0x14(%ebp),%eax
  800a4c:	83 c0 04             	add    $0x4,%eax
  800a4f:	89 45 14             	mov    %eax,0x14(%ebp)
  800a52:	8b 45 14             	mov    0x14(%ebp),%eax
  800a55:	83 e8 04             	sub    $0x4,%eax
  800a58:	8b 30                	mov    (%eax),%esi
  800a5a:	85 f6                	test   %esi,%esi
  800a5c:	75 05                	jne    800a63 <vprintfmt+0x1a6>
				p = "(null)";
  800a5e:	be b1 27 80 00       	mov    $0x8027b1,%esi
			if (width > 0 && padc != '-')
  800a63:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a67:	7e 6d                	jle    800ad6 <vprintfmt+0x219>
  800a69:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800a6d:	74 67                	je     800ad6 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800a6f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a72:	83 ec 08             	sub    $0x8,%esp
  800a75:	50                   	push   %eax
  800a76:	56                   	push   %esi
  800a77:	e8 1e 03 00 00       	call   800d9a <strnlen>
  800a7c:	83 c4 10             	add    $0x10,%esp
  800a7f:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800a82:	eb 16                	jmp    800a9a <vprintfmt+0x1dd>
					putch(padc, putdat);
  800a84:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800a88:	83 ec 08             	sub    $0x8,%esp
  800a8b:	ff 75 0c             	pushl  0xc(%ebp)
  800a8e:	50                   	push   %eax
  800a8f:	8b 45 08             	mov    0x8(%ebp),%eax
  800a92:	ff d0                	call   *%eax
  800a94:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800a97:	ff 4d e4             	decl   -0x1c(%ebp)
  800a9a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a9e:	7f e4                	jg     800a84 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800aa0:	eb 34                	jmp    800ad6 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800aa2:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800aa6:	74 1c                	je     800ac4 <vprintfmt+0x207>
  800aa8:	83 fb 1f             	cmp    $0x1f,%ebx
  800aab:	7e 05                	jle    800ab2 <vprintfmt+0x1f5>
  800aad:	83 fb 7e             	cmp    $0x7e,%ebx
  800ab0:	7e 12                	jle    800ac4 <vprintfmt+0x207>
					putch('?', putdat);
  800ab2:	83 ec 08             	sub    $0x8,%esp
  800ab5:	ff 75 0c             	pushl  0xc(%ebp)
  800ab8:	6a 3f                	push   $0x3f
  800aba:	8b 45 08             	mov    0x8(%ebp),%eax
  800abd:	ff d0                	call   *%eax
  800abf:	83 c4 10             	add    $0x10,%esp
  800ac2:	eb 0f                	jmp    800ad3 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800ac4:	83 ec 08             	sub    $0x8,%esp
  800ac7:	ff 75 0c             	pushl  0xc(%ebp)
  800aca:	53                   	push   %ebx
  800acb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ace:	ff d0                	call   *%eax
  800ad0:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800ad3:	ff 4d e4             	decl   -0x1c(%ebp)
  800ad6:	89 f0                	mov    %esi,%eax
  800ad8:	8d 70 01             	lea    0x1(%eax),%esi
  800adb:	8a 00                	mov    (%eax),%al
  800add:	0f be d8             	movsbl %al,%ebx
  800ae0:	85 db                	test   %ebx,%ebx
  800ae2:	74 24                	je     800b08 <vprintfmt+0x24b>
  800ae4:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800ae8:	78 b8                	js     800aa2 <vprintfmt+0x1e5>
  800aea:	ff 4d e0             	decl   -0x20(%ebp)
  800aed:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800af1:	79 af                	jns    800aa2 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800af3:	eb 13                	jmp    800b08 <vprintfmt+0x24b>
				putch(' ', putdat);
  800af5:	83 ec 08             	sub    $0x8,%esp
  800af8:	ff 75 0c             	pushl  0xc(%ebp)
  800afb:	6a 20                	push   $0x20
  800afd:	8b 45 08             	mov    0x8(%ebp),%eax
  800b00:	ff d0                	call   *%eax
  800b02:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b05:	ff 4d e4             	decl   -0x1c(%ebp)
  800b08:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b0c:	7f e7                	jg     800af5 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800b0e:	e9 78 01 00 00       	jmp    800c8b <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800b13:	83 ec 08             	sub    $0x8,%esp
  800b16:	ff 75 e8             	pushl  -0x18(%ebp)
  800b19:	8d 45 14             	lea    0x14(%ebp),%eax
  800b1c:	50                   	push   %eax
  800b1d:	e8 3c fd ff ff       	call   80085e <getint>
  800b22:	83 c4 10             	add    $0x10,%esp
  800b25:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b28:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800b2b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b2e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b31:	85 d2                	test   %edx,%edx
  800b33:	79 23                	jns    800b58 <vprintfmt+0x29b>
				putch('-', putdat);
  800b35:	83 ec 08             	sub    $0x8,%esp
  800b38:	ff 75 0c             	pushl  0xc(%ebp)
  800b3b:	6a 2d                	push   $0x2d
  800b3d:	8b 45 08             	mov    0x8(%ebp),%eax
  800b40:	ff d0                	call   *%eax
  800b42:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800b45:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b48:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b4b:	f7 d8                	neg    %eax
  800b4d:	83 d2 00             	adc    $0x0,%edx
  800b50:	f7 da                	neg    %edx
  800b52:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b55:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800b58:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b5f:	e9 bc 00 00 00       	jmp    800c20 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800b64:	83 ec 08             	sub    $0x8,%esp
  800b67:	ff 75 e8             	pushl  -0x18(%ebp)
  800b6a:	8d 45 14             	lea    0x14(%ebp),%eax
  800b6d:	50                   	push   %eax
  800b6e:	e8 84 fc ff ff       	call   8007f7 <getuint>
  800b73:	83 c4 10             	add    $0x10,%esp
  800b76:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b79:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800b7c:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b83:	e9 98 00 00 00       	jmp    800c20 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800b88:	83 ec 08             	sub    $0x8,%esp
  800b8b:	ff 75 0c             	pushl  0xc(%ebp)
  800b8e:	6a 58                	push   $0x58
  800b90:	8b 45 08             	mov    0x8(%ebp),%eax
  800b93:	ff d0                	call   *%eax
  800b95:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b98:	83 ec 08             	sub    $0x8,%esp
  800b9b:	ff 75 0c             	pushl  0xc(%ebp)
  800b9e:	6a 58                	push   $0x58
  800ba0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ba3:	ff d0                	call   *%eax
  800ba5:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800ba8:	83 ec 08             	sub    $0x8,%esp
  800bab:	ff 75 0c             	pushl  0xc(%ebp)
  800bae:	6a 58                	push   $0x58
  800bb0:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb3:	ff d0                	call   *%eax
  800bb5:	83 c4 10             	add    $0x10,%esp
			break;
  800bb8:	e9 ce 00 00 00       	jmp    800c8b <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800bbd:	83 ec 08             	sub    $0x8,%esp
  800bc0:	ff 75 0c             	pushl  0xc(%ebp)
  800bc3:	6a 30                	push   $0x30
  800bc5:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc8:	ff d0                	call   *%eax
  800bca:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800bcd:	83 ec 08             	sub    $0x8,%esp
  800bd0:	ff 75 0c             	pushl  0xc(%ebp)
  800bd3:	6a 78                	push   $0x78
  800bd5:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd8:	ff d0                	call   *%eax
  800bda:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800bdd:	8b 45 14             	mov    0x14(%ebp),%eax
  800be0:	83 c0 04             	add    $0x4,%eax
  800be3:	89 45 14             	mov    %eax,0x14(%ebp)
  800be6:	8b 45 14             	mov    0x14(%ebp),%eax
  800be9:	83 e8 04             	sub    $0x4,%eax
  800bec:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800bee:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bf1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800bf8:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800bff:	eb 1f                	jmp    800c20 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800c01:	83 ec 08             	sub    $0x8,%esp
  800c04:	ff 75 e8             	pushl  -0x18(%ebp)
  800c07:	8d 45 14             	lea    0x14(%ebp),%eax
  800c0a:	50                   	push   %eax
  800c0b:	e8 e7 fb ff ff       	call   8007f7 <getuint>
  800c10:	83 c4 10             	add    $0x10,%esp
  800c13:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c16:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800c19:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800c20:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800c24:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800c27:	83 ec 04             	sub    $0x4,%esp
  800c2a:	52                   	push   %edx
  800c2b:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c2e:	50                   	push   %eax
  800c2f:	ff 75 f4             	pushl  -0xc(%ebp)
  800c32:	ff 75 f0             	pushl  -0x10(%ebp)
  800c35:	ff 75 0c             	pushl  0xc(%ebp)
  800c38:	ff 75 08             	pushl  0x8(%ebp)
  800c3b:	e8 00 fb ff ff       	call   800740 <printnum>
  800c40:	83 c4 20             	add    $0x20,%esp
			break;
  800c43:	eb 46                	jmp    800c8b <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800c45:	83 ec 08             	sub    $0x8,%esp
  800c48:	ff 75 0c             	pushl  0xc(%ebp)
  800c4b:	53                   	push   %ebx
  800c4c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c4f:	ff d0                	call   *%eax
  800c51:	83 c4 10             	add    $0x10,%esp
			break;
  800c54:	eb 35                	jmp    800c8b <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800c56:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800c5d:	eb 2c                	jmp    800c8b <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800c5f:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800c66:	eb 23                	jmp    800c8b <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800c68:	83 ec 08             	sub    $0x8,%esp
  800c6b:	ff 75 0c             	pushl  0xc(%ebp)
  800c6e:	6a 25                	push   $0x25
  800c70:	8b 45 08             	mov    0x8(%ebp),%eax
  800c73:	ff d0                	call   *%eax
  800c75:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800c78:	ff 4d 10             	decl   0x10(%ebp)
  800c7b:	eb 03                	jmp    800c80 <vprintfmt+0x3c3>
  800c7d:	ff 4d 10             	decl   0x10(%ebp)
  800c80:	8b 45 10             	mov    0x10(%ebp),%eax
  800c83:	48                   	dec    %eax
  800c84:	8a 00                	mov    (%eax),%al
  800c86:	3c 25                	cmp    $0x25,%al
  800c88:	75 f3                	jne    800c7d <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800c8a:	90                   	nop
		}
	}
  800c8b:	e9 35 fc ff ff       	jmp    8008c5 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800c90:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800c91:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800c94:	5b                   	pop    %ebx
  800c95:	5e                   	pop    %esi
  800c96:	5d                   	pop    %ebp
  800c97:	c3                   	ret    

00800c98 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800c98:	55                   	push   %ebp
  800c99:	89 e5                	mov    %esp,%ebp
  800c9b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800c9e:	8d 45 10             	lea    0x10(%ebp),%eax
  800ca1:	83 c0 04             	add    $0x4,%eax
  800ca4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800ca7:	8b 45 10             	mov    0x10(%ebp),%eax
  800caa:	ff 75 f4             	pushl  -0xc(%ebp)
  800cad:	50                   	push   %eax
  800cae:	ff 75 0c             	pushl  0xc(%ebp)
  800cb1:	ff 75 08             	pushl  0x8(%ebp)
  800cb4:	e8 04 fc ff ff       	call   8008bd <vprintfmt>
  800cb9:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800cbc:	90                   	nop
  800cbd:	c9                   	leave  
  800cbe:	c3                   	ret    

00800cbf <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800cbf:	55                   	push   %ebp
  800cc0:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800cc2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cc5:	8b 40 08             	mov    0x8(%eax),%eax
  800cc8:	8d 50 01             	lea    0x1(%eax),%edx
  800ccb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cce:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800cd1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cd4:	8b 10                	mov    (%eax),%edx
  800cd6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cd9:	8b 40 04             	mov    0x4(%eax),%eax
  800cdc:	39 c2                	cmp    %eax,%edx
  800cde:	73 12                	jae    800cf2 <sprintputch+0x33>
		*b->buf++ = ch;
  800ce0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ce3:	8b 00                	mov    (%eax),%eax
  800ce5:	8d 48 01             	lea    0x1(%eax),%ecx
  800ce8:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ceb:	89 0a                	mov    %ecx,(%edx)
  800ced:	8b 55 08             	mov    0x8(%ebp),%edx
  800cf0:	88 10                	mov    %dl,(%eax)
}
  800cf2:	90                   	nop
  800cf3:	5d                   	pop    %ebp
  800cf4:	c3                   	ret    

00800cf5 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800cf5:	55                   	push   %ebp
  800cf6:	89 e5                	mov    %esp,%ebp
  800cf8:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800cfb:	8b 45 08             	mov    0x8(%ebp),%eax
  800cfe:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800d01:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d04:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d07:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0a:	01 d0                	add    %edx,%eax
  800d0c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d0f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800d16:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800d1a:	74 06                	je     800d22 <vsnprintf+0x2d>
  800d1c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d20:	7f 07                	jg     800d29 <vsnprintf+0x34>
		return -E_INVAL;
  800d22:	b8 03 00 00 00       	mov    $0x3,%eax
  800d27:	eb 20                	jmp    800d49 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800d29:	ff 75 14             	pushl  0x14(%ebp)
  800d2c:	ff 75 10             	pushl  0x10(%ebp)
  800d2f:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800d32:	50                   	push   %eax
  800d33:	68 bf 0c 80 00       	push   $0x800cbf
  800d38:	e8 80 fb ff ff       	call   8008bd <vprintfmt>
  800d3d:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800d40:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d43:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800d46:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800d49:	c9                   	leave  
  800d4a:	c3                   	ret    

00800d4b <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800d4b:	55                   	push   %ebp
  800d4c:	89 e5                	mov    %esp,%ebp
  800d4e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800d51:	8d 45 10             	lea    0x10(%ebp),%eax
  800d54:	83 c0 04             	add    $0x4,%eax
  800d57:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800d5a:	8b 45 10             	mov    0x10(%ebp),%eax
  800d5d:	ff 75 f4             	pushl  -0xc(%ebp)
  800d60:	50                   	push   %eax
  800d61:	ff 75 0c             	pushl  0xc(%ebp)
  800d64:	ff 75 08             	pushl  0x8(%ebp)
  800d67:	e8 89 ff ff ff       	call   800cf5 <vsnprintf>
  800d6c:	83 c4 10             	add    $0x10,%esp
  800d6f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800d72:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d75:	c9                   	leave  
  800d76:	c3                   	ret    

00800d77 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d77:	55                   	push   %ebp
  800d78:	89 e5                	mov    %esp,%ebp
  800d7a:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d7d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d84:	eb 06                	jmp    800d8c <strlen+0x15>
		n++;
  800d86:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800d89:	ff 45 08             	incl   0x8(%ebp)
  800d8c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d8f:	8a 00                	mov    (%eax),%al
  800d91:	84 c0                	test   %al,%al
  800d93:	75 f1                	jne    800d86 <strlen+0xf>
		n++;
	return n;
  800d95:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d98:	c9                   	leave  
  800d99:	c3                   	ret    

00800d9a <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800d9a:	55                   	push   %ebp
  800d9b:	89 e5                	mov    %esp,%ebp
  800d9d:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800da0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800da7:	eb 09                	jmp    800db2 <strnlen+0x18>
		n++;
  800da9:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800dac:	ff 45 08             	incl   0x8(%ebp)
  800daf:	ff 4d 0c             	decl   0xc(%ebp)
  800db2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800db6:	74 09                	je     800dc1 <strnlen+0x27>
  800db8:	8b 45 08             	mov    0x8(%ebp),%eax
  800dbb:	8a 00                	mov    (%eax),%al
  800dbd:	84 c0                	test   %al,%al
  800dbf:	75 e8                	jne    800da9 <strnlen+0xf>
		n++;
	return n;
  800dc1:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800dc4:	c9                   	leave  
  800dc5:	c3                   	ret    

00800dc6 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800dc6:	55                   	push   %ebp
  800dc7:	89 e5                	mov    %esp,%ebp
  800dc9:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800dcc:	8b 45 08             	mov    0x8(%ebp),%eax
  800dcf:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800dd2:	90                   	nop
  800dd3:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd6:	8d 50 01             	lea    0x1(%eax),%edx
  800dd9:	89 55 08             	mov    %edx,0x8(%ebp)
  800ddc:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ddf:	8d 4a 01             	lea    0x1(%edx),%ecx
  800de2:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800de5:	8a 12                	mov    (%edx),%dl
  800de7:	88 10                	mov    %dl,(%eax)
  800de9:	8a 00                	mov    (%eax),%al
  800deb:	84 c0                	test   %al,%al
  800ded:	75 e4                	jne    800dd3 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800def:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800df2:	c9                   	leave  
  800df3:	c3                   	ret    

00800df4 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800df4:	55                   	push   %ebp
  800df5:	89 e5                	mov    %esp,%ebp
  800df7:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800dfa:	8b 45 08             	mov    0x8(%ebp),%eax
  800dfd:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800e00:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e07:	eb 1f                	jmp    800e28 <strncpy+0x34>
		*dst++ = *src;
  800e09:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0c:	8d 50 01             	lea    0x1(%eax),%edx
  800e0f:	89 55 08             	mov    %edx,0x8(%ebp)
  800e12:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e15:	8a 12                	mov    (%edx),%dl
  800e17:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800e19:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e1c:	8a 00                	mov    (%eax),%al
  800e1e:	84 c0                	test   %al,%al
  800e20:	74 03                	je     800e25 <strncpy+0x31>
			src++;
  800e22:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800e25:	ff 45 fc             	incl   -0x4(%ebp)
  800e28:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e2b:	3b 45 10             	cmp    0x10(%ebp),%eax
  800e2e:	72 d9                	jb     800e09 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800e30:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800e33:	c9                   	leave  
  800e34:	c3                   	ret    

00800e35 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800e35:	55                   	push   %ebp
  800e36:	89 e5                	mov    %esp,%ebp
  800e38:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800e3b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800e41:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e45:	74 30                	je     800e77 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800e47:	eb 16                	jmp    800e5f <strlcpy+0x2a>
			*dst++ = *src++;
  800e49:	8b 45 08             	mov    0x8(%ebp),%eax
  800e4c:	8d 50 01             	lea    0x1(%eax),%edx
  800e4f:	89 55 08             	mov    %edx,0x8(%ebp)
  800e52:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e55:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e58:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e5b:	8a 12                	mov    (%edx),%dl
  800e5d:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e5f:	ff 4d 10             	decl   0x10(%ebp)
  800e62:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e66:	74 09                	je     800e71 <strlcpy+0x3c>
  800e68:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e6b:	8a 00                	mov    (%eax),%al
  800e6d:	84 c0                	test   %al,%al
  800e6f:	75 d8                	jne    800e49 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e71:	8b 45 08             	mov    0x8(%ebp),%eax
  800e74:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e77:	8b 55 08             	mov    0x8(%ebp),%edx
  800e7a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e7d:	29 c2                	sub    %eax,%edx
  800e7f:	89 d0                	mov    %edx,%eax
}
  800e81:	c9                   	leave  
  800e82:	c3                   	ret    

00800e83 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e83:	55                   	push   %ebp
  800e84:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e86:	eb 06                	jmp    800e8e <strcmp+0xb>
		p++, q++;
  800e88:	ff 45 08             	incl   0x8(%ebp)
  800e8b:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800e8e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e91:	8a 00                	mov    (%eax),%al
  800e93:	84 c0                	test   %al,%al
  800e95:	74 0e                	je     800ea5 <strcmp+0x22>
  800e97:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9a:	8a 10                	mov    (%eax),%dl
  800e9c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e9f:	8a 00                	mov    (%eax),%al
  800ea1:	38 c2                	cmp    %al,%dl
  800ea3:	74 e3                	je     800e88 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800ea5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea8:	8a 00                	mov    (%eax),%al
  800eaa:	0f b6 d0             	movzbl %al,%edx
  800ead:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eb0:	8a 00                	mov    (%eax),%al
  800eb2:	0f b6 c0             	movzbl %al,%eax
  800eb5:	29 c2                	sub    %eax,%edx
  800eb7:	89 d0                	mov    %edx,%eax
}
  800eb9:	5d                   	pop    %ebp
  800eba:	c3                   	ret    

00800ebb <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800ebb:	55                   	push   %ebp
  800ebc:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800ebe:	eb 09                	jmp    800ec9 <strncmp+0xe>
		n--, p++, q++;
  800ec0:	ff 4d 10             	decl   0x10(%ebp)
  800ec3:	ff 45 08             	incl   0x8(%ebp)
  800ec6:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800ec9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ecd:	74 17                	je     800ee6 <strncmp+0x2b>
  800ecf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed2:	8a 00                	mov    (%eax),%al
  800ed4:	84 c0                	test   %al,%al
  800ed6:	74 0e                	je     800ee6 <strncmp+0x2b>
  800ed8:	8b 45 08             	mov    0x8(%ebp),%eax
  800edb:	8a 10                	mov    (%eax),%dl
  800edd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ee0:	8a 00                	mov    (%eax),%al
  800ee2:	38 c2                	cmp    %al,%dl
  800ee4:	74 da                	je     800ec0 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800ee6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800eea:	75 07                	jne    800ef3 <strncmp+0x38>
		return 0;
  800eec:	b8 00 00 00 00       	mov    $0x0,%eax
  800ef1:	eb 14                	jmp    800f07 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800ef3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef6:	8a 00                	mov    (%eax),%al
  800ef8:	0f b6 d0             	movzbl %al,%edx
  800efb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800efe:	8a 00                	mov    (%eax),%al
  800f00:	0f b6 c0             	movzbl %al,%eax
  800f03:	29 c2                	sub    %eax,%edx
  800f05:	89 d0                	mov    %edx,%eax
}
  800f07:	5d                   	pop    %ebp
  800f08:	c3                   	ret    

00800f09 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800f09:	55                   	push   %ebp
  800f0a:	89 e5                	mov    %esp,%ebp
  800f0c:	83 ec 04             	sub    $0x4,%esp
  800f0f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f12:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f15:	eb 12                	jmp    800f29 <strchr+0x20>
		if (*s == c)
  800f17:	8b 45 08             	mov    0x8(%ebp),%eax
  800f1a:	8a 00                	mov    (%eax),%al
  800f1c:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f1f:	75 05                	jne    800f26 <strchr+0x1d>
			return (char *) s;
  800f21:	8b 45 08             	mov    0x8(%ebp),%eax
  800f24:	eb 11                	jmp    800f37 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800f26:	ff 45 08             	incl   0x8(%ebp)
  800f29:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2c:	8a 00                	mov    (%eax),%al
  800f2e:	84 c0                	test   %al,%al
  800f30:	75 e5                	jne    800f17 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800f32:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f37:	c9                   	leave  
  800f38:	c3                   	ret    

00800f39 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800f39:	55                   	push   %ebp
  800f3a:	89 e5                	mov    %esp,%ebp
  800f3c:	83 ec 04             	sub    $0x4,%esp
  800f3f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f42:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f45:	eb 0d                	jmp    800f54 <strfind+0x1b>
		if (*s == c)
  800f47:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4a:	8a 00                	mov    (%eax),%al
  800f4c:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f4f:	74 0e                	je     800f5f <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f51:	ff 45 08             	incl   0x8(%ebp)
  800f54:	8b 45 08             	mov    0x8(%ebp),%eax
  800f57:	8a 00                	mov    (%eax),%al
  800f59:	84 c0                	test   %al,%al
  800f5b:	75 ea                	jne    800f47 <strfind+0xe>
  800f5d:	eb 01                	jmp    800f60 <strfind+0x27>
		if (*s == c)
			break;
  800f5f:	90                   	nop
	return (char *) s;
  800f60:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f63:	c9                   	leave  
  800f64:	c3                   	ret    

00800f65 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f65:	55                   	push   %ebp
  800f66:	89 e5                	mov    %esp,%ebp
  800f68:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f6b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f71:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f75:	76 63                	jbe    800fda <memset+0x75>
		uint64 data_block = c;
  800f77:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f7a:	99                   	cltd   
  800f7b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f7e:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f81:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f84:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f87:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800f8b:	c1 e0 08             	shl    $0x8,%eax
  800f8e:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f91:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800f94:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f97:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f9a:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800f9e:	c1 e0 10             	shl    $0x10,%eax
  800fa1:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fa4:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800fa7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800faa:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fad:	89 c2                	mov    %eax,%edx
  800faf:	b8 00 00 00 00       	mov    $0x0,%eax
  800fb4:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fb7:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800fba:	eb 18                	jmp    800fd4 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800fbc:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800fbf:	8d 41 08             	lea    0x8(%ecx),%eax
  800fc2:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800fc5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fc8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fcb:	89 01                	mov    %eax,(%ecx)
  800fcd:	89 51 04             	mov    %edx,0x4(%ecx)
  800fd0:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800fd4:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fd8:	77 e2                	ja     800fbc <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800fda:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fde:	74 23                	je     801003 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800fe0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fe3:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800fe6:	eb 0e                	jmp    800ff6 <memset+0x91>
			*p8++ = (uint8)c;
  800fe8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800feb:	8d 50 01             	lea    0x1(%eax),%edx
  800fee:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800ff1:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ff4:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800ff6:	8b 45 10             	mov    0x10(%ebp),%eax
  800ff9:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ffc:	89 55 10             	mov    %edx,0x10(%ebp)
  800fff:	85 c0                	test   %eax,%eax
  801001:	75 e5                	jne    800fe8 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801003:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801006:	c9                   	leave  
  801007:	c3                   	ret    

00801008 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801008:	55                   	push   %ebp
  801009:	89 e5                	mov    %esp,%ebp
  80100b:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80100e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801011:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801014:	8b 45 08             	mov    0x8(%ebp),%eax
  801017:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  80101a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80101e:	76 24                	jbe    801044 <memcpy+0x3c>
		while(n >= 8){
  801020:	eb 1c                	jmp    80103e <memcpy+0x36>
			*d64 = *s64;
  801022:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801025:	8b 50 04             	mov    0x4(%eax),%edx
  801028:	8b 00                	mov    (%eax),%eax
  80102a:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80102d:	89 01                	mov    %eax,(%ecx)
  80102f:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801032:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801036:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  80103a:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80103e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801042:	77 de                	ja     801022 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801044:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801048:	74 31                	je     80107b <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80104a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80104d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801050:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801053:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801056:	eb 16                	jmp    80106e <memcpy+0x66>
			*d8++ = *s8++;
  801058:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80105b:	8d 50 01             	lea    0x1(%eax),%edx
  80105e:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801061:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801064:	8d 4a 01             	lea    0x1(%edx),%ecx
  801067:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80106a:	8a 12                	mov    (%edx),%dl
  80106c:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80106e:	8b 45 10             	mov    0x10(%ebp),%eax
  801071:	8d 50 ff             	lea    -0x1(%eax),%edx
  801074:	89 55 10             	mov    %edx,0x10(%ebp)
  801077:	85 c0                	test   %eax,%eax
  801079:	75 dd                	jne    801058 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80107b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80107e:	c9                   	leave  
  80107f:	c3                   	ret    

00801080 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801080:	55                   	push   %ebp
  801081:	89 e5                	mov    %esp,%ebp
  801083:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801086:	8b 45 0c             	mov    0xc(%ebp),%eax
  801089:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80108c:	8b 45 08             	mov    0x8(%ebp),%eax
  80108f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801092:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801095:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801098:	73 50                	jae    8010ea <memmove+0x6a>
  80109a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80109d:	8b 45 10             	mov    0x10(%ebp),%eax
  8010a0:	01 d0                	add    %edx,%eax
  8010a2:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010a5:	76 43                	jbe    8010ea <memmove+0x6a>
		s += n;
  8010a7:	8b 45 10             	mov    0x10(%ebp),%eax
  8010aa:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8010ad:	8b 45 10             	mov    0x10(%ebp),%eax
  8010b0:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8010b3:	eb 10                	jmp    8010c5 <memmove+0x45>
			*--d = *--s;
  8010b5:	ff 4d f8             	decl   -0x8(%ebp)
  8010b8:	ff 4d fc             	decl   -0x4(%ebp)
  8010bb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010be:	8a 10                	mov    (%eax),%dl
  8010c0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010c3:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8010c5:	8b 45 10             	mov    0x10(%ebp),%eax
  8010c8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010cb:	89 55 10             	mov    %edx,0x10(%ebp)
  8010ce:	85 c0                	test   %eax,%eax
  8010d0:	75 e3                	jne    8010b5 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8010d2:	eb 23                	jmp    8010f7 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8010d4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010d7:	8d 50 01             	lea    0x1(%eax),%edx
  8010da:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010dd:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010e0:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010e3:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8010e6:	8a 12                	mov    (%edx),%dl
  8010e8:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8010ea:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ed:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010f0:	89 55 10             	mov    %edx,0x10(%ebp)
  8010f3:	85 c0                	test   %eax,%eax
  8010f5:	75 dd                	jne    8010d4 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8010f7:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010fa:	c9                   	leave  
  8010fb:	c3                   	ret    

008010fc <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8010fc:	55                   	push   %ebp
  8010fd:	89 e5                	mov    %esp,%ebp
  8010ff:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801102:	8b 45 08             	mov    0x8(%ebp),%eax
  801105:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801108:	8b 45 0c             	mov    0xc(%ebp),%eax
  80110b:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80110e:	eb 2a                	jmp    80113a <memcmp+0x3e>
		if (*s1 != *s2)
  801110:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801113:	8a 10                	mov    (%eax),%dl
  801115:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801118:	8a 00                	mov    (%eax),%al
  80111a:	38 c2                	cmp    %al,%dl
  80111c:	74 16                	je     801134 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80111e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801121:	8a 00                	mov    (%eax),%al
  801123:	0f b6 d0             	movzbl %al,%edx
  801126:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801129:	8a 00                	mov    (%eax),%al
  80112b:	0f b6 c0             	movzbl %al,%eax
  80112e:	29 c2                	sub    %eax,%edx
  801130:	89 d0                	mov    %edx,%eax
  801132:	eb 18                	jmp    80114c <memcmp+0x50>
		s1++, s2++;
  801134:	ff 45 fc             	incl   -0x4(%ebp)
  801137:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80113a:	8b 45 10             	mov    0x10(%ebp),%eax
  80113d:	8d 50 ff             	lea    -0x1(%eax),%edx
  801140:	89 55 10             	mov    %edx,0x10(%ebp)
  801143:	85 c0                	test   %eax,%eax
  801145:	75 c9                	jne    801110 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801147:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80114c:	c9                   	leave  
  80114d:	c3                   	ret    

0080114e <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80114e:	55                   	push   %ebp
  80114f:	89 e5                	mov    %esp,%ebp
  801151:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801154:	8b 55 08             	mov    0x8(%ebp),%edx
  801157:	8b 45 10             	mov    0x10(%ebp),%eax
  80115a:	01 d0                	add    %edx,%eax
  80115c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80115f:	eb 15                	jmp    801176 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801161:	8b 45 08             	mov    0x8(%ebp),%eax
  801164:	8a 00                	mov    (%eax),%al
  801166:	0f b6 d0             	movzbl %al,%edx
  801169:	8b 45 0c             	mov    0xc(%ebp),%eax
  80116c:	0f b6 c0             	movzbl %al,%eax
  80116f:	39 c2                	cmp    %eax,%edx
  801171:	74 0d                	je     801180 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801173:	ff 45 08             	incl   0x8(%ebp)
  801176:	8b 45 08             	mov    0x8(%ebp),%eax
  801179:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80117c:	72 e3                	jb     801161 <memfind+0x13>
  80117e:	eb 01                	jmp    801181 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801180:	90                   	nop
	return (void *) s;
  801181:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801184:	c9                   	leave  
  801185:	c3                   	ret    

00801186 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801186:	55                   	push   %ebp
  801187:	89 e5                	mov    %esp,%ebp
  801189:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80118c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801193:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80119a:	eb 03                	jmp    80119f <strtol+0x19>
		s++;
  80119c:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80119f:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a2:	8a 00                	mov    (%eax),%al
  8011a4:	3c 20                	cmp    $0x20,%al
  8011a6:	74 f4                	je     80119c <strtol+0x16>
  8011a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ab:	8a 00                	mov    (%eax),%al
  8011ad:	3c 09                	cmp    $0x9,%al
  8011af:	74 eb                	je     80119c <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8011b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b4:	8a 00                	mov    (%eax),%al
  8011b6:	3c 2b                	cmp    $0x2b,%al
  8011b8:	75 05                	jne    8011bf <strtol+0x39>
		s++;
  8011ba:	ff 45 08             	incl   0x8(%ebp)
  8011bd:	eb 13                	jmp    8011d2 <strtol+0x4c>
	else if (*s == '-')
  8011bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c2:	8a 00                	mov    (%eax),%al
  8011c4:	3c 2d                	cmp    $0x2d,%al
  8011c6:	75 0a                	jne    8011d2 <strtol+0x4c>
		s++, neg = 1;
  8011c8:	ff 45 08             	incl   0x8(%ebp)
  8011cb:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8011d2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011d6:	74 06                	je     8011de <strtol+0x58>
  8011d8:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8011dc:	75 20                	jne    8011fe <strtol+0x78>
  8011de:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e1:	8a 00                	mov    (%eax),%al
  8011e3:	3c 30                	cmp    $0x30,%al
  8011e5:	75 17                	jne    8011fe <strtol+0x78>
  8011e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ea:	40                   	inc    %eax
  8011eb:	8a 00                	mov    (%eax),%al
  8011ed:	3c 78                	cmp    $0x78,%al
  8011ef:	75 0d                	jne    8011fe <strtol+0x78>
		s += 2, base = 16;
  8011f1:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8011f5:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8011fc:	eb 28                	jmp    801226 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8011fe:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801202:	75 15                	jne    801219 <strtol+0x93>
  801204:	8b 45 08             	mov    0x8(%ebp),%eax
  801207:	8a 00                	mov    (%eax),%al
  801209:	3c 30                	cmp    $0x30,%al
  80120b:	75 0c                	jne    801219 <strtol+0x93>
		s++, base = 8;
  80120d:	ff 45 08             	incl   0x8(%ebp)
  801210:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801217:	eb 0d                	jmp    801226 <strtol+0xa0>
	else if (base == 0)
  801219:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80121d:	75 07                	jne    801226 <strtol+0xa0>
		base = 10;
  80121f:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801226:	8b 45 08             	mov    0x8(%ebp),%eax
  801229:	8a 00                	mov    (%eax),%al
  80122b:	3c 2f                	cmp    $0x2f,%al
  80122d:	7e 19                	jle    801248 <strtol+0xc2>
  80122f:	8b 45 08             	mov    0x8(%ebp),%eax
  801232:	8a 00                	mov    (%eax),%al
  801234:	3c 39                	cmp    $0x39,%al
  801236:	7f 10                	jg     801248 <strtol+0xc2>
			dig = *s - '0';
  801238:	8b 45 08             	mov    0x8(%ebp),%eax
  80123b:	8a 00                	mov    (%eax),%al
  80123d:	0f be c0             	movsbl %al,%eax
  801240:	83 e8 30             	sub    $0x30,%eax
  801243:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801246:	eb 42                	jmp    80128a <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801248:	8b 45 08             	mov    0x8(%ebp),%eax
  80124b:	8a 00                	mov    (%eax),%al
  80124d:	3c 60                	cmp    $0x60,%al
  80124f:	7e 19                	jle    80126a <strtol+0xe4>
  801251:	8b 45 08             	mov    0x8(%ebp),%eax
  801254:	8a 00                	mov    (%eax),%al
  801256:	3c 7a                	cmp    $0x7a,%al
  801258:	7f 10                	jg     80126a <strtol+0xe4>
			dig = *s - 'a' + 10;
  80125a:	8b 45 08             	mov    0x8(%ebp),%eax
  80125d:	8a 00                	mov    (%eax),%al
  80125f:	0f be c0             	movsbl %al,%eax
  801262:	83 e8 57             	sub    $0x57,%eax
  801265:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801268:	eb 20                	jmp    80128a <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80126a:	8b 45 08             	mov    0x8(%ebp),%eax
  80126d:	8a 00                	mov    (%eax),%al
  80126f:	3c 40                	cmp    $0x40,%al
  801271:	7e 39                	jle    8012ac <strtol+0x126>
  801273:	8b 45 08             	mov    0x8(%ebp),%eax
  801276:	8a 00                	mov    (%eax),%al
  801278:	3c 5a                	cmp    $0x5a,%al
  80127a:	7f 30                	jg     8012ac <strtol+0x126>
			dig = *s - 'A' + 10;
  80127c:	8b 45 08             	mov    0x8(%ebp),%eax
  80127f:	8a 00                	mov    (%eax),%al
  801281:	0f be c0             	movsbl %al,%eax
  801284:	83 e8 37             	sub    $0x37,%eax
  801287:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80128a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80128d:	3b 45 10             	cmp    0x10(%ebp),%eax
  801290:	7d 19                	jge    8012ab <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801292:	ff 45 08             	incl   0x8(%ebp)
  801295:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801298:	0f af 45 10          	imul   0x10(%ebp),%eax
  80129c:	89 c2                	mov    %eax,%edx
  80129e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012a1:	01 d0                	add    %edx,%eax
  8012a3:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8012a6:	e9 7b ff ff ff       	jmp    801226 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8012ab:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8012ac:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8012b0:	74 08                	je     8012ba <strtol+0x134>
		*endptr = (char *) s;
  8012b2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b5:	8b 55 08             	mov    0x8(%ebp),%edx
  8012b8:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8012ba:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012be:	74 07                	je     8012c7 <strtol+0x141>
  8012c0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012c3:	f7 d8                	neg    %eax
  8012c5:	eb 03                	jmp    8012ca <strtol+0x144>
  8012c7:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012ca:	c9                   	leave  
  8012cb:	c3                   	ret    

008012cc <ltostr>:

void
ltostr(long value, char *str)
{
  8012cc:	55                   	push   %ebp
  8012cd:	89 e5                	mov    %esp,%ebp
  8012cf:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8012d2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8012d9:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8012e0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012e4:	79 13                	jns    8012f9 <ltostr+0x2d>
	{
		neg = 1;
  8012e6:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8012ed:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012f0:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8012f3:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8012f6:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8012f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012fc:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801301:	99                   	cltd   
  801302:	f7 f9                	idiv   %ecx
  801304:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801307:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80130a:	8d 50 01             	lea    0x1(%eax),%edx
  80130d:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801310:	89 c2                	mov    %eax,%edx
  801312:	8b 45 0c             	mov    0xc(%ebp),%eax
  801315:	01 d0                	add    %edx,%eax
  801317:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80131a:	83 c2 30             	add    $0x30,%edx
  80131d:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80131f:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801322:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801327:	f7 e9                	imul   %ecx
  801329:	c1 fa 02             	sar    $0x2,%edx
  80132c:	89 c8                	mov    %ecx,%eax
  80132e:	c1 f8 1f             	sar    $0x1f,%eax
  801331:	29 c2                	sub    %eax,%edx
  801333:	89 d0                	mov    %edx,%eax
  801335:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801338:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80133c:	75 bb                	jne    8012f9 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80133e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801345:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801348:	48                   	dec    %eax
  801349:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80134c:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801350:	74 3d                	je     80138f <ltostr+0xc3>
		start = 1 ;
  801352:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801359:	eb 34                	jmp    80138f <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80135b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80135e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801361:	01 d0                	add    %edx,%eax
  801363:	8a 00                	mov    (%eax),%al
  801365:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801368:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80136b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80136e:	01 c2                	add    %eax,%edx
  801370:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801373:	8b 45 0c             	mov    0xc(%ebp),%eax
  801376:	01 c8                	add    %ecx,%eax
  801378:	8a 00                	mov    (%eax),%al
  80137a:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80137c:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80137f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801382:	01 c2                	add    %eax,%edx
  801384:	8a 45 eb             	mov    -0x15(%ebp),%al
  801387:	88 02                	mov    %al,(%edx)
		start++ ;
  801389:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80138c:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80138f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801392:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801395:	7c c4                	jl     80135b <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801397:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80139a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80139d:	01 d0                	add    %edx,%eax
  80139f:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8013a2:	90                   	nop
  8013a3:	c9                   	leave  
  8013a4:	c3                   	ret    

008013a5 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8013a5:	55                   	push   %ebp
  8013a6:	89 e5                	mov    %esp,%ebp
  8013a8:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8013ab:	ff 75 08             	pushl  0x8(%ebp)
  8013ae:	e8 c4 f9 ff ff       	call   800d77 <strlen>
  8013b3:	83 c4 04             	add    $0x4,%esp
  8013b6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8013b9:	ff 75 0c             	pushl  0xc(%ebp)
  8013bc:	e8 b6 f9 ff ff       	call   800d77 <strlen>
  8013c1:	83 c4 04             	add    $0x4,%esp
  8013c4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8013c7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8013ce:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013d5:	eb 17                	jmp    8013ee <strcconcat+0x49>
		final[s] = str1[s] ;
  8013d7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013da:	8b 45 10             	mov    0x10(%ebp),%eax
  8013dd:	01 c2                	add    %eax,%edx
  8013df:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8013e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e5:	01 c8                	add    %ecx,%eax
  8013e7:	8a 00                	mov    (%eax),%al
  8013e9:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8013eb:	ff 45 fc             	incl   -0x4(%ebp)
  8013ee:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013f1:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8013f4:	7c e1                	jl     8013d7 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8013f6:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8013fd:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801404:	eb 1f                	jmp    801425 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801406:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801409:	8d 50 01             	lea    0x1(%eax),%edx
  80140c:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80140f:	89 c2                	mov    %eax,%edx
  801411:	8b 45 10             	mov    0x10(%ebp),%eax
  801414:	01 c2                	add    %eax,%edx
  801416:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801419:	8b 45 0c             	mov    0xc(%ebp),%eax
  80141c:	01 c8                	add    %ecx,%eax
  80141e:	8a 00                	mov    (%eax),%al
  801420:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801422:	ff 45 f8             	incl   -0x8(%ebp)
  801425:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801428:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80142b:	7c d9                	jl     801406 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80142d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801430:	8b 45 10             	mov    0x10(%ebp),%eax
  801433:	01 d0                	add    %edx,%eax
  801435:	c6 00 00             	movb   $0x0,(%eax)
}
  801438:	90                   	nop
  801439:	c9                   	leave  
  80143a:	c3                   	ret    

0080143b <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80143b:	55                   	push   %ebp
  80143c:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80143e:	8b 45 14             	mov    0x14(%ebp),%eax
  801441:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801447:	8b 45 14             	mov    0x14(%ebp),%eax
  80144a:	8b 00                	mov    (%eax),%eax
  80144c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801453:	8b 45 10             	mov    0x10(%ebp),%eax
  801456:	01 d0                	add    %edx,%eax
  801458:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80145e:	eb 0c                	jmp    80146c <strsplit+0x31>
			*string++ = 0;
  801460:	8b 45 08             	mov    0x8(%ebp),%eax
  801463:	8d 50 01             	lea    0x1(%eax),%edx
  801466:	89 55 08             	mov    %edx,0x8(%ebp)
  801469:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80146c:	8b 45 08             	mov    0x8(%ebp),%eax
  80146f:	8a 00                	mov    (%eax),%al
  801471:	84 c0                	test   %al,%al
  801473:	74 18                	je     80148d <strsplit+0x52>
  801475:	8b 45 08             	mov    0x8(%ebp),%eax
  801478:	8a 00                	mov    (%eax),%al
  80147a:	0f be c0             	movsbl %al,%eax
  80147d:	50                   	push   %eax
  80147e:	ff 75 0c             	pushl  0xc(%ebp)
  801481:	e8 83 fa ff ff       	call   800f09 <strchr>
  801486:	83 c4 08             	add    $0x8,%esp
  801489:	85 c0                	test   %eax,%eax
  80148b:	75 d3                	jne    801460 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  80148d:	8b 45 08             	mov    0x8(%ebp),%eax
  801490:	8a 00                	mov    (%eax),%al
  801492:	84 c0                	test   %al,%al
  801494:	74 5a                	je     8014f0 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801496:	8b 45 14             	mov    0x14(%ebp),%eax
  801499:	8b 00                	mov    (%eax),%eax
  80149b:	83 f8 0f             	cmp    $0xf,%eax
  80149e:	75 07                	jne    8014a7 <strsplit+0x6c>
		{
			return 0;
  8014a0:	b8 00 00 00 00       	mov    $0x0,%eax
  8014a5:	eb 66                	jmp    80150d <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8014a7:	8b 45 14             	mov    0x14(%ebp),%eax
  8014aa:	8b 00                	mov    (%eax),%eax
  8014ac:	8d 48 01             	lea    0x1(%eax),%ecx
  8014af:	8b 55 14             	mov    0x14(%ebp),%edx
  8014b2:	89 0a                	mov    %ecx,(%edx)
  8014b4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014bb:	8b 45 10             	mov    0x10(%ebp),%eax
  8014be:	01 c2                	add    %eax,%edx
  8014c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c3:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014c5:	eb 03                	jmp    8014ca <strsplit+0x8f>
			string++;
  8014c7:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8014cd:	8a 00                	mov    (%eax),%al
  8014cf:	84 c0                	test   %al,%al
  8014d1:	74 8b                	je     80145e <strsplit+0x23>
  8014d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d6:	8a 00                	mov    (%eax),%al
  8014d8:	0f be c0             	movsbl %al,%eax
  8014db:	50                   	push   %eax
  8014dc:	ff 75 0c             	pushl  0xc(%ebp)
  8014df:	e8 25 fa ff ff       	call   800f09 <strchr>
  8014e4:	83 c4 08             	add    $0x8,%esp
  8014e7:	85 c0                	test   %eax,%eax
  8014e9:	74 dc                	je     8014c7 <strsplit+0x8c>
			string++;
	}
  8014eb:	e9 6e ff ff ff       	jmp    80145e <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8014f0:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8014f1:	8b 45 14             	mov    0x14(%ebp),%eax
  8014f4:	8b 00                	mov    (%eax),%eax
  8014f6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014fd:	8b 45 10             	mov    0x10(%ebp),%eax
  801500:	01 d0                	add    %edx,%eax
  801502:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801508:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80150d:	c9                   	leave  
  80150e:	c3                   	ret    

0080150f <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80150f:	55                   	push   %ebp
  801510:	89 e5                	mov    %esp,%ebp
  801512:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801515:	8b 45 08             	mov    0x8(%ebp),%eax
  801518:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80151b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801522:	eb 4a                	jmp    80156e <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801524:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801527:	8b 45 08             	mov    0x8(%ebp),%eax
  80152a:	01 c2                	add    %eax,%edx
  80152c:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80152f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801532:	01 c8                	add    %ecx,%eax
  801534:	8a 00                	mov    (%eax),%al
  801536:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801538:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80153b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80153e:	01 d0                	add    %edx,%eax
  801540:	8a 00                	mov    (%eax),%al
  801542:	3c 40                	cmp    $0x40,%al
  801544:	7e 25                	jle    80156b <str2lower+0x5c>
  801546:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801549:	8b 45 0c             	mov    0xc(%ebp),%eax
  80154c:	01 d0                	add    %edx,%eax
  80154e:	8a 00                	mov    (%eax),%al
  801550:	3c 5a                	cmp    $0x5a,%al
  801552:	7f 17                	jg     80156b <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801554:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801557:	8b 45 08             	mov    0x8(%ebp),%eax
  80155a:	01 d0                	add    %edx,%eax
  80155c:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80155f:	8b 55 08             	mov    0x8(%ebp),%edx
  801562:	01 ca                	add    %ecx,%edx
  801564:	8a 12                	mov    (%edx),%dl
  801566:	83 c2 20             	add    $0x20,%edx
  801569:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80156b:	ff 45 fc             	incl   -0x4(%ebp)
  80156e:	ff 75 0c             	pushl  0xc(%ebp)
  801571:	e8 01 f8 ff ff       	call   800d77 <strlen>
  801576:	83 c4 04             	add    $0x4,%esp
  801579:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80157c:	7f a6                	jg     801524 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  80157e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801581:	c9                   	leave  
  801582:	c3                   	ret    

00801583 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801583:	55                   	push   %ebp
  801584:	89 e5                	mov    %esp,%ebp
  801586:	57                   	push   %edi
  801587:	56                   	push   %esi
  801588:	53                   	push   %ebx
  801589:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80158c:	8b 45 08             	mov    0x8(%ebp),%eax
  80158f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801592:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801595:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801598:	8b 7d 18             	mov    0x18(%ebp),%edi
  80159b:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80159e:	cd 30                	int    $0x30
  8015a0:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8015a3:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8015a6:	83 c4 10             	add    $0x10,%esp
  8015a9:	5b                   	pop    %ebx
  8015aa:	5e                   	pop    %esi
  8015ab:	5f                   	pop    %edi
  8015ac:	5d                   	pop    %ebp
  8015ad:	c3                   	ret    

008015ae <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8015ae:	55                   	push   %ebp
  8015af:	89 e5                	mov    %esp,%ebp
  8015b1:	83 ec 04             	sub    $0x4,%esp
  8015b4:	8b 45 10             	mov    0x10(%ebp),%eax
  8015b7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8015ba:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8015bd:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8015c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c4:	6a 00                	push   $0x0
  8015c6:	51                   	push   %ecx
  8015c7:	52                   	push   %edx
  8015c8:	ff 75 0c             	pushl  0xc(%ebp)
  8015cb:	50                   	push   %eax
  8015cc:	6a 00                	push   $0x0
  8015ce:	e8 b0 ff ff ff       	call   801583 <syscall>
  8015d3:	83 c4 18             	add    $0x18,%esp
}
  8015d6:	90                   	nop
  8015d7:	c9                   	leave  
  8015d8:	c3                   	ret    

008015d9 <sys_cgetc>:

int
sys_cgetc(void)
{
  8015d9:	55                   	push   %ebp
  8015da:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8015dc:	6a 00                	push   $0x0
  8015de:	6a 00                	push   $0x0
  8015e0:	6a 00                	push   $0x0
  8015e2:	6a 00                	push   $0x0
  8015e4:	6a 00                	push   $0x0
  8015e6:	6a 02                	push   $0x2
  8015e8:	e8 96 ff ff ff       	call   801583 <syscall>
  8015ed:	83 c4 18             	add    $0x18,%esp
}
  8015f0:	c9                   	leave  
  8015f1:	c3                   	ret    

008015f2 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8015f2:	55                   	push   %ebp
  8015f3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8015f5:	6a 00                	push   $0x0
  8015f7:	6a 00                	push   $0x0
  8015f9:	6a 00                	push   $0x0
  8015fb:	6a 00                	push   $0x0
  8015fd:	6a 00                	push   $0x0
  8015ff:	6a 03                	push   $0x3
  801601:	e8 7d ff ff ff       	call   801583 <syscall>
  801606:	83 c4 18             	add    $0x18,%esp
}
  801609:	90                   	nop
  80160a:	c9                   	leave  
  80160b:	c3                   	ret    

0080160c <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80160c:	55                   	push   %ebp
  80160d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80160f:	6a 00                	push   $0x0
  801611:	6a 00                	push   $0x0
  801613:	6a 00                	push   $0x0
  801615:	6a 00                	push   $0x0
  801617:	6a 00                	push   $0x0
  801619:	6a 04                	push   $0x4
  80161b:	e8 63 ff ff ff       	call   801583 <syscall>
  801620:	83 c4 18             	add    $0x18,%esp
}
  801623:	90                   	nop
  801624:	c9                   	leave  
  801625:	c3                   	ret    

00801626 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801626:	55                   	push   %ebp
  801627:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801629:	8b 55 0c             	mov    0xc(%ebp),%edx
  80162c:	8b 45 08             	mov    0x8(%ebp),%eax
  80162f:	6a 00                	push   $0x0
  801631:	6a 00                	push   $0x0
  801633:	6a 00                	push   $0x0
  801635:	52                   	push   %edx
  801636:	50                   	push   %eax
  801637:	6a 08                	push   $0x8
  801639:	e8 45 ff ff ff       	call   801583 <syscall>
  80163e:	83 c4 18             	add    $0x18,%esp
}
  801641:	c9                   	leave  
  801642:	c3                   	ret    

00801643 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801643:	55                   	push   %ebp
  801644:	89 e5                	mov    %esp,%ebp
  801646:	56                   	push   %esi
  801647:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801648:	8b 75 18             	mov    0x18(%ebp),%esi
  80164b:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80164e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801651:	8b 55 0c             	mov    0xc(%ebp),%edx
  801654:	8b 45 08             	mov    0x8(%ebp),%eax
  801657:	56                   	push   %esi
  801658:	53                   	push   %ebx
  801659:	51                   	push   %ecx
  80165a:	52                   	push   %edx
  80165b:	50                   	push   %eax
  80165c:	6a 09                	push   $0x9
  80165e:	e8 20 ff ff ff       	call   801583 <syscall>
  801663:	83 c4 18             	add    $0x18,%esp
}
  801666:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801669:	5b                   	pop    %ebx
  80166a:	5e                   	pop    %esi
  80166b:	5d                   	pop    %ebp
  80166c:	c3                   	ret    

0080166d <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80166d:	55                   	push   %ebp
  80166e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801670:	6a 00                	push   $0x0
  801672:	6a 00                	push   $0x0
  801674:	6a 00                	push   $0x0
  801676:	6a 00                	push   $0x0
  801678:	ff 75 08             	pushl  0x8(%ebp)
  80167b:	6a 0a                	push   $0xa
  80167d:	e8 01 ff ff ff       	call   801583 <syscall>
  801682:	83 c4 18             	add    $0x18,%esp
}
  801685:	c9                   	leave  
  801686:	c3                   	ret    

00801687 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801687:	55                   	push   %ebp
  801688:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80168a:	6a 00                	push   $0x0
  80168c:	6a 00                	push   $0x0
  80168e:	6a 00                	push   $0x0
  801690:	ff 75 0c             	pushl  0xc(%ebp)
  801693:	ff 75 08             	pushl  0x8(%ebp)
  801696:	6a 0b                	push   $0xb
  801698:	e8 e6 fe ff ff       	call   801583 <syscall>
  80169d:	83 c4 18             	add    $0x18,%esp
}
  8016a0:	c9                   	leave  
  8016a1:	c3                   	ret    

008016a2 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8016a2:	55                   	push   %ebp
  8016a3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8016a5:	6a 00                	push   $0x0
  8016a7:	6a 00                	push   $0x0
  8016a9:	6a 00                	push   $0x0
  8016ab:	6a 00                	push   $0x0
  8016ad:	6a 00                	push   $0x0
  8016af:	6a 0c                	push   $0xc
  8016b1:	e8 cd fe ff ff       	call   801583 <syscall>
  8016b6:	83 c4 18             	add    $0x18,%esp
}
  8016b9:	c9                   	leave  
  8016ba:	c3                   	ret    

008016bb <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8016bb:	55                   	push   %ebp
  8016bc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8016be:	6a 00                	push   $0x0
  8016c0:	6a 00                	push   $0x0
  8016c2:	6a 00                	push   $0x0
  8016c4:	6a 00                	push   $0x0
  8016c6:	6a 00                	push   $0x0
  8016c8:	6a 0d                	push   $0xd
  8016ca:	e8 b4 fe ff ff       	call   801583 <syscall>
  8016cf:	83 c4 18             	add    $0x18,%esp
}
  8016d2:	c9                   	leave  
  8016d3:	c3                   	ret    

008016d4 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8016d4:	55                   	push   %ebp
  8016d5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8016d7:	6a 00                	push   $0x0
  8016d9:	6a 00                	push   $0x0
  8016db:	6a 00                	push   $0x0
  8016dd:	6a 00                	push   $0x0
  8016df:	6a 00                	push   $0x0
  8016e1:	6a 0e                	push   $0xe
  8016e3:	e8 9b fe ff ff       	call   801583 <syscall>
  8016e8:	83 c4 18             	add    $0x18,%esp
}
  8016eb:	c9                   	leave  
  8016ec:	c3                   	ret    

008016ed <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8016ed:	55                   	push   %ebp
  8016ee:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8016f0:	6a 00                	push   $0x0
  8016f2:	6a 00                	push   $0x0
  8016f4:	6a 00                	push   $0x0
  8016f6:	6a 00                	push   $0x0
  8016f8:	6a 00                	push   $0x0
  8016fa:	6a 0f                	push   $0xf
  8016fc:	e8 82 fe ff ff       	call   801583 <syscall>
  801701:	83 c4 18             	add    $0x18,%esp
}
  801704:	c9                   	leave  
  801705:	c3                   	ret    

00801706 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801706:	55                   	push   %ebp
  801707:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801709:	6a 00                	push   $0x0
  80170b:	6a 00                	push   $0x0
  80170d:	6a 00                	push   $0x0
  80170f:	6a 00                	push   $0x0
  801711:	ff 75 08             	pushl  0x8(%ebp)
  801714:	6a 10                	push   $0x10
  801716:	e8 68 fe ff ff       	call   801583 <syscall>
  80171b:	83 c4 18             	add    $0x18,%esp
}
  80171e:	c9                   	leave  
  80171f:	c3                   	ret    

00801720 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801720:	55                   	push   %ebp
  801721:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801723:	6a 00                	push   $0x0
  801725:	6a 00                	push   $0x0
  801727:	6a 00                	push   $0x0
  801729:	6a 00                	push   $0x0
  80172b:	6a 00                	push   $0x0
  80172d:	6a 11                	push   $0x11
  80172f:	e8 4f fe ff ff       	call   801583 <syscall>
  801734:	83 c4 18             	add    $0x18,%esp
}
  801737:	90                   	nop
  801738:	c9                   	leave  
  801739:	c3                   	ret    

0080173a <sys_cputc>:

void
sys_cputc(const char c)
{
  80173a:	55                   	push   %ebp
  80173b:	89 e5                	mov    %esp,%ebp
  80173d:	83 ec 04             	sub    $0x4,%esp
  801740:	8b 45 08             	mov    0x8(%ebp),%eax
  801743:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801746:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80174a:	6a 00                	push   $0x0
  80174c:	6a 00                	push   $0x0
  80174e:	6a 00                	push   $0x0
  801750:	6a 00                	push   $0x0
  801752:	50                   	push   %eax
  801753:	6a 01                	push   $0x1
  801755:	e8 29 fe ff ff       	call   801583 <syscall>
  80175a:	83 c4 18             	add    $0x18,%esp
}
  80175d:	90                   	nop
  80175e:	c9                   	leave  
  80175f:	c3                   	ret    

00801760 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801760:	55                   	push   %ebp
  801761:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801763:	6a 00                	push   $0x0
  801765:	6a 00                	push   $0x0
  801767:	6a 00                	push   $0x0
  801769:	6a 00                	push   $0x0
  80176b:	6a 00                	push   $0x0
  80176d:	6a 14                	push   $0x14
  80176f:	e8 0f fe ff ff       	call   801583 <syscall>
  801774:	83 c4 18             	add    $0x18,%esp
}
  801777:	90                   	nop
  801778:	c9                   	leave  
  801779:	c3                   	ret    

0080177a <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80177a:	55                   	push   %ebp
  80177b:	89 e5                	mov    %esp,%ebp
  80177d:	83 ec 04             	sub    $0x4,%esp
  801780:	8b 45 10             	mov    0x10(%ebp),%eax
  801783:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801786:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801789:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80178d:	8b 45 08             	mov    0x8(%ebp),%eax
  801790:	6a 00                	push   $0x0
  801792:	51                   	push   %ecx
  801793:	52                   	push   %edx
  801794:	ff 75 0c             	pushl  0xc(%ebp)
  801797:	50                   	push   %eax
  801798:	6a 15                	push   $0x15
  80179a:	e8 e4 fd ff ff       	call   801583 <syscall>
  80179f:	83 c4 18             	add    $0x18,%esp
}
  8017a2:	c9                   	leave  
  8017a3:	c3                   	ret    

008017a4 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8017a4:	55                   	push   %ebp
  8017a5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8017a7:	8b 55 10             	mov    0x10(%ebp),%edx
  8017aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017ad:	6a 00                	push   $0x0
  8017af:	6a 00                	push   $0x0
  8017b1:	52                   	push   %edx
  8017b2:	50                   	push   %eax
  8017b3:	ff 75 08             	pushl  0x8(%ebp)
  8017b6:	6a 16                	push   $0x16
  8017b8:	e8 c6 fd ff ff       	call   801583 <syscall>
  8017bd:	83 c4 18             	add    $0x18,%esp
}
  8017c0:	c9                   	leave  
  8017c1:	c3                   	ret    

008017c2 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8017c2:	55                   	push   %ebp
  8017c3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8017c5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8017cb:	6a 00                	push   $0x0
  8017cd:	6a 00                	push   $0x0
  8017cf:	6a 00                	push   $0x0
  8017d1:	52                   	push   %edx
  8017d2:	50                   	push   %eax
  8017d3:	6a 17                	push   $0x17
  8017d5:	e8 a9 fd ff ff       	call   801583 <syscall>
  8017da:	83 c4 18             	add    $0x18,%esp
}
  8017dd:	c9                   	leave  
  8017de:	c3                   	ret    

008017df <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8017df:	55                   	push   %ebp
  8017e0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8017e2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e8:	6a 00                	push   $0x0
  8017ea:	6a 00                	push   $0x0
  8017ec:	6a 00                	push   $0x0
  8017ee:	52                   	push   %edx
  8017ef:	50                   	push   %eax
  8017f0:	6a 18                	push   $0x18
  8017f2:	e8 8c fd ff ff       	call   801583 <syscall>
  8017f7:	83 c4 18             	add    $0x18,%esp
}
  8017fa:	c9                   	leave  
  8017fb:	c3                   	ret    

008017fc <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8017fc:	55                   	push   %ebp
  8017fd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8017ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801802:	6a 00                	push   $0x0
  801804:	ff 75 14             	pushl  0x14(%ebp)
  801807:	ff 75 10             	pushl  0x10(%ebp)
  80180a:	ff 75 0c             	pushl  0xc(%ebp)
  80180d:	50                   	push   %eax
  80180e:	6a 19                	push   $0x19
  801810:	e8 6e fd ff ff       	call   801583 <syscall>
  801815:	83 c4 18             	add    $0x18,%esp
}
  801818:	c9                   	leave  
  801819:	c3                   	ret    

0080181a <sys_run_env>:

void sys_run_env(int32 envId)
{
  80181a:	55                   	push   %ebp
  80181b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80181d:	8b 45 08             	mov    0x8(%ebp),%eax
  801820:	6a 00                	push   $0x0
  801822:	6a 00                	push   $0x0
  801824:	6a 00                	push   $0x0
  801826:	6a 00                	push   $0x0
  801828:	50                   	push   %eax
  801829:	6a 1a                	push   $0x1a
  80182b:	e8 53 fd ff ff       	call   801583 <syscall>
  801830:	83 c4 18             	add    $0x18,%esp
}
  801833:	90                   	nop
  801834:	c9                   	leave  
  801835:	c3                   	ret    

00801836 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801836:	55                   	push   %ebp
  801837:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801839:	8b 45 08             	mov    0x8(%ebp),%eax
  80183c:	6a 00                	push   $0x0
  80183e:	6a 00                	push   $0x0
  801840:	6a 00                	push   $0x0
  801842:	6a 00                	push   $0x0
  801844:	50                   	push   %eax
  801845:	6a 1b                	push   $0x1b
  801847:	e8 37 fd ff ff       	call   801583 <syscall>
  80184c:	83 c4 18             	add    $0x18,%esp
}
  80184f:	c9                   	leave  
  801850:	c3                   	ret    

00801851 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801851:	55                   	push   %ebp
  801852:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801854:	6a 00                	push   $0x0
  801856:	6a 00                	push   $0x0
  801858:	6a 00                	push   $0x0
  80185a:	6a 00                	push   $0x0
  80185c:	6a 00                	push   $0x0
  80185e:	6a 05                	push   $0x5
  801860:	e8 1e fd ff ff       	call   801583 <syscall>
  801865:	83 c4 18             	add    $0x18,%esp
}
  801868:	c9                   	leave  
  801869:	c3                   	ret    

0080186a <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80186a:	55                   	push   %ebp
  80186b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80186d:	6a 00                	push   $0x0
  80186f:	6a 00                	push   $0x0
  801871:	6a 00                	push   $0x0
  801873:	6a 00                	push   $0x0
  801875:	6a 00                	push   $0x0
  801877:	6a 06                	push   $0x6
  801879:	e8 05 fd ff ff       	call   801583 <syscall>
  80187e:	83 c4 18             	add    $0x18,%esp
}
  801881:	c9                   	leave  
  801882:	c3                   	ret    

00801883 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801883:	55                   	push   %ebp
  801884:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801886:	6a 00                	push   $0x0
  801888:	6a 00                	push   $0x0
  80188a:	6a 00                	push   $0x0
  80188c:	6a 00                	push   $0x0
  80188e:	6a 00                	push   $0x0
  801890:	6a 07                	push   $0x7
  801892:	e8 ec fc ff ff       	call   801583 <syscall>
  801897:	83 c4 18             	add    $0x18,%esp
}
  80189a:	c9                   	leave  
  80189b:	c3                   	ret    

0080189c <sys_exit_env>:


void sys_exit_env(void)
{
  80189c:	55                   	push   %ebp
  80189d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80189f:	6a 00                	push   $0x0
  8018a1:	6a 00                	push   $0x0
  8018a3:	6a 00                	push   $0x0
  8018a5:	6a 00                	push   $0x0
  8018a7:	6a 00                	push   $0x0
  8018a9:	6a 1c                	push   $0x1c
  8018ab:	e8 d3 fc ff ff       	call   801583 <syscall>
  8018b0:	83 c4 18             	add    $0x18,%esp
}
  8018b3:	90                   	nop
  8018b4:	c9                   	leave  
  8018b5:	c3                   	ret    

008018b6 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8018b6:	55                   	push   %ebp
  8018b7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8018b9:	6a 00                	push   $0x0
  8018bb:	6a 00                	push   $0x0
  8018bd:	ff 75 10             	pushl  0x10(%ebp)
  8018c0:	ff 75 0c             	pushl  0xc(%ebp)
  8018c3:	ff 75 08             	pushl  0x8(%ebp)
  8018c6:	6a 13                	push   $0x13
  8018c8:	e8 b6 fc ff ff       	call   801583 <syscall>
  8018cd:	83 c4 18             	add    $0x18,%esp
	return ;
  8018d0:	90                   	nop
}
  8018d1:	c9                   	leave  
  8018d2:	c3                   	ret    

008018d3 <sys_rcr2>:
uint32 sys_rcr2()
{
  8018d3:	55                   	push   %ebp
  8018d4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8018d6:	6a 00                	push   $0x0
  8018d8:	6a 00                	push   $0x0
  8018da:	6a 00                	push   $0x0
  8018dc:	6a 00                	push   $0x0
  8018de:	6a 00                	push   $0x0
  8018e0:	6a 1e                	push   $0x1e
  8018e2:	e8 9c fc ff ff       	call   801583 <syscall>
  8018e7:	83 c4 18             	add    $0x18,%esp
}
  8018ea:	c9                   	leave  
  8018eb:	c3                   	ret    

008018ec <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8018ec:	55                   	push   %ebp
  8018ed:	89 e5                	mov    %esp,%ebp
  8018ef:	83 ec 04             	sub    $0x4,%esp
  8018f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8018f5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8018f8:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8018fc:	6a 00                	push   $0x0
  8018fe:	6a 00                	push   $0x0
  801900:	6a 00                	push   $0x0
  801902:	6a 00                	push   $0x0
  801904:	50                   	push   %eax
  801905:	6a 1f                	push   $0x1f
  801907:	e8 77 fc ff ff       	call   801583 <syscall>
  80190c:	83 c4 18             	add    $0x18,%esp
	return ;
  80190f:	90                   	nop
}
  801910:	c9                   	leave  
  801911:	c3                   	ret    

00801912 <rsttst>:
void rsttst()
{
  801912:	55                   	push   %ebp
  801913:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801915:	6a 00                	push   $0x0
  801917:	6a 00                	push   $0x0
  801919:	6a 00                	push   $0x0
  80191b:	6a 00                	push   $0x0
  80191d:	6a 00                	push   $0x0
  80191f:	6a 21                	push   $0x21
  801921:	e8 5d fc ff ff       	call   801583 <syscall>
  801926:	83 c4 18             	add    $0x18,%esp
	return ;
  801929:	90                   	nop
}
  80192a:	c9                   	leave  
  80192b:	c3                   	ret    

0080192c <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80192c:	55                   	push   %ebp
  80192d:	89 e5                	mov    %esp,%ebp
  80192f:	83 ec 04             	sub    $0x4,%esp
  801932:	8b 45 14             	mov    0x14(%ebp),%eax
  801935:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801938:	8b 55 18             	mov    0x18(%ebp),%edx
  80193b:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80193f:	52                   	push   %edx
  801940:	50                   	push   %eax
  801941:	ff 75 10             	pushl  0x10(%ebp)
  801944:	ff 75 0c             	pushl  0xc(%ebp)
  801947:	ff 75 08             	pushl  0x8(%ebp)
  80194a:	6a 20                	push   $0x20
  80194c:	e8 32 fc ff ff       	call   801583 <syscall>
  801951:	83 c4 18             	add    $0x18,%esp
	return ;
  801954:	90                   	nop
}
  801955:	c9                   	leave  
  801956:	c3                   	ret    

00801957 <chktst>:
void chktst(uint32 n)
{
  801957:	55                   	push   %ebp
  801958:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80195a:	6a 00                	push   $0x0
  80195c:	6a 00                	push   $0x0
  80195e:	6a 00                	push   $0x0
  801960:	6a 00                	push   $0x0
  801962:	ff 75 08             	pushl  0x8(%ebp)
  801965:	6a 22                	push   $0x22
  801967:	e8 17 fc ff ff       	call   801583 <syscall>
  80196c:	83 c4 18             	add    $0x18,%esp
	return ;
  80196f:	90                   	nop
}
  801970:	c9                   	leave  
  801971:	c3                   	ret    

00801972 <inctst>:

void inctst()
{
  801972:	55                   	push   %ebp
  801973:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801975:	6a 00                	push   $0x0
  801977:	6a 00                	push   $0x0
  801979:	6a 00                	push   $0x0
  80197b:	6a 00                	push   $0x0
  80197d:	6a 00                	push   $0x0
  80197f:	6a 23                	push   $0x23
  801981:	e8 fd fb ff ff       	call   801583 <syscall>
  801986:	83 c4 18             	add    $0x18,%esp
	return ;
  801989:	90                   	nop
}
  80198a:	c9                   	leave  
  80198b:	c3                   	ret    

0080198c <gettst>:
uint32 gettst()
{
  80198c:	55                   	push   %ebp
  80198d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80198f:	6a 00                	push   $0x0
  801991:	6a 00                	push   $0x0
  801993:	6a 00                	push   $0x0
  801995:	6a 00                	push   $0x0
  801997:	6a 00                	push   $0x0
  801999:	6a 24                	push   $0x24
  80199b:	e8 e3 fb ff ff       	call   801583 <syscall>
  8019a0:	83 c4 18             	add    $0x18,%esp
}
  8019a3:	c9                   	leave  
  8019a4:	c3                   	ret    

008019a5 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8019a5:	55                   	push   %ebp
  8019a6:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8019a8:	6a 00                	push   $0x0
  8019aa:	6a 00                	push   $0x0
  8019ac:	6a 00                	push   $0x0
  8019ae:	6a 00                	push   $0x0
  8019b0:	6a 00                	push   $0x0
  8019b2:	6a 25                	push   $0x25
  8019b4:	e8 ca fb ff ff       	call   801583 <syscall>
  8019b9:	83 c4 18             	add    $0x18,%esp
  8019bc:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  8019c1:	a1 48 30 80 00       	mov    0x803048,%eax
}
  8019c6:	c9                   	leave  
  8019c7:	c3                   	ret    

008019c8 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8019c8:	55                   	push   %ebp
  8019c9:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8019cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8019ce:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8019d3:	6a 00                	push   $0x0
  8019d5:	6a 00                	push   $0x0
  8019d7:	6a 00                	push   $0x0
  8019d9:	6a 00                	push   $0x0
  8019db:	ff 75 08             	pushl  0x8(%ebp)
  8019de:	6a 26                	push   $0x26
  8019e0:	e8 9e fb ff ff       	call   801583 <syscall>
  8019e5:	83 c4 18             	add    $0x18,%esp
	return ;
  8019e8:	90                   	nop
}
  8019e9:	c9                   	leave  
  8019ea:	c3                   	ret    

008019eb <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8019eb:	55                   	push   %ebp
  8019ec:	89 e5                	mov    %esp,%ebp
  8019ee:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8019ef:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8019f2:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8019f5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8019fb:	6a 00                	push   $0x0
  8019fd:	53                   	push   %ebx
  8019fe:	51                   	push   %ecx
  8019ff:	52                   	push   %edx
  801a00:	50                   	push   %eax
  801a01:	6a 27                	push   $0x27
  801a03:	e8 7b fb ff ff       	call   801583 <syscall>
  801a08:	83 c4 18             	add    $0x18,%esp
}
  801a0b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801a0e:	c9                   	leave  
  801a0f:	c3                   	ret    

00801a10 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801a10:	55                   	push   %ebp
  801a11:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801a13:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a16:	8b 45 08             	mov    0x8(%ebp),%eax
  801a19:	6a 00                	push   $0x0
  801a1b:	6a 00                	push   $0x0
  801a1d:	6a 00                	push   $0x0
  801a1f:	52                   	push   %edx
  801a20:	50                   	push   %eax
  801a21:	6a 28                	push   $0x28
  801a23:	e8 5b fb ff ff       	call   801583 <syscall>
  801a28:	83 c4 18             	add    $0x18,%esp
}
  801a2b:	c9                   	leave  
  801a2c:	c3                   	ret    

00801a2d <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801a2d:	55                   	push   %ebp
  801a2e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801a30:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801a33:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a36:	8b 45 08             	mov    0x8(%ebp),%eax
  801a39:	6a 00                	push   $0x0
  801a3b:	51                   	push   %ecx
  801a3c:	ff 75 10             	pushl  0x10(%ebp)
  801a3f:	52                   	push   %edx
  801a40:	50                   	push   %eax
  801a41:	6a 29                	push   $0x29
  801a43:	e8 3b fb ff ff       	call   801583 <syscall>
  801a48:	83 c4 18             	add    $0x18,%esp
}
  801a4b:	c9                   	leave  
  801a4c:	c3                   	ret    

00801a4d <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801a4d:	55                   	push   %ebp
  801a4e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801a50:	6a 00                	push   $0x0
  801a52:	6a 00                	push   $0x0
  801a54:	ff 75 10             	pushl  0x10(%ebp)
  801a57:	ff 75 0c             	pushl  0xc(%ebp)
  801a5a:	ff 75 08             	pushl  0x8(%ebp)
  801a5d:	6a 12                	push   $0x12
  801a5f:	e8 1f fb ff ff       	call   801583 <syscall>
  801a64:	83 c4 18             	add    $0x18,%esp
	return ;
  801a67:	90                   	nop
}
  801a68:	c9                   	leave  
  801a69:	c3                   	ret    

00801a6a <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801a6a:	55                   	push   %ebp
  801a6b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801a6d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a70:	8b 45 08             	mov    0x8(%ebp),%eax
  801a73:	6a 00                	push   $0x0
  801a75:	6a 00                	push   $0x0
  801a77:	6a 00                	push   $0x0
  801a79:	52                   	push   %edx
  801a7a:	50                   	push   %eax
  801a7b:	6a 2a                	push   $0x2a
  801a7d:	e8 01 fb ff ff       	call   801583 <syscall>
  801a82:	83 c4 18             	add    $0x18,%esp
	return;
  801a85:	90                   	nop
}
  801a86:	c9                   	leave  
  801a87:	c3                   	ret    

00801a88 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801a88:	55                   	push   %ebp
  801a89:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801a8b:	6a 00                	push   $0x0
  801a8d:	6a 00                	push   $0x0
  801a8f:	6a 00                	push   $0x0
  801a91:	6a 00                	push   $0x0
  801a93:	6a 00                	push   $0x0
  801a95:	6a 2b                	push   $0x2b
  801a97:	e8 e7 fa ff ff       	call   801583 <syscall>
  801a9c:	83 c4 18             	add    $0x18,%esp
}
  801a9f:	c9                   	leave  
  801aa0:	c3                   	ret    

00801aa1 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801aa1:	55                   	push   %ebp
  801aa2:	89 e5                	mov    %esp,%ebp
  801aa4:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801aa7:	83 ec 04             	sub    $0x4,%esp
  801aaa:	68 28 29 80 00       	push   $0x802928
  801aaf:	68 0a 01 00 00       	push   $0x10a
  801ab4:	68 38 29 80 00       	push   $0x802938
  801ab9:	e8 12 e9 ff ff       	call   8003d0 <_panic>

00801abe <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801abe:	55                   	push   %ebp
  801abf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801ac1:	6a 00                	push   $0x0
  801ac3:	6a 00                	push   $0x0
  801ac5:	6a 00                	push   $0x0
  801ac7:	ff 75 0c             	pushl  0xc(%ebp)
  801aca:	ff 75 08             	pushl  0x8(%ebp)
  801acd:	6a 33                	push   $0x33
  801acf:	e8 af fa ff ff       	call   801583 <syscall>
  801ad4:	83 c4 18             	add    $0x18,%esp
	return;
  801ad7:	90                   	nop
}
  801ad8:	c9                   	leave  
  801ad9:	c3                   	ret    

00801ada <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801ada:	55                   	push   %ebp
  801adb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801add:	6a 00                	push   $0x0
  801adf:	6a 00                	push   $0x0
  801ae1:	6a 00                	push   $0x0
  801ae3:	ff 75 0c             	pushl  0xc(%ebp)
  801ae6:	ff 75 08             	pushl  0x8(%ebp)
  801ae9:	6a 34                	push   $0x34
  801aeb:	e8 93 fa ff ff       	call   801583 <syscall>
  801af0:	83 c4 18             	add    $0x18,%esp
	return ;
  801af3:	90                   	nop
}
  801af4:	c9                   	leave  
  801af5:	c3                   	ret    

00801af6 <ipc_create_data_message>:
#include<inc/error.h>

/********************/
/*User IPC Functions*/
/********************/
int ipc_create_data_message(uint8 *data, uint16 length, struct Message *msg) {
  801af6:	55                   	push   %ebp
  801af7:	89 e5                	mov    %esp,%ebp
  801af9:	83 ec 14             	sub    $0x14,%esp
  801afc:	8b 45 0c             	mov    0xc(%ebp),%eax
  801aff:	66 89 45 ec          	mov    %ax,-0x14(%ebp)
	//TODO: [PROJECT'26.IM#4] IPC#1 - [1] ipc_create_data_message
	//Your code is here
	//Comment the following line
	//panic("ipc_create_data_message() is not implemented yet...!!");
	//Note: msg is a return param (passed by reference)
	if(msg== NULL)return E_MB_OPER_FAILED;
  801b03:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801b07:	75 07                	jne    801b10 <ipc_create_data_message+0x1a>
  801b09:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801b0e:	eb 68                	jmp    801b78 <ipc_create_data_message+0x82>
	if(length > MSG_MAX_SIZE) return E_MB_INV_MSG;
  801b10:	66 81 7d ec 80 00    	cmpw   $0x80,-0x14(%ebp)
  801b16:	76 07                	jbe    801b1f <ipc_create_data_message+0x29>
  801b18:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  801b1d:	eb 59                	jmp    801b78 <ipc_create_data_message+0x82>
	if(length>0 && data==NULL) return E_MB_INV_MSG;
  801b1f:	66 83 7d ec 00       	cmpw   $0x0,-0x14(%ebp)
  801b24:	74 0d                	je     801b33 <ipc_create_data_message+0x3d>
  801b26:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801b2a:	75 07                	jne    801b33 <ipc_create_data_message+0x3d>
  801b2c:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  801b31:	eb 45                	jmp    801b78 <ipc_create_data_message+0x82>
	msg->type =MSG_DATA;
  801b33:	8b 45 10             	mov    0x10(%ebp),%eax
  801b36:	c6 40 08 01          	movb   $0x1,0x8(%eax)
	msg->length = length;
  801b3a:	8b 55 10             	mov    0x10(%ebp),%edx
  801b3d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b40:	66 89 82 89 00 00 00 	mov    %ax,0x89(%edx)
	for(int i =0; i<length;i++)msg->data[i]=data[i];
  801b47:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801b4e:	eb 1a                	jmp    801b6a <ipc_create_data_message+0x74>
  801b50:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b53:	8b 45 08             	mov    0x8(%ebp),%eax
  801b56:	01 d0                	add    %edx,%eax
  801b58:	8a 00                	mov    (%eax),%al
  801b5a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b5d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b60:	01 ca                	add    %ecx,%edx
  801b62:	83 c2 09             	add    $0x9,%edx
  801b65:	88 02                	mov    %al,(%edx)
  801b67:	ff 45 fc             	incl   -0x4(%ebp)
  801b6a:	0f b7 45 ec          	movzwl -0x14(%ebp),%eax
  801b6e:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801b71:	7f dd                	jg     801b50 <ipc_create_data_message+0x5a>
	return 0;
  801b73:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801b78:	c9                   	leave  
  801b79:	c3                   	ret    

00801b7a <ipc_send>:


int ipc_send(uint32 destMailboxHandle, struct Message *msg) {
  801b7a:	55                   	push   %ebp
  801b7b:	89 e5                	mov    %esp,%ebp
  801b7d:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [4] ipc_send
	//Your code is here
	//Comment the following line
	//panic("ipc_send() is not implemented yet...!!");
	if(msg==NULL)return E_MB_OPER_FAILED;
  801b80:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801b84:	75 07                	jne    801b8d <ipc_send+0x13>
  801b86:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801b8b:	eb 6b                	jmp    801bf8 <ipc_send+0x7e>
	if(msg->type==MSG_DATA && msg->length>MSG_MAX_SIZE) return E_MB_OPER_FAILED;
  801b8d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b90:	8a 40 08             	mov    0x8(%eax),%al
  801b93:	3c 01                	cmp    $0x1,%al
  801b95:	75 17                	jne    801bae <ipc_send+0x34>
  801b97:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b9a:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801ba1:	66 3d 80 00          	cmp    $0x80,%ax
  801ba5:	76 07                	jbe    801bae <ipc_send+0x34>
  801ba7:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801bac:	eb 4a                	jmp    801bf8 <ipc_send+0x7e>
	if(msg->senderID!=myEnv->env_id) return E_MB_OPER_FAILED;
  801bae:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bb1:	8b 10                	mov    (%eax),%edx
  801bb3:	a1 20 30 80 00       	mov    0x803020,%eax
  801bb8:	8b 00                	mov    (%eax),%eax
  801bba:	39 c2                	cmp    %eax,%edx
  801bbc:	74 07                	je     801bc5 <ipc_send+0x4b>
  801bbe:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801bc3:	eb 33                	jmp    801bf8 <ipc_send+0x7e>
	int Elro;
	Elro=sys_ipc_send(destMailboxHandle,msg);
  801bc5:	83 ec 08             	sub    $0x8,%esp
  801bc8:	ff 75 0c             	pushl  0xc(%ebp)
  801bcb:	ff 75 08             	pushl  0x8(%ebp)
  801bce:	e8 f6 02 00 00       	call   801ec9 <sys_ipc_send>
  801bd3:	83 c4 10             	add    $0x10,%esp
  801bd6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(Elro<0) panic("ipcSend failed");
  801bd9:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801bdd:	79 14                	jns    801bf3 <ipc_send+0x79>
  801bdf:	83 ec 04             	sub    $0x4,%esp
  801be2:	68 48 29 80 00       	push   $0x802948
  801be7:	6a 29                	push   $0x29
  801be9:	68 57 29 80 00       	push   $0x802957
  801bee:	e8 dd e7 ff ff       	call   8003d0 <_panic>
	return 0;
  801bf3:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801bf8:	c9                   	leave  
  801bf9:	c3                   	ret    

00801bfa <ipc_receive>:


int ipc_receive(uint32 srcMailboxHandle, struct Message *msg) {
  801bfa:	55                   	push   %ebp
  801bfb:	89 e5                	mov    %esp,%ebp
  801bfd:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [6] ipc_receive
	//Your code is here
	//Comment the following line
	//panic("ipc_receive() is not implemented yet...!!");
	if(msg == NULL)return E_MB_OPER_FAILED;
  801c00:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801c04:	75 07                	jne    801c0d <ipc_receive+0x13>
  801c06:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801c0b:	eb 6d                	jmp    801c7a <ipc_receive+0x80>
	if(msg->length>MSG_MAX_SIZE) return E_MB_OPER_FAILED;
  801c0d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c10:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801c17:	66 3d 80 00          	cmp    $0x80,%ax
  801c1b:	76 07                	jbe    801c24 <ipc_receive+0x2a>
  801c1d:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801c22:	eb 56                	jmp    801c7a <ipc_receive+0x80>
	if((msg->receiverID!= myEnv->env_id)&&(msg->receiverID!=UINT_MAX)) return E_MB_OPER_FAILED;
  801c24:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c27:	8b 50 04             	mov    0x4(%eax),%edx
  801c2a:	a1 20 30 80 00       	mov    0x803020,%eax
  801c2f:	8b 00                	mov    (%eax),%eax
  801c31:	39 c2                	cmp    %eax,%edx
  801c33:	74 12                	je     801c47 <ipc_receive+0x4d>
  801c35:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c38:	8b 40 04             	mov    0x4(%eax),%eax
  801c3b:	83 f8 ff             	cmp    $0xffffffff,%eax
  801c3e:	74 07                	je     801c47 <ipc_receive+0x4d>
  801c40:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801c45:	eb 33                	jmp    801c7a <ipc_receive+0x80>
	int Elroo;
	Elroo=sys_ipc_receive(srcMailboxHandle,msg);
  801c47:	83 ec 08             	sub    $0x8,%esp
  801c4a:	ff 75 0c             	pushl  0xc(%ebp)
  801c4d:	ff 75 08             	pushl  0x8(%ebp)
  801c50:	e8 96 02 00 00       	call   801eeb <sys_ipc_receive>
  801c55:	83 c4 10             	add    $0x10,%esp
  801c58:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(Elroo < 0) panic("ipcReceive failed");
  801c5b:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801c5f:	79 14                	jns    801c75 <ipc_receive+0x7b>
  801c61:	83 ec 04             	sub    $0x4,%esp
  801c64:	68 61 29 80 00       	push   $0x802961
  801c69:	6a 38                	push   $0x38
  801c6b:	68 57 29 80 00       	push   $0x802957
  801c70:	e8 5b e7 ff ff       	call   8003d0 <_panic>
	return 0;
  801c75:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801c7a:	c9                   	leave  
  801c7b:	c3                   	ret    

00801c7c <ipc_broadcast>:

int ipc_broadcast(uint32 destMailboxHandle, struct Message *msg) {
  801c7c:	55                   	push   %ebp
  801c7d:	89 e5                	mov    %esp,%ebp
  801c7f:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#5] IPC#2 - [6] ipc_broadcast
	//Your code is here
	//Comment the following line
	//panic("ipc_broadcast() is not implemented yet...!!");
    if(msg==NULL || (msg->type==MSG_DATA && msg->length>MSG_MAX_SIZE)) return E_MB_OPER_FAILED;
  801c82:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801c86:	74 1a                	je     801ca2 <ipc_broadcast+0x26>
  801c88:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c8b:	8a 40 08             	mov    0x8(%eax),%al
  801c8e:	3c 01                	cmp    $0x1,%al
  801c90:	75 17                	jne    801ca9 <ipc_broadcast+0x2d>
  801c92:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c95:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801c9c:	66 3d 80 00          	cmp    $0x80,%ax
  801ca0:	76 07                	jbe    801ca9 <ipc_broadcast+0x2d>
  801ca2:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801ca7:	eb 53                	jmp    801cfc <ipc_broadcast+0x80>
    if(msg->senderID!=myEnv->env_id || msg->receiverID!=UINT_MAX) return E_MB_OPER_FAILED;
  801ca9:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cac:	8b 10                	mov    (%eax),%edx
  801cae:	a1 20 30 80 00       	mov    0x803020,%eax
  801cb3:	8b 00                	mov    (%eax),%eax
  801cb5:	39 c2                	cmp    %eax,%edx
  801cb7:	75 0b                	jne    801cc4 <ipc_broadcast+0x48>
  801cb9:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cbc:	8b 40 04             	mov    0x4(%eax),%eax
  801cbf:	83 f8 ff             	cmp    $0xffffffff,%eax
  801cc2:	74 07                	je     801ccb <ipc_broadcast+0x4f>
  801cc4:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801cc9:	eb 31                	jmp    801cfc <ipc_broadcast+0x80>
    int x=sys_ipc_broadcast(destMailboxHandle,msg);
  801ccb:	83 ec 08             	sub    $0x8,%esp
  801cce:	ff 75 0c             	pushl  0xc(%ebp)
  801cd1:	ff 75 08             	pushl  0x8(%ebp)
  801cd4:	e8 34 02 00 00       	call   801f0d <sys_ipc_broadcast>
  801cd9:	83 c4 10             	add    $0x10,%esp
  801cdc:	89 45 f4             	mov    %eax,-0xc(%ebp)
    if(x<0) panic("error in broadcast");
  801cdf:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801ce3:	79 14                	jns    801cf9 <ipc_broadcast+0x7d>
  801ce5:	83 ec 04             	sub    $0x4,%esp
  801ce8:	68 73 29 80 00       	push   $0x802973
  801ced:	6a 44                	push   $0x44
  801cef:	68 57 29 80 00       	push   $0x802957
  801cf4:	e8 d7 e6 ff ff       	call   8003d0 <_panic>
    return x;
  801cf9:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801cfc:	c9                   	leave  
  801cfd:	c3                   	ret    

00801cfe <ipc_create_mailbox>:
/******************************************************************************/
//TODO: [PROJECT'26.IM#5] IPC#2 - [0] GIVEN FUNCTIONS
int ipc_create_mailbox(char *mailboxName)
{
  801cfe:	55                   	push   %ebp
  801cff:	89 e5                	mov    %esp,%ebp
  801d01:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  801d04:	a1 20 30 80 00       	mov    0x803020,%eax
  801d09:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  801d0f:	83 f8 20             	cmp    $0x20,%eax
  801d12:	75 21                	jne    801d35 <ipc_create_mailbox+0x37>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't create more\n", myEnv->env_id);
  801d14:	a1 20 30 80 00       	mov    0x803020,%eax
  801d19:	8b 00                	mov    (%eax),%eax
  801d1b:	83 ec 04             	sub    $0x4,%esp
  801d1e:	50                   	push   %eax
  801d1f:	68 88 29 80 00       	push   $0x802988
  801d24:	6a 7c                	push   $0x7c
  801d26:	e8 a0 e9 ff ff       	call   8006cb <cprintf_colored>
  801d2b:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801d2e:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d33:	eb 21                	jmp    801d56 <ipc_create_mailbox+0x58>
	}
	//2. Call sys_ipc_create_mailbox()
	int ret = sys_ipc_create_mailbox(mailboxName);
  801d35:	83 ec 0c             	sub    $0xc,%esp
  801d38:	ff 75 08             	pushl  0x8(%ebp)
  801d3b:	e8 48 01 00 00       	call   801e88 <sys_ipc_create_mailbox>
  801d40:	83 c4 10             	add    $0x10,%esp
  801d43:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//3. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  801d46:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801d4a:	79 07                	jns    801d53 <ipc_create_mailbox+0x55>
  801d4c:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d51:	eb 03                	jmp    801d56 <ipc_create_mailbox+0x58>
	return ret;
  801d53:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801d56:	c9                   	leave  
  801d57:	c3                   	ret    

00801d58 <ipc_delete_mailbox>:
int ipc_delete_mailbox(uint32 mailboxHandle)
{
  801d58:	55                   	push   %ebp
  801d59:	89 e5                	mov    %esp,%ebp
  801d5b:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_delete_mailbox()
	int ret = sys_ipc_delete_mailbox(mailboxHandle);
  801d5e:	83 ec 0c             	sub    $0xc,%esp
  801d61:	ff 75 08             	pushl  0x8(%ebp)
  801d64:	e8 40 01 00 00       	call   801ea9 <sys_ipc_delete_mailbox>
  801d69:	83 c4 10             	add    $0x10,%esp
  801d6c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  801d6f:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801d73:	79 07                	jns    801d7c <ipc_delete_mailbox+0x24>
  801d75:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d7a:	eb 05                	jmp    801d81 <ipc_delete_mailbox+0x29>
	return 0;
  801d7c:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801d81:	c9                   	leave  
  801d82:	c3                   	ret    

00801d83 <ipc_connect>:
int ipc_connect(uint32 ownerID, char *mailboxName, uint8 connectType)
{
  801d83:	55                   	push   %ebp
  801d84:	89 e5                	mov    %esp,%ebp
  801d86:	83 ec 28             	sub    $0x28,%esp
  801d89:	8b 45 10             	mov    0x10(%ebp),%eax
  801d8c:	88 45 e4             	mov    %al,-0x1c(%ebp)
	//panic("not implemented yet!");
	//1. If type = MB_OWNER, print error message and return E_MB_OPER_FAILED
	if (connectType == MB_OWNER)
  801d8f:	80 7d e4 01          	cmpb   $0x1,-0x1c(%ebp)
  801d93:	75 21                	jne    801db6 <ipc_connect+0x33>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] is already the owner of %x mailbox! can't connect to it\n", myEnv->env_id, mailboxName);
  801d95:	a1 20 30 80 00       	mov    0x803020,%eax
  801d9a:	8b 00                	mov    (%eax),%eax
  801d9c:	ff 75 0c             	pushl  0xc(%ebp)
  801d9f:	50                   	push   %eax
  801da0:	68 bc 29 80 00       	push   $0x8029bc
  801da5:	6a 7c                	push   $0x7c
  801da7:	e8 1f e9 ff ff       	call   8006cb <cprintf_colored>
  801dac:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801daf:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801db4:	eb 5a                	jmp    801e10 <ipc_connect+0x8d>
	}
	//2. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  801db6:	a1 20 30 80 00       	mov    0x803020,%eax
  801dbb:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  801dc1:	83 f8 20             	cmp    $0x20,%eax
  801dc4:	75 21                	jne    801de7 <ipc_connect+0x64>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't connect more\n", myEnv->env_id);
  801dc6:	a1 20 30 80 00       	mov    0x803020,%eax
  801dcb:	8b 00                	mov    (%eax),%eax
  801dcd:	83 ec 04             	sub    $0x4,%esp
  801dd0:	50                   	push   %eax
  801dd1:	68 fc 29 80 00       	push   $0x8029fc
  801dd6:	6a 7c                	push   $0x7c
  801dd8:	e8 ee e8 ff ff       	call   8006cb <cprintf_colored>
  801ddd:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801de0:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801de5:	eb 29                	jmp    801e10 <ipc_connect+0x8d>
	}
	//3. Call sys_ipc_connect()
	int ret = sys_ipc_connect(ownerID, mailboxName, connectType);
  801de7:	0f b6 45 e4          	movzbl -0x1c(%ebp),%eax
  801deb:	83 ec 04             	sub    $0x4,%esp
  801dee:	50                   	push   %eax
  801def:	ff 75 0c             	pushl  0xc(%ebp)
  801df2:	ff 75 08             	pushl  0x8(%ebp)
  801df5:	e8 43 00 00 00       	call   801e3d <sys_ipc_connect>
  801dfa:	83 c4 10             	add    $0x10,%esp
  801dfd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//4. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  801e00:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801e04:	79 07                	jns    801e0d <ipc_connect+0x8a>
  801e06:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801e0b:	eb 03                	jmp    801e10 <ipc_connect+0x8d>
		return ret;
  801e0d:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801e10:	c9                   	leave  
  801e11:	c3                   	ret    

00801e12 <ipc_disconnect>:

int ipc_disconnect(uint32 mailboxHandle)
{
  801e12:	55                   	push   %ebp
  801e13:	89 e5                	mov    %esp,%ebp
  801e15:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_disconnect()
	int ret = sys_ipc_disconnect(mailboxHandle);
  801e18:	83 ec 0c             	sub    $0xc,%esp
  801e1b:	ff 75 08             	pushl  0x8(%ebp)
  801e1e:	e8 45 00 00 00       	call   801e68 <sys_ipc_disconnect>
  801e23:	83 c4 10             	add    $0x10,%esp
  801e26:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  801e29:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801e2d:	79 07                	jns    801e36 <ipc_disconnect+0x24>
  801e2f:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801e34:	eb 05                	jmp    801e3b <ipc_disconnect+0x29>
	return 0;
  801e36:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801e3b:	c9                   	leave  
  801e3c:	c3                   	ret    

00801e3d <sys_ipc_connect>:

/***********************/
/*User IPC System Calls*/
/***********************/
int sys_ipc_connect(uint32 ownerID, char *mailboxName, uint8 type)
{
  801e3d:	55                   	push   %ebp
  801e3e:	89 e5                	mov    %esp,%ebp
  801e40:	83 ec 18             	sub    $0x18,%esp
  801e43:	8b 45 10             	mov    0x10(%ebp),%eax
  801e46:	88 45 f4             	mov    %al,-0xc(%ebp)
	return syscall(SYS_ipc_connect, ownerID, (uint32)mailboxName, (uint32)type, 0, 0);
  801e49:	0f b6 55 f4          	movzbl -0xc(%ebp),%edx
  801e4d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e50:	83 ec 08             	sub    $0x8,%esp
  801e53:	6a 00                	push   $0x0
  801e55:	6a 00                	push   $0x0
  801e57:	52                   	push   %edx
  801e58:	50                   	push   %eax
  801e59:	ff 75 08             	pushl  0x8(%ebp)
  801e5c:	6a 2c                	push   $0x2c
  801e5e:	e8 20 f7 ff ff       	call   801583 <syscall>
  801e63:	83 c4 20             	add    $0x20,%esp
}
  801e66:	c9                   	leave  
  801e67:	c3                   	ret    

00801e68 <sys_ipc_disconnect>:
int sys_ipc_disconnect(uint32 mailboxHandle)
{
  801e68:	55                   	push   %ebp
  801e69:	89 e5                	mov    %esp,%ebp
  801e6b:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_disconnect, mailboxHandle, 0, 0, 0, 0);
  801e6e:	83 ec 08             	sub    $0x8,%esp
  801e71:	6a 00                	push   $0x0
  801e73:	6a 00                	push   $0x0
  801e75:	6a 00                	push   $0x0
  801e77:	6a 00                	push   $0x0
  801e79:	ff 75 08             	pushl  0x8(%ebp)
  801e7c:	6a 2d                	push   $0x2d
  801e7e:	e8 00 f7 ff ff       	call   801583 <syscall>
  801e83:	83 c4 20             	add    $0x20,%esp
}
  801e86:	c9                   	leave  
  801e87:	c3                   	ret    

00801e88 <sys_ipc_create_mailbox>:
int sys_ipc_create_mailbox(char *mailboxName)
{
  801e88:	55                   	push   %ebp
  801e89:	89 e5                	mov    %esp,%ebp
  801e8b:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_create_mailbox, (uint32)mailboxName, 0, 0, 0, 0);
  801e8e:	8b 45 08             	mov    0x8(%ebp),%eax
  801e91:	83 ec 08             	sub    $0x8,%esp
  801e94:	6a 00                	push   $0x0
  801e96:	6a 00                	push   $0x0
  801e98:	6a 00                	push   $0x0
  801e9a:	6a 00                	push   $0x0
  801e9c:	50                   	push   %eax
  801e9d:	6a 2e                	push   $0x2e
  801e9f:	e8 df f6 ff ff       	call   801583 <syscall>
  801ea4:	83 c4 20             	add    $0x20,%esp
}
  801ea7:	c9                   	leave  
  801ea8:	c3                   	ret    

00801ea9 <sys_ipc_delete_mailbox>:
int sys_ipc_delete_mailbox(uint32 mailboxHandle)
{
  801ea9:	55                   	push   %ebp
  801eaa:	89 e5                	mov    %esp,%ebp
  801eac:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_delete_mailbox, mailboxHandle, 0, 0, 0, 0);
  801eaf:	83 ec 08             	sub    $0x8,%esp
  801eb2:	6a 00                	push   $0x0
  801eb4:	6a 00                	push   $0x0
  801eb6:	6a 00                	push   $0x0
  801eb8:	6a 00                	push   $0x0
  801eba:	ff 75 08             	pushl  0x8(%ebp)
  801ebd:	6a 2f                	push   $0x2f
  801ebf:	e8 bf f6 ff ff       	call   801583 <syscall>
  801ec4:	83 c4 20             	add    $0x20,%esp
}
  801ec7:	c9                   	leave  
  801ec8:	c3                   	ret    

00801ec9 <sys_ipc_send>:
int sys_ipc_send(uint32 destMailboxHandle, struct Message *msg)
{
  801ec9:	55                   	push   %ebp
  801eca:	89 e5                	mov    %esp,%ebp
  801ecc:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_send, destMailboxHandle, (uint32)msg, 0, 0, 0);
  801ecf:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ed2:	83 ec 08             	sub    $0x8,%esp
  801ed5:	6a 00                	push   $0x0
  801ed7:	6a 00                	push   $0x0
  801ed9:	6a 00                	push   $0x0
  801edb:	50                   	push   %eax
  801edc:	ff 75 08             	pushl  0x8(%ebp)
  801edf:	6a 30                	push   $0x30
  801ee1:	e8 9d f6 ff ff       	call   801583 <syscall>
  801ee6:	83 c4 20             	add    $0x20,%esp
}
  801ee9:	c9                   	leave  
  801eea:	c3                   	ret    

00801eeb <sys_ipc_receive>:
int sys_ipc_receive(uint32 srcMailboxHandle, struct Message *msg)
{
  801eeb:	55                   	push   %ebp
  801eec:	89 e5                	mov    %esp,%ebp
  801eee:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_receive, srcMailboxHandle, (uint32)msg, 0, 0, 0);
  801ef1:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ef4:	83 ec 08             	sub    $0x8,%esp
  801ef7:	6a 00                	push   $0x0
  801ef9:	6a 00                	push   $0x0
  801efb:	6a 00                	push   $0x0
  801efd:	50                   	push   %eax
  801efe:	ff 75 08             	pushl  0x8(%ebp)
  801f01:	6a 31                	push   $0x31
  801f03:	e8 7b f6 ff ff       	call   801583 <syscall>
  801f08:	83 c4 20             	add    $0x20,%esp
}
  801f0b:	c9                   	leave  
  801f0c:	c3                   	ret    

00801f0d <sys_ipc_broadcast>:
int sys_ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  801f0d:	55                   	push   %ebp
  801f0e:	89 e5                	mov    %esp,%ebp
  801f10:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_broadcast, destMailboxHandle, (uint32)msg, 0, 0, 0);
  801f13:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f16:	83 ec 08             	sub    $0x8,%esp
  801f19:	6a 00                	push   $0x0
  801f1b:	6a 00                	push   $0x0
  801f1d:	6a 00                	push   $0x0
  801f1f:	50                   	push   %eax
  801f20:	ff 75 08             	pushl  0x8(%ebp)
  801f23:	6a 32                	push   $0x32
  801f25:	e8 59 f6 ff ff       	call   801583 <syscall>
  801f2a:	83 c4 20             	add    $0x20,%esp
}
  801f2d:	c9                   	leave  
  801f2e:	c3                   	ret    
  801f2f:	90                   	nop

00801f30 <__udivdi3>:
  801f30:	55                   	push   %ebp
  801f31:	57                   	push   %edi
  801f32:	56                   	push   %esi
  801f33:	53                   	push   %ebx
  801f34:	83 ec 1c             	sub    $0x1c,%esp
  801f37:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801f3b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801f3f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801f43:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801f47:	89 ca                	mov    %ecx,%edx
  801f49:	89 f8                	mov    %edi,%eax
  801f4b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801f4f:	85 f6                	test   %esi,%esi
  801f51:	75 2d                	jne    801f80 <__udivdi3+0x50>
  801f53:	39 cf                	cmp    %ecx,%edi
  801f55:	77 65                	ja     801fbc <__udivdi3+0x8c>
  801f57:	89 fd                	mov    %edi,%ebp
  801f59:	85 ff                	test   %edi,%edi
  801f5b:	75 0b                	jne    801f68 <__udivdi3+0x38>
  801f5d:	b8 01 00 00 00       	mov    $0x1,%eax
  801f62:	31 d2                	xor    %edx,%edx
  801f64:	f7 f7                	div    %edi
  801f66:	89 c5                	mov    %eax,%ebp
  801f68:	31 d2                	xor    %edx,%edx
  801f6a:	89 c8                	mov    %ecx,%eax
  801f6c:	f7 f5                	div    %ebp
  801f6e:	89 c1                	mov    %eax,%ecx
  801f70:	89 d8                	mov    %ebx,%eax
  801f72:	f7 f5                	div    %ebp
  801f74:	89 cf                	mov    %ecx,%edi
  801f76:	89 fa                	mov    %edi,%edx
  801f78:	83 c4 1c             	add    $0x1c,%esp
  801f7b:	5b                   	pop    %ebx
  801f7c:	5e                   	pop    %esi
  801f7d:	5f                   	pop    %edi
  801f7e:	5d                   	pop    %ebp
  801f7f:	c3                   	ret    
  801f80:	39 ce                	cmp    %ecx,%esi
  801f82:	77 28                	ja     801fac <__udivdi3+0x7c>
  801f84:	0f bd fe             	bsr    %esi,%edi
  801f87:	83 f7 1f             	xor    $0x1f,%edi
  801f8a:	75 40                	jne    801fcc <__udivdi3+0x9c>
  801f8c:	39 ce                	cmp    %ecx,%esi
  801f8e:	72 0a                	jb     801f9a <__udivdi3+0x6a>
  801f90:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801f94:	0f 87 9e 00 00 00    	ja     802038 <__udivdi3+0x108>
  801f9a:	b8 01 00 00 00       	mov    $0x1,%eax
  801f9f:	89 fa                	mov    %edi,%edx
  801fa1:	83 c4 1c             	add    $0x1c,%esp
  801fa4:	5b                   	pop    %ebx
  801fa5:	5e                   	pop    %esi
  801fa6:	5f                   	pop    %edi
  801fa7:	5d                   	pop    %ebp
  801fa8:	c3                   	ret    
  801fa9:	8d 76 00             	lea    0x0(%esi),%esi
  801fac:	31 ff                	xor    %edi,%edi
  801fae:	31 c0                	xor    %eax,%eax
  801fb0:	89 fa                	mov    %edi,%edx
  801fb2:	83 c4 1c             	add    $0x1c,%esp
  801fb5:	5b                   	pop    %ebx
  801fb6:	5e                   	pop    %esi
  801fb7:	5f                   	pop    %edi
  801fb8:	5d                   	pop    %ebp
  801fb9:	c3                   	ret    
  801fba:	66 90                	xchg   %ax,%ax
  801fbc:	89 d8                	mov    %ebx,%eax
  801fbe:	f7 f7                	div    %edi
  801fc0:	31 ff                	xor    %edi,%edi
  801fc2:	89 fa                	mov    %edi,%edx
  801fc4:	83 c4 1c             	add    $0x1c,%esp
  801fc7:	5b                   	pop    %ebx
  801fc8:	5e                   	pop    %esi
  801fc9:	5f                   	pop    %edi
  801fca:	5d                   	pop    %ebp
  801fcb:	c3                   	ret    
  801fcc:	bd 20 00 00 00       	mov    $0x20,%ebp
  801fd1:	89 eb                	mov    %ebp,%ebx
  801fd3:	29 fb                	sub    %edi,%ebx
  801fd5:	89 f9                	mov    %edi,%ecx
  801fd7:	d3 e6                	shl    %cl,%esi
  801fd9:	89 c5                	mov    %eax,%ebp
  801fdb:	88 d9                	mov    %bl,%cl
  801fdd:	d3 ed                	shr    %cl,%ebp
  801fdf:	89 e9                	mov    %ebp,%ecx
  801fe1:	09 f1                	or     %esi,%ecx
  801fe3:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801fe7:	89 f9                	mov    %edi,%ecx
  801fe9:	d3 e0                	shl    %cl,%eax
  801feb:	89 c5                	mov    %eax,%ebp
  801fed:	89 d6                	mov    %edx,%esi
  801fef:	88 d9                	mov    %bl,%cl
  801ff1:	d3 ee                	shr    %cl,%esi
  801ff3:	89 f9                	mov    %edi,%ecx
  801ff5:	d3 e2                	shl    %cl,%edx
  801ff7:	8b 44 24 08          	mov    0x8(%esp),%eax
  801ffb:	88 d9                	mov    %bl,%cl
  801ffd:	d3 e8                	shr    %cl,%eax
  801fff:	09 c2                	or     %eax,%edx
  802001:	89 d0                	mov    %edx,%eax
  802003:	89 f2                	mov    %esi,%edx
  802005:	f7 74 24 0c          	divl   0xc(%esp)
  802009:	89 d6                	mov    %edx,%esi
  80200b:	89 c3                	mov    %eax,%ebx
  80200d:	f7 e5                	mul    %ebp
  80200f:	39 d6                	cmp    %edx,%esi
  802011:	72 19                	jb     80202c <__udivdi3+0xfc>
  802013:	74 0b                	je     802020 <__udivdi3+0xf0>
  802015:	89 d8                	mov    %ebx,%eax
  802017:	31 ff                	xor    %edi,%edi
  802019:	e9 58 ff ff ff       	jmp    801f76 <__udivdi3+0x46>
  80201e:	66 90                	xchg   %ax,%ax
  802020:	8b 54 24 08          	mov    0x8(%esp),%edx
  802024:	89 f9                	mov    %edi,%ecx
  802026:	d3 e2                	shl    %cl,%edx
  802028:	39 c2                	cmp    %eax,%edx
  80202a:	73 e9                	jae    802015 <__udivdi3+0xe5>
  80202c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80202f:	31 ff                	xor    %edi,%edi
  802031:	e9 40 ff ff ff       	jmp    801f76 <__udivdi3+0x46>
  802036:	66 90                	xchg   %ax,%ax
  802038:	31 c0                	xor    %eax,%eax
  80203a:	e9 37 ff ff ff       	jmp    801f76 <__udivdi3+0x46>
  80203f:	90                   	nop

00802040 <__umoddi3>:
  802040:	55                   	push   %ebp
  802041:	57                   	push   %edi
  802042:	56                   	push   %esi
  802043:	53                   	push   %ebx
  802044:	83 ec 1c             	sub    $0x1c,%esp
  802047:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80204b:	8b 74 24 34          	mov    0x34(%esp),%esi
  80204f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802053:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802057:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80205b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80205f:	89 f3                	mov    %esi,%ebx
  802061:	89 fa                	mov    %edi,%edx
  802063:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802067:	89 34 24             	mov    %esi,(%esp)
  80206a:	85 c0                	test   %eax,%eax
  80206c:	75 1a                	jne    802088 <__umoddi3+0x48>
  80206e:	39 f7                	cmp    %esi,%edi
  802070:	0f 86 a2 00 00 00    	jbe    802118 <__umoddi3+0xd8>
  802076:	89 c8                	mov    %ecx,%eax
  802078:	89 f2                	mov    %esi,%edx
  80207a:	f7 f7                	div    %edi
  80207c:	89 d0                	mov    %edx,%eax
  80207e:	31 d2                	xor    %edx,%edx
  802080:	83 c4 1c             	add    $0x1c,%esp
  802083:	5b                   	pop    %ebx
  802084:	5e                   	pop    %esi
  802085:	5f                   	pop    %edi
  802086:	5d                   	pop    %ebp
  802087:	c3                   	ret    
  802088:	39 f0                	cmp    %esi,%eax
  80208a:	0f 87 ac 00 00 00    	ja     80213c <__umoddi3+0xfc>
  802090:	0f bd e8             	bsr    %eax,%ebp
  802093:	83 f5 1f             	xor    $0x1f,%ebp
  802096:	0f 84 ac 00 00 00    	je     802148 <__umoddi3+0x108>
  80209c:	bf 20 00 00 00       	mov    $0x20,%edi
  8020a1:	29 ef                	sub    %ebp,%edi
  8020a3:	89 fe                	mov    %edi,%esi
  8020a5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8020a9:	89 e9                	mov    %ebp,%ecx
  8020ab:	d3 e0                	shl    %cl,%eax
  8020ad:	89 d7                	mov    %edx,%edi
  8020af:	89 f1                	mov    %esi,%ecx
  8020b1:	d3 ef                	shr    %cl,%edi
  8020b3:	09 c7                	or     %eax,%edi
  8020b5:	89 e9                	mov    %ebp,%ecx
  8020b7:	d3 e2                	shl    %cl,%edx
  8020b9:	89 14 24             	mov    %edx,(%esp)
  8020bc:	89 d8                	mov    %ebx,%eax
  8020be:	d3 e0                	shl    %cl,%eax
  8020c0:	89 c2                	mov    %eax,%edx
  8020c2:	8b 44 24 08          	mov    0x8(%esp),%eax
  8020c6:	d3 e0                	shl    %cl,%eax
  8020c8:	89 44 24 04          	mov    %eax,0x4(%esp)
  8020cc:	8b 44 24 08          	mov    0x8(%esp),%eax
  8020d0:	89 f1                	mov    %esi,%ecx
  8020d2:	d3 e8                	shr    %cl,%eax
  8020d4:	09 d0                	or     %edx,%eax
  8020d6:	d3 eb                	shr    %cl,%ebx
  8020d8:	89 da                	mov    %ebx,%edx
  8020da:	f7 f7                	div    %edi
  8020dc:	89 d3                	mov    %edx,%ebx
  8020de:	f7 24 24             	mull   (%esp)
  8020e1:	89 c6                	mov    %eax,%esi
  8020e3:	89 d1                	mov    %edx,%ecx
  8020e5:	39 d3                	cmp    %edx,%ebx
  8020e7:	0f 82 87 00 00 00    	jb     802174 <__umoddi3+0x134>
  8020ed:	0f 84 91 00 00 00    	je     802184 <__umoddi3+0x144>
  8020f3:	8b 54 24 04          	mov    0x4(%esp),%edx
  8020f7:	29 f2                	sub    %esi,%edx
  8020f9:	19 cb                	sbb    %ecx,%ebx
  8020fb:	89 d8                	mov    %ebx,%eax
  8020fd:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802101:	d3 e0                	shl    %cl,%eax
  802103:	89 e9                	mov    %ebp,%ecx
  802105:	d3 ea                	shr    %cl,%edx
  802107:	09 d0                	or     %edx,%eax
  802109:	89 e9                	mov    %ebp,%ecx
  80210b:	d3 eb                	shr    %cl,%ebx
  80210d:	89 da                	mov    %ebx,%edx
  80210f:	83 c4 1c             	add    $0x1c,%esp
  802112:	5b                   	pop    %ebx
  802113:	5e                   	pop    %esi
  802114:	5f                   	pop    %edi
  802115:	5d                   	pop    %ebp
  802116:	c3                   	ret    
  802117:	90                   	nop
  802118:	89 fd                	mov    %edi,%ebp
  80211a:	85 ff                	test   %edi,%edi
  80211c:	75 0b                	jne    802129 <__umoddi3+0xe9>
  80211e:	b8 01 00 00 00       	mov    $0x1,%eax
  802123:	31 d2                	xor    %edx,%edx
  802125:	f7 f7                	div    %edi
  802127:	89 c5                	mov    %eax,%ebp
  802129:	89 f0                	mov    %esi,%eax
  80212b:	31 d2                	xor    %edx,%edx
  80212d:	f7 f5                	div    %ebp
  80212f:	89 c8                	mov    %ecx,%eax
  802131:	f7 f5                	div    %ebp
  802133:	89 d0                	mov    %edx,%eax
  802135:	e9 44 ff ff ff       	jmp    80207e <__umoddi3+0x3e>
  80213a:	66 90                	xchg   %ax,%ax
  80213c:	89 c8                	mov    %ecx,%eax
  80213e:	89 f2                	mov    %esi,%edx
  802140:	83 c4 1c             	add    $0x1c,%esp
  802143:	5b                   	pop    %ebx
  802144:	5e                   	pop    %esi
  802145:	5f                   	pop    %edi
  802146:	5d                   	pop    %ebp
  802147:	c3                   	ret    
  802148:	3b 04 24             	cmp    (%esp),%eax
  80214b:	72 06                	jb     802153 <__umoddi3+0x113>
  80214d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802151:	77 0f                	ja     802162 <__umoddi3+0x122>
  802153:	89 f2                	mov    %esi,%edx
  802155:	29 f9                	sub    %edi,%ecx
  802157:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80215b:	89 14 24             	mov    %edx,(%esp)
  80215e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802162:	8b 44 24 04          	mov    0x4(%esp),%eax
  802166:	8b 14 24             	mov    (%esp),%edx
  802169:	83 c4 1c             	add    $0x1c,%esp
  80216c:	5b                   	pop    %ebx
  80216d:	5e                   	pop    %esi
  80216e:	5f                   	pop    %edi
  80216f:	5d                   	pop    %ebp
  802170:	c3                   	ret    
  802171:	8d 76 00             	lea    0x0(%esi),%esi
  802174:	2b 04 24             	sub    (%esp),%eax
  802177:	19 fa                	sbb    %edi,%edx
  802179:	89 d1                	mov    %edx,%ecx
  80217b:	89 c6                	mov    %eax,%esi
  80217d:	e9 71 ff ff ff       	jmp    8020f3 <__umoddi3+0xb3>
  802182:	66 90                	xchg   %ax,%ax
  802184:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802188:	72 ea                	jb     802174 <__umoddi3+0x134>
  80218a:	89 d9                	mov    %ebx,%ecx
  80218c:	e9 62 ff ff ff       	jmp    8020f3 <__umoddi3+0xb3>
