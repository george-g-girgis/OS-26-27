
obj/user/ipc1_receiver1:     file format elf32-i386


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
  800031:	e8 f5 00 00 00       	call   80012b <libmain>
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
  80003b:	81 ec f8 00 00 00    	sub    $0xf8,%esp
	printStats = 0;
  800041:	c7 05 00 30 80 00 00 	movl   $0x0,0x803000
  800048:	00 00 00 

	int ret ;

	//Env ID
	int envID = myEnv->env_id;
  80004b:	a1 20 30 80 00       	mov    0x803020,%eax
  800050:	8b 00                	mov    (%eax),%eax
  800052:	89 45 ec             	mov    %eax,-0x14(%ebp)
	char myID[NAMELEN];
	ltostr(envID, myID);
  800055:	83 ec 08             	sub    $0x8,%esp
  800058:	8d 45 a8             	lea    -0x58(%ebp),%eax
  80005b:	50                   	push   %eax
  80005c:	ff 75 ec             	pushl  -0x14(%ebp)
  80005f:	e8 3f 12 00 00       	call   8012a3 <ltostr>
  800064:	83 c4 10             	add    $0x10,%esp

	//Receive the message(s) from the sender(s) until a NULL message is received from the master
	struct Message msg1;
	int total = 0;
  800067:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int expected = 0;
  80006e:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
	do
	{
		msg1.receiverID = envID;
  800075:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800078:	89 85 19 ff ff ff    	mov    %eax,-0xe7(%ebp)
		msg1.length = MSG_MAX_SIZE;
  80007e:	66 c7 45 9e 80 00    	movw   $0x80,-0x62(%ebp)
		{
			ret = ipc_receive(0, &msg1);
  800084:	83 ec 08             	sub    $0x8,%esp
  800087:	8d 85 15 ff ff ff    	lea    -0xeb(%ebp),%eax
  80008d:	50                   	push   %eax
  80008e:	6a 00                	push   $0x0
  800090:	e8 fa 1b 00 00       	call   801c8f <ipc_receive>
  800095:	83 c4 10             	add    $0x10,%esp
  800098:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (ret != 0)
  80009b:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80009f:	74 14                	je     8000b5 <_main+0x7d>
				panic("Failed to receive the message");
  8000a1:	83 ec 04             	sub    $0x4,%esp
  8000a4:	68 40 22 80 00       	push   $0x802240
  8000a9:	6a 20                	push   $0x20
  8000ab:	68 5e 22 80 00       	push   $0x80225e
  8000b0:	e8 f2 02 00 00       	call   8003a7 <_panic>
		}
		if (msg1.type == MSG_DATA)
  8000b5:	8a 85 1d ff ff ff    	mov    -0xe3(%ebp),%al
  8000bb:	3c 01                	cmp    $0x1,%al
  8000bd:	75 2a                	jne    8000e9 <_main+0xb1>
		{
			total += strtol((char*)msg1.data, NULL, 10);
  8000bf:	83 ec 04             	sub    $0x4,%esp
  8000c2:	6a 0a                	push   $0xa
  8000c4:	6a 00                	push   $0x0
  8000c6:	8d 85 15 ff ff ff    	lea    -0xeb(%ebp),%eax
  8000cc:	83 c0 09             	add    $0x9,%eax
  8000cf:	50                   	push   %eax
  8000d0:	e8 88 10 00 00       	call   80115d <strtol>
  8000d5:	83 c4 10             	add    $0x10,%esp
  8000d8:	01 45 f4             	add    %eax,-0xc(%ebp)
			expected += msg1.senderID;
  8000db:	8b 95 15 ff ff ff    	mov    -0xeb(%ebp),%edx
  8000e1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8000e4:	01 d0                	add    %edx,%eax
  8000e6:	89 45 f0             	mov    %eax,-0x10(%ebp)
		}
		//delay for a while (make receiver slower than senders)
		env_sleep(2000);
  8000e9:	83 ec 0c             	sub    $0xc,%esp
  8000ec:	68 d0 07 00 00       	push   $0x7d0
  8000f1:	e8 d7 19 00 00       	call   801acd <env_sleep>
  8000f6:	83 c4 10             	add    $0x10,%esp

	} while (msg1.type != MSG_NULL);
  8000f9:	8a 85 1d ff ff ff    	mov    -0xe3(%ebp),%al
  8000ff:	3c 02                	cmp    $0x2,%al
  800101:	0f 85 6e ff ff ff    	jne    800075 <_main+0x3d>

	//Check the result
	if (total != expected)
  800107:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80010a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80010d:	74 14                	je     800123 <_main+0xeb>
		panic("error! message content is incorrect");
  80010f:	83 ec 04             	sub    $0x4,%esp
  800112:	68 74 22 80 00       	push   $0x802274
  800117:	6a 2e                	push   $0x2e
  800119:	68 5e 22 80 00       	push   $0x80225e
  80011e:	e8 84 02 00 00       	call   8003a7 <_panic>

	//Acknowledge the master
	inctst();
  800123:	e8 21 18 00 00       	call   801949 <inctst>
}
  800128:	90                   	nop
  800129:	c9                   	leave  
  80012a:	c3                   	ret    

0080012b <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80012b:	55                   	push   %ebp
  80012c:	89 e5                	mov    %esp,%ebp
  80012e:	57                   	push   %edi
  80012f:	56                   	push   %esi
  800130:	53                   	push   %ebx
  800131:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800137:	e8 05 17 00 00       	call   801841 <sys_getenvindex>
  80013c:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80013f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800142:	89 d0                	mov    %edx,%eax
  800144:	c1 e0 03             	shl    $0x3,%eax
  800147:	01 d0                	add    %edx,%eax
  800149:	c1 e0 05             	shl    $0x5,%eax
  80014c:	01 d0                	add    %edx,%eax
  80014e:	c1 e0 04             	shl    $0x4,%eax
  800151:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800156:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80015b:	a1 20 30 80 00       	mov    0x803020,%eax
  800160:	8a 40 10             	mov    0x10(%eax),%al
  800163:	84 c0                	test   %al,%al
  800165:	74 0d                	je     800174 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800167:	a1 20 30 80 00       	mov    0x803020,%eax
  80016c:	83 c0 10             	add    $0x10,%eax
  80016f:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800174:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800178:	7e 0a                	jle    800184 <libmain+0x59>
		binaryname = argv[0];
  80017a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80017d:	8b 00                	mov    (%eax),%eax
  80017f:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  800184:	83 ec 08             	sub    $0x8,%esp
  800187:	ff 75 0c             	pushl  0xc(%ebp)
  80018a:	ff 75 08             	pushl  0x8(%ebp)
  80018d:	e8 a6 fe ff ff       	call   800038 <_main>
  800192:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800195:	a1 00 30 80 00       	mov    0x803000,%eax
  80019a:	85 c0                	test   %eax,%eax
  80019c:	0f 84 d3 01 00 00    	je     800375 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8001a2:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001a8:	bb 13 24 80 00       	mov    $0x802413,%ebx
  8001ad:	ba 0e 00 00 00       	mov    $0xe,%edx
  8001b2:	89 c7                	mov    %eax,%edi
  8001b4:	89 de                	mov    %ebx,%esi
  8001b6:	89 d1                	mov    %edx,%ecx
  8001b8:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001ba:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8001c0:	b9 56 00 00 00       	mov    $0x56,%ecx
  8001c5:	b0 00                	mov    $0x0,%al
  8001c7:	89 d7                	mov    %edx,%edi
  8001c9:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8001cb:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8001d2:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8001d5:	83 ec 08             	sub    $0x8,%esp
  8001d8:	50                   	push   %eax
  8001d9:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001df:	50                   	push   %eax
  8001e0:	e8 5c 18 00 00       	call   801a41 <sys_utilities>
  8001e5:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001e8:	e8 dc 13 00 00       	call   8015c9 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8001ed:	83 ec 0c             	sub    $0xc,%esp
  8001f0:	68 b0 22 80 00       	push   $0x8022b0
  8001f5:	e8 7b 04 00 00       	call   800675 <cprintf>
  8001fa:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8001fd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800200:	85 c0                	test   %eax,%eax
  800202:	74 58                	je     80025c <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800204:	e8 56 18 00 00       	call   801a5f <sys_get_optimal_num_faults>
  800209:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80020c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800212:	bb 77 24 80 00       	mov    $0x802477,%ebx
  800217:	ba 11 00 00 00       	mov    $0x11,%edx
  80021c:	89 c7                	mov    %eax,%edi
  80021e:	89 de                	mov    %ebx,%esi
  800220:	89 d1                	mov    %edx,%ecx
  800222:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800224:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800227:	b9 53 00 00 00       	mov    $0x53,%ecx
  80022c:	b0 00                	mov    $0x0,%al
  80022e:	89 d7                	mov    %edx,%edi
  800230:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800232:	83 ec 08             	sub    $0x8,%esp
  800235:	ff 75 dc             	pushl  -0x24(%ebp)
  800238:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80023e:	50                   	push   %eax
  80023f:	e8 fd 17 00 00       	call   801a41 <sys_utilities>
  800244:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800247:	83 ec 08             	sub    $0x8,%esp
  80024a:	ff 75 dc             	pushl  -0x24(%ebp)
  80024d:	68 d8 22 80 00       	push   $0x8022d8
  800252:	e8 1e 04 00 00       	call   800675 <cprintf>
  800257:	83 c4 10             	add    $0x10,%esp
  80025a:	eb 59                	jmp    8002b5 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80025c:	a1 20 30 80 00       	mov    0x803020,%eax
  800261:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800267:	a1 20 30 80 00       	mov    0x803020,%eax
  80026c:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800272:	83 ec 04             	sub    $0x4,%esp
  800275:	52                   	push   %edx
  800276:	50                   	push   %eax
  800277:	68 fc 22 80 00       	push   $0x8022fc
  80027c:	e8 f4 03 00 00       	call   800675 <cprintf>
  800281:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800284:	a1 20 30 80 00       	mov    0x803020,%eax
  800289:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  80028f:	a1 20 30 80 00       	mov    0x803020,%eax
  800294:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  80029a:	a1 20 30 80 00       	mov    0x803020,%eax
  80029f:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8002a5:	51                   	push   %ecx
  8002a6:	52                   	push   %edx
  8002a7:	50                   	push   %eax
  8002a8:	68 28 23 80 00       	push   $0x802328
  8002ad:	e8 c3 03 00 00       	call   800675 <cprintf>
  8002b2:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8002b5:	a1 20 30 80 00       	mov    0x803020,%eax
  8002ba:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8002c0:	83 ec 08             	sub    $0x8,%esp
  8002c3:	50                   	push   %eax
  8002c4:	68 85 23 80 00       	push   $0x802385
  8002c9:	e8 a7 03 00 00       	call   800675 <cprintf>
  8002ce:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8002d1:	83 ec 0c             	sub    $0xc,%esp
  8002d4:	68 9e 23 80 00       	push   $0x80239e
  8002d9:	e8 97 03 00 00       	call   800675 <cprintf>
  8002de:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002e1:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8002e8:	eb 28                	jmp    800312 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8002ea:	a1 20 30 80 00       	mov    0x803020,%eax
  8002ef:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8002f2:	81 c2 74 04 00 00    	add    $0x474,%edx
  8002f8:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8002fb:	83 ec 04             	sub    $0x4,%esp
  8002fe:	50                   	push   %eax
  8002ff:	ff 75 e4             	pushl  -0x1c(%ebp)
  800302:	68 ba 23 80 00       	push   $0x8023ba
  800307:	e8 69 03 00 00       	call   800675 <cprintf>
  80030c:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80030f:	ff 45 e4             	incl   -0x1c(%ebp)
  800312:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800316:	7e d2                	jle    8002ea <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800318:	83 ec 0c             	sub    $0xc,%esp
  80031b:	68 c9 23 80 00       	push   $0x8023c9
  800320:	e8 50 03 00 00       	call   800675 <cprintf>
  800325:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800328:	a1 20 30 80 00       	mov    0x803020,%eax
  80032d:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800333:	83 ec 08             	sub    $0x8,%esp
  800336:	50                   	push   %eax
  800337:	68 d0 23 80 00       	push   $0x8023d0
  80033c:	e8 34 03 00 00       	call   800675 <cprintf>
  800341:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800344:	a1 20 30 80 00       	mov    0x803020,%eax
  800349:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  80034f:	83 ec 08             	sub    $0x8,%esp
  800352:	50                   	push   %eax
  800353:	68 f0 23 80 00       	push   $0x8023f0
  800358:	e8 18 03 00 00       	call   800675 <cprintf>
  80035d:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800360:	83 ec 0c             	sub    $0xc,%esp
  800363:	68 b0 22 80 00       	push   $0x8022b0
  800368:	e8 08 03 00 00       	call   800675 <cprintf>
  80036d:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800370:	e8 6e 12 00 00       	call   8015e3 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800375:	e8 1f 00 00 00       	call   800399 <exit>
}
  80037a:	90                   	nop
  80037b:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80037e:	5b                   	pop    %ebx
  80037f:	5e                   	pop    %esi
  800380:	5f                   	pop    %edi
  800381:	5d                   	pop    %ebp
  800382:	c3                   	ret    

00800383 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800383:	55                   	push   %ebp
  800384:	89 e5                	mov    %esp,%ebp
  800386:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800389:	83 ec 0c             	sub    $0xc,%esp
  80038c:	6a 00                	push   $0x0
  80038e:	e8 7a 14 00 00       	call   80180d <sys_destroy_env>
  800393:	83 c4 10             	add    $0x10,%esp
}
  800396:	90                   	nop
  800397:	c9                   	leave  
  800398:	c3                   	ret    

00800399 <exit>:

void
exit(void)
{
  800399:	55                   	push   %ebp
  80039a:	89 e5                	mov    %esp,%ebp
  80039c:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80039f:	e8 cf 14 00 00       	call   801873 <sys_exit_env>
}
  8003a4:	90                   	nop
  8003a5:	c9                   	leave  
  8003a6:	c3                   	ret    

008003a7 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8003a7:	55                   	push   %ebp
  8003a8:	89 e5                	mov    %esp,%ebp
  8003aa:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8003ad:	8d 45 10             	lea    0x10(%ebp),%eax
  8003b0:	83 c0 04             	add    $0x4,%eax
  8003b3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8003b6:	a1 28 31 80 00       	mov    0x803128,%eax
  8003bb:	85 c0                	test   %eax,%eax
  8003bd:	74 16                	je     8003d5 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8003bf:	a1 28 31 80 00       	mov    0x803128,%eax
  8003c4:	83 ec 08             	sub    $0x8,%esp
  8003c7:	50                   	push   %eax
  8003c8:	68 dc 24 80 00       	push   $0x8024dc
  8003cd:	e8 a3 02 00 00       	call   800675 <cprintf>
  8003d2:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8003d5:	a1 04 30 80 00       	mov    0x803004,%eax
  8003da:	83 ec 0c             	sub    $0xc,%esp
  8003dd:	ff 75 0c             	pushl  0xc(%ebp)
  8003e0:	ff 75 08             	pushl  0x8(%ebp)
  8003e3:	50                   	push   %eax
  8003e4:	68 e4 24 80 00       	push   $0x8024e4
  8003e9:	6a 74                	push   $0x74
  8003eb:	e8 b2 02 00 00       	call   8006a2 <cprintf_colored>
  8003f0:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8003f3:	8b 45 10             	mov    0x10(%ebp),%eax
  8003f6:	83 ec 08             	sub    $0x8,%esp
  8003f9:	ff 75 f4             	pushl  -0xc(%ebp)
  8003fc:	50                   	push   %eax
  8003fd:	e8 04 02 00 00       	call   800606 <vcprintf>
  800402:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800405:	83 ec 08             	sub    $0x8,%esp
  800408:	6a 00                	push   $0x0
  80040a:	68 0c 25 80 00       	push   $0x80250c
  80040f:	e8 f2 01 00 00       	call   800606 <vcprintf>
  800414:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800417:	e8 7d ff ff ff       	call   800399 <exit>

	// should not return here
	while (1) ;
  80041c:	eb fe                	jmp    80041c <_panic+0x75>

0080041e <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80041e:	55                   	push   %ebp
  80041f:	89 e5                	mov    %esp,%ebp
  800421:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800424:	a1 20 30 80 00       	mov    0x803020,%eax
  800429:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80042f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800432:	39 c2                	cmp    %eax,%edx
  800434:	74 14                	je     80044a <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800436:	83 ec 04             	sub    $0x4,%esp
  800439:	68 10 25 80 00       	push   $0x802510
  80043e:	6a 26                	push   $0x26
  800440:	68 5c 25 80 00       	push   $0x80255c
  800445:	e8 5d ff ff ff       	call   8003a7 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  80044a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800451:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800458:	e9 c5 00 00 00       	jmp    800522 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80045d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800460:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800467:	8b 45 08             	mov    0x8(%ebp),%eax
  80046a:	01 d0                	add    %edx,%eax
  80046c:	8b 00                	mov    (%eax),%eax
  80046e:	85 c0                	test   %eax,%eax
  800470:	75 08                	jne    80047a <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800472:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800475:	e9 a5 00 00 00       	jmp    80051f <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80047a:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800481:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800488:	eb 69                	jmp    8004f3 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80048a:	a1 20 30 80 00       	mov    0x803020,%eax
  80048f:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800495:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800498:	89 d0                	mov    %edx,%eax
  80049a:	01 c0                	add    %eax,%eax
  80049c:	01 d0                	add    %edx,%eax
  80049e:	c1 e0 03             	shl    $0x3,%eax
  8004a1:	01 c8                	add    %ecx,%eax
  8004a3:	8a 40 04             	mov    0x4(%eax),%al
  8004a6:	84 c0                	test   %al,%al
  8004a8:	75 46                	jne    8004f0 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8004aa:	a1 20 30 80 00       	mov    0x803020,%eax
  8004af:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8004b5:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004b8:	89 d0                	mov    %edx,%eax
  8004ba:	01 c0                	add    %eax,%eax
  8004bc:	01 d0                	add    %edx,%eax
  8004be:	c1 e0 03             	shl    $0x3,%eax
  8004c1:	01 c8                	add    %ecx,%eax
  8004c3:	8b 00                	mov    (%eax),%eax
  8004c5:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8004c8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8004cb:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8004d0:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8004d2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004d5:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8004dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8004df:	01 c8                	add    %ecx,%eax
  8004e1:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8004e3:	39 c2                	cmp    %eax,%edx
  8004e5:	75 09                	jne    8004f0 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8004e7:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8004ee:	eb 15                	jmp    800505 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004f0:	ff 45 e8             	incl   -0x18(%ebp)
  8004f3:	a1 20 30 80 00       	mov    0x803020,%eax
  8004f8:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8004fe:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800501:	39 c2                	cmp    %eax,%edx
  800503:	77 85                	ja     80048a <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800505:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800509:	75 14                	jne    80051f <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80050b:	83 ec 04             	sub    $0x4,%esp
  80050e:	68 68 25 80 00       	push   $0x802568
  800513:	6a 3a                	push   $0x3a
  800515:	68 5c 25 80 00       	push   $0x80255c
  80051a:	e8 88 fe ff ff       	call   8003a7 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80051f:	ff 45 f0             	incl   -0x10(%ebp)
  800522:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800525:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800528:	0f 8c 2f ff ff ff    	jl     80045d <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80052e:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800535:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80053c:	eb 26                	jmp    800564 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80053e:	a1 20 30 80 00       	mov    0x803020,%eax
  800543:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800549:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80054c:	89 d0                	mov    %edx,%eax
  80054e:	01 c0                	add    %eax,%eax
  800550:	01 d0                	add    %edx,%eax
  800552:	c1 e0 03             	shl    $0x3,%eax
  800555:	01 c8                	add    %ecx,%eax
  800557:	8a 40 04             	mov    0x4(%eax),%al
  80055a:	3c 01                	cmp    $0x1,%al
  80055c:	75 03                	jne    800561 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80055e:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800561:	ff 45 e0             	incl   -0x20(%ebp)
  800564:	a1 20 30 80 00       	mov    0x803020,%eax
  800569:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80056f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800572:	39 c2                	cmp    %eax,%edx
  800574:	77 c8                	ja     80053e <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800576:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800579:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80057c:	74 14                	je     800592 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80057e:	83 ec 04             	sub    $0x4,%esp
  800581:	68 bc 25 80 00       	push   $0x8025bc
  800586:	6a 44                	push   $0x44
  800588:	68 5c 25 80 00       	push   $0x80255c
  80058d:	e8 15 fe ff ff       	call   8003a7 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800592:	90                   	nop
  800593:	c9                   	leave  
  800594:	c3                   	ret    

00800595 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800595:	55                   	push   %ebp
  800596:	89 e5                	mov    %esp,%ebp
  800598:	53                   	push   %ebx
  800599:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80059c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80059f:	8b 00                	mov    (%eax),%eax
  8005a1:	8d 48 01             	lea    0x1(%eax),%ecx
  8005a4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005a7:	89 0a                	mov    %ecx,(%edx)
  8005a9:	8b 55 08             	mov    0x8(%ebp),%edx
  8005ac:	88 d1                	mov    %dl,%cl
  8005ae:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005b1:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8005b5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005b8:	8b 00                	mov    (%eax),%eax
  8005ba:	3d ff 00 00 00       	cmp    $0xff,%eax
  8005bf:	75 30                	jne    8005f1 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8005c1:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  8005c7:	a0 40 30 80 00       	mov    0x803040,%al
  8005cc:	0f b6 c0             	movzbl %al,%eax
  8005cf:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005d2:	8b 09                	mov    (%ecx),%ecx
  8005d4:	89 cb                	mov    %ecx,%ebx
  8005d6:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005d9:	83 c1 08             	add    $0x8,%ecx
  8005dc:	52                   	push   %edx
  8005dd:	50                   	push   %eax
  8005de:	53                   	push   %ebx
  8005df:	51                   	push   %ecx
  8005e0:	e8 a0 0f 00 00       	call   801585 <sys_cputs>
  8005e5:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8005e8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005eb:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8005f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005f4:	8b 40 04             	mov    0x4(%eax),%eax
  8005f7:	8d 50 01             	lea    0x1(%eax),%edx
  8005fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005fd:	89 50 04             	mov    %edx,0x4(%eax)
}
  800600:	90                   	nop
  800601:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800604:	c9                   	leave  
  800605:	c3                   	ret    

00800606 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800606:	55                   	push   %ebp
  800607:	89 e5                	mov    %esp,%ebp
  800609:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80060f:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800616:	00 00 00 
	b.cnt = 0;
  800619:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800620:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800623:	ff 75 0c             	pushl  0xc(%ebp)
  800626:	ff 75 08             	pushl  0x8(%ebp)
  800629:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80062f:	50                   	push   %eax
  800630:	68 95 05 80 00       	push   $0x800595
  800635:	e8 5a 02 00 00       	call   800894 <vprintfmt>
  80063a:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80063d:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  800643:	a0 40 30 80 00       	mov    0x803040,%al
  800648:	0f b6 c0             	movzbl %al,%eax
  80064b:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800651:	52                   	push   %edx
  800652:	50                   	push   %eax
  800653:	51                   	push   %ecx
  800654:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80065a:	83 c0 08             	add    $0x8,%eax
  80065d:	50                   	push   %eax
  80065e:	e8 22 0f 00 00       	call   801585 <sys_cputs>
  800663:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800666:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  80066d:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800673:	c9                   	leave  
  800674:	c3                   	ret    

00800675 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800675:	55                   	push   %ebp
  800676:	89 e5                	mov    %esp,%ebp
  800678:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80067b:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800682:	8d 45 0c             	lea    0xc(%ebp),%eax
  800685:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800688:	8b 45 08             	mov    0x8(%ebp),%eax
  80068b:	83 ec 08             	sub    $0x8,%esp
  80068e:	ff 75 f4             	pushl  -0xc(%ebp)
  800691:	50                   	push   %eax
  800692:	e8 6f ff ff ff       	call   800606 <vcprintf>
  800697:	83 c4 10             	add    $0x10,%esp
  80069a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80069d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006a0:	c9                   	leave  
  8006a1:	c3                   	ret    

008006a2 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8006a2:	55                   	push   %ebp
  8006a3:	89 e5                	mov    %esp,%ebp
  8006a5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006a8:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8006af:	8b 45 08             	mov    0x8(%ebp),%eax
  8006b2:	c1 e0 08             	shl    $0x8,%eax
  8006b5:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  8006ba:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006bd:	83 c0 04             	add    $0x4,%eax
  8006c0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8006c3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006c6:	83 ec 08             	sub    $0x8,%esp
  8006c9:	ff 75 f4             	pushl  -0xc(%ebp)
  8006cc:	50                   	push   %eax
  8006cd:	e8 34 ff ff ff       	call   800606 <vcprintf>
  8006d2:	83 c4 10             	add    $0x10,%esp
  8006d5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8006d8:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  8006df:	07 00 00 

	return cnt;
  8006e2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006e5:	c9                   	leave  
  8006e6:	c3                   	ret    

008006e7 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8006e7:	55                   	push   %ebp
  8006e8:	89 e5                	mov    %esp,%ebp
  8006ea:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8006ed:	e8 d7 0e 00 00       	call   8015c9 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8006f2:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006f5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8006f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8006fb:	83 ec 08             	sub    $0x8,%esp
  8006fe:	ff 75 f4             	pushl  -0xc(%ebp)
  800701:	50                   	push   %eax
  800702:	e8 ff fe ff ff       	call   800606 <vcprintf>
  800707:	83 c4 10             	add    $0x10,%esp
  80070a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80070d:	e8 d1 0e 00 00       	call   8015e3 <sys_unlock_cons>
	return cnt;
  800712:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800715:	c9                   	leave  
  800716:	c3                   	ret    

00800717 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800717:	55                   	push   %ebp
  800718:	89 e5                	mov    %esp,%ebp
  80071a:	53                   	push   %ebx
  80071b:	83 ec 14             	sub    $0x14,%esp
  80071e:	8b 45 10             	mov    0x10(%ebp),%eax
  800721:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800724:	8b 45 14             	mov    0x14(%ebp),%eax
  800727:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80072a:	8b 45 18             	mov    0x18(%ebp),%eax
  80072d:	ba 00 00 00 00       	mov    $0x0,%edx
  800732:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800735:	77 55                	ja     80078c <printnum+0x75>
  800737:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80073a:	72 05                	jb     800741 <printnum+0x2a>
  80073c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80073f:	77 4b                	ja     80078c <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800741:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800744:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800747:	8b 45 18             	mov    0x18(%ebp),%eax
  80074a:	ba 00 00 00 00       	mov    $0x0,%edx
  80074f:	52                   	push   %edx
  800750:	50                   	push   %eax
  800751:	ff 75 f4             	pushl  -0xc(%ebp)
  800754:	ff 75 f0             	pushl  -0x10(%ebp)
  800757:	e8 68 18 00 00       	call   801fc4 <__udivdi3>
  80075c:	83 c4 10             	add    $0x10,%esp
  80075f:	83 ec 04             	sub    $0x4,%esp
  800762:	ff 75 20             	pushl  0x20(%ebp)
  800765:	53                   	push   %ebx
  800766:	ff 75 18             	pushl  0x18(%ebp)
  800769:	52                   	push   %edx
  80076a:	50                   	push   %eax
  80076b:	ff 75 0c             	pushl  0xc(%ebp)
  80076e:	ff 75 08             	pushl  0x8(%ebp)
  800771:	e8 a1 ff ff ff       	call   800717 <printnum>
  800776:	83 c4 20             	add    $0x20,%esp
  800779:	eb 1a                	jmp    800795 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80077b:	83 ec 08             	sub    $0x8,%esp
  80077e:	ff 75 0c             	pushl  0xc(%ebp)
  800781:	ff 75 20             	pushl  0x20(%ebp)
  800784:	8b 45 08             	mov    0x8(%ebp),%eax
  800787:	ff d0                	call   *%eax
  800789:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80078c:	ff 4d 1c             	decl   0x1c(%ebp)
  80078f:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800793:	7f e6                	jg     80077b <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800795:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800798:	bb 00 00 00 00       	mov    $0x0,%ebx
  80079d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007a0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8007a3:	53                   	push   %ebx
  8007a4:	51                   	push   %ecx
  8007a5:	52                   	push   %edx
  8007a6:	50                   	push   %eax
  8007a7:	e8 28 19 00 00       	call   8020d4 <__umoddi3>
  8007ac:	83 c4 10             	add    $0x10,%esp
  8007af:	05 34 28 80 00       	add    $0x802834,%eax
  8007b4:	8a 00                	mov    (%eax),%al
  8007b6:	0f be c0             	movsbl %al,%eax
  8007b9:	83 ec 08             	sub    $0x8,%esp
  8007bc:	ff 75 0c             	pushl  0xc(%ebp)
  8007bf:	50                   	push   %eax
  8007c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8007c3:	ff d0                	call   *%eax
  8007c5:	83 c4 10             	add    $0x10,%esp
}
  8007c8:	90                   	nop
  8007c9:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007cc:	c9                   	leave  
  8007cd:	c3                   	ret    

008007ce <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8007ce:	55                   	push   %ebp
  8007cf:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007d1:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007d5:	7e 1c                	jle    8007f3 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8007d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8007da:	8b 00                	mov    (%eax),%eax
  8007dc:	8d 50 08             	lea    0x8(%eax),%edx
  8007df:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e2:	89 10                	mov    %edx,(%eax)
  8007e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e7:	8b 00                	mov    (%eax),%eax
  8007e9:	83 e8 08             	sub    $0x8,%eax
  8007ec:	8b 50 04             	mov    0x4(%eax),%edx
  8007ef:	8b 00                	mov    (%eax),%eax
  8007f1:	eb 40                	jmp    800833 <getuint+0x65>
	else if (lflag)
  8007f3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8007f7:	74 1e                	je     800817 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8007f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8007fc:	8b 00                	mov    (%eax),%eax
  8007fe:	8d 50 04             	lea    0x4(%eax),%edx
  800801:	8b 45 08             	mov    0x8(%ebp),%eax
  800804:	89 10                	mov    %edx,(%eax)
  800806:	8b 45 08             	mov    0x8(%ebp),%eax
  800809:	8b 00                	mov    (%eax),%eax
  80080b:	83 e8 04             	sub    $0x4,%eax
  80080e:	8b 00                	mov    (%eax),%eax
  800810:	ba 00 00 00 00       	mov    $0x0,%edx
  800815:	eb 1c                	jmp    800833 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800817:	8b 45 08             	mov    0x8(%ebp),%eax
  80081a:	8b 00                	mov    (%eax),%eax
  80081c:	8d 50 04             	lea    0x4(%eax),%edx
  80081f:	8b 45 08             	mov    0x8(%ebp),%eax
  800822:	89 10                	mov    %edx,(%eax)
  800824:	8b 45 08             	mov    0x8(%ebp),%eax
  800827:	8b 00                	mov    (%eax),%eax
  800829:	83 e8 04             	sub    $0x4,%eax
  80082c:	8b 00                	mov    (%eax),%eax
  80082e:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800833:	5d                   	pop    %ebp
  800834:	c3                   	ret    

00800835 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800835:	55                   	push   %ebp
  800836:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800838:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80083c:	7e 1c                	jle    80085a <getint+0x25>
		return va_arg(*ap, long long);
  80083e:	8b 45 08             	mov    0x8(%ebp),%eax
  800841:	8b 00                	mov    (%eax),%eax
  800843:	8d 50 08             	lea    0x8(%eax),%edx
  800846:	8b 45 08             	mov    0x8(%ebp),%eax
  800849:	89 10                	mov    %edx,(%eax)
  80084b:	8b 45 08             	mov    0x8(%ebp),%eax
  80084e:	8b 00                	mov    (%eax),%eax
  800850:	83 e8 08             	sub    $0x8,%eax
  800853:	8b 50 04             	mov    0x4(%eax),%edx
  800856:	8b 00                	mov    (%eax),%eax
  800858:	eb 38                	jmp    800892 <getint+0x5d>
	else if (lflag)
  80085a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80085e:	74 1a                	je     80087a <getint+0x45>
		return va_arg(*ap, long);
  800860:	8b 45 08             	mov    0x8(%ebp),%eax
  800863:	8b 00                	mov    (%eax),%eax
  800865:	8d 50 04             	lea    0x4(%eax),%edx
  800868:	8b 45 08             	mov    0x8(%ebp),%eax
  80086b:	89 10                	mov    %edx,(%eax)
  80086d:	8b 45 08             	mov    0x8(%ebp),%eax
  800870:	8b 00                	mov    (%eax),%eax
  800872:	83 e8 04             	sub    $0x4,%eax
  800875:	8b 00                	mov    (%eax),%eax
  800877:	99                   	cltd   
  800878:	eb 18                	jmp    800892 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80087a:	8b 45 08             	mov    0x8(%ebp),%eax
  80087d:	8b 00                	mov    (%eax),%eax
  80087f:	8d 50 04             	lea    0x4(%eax),%edx
  800882:	8b 45 08             	mov    0x8(%ebp),%eax
  800885:	89 10                	mov    %edx,(%eax)
  800887:	8b 45 08             	mov    0x8(%ebp),%eax
  80088a:	8b 00                	mov    (%eax),%eax
  80088c:	83 e8 04             	sub    $0x4,%eax
  80088f:	8b 00                	mov    (%eax),%eax
  800891:	99                   	cltd   
}
  800892:	5d                   	pop    %ebp
  800893:	c3                   	ret    

00800894 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800894:	55                   	push   %ebp
  800895:	89 e5                	mov    %esp,%ebp
  800897:	56                   	push   %esi
  800898:	53                   	push   %ebx
  800899:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80089c:	eb 17                	jmp    8008b5 <vprintfmt+0x21>
			if (ch == '\0')
  80089e:	85 db                	test   %ebx,%ebx
  8008a0:	0f 84 c1 03 00 00    	je     800c67 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8008a6:	83 ec 08             	sub    $0x8,%esp
  8008a9:	ff 75 0c             	pushl  0xc(%ebp)
  8008ac:	53                   	push   %ebx
  8008ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8008b0:	ff d0                	call   *%eax
  8008b2:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008b5:	8b 45 10             	mov    0x10(%ebp),%eax
  8008b8:	8d 50 01             	lea    0x1(%eax),%edx
  8008bb:	89 55 10             	mov    %edx,0x10(%ebp)
  8008be:	8a 00                	mov    (%eax),%al
  8008c0:	0f b6 d8             	movzbl %al,%ebx
  8008c3:	83 fb 25             	cmp    $0x25,%ebx
  8008c6:	75 d6                	jne    80089e <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8008c8:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8008cc:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8008d3:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8008da:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8008e1:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8008e8:	8b 45 10             	mov    0x10(%ebp),%eax
  8008eb:	8d 50 01             	lea    0x1(%eax),%edx
  8008ee:	89 55 10             	mov    %edx,0x10(%ebp)
  8008f1:	8a 00                	mov    (%eax),%al
  8008f3:	0f b6 d8             	movzbl %al,%ebx
  8008f6:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8008f9:	83 f8 5b             	cmp    $0x5b,%eax
  8008fc:	0f 87 3d 03 00 00    	ja     800c3f <vprintfmt+0x3ab>
  800902:	8b 04 85 58 28 80 00 	mov    0x802858(,%eax,4),%eax
  800909:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80090b:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80090f:	eb d7                	jmp    8008e8 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800911:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800915:	eb d1                	jmp    8008e8 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800917:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80091e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800921:	89 d0                	mov    %edx,%eax
  800923:	c1 e0 02             	shl    $0x2,%eax
  800926:	01 d0                	add    %edx,%eax
  800928:	01 c0                	add    %eax,%eax
  80092a:	01 d8                	add    %ebx,%eax
  80092c:	83 e8 30             	sub    $0x30,%eax
  80092f:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800932:	8b 45 10             	mov    0x10(%ebp),%eax
  800935:	8a 00                	mov    (%eax),%al
  800937:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80093a:	83 fb 2f             	cmp    $0x2f,%ebx
  80093d:	7e 3e                	jle    80097d <vprintfmt+0xe9>
  80093f:	83 fb 39             	cmp    $0x39,%ebx
  800942:	7f 39                	jg     80097d <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800944:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800947:	eb d5                	jmp    80091e <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800949:	8b 45 14             	mov    0x14(%ebp),%eax
  80094c:	83 c0 04             	add    $0x4,%eax
  80094f:	89 45 14             	mov    %eax,0x14(%ebp)
  800952:	8b 45 14             	mov    0x14(%ebp),%eax
  800955:	83 e8 04             	sub    $0x4,%eax
  800958:	8b 00                	mov    (%eax),%eax
  80095a:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80095d:	eb 1f                	jmp    80097e <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80095f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800963:	79 83                	jns    8008e8 <vprintfmt+0x54>
				width = 0;
  800965:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80096c:	e9 77 ff ff ff       	jmp    8008e8 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800971:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800978:	e9 6b ff ff ff       	jmp    8008e8 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80097d:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80097e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800982:	0f 89 60 ff ff ff    	jns    8008e8 <vprintfmt+0x54>
				width = precision, precision = -1;
  800988:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80098b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80098e:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800995:	e9 4e ff ff ff       	jmp    8008e8 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80099a:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80099d:	e9 46 ff ff ff       	jmp    8008e8 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8009a2:	8b 45 14             	mov    0x14(%ebp),%eax
  8009a5:	83 c0 04             	add    $0x4,%eax
  8009a8:	89 45 14             	mov    %eax,0x14(%ebp)
  8009ab:	8b 45 14             	mov    0x14(%ebp),%eax
  8009ae:	83 e8 04             	sub    $0x4,%eax
  8009b1:	8b 00                	mov    (%eax),%eax
  8009b3:	83 ec 08             	sub    $0x8,%esp
  8009b6:	ff 75 0c             	pushl  0xc(%ebp)
  8009b9:	50                   	push   %eax
  8009ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8009bd:	ff d0                	call   *%eax
  8009bf:	83 c4 10             	add    $0x10,%esp
			break;
  8009c2:	e9 9b 02 00 00       	jmp    800c62 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8009c7:	8b 45 14             	mov    0x14(%ebp),%eax
  8009ca:	83 c0 04             	add    $0x4,%eax
  8009cd:	89 45 14             	mov    %eax,0x14(%ebp)
  8009d0:	8b 45 14             	mov    0x14(%ebp),%eax
  8009d3:	83 e8 04             	sub    $0x4,%eax
  8009d6:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8009d8:	85 db                	test   %ebx,%ebx
  8009da:	79 02                	jns    8009de <vprintfmt+0x14a>
				err = -err;
  8009dc:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8009de:	83 fb 64             	cmp    $0x64,%ebx
  8009e1:	7f 0b                	jg     8009ee <vprintfmt+0x15a>
  8009e3:	8b 34 9d a0 26 80 00 	mov    0x8026a0(,%ebx,4),%esi
  8009ea:	85 f6                	test   %esi,%esi
  8009ec:	75 19                	jne    800a07 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8009ee:	53                   	push   %ebx
  8009ef:	68 45 28 80 00       	push   $0x802845
  8009f4:	ff 75 0c             	pushl  0xc(%ebp)
  8009f7:	ff 75 08             	pushl  0x8(%ebp)
  8009fa:	e8 70 02 00 00       	call   800c6f <printfmt>
  8009ff:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800a02:	e9 5b 02 00 00       	jmp    800c62 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800a07:	56                   	push   %esi
  800a08:	68 4e 28 80 00       	push   $0x80284e
  800a0d:	ff 75 0c             	pushl  0xc(%ebp)
  800a10:	ff 75 08             	pushl  0x8(%ebp)
  800a13:	e8 57 02 00 00       	call   800c6f <printfmt>
  800a18:	83 c4 10             	add    $0x10,%esp
			break;
  800a1b:	e9 42 02 00 00       	jmp    800c62 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800a20:	8b 45 14             	mov    0x14(%ebp),%eax
  800a23:	83 c0 04             	add    $0x4,%eax
  800a26:	89 45 14             	mov    %eax,0x14(%ebp)
  800a29:	8b 45 14             	mov    0x14(%ebp),%eax
  800a2c:	83 e8 04             	sub    $0x4,%eax
  800a2f:	8b 30                	mov    (%eax),%esi
  800a31:	85 f6                	test   %esi,%esi
  800a33:	75 05                	jne    800a3a <vprintfmt+0x1a6>
				p = "(null)";
  800a35:	be 51 28 80 00       	mov    $0x802851,%esi
			if (width > 0 && padc != '-')
  800a3a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a3e:	7e 6d                	jle    800aad <vprintfmt+0x219>
  800a40:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800a44:	74 67                	je     800aad <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800a46:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a49:	83 ec 08             	sub    $0x8,%esp
  800a4c:	50                   	push   %eax
  800a4d:	56                   	push   %esi
  800a4e:	e8 1e 03 00 00       	call   800d71 <strnlen>
  800a53:	83 c4 10             	add    $0x10,%esp
  800a56:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800a59:	eb 16                	jmp    800a71 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800a5b:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800a5f:	83 ec 08             	sub    $0x8,%esp
  800a62:	ff 75 0c             	pushl  0xc(%ebp)
  800a65:	50                   	push   %eax
  800a66:	8b 45 08             	mov    0x8(%ebp),%eax
  800a69:	ff d0                	call   *%eax
  800a6b:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800a6e:	ff 4d e4             	decl   -0x1c(%ebp)
  800a71:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a75:	7f e4                	jg     800a5b <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a77:	eb 34                	jmp    800aad <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800a79:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800a7d:	74 1c                	je     800a9b <vprintfmt+0x207>
  800a7f:	83 fb 1f             	cmp    $0x1f,%ebx
  800a82:	7e 05                	jle    800a89 <vprintfmt+0x1f5>
  800a84:	83 fb 7e             	cmp    $0x7e,%ebx
  800a87:	7e 12                	jle    800a9b <vprintfmt+0x207>
					putch('?', putdat);
  800a89:	83 ec 08             	sub    $0x8,%esp
  800a8c:	ff 75 0c             	pushl  0xc(%ebp)
  800a8f:	6a 3f                	push   $0x3f
  800a91:	8b 45 08             	mov    0x8(%ebp),%eax
  800a94:	ff d0                	call   *%eax
  800a96:	83 c4 10             	add    $0x10,%esp
  800a99:	eb 0f                	jmp    800aaa <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800a9b:	83 ec 08             	sub    $0x8,%esp
  800a9e:	ff 75 0c             	pushl  0xc(%ebp)
  800aa1:	53                   	push   %ebx
  800aa2:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa5:	ff d0                	call   *%eax
  800aa7:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800aaa:	ff 4d e4             	decl   -0x1c(%ebp)
  800aad:	89 f0                	mov    %esi,%eax
  800aaf:	8d 70 01             	lea    0x1(%eax),%esi
  800ab2:	8a 00                	mov    (%eax),%al
  800ab4:	0f be d8             	movsbl %al,%ebx
  800ab7:	85 db                	test   %ebx,%ebx
  800ab9:	74 24                	je     800adf <vprintfmt+0x24b>
  800abb:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800abf:	78 b8                	js     800a79 <vprintfmt+0x1e5>
  800ac1:	ff 4d e0             	decl   -0x20(%ebp)
  800ac4:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800ac8:	79 af                	jns    800a79 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800aca:	eb 13                	jmp    800adf <vprintfmt+0x24b>
				putch(' ', putdat);
  800acc:	83 ec 08             	sub    $0x8,%esp
  800acf:	ff 75 0c             	pushl  0xc(%ebp)
  800ad2:	6a 20                	push   $0x20
  800ad4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ad7:	ff d0                	call   *%eax
  800ad9:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800adc:	ff 4d e4             	decl   -0x1c(%ebp)
  800adf:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ae3:	7f e7                	jg     800acc <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800ae5:	e9 78 01 00 00       	jmp    800c62 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800aea:	83 ec 08             	sub    $0x8,%esp
  800aed:	ff 75 e8             	pushl  -0x18(%ebp)
  800af0:	8d 45 14             	lea    0x14(%ebp),%eax
  800af3:	50                   	push   %eax
  800af4:	e8 3c fd ff ff       	call   800835 <getint>
  800af9:	83 c4 10             	add    $0x10,%esp
  800afc:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800aff:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800b02:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b05:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b08:	85 d2                	test   %edx,%edx
  800b0a:	79 23                	jns    800b2f <vprintfmt+0x29b>
				putch('-', putdat);
  800b0c:	83 ec 08             	sub    $0x8,%esp
  800b0f:	ff 75 0c             	pushl  0xc(%ebp)
  800b12:	6a 2d                	push   $0x2d
  800b14:	8b 45 08             	mov    0x8(%ebp),%eax
  800b17:	ff d0                	call   *%eax
  800b19:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800b1c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b1f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b22:	f7 d8                	neg    %eax
  800b24:	83 d2 00             	adc    $0x0,%edx
  800b27:	f7 da                	neg    %edx
  800b29:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b2c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800b2f:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b36:	e9 bc 00 00 00       	jmp    800bf7 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800b3b:	83 ec 08             	sub    $0x8,%esp
  800b3e:	ff 75 e8             	pushl  -0x18(%ebp)
  800b41:	8d 45 14             	lea    0x14(%ebp),%eax
  800b44:	50                   	push   %eax
  800b45:	e8 84 fc ff ff       	call   8007ce <getuint>
  800b4a:	83 c4 10             	add    $0x10,%esp
  800b4d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b50:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800b53:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b5a:	e9 98 00 00 00       	jmp    800bf7 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800b5f:	83 ec 08             	sub    $0x8,%esp
  800b62:	ff 75 0c             	pushl  0xc(%ebp)
  800b65:	6a 58                	push   $0x58
  800b67:	8b 45 08             	mov    0x8(%ebp),%eax
  800b6a:	ff d0                	call   *%eax
  800b6c:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b6f:	83 ec 08             	sub    $0x8,%esp
  800b72:	ff 75 0c             	pushl  0xc(%ebp)
  800b75:	6a 58                	push   $0x58
  800b77:	8b 45 08             	mov    0x8(%ebp),%eax
  800b7a:	ff d0                	call   *%eax
  800b7c:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b7f:	83 ec 08             	sub    $0x8,%esp
  800b82:	ff 75 0c             	pushl  0xc(%ebp)
  800b85:	6a 58                	push   $0x58
  800b87:	8b 45 08             	mov    0x8(%ebp),%eax
  800b8a:	ff d0                	call   *%eax
  800b8c:	83 c4 10             	add    $0x10,%esp
			break;
  800b8f:	e9 ce 00 00 00       	jmp    800c62 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800b94:	83 ec 08             	sub    $0x8,%esp
  800b97:	ff 75 0c             	pushl  0xc(%ebp)
  800b9a:	6a 30                	push   $0x30
  800b9c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b9f:	ff d0                	call   *%eax
  800ba1:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800ba4:	83 ec 08             	sub    $0x8,%esp
  800ba7:	ff 75 0c             	pushl  0xc(%ebp)
  800baa:	6a 78                	push   $0x78
  800bac:	8b 45 08             	mov    0x8(%ebp),%eax
  800baf:	ff d0                	call   *%eax
  800bb1:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800bb4:	8b 45 14             	mov    0x14(%ebp),%eax
  800bb7:	83 c0 04             	add    $0x4,%eax
  800bba:	89 45 14             	mov    %eax,0x14(%ebp)
  800bbd:	8b 45 14             	mov    0x14(%ebp),%eax
  800bc0:	83 e8 04             	sub    $0x4,%eax
  800bc3:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800bc5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bc8:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800bcf:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800bd6:	eb 1f                	jmp    800bf7 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800bd8:	83 ec 08             	sub    $0x8,%esp
  800bdb:	ff 75 e8             	pushl  -0x18(%ebp)
  800bde:	8d 45 14             	lea    0x14(%ebp),%eax
  800be1:	50                   	push   %eax
  800be2:	e8 e7 fb ff ff       	call   8007ce <getuint>
  800be7:	83 c4 10             	add    $0x10,%esp
  800bea:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bed:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800bf0:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800bf7:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800bfb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800bfe:	83 ec 04             	sub    $0x4,%esp
  800c01:	52                   	push   %edx
  800c02:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c05:	50                   	push   %eax
  800c06:	ff 75 f4             	pushl  -0xc(%ebp)
  800c09:	ff 75 f0             	pushl  -0x10(%ebp)
  800c0c:	ff 75 0c             	pushl  0xc(%ebp)
  800c0f:	ff 75 08             	pushl  0x8(%ebp)
  800c12:	e8 00 fb ff ff       	call   800717 <printnum>
  800c17:	83 c4 20             	add    $0x20,%esp
			break;
  800c1a:	eb 46                	jmp    800c62 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800c1c:	83 ec 08             	sub    $0x8,%esp
  800c1f:	ff 75 0c             	pushl  0xc(%ebp)
  800c22:	53                   	push   %ebx
  800c23:	8b 45 08             	mov    0x8(%ebp),%eax
  800c26:	ff d0                	call   *%eax
  800c28:	83 c4 10             	add    $0x10,%esp
			break;
  800c2b:	eb 35                	jmp    800c62 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800c2d:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800c34:	eb 2c                	jmp    800c62 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800c36:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800c3d:	eb 23                	jmp    800c62 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800c3f:	83 ec 08             	sub    $0x8,%esp
  800c42:	ff 75 0c             	pushl  0xc(%ebp)
  800c45:	6a 25                	push   $0x25
  800c47:	8b 45 08             	mov    0x8(%ebp),%eax
  800c4a:	ff d0                	call   *%eax
  800c4c:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800c4f:	ff 4d 10             	decl   0x10(%ebp)
  800c52:	eb 03                	jmp    800c57 <vprintfmt+0x3c3>
  800c54:	ff 4d 10             	decl   0x10(%ebp)
  800c57:	8b 45 10             	mov    0x10(%ebp),%eax
  800c5a:	48                   	dec    %eax
  800c5b:	8a 00                	mov    (%eax),%al
  800c5d:	3c 25                	cmp    $0x25,%al
  800c5f:	75 f3                	jne    800c54 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800c61:	90                   	nop
		}
	}
  800c62:	e9 35 fc ff ff       	jmp    80089c <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800c67:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800c68:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800c6b:	5b                   	pop    %ebx
  800c6c:	5e                   	pop    %esi
  800c6d:	5d                   	pop    %ebp
  800c6e:	c3                   	ret    

00800c6f <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800c6f:	55                   	push   %ebp
  800c70:	89 e5                	mov    %esp,%ebp
  800c72:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800c75:	8d 45 10             	lea    0x10(%ebp),%eax
  800c78:	83 c0 04             	add    $0x4,%eax
  800c7b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800c7e:	8b 45 10             	mov    0x10(%ebp),%eax
  800c81:	ff 75 f4             	pushl  -0xc(%ebp)
  800c84:	50                   	push   %eax
  800c85:	ff 75 0c             	pushl  0xc(%ebp)
  800c88:	ff 75 08             	pushl  0x8(%ebp)
  800c8b:	e8 04 fc ff ff       	call   800894 <vprintfmt>
  800c90:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800c93:	90                   	nop
  800c94:	c9                   	leave  
  800c95:	c3                   	ret    

00800c96 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800c96:	55                   	push   %ebp
  800c97:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800c99:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c9c:	8b 40 08             	mov    0x8(%eax),%eax
  800c9f:	8d 50 01             	lea    0x1(%eax),%edx
  800ca2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ca5:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800ca8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cab:	8b 10                	mov    (%eax),%edx
  800cad:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cb0:	8b 40 04             	mov    0x4(%eax),%eax
  800cb3:	39 c2                	cmp    %eax,%edx
  800cb5:	73 12                	jae    800cc9 <sprintputch+0x33>
		*b->buf++ = ch;
  800cb7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cba:	8b 00                	mov    (%eax),%eax
  800cbc:	8d 48 01             	lea    0x1(%eax),%ecx
  800cbf:	8b 55 0c             	mov    0xc(%ebp),%edx
  800cc2:	89 0a                	mov    %ecx,(%edx)
  800cc4:	8b 55 08             	mov    0x8(%ebp),%edx
  800cc7:	88 10                	mov    %dl,(%eax)
}
  800cc9:	90                   	nop
  800cca:	5d                   	pop    %ebp
  800ccb:	c3                   	ret    

00800ccc <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800ccc:	55                   	push   %ebp
  800ccd:	89 e5                	mov    %esp,%ebp
  800ccf:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800cd2:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd5:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800cd8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cdb:	8d 50 ff             	lea    -0x1(%eax),%edx
  800cde:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce1:	01 d0                	add    %edx,%eax
  800ce3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ce6:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800ced:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800cf1:	74 06                	je     800cf9 <vsnprintf+0x2d>
  800cf3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cf7:	7f 07                	jg     800d00 <vsnprintf+0x34>
		return -E_INVAL;
  800cf9:	b8 03 00 00 00       	mov    $0x3,%eax
  800cfe:	eb 20                	jmp    800d20 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800d00:	ff 75 14             	pushl  0x14(%ebp)
  800d03:	ff 75 10             	pushl  0x10(%ebp)
  800d06:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800d09:	50                   	push   %eax
  800d0a:	68 96 0c 80 00       	push   $0x800c96
  800d0f:	e8 80 fb ff ff       	call   800894 <vprintfmt>
  800d14:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800d17:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d1a:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800d1d:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800d20:	c9                   	leave  
  800d21:	c3                   	ret    

00800d22 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800d22:	55                   	push   %ebp
  800d23:	89 e5                	mov    %esp,%ebp
  800d25:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800d28:	8d 45 10             	lea    0x10(%ebp),%eax
  800d2b:	83 c0 04             	add    $0x4,%eax
  800d2e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800d31:	8b 45 10             	mov    0x10(%ebp),%eax
  800d34:	ff 75 f4             	pushl  -0xc(%ebp)
  800d37:	50                   	push   %eax
  800d38:	ff 75 0c             	pushl  0xc(%ebp)
  800d3b:	ff 75 08             	pushl  0x8(%ebp)
  800d3e:	e8 89 ff ff ff       	call   800ccc <vsnprintf>
  800d43:	83 c4 10             	add    $0x10,%esp
  800d46:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800d49:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d4c:	c9                   	leave  
  800d4d:	c3                   	ret    

00800d4e <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d4e:	55                   	push   %ebp
  800d4f:	89 e5                	mov    %esp,%ebp
  800d51:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d54:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d5b:	eb 06                	jmp    800d63 <strlen+0x15>
		n++;
  800d5d:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800d60:	ff 45 08             	incl   0x8(%ebp)
  800d63:	8b 45 08             	mov    0x8(%ebp),%eax
  800d66:	8a 00                	mov    (%eax),%al
  800d68:	84 c0                	test   %al,%al
  800d6a:	75 f1                	jne    800d5d <strlen+0xf>
		n++;
	return n;
  800d6c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d6f:	c9                   	leave  
  800d70:	c3                   	ret    

00800d71 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800d71:	55                   	push   %ebp
  800d72:	89 e5                	mov    %esp,%ebp
  800d74:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d77:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d7e:	eb 09                	jmp    800d89 <strnlen+0x18>
		n++;
  800d80:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d83:	ff 45 08             	incl   0x8(%ebp)
  800d86:	ff 4d 0c             	decl   0xc(%ebp)
  800d89:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d8d:	74 09                	je     800d98 <strnlen+0x27>
  800d8f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d92:	8a 00                	mov    (%eax),%al
  800d94:	84 c0                	test   %al,%al
  800d96:	75 e8                	jne    800d80 <strnlen+0xf>
		n++;
	return n;
  800d98:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d9b:	c9                   	leave  
  800d9c:	c3                   	ret    

00800d9d <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d9d:	55                   	push   %ebp
  800d9e:	89 e5                	mov    %esp,%ebp
  800da0:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800da3:	8b 45 08             	mov    0x8(%ebp),%eax
  800da6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800da9:	90                   	nop
  800daa:	8b 45 08             	mov    0x8(%ebp),%eax
  800dad:	8d 50 01             	lea    0x1(%eax),%edx
  800db0:	89 55 08             	mov    %edx,0x8(%ebp)
  800db3:	8b 55 0c             	mov    0xc(%ebp),%edx
  800db6:	8d 4a 01             	lea    0x1(%edx),%ecx
  800db9:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800dbc:	8a 12                	mov    (%edx),%dl
  800dbe:	88 10                	mov    %dl,(%eax)
  800dc0:	8a 00                	mov    (%eax),%al
  800dc2:	84 c0                	test   %al,%al
  800dc4:	75 e4                	jne    800daa <strcpy+0xd>
		/* do nothing */;
	return ret;
  800dc6:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800dc9:	c9                   	leave  
  800dca:	c3                   	ret    

00800dcb <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800dcb:	55                   	push   %ebp
  800dcc:	89 e5                	mov    %esp,%ebp
  800dce:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800dd1:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd4:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800dd7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800dde:	eb 1f                	jmp    800dff <strncpy+0x34>
		*dst++ = *src;
  800de0:	8b 45 08             	mov    0x8(%ebp),%eax
  800de3:	8d 50 01             	lea    0x1(%eax),%edx
  800de6:	89 55 08             	mov    %edx,0x8(%ebp)
  800de9:	8b 55 0c             	mov    0xc(%ebp),%edx
  800dec:	8a 12                	mov    (%edx),%dl
  800dee:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800df0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800df3:	8a 00                	mov    (%eax),%al
  800df5:	84 c0                	test   %al,%al
  800df7:	74 03                	je     800dfc <strncpy+0x31>
			src++;
  800df9:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800dfc:	ff 45 fc             	incl   -0x4(%ebp)
  800dff:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e02:	3b 45 10             	cmp    0x10(%ebp),%eax
  800e05:	72 d9                	jb     800de0 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800e07:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800e0a:	c9                   	leave  
  800e0b:	c3                   	ret    

00800e0c <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800e0c:	55                   	push   %ebp
  800e0d:	89 e5                	mov    %esp,%ebp
  800e0f:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800e12:	8b 45 08             	mov    0x8(%ebp),%eax
  800e15:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800e18:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e1c:	74 30                	je     800e4e <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800e1e:	eb 16                	jmp    800e36 <strlcpy+0x2a>
			*dst++ = *src++;
  800e20:	8b 45 08             	mov    0x8(%ebp),%eax
  800e23:	8d 50 01             	lea    0x1(%eax),%edx
  800e26:	89 55 08             	mov    %edx,0x8(%ebp)
  800e29:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e2c:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e2f:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e32:	8a 12                	mov    (%edx),%dl
  800e34:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e36:	ff 4d 10             	decl   0x10(%ebp)
  800e39:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e3d:	74 09                	je     800e48 <strlcpy+0x3c>
  800e3f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e42:	8a 00                	mov    (%eax),%al
  800e44:	84 c0                	test   %al,%al
  800e46:	75 d8                	jne    800e20 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e48:	8b 45 08             	mov    0x8(%ebp),%eax
  800e4b:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e4e:	8b 55 08             	mov    0x8(%ebp),%edx
  800e51:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e54:	29 c2                	sub    %eax,%edx
  800e56:	89 d0                	mov    %edx,%eax
}
  800e58:	c9                   	leave  
  800e59:	c3                   	ret    

00800e5a <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e5a:	55                   	push   %ebp
  800e5b:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e5d:	eb 06                	jmp    800e65 <strcmp+0xb>
		p++, q++;
  800e5f:	ff 45 08             	incl   0x8(%ebp)
  800e62:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800e65:	8b 45 08             	mov    0x8(%ebp),%eax
  800e68:	8a 00                	mov    (%eax),%al
  800e6a:	84 c0                	test   %al,%al
  800e6c:	74 0e                	je     800e7c <strcmp+0x22>
  800e6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e71:	8a 10                	mov    (%eax),%dl
  800e73:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e76:	8a 00                	mov    (%eax),%al
  800e78:	38 c2                	cmp    %al,%dl
  800e7a:	74 e3                	je     800e5f <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800e7c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7f:	8a 00                	mov    (%eax),%al
  800e81:	0f b6 d0             	movzbl %al,%edx
  800e84:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e87:	8a 00                	mov    (%eax),%al
  800e89:	0f b6 c0             	movzbl %al,%eax
  800e8c:	29 c2                	sub    %eax,%edx
  800e8e:	89 d0                	mov    %edx,%eax
}
  800e90:	5d                   	pop    %ebp
  800e91:	c3                   	ret    

00800e92 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e92:	55                   	push   %ebp
  800e93:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e95:	eb 09                	jmp    800ea0 <strncmp+0xe>
		n--, p++, q++;
  800e97:	ff 4d 10             	decl   0x10(%ebp)
  800e9a:	ff 45 08             	incl   0x8(%ebp)
  800e9d:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800ea0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ea4:	74 17                	je     800ebd <strncmp+0x2b>
  800ea6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea9:	8a 00                	mov    (%eax),%al
  800eab:	84 c0                	test   %al,%al
  800ead:	74 0e                	je     800ebd <strncmp+0x2b>
  800eaf:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb2:	8a 10                	mov    (%eax),%dl
  800eb4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eb7:	8a 00                	mov    (%eax),%al
  800eb9:	38 c2                	cmp    %al,%dl
  800ebb:	74 da                	je     800e97 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800ebd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ec1:	75 07                	jne    800eca <strncmp+0x38>
		return 0;
  800ec3:	b8 00 00 00 00       	mov    $0x0,%eax
  800ec8:	eb 14                	jmp    800ede <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800eca:	8b 45 08             	mov    0x8(%ebp),%eax
  800ecd:	8a 00                	mov    (%eax),%al
  800ecf:	0f b6 d0             	movzbl %al,%edx
  800ed2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ed5:	8a 00                	mov    (%eax),%al
  800ed7:	0f b6 c0             	movzbl %al,%eax
  800eda:	29 c2                	sub    %eax,%edx
  800edc:	89 d0                	mov    %edx,%eax
}
  800ede:	5d                   	pop    %ebp
  800edf:	c3                   	ret    

00800ee0 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800ee0:	55                   	push   %ebp
  800ee1:	89 e5                	mov    %esp,%ebp
  800ee3:	83 ec 04             	sub    $0x4,%esp
  800ee6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ee9:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800eec:	eb 12                	jmp    800f00 <strchr+0x20>
		if (*s == c)
  800eee:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef1:	8a 00                	mov    (%eax),%al
  800ef3:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ef6:	75 05                	jne    800efd <strchr+0x1d>
			return (char *) s;
  800ef8:	8b 45 08             	mov    0x8(%ebp),%eax
  800efb:	eb 11                	jmp    800f0e <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800efd:	ff 45 08             	incl   0x8(%ebp)
  800f00:	8b 45 08             	mov    0x8(%ebp),%eax
  800f03:	8a 00                	mov    (%eax),%al
  800f05:	84 c0                	test   %al,%al
  800f07:	75 e5                	jne    800eee <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800f09:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f0e:	c9                   	leave  
  800f0f:	c3                   	ret    

00800f10 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800f10:	55                   	push   %ebp
  800f11:	89 e5                	mov    %esp,%ebp
  800f13:	83 ec 04             	sub    $0x4,%esp
  800f16:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f19:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f1c:	eb 0d                	jmp    800f2b <strfind+0x1b>
		if (*s == c)
  800f1e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f21:	8a 00                	mov    (%eax),%al
  800f23:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f26:	74 0e                	je     800f36 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f28:	ff 45 08             	incl   0x8(%ebp)
  800f2b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2e:	8a 00                	mov    (%eax),%al
  800f30:	84 c0                	test   %al,%al
  800f32:	75 ea                	jne    800f1e <strfind+0xe>
  800f34:	eb 01                	jmp    800f37 <strfind+0x27>
		if (*s == c)
			break;
  800f36:	90                   	nop
	return (char *) s;
  800f37:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f3a:	c9                   	leave  
  800f3b:	c3                   	ret    

00800f3c <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f3c:	55                   	push   %ebp
  800f3d:	89 e5                	mov    %esp,%ebp
  800f3f:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f42:	8b 45 08             	mov    0x8(%ebp),%eax
  800f45:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f48:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f4c:	76 63                	jbe    800fb1 <memset+0x75>
		uint64 data_block = c;
  800f4e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f51:	99                   	cltd   
  800f52:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f55:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f58:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f5b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f5e:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800f62:	c1 e0 08             	shl    $0x8,%eax
  800f65:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f68:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800f6b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f6e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f71:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800f75:	c1 e0 10             	shl    $0x10,%eax
  800f78:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f7b:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800f7e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f81:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f84:	89 c2                	mov    %eax,%edx
  800f86:	b8 00 00 00 00       	mov    $0x0,%eax
  800f8b:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f8e:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f91:	eb 18                	jmp    800fab <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f93:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f96:	8d 41 08             	lea    0x8(%ecx),%eax
  800f99:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f9c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f9f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fa2:	89 01                	mov    %eax,(%ecx)
  800fa4:	89 51 04             	mov    %edx,0x4(%ecx)
  800fa7:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800fab:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800faf:	77 e2                	ja     800f93 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800fb1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fb5:	74 23                	je     800fda <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800fb7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fba:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800fbd:	eb 0e                	jmp    800fcd <memset+0x91>
			*p8++ = (uint8)c;
  800fbf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fc2:	8d 50 01             	lea    0x1(%eax),%edx
  800fc5:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800fc8:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fcb:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800fcd:	8b 45 10             	mov    0x10(%ebp),%eax
  800fd0:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fd3:	89 55 10             	mov    %edx,0x10(%ebp)
  800fd6:	85 c0                	test   %eax,%eax
  800fd8:	75 e5                	jne    800fbf <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800fda:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fdd:	c9                   	leave  
  800fde:	c3                   	ret    

00800fdf <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800fdf:	55                   	push   %ebp
  800fe0:	89 e5                	mov    %esp,%ebp
  800fe2:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800fe5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fe8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800feb:	8b 45 08             	mov    0x8(%ebp),%eax
  800fee:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800ff1:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ff5:	76 24                	jbe    80101b <memcpy+0x3c>
		while(n >= 8){
  800ff7:	eb 1c                	jmp    801015 <memcpy+0x36>
			*d64 = *s64;
  800ff9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ffc:	8b 50 04             	mov    0x4(%eax),%edx
  800fff:	8b 00                	mov    (%eax),%eax
  801001:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801004:	89 01                	mov    %eax,(%ecx)
  801006:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801009:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80100d:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801011:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801015:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801019:	77 de                	ja     800ff9 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80101b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80101f:	74 31                	je     801052 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801021:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801024:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801027:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80102a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80102d:	eb 16                	jmp    801045 <memcpy+0x66>
			*d8++ = *s8++;
  80102f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801032:	8d 50 01             	lea    0x1(%eax),%edx
  801035:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801038:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80103b:	8d 4a 01             	lea    0x1(%edx),%ecx
  80103e:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801041:	8a 12                	mov    (%edx),%dl
  801043:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801045:	8b 45 10             	mov    0x10(%ebp),%eax
  801048:	8d 50 ff             	lea    -0x1(%eax),%edx
  80104b:	89 55 10             	mov    %edx,0x10(%ebp)
  80104e:	85 c0                	test   %eax,%eax
  801050:	75 dd                	jne    80102f <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801052:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801055:	c9                   	leave  
  801056:	c3                   	ret    

00801057 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801057:	55                   	push   %ebp
  801058:	89 e5                	mov    %esp,%ebp
  80105a:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80105d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801060:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801063:	8b 45 08             	mov    0x8(%ebp),%eax
  801066:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801069:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80106c:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80106f:	73 50                	jae    8010c1 <memmove+0x6a>
  801071:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801074:	8b 45 10             	mov    0x10(%ebp),%eax
  801077:	01 d0                	add    %edx,%eax
  801079:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80107c:	76 43                	jbe    8010c1 <memmove+0x6a>
		s += n;
  80107e:	8b 45 10             	mov    0x10(%ebp),%eax
  801081:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801084:	8b 45 10             	mov    0x10(%ebp),%eax
  801087:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80108a:	eb 10                	jmp    80109c <memmove+0x45>
			*--d = *--s;
  80108c:	ff 4d f8             	decl   -0x8(%ebp)
  80108f:	ff 4d fc             	decl   -0x4(%ebp)
  801092:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801095:	8a 10                	mov    (%eax),%dl
  801097:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80109a:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80109c:	8b 45 10             	mov    0x10(%ebp),%eax
  80109f:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010a2:	89 55 10             	mov    %edx,0x10(%ebp)
  8010a5:	85 c0                	test   %eax,%eax
  8010a7:	75 e3                	jne    80108c <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8010a9:	eb 23                	jmp    8010ce <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8010ab:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010ae:	8d 50 01             	lea    0x1(%eax),%edx
  8010b1:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010b4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010b7:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010ba:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8010bd:	8a 12                	mov    (%edx),%dl
  8010bf:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8010c1:	8b 45 10             	mov    0x10(%ebp),%eax
  8010c4:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010c7:	89 55 10             	mov    %edx,0x10(%ebp)
  8010ca:	85 c0                	test   %eax,%eax
  8010cc:	75 dd                	jne    8010ab <memmove+0x54>
			*d++ = *s++;

	return dst;
  8010ce:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010d1:	c9                   	leave  
  8010d2:	c3                   	ret    

008010d3 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8010d3:	55                   	push   %ebp
  8010d4:	89 e5                	mov    %esp,%ebp
  8010d6:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8010d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8010dc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8010df:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010e2:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8010e5:	eb 2a                	jmp    801111 <memcmp+0x3e>
		if (*s1 != *s2)
  8010e7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010ea:	8a 10                	mov    (%eax),%dl
  8010ec:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010ef:	8a 00                	mov    (%eax),%al
  8010f1:	38 c2                	cmp    %al,%dl
  8010f3:	74 16                	je     80110b <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8010f5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010f8:	8a 00                	mov    (%eax),%al
  8010fa:	0f b6 d0             	movzbl %al,%edx
  8010fd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801100:	8a 00                	mov    (%eax),%al
  801102:	0f b6 c0             	movzbl %al,%eax
  801105:	29 c2                	sub    %eax,%edx
  801107:	89 d0                	mov    %edx,%eax
  801109:	eb 18                	jmp    801123 <memcmp+0x50>
		s1++, s2++;
  80110b:	ff 45 fc             	incl   -0x4(%ebp)
  80110e:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801111:	8b 45 10             	mov    0x10(%ebp),%eax
  801114:	8d 50 ff             	lea    -0x1(%eax),%edx
  801117:	89 55 10             	mov    %edx,0x10(%ebp)
  80111a:	85 c0                	test   %eax,%eax
  80111c:	75 c9                	jne    8010e7 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80111e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801123:	c9                   	leave  
  801124:	c3                   	ret    

00801125 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801125:	55                   	push   %ebp
  801126:	89 e5                	mov    %esp,%ebp
  801128:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80112b:	8b 55 08             	mov    0x8(%ebp),%edx
  80112e:	8b 45 10             	mov    0x10(%ebp),%eax
  801131:	01 d0                	add    %edx,%eax
  801133:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801136:	eb 15                	jmp    80114d <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801138:	8b 45 08             	mov    0x8(%ebp),%eax
  80113b:	8a 00                	mov    (%eax),%al
  80113d:	0f b6 d0             	movzbl %al,%edx
  801140:	8b 45 0c             	mov    0xc(%ebp),%eax
  801143:	0f b6 c0             	movzbl %al,%eax
  801146:	39 c2                	cmp    %eax,%edx
  801148:	74 0d                	je     801157 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80114a:	ff 45 08             	incl   0x8(%ebp)
  80114d:	8b 45 08             	mov    0x8(%ebp),%eax
  801150:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801153:	72 e3                	jb     801138 <memfind+0x13>
  801155:	eb 01                	jmp    801158 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801157:	90                   	nop
	return (void *) s;
  801158:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80115b:	c9                   	leave  
  80115c:	c3                   	ret    

0080115d <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80115d:	55                   	push   %ebp
  80115e:	89 e5                	mov    %esp,%ebp
  801160:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801163:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80116a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801171:	eb 03                	jmp    801176 <strtol+0x19>
		s++;
  801173:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801176:	8b 45 08             	mov    0x8(%ebp),%eax
  801179:	8a 00                	mov    (%eax),%al
  80117b:	3c 20                	cmp    $0x20,%al
  80117d:	74 f4                	je     801173 <strtol+0x16>
  80117f:	8b 45 08             	mov    0x8(%ebp),%eax
  801182:	8a 00                	mov    (%eax),%al
  801184:	3c 09                	cmp    $0x9,%al
  801186:	74 eb                	je     801173 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801188:	8b 45 08             	mov    0x8(%ebp),%eax
  80118b:	8a 00                	mov    (%eax),%al
  80118d:	3c 2b                	cmp    $0x2b,%al
  80118f:	75 05                	jne    801196 <strtol+0x39>
		s++;
  801191:	ff 45 08             	incl   0x8(%ebp)
  801194:	eb 13                	jmp    8011a9 <strtol+0x4c>
	else if (*s == '-')
  801196:	8b 45 08             	mov    0x8(%ebp),%eax
  801199:	8a 00                	mov    (%eax),%al
  80119b:	3c 2d                	cmp    $0x2d,%al
  80119d:	75 0a                	jne    8011a9 <strtol+0x4c>
		s++, neg = 1;
  80119f:	ff 45 08             	incl   0x8(%ebp)
  8011a2:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8011a9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011ad:	74 06                	je     8011b5 <strtol+0x58>
  8011af:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8011b3:	75 20                	jne    8011d5 <strtol+0x78>
  8011b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b8:	8a 00                	mov    (%eax),%al
  8011ba:	3c 30                	cmp    $0x30,%al
  8011bc:	75 17                	jne    8011d5 <strtol+0x78>
  8011be:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c1:	40                   	inc    %eax
  8011c2:	8a 00                	mov    (%eax),%al
  8011c4:	3c 78                	cmp    $0x78,%al
  8011c6:	75 0d                	jne    8011d5 <strtol+0x78>
		s += 2, base = 16;
  8011c8:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8011cc:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8011d3:	eb 28                	jmp    8011fd <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8011d5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011d9:	75 15                	jne    8011f0 <strtol+0x93>
  8011db:	8b 45 08             	mov    0x8(%ebp),%eax
  8011de:	8a 00                	mov    (%eax),%al
  8011e0:	3c 30                	cmp    $0x30,%al
  8011e2:	75 0c                	jne    8011f0 <strtol+0x93>
		s++, base = 8;
  8011e4:	ff 45 08             	incl   0x8(%ebp)
  8011e7:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8011ee:	eb 0d                	jmp    8011fd <strtol+0xa0>
	else if (base == 0)
  8011f0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011f4:	75 07                	jne    8011fd <strtol+0xa0>
		base = 10;
  8011f6:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8011fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801200:	8a 00                	mov    (%eax),%al
  801202:	3c 2f                	cmp    $0x2f,%al
  801204:	7e 19                	jle    80121f <strtol+0xc2>
  801206:	8b 45 08             	mov    0x8(%ebp),%eax
  801209:	8a 00                	mov    (%eax),%al
  80120b:	3c 39                	cmp    $0x39,%al
  80120d:	7f 10                	jg     80121f <strtol+0xc2>
			dig = *s - '0';
  80120f:	8b 45 08             	mov    0x8(%ebp),%eax
  801212:	8a 00                	mov    (%eax),%al
  801214:	0f be c0             	movsbl %al,%eax
  801217:	83 e8 30             	sub    $0x30,%eax
  80121a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80121d:	eb 42                	jmp    801261 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80121f:	8b 45 08             	mov    0x8(%ebp),%eax
  801222:	8a 00                	mov    (%eax),%al
  801224:	3c 60                	cmp    $0x60,%al
  801226:	7e 19                	jle    801241 <strtol+0xe4>
  801228:	8b 45 08             	mov    0x8(%ebp),%eax
  80122b:	8a 00                	mov    (%eax),%al
  80122d:	3c 7a                	cmp    $0x7a,%al
  80122f:	7f 10                	jg     801241 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801231:	8b 45 08             	mov    0x8(%ebp),%eax
  801234:	8a 00                	mov    (%eax),%al
  801236:	0f be c0             	movsbl %al,%eax
  801239:	83 e8 57             	sub    $0x57,%eax
  80123c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80123f:	eb 20                	jmp    801261 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801241:	8b 45 08             	mov    0x8(%ebp),%eax
  801244:	8a 00                	mov    (%eax),%al
  801246:	3c 40                	cmp    $0x40,%al
  801248:	7e 39                	jle    801283 <strtol+0x126>
  80124a:	8b 45 08             	mov    0x8(%ebp),%eax
  80124d:	8a 00                	mov    (%eax),%al
  80124f:	3c 5a                	cmp    $0x5a,%al
  801251:	7f 30                	jg     801283 <strtol+0x126>
			dig = *s - 'A' + 10;
  801253:	8b 45 08             	mov    0x8(%ebp),%eax
  801256:	8a 00                	mov    (%eax),%al
  801258:	0f be c0             	movsbl %al,%eax
  80125b:	83 e8 37             	sub    $0x37,%eax
  80125e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801261:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801264:	3b 45 10             	cmp    0x10(%ebp),%eax
  801267:	7d 19                	jge    801282 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801269:	ff 45 08             	incl   0x8(%ebp)
  80126c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80126f:	0f af 45 10          	imul   0x10(%ebp),%eax
  801273:	89 c2                	mov    %eax,%edx
  801275:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801278:	01 d0                	add    %edx,%eax
  80127a:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80127d:	e9 7b ff ff ff       	jmp    8011fd <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801282:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801283:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801287:	74 08                	je     801291 <strtol+0x134>
		*endptr = (char *) s;
  801289:	8b 45 0c             	mov    0xc(%ebp),%eax
  80128c:	8b 55 08             	mov    0x8(%ebp),%edx
  80128f:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801291:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801295:	74 07                	je     80129e <strtol+0x141>
  801297:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80129a:	f7 d8                	neg    %eax
  80129c:	eb 03                	jmp    8012a1 <strtol+0x144>
  80129e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012a1:	c9                   	leave  
  8012a2:	c3                   	ret    

008012a3 <ltostr>:

void
ltostr(long value, char *str)
{
  8012a3:	55                   	push   %ebp
  8012a4:	89 e5                	mov    %esp,%ebp
  8012a6:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8012a9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8012b0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8012b7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012bb:	79 13                	jns    8012d0 <ltostr+0x2d>
	{
		neg = 1;
  8012bd:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8012c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c7:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8012ca:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8012cd:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8012d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d3:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8012d8:	99                   	cltd   
  8012d9:	f7 f9                	idiv   %ecx
  8012db:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8012de:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012e1:	8d 50 01             	lea    0x1(%eax),%edx
  8012e4:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8012e7:	89 c2                	mov    %eax,%edx
  8012e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ec:	01 d0                	add    %edx,%eax
  8012ee:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8012f1:	83 c2 30             	add    $0x30,%edx
  8012f4:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8012f6:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8012f9:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8012fe:	f7 e9                	imul   %ecx
  801300:	c1 fa 02             	sar    $0x2,%edx
  801303:	89 c8                	mov    %ecx,%eax
  801305:	c1 f8 1f             	sar    $0x1f,%eax
  801308:	29 c2                	sub    %eax,%edx
  80130a:	89 d0                	mov    %edx,%eax
  80130c:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80130f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801313:	75 bb                	jne    8012d0 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801315:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80131c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80131f:	48                   	dec    %eax
  801320:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801323:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801327:	74 3d                	je     801366 <ltostr+0xc3>
		start = 1 ;
  801329:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801330:	eb 34                	jmp    801366 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801332:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801335:	8b 45 0c             	mov    0xc(%ebp),%eax
  801338:	01 d0                	add    %edx,%eax
  80133a:	8a 00                	mov    (%eax),%al
  80133c:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80133f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801342:	8b 45 0c             	mov    0xc(%ebp),%eax
  801345:	01 c2                	add    %eax,%edx
  801347:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80134a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80134d:	01 c8                	add    %ecx,%eax
  80134f:	8a 00                	mov    (%eax),%al
  801351:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801353:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801356:	8b 45 0c             	mov    0xc(%ebp),%eax
  801359:	01 c2                	add    %eax,%edx
  80135b:	8a 45 eb             	mov    -0x15(%ebp),%al
  80135e:	88 02                	mov    %al,(%edx)
		start++ ;
  801360:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801363:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801366:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801369:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80136c:	7c c4                	jl     801332 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80136e:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801371:	8b 45 0c             	mov    0xc(%ebp),%eax
  801374:	01 d0                	add    %edx,%eax
  801376:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801379:	90                   	nop
  80137a:	c9                   	leave  
  80137b:	c3                   	ret    

0080137c <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80137c:	55                   	push   %ebp
  80137d:	89 e5                	mov    %esp,%ebp
  80137f:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801382:	ff 75 08             	pushl  0x8(%ebp)
  801385:	e8 c4 f9 ff ff       	call   800d4e <strlen>
  80138a:	83 c4 04             	add    $0x4,%esp
  80138d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801390:	ff 75 0c             	pushl  0xc(%ebp)
  801393:	e8 b6 f9 ff ff       	call   800d4e <strlen>
  801398:	83 c4 04             	add    $0x4,%esp
  80139b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80139e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8013a5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013ac:	eb 17                	jmp    8013c5 <strcconcat+0x49>
		final[s] = str1[s] ;
  8013ae:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013b1:	8b 45 10             	mov    0x10(%ebp),%eax
  8013b4:	01 c2                	add    %eax,%edx
  8013b6:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8013b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8013bc:	01 c8                	add    %ecx,%eax
  8013be:	8a 00                	mov    (%eax),%al
  8013c0:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8013c2:	ff 45 fc             	incl   -0x4(%ebp)
  8013c5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013c8:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8013cb:	7c e1                	jl     8013ae <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8013cd:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8013d4:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8013db:	eb 1f                	jmp    8013fc <strcconcat+0x80>
		final[s++] = str2[i] ;
  8013dd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013e0:	8d 50 01             	lea    0x1(%eax),%edx
  8013e3:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8013e6:	89 c2                	mov    %eax,%edx
  8013e8:	8b 45 10             	mov    0x10(%ebp),%eax
  8013eb:	01 c2                	add    %eax,%edx
  8013ed:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8013f0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013f3:	01 c8                	add    %ecx,%eax
  8013f5:	8a 00                	mov    (%eax),%al
  8013f7:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8013f9:	ff 45 f8             	incl   -0x8(%ebp)
  8013fc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013ff:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801402:	7c d9                	jl     8013dd <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801404:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801407:	8b 45 10             	mov    0x10(%ebp),%eax
  80140a:	01 d0                	add    %edx,%eax
  80140c:	c6 00 00             	movb   $0x0,(%eax)
}
  80140f:	90                   	nop
  801410:	c9                   	leave  
  801411:	c3                   	ret    

00801412 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801412:	55                   	push   %ebp
  801413:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801415:	8b 45 14             	mov    0x14(%ebp),%eax
  801418:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80141e:	8b 45 14             	mov    0x14(%ebp),%eax
  801421:	8b 00                	mov    (%eax),%eax
  801423:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80142a:	8b 45 10             	mov    0x10(%ebp),%eax
  80142d:	01 d0                	add    %edx,%eax
  80142f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801435:	eb 0c                	jmp    801443 <strsplit+0x31>
			*string++ = 0;
  801437:	8b 45 08             	mov    0x8(%ebp),%eax
  80143a:	8d 50 01             	lea    0x1(%eax),%edx
  80143d:	89 55 08             	mov    %edx,0x8(%ebp)
  801440:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801443:	8b 45 08             	mov    0x8(%ebp),%eax
  801446:	8a 00                	mov    (%eax),%al
  801448:	84 c0                	test   %al,%al
  80144a:	74 18                	je     801464 <strsplit+0x52>
  80144c:	8b 45 08             	mov    0x8(%ebp),%eax
  80144f:	8a 00                	mov    (%eax),%al
  801451:	0f be c0             	movsbl %al,%eax
  801454:	50                   	push   %eax
  801455:	ff 75 0c             	pushl  0xc(%ebp)
  801458:	e8 83 fa ff ff       	call   800ee0 <strchr>
  80145d:	83 c4 08             	add    $0x8,%esp
  801460:	85 c0                	test   %eax,%eax
  801462:	75 d3                	jne    801437 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801464:	8b 45 08             	mov    0x8(%ebp),%eax
  801467:	8a 00                	mov    (%eax),%al
  801469:	84 c0                	test   %al,%al
  80146b:	74 5a                	je     8014c7 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80146d:	8b 45 14             	mov    0x14(%ebp),%eax
  801470:	8b 00                	mov    (%eax),%eax
  801472:	83 f8 0f             	cmp    $0xf,%eax
  801475:	75 07                	jne    80147e <strsplit+0x6c>
		{
			return 0;
  801477:	b8 00 00 00 00       	mov    $0x0,%eax
  80147c:	eb 66                	jmp    8014e4 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80147e:	8b 45 14             	mov    0x14(%ebp),%eax
  801481:	8b 00                	mov    (%eax),%eax
  801483:	8d 48 01             	lea    0x1(%eax),%ecx
  801486:	8b 55 14             	mov    0x14(%ebp),%edx
  801489:	89 0a                	mov    %ecx,(%edx)
  80148b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801492:	8b 45 10             	mov    0x10(%ebp),%eax
  801495:	01 c2                	add    %eax,%edx
  801497:	8b 45 08             	mov    0x8(%ebp),%eax
  80149a:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80149c:	eb 03                	jmp    8014a1 <strsplit+0x8f>
			string++;
  80149e:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a4:	8a 00                	mov    (%eax),%al
  8014a6:	84 c0                	test   %al,%al
  8014a8:	74 8b                	je     801435 <strsplit+0x23>
  8014aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ad:	8a 00                	mov    (%eax),%al
  8014af:	0f be c0             	movsbl %al,%eax
  8014b2:	50                   	push   %eax
  8014b3:	ff 75 0c             	pushl  0xc(%ebp)
  8014b6:	e8 25 fa ff ff       	call   800ee0 <strchr>
  8014bb:	83 c4 08             	add    $0x8,%esp
  8014be:	85 c0                	test   %eax,%eax
  8014c0:	74 dc                	je     80149e <strsplit+0x8c>
			string++;
	}
  8014c2:	e9 6e ff ff ff       	jmp    801435 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8014c7:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8014c8:	8b 45 14             	mov    0x14(%ebp),%eax
  8014cb:	8b 00                	mov    (%eax),%eax
  8014cd:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014d4:	8b 45 10             	mov    0x10(%ebp),%eax
  8014d7:	01 d0                	add    %edx,%eax
  8014d9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8014df:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8014e4:	c9                   	leave  
  8014e5:	c3                   	ret    

008014e6 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8014e6:	55                   	push   %ebp
  8014e7:	89 e5                	mov    %esp,%ebp
  8014e9:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8014ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ef:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8014f2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014f9:	eb 4a                	jmp    801545 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8014fb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801501:	01 c2                	add    %eax,%edx
  801503:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801506:	8b 45 0c             	mov    0xc(%ebp),%eax
  801509:	01 c8                	add    %ecx,%eax
  80150b:	8a 00                	mov    (%eax),%al
  80150d:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80150f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801512:	8b 45 0c             	mov    0xc(%ebp),%eax
  801515:	01 d0                	add    %edx,%eax
  801517:	8a 00                	mov    (%eax),%al
  801519:	3c 40                	cmp    $0x40,%al
  80151b:	7e 25                	jle    801542 <str2lower+0x5c>
  80151d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801520:	8b 45 0c             	mov    0xc(%ebp),%eax
  801523:	01 d0                	add    %edx,%eax
  801525:	8a 00                	mov    (%eax),%al
  801527:	3c 5a                	cmp    $0x5a,%al
  801529:	7f 17                	jg     801542 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80152b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80152e:	8b 45 08             	mov    0x8(%ebp),%eax
  801531:	01 d0                	add    %edx,%eax
  801533:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801536:	8b 55 08             	mov    0x8(%ebp),%edx
  801539:	01 ca                	add    %ecx,%edx
  80153b:	8a 12                	mov    (%edx),%dl
  80153d:	83 c2 20             	add    $0x20,%edx
  801540:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801542:	ff 45 fc             	incl   -0x4(%ebp)
  801545:	ff 75 0c             	pushl  0xc(%ebp)
  801548:	e8 01 f8 ff ff       	call   800d4e <strlen>
  80154d:	83 c4 04             	add    $0x4,%esp
  801550:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801553:	7f a6                	jg     8014fb <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801555:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801558:	c9                   	leave  
  801559:	c3                   	ret    

0080155a <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80155a:	55                   	push   %ebp
  80155b:	89 e5                	mov    %esp,%ebp
  80155d:	57                   	push   %edi
  80155e:	56                   	push   %esi
  80155f:	53                   	push   %ebx
  801560:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801563:	8b 45 08             	mov    0x8(%ebp),%eax
  801566:	8b 55 0c             	mov    0xc(%ebp),%edx
  801569:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80156c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80156f:	8b 7d 18             	mov    0x18(%ebp),%edi
  801572:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801575:	cd 30                	int    $0x30
  801577:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80157a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80157d:	83 c4 10             	add    $0x10,%esp
  801580:	5b                   	pop    %ebx
  801581:	5e                   	pop    %esi
  801582:	5f                   	pop    %edi
  801583:	5d                   	pop    %ebp
  801584:	c3                   	ret    

00801585 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801585:	55                   	push   %ebp
  801586:	89 e5                	mov    %esp,%ebp
  801588:	83 ec 04             	sub    $0x4,%esp
  80158b:	8b 45 10             	mov    0x10(%ebp),%eax
  80158e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801591:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801594:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801598:	8b 45 08             	mov    0x8(%ebp),%eax
  80159b:	6a 00                	push   $0x0
  80159d:	51                   	push   %ecx
  80159e:	52                   	push   %edx
  80159f:	ff 75 0c             	pushl  0xc(%ebp)
  8015a2:	50                   	push   %eax
  8015a3:	6a 00                	push   $0x0
  8015a5:	e8 b0 ff ff ff       	call   80155a <syscall>
  8015aa:	83 c4 18             	add    $0x18,%esp
}
  8015ad:	90                   	nop
  8015ae:	c9                   	leave  
  8015af:	c3                   	ret    

008015b0 <sys_cgetc>:

int
sys_cgetc(void)
{
  8015b0:	55                   	push   %ebp
  8015b1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8015b3:	6a 00                	push   $0x0
  8015b5:	6a 00                	push   $0x0
  8015b7:	6a 00                	push   $0x0
  8015b9:	6a 00                	push   $0x0
  8015bb:	6a 00                	push   $0x0
  8015bd:	6a 02                	push   $0x2
  8015bf:	e8 96 ff ff ff       	call   80155a <syscall>
  8015c4:	83 c4 18             	add    $0x18,%esp
}
  8015c7:	c9                   	leave  
  8015c8:	c3                   	ret    

008015c9 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8015c9:	55                   	push   %ebp
  8015ca:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8015cc:	6a 00                	push   $0x0
  8015ce:	6a 00                	push   $0x0
  8015d0:	6a 00                	push   $0x0
  8015d2:	6a 00                	push   $0x0
  8015d4:	6a 00                	push   $0x0
  8015d6:	6a 03                	push   $0x3
  8015d8:	e8 7d ff ff ff       	call   80155a <syscall>
  8015dd:	83 c4 18             	add    $0x18,%esp
}
  8015e0:	90                   	nop
  8015e1:	c9                   	leave  
  8015e2:	c3                   	ret    

008015e3 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8015e3:	55                   	push   %ebp
  8015e4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8015e6:	6a 00                	push   $0x0
  8015e8:	6a 00                	push   $0x0
  8015ea:	6a 00                	push   $0x0
  8015ec:	6a 00                	push   $0x0
  8015ee:	6a 00                	push   $0x0
  8015f0:	6a 04                	push   $0x4
  8015f2:	e8 63 ff ff ff       	call   80155a <syscall>
  8015f7:	83 c4 18             	add    $0x18,%esp
}
  8015fa:	90                   	nop
  8015fb:	c9                   	leave  
  8015fc:	c3                   	ret    

008015fd <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8015fd:	55                   	push   %ebp
  8015fe:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801600:	8b 55 0c             	mov    0xc(%ebp),%edx
  801603:	8b 45 08             	mov    0x8(%ebp),%eax
  801606:	6a 00                	push   $0x0
  801608:	6a 00                	push   $0x0
  80160a:	6a 00                	push   $0x0
  80160c:	52                   	push   %edx
  80160d:	50                   	push   %eax
  80160e:	6a 08                	push   $0x8
  801610:	e8 45 ff ff ff       	call   80155a <syscall>
  801615:	83 c4 18             	add    $0x18,%esp
}
  801618:	c9                   	leave  
  801619:	c3                   	ret    

0080161a <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80161a:	55                   	push   %ebp
  80161b:	89 e5                	mov    %esp,%ebp
  80161d:	56                   	push   %esi
  80161e:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80161f:	8b 75 18             	mov    0x18(%ebp),%esi
  801622:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801625:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801628:	8b 55 0c             	mov    0xc(%ebp),%edx
  80162b:	8b 45 08             	mov    0x8(%ebp),%eax
  80162e:	56                   	push   %esi
  80162f:	53                   	push   %ebx
  801630:	51                   	push   %ecx
  801631:	52                   	push   %edx
  801632:	50                   	push   %eax
  801633:	6a 09                	push   $0x9
  801635:	e8 20 ff ff ff       	call   80155a <syscall>
  80163a:	83 c4 18             	add    $0x18,%esp
}
  80163d:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801640:	5b                   	pop    %ebx
  801641:	5e                   	pop    %esi
  801642:	5d                   	pop    %ebp
  801643:	c3                   	ret    

00801644 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801644:	55                   	push   %ebp
  801645:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801647:	6a 00                	push   $0x0
  801649:	6a 00                	push   $0x0
  80164b:	6a 00                	push   $0x0
  80164d:	6a 00                	push   $0x0
  80164f:	ff 75 08             	pushl  0x8(%ebp)
  801652:	6a 0a                	push   $0xa
  801654:	e8 01 ff ff ff       	call   80155a <syscall>
  801659:	83 c4 18             	add    $0x18,%esp
}
  80165c:	c9                   	leave  
  80165d:	c3                   	ret    

0080165e <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80165e:	55                   	push   %ebp
  80165f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801661:	6a 00                	push   $0x0
  801663:	6a 00                	push   $0x0
  801665:	6a 00                	push   $0x0
  801667:	ff 75 0c             	pushl  0xc(%ebp)
  80166a:	ff 75 08             	pushl  0x8(%ebp)
  80166d:	6a 0b                	push   $0xb
  80166f:	e8 e6 fe ff ff       	call   80155a <syscall>
  801674:	83 c4 18             	add    $0x18,%esp
}
  801677:	c9                   	leave  
  801678:	c3                   	ret    

00801679 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801679:	55                   	push   %ebp
  80167a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80167c:	6a 00                	push   $0x0
  80167e:	6a 00                	push   $0x0
  801680:	6a 00                	push   $0x0
  801682:	6a 00                	push   $0x0
  801684:	6a 00                	push   $0x0
  801686:	6a 0c                	push   $0xc
  801688:	e8 cd fe ff ff       	call   80155a <syscall>
  80168d:	83 c4 18             	add    $0x18,%esp
}
  801690:	c9                   	leave  
  801691:	c3                   	ret    

00801692 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801692:	55                   	push   %ebp
  801693:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801695:	6a 00                	push   $0x0
  801697:	6a 00                	push   $0x0
  801699:	6a 00                	push   $0x0
  80169b:	6a 00                	push   $0x0
  80169d:	6a 00                	push   $0x0
  80169f:	6a 0d                	push   $0xd
  8016a1:	e8 b4 fe ff ff       	call   80155a <syscall>
  8016a6:	83 c4 18             	add    $0x18,%esp
}
  8016a9:	c9                   	leave  
  8016aa:	c3                   	ret    

008016ab <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8016ab:	55                   	push   %ebp
  8016ac:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8016ae:	6a 00                	push   $0x0
  8016b0:	6a 00                	push   $0x0
  8016b2:	6a 00                	push   $0x0
  8016b4:	6a 00                	push   $0x0
  8016b6:	6a 00                	push   $0x0
  8016b8:	6a 0e                	push   $0xe
  8016ba:	e8 9b fe ff ff       	call   80155a <syscall>
  8016bf:	83 c4 18             	add    $0x18,%esp
}
  8016c2:	c9                   	leave  
  8016c3:	c3                   	ret    

008016c4 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8016c4:	55                   	push   %ebp
  8016c5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8016c7:	6a 00                	push   $0x0
  8016c9:	6a 00                	push   $0x0
  8016cb:	6a 00                	push   $0x0
  8016cd:	6a 00                	push   $0x0
  8016cf:	6a 00                	push   $0x0
  8016d1:	6a 0f                	push   $0xf
  8016d3:	e8 82 fe ff ff       	call   80155a <syscall>
  8016d8:	83 c4 18             	add    $0x18,%esp
}
  8016db:	c9                   	leave  
  8016dc:	c3                   	ret    

008016dd <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8016dd:	55                   	push   %ebp
  8016de:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8016e0:	6a 00                	push   $0x0
  8016e2:	6a 00                	push   $0x0
  8016e4:	6a 00                	push   $0x0
  8016e6:	6a 00                	push   $0x0
  8016e8:	ff 75 08             	pushl  0x8(%ebp)
  8016eb:	6a 10                	push   $0x10
  8016ed:	e8 68 fe ff ff       	call   80155a <syscall>
  8016f2:	83 c4 18             	add    $0x18,%esp
}
  8016f5:	c9                   	leave  
  8016f6:	c3                   	ret    

008016f7 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8016f7:	55                   	push   %ebp
  8016f8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8016fa:	6a 00                	push   $0x0
  8016fc:	6a 00                	push   $0x0
  8016fe:	6a 00                	push   $0x0
  801700:	6a 00                	push   $0x0
  801702:	6a 00                	push   $0x0
  801704:	6a 11                	push   $0x11
  801706:	e8 4f fe ff ff       	call   80155a <syscall>
  80170b:	83 c4 18             	add    $0x18,%esp
}
  80170e:	90                   	nop
  80170f:	c9                   	leave  
  801710:	c3                   	ret    

00801711 <sys_cputc>:

void
sys_cputc(const char c)
{
  801711:	55                   	push   %ebp
  801712:	89 e5                	mov    %esp,%ebp
  801714:	83 ec 04             	sub    $0x4,%esp
  801717:	8b 45 08             	mov    0x8(%ebp),%eax
  80171a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80171d:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801721:	6a 00                	push   $0x0
  801723:	6a 00                	push   $0x0
  801725:	6a 00                	push   $0x0
  801727:	6a 00                	push   $0x0
  801729:	50                   	push   %eax
  80172a:	6a 01                	push   $0x1
  80172c:	e8 29 fe ff ff       	call   80155a <syscall>
  801731:	83 c4 18             	add    $0x18,%esp
}
  801734:	90                   	nop
  801735:	c9                   	leave  
  801736:	c3                   	ret    

00801737 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801737:	55                   	push   %ebp
  801738:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80173a:	6a 00                	push   $0x0
  80173c:	6a 00                	push   $0x0
  80173e:	6a 00                	push   $0x0
  801740:	6a 00                	push   $0x0
  801742:	6a 00                	push   $0x0
  801744:	6a 14                	push   $0x14
  801746:	e8 0f fe ff ff       	call   80155a <syscall>
  80174b:	83 c4 18             	add    $0x18,%esp
}
  80174e:	90                   	nop
  80174f:	c9                   	leave  
  801750:	c3                   	ret    

00801751 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801751:	55                   	push   %ebp
  801752:	89 e5                	mov    %esp,%ebp
  801754:	83 ec 04             	sub    $0x4,%esp
  801757:	8b 45 10             	mov    0x10(%ebp),%eax
  80175a:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80175d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801760:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801764:	8b 45 08             	mov    0x8(%ebp),%eax
  801767:	6a 00                	push   $0x0
  801769:	51                   	push   %ecx
  80176a:	52                   	push   %edx
  80176b:	ff 75 0c             	pushl  0xc(%ebp)
  80176e:	50                   	push   %eax
  80176f:	6a 15                	push   $0x15
  801771:	e8 e4 fd ff ff       	call   80155a <syscall>
  801776:	83 c4 18             	add    $0x18,%esp
}
  801779:	c9                   	leave  
  80177a:	c3                   	ret    

0080177b <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80177b:	55                   	push   %ebp
  80177c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80177e:	8b 55 10             	mov    0x10(%ebp),%edx
  801781:	8b 45 0c             	mov    0xc(%ebp),%eax
  801784:	6a 00                	push   $0x0
  801786:	6a 00                	push   $0x0
  801788:	52                   	push   %edx
  801789:	50                   	push   %eax
  80178a:	ff 75 08             	pushl  0x8(%ebp)
  80178d:	6a 16                	push   $0x16
  80178f:	e8 c6 fd ff ff       	call   80155a <syscall>
  801794:	83 c4 18             	add    $0x18,%esp
}
  801797:	c9                   	leave  
  801798:	c3                   	ret    

00801799 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801799:	55                   	push   %ebp
  80179a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80179c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80179f:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a2:	6a 00                	push   $0x0
  8017a4:	6a 00                	push   $0x0
  8017a6:	6a 00                	push   $0x0
  8017a8:	52                   	push   %edx
  8017a9:	50                   	push   %eax
  8017aa:	6a 17                	push   $0x17
  8017ac:	e8 a9 fd ff ff       	call   80155a <syscall>
  8017b1:	83 c4 18             	add    $0x18,%esp
}
  8017b4:	c9                   	leave  
  8017b5:	c3                   	ret    

008017b6 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8017b6:	55                   	push   %ebp
  8017b7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8017b9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8017bf:	6a 00                	push   $0x0
  8017c1:	6a 00                	push   $0x0
  8017c3:	6a 00                	push   $0x0
  8017c5:	52                   	push   %edx
  8017c6:	50                   	push   %eax
  8017c7:	6a 18                	push   $0x18
  8017c9:	e8 8c fd ff ff       	call   80155a <syscall>
  8017ce:	83 c4 18             	add    $0x18,%esp
}
  8017d1:	c9                   	leave  
  8017d2:	c3                   	ret    

008017d3 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8017d3:	55                   	push   %ebp
  8017d4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8017d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d9:	6a 00                	push   $0x0
  8017db:	ff 75 14             	pushl  0x14(%ebp)
  8017de:	ff 75 10             	pushl  0x10(%ebp)
  8017e1:	ff 75 0c             	pushl  0xc(%ebp)
  8017e4:	50                   	push   %eax
  8017e5:	6a 19                	push   $0x19
  8017e7:	e8 6e fd ff ff       	call   80155a <syscall>
  8017ec:	83 c4 18             	add    $0x18,%esp
}
  8017ef:	c9                   	leave  
  8017f0:	c3                   	ret    

008017f1 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8017f1:	55                   	push   %ebp
  8017f2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8017f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f7:	6a 00                	push   $0x0
  8017f9:	6a 00                	push   $0x0
  8017fb:	6a 00                	push   $0x0
  8017fd:	6a 00                	push   $0x0
  8017ff:	50                   	push   %eax
  801800:	6a 1a                	push   $0x1a
  801802:	e8 53 fd ff ff       	call   80155a <syscall>
  801807:	83 c4 18             	add    $0x18,%esp
}
  80180a:	90                   	nop
  80180b:	c9                   	leave  
  80180c:	c3                   	ret    

0080180d <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80180d:	55                   	push   %ebp
  80180e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801810:	8b 45 08             	mov    0x8(%ebp),%eax
  801813:	6a 00                	push   $0x0
  801815:	6a 00                	push   $0x0
  801817:	6a 00                	push   $0x0
  801819:	6a 00                	push   $0x0
  80181b:	50                   	push   %eax
  80181c:	6a 1b                	push   $0x1b
  80181e:	e8 37 fd ff ff       	call   80155a <syscall>
  801823:	83 c4 18             	add    $0x18,%esp
}
  801826:	c9                   	leave  
  801827:	c3                   	ret    

00801828 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801828:	55                   	push   %ebp
  801829:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80182b:	6a 00                	push   $0x0
  80182d:	6a 00                	push   $0x0
  80182f:	6a 00                	push   $0x0
  801831:	6a 00                	push   $0x0
  801833:	6a 00                	push   $0x0
  801835:	6a 05                	push   $0x5
  801837:	e8 1e fd ff ff       	call   80155a <syscall>
  80183c:	83 c4 18             	add    $0x18,%esp
}
  80183f:	c9                   	leave  
  801840:	c3                   	ret    

00801841 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801841:	55                   	push   %ebp
  801842:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801844:	6a 00                	push   $0x0
  801846:	6a 00                	push   $0x0
  801848:	6a 00                	push   $0x0
  80184a:	6a 00                	push   $0x0
  80184c:	6a 00                	push   $0x0
  80184e:	6a 06                	push   $0x6
  801850:	e8 05 fd ff ff       	call   80155a <syscall>
  801855:	83 c4 18             	add    $0x18,%esp
}
  801858:	c9                   	leave  
  801859:	c3                   	ret    

0080185a <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80185a:	55                   	push   %ebp
  80185b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80185d:	6a 00                	push   $0x0
  80185f:	6a 00                	push   $0x0
  801861:	6a 00                	push   $0x0
  801863:	6a 00                	push   $0x0
  801865:	6a 00                	push   $0x0
  801867:	6a 07                	push   $0x7
  801869:	e8 ec fc ff ff       	call   80155a <syscall>
  80186e:	83 c4 18             	add    $0x18,%esp
}
  801871:	c9                   	leave  
  801872:	c3                   	ret    

00801873 <sys_exit_env>:


void sys_exit_env(void)
{
  801873:	55                   	push   %ebp
  801874:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801876:	6a 00                	push   $0x0
  801878:	6a 00                	push   $0x0
  80187a:	6a 00                	push   $0x0
  80187c:	6a 00                	push   $0x0
  80187e:	6a 00                	push   $0x0
  801880:	6a 1c                	push   $0x1c
  801882:	e8 d3 fc ff ff       	call   80155a <syscall>
  801887:	83 c4 18             	add    $0x18,%esp
}
  80188a:	90                   	nop
  80188b:	c9                   	leave  
  80188c:	c3                   	ret    

0080188d <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80188d:	55                   	push   %ebp
  80188e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801890:	6a 00                	push   $0x0
  801892:	6a 00                	push   $0x0
  801894:	ff 75 10             	pushl  0x10(%ebp)
  801897:	ff 75 0c             	pushl  0xc(%ebp)
  80189a:	ff 75 08             	pushl  0x8(%ebp)
  80189d:	6a 13                	push   $0x13
  80189f:	e8 b6 fc ff ff       	call   80155a <syscall>
  8018a4:	83 c4 18             	add    $0x18,%esp
	return ;
  8018a7:	90                   	nop
}
  8018a8:	c9                   	leave  
  8018a9:	c3                   	ret    

008018aa <sys_rcr2>:
uint32 sys_rcr2()
{
  8018aa:	55                   	push   %ebp
  8018ab:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8018ad:	6a 00                	push   $0x0
  8018af:	6a 00                	push   $0x0
  8018b1:	6a 00                	push   $0x0
  8018b3:	6a 00                	push   $0x0
  8018b5:	6a 00                	push   $0x0
  8018b7:	6a 1e                	push   $0x1e
  8018b9:	e8 9c fc ff ff       	call   80155a <syscall>
  8018be:	83 c4 18             	add    $0x18,%esp
}
  8018c1:	c9                   	leave  
  8018c2:	c3                   	ret    

008018c3 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8018c3:	55                   	push   %ebp
  8018c4:	89 e5                	mov    %esp,%ebp
  8018c6:	83 ec 04             	sub    $0x4,%esp
  8018c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8018cc:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8018cf:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8018d3:	6a 00                	push   $0x0
  8018d5:	6a 00                	push   $0x0
  8018d7:	6a 00                	push   $0x0
  8018d9:	6a 00                	push   $0x0
  8018db:	50                   	push   %eax
  8018dc:	6a 1f                	push   $0x1f
  8018de:	e8 77 fc ff ff       	call   80155a <syscall>
  8018e3:	83 c4 18             	add    $0x18,%esp
	return ;
  8018e6:	90                   	nop
}
  8018e7:	c9                   	leave  
  8018e8:	c3                   	ret    

008018e9 <rsttst>:
void rsttst()
{
  8018e9:	55                   	push   %ebp
  8018ea:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8018ec:	6a 00                	push   $0x0
  8018ee:	6a 00                	push   $0x0
  8018f0:	6a 00                	push   $0x0
  8018f2:	6a 00                	push   $0x0
  8018f4:	6a 00                	push   $0x0
  8018f6:	6a 21                	push   $0x21
  8018f8:	e8 5d fc ff ff       	call   80155a <syscall>
  8018fd:	83 c4 18             	add    $0x18,%esp
	return ;
  801900:	90                   	nop
}
  801901:	c9                   	leave  
  801902:	c3                   	ret    

00801903 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801903:	55                   	push   %ebp
  801904:	89 e5                	mov    %esp,%ebp
  801906:	83 ec 04             	sub    $0x4,%esp
  801909:	8b 45 14             	mov    0x14(%ebp),%eax
  80190c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80190f:	8b 55 18             	mov    0x18(%ebp),%edx
  801912:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801916:	52                   	push   %edx
  801917:	50                   	push   %eax
  801918:	ff 75 10             	pushl  0x10(%ebp)
  80191b:	ff 75 0c             	pushl  0xc(%ebp)
  80191e:	ff 75 08             	pushl  0x8(%ebp)
  801921:	6a 20                	push   $0x20
  801923:	e8 32 fc ff ff       	call   80155a <syscall>
  801928:	83 c4 18             	add    $0x18,%esp
	return ;
  80192b:	90                   	nop
}
  80192c:	c9                   	leave  
  80192d:	c3                   	ret    

0080192e <chktst>:
void chktst(uint32 n)
{
  80192e:	55                   	push   %ebp
  80192f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801931:	6a 00                	push   $0x0
  801933:	6a 00                	push   $0x0
  801935:	6a 00                	push   $0x0
  801937:	6a 00                	push   $0x0
  801939:	ff 75 08             	pushl  0x8(%ebp)
  80193c:	6a 22                	push   $0x22
  80193e:	e8 17 fc ff ff       	call   80155a <syscall>
  801943:	83 c4 18             	add    $0x18,%esp
	return ;
  801946:	90                   	nop
}
  801947:	c9                   	leave  
  801948:	c3                   	ret    

00801949 <inctst>:

void inctst()
{
  801949:	55                   	push   %ebp
  80194a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80194c:	6a 00                	push   $0x0
  80194e:	6a 00                	push   $0x0
  801950:	6a 00                	push   $0x0
  801952:	6a 00                	push   $0x0
  801954:	6a 00                	push   $0x0
  801956:	6a 23                	push   $0x23
  801958:	e8 fd fb ff ff       	call   80155a <syscall>
  80195d:	83 c4 18             	add    $0x18,%esp
	return ;
  801960:	90                   	nop
}
  801961:	c9                   	leave  
  801962:	c3                   	ret    

00801963 <gettst>:
uint32 gettst()
{
  801963:	55                   	push   %ebp
  801964:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801966:	6a 00                	push   $0x0
  801968:	6a 00                	push   $0x0
  80196a:	6a 00                	push   $0x0
  80196c:	6a 00                	push   $0x0
  80196e:	6a 00                	push   $0x0
  801970:	6a 24                	push   $0x24
  801972:	e8 e3 fb ff ff       	call   80155a <syscall>
  801977:	83 c4 18             	add    $0x18,%esp
}
  80197a:	c9                   	leave  
  80197b:	c3                   	ret    

0080197c <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80197c:	55                   	push   %ebp
  80197d:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80197f:	6a 00                	push   $0x0
  801981:	6a 00                	push   $0x0
  801983:	6a 00                	push   $0x0
  801985:	6a 00                	push   $0x0
  801987:	6a 00                	push   $0x0
  801989:	6a 25                	push   $0x25
  80198b:	e8 ca fb ff ff       	call   80155a <syscall>
  801990:	83 c4 18             	add    $0x18,%esp
  801993:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801998:	a1 48 30 80 00       	mov    0x803048,%eax
}
  80199d:	c9                   	leave  
  80199e:	c3                   	ret    

0080199f <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80199f:	55                   	push   %ebp
  8019a0:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8019a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8019a5:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8019aa:	6a 00                	push   $0x0
  8019ac:	6a 00                	push   $0x0
  8019ae:	6a 00                	push   $0x0
  8019b0:	6a 00                	push   $0x0
  8019b2:	ff 75 08             	pushl  0x8(%ebp)
  8019b5:	6a 26                	push   $0x26
  8019b7:	e8 9e fb ff ff       	call   80155a <syscall>
  8019bc:	83 c4 18             	add    $0x18,%esp
	return ;
  8019bf:	90                   	nop
}
  8019c0:	c9                   	leave  
  8019c1:	c3                   	ret    

008019c2 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8019c2:	55                   	push   %ebp
  8019c3:	89 e5                	mov    %esp,%ebp
  8019c5:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8019c6:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8019c9:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8019cc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8019d2:	6a 00                	push   $0x0
  8019d4:	53                   	push   %ebx
  8019d5:	51                   	push   %ecx
  8019d6:	52                   	push   %edx
  8019d7:	50                   	push   %eax
  8019d8:	6a 27                	push   $0x27
  8019da:	e8 7b fb ff ff       	call   80155a <syscall>
  8019df:	83 c4 18             	add    $0x18,%esp
}
  8019e2:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8019e5:	c9                   	leave  
  8019e6:	c3                   	ret    

008019e7 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8019e7:	55                   	push   %ebp
  8019e8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8019ea:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8019f0:	6a 00                	push   $0x0
  8019f2:	6a 00                	push   $0x0
  8019f4:	6a 00                	push   $0x0
  8019f6:	52                   	push   %edx
  8019f7:	50                   	push   %eax
  8019f8:	6a 28                	push   $0x28
  8019fa:	e8 5b fb ff ff       	call   80155a <syscall>
  8019ff:	83 c4 18             	add    $0x18,%esp
}
  801a02:	c9                   	leave  
  801a03:	c3                   	ret    

00801a04 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801a04:	55                   	push   %ebp
  801a05:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801a07:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801a0a:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a0d:	8b 45 08             	mov    0x8(%ebp),%eax
  801a10:	6a 00                	push   $0x0
  801a12:	51                   	push   %ecx
  801a13:	ff 75 10             	pushl  0x10(%ebp)
  801a16:	52                   	push   %edx
  801a17:	50                   	push   %eax
  801a18:	6a 29                	push   $0x29
  801a1a:	e8 3b fb ff ff       	call   80155a <syscall>
  801a1f:	83 c4 18             	add    $0x18,%esp
}
  801a22:	c9                   	leave  
  801a23:	c3                   	ret    

00801a24 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801a24:	55                   	push   %ebp
  801a25:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801a27:	6a 00                	push   $0x0
  801a29:	6a 00                	push   $0x0
  801a2b:	ff 75 10             	pushl  0x10(%ebp)
  801a2e:	ff 75 0c             	pushl  0xc(%ebp)
  801a31:	ff 75 08             	pushl  0x8(%ebp)
  801a34:	6a 12                	push   $0x12
  801a36:	e8 1f fb ff ff       	call   80155a <syscall>
  801a3b:	83 c4 18             	add    $0x18,%esp
	return ;
  801a3e:	90                   	nop
}
  801a3f:	c9                   	leave  
  801a40:	c3                   	ret    

00801a41 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801a41:	55                   	push   %ebp
  801a42:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801a44:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a47:	8b 45 08             	mov    0x8(%ebp),%eax
  801a4a:	6a 00                	push   $0x0
  801a4c:	6a 00                	push   $0x0
  801a4e:	6a 00                	push   $0x0
  801a50:	52                   	push   %edx
  801a51:	50                   	push   %eax
  801a52:	6a 2a                	push   $0x2a
  801a54:	e8 01 fb ff ff       	call   80155a <syscall>
  801a59:	83 c4 18             	add    $0x18,%esp
	return;
  801a5c:	90                   	nop
}
  801a5d:	c9                   	leave  
  801a5e:	c3                   	ret    

00801a5f <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801a5f:	55                   	push   %ebp
  801a60:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801a62:	6a 00                	push   $0x0
  801a64:	6a 00                	push   $0x0
  801a66:	6a 00                	push   $0x0
  801a68:	6a 00                	push   $0x0
  801a6a:	6a 00                	push   $0x0
  801a6c:	6a 2b                	push   $0x2b
  801a6e:	e8 e7 fa ff ff       	call   80155a <syscall>
  801a73:	83 c4 18             	add    $0x18,%esp
}
  801a76:	c9                   	leave  
  801a77:	c3                   	ret    

00801a78 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801a78:	55                   	push   %ebp
  801a79:	89 e5                	mov    %esp,%ebp
  801a7b:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801a7e:	83 ec 04             	sub    $0x4,%esp
  801a81:	68 c8 29 80 00       	push   $0x8029c8
  801a86:	68 0a 01 00 00       	push   $0x10a
  801a8b:	68 d8 29 80 00       	push   $0x8029d8
  801a90:	e8 12 e9 ff ff       	call   8003a7 <_panic>

00801a95 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801a95:	55                   	push   %ebp
  801a96:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801a98:	6a 00                	push   $0x0
  801a9a:	6a 00                	push   $0x0
  801a9c:	6a 00                	push   $0x0
  801a9e:	ff 75 0c             	pushl  0xc(%ebp)
  801aa1:	ff 75 08             	pushl  0x8(%ebp)
  801aa4:	6a 33                	push   $0x33
  801aa6:	e8 af fa ff ff       	call   80155a <syscall>
  801aab:	83 c4 18             	add    $0x18,%esp
	return;
  801aae:	90                   	nop
}
  801aaf:	c9                   	leave  
  801ab0:	c3                   	ret    

00801ab1 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801ab1:	55                   	push   %ebp
  801ab2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801ab4:	6a 00                	push   $0x0
  801ab6:	6a 00                	push   $0x0
  801ab8:	6a 00                	push   $0x0
  801aba:	ff 75 0c             	pushl  0xc(%ebp)
  801abd:	ff 75 08             	pushl  0x8(%ebp)
  801ac0:	6a 34                	push   $0x34
  801ac2:	e8 93 fa ff ff       	call   80155a <syscall>
  801ac7:	83 c4 18             	add    $0x18,%esp
	return ;
  801aca:	90                   	nop
}
  801acb:	c9                   	leave  
  801acc:	c3                   	ret    

00801acd <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  801acd:	55                   	push   %ebp
  801ace:	89 e5                	mov    %esp,%ebp
  801ad0:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  801ad3:	8b 55 08             	mov    0x8(%ebp),%edx
  801ad6:	89 d0                	mov    %edx,%eax
  801ad8:	c1 e0 02             	shl    $0x2,%eax
  801adb:	01 d0                	add    %edx,%eax
  801add:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ae4:	01 d0                	add    %edx,%eax
  801ae6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801aed:	01 d0                	add    %edx,%eax
  801aef:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801af6:	01 d0                	add    %edx,%eax
  801af8:	c1 e0 04             	shl    $0x4,%eax
  801afb:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  801afe:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801b05:	0f 31                	rdtsc  
  801b07:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801b0a:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801b0d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b10:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801b13:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801b16:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801b19:	eb 46                	jmp    801b61 <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801b1b:	0f 31                	rdtsc  
  801b1d:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801b20:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801b23:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801b26:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801b29:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801b2c:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  801b2f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801b32:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b35:	29 c2                	sub    %eax,%edx
  801b37:	89 d0                	mov    %edx,%eax
  801b39:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  801b3c:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801b3f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b42:	89 d1                	mov    %edx,%ecx
  801b44:	29 c1                	sub    %eax,%ecx
  801b46:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801b49:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b4c:	39 c2                	cmp    %eax,%edx
  801b4e:	0f 97 c0             	seta   %al
  801b51:	0f b6 c0             	movzbl %al,%eax
  801b54:	29 c1                	sub    %eax,%ecx
  801b56:	89 c8                	mov    %ecx,%eax
  801b58:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  801b5b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b5e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801b61:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801b64:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801b67:	72 b2                	jb     801b1b <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  801b69:	90                   	nop
  801b6a:	c9                   	leave  
  801b6b:	c3                   	ret    

00801b6c <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  801b6c:	55                   	push   %ebp
  801b6d:	89 e5                	mov    %esp,%ebp
  801b6f:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  801b72:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  801b79:	eb 03                	jmp    801b7e <busy_wait+0x12>
  801b7b:	ff 45 fc             	incl   -0x4(%ebp)
  801b7e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801b81:	3b 45 08             	cmp    0x8(%ebp),%eax
  801b84:	72 f5                	jb     801b7b <busy_wait+0xf>
	return i;
  801b86:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801b89:	c9                   	leave  
  801b8a:	c3                   	ret    

00801b8b <ipc_create_data_message>:
#include<inc/error.h>

/********************/
/*User IPC Functions*/
/********************/
int ipc_create_data_message(uint8 *data, uint16 length, struct Message *msg) {
  801b8b:	55                   	push   %ebp
  801b8c:	89 e5                	mov    %esp,%ebp
  801b8e:	83 ec 14             	sub    $0x14,%esp
  801b91:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b94:	66 89 45 ec          	mov    %ax,-0x14(%ebp)
	//TODO: [PROJECT'26.IM#4] IPC#1 - [1] ipc_create_data_message
	//Your code is here
	//Comment the following line
	//panic("ipc_create_data_message() is not implemented yet...!!");
	//Note: msg is a return param (passed by reference)
	if(msg== NULL)return E_MB_OPER_FAILED;
  801b98:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801b9c:	75 07                	jne    801ba5 <ipc_create_data_message+0x1a>
  801b9e:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801ba3:	eb 68                	jmp    801c0d <ipc_create_data_message+0x82>
	if(length > MSG_MAX_SIZE) return E_MB_INV_MSG;
  801ba5:	66 81 7d ec 80 00    	cmpw   $0x80,-0x14(%ebp)
  801bab:	76 07                	jbe    801bb4 <ipc_create_data_message+0x29>
  801bad:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  801bb2:	eb 59                	jmp    801c0d <ipc_create_data_message+0x82>
	if(length>0 && data==NULL) return E_MB_INV_MSG;
  801bb4:	66 83 7d ec 00       	cmpw   $0x0,-0x14(%ebp)
  801bb9:	74 0d                	je     801bc8 <ipc_create_data_message+0x3d>
  801bbb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801bbf:	75 07                	jne    801bc8 <ipc_create_data_message+0x3d>
  801bc1:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  801bc6:	eb 45                	jmp    801c0d <ipc_create_data_message+0x82>
	msg->type =MSG_DATA;
  801bc8:	8b 45 10             	mov    0x10(%ebp),%eax
  801bcb:	c6 40 08 01          	movb   $0x1,0x8(%eax)
	msg->length = length;
  801bcf:	8b 55 10             	mov    0x10(%ebp),%edx
  801bd2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801bd5:	66 89 82 89 00 00 00 	mov    %ax,0x89(%edx)
	for(int i =0; i<length;i++)msg->data[i]=data[i];
  801bdc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801be3:	eb 1a                	jmp    801bff <ipc_create_data_message+0x74>
  801be5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801be8:	8b 45 08             	mov    0x8(%ebp),%eax
  801beb:	01 d0                	add    %edx,%eax
  801bed:	8a 00                	mov    (%eax),%al
  801bef:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801bf2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801bf5:	01 ca                	add    %ecx,%edx
  801bf7:	83 c2 09             	add    $0x9,%edx
  801bfa:	88 02                	mov    %al,(%edx)
  801bfc:	ff 45 fc             	incl   -0x4(%ebp)
  801bff:	0f b7 45 ec          	movzwl -0x14(%ebp),%eax
  801c03:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801c06:	7f dd                	jg     801be5 <ipc_create_data_message+0x5a>
	return 0;
  801c08:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801c0d:	c9                   	leave  
  801c0e:	c3                   	ret    

00801c0f <ipc_send>:


int ipc_send(uint32 destMailboxHandle, struct Message *msg) {
  801c0f:	55                   	push   %ebp
  801c10:	89 e5                	mov    %esp,%ebp
  801c12:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [4] ipc_send
	//Your code is here
	//Comment the following line
	//panic("ipc_send() is not implemented yet...!!");
	if(msg==NULL)return E_MB_OPER_FAILED;
  801c15:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801c19:	75 07                	jne    801c22 <ipc_send+0x13>
  801c1b:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801c20:	eb 6b                	jmp    801c8d <ipc_send+0x7e>
	if(msg->type==MSG_DATA && msg->length>MSG_MAX_SIZE) return E_MB_OPER_FAILED;
  801c22:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c25:	8a 40 08             	mov    0x8(%eax),%al
  801c28:	3c 01                	cmp    $0x1,%al
  801c2a:	75 17                	jne    801c43 <ipc_send+0x34>
  801c2c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c2f:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801c36:	66 3d 80 00          	cmp    $0x80,%ax
  801c3a:	76 07                	jbe    801c43 <ipc_send+0x34>
  801c3c:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801c41:	eb 4a                	jmp    801c8d <ipc_send+0x7e>
	if(msg->senderID!=myEnv->env_id) return E_MB_OPER_FAILED;
  801c43:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c46:	8b 10                	mov    (%eax),%edx
  801c48:	a1 20 30 80 00       	mov    0x803020,%eax
  801c4d:	8b 00                	mov    (%eax),%eax
  801c4f:	39 c2                	cmp    %eax,%edx
  801c51:	74 07                	je     801c5a <ipc_send+0x4b>
  801c53:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801c58:	eb 33                	jmp    801c8d <ipc_send+0x7e>
	int Elro;
	Elro=sys_ipc_send(destMailboxHandle,msg);
  801c5a:	83 ec 08             	sub    $0x8,%esp
  801c5d:	ff 75 0c             	pushl  0xc(%ebp)
  801c60:	ff 75 08             	pushl  0x8(%ebp)
  801c63:	e8 f6 02 00 00       	call   801f5e <sys_ipc_send>
  801c68:	83 c4 10             	add    $0x10,%esp
  801c6b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(Elro<0) panic("ipcSend failed");
  801c6e:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801c72:	79 14                	jns    801c88 <ipc_send+0x79>
  801c74:	83 ec 04             	sub    $0x4,%esp
  801c77:	68 e8 29 80 00       	push   $0x8029e8
  801c7c:	6a 29                	push   $0x29
  801c7e:	68 f7 29 80 00       	push   $0x8029f7
  801c83:	e8 1f e7 ff ff       	call   8003a7 <_panic>
	return 0;
  801c88:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801c8d:	c9                   	leave  
  801c8e:	c3                   	ret    

00801c8f <ipc_receive>:


int ipc_receive(uint32 srcMailboxHandle, struct Message *msg) {
  801c8f:	55                   	push   %ebp
  801c90:	89 e5                	mov    %esp,%ebp
  801c92:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [6] ipc_receive
	//Your code is here
	//Comment the following line
	//panic("ipc_receive() is not implemented yet...!!");
	if(msg == NULL)return E_MB_OPER_FAILED;
  801c95:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801c99:	75 07                	jne    801ca2 <ipc_receive+0x13>
  801c9b:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801ca0:	eb 6d                	jmp    801d0f <ipc_receive+0x80>
	if(msg->length>MSG_MAX_SIZE) return E_MB_OPER_FAILED;
  801ca2:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ca5:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801cac:	66 3d 80 00          	cmp    $0x80,%ax
  801cb0:	76 07                	jbe    801cb9 <ipc_receive+0x2a>
  801cb2:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801cb7:	eb 56                	jmp    801d0f <ipc_receive+0x80>
	if((msg->receiverID!= myEnv->env_id)&&(msg->receiverID!=UINT_MAX)) return E_MB_OPER_FAILED;
  801cb9:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cbc:	8b 50 04             	mov    0x4(%eax),%edx
  801cbf:	a1 20 30 80 00       	mov    0x803020,%eax
  801cc4:	8b 00                	mov    (%eax),%eax
  801cc6:	39 c2                	cmp    %eax,%edx
  801cc8:	74 12                	je     801cdc <ipc_receive+0x4d>
  801cca:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ccd:	8b 40 04             	mov    0x4(%eax),%eax
  801cd0:	83 f8 ff             	cmp    $0xffffffff,%eax
  801cd3:	74 07                	je     801cdc <ipc_receive+0x4d>
  801cd5:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801cda:	eb 33                	jmp    801d0f <ipc_receive+0x80>
	int Elroo;
	Elroo=sys_ipc_receive(srcMailboxHandle,msg);
  801cdc:	83 ec 08             	sub    $0x8,%esp
  801cdf:	ff 75 0c             	pushl  0xc(%ebp)
  801ce2:	ff 75 08             	pushl  0x8(%ebp)
  801ce5:	e8 96 02 00 00       	call   801f80 <sys_ipc_receive>
  801cea:	83 c4 10             	add    $0x10,%esp
  801ced:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(Elroo < 0) panic("ipcReceive failed");
  801cf0:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801cf4:	79 14                	jns    801d0a <ipc_receive+0x7b>
  801cf6:	83 ec 04             	sub    $0x4,%esp
  801cf9:	68 01 2a 80 00       	push   $0x802a01
  801cfe:	6a 38                	push   $0x38
  801d00:	68 f7 29 80 00       	push   $0x8029f7
  801d05:	e8 9d e6 ff ff       	call   8003a7 <_panic>
	return 0;
  801d0a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801d0f:	c9                   	leave  
  801d10:	c3                   	ret    

00801d11 <ipc_broadcast>:

int ipc_broadcast(uint32 destMailboxHandle, struct Message *msg) {
  801d11:	55                   	push   %ebp
  801d12:	89 e5                	mov    %esp,%ebp
  801d14:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#5] IPC#2 - [6] ipc_broadcast
	//Your code is here
	//Comment the following line
	//panic("ipc_broadcast() is not implemented yet...!!");
    if(msg==NULL || (msg->type==MSG_DATA && msg->length>MSG_MAX_SIZE)) return E_MB_OPER_FAILED;
  801d17:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801d1b:	74 1a                	je     801d37 <ipc_broadcast+0x26>
  801d1d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d20:	8a 40 08             	mov    0x8(%eax),%al
  801d23:	3c 01                	cmp    $0x1,%al
  801d25:	75 17                	jne    801d3e <ipc_broadcast+0x2d>
  801d27:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d2a:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801d31:	66 3d 80 00          	cmp    $0x80,%ax
  801d35:	76 07                	jbe    801d3e <ipc_broadcast+0x2d>
  801d37:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d3c:	eb 53                	jmp    801d91 <ipc_broadcast+0x80>
    if(msg->senderID!=myEnv->env_id || msg->receiverID!=UINT_MAX) return E_MB_OPER_FAILED;
  801d3e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d41:	8b 10                	mov    (%eax),%edx
  801d43:	a1 20 30 80 00       	mov    0x803020,%eax
  801d48:	8b 00                	mov    (%eax),%eax
  801d4a:	39 c2                	cmp    %eax,%edx
  801d4c:	75 0b                	jne    801d59 <ipc_broadcast+0x48>
  801d4e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d51:	8b 40 04             	mov    0x4(%eax),%eax
  801d54:	83 f8 ff             	cmp    $0xffffffff,%eax
  801d57:	74 07                	je     801d60 <ipc_broadcast+0x4f>
  801d59:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d5e:	eb 31                	jmp    801d91 <ipc_broadcast+0x80>
    int x=sys_ipc_broadcast(destMailboxHandle,msg);
  801d60:	83 ec 08             	sub    $0x8,%esp
  801d63:	ff 75 0c             	pushl  0xc(%ebp)
  801d66:	ff 75 08             	pushl  0x8(%ebp)
  801d69:	e8 34 02 00 00       	call   801fa2 <sys_ipc_broadcast>
  801d6e:	83 c4 10             	add    $0x10,%esp
  801d71:	89 45 f4             	mov    %eax,-0xc(%ebp)
    if(x<0) panic("error in broadcast");
  801d74:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801d78:	79 14                	jns    801d8e <ipc_broadcast+0x7d>
  801d7a:	83 ec 04             	sub    $0x4,%esp
  801d7d:	68 13 2a 80 00       	push   $0x802a13
  801d82:	6a 44                	push   $0x44
  801d84:	68 f7 29 80 00       	push   $0x8029f7
  801d89:	e8 19 e6 ff ff       	call   8003a7 <_panic>
    return x;
  801d8e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801d91:	c9                   	leave  
  801d92:	c3                   	ret    

00801d93 <ipc_create_mailbox>:
/******************************************************************************/
//TODO: [PROJECT'26.IM#5] IPC#2 - [0] GIVEN FUNCTIONS
int ipc_create_mailbox(char *mailboxName)
{
  801d93:	55                   	push   %ebp
  801d94:	89 e5                	mov    %esp,%ebp
  801d96:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  801d99:	a1 20 30 80 00       	mov    0x803020,%eax
  801d9e:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  801da4:	83 f8 20             	cmp    $0x20,%eax
  801da7:	75 21                	jne    801dca <ipc_create_mailbox+0x37>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't create more\n", myEnv->env_id);
  801da9:	a1 20 30 80 00       	mov    0x803020,%eax
  801dae:	8b 00                	mov    (%eax),%eax
  801db0:	83 ec 04             	sub    $0x4,%esp
  801db3:	50                   	push   %eax
  801db4:	68 28 2a 80 00       	push   $0x802a28
  801db9:	6a 7c                	push   $0x7c
  801dbb:	e8 e2 e8 ff ff       	call   8006a2 <cprintf_colored>
  801dc0:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801dc3:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801dc8:	eb 21                	jmp    801deb <ipc_create_mailbox+0x58>
	}
	//2. Call sys_ipc_create_mailbox()
	int ret = sys_ipc_create_mailbox(mailboxName);
  801dca:	83 ec 0c             	sub    $0xc,%esp
  801dcd:	ff 75 08             	pushl  0x8(%ebp)
  801dd0:	e8 48 01 00 00       	call   801f1d <sys_ipc_create_mailbox>
  801dd5:	83 c4 10             	add    $0x10,%esp
  801dd8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//3. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  801ddb:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801ddf:	79 07                	jns    801de8 <ipc_create_mailbox+0x55>
  801de1:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801de6:	eb 03                	jmp    801deb <ipc_create_mailbox+0x58>
	return ret;
  801de8:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801deb:	c9                   	leave  
  801dec:	c3                   	ret    

00801ded <ipc_delete_mailbox>:
int ipc_delete_mailbox(uint32 mailboxHandle)
{
  801ded:	55                   	push   %ebp
  801dee:	89 e5                	mov    %esp,%ebp
  801df0:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_delete_mailbox()
	int ret = sys_ipc_delete_mailbox(mailboxHandle);
  801df3:	83 ec 0c             	sub    $0xc,%esp
  801df6:	ff 75 08             	pushl  0x8(%ebp)
  801df9:	e8 40 01 00 00       	call   801f3e <sys_ipc_delete_mailbox>
  801dfe:	83 c4 10             	add    $0x10,%esp
  801e01:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  801e04:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801e08:	79 07                	jns    801e11 <ipc_delete_mailbox+0x24>
  801e0a:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801e0f:	eb 05                	jmp    801e16 <ipc_delete_mailbox+0x29>
	return 0;
  801e11:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801e16:	c9                   	leave  
  801e17:	c3                   	ret    

00801e18 <ipc_connect>:
int ipc_connect(uint32 ownerID, char *mailboxName, uint8 connectType)
{
  801e18:	55                   	push   %ebp
  801e19:	89 e5                	mov    %esp,%ebp
  801e1b:	83 ec 28             	sub    $0x28,%esp
  801e1e:	8b 45 10             	mov    0x10(%ebp),%eax
  801e21:	88 45 e4             	mov    %al,-0x1c(%ebp)
	//panic("not implemented yet!");
	//1. If type = MB_OWNER, print error message and return E_MB_OPER_FAILED
	if (connectType == MB_OWNER)
  801e24:	80 7d e4 01          	cmpb   $0x1,-0x1c(%ebp)
  801e28:	75 21                	jne    801e4b <ipc_connect+0x33>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] is already the owner of %x mailbox! can't connect to it\n", myEnv->env_id, mailboxName);
  801e2a:	a1 20 30 80 00       	mov    0x803020,%eax
  801e2f:	8b 00                	mov    (%eax),%eax
  801e31:	ff 75 0c             	pushl  0xc(%ebp)
  801e34:	50                   	push   %eax
  801e35:	68 5c 2a 80 00       	push   $0x802a5c
  801e3a:	6a 7c                	push   $0x7c
  801e3c:	e8 61 e8 ff ff       	call   8006a2 <cprintf_colored>
  801e41:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801e44:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801e49:	eb 5a                	jmp    801ea5 <ipc_connect+0x8d>
	}
	//2. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  801e4b:	a1 20 30 80 00       	mov    0x803020,%eax
  801e50:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  801e56:	83 f8 20             	cmp    $0x20,%eax
  801e59:	75 21                	jne    801e7c <ipc_connect+0x64>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't connect more\n", myEnv->env_id);
  801e5b:	a1 20 30 80 00       	mov    0x803020,%eax
  801e60:	8b 00                	mov    (%eax),%eax
  801e62:	83 ec 04             	sub    $0x4,%esp
  801e65:	50                   	push   %eax
  801e66:	68 9c 2a 80 00       	push   $0x802a9c
  801e6b:	6a 7c                	push   $0x7c
  801e6d:	e8 30 e8 ff ff       	call   8006a2 <cprintf_colored>
  801e72:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801e75:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801e7a:	eb 29                	jmp    801ea5 <ipc_connect+0x8d>
	}
	//3. Call sys_ipc_connect()
	int ret = sys_ipc_connect(ownerID, mailboxName, connectType);
  801e7c:	0f b6 45 e4          	movzbl -0x1c(%ebp),%eax
  801e80:	83 ec 04             	sub    $0x4,%esp
  801e83:	50                   	push   %eax
  801e84:	ff 75 0c             	pushl  0xc(%ebp)
  801e87:	ff 75 08             	pushl  0x8(%ebp)
  801e8a:	e8 43 00 00 00       	call   801ed2 <sys_ipc_connect>
  801e8f:	83 c4 10             	add    $0x10,%esp
  801e92:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//4. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  801e95:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801e99:	79 07                	jns    801ea2 <ipc_connect+0x8a>
  801e9b:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801ea0:	eb 03                	jmp    801ea5 <ipc_connect+0x8d>
		return ret;
  801ea2:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801ea5:	c9                   	leave  
  801ea6:	c3                   	ret    

00801ea7 <ipc_disconnect>:

int ipc_disconnect(uint32 mailboxHandle)
{
  801ea7:	55                   	push   %ebp
  801ea8:	89 e5                	mov    %esp,%ebp
  801eaa:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_disconnect()
	int ret = sys_ipc_disconnect(mailboxHandle);
  801ead:	83 ec 0c             	sub    $0xc,%esp
  801eb0:	ff 75 08             	pushl  0x8(%ebp)
  801eb3:	e8 45 00 00 00       	call   801efd <sys_ipc_disconnect>
  801eb8:	83 c4 10             	add    $0x10,%esp
  801ebb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  801ebe:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801ec2:	79 07                	jns    801ecb <ipc_disconnect+0x24>
  801ec4:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801ec9:	eb 05                	jmp    801ed0 <ipc_disconnect+0x29>
	return 0;
  801ecb:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801ed0:	c9                   	leave  
  801ed1:	c3                   	ret    

00801ed2 <sys_ipc_connect>:

/***********************/
/*User IPC System Calls*/
/***********************/
int sys_ipc_connect(uint32 ownerID, char *mailboxName, uint8 type)
{
  801ed2:	55                   	push   %ebp
  801ed3:	89 e5                	mov    %esp,%ebp
  801ed5:	83 ec 18             	sub    $0x18,%esp
  801ed8:	8b 45 10             	mov    0x10(%ebp),%eax
  801edb:	88 45 f4             	mov    %al,-0xc(%ebp)
	return syscall(SYS_ipc_connect, ownerID, (uint32)mailboxName, (uint32)type, 0, 0);
  801ede:	0f b6 55 f4          	movzbl -0xc(%ebp),%edx
  801ee2:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ee5:	83 ec 08             	sub    $0x8,%esp
  801ee8:	6a 00                	push   $0x0
  801eea:	6a 00                	push   $0x0
  801eec:	52                   	push   %edx
  801eed:	50                   	push   %eax
  801eee:	ff 75 08             	pushl  0x8(%ebp)
  801ef1:	6a 2c                	push   $0x2c
  801ef3:	e8 62 f6 ff ff       	call   80155a <syscall>
  801ef8:	83 c4 20             	add    $0x20,%esp
}
  801efb:	c9                   	leave  
  801efc:	c3                   	ret    

00801efd <sys_ipc_disconnect>:
int sys_ipc_disconnect(uint32 mailboxHandle)
{
  801efd:	55                   	push   %ebp
  801efe:	89 e5                	mov    %esp,%ebp
  801f00:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_disconnect, mailboxHandle, 0, 0, 0, 0);
  801f03:	83 ec 08             	sub    $0x8,%esp
  801f06:	6a 00                	push   $0x0
  801f08:	6a 00                	push   $0x0
  801f0a:	6a 00                	push   $0x0
  801f0c:	6a 00                	push   $0x0
  801f0e:	ff 75 08             	pushl  0x8(%ebp)
  801f11:	6a 2d                	push   $0x2d
  801f13:	e8 42 f6 ff ff       	call   80155a <syscall>
  801f18:	83 c4 20             	add    $0x20,%esp
}
  801f1b:	c9                   	leave  
  801f1c:	c3                   	ret    

00801f1d <sys_ipc_create_mailbox>:
int sys_ipc_create_mailbox(char *mailboxName)
{
  801f1d:	55                   	push   %ebp
  801f1e:	89 e5                	mov    %esp,%ebp
  801f20:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_create_mailbox, (uint32)mailboxName, 0, 0, 0, 0);
  801f23:	8b 45 08             	mov    0x8(%ebp),%eax
  801f26:	83 ec 08             	sub    $0x8,%esp
  801f29:	6a 00                	push   $0x0
  801f2b:	6a 00                	push   $0x0
  801f2d:	6a 00                	push   $0x0
  801f2f:	6a 00                	push   $0x0
  801f31:	50                   	push   %eax
  801f32:	6a 2e                	push   $0x2e
  801f34:	e8 21 f6 ff ff       	call   80155a <syscall>
  801f39:	83 c4 20             	add    $0x20,%esp
}
  801f3c:	c9                   	leave  
  801f3d:	c3                   	ret    

00801f3e <sys_ipc_delete_mailbox>:
int sys_ipc_delete_mailbox(uint32 mailboxHandle)
{
  801f3e:	55                   	push   %ebp
  801f3f:	89 e5                	mov    %esp,%ebp
  801f41:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_delete_mailbox, mailboxHandle, 0, 0, 0, 0);
  801f44:	83 ec 08             	sub    $0x8,%esp
  801f47:	6a 00                	push   $0x0
  801f49:	6a 00                	push   $0x0
  801f4b:	6a 00                	push   $0x0
  801f4d:	6a 00                	push   $0x0
  801f4f:	ff 75 08             	pushl  0x8(%ebp)
  801f52:	6a 2f                	push   $0x2f
  801f54:	e8 01 f6 ff ff       	call   80155a <syscall>
  801f59:	83 c4 20             	add    $0x20,%esp
}
  801f5c:	c9                   	leave  
  801f5d:	c3                   	ret    

00801f5e <sys_ipc_send>:
int sys_ipc_send(uint32 destMailboxHandle, struct Message *msg)
{
  801f5e:	55                   	push   %ebp
  801f5f:	89 e5                	mov    %esp,%ebp
  801f61:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_send, destMailboxHandle, (uint32)msg, 0, 0, 0);
  801f64:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f67:	83 ec 08             	sub    $0x8,%esp
  801f6a:	6a 00                	push   $0x0
  801f6c:	6a 00                	push   $0x0
  801f6e:	6a 00                	push   $0x0
  801f70:	50                   	push   %eax
  801f71:	ff 75 08             	pushl  0x8(%ebp)
  801f74:	6a 30                	push   $0x30
  801f76:	e8 df f5 ff ff       	call   80155a <syscall>
  801f7b:	83 c4 20             	add    $0x20,%esp
}
  801f7e:	c9                   	leave  
  801f7f:	c3                   	ret    

00801f80 <sys_ipc_receive>:
int sys_ipc_receive(uint32 srcMailboxHandle, struct Message *msg)
{
  801f80:	55                   	push   %ebp
  801f81:	89 e5                	mov    %esp,%ebp
  801f83:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_receive, srcMailboxHandle, (uint32)msg, 0, 0, 0);
  801f86:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f89:	83 ec 08             	sub    $0x8,%esp
  801f8c:	6a 00                	push   $0x0
  801f8e:	6a 00                	push   $0x0
  801f90:	6a 00                	push   $0x0
  801f92:	50                   	push   %eax
  801f93:	ff 75 08             	pushl  0x8(%ebp)
  801f96:	6a 31                	push   $0x31
  801f98:	e8 bd f5 ff ff       	call   80155a <syscall>
  801f9d:	83 c4 20             	add    $0x20,%esp
}
  801fa0:	c9                   	leave  
  801fa1:	c3                   	ret    

00801fa2 <sys_ipc_broadcast>:
int sys_ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  801fa2:	55                   	push   %ebp
  801fa3:	89 e5                	mov    %esp,%ebp
  801fa5:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_broadcast, destMailboxHandle, (uint32)msg, 0, 0, 0);
  801fa8:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fab:	83 ec 08             	sub    $0x8,%esp
  801fae:	6a 00                	push   $0x0
  801fb0:	6a 00                	push   $0x0
  801fb2:	6a 00                	push   $0x0
  801fb4:	50                   	push   %eax
  801fb5:	ff 75 08             	pushl  0x8(%ebp)
  801fb8:	6a 32                	push   $0x32
  801fba:	e8 9b f5 ff ff       	call   80155a <syscall>
  801fbf:	83 c4 20             	add    $0x20,%esp
}
  801fc2:	c9                   	leave  
  801fc3:	c3                   	ret    

00801fc4 <__udivdi3>:
  801fc4:	55                   	push   %ebp
  801fc5:	57                   	push   %edi
  801fc6:	56                   	push   %esi
  801fc7:	53                   	push   %ebx
  801fc8:	83 ec 1c             	sub    $0x1c,%esp
  801fcb:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801fcf:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801fd3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801fd7:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801fdb:	89 ca                	mov    %ecx,%edx
  801fdd:	89 f8                	mov    %edi,%eax
  801fdf:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801fe3:	85 f6                	test   %esi,%esi
  801fe5:	75 2d                	jne    802014 <__udivdi3+0x50>
  801fe7:	39 cf                	cmp    %ecx,%edi
  801fe9:	77 65                	ja     802050 <__udivdi3+0x8c>
  801feb:	89 fd                	mov    %edi,%ebp
  801fed:	85 ff                	test   %edi,%edi
  801fef:	75 0b                	jne    801ffc <__udivdi3+0x38>
  801ff1:	b8 01 00 00 00       	mov    $0x1,%eax
  801ff6:	31 d2                	xor    %edx,%edx
  801ff8:	f7 f7                	div    %edi
  801ffa:	89 c5                	mov    %eax,%ebp
  801ffc:	31 d2                	xor    %edx,%edx
  801ffe:	89 c8                	mov    %ecx,%eax
  802000:	f7 f5                	div    %ebp
  802002:	89 c1                	mov    %eax,%ecx
  802004:	89 d8                	mov    %ebx,%eax
  802006:	f7 f5                	div    %ebp
  802008:	89 cf                	mov    %ecx,%edi
  80200a:	89 fa                	mov    %edi,%edx
  80200c:	83 c4 1c             	add    $0x1c,%esp
  80200f:	5b                   	pop    %ebx
  802010:	5e                   	pop    %esi
  802011:	5f                   	pop    %edi
  802012:	5d                   	pop    %ebp
  802013:	c3                   	ret    
  802014:	39 ce                	cmp    %ecx,%esi
  802016:	77 28                	ja     802040 <__udivdi3+0x7c>
  802018:	0f bd fe             	bsr    %esi,%edi
  80201b:	83 f7 1f             	xor    $0x1f,%edi
  80201e:	75 40                	jne    802060 <__udivdi3+0x9c>
  802020:	39 ce                	cmp    %ecx,%esi
  802022:	72 0a                	jb     80202e <__udivdi3+0x6a>
  802024:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802028:	0f 87 9e 00 00 00    	ja     8020cc <__udivdi3+0x108>
  80202e:	b8 01 00 00 00       	mov    $0x1,%eax
  802033:	89 fa                	mov    %edi,%edx
  802035:	83 c4 1c             	add    $0x1c,%esp
  802038:	5b                   	pop    %ebx
  802039:	5e                   	pop    %esi
  80203a:	5f                   	pop    %edi
  80203b:	5d                   	pop    %ebp
  80203c:	c3                   	ret    
  80203d:	8d 76 00             	lea    0x0(%esi),%esi
  802040:	31 ff                	xor    %edi,%edi
  802042:	31 c0                	xor    %eax,%eax
  802044:	89 fa                	mov    %edi,%edx
  802046:	83 c4 1c             	add    $0x1c,%esp
  802049:	5b                   	pop    %ebx
  80204a:	5e                   	pop    %esi
  80204b:	5f                   	pop    %edi
  80204c:	5d                   	pop    %ebp
  80204d:	c3                   	ret    
  80204e:	66 90                	xchg   %ax,%ax
  802050:	89 d8                	mov    %ebx,%eax
  802052:	f7 f7                	div    %edi
  802054:	31 ff                	xor    %edi,%edi
  802056:	89 fa                	mov    %edi,%edx
  802058:	83 c4 1c             	add    $0x1c,%esp
  80205b:	5b                   	pop    %ebx
  80205c:	5e                   	pop    %esi
  80205d:	5f                   	pop    %edi
  80205e:	5d                   	pop    %ebp
  80205f:	c3                   	ret    
  802060:	bd 20 00 00 00       	mov    $0x20,%ebp
  802065:	89 eb                	mov    %ebp,%ebx
  802067:	29 fb                	sub    %edi,%ebx
  802069:	89 f9                	mov    %edi,%ecx
  80206b:	d3 e6                	shl    %cl,%esi
  80206d:	89 c5                	mov    %eax,%ebp
  80206f:	88 d9                	mov    %bl,%cl
  802071:	d3 ed                	shr    %cl,%ebp
  802073:	89 e9                	mov    %ebp,%ecx
  802075:	09 f1                	or     %esi,%ecx
  802077:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80207b:	89 f9                	mov    %edi,%ecx
  80207d:	d3 e0                	shl    %cl,%eax
  80207f:	89 c5                	mov    %eax,%ebp
  802081:	89 d6                	mov    %edx,%esi
  802083:	88 d9                	mov    %bl,%cl
  802085:	d3 ee                	shr    %cl,%esi
  802087:	89 f9                	mov    %edi,%ecx
  802089:	d3 e2                	shl    %cl,%edx
  80208b:	8b 44 24 08          	mov    0x8(%esp),%eax
  80208f:	88 d9                	mov    %bl,%cl
  802091:	d3 e8                	shr    %cl,%eax
  802093:	09 c2                	or     %eax,%edx
  802095:	89 d0                	mov    %edx,%eax
  802097:	89 f2                	mov    %esi,%edx
  802099:	f7 74 24 0c          	divl   0xc(%esp)
  80209d:	89 d6                	mov    %edx,%esi
  80209f:	89 c3                	mov    %eax,%ebx
  8020a1:	f7 e5                	mul    %ebp
  8020a3:	39 d6                	cmp    %edx,%esi
  8020a5:	72 19                	jb     8020c0 <__udivdi3+0xfc>
  8020a7:	74 0b                	je     8020b4 <__udivdi3+0xf0>
  8020a9:	89 d8                	mov    %ebx,%eax
  8020ab:	31 ff                	xor    %edi,%edi
  8020ad:	e9 58 ff ff ff       	jmp    80200a <__udivdi3+0x46>
  8020b2:	66 90                	xchg   %ax,%ax
  8020b4:	8b 54 24 08          	mov    0x8(%esp),%edx
  8020b8:	89 f9                	mov    %edi,%ecx
  8020ba:	d3 e2                	shl    %cl,%edx
  8020bc:	39 c2                	cmp    %eax,%edx
  8020be:	73 e9                	jae    8020a9 <__udivdi3+0xe5>
  8020c0:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8020c3:	31 ff                	xor    %edi,%edi
  8020c5:	e9 40 ff ff ff       	jmp    80200a <__udivdi3+0x46>
  8020ca:	66 90                	xchg   %ax,%ax
  8020cc:	31 c0                	xor    %eax,%eax
  8020ce:	e9 37 ff ff ff       	jmp    80200a <__udivdi3+0x46>
  8020d3:	90                   	nop

008020d4 <__umoddi3>:
  8020d4:	55                   	push   %ebp
  8020d5:	57                   	push   %edi
  8020d6:	56                   	push   %esi
  8020d7:	53                   	push   %ebx
  8020d8:	83 ec 1c             	sub    $0x1c,%esp
  8020db:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8020df:	8b 74 24 34          	mov    0x34(%esp),%esi
  8020e3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8020e7:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8020eb:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8020ef:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8020f3:	89 f3                	mov    %esi,%ebx
  8020f5:	89 fa                	mov    %edi,%edx
  8020f7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8020fb:	89 34 24             	mov    %esi,(%esp)
  8020fe:	85 c0                	test   %eax,%eax
  802100:	75 1a                	jne    80211c <__umoddi3+0x48>
  802102:	39 f7                	cmp    %esi,%edi
  802104:	0f 86 a2 00 00 00    	jbe    8021ac <__umoddi3+0xd8>
  80210a:	89 c8                	mov    %ecx,%eax
  80210c:	89 f2                	mov    %esi,%edx
  80210e:	f7 f7                	div    %edi
  802110:	89 d0                	mov    %edx,%eax
  802112:	31 d2                	xor    %edx,%edx
  802114:	83 c4 1c             	add    $0x1c,%esp
  802117:	5b                   	pop    %ebx
  802118:	5e                   	pop    %esi
  802119:	5f                   	pop    %edi
  80211a:	5d                   	pop    %ebp
  80211b:	c3                   	ret    
  80211c:	39 f0                	cmp    %esi,%eax
  80211e:	0f 87 ac 00 00 00    	ja     8021d0 <__umoddi3+0xfc>
  802124:	0f bd e8             	bsr    %eax,%ebp
  802127:	83 f5 1f             	xor    $0x1f,%ebp
  80212a:	0f 84 ac 00 00 00    	je     8021dc <__umoddi3+0x108>
  802130:	bf 20 00 00 00       	mov    $0x20,%edi
  802135:	29 ef                	sub    %ebp,%edi
  802137:	89 fe                	mov    %edi,%esi
  802139:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  80213d:	89 e9                	mov    %ebp,%ecx
  80213f:	d3 e0                	shl    %cl,%eax
  802141:	89 d7                	mov    %edx,%edi
  802143:	89 f1                	mov    %esi,%ecx
  802145:	d3 ef                	shr    %cl,%edi
  802147:	09 c7                	or     %eax,%edi
  802149:	89 e9                	mov    %ebp,%ecx
  80214b:	d3 e2                	shl    %cl,%edx
  80214d:	89 14 24             	mov    %edx,(%esp)
  802150:	89 d8                	mov    %ebx,%eax
  802152:	d3 e0                	shl    %cl,%eax
  802154:	89 c2                	mov    %eax,%edx
  802156:	8b 44 24 08          	mov    0x8(%esp),%eax
  80215a:	d3 e0                	shl    %cl,%eax
  80215c:	89 44 24 04          	mov    %eax,0x4(%esp)
  802160:	8b 44 24 08          	mov    0x8(%esp),%eax
  802164:	89 f1                	mov    %esi,%ecx
  802166:	d3 e8                	shr    %cl,%eax
  802168:	09 d0                	or     %edx,%eax
  80216a:	d3 eb                	shr    %cl,%ebx
  80216c:	89 da                	mov    %ebx,%edx
  80216e:	f7 f7                	div    %edi
  802170:	89 d3                	mov    %edx,%ebx
  802172:	f7 24 24             	mull   (%esp)
  802175:	89 c6                	mov    %eax,%esi
  802177:	89 d1                	mov    %edx,%ecx
  802179:	39 d3                	cmp    %edx,%ebx
  80217b:	0f 82 87 00 00 00    	jb     802208 <__umoddi3+0x134>
  802181:	0f 84 91 00 00 00    	je     802218 <__umoddi3+0x144>
  802187:	8b 54 24 04          	mov    0x4(%esp),%edx
  80218b:	29 f2                	sub    %esi,%edx
  80218d:	19 cb                	sbb    %ecx,%ebx
  80218f:	89 d8                	mov    %ebx,%eax
  802191:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802195:	d3 e0                	shl    %cl,%eax
  802197:	89 e9                	mov    %ebp,%ecx
  802199:	d3 ea                	shr    %cl,%edx
  80219b:	09 d0                	or     %edx,%eax
  80219d:	89 e9                	mov    %ebp,%ecx
  80219f:	d3 eb                	shr    %cl,%ebx
  8021a1:	89 da                	mov    %ebx,%edx
  8021a3:	83 c4 1c             	add    $0x1c,%esp
  8021a6:	5b                   	pop    %ebx
  8021a7:	5e                   	pop    %esi
  8021a8:	5f                   	pop    %edi
  8021a9:	5d                   	pop    %ebp
  8021aa:	c3                   	ret    
  8021ab:	90                   	nop
  8021ac:	89 fd                	mov    %edi,%ebp
  8021ae:	85 ff                	test   %edi,%edi
  8021b0:	75 0b                	jne    8021bd <__umoddi3+0xe9>
  8021b2:	b8 01 00 00 00       	mov    $0x1,%eax
  8021b7:	31 d2                	xor    %edx,%edx
  8021b9:	f7 f7                	div    %edi
  8021bb:	89 c5                	mov    %eax,%ebp
  8021bd:	89 f0                	mov    %esi,%eax
  8021bf:	31 d2                	xor    %edx,%edx
  8021c1:	f7 f5                	div    %ebp
  8021c3:	89 c8                	mov    %ecx,%eax
  8021c5:	f7 f5                	div    %ebp
  8021c7:	89 d0                	mov    %edx,%eax
  8021c9:	e9 44 ff ff ff       	jmp    802112 <__umoddi3+0x3e>
  8021ce:	66 90                	xchg   %ax,%ax
  8021d0:	89 c8                	mov    %ecx,%eax
  8021d2:	89 f2                	mov    %esi,%edx
  8021d4:	83 c4 1c             	add    $0x1c,%esp
  8021d7:	5b                   	pop    %ebx
  8021d8:	5e                   	pop    %esi
  8021d9:	5f                   	pop    %edi
  8021da:	5d                   	pop    %ebp
  8021db:	c3                   	ret    
  8021dc:	3b 04 24             	cmp    (%esp),%eax
  8021df:	72 06                	jb     8021e7 <__umoddi3+0x113>
  8021e1:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8021e5:	77 0f                	ja     8021f6 <__umoddi3+0x122>
  8021e7:	89 f2                	mov    %esi,%edx
  8021e9:	29 f9                	sub    %edi,%ecx
  8021eb:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8021ef:	89 14 24             	mov    %edx,(%esp)
  8021f2:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8021f6:	8b 44 24 04          	mov    0x4(%esp),%eax
  8021fa:	8b 14 24             	mov    (%esp),%edx
  8021fd:	83 c4 1c             	add    $0x1c,%esp
  802200:	5b                   	pop    %ebx
  802201:	5e                   	pop    %esi
  802202:	5f                   	pop    %edi
  802203:	5d                   	pop    %ebp
  802204:	c3                   	ret    
  802205:	8d 76 00             	lea    0x0(%esi),%esi
  802208:	2b 04 24             	sub    (%esp),%eax
  80220b:	19 fa                	sbb    %edi,%edx
  80220d:	89 d1                	mov    %edx,%ecx
  80220f:	89 c6                	mov    %eax,%esi
  802211:	e9 71 ff ff ff       	jmp    802187 <__umoddi3+0xb3>
  802216:	66 90                	xchg   %ax,%ax
  802218:	39 44 24 04          	cmp    %eax,0x4(%esp)
  80221c:	72 ea                	jb     802208 <__umoddi3+0x134>
  80221e:	89 d9                	mov    %ebx,%ecx
  802220:	e9 62 ff ff ff       	jmp    802187 <__umoddi3+0xb3>
