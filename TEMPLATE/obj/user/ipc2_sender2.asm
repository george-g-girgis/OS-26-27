
obj/user/ipc2_sender2:     file format elf32-i386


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
  800031:	e8 d2 01 00 00       	call   800208 <libmain>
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
  80003e:	81 ec 3c 01 00 00    	sub    $0x13c,%esp
	printStats = 0;
  800044:	c7 05 00 30 80 00 00 	movl   $0x0,0x803000
  80004b:	00 00 00 
	int ret, expected;
	struct Message msg;

	//Env ID
	int envID = myEnv->env_id;
  80004e:	a1 20 30 80 00       	mov    0x803020,%eax
  800053:	8b 00                	mov    (%eax),%eax
  800055:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	char myID[NAMELEN];
	ltostr(envID, myID);
  800058:	83 ec 08             	sub    $0x8,%esp
  80005b:	8d 85 05 ff ff ff    	lea    -0xfb(%ebp),%eax
  800061:	50                   	push   %eax
  800062:	ff 75 e4             	pushl  -0x1c(%ebp)
  800065:	e8 16 13 00 00       	call   801380 <ltostr>
  80006a:	83 c4 10             	add    $0x10,%esp

	//Connect to ALL mailboxes from the parent
	int handleMBforAck = ipc_connect(myEnv->env_parent_id, "MBforAck", MB_RECEIVER);
  80006d:	a1 20 30 80 00       	mov    0x803020,%eax
  800072:	8b 40 04             	mov    0x4(%eax),%eax
  800075:	83 ec 04             	sub    $0x4,%esp
  800078:	6a 03                	push   $0x3
  80007a:	68 20 23 80 00       	push   $0x802320
  80007f:	50                   	push   %eax
  800080:	e8 70 1e 00 00       	call   801ef5 <ipc_connect>
  800085:	83 c4 10             	add    $0x10,%esp
  800088:	89 45 e0             	mov    %eax,-0x20(%ebp)
	if (handleMBforAck < 0) panic ("Failed to connect to MBforAck. ret = %d",handleMBforAck) ;
  80008b:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80008f:	79 14                	jns    8000a5 <_main+0x6d>
  800091:	ff 75 e0             	pushl  -0x20(%ebp)
  800094:	68 2c 23 80 00       	push   $0x80232c
  800099:	6a 18                	push   $0x18
  80009b:	68 54 23 80 00       	push   $0x802354
  8000a0:	e8 df 03 00 00       	call   800484 <_panic>
	int handleMB1 = ipc_connect(myEnv->env_parent_id, "MB1", MB_SENDER);
  8000a5:	a1 20 30 80 00       	mov    0x803020,%eax
  8000aa:	8b 40 04             	mov    0x4(%eax),%eax
  8000ad:	83 ec 04             	sub    $0x4,%esp
  8000b0:	6a 02                	push   $0x2
  8000b2:	68 68 23 80 00       	push   $0x802368
  8000b7:	50                   	push   %eax
  8000b8:	e8 38 1e 00 00       	call   801ef5 <ipc_connect>
  8000bd:	83 c4 10             	add    $0x10,%esp
  8000c0:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (handleMB1 < 0) panic ("Failed to connect to MB1. ret = %d",handleMB1) ;
  8000c3:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8000c7:	79 14                	jns    8000dd <_main+0xa5>
  8000c9:	ff 75 dc             	pushl  -0x24(%ebp)
  8000cc:	68 6c 23 80 00       	push   $0x80236c
  8000d1:	6a 1a                	push   $0x1a
  8000d3:	68 54 23 80 00       	push   $0x802354
  8000d8:	e8 a7 03 00 00       	call   800484 <_panic>
	int handleMB2 = ipc_connect(myEnv->env_parent_id, "MB2", MB_SENDER);
  8000dd:	a1 20 30 80 00       	mov    0x803020,%eax
  8000e2:	8b 40 04             	mov    0x4(%eax),%eax
  8000e5:	83 ec 04             	sub    $0x4,%esp
  8000e8:	6a 02                	push   $0x2
  8000ea:	68 8f 23 80 00       	push   $0x80238f
  8000ef:	50                   	push   %eax
  8000f0:	e8 00 1e 00 00       	call   801ef5 <ipc_connect>
  8000f5:	83 c4 10             	add    $0x10,%esp
  8000f8:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if (handleMB2 < 0) panic ("Failed to connect to MB2. ret = %d",handleMB2) ;
  8000fb:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  8000ff:	79 14                	jns    800115 <_main+0xdd>
  800101:	ff 75 d8             	pushl  -0x28(%ebp)
  800104:	68 94 23 80 00       	push   $0x802394
  800109:	6a 1c                	push   $0x1c
  80010b:	68 54 23 80 00       	push   $0x802354
  800110:	e8 6f 03 00 00       	call   800484 <_panic>

	//Acknowledge the master
	inctst();
  800115:	e8 0c 19 00 00       	call   801a26 <inctst>

	//Wait for a ack signal from the master
	char ackCmd[NAMELEN] = "__IsProcStopped__";
  80011a:	8d 85 c5 fe ff ff    	lea    -0x13b(%ebp),%eax
  800120:	bb b7 23 80 00       	mov    $0x8023b7,%ebx
  800125:	ba 12 00 00 00       	mov    $0x12,%edx
  80012a:	89 c7                	mov    %eax,%edi
  80012c:	89 de                	mov    %ebx,%esi
  80012e:	89 d1                	mov    %edx,%ecx
  800130:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800132:	8d 95 d7 fe ff ff    	lea    -0x129(%ebp),%edx
  800138:	b9 2e 00 00 00       	mov    $0x2e,%ecx
  80013d:	b0 00                	mov    $0x0,%al
  80013f:	89 d7                	mov    %edx,%edi
  800141:	f3 aa                	rep stos %al,%es:(%edi)
	int response = 0;
  800143:	c7 85 c0 fe ff ff 00 	movl   $0x0,-0x140(%ebp)
  80014a:	00 00 00 
	while (!response)
  80014d:	eb 29                	jmp    800178 <_main+0x140>
	{
		sys_utilities(ackCmd, (uint32)&response);
  80014f:	8d 85 c0 fe ff ff    	lea    -0x140(%ebp),%eax
  800155:	83 ec 08             	sub    $0x8,%esp
  800158:	50                   	push   %eax
  800159:	8d 85 c5 fe ff ff    	lea    -0x13b(%ebp),%eax
  80015f:	50                   	push   %eax
  800160:	e8 b9 19 00 00       	call   801b1e <sys_utilities>
  800165:	83 c4 10             	add    $0x10,%esp
		env_sleep(500);
  800168:	83 ec 0c             	sub    $0xc,%esp
  80016b:	68 f4 01 00 00       	push   $0x1f4
  800170:	e8 35 1a 00 00       	call   801baa <env_sleep>
  800175:	83 c4 10             	add    $0x10,%esp
	inctst();

	//Wait for a ack signal from the master
	char ackCmd[NAMELEN] = "__IsProcStopped__";
	int response = 0;
	while (!response)
  800178:	8b 85 c0 fe ff ff    	mov    -0x140(%ebp),%eax
  80017e:	85 c0                	test   %eax,%eax
  800180:	74 cd                	je     80014f <_main+0x117>
//		if (ret < 0) panic("Failed to receive a NULL message from the local mailbox");
//		if (msg.type != MSG_NULL) panic("Unexpected message! expected NULL msg from the parent");
//	}

	//Broadcast the envID to all registered receivers
	msg.type = MSG_DATA;
  800182:	c6 85 4d ff ff ff 01 	movb   $0x1,-0xb3(%ebp)
	msg.senderID = envID;
  800189:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80018c:	89 85 45 ff ff ff    	mov    %eax,-0xbb(%ebp)
	msg.receiverID = UINT_MAX;
  800192:	c7 85 49 ff ff ff ff 	movl   $0xffffffff,-0xb7(%ebp)
  800199:	ff ff ff 
	msg.length = strlen(myID);
  80019c:	83 ec 0c             	sub    $0xc,%esp
  80019f:	8d 85 05 ff ff ff    	lea    -0xfb(%ebp),%eax
  8001a5:	50                   	push   %eax
  8001a6:	e8 80 0c 00 00       	call   800e2b <strlen>
  8001ab:	83 c4 10             	add    $0x10,%esp
  8001ae:	66 89 45 ce          	mov    %ax,-0x32(%ebp)
	strcpy((char*)msg.data, myID);
  8001b2:	83 ec 08             	sub    $0x8,%esp
  8001b5:	8d 85 05 ff ff ff    	lea    -0xfb(%ebp),%eax
  8001bb:	50                   	push   %eax
  8001bc:	8d 85 45 ff ff ff    	lea    -0xbb(%ebp),%eax
  8001c2:	83 c0 09             	add    $0x9,%eax
  8001c5:	50                   	push   %eax
  8001c6:	e8 af 0c 00 00       	call   800e7a <strcpy>
  8001cb:	83 c4 10             	add    $0x10,%esp
	{
		ipc_broadcast(handleMB1, &msg);
  8001ce:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8001d1:	83 ec 08             	sub    $0x8,%esp
  8001d4:	8d 95 45 ff ff ff    	lea    -0xbb(%ebp),%edx
  8001da:	52                   	push   %edx
  8001db:	50                   	push   %eax
  8001dc:	e8 0d 1c 00 00       	call   801dee <ipc_broadcast>
  8001e1:	83 c4 10             	add    $0x10,%esp
		ipc_broadcast(handleMB2, &msg);
  8001e4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001e7:	83 ec 08             	sub    $0x8,%esp
  8001ea:	8d 95 45 ff ff ff    	lea    -0xbb(%ebp),%edx
  8001f0:	52                   	push   %edx
  8001f1:	50                   	push   %eax
  8001f2:	e8 f7 1b 00 00       	call   801dee <ipc_broadcast>
  8001f7:	83 c4 10             	add    $0x10,%esp
	}

	//Acknowledge the master again
	inctst();
  8001fa:	e8 27 18 00 00       	call   801a26 <inctst>
}
  8001ff:	90                   	nop
  800200:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800203:	5b                   	pop    %ebx
  800204:	5e                   	pop    %esi
  800205:	5f                   	pop    %edi
  800206:	5d                   	pop    %ebp
  800207:	c3                   	ret    

00800208 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800208:	55                   	push   %ebp
  800209:	89 e5                	mov    %esp,%ebp
  80020b:	57                   	push   %edi
  80020c:	56                   	push   %esi
  80020d:	53                   	push   %ebx
  80020e:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800214:	e8 05 17 00 00       	call   80191e <sys_getenvindex>
  800219:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80021c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80021f:	89 d0                	mov    %edx,%eax
  800221:	c1 e0 03             	shl    $0x3,%eax
  800224:	01 d0                	add    %edx,%eax
  800226:	c1 e0 05             	shl    $0x5,%eax
  800229:	01 d0                	add    %edx,%eax
  80022b:	c1 e0 04             	shl    $0x4,%eax
  80022e:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800233:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800238:	a1 20 30 80 00       	mov    0x803020,%eax
  80023d:	8a 40 10             	mov    0x10(%eax),%al
  800240:	84 c0                	test   %al,%al
  800242:	74 0d                	je     800251 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800244:	a1 20 30 80 00       	mov    0x803020,%eax
  800249:	83 c0 10             	add    $0x10,%eax
  80024c:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800251:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800255:	7e 0a                	jle    800261 <libmain+0x59>
		binaryname = argv[0];
  800257:	8b 45 0c             	mov    0xc(%ebp),%eax
  80025a:	8b 00                	mov    (%eax),%eax
  80025c:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  800261:	83 ec 08             	sub    $0x8,%esp
  800264:	ff 75 0c             	pushl  0xc(%ebp)
  800267:	ff 75 08             	pushl  0x8(%ebp)
  80026a:	e8 c9 fd ff ff       	call   800038 <_main>
  80026f:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800272:	a1 00 30 80 00       	mov    0x803000,%eax
  800277:	85 c0                	test   %eax,%eax
  800279:	0f 84 d3 01 00 00    	je     800452 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80027f:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800285:	bb 73 25 80 00       	mov    $0x802573,%ebx
  80028a:	ba 0e 00 00 00       	mov    $0xe,%edx
  80028f:	89 c7                	mov    %eax,%edi
  800291:	89 de                	mov    %ebx,%esi
  800293:	89 d1                	mov    %edx,%ecx
  800295:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800297:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80029d:	b9 56 00 00 00       	mov    $0x56,%ecx
  8002a2:	b0 00                	mov    $0x0,%al
  8002a4:	89 d7                	mov    %edx,%edi
  8002a6:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8002a8:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8002af:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8002b2:	83 ec 08             	sub    $0x8,%esp
  8002b5:	50                   	push   %eax
  8002b6:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8002bc:	50                   	push   %eax
  8002bd:	e8 5c 18 00 00       	call   801b1e <sys_utilities>
  8002c2:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8002c5:	e8 dc 13 00 00       	call   8016a6 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8002ca:	83 ec 0c             	sub    $0xc,%esp
  8002cd:	68 10 24 80 00       	push   $0x802410
  8002d2:	e8 7b 04 00 00       	call   800752 <cprintf>
  8002d7:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8002da:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8002dd:	85 c0                	test   %eax,%eax
  8002df:	74 58                	je     800339 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8002e1:	e8 56 18 00 00       	call   801b3c <sys_get_optimal_num_faults>
  8002e6:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8002e9:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8002ef:	bb d7 25 80 00       	mov    $0x8025d7,%ebx
  8002f4:	ba 11 00 00 00       	mov    $0x11,%edx
  8002f9:	89 c7                	mov    %eax,%edi
  8002fb:	89 de                	mov    %ebx,%esi
  8002fd:	89 d1                	mov    %edx,%ecx
  8002ff:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800301:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800304:	b9 53 00 00 00       	mov    $0x53,%ecx
  800309:	b0 00                	mov    $0x0,%al
  80030b:	89 d7                	mov    %edx,%edi
  80030d:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80030f:	83 ec 08             	sub    $0x8,%esp
  800312:	ff 75 dc             	pushl  -0x24(%ebp)
  800315:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80031b:	50                   	push   %eax
  80031c:	e8 fd 17 00 00       	call   801b1e <sys_utilities>
  800321:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800324:	83 ec 08             	sub    $0x8,%esp
  800327:	ff 75 dc             	pushl  -0x24(%ebp)
  80032a:	68 38 24 80 00       	push   $0x802438
  80032f:	e8 1e 04 00 00       	call   800752 <cprintf>
  800334:	83 c4 10             	add    $0x10,%esp
  800337:	eb 59                	jmp    800392 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800339:	a1 20 30 80 00       	mov    0x803020,%eax
  80033e:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800344:	a1 20 30 80 00       	mov    0x803020,%eax
  800349:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80034f:	83 ec 04             	sub    $0x4,%esp
  800352:	52                   	push   %edx
  800353:	50                   	push   %eax
  800354:	68 5c 24 80 00       	push   $0x80245c
  800359:	e8 f4 03 00 00       	call   800752 <cprintf>
  80035e:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800361:	a1 20 30 80 00       	mov    0x803020,%eax
  800366:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  80036c:	a1 20 30 80 00       	mov    0x803020,%eax
  800371:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800377:	a1 20 30 80 00       	mov    0x803020,%eax
  80037c:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800382:	51                   	push   %ecx
  800383:	52                   	push   %edx
  800384:	50                   	push   %eax
  800385:	68 88 24 80 00       	push   $0x802488
  80038a:	e8 c3 03 00 00       	call   800752 <cprintf>
  80038f:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800392:	a1 20 30 80 00       	mov    0x803020,%eax
  800397:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  80039d:	83 ec 08             	sub    $0x8,%esp
  8003a0:	50                   	push   %eax
  8003a1:	68 e5 24 80 00       	push   $0x8024e5
  8003a6:	e8 a7 03 00 00       	call   800752 <cprintf>
  8003ab:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8003ae:	83 ec 0c             	sub    $0xc,%esp
  8003b1:	68 fe 24 80 00       	push   $0x8024fe
  8003b6:	e8 97 03 00 00       	call   800752 <cprintf>
  8003bb:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8003be:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8003c5:	eb 28                	jmp    8003ef <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8003c7:	a1 20 30 80 00       	mov    0x803020,%eax
  8003cc:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8003cf:	81 c2 74 04 00 00    	add    $0x474,%edx
  8003d5:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8003d8:	83 ec 04             	sub    $0x4,%esp
  8003db:	50                   	push   %eax
  8003dc:	ff 75 e4             	pushl  -0x1c(%ebp)
  8003df:	68 1a 25 80 00       	push   $0x80251a
  8003e4:	e8 69 03 00 00       	call   800752 <cprintf>
  8003e9:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8003ec:	ff 45 e4             	incl   -0x1c(%ebp)
  8003ef:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8003f3:	7e d2                	jle    8003c7 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8003f5:	83 ec 0c             	sub    $0xc,%esp
  8003f8:	68 29 25 80 00       	push   $0x802529
  8003fd:	e8 50 03 00 00       	call   800752 <cprintf>
  800402:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800405:	a1 20 30 80 00       	mov    0x803020,%eax
  80040a:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800410:	83 ec 08             	sub    $0x8,%esp
  800413:	50                   	push   %eax
  800414:	68 30 25 80 00       	push   $0x802530
  800419:	e8 34 03 00 00       	call   800752 <cprintf>
  80041e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800421:	a1 20 30 80 00       	mov    0x803020,%eax
  800426:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  80042c:	83 ec 08             	sub    $0x8,%esp
  80042f:	50                   	push   %eax
  800430:	68 50 25 80 00       	push   $0x802550
  800435:	e8 18 03 00 00       	call   800752 <cprintf>
  80043a:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80043d:	83 ec 0c             	sub    $0xc,%esp
  800440:	68 10 24 80 00       	push   $0x802410
  800445:	e8 08 03 00 00       	call   800752 <cprintf>
  80044a:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80044d:	e8 6e 12 00 00       	call   8016c0 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800452:	e8 1f 00 00 00       	call   800476 <exit>
}
  800457:	90                   	nop
  800458:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80045b:	5b                   	pop    %ebx
  80045c:	5e                   	pop    %esi
  80045d:	5f                   	pop    %edi
  80045e:	5d                   	pop    %ebp
  80045f:	c3                   	ret    

00800460 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800460:	55                   	push   %ebp
  800461:	89 e5                	mov    %esp,%ebp
  800463:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800466:	83 ec 0c             	sub    $0xc,%esp
  800469:	6a 00                	push   $0x0
  80046b:	e8 7a 14 00 00       	call   8018ea <sys_destroy_env>
  800470:	83 c4 10             	add    $0x10,%esp
}
  800473:	90                   	nop
  800474:	c9                   	leave  
  800475:	c3                   	ret    

00800476 <exit>:

void
exit(void)
{
  800476:	55                   	push   %ebp
  800477:	89 e5                	mov    %esp,%ebp
  800479:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80047c:	e8 cf 14 00 00       	call   801950 <sys_exit_env>
}
  800481:	90                   	nop
  800482:	c9                   	leave  
  800483:	c3                   	ret    

00800484 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800484:	55                   	push   %ebp
  800485:	89 e5                	mov    %esp,%ebp
  800487:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80048a:	8d 45 10             	lea    0x10(%ebp),%eax
  80048d:	83 c0 04             	add    $0x4,%eax
  800490:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800493:	a1 28 31 80 00       	mov    0x803128,%eax
  800498:	85 c0                	test   %eax,%eax
  80049a:	74 16                	je     8004b2 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80049c:	a1 28 31 80 00       	mov    0x803128,%eax
  8004a1:	83 ec 08             	sub    $0x8,%esp
  8004a4:	50                   	push   %eax
  8004a5:	68 3c 26 80 00       	push   $0x80263c
  8004aa:	e8 a3 02 00 00       	call   800752 <cprintf>
  8004af:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8004b2:	a1 04 30 80 00       	mov    0x803004,%eax
  8004b7:	83 ec 0c             	sub    $0xc,%esp
  8004ba:	ff 75 0c             	pushl  0xc(%ebp)
  8004bd:	ff 75 08             	pushl  0x8(%ebp)
  8004c0:	50                   	push   %eax
  8004c1:	68 44 26 80 00       	push   $0x802644
  8004c6:	6a 74                	push   $0x74
  8004c8:	e8 b2 02 00 00       	call   80077f <cprintf_colored>
  8004cd:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8004d0:	8b 45 10             	mov    0x10(%ebp),%eax
  8004d3:	83 ec 08             	sub    $0x8,%esp
  8004d6:	ff 75 f4             	pushl  -0xc(%ebp)
  8004d9:	50                   	push   %eax
  8004da:	e8 04 02 00 00       	call   8006e3 <vcprintf>
  8004df:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8004e2:	83 ec 08             	sub    $0x8,%esp
  8004e5:	6a 00                	push   $0x0
  8004e7:	68 6c 26 80 00       	push   $0x80266c
  8004ec:	e8 f2 01 00 00       	call   8006e3 <vcprintf>
  8004f1:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8004f4:	e8 7d ff ff ff       	call   800476 <exit>

	// should not return here
	while (1) ;
  8004f9:	eb fe                	jmp    8004f9 <_panic+0x75>

008004fb <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8004fb:	55                   	push   %ebp
  8004fc:	89 e5                	mov    %esp,%ebp
  8004fe:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800501:	a1 20 30 80 00       	mov    0x803020,%eax
  800506:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80050c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80050f:	39 c2                	cmp    %eax,%edx
  800511:	74 14                	je     800527 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800513:	83 ec 04             	sub    $0x4,%esp
  800516:	68 70 26 80 00       	push   $0x802670
  80051b:	6a 26                	push   $0x26
  80051d:	68 bc 26 80 00       	push   $0x8026bc
  800522:	e8 5d ff ff ff       	call   800484 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800527:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80052e:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800535:	e9 c5 00 00 00       	jmp    8005ff <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80053a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80053d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800544:	8b 45 08             	mov    0x8(%ebp),%eax
  800547:	01 d0                	add    %edx,%eax
  800549:	8b 00                	mov    (%eax),%eax
  80054b:	85 c0                	test   %eax,%eax
  80054d:	75 08                	jne    800557 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80054f:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800552:	e9 a5 00 00 00       	jmp    8005fc <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800557:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80055e:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800565:	eb 69                	jmp    8005d0 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800567:	a1 20 30 80 00       	mov    0x803020,%eax
  80056c:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800572:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800575:	89 d0                	mov    %edx,%eax
  800577:	01 c0                	add    %eax,%eax
  800579:	01 d0                	add    %edx,%eax
  80057b:	c1 e0 03             	shl    $0x3,%eax
  80057e:	01 c8                	add    %ecx,%eax
  800580:	8a 40 04             	mov    0x4(%eax),%al
  800583:	84 c0                	test   %al,%al
  800585:	75 46                	jne    8005cd <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800587:	a1 20 30 80 00       	mov    0x803020,%eax
  80058c:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800592:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800595:	89 d0                	mov    %edx,%eax
  800597:	01 c0                	add    %eax,%eax
  800599:	01 d0                	add    %edx,%eax
  80059b:	c1 e0 03             	shl    $0x3,%eax
  80059e:	01 c8                	add    %ecx,%eax
  8005a0:	8b 00                	mov    (%eax),%eax
  8005a2:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8005a5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8005a8:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8005ad:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8005af:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005b2:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8005b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8005bc:	01 c8                	add    %ecx,%eax
  8005be:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8005c0:	39 c2                	cmp    %eax,%edx
  8005c2:	75 09                	jne    8005cd <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8005c4:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8005cb:	eb 15                	jmp    8005e2 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005cd:	ff 45 e8             	incl   -0x18(%ebp)
  8005d0:	a1 20 30 80 00       	mov    0x803020,%eax
  8005d5:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8005db:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005de:	39 c2                	cmp    %eax,%edx
  8005e0:	77 85                	ja     800567 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8005e2:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8005e6:	75 14                	jne    8005fc <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8005e8:	83 ec 04             	sub    $0x4,%esp
  8005eb:	68 c8 26 80 00       	push   $0x8026c8
  8005f0:	6a 3a                	push   $0x3a
  8005f2:	68 bc 26 80 00       	push   $0x8026bc
  8005f7:	e8 88 fe ff ff       	call   800484 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8005fc:	ff 45 f0             	incl   -0x10(%ebp)
  8005ff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800602:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800605:	0f 8c 2f ff ff ff    	jl     80053a <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80060b:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800612:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800619:	eb 26                	jmp    800641 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80061b:	a1 20 30 80 00       	mov    0x803020,%eax
  800620:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800626:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800629:	89 d0                	mov    %edx,%eax
  80062b:	01 c0                	add    %eax,%eax
  80062d:	01 d0                	add    %edx,%eax
  80062f:	c1 e0 03             	shl    $0x3,%eax
  800632:	01 c8                	add    %ecx,%eax
  800634:	8a 40 04             	mov    0x4(%eax),%al
  800637:	3c 01                	cmp    $0x1,%al
  800639:	75 03                	jne    80063e <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80063b:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80063e:	ff 45 e0             	incl   -0x20(%ebp)
  800641:	a1 20 30 80 00       	mov    0x803020,%eax
  800646:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80064c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80064f:	39 c2                	cmp    %eax,%edx
  800651:	77 c8                	ja     80061b <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800653:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800656:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800659:	74 14                	je     80066f <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80065b:	83 ec 04             	sub    $0x4,%esp
  80065e:	68 1c 27 80 00       	push   $0x80271c
  800663:	6a 44                	push   $0x44
  800665:	68 bc 26 80 00       	push   $0x8026bc
  80066a:	e8 15 fe ff ff       	call   800484 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  80066f:	90                   	nop
  800670:	c9                   	leave  
  800671:	c3                   	ret    

00800672 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800672:	55                   	push   %ebp
  800673:	89 e5                	mov    %esp,%ebp
  800675:	53                   	push   %ebx
  800676:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800679:	8b 45 0c             	mov    0xc(%ebp),%eax
  80067c:	8b 00                	mov    (%eax),%eax
  80067e:	8d 48 01             	lea    0x1(%eax),%ecx
  800681:	8b 55 0c             	mov    0xc(%ebp),%edx
  800684:	89 0a                	mov    %ecx,(%edx)
  800686:	8b 55 08             	mov    0x8(%ebp),%edx
  800689:	88 d1                	mov    %dl,%cl
  80068b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80068e:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800692:	8b 45 0c             	mov    0xc(%ebp),%eax
  800695:	8b 00                	mov    (%eax),%eax
  800697:	3d ff 00 00 00       	cmp    $0xff,%eax
  80069c:	75 30                	jne    8006ce <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  80069e:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  8006a4:	a0 40 30 80 00       	mov    0x803040,%al
  8006a9:	0f b6 c0             	movzbl %al,%eax
  8006ac:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8006af:	8b 09                	mov    (%ecx),%ecx
  8006b1:	89 cb                	mov    %ecx,%ebx
  8006b3:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8006b6:	83 c1 08             	add    $0x8,%ecx
  8006b9:	52                   	push   %edx
  8006ba:	50                   	push   %eax
  8006bb:	53                   	push   %ebx
  8006bc:	51                   	push   %ecx
  8006bd:	e8 a0 0f 00 00       	call   801662 <sys_cputs>
  8006c2:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8006c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006c8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8006ce:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006d1:	8b 40 04             	mov    0x4(%eax),%eax
  8006d4:	8d 50 01             	lea    0x1(%eax),%edx
  8006d7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006da:	89 50 04             	mov    %edx,0x4(%eax)
}
  8006dd:	90                   	nop
  8006de:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8006e1:	c9                   	leave  
  8006e2:	c3                   	ret    

008006e3 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8006e3:	55                   	push   %ebp
  8006e4:	89 e5                	mov    %esp,%ebp
  8006e6:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8006ec:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8006f3:	00 00 00 
	b.cnt = 0;
  8006f6:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8006fd:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800700:	ff 75 0c             	pushl  0xc(%ebp)
  800703:	ff 75 08             	pushl  0x8(%ebp)
  800706:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80070c:	50                   	push   %eax
  80070d:	68 72 06 80 00       	push   $0x800672
  800712:	e8 5a 02 00 00       	call   800971 <vprintfmt>
  800717:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80071a:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  800720:	a0 40 30 80 00       	mov    0x803040,%al
  800725:	0f b6 c0             	movzbl %al,%eax
  800728:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  80072e:	52                   	push   %edx
  80072f:	50                   	push   %eax
  800730:	51                   	push   %ecx
  800731:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800737:	83 c0 08             	add    $0x8,%eax
  80073a:	50                   	push   %eax
  80073b:	e8 22 0f 00 00       	call   801662 <sys_cputs>
  800740:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800743:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  80074a:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800750:	c9                   	leave  
  800751:	c3                   	ret    

00800752 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800752:	55                   	push   %ebp
  800753:	89 e5                	mov    %esp,%ebp
  800755:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800758:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  80075f:	8d 45 0c             	lea    0xc(%ebp),%eax
  800762:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800765:	8b 45 08             	mov    0x8(%ebp),%eax
  800768:	83 ec 08             	sub    $0x8,%esp
  80076b:	ff 75 f4             	pushl  -0xc(%ebp)
  80076e:	50                   	push   %eax
  80076f:	e8 6f ff ff ff       	call   8006e3 <vcprintf>
  800774:	83 c4 10             	add    $0x10,%esp
  800777:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80077a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80077d:	c9                   	leave  
  80077e:	c3                   	ret    

0080077f <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  80077f:	55                   	push   %ebp
  800780:	89 e5                	mov    %esp,%ebp
  800782:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800785:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  80078c:	8b 45 08             	mov    0x8(%ebp),%eax
  80078f:	c1 e0 08             	shl    $0x8,%eax
  800792:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  800797:	8d 45 0c             	lea    0xc(%ebp),%eax
  80079a:	83 c0 04             	add    $0x4,%eax
  80079d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8007a0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007a3:	83 ec 08             	sub    $0x8,%esp
  8007a6:	ff 75 f4             	pushl  -0xc(%ebp)
  8007a9:	50                   	push   %eax
  8007aa:	e8 34 ff ff ff       	call   8006e3 <vcprintf>
  8007af:	83 c4 10             	add    $0x10,%esp
  8007b2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8007b5:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  8007bc:	07 00 00 

	return cnt;
  8007bf:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8007c2:	c9                   	leave  
  8007c3:	c3                   	ret    

008007c4 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8007c4:	55                   	push   %ebp
  8007c5:	89 e5                	mov    %esp,%ebp
  8007c7:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8007ca:	e8 d7 0e 00 00       	call   8016a6 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8007cf:	8d 45 0c             	lea    0xc(%ebp),%eax
  8007d2:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8007d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d8:	83 ec 08             	sub    $0x8,%esp
  8007db:	ff 75 f4             	pushl  -0xc(%ebp)
  8007de:	50                   	push   %eax
  8007df:	e8 ff fe ff ff       	call   8006e3 <vcprintf>
  8007e4:	83 c4 10             	add    $0x10,%esp
  8007e7:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8007ea:	e8 d1 0e 00 00       	call   8016c0 <sys_unlock_cons>
	return cnt;
  8007ef:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8007f2:	c9                   	leave  
  8007f3:	c3                   	ret    

008007f4 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8007f4:	55                   	push   %ebp
  8007f5:	89 e5                	mov    %esp,%ebp
  8007f7:	53                   	push   %ebx
  8007f8:	83 ec 14             	sub    $0x14,%esp
  8007fb:	8b 45 10             	mov    0x10(%ebp),%eax
  8007fe:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800801:	8b 45 14             	mov    0x14(%ebp),%eax
  800804:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800807:	8b 45 18             	mov    0x18(%ebp),%eax
  80080a:	ba 00 00 00 00       	mov    $0x0,%edx
  80080f:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800812:	77 55                	ja     800869 <printnum+0x75>
  800814:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800817:	72 05                	jb     80081e <printnum+0x2a>
  800819:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80081c:	77 4b                	ja     800869 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80081e:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800821:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800824:	8b 45 18             	mov    0x18(%ebp),%eax
  800827:	ba 00 00 00 00       	mov    $0x0,%edx
  80082c:	52                   	push   %edx
  80082d:	50                   	push   %eax
  80082e:	ff 75 f4             	pushl  -0xc(%ebp)
  800831:	ff 75 f0             	pushl  -0x10(%ebp)
  800834:	e8 6b 18 00 00       	call   8020a4 <__udivdi3>
  800839:	83 c4 10             	add    $0x10,%esp
  80083c:	83 ec 04             	sub    $0x4,%esp
  80083f:	ff 75 20             	pushl  0x20(%ebp)
  800842:	53                   	push   %ebx
  800843:	ff 75 18             	pushl  0x18(%ebp)
  800846:	52                   	push   %edx
  800847:	50                   	push   %eax
  800848:	ff 75 0c             	pushl  0xc(%ebp)
  80084b:	ff 75 08             	pushl  0x8(%ebp)
  80084e:	e8 a1 ff ff ff       	call   8007f4 <printnum>
  800853:	83 c4 20             	add    $0x20,%esp
  800856:	eb 1a                	jmp    800872 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800858:	83 ec 08             	sub    $0x8,%esp
  80085b:	ff 75 0c             	pushl  0xc(%ebp)
  80085e:	ff 75 20             	pushl  0x20(%ebp)
  800861:	8b 45 08             	mov    0x8(%ebp),%eax
  800864:	ff d0                	call   *%eax
  800866:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800869:	ff 4d 1c             	decl   0x1c(%ebp)
  80086c:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800870:	7f e6                	jg     800858 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800872:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800875:	bb 00 00 00 00       	mov    $0x0,%ebx
  80087a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80087d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800880:	53                   	push   %ebx
  800881:	51                   	push   %ecx
  800882:	52                   	push   %edx
  800883:	50                   	push   %eax
  800884:	e8 2b 19 00 00       	call   8021b4 <__umoddi3>
  800889:	83 c4 10             	add    $0x10,%esp
  80088c:	05 94 29 80 00       	add    $0x802994,%eax
  800891:	8a 00                	mov    (%eax),%al
  800893:	0f be c0             	movsbl %al,%eax
  800896:	83 ec 08             	sub    $0x8,%esp
  800899:	ff 75 0c             	pushl  0xc(%ebp)
  80089c:	50                   	push   %eax
  80089d:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a0:	ff d0                	call   *%eax
  8008a2:	83 c4 10             	add    $0x10,%esp
}
  8008a5:	90                   	nop
  8008a6:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8008a9:	c9                   	leave  
  8008aa:	c3                   	ret    

008008ab <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8008ab:	55                   	push   %ebp
  8008ac:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8008ae:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8008b2:	7e 1c                	jle    8008d0 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8008b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8008b7:	8b 00                	mov    (%eax),%eax
  8008b9:	8d 50 08             	lea    0x8(%eax),%edx
  8008bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8008bf:	89 10                	mov    %edx,(%eax)
  8008c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c4:	8b 00                	mov    (%eax),%eax
  8008c6:	83 e8 08             	sub    $0x8,%eax
  8008c9:	8b 50 04             	mov    0x4(%eax),%edx
  8008cc:	8b 00                	mov    (%eax),%eax
  8008ce:	eb 40                	jmp    800910 <getuint+0x65>
	else if (lflag)
  8008d0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8008d4:	74 1e                	je     8008f4 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8008d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8008d9:	8b 00                	mov    (%eax),%eax
  8008db:	8d 50 04             	lea    0x4(%eax),%edx
  8008de:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e1:	89 10                	mov    %edx,(%eax)
  8008e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e6:	8b 00                	mov    (%eax),%eax
  8008e8:	83 e8 04             	sub    $0x4,%eax
  8008eb:	8b 00                	mov    (%eax),%eax
  8008ed:	ba 00 00 00 00       	mov    $0x0,%edx
  8008f2:	eb 1c                	jmp    800910 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8008f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8008f7:	8b 00                	mov    (%eax),%eax
  8008f9:	8d 50 04             	lea    0x4(%eax),%edx
  8008fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ff:	89 10                	mov    %edx,(%eax)
  800901:	8b 45 08             	mov    0x8(%ebp),%eax
  800904:	8b 00                	mov    (%eax),%eax
  800906:	83 e8 04             	sub    $0x4,%eax
  800909:	8b 00                	mov    (%eax),%eax
  80090b:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800910:	5d                   	pop    %ebp
  800911:	c3                   	ret    

00800912 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800912:	55                   	push   %ebp
  800913:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800915:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800919:	7e 1c                	jle    800937 <getint+0x25>
		return va_arg(*ap, long long);
  80091b:	8b 45 08             	mov    0x8(%ebp),%eax
  80091e:	8b 00                	mov    (%eax),%eax
  800920:	8d 50 08             	lea    0x8(%eax),%edx
  800923:	8b 45 08             	mov    0x8(%ebp),%eax
  800926:	89 10                	mov    %edx,(%eax)
  800928:	8b 45 08             	mov    0x8(%ebp),%eax
  80092b:	8b 00                	mov    (%eax),%eax
  80092d:	83 e8 08             	sub    $0x8,%eax
  800930:	8b 50 04             	mov    0x4(%eax),%edx
  800933:	8b 00                	mov    (%eax),%eax
  800935:	eb 38                	jmp    80096f <getint+0x5d>
	else if (lflag)
  800937:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80093b:	74 1a                	je     800957 <getint+0x45>
		return va_arg(*ap, long);
  80093d:	8b 45 08             	mov    0x8(%ebp),%eax
  800940:	8b 00                	mov    (%eax),%eax
  800942:	8d 50 04             	lea    0x4(%eax),%edx
  800945:	8b 45 08             	mov    0x8(%ebp),%eax
  800948:	89 10                	mov    %edx,(%eax)
  80094a:	8b 45 08             	mov    0x8(%ebp),%eax
  80094d:	8b 00                	mov    (%eax),%eax
  80094f:	83 e8 04             	sub    $0x4,%eax
  800952:	8b 00                	mov    (%eax),%eax
  800954:	99                   	cltd   
  800955:	eb 18                	jmp    80096f <getint+0x5d>
	else
		return va_arg(*ap, int);
  800957:	8b 45 08             	mov    0x8(%ebp),%eax
  80095a:	8b 00                	mov    (%eax),%eax
  80095c:	8d 50 04             	lea    0x4(%eax),%edx
  80095f:	8b 45 08             	mov    0x8(%ebp),%eax
  800962:	89 10                	mov    %edx,(%eax)
  800964:	8b 45 08             	mov    0x8(%ebp),%eax
  800967:	8b 00                	mov    (%eax),%eax
  800969:	83 e8 04             	sub    $0x4,%eax
  80096c:	8b 00                	mov    (%eax),%eax
  80096e:	99                   	cltd   
}
  80096f:	5d                   	pop    %ebp
  800970:	c3                   	ret    

00800971 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800971:	55                   	push   %ebp
  800972:	89 e5                	mov    %esp,%ebp
  800974:	56                   	push   %esi
  800975:	53                   	push   %ebx
  800976:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800979:	eb 17                	jmp    800992 <vprintfmt+0x21>
			if (ch == '\0')
  80097b:	85 db                	test   %ebx,%ebx
  80097d:	0f 84 c1 03 00 00    	je     800d44 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800983:	83 ec 08             	sub    $0x8,%esp
  800986:	ff 75 0c             	pushl  0xc(%ebp)
  800989:	53                   	push   %ebx
  80098a:	8b 45 08             	mov    0x8(%ebp),%eax
  80098d:	ff d0                	call   *%eax
  80098f:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800992:	8b 45 10             	mov    0x10(%ebp),%eax
  800995:	8d 50 01             	lea    0x1(%eax),%edx
  800998:	89 55 10             	mov    %edx,0x10(%ebp)
  80099b:	8a 00                	mov    (%eax),%al
  80099d:	0f b6 d8             	movzbl %al,%ebx
  8009a0:	83 fb 25             	cmp    $0x25,%ebx
  8009a3:	75 d6                	jne    80097b <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8009a5:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8009a9:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8009b0:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8009b7:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8009be:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8009c5:	8b 45 10             	mov    0x10(%ebp),%eax
  8009c8:	8d 50 01             	lea    0x1(%eax),%edx
  8009cb:	89 55 10             	mov    %edx,0x10(%ebp)
  8009ce:	8a 00                	mov    (%eax),%al
  8009d0:	0f b6 d8             	movzbl %al,%ebx
  8009d3:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8009d6:	83 f8 5b             	cmp    $0x5b,%eax
  8009d9:	0f 87 3d 03 00 00    	ja     800d1c <vprintfmt+0x3ab>
  8009df:	8b 04 85 b8 29 80 00 	mov    0x8029b8(,%eax,4),%eax
  8009e6:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8009e8:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8009ec:	eb d7                	jmp    8009c5 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8009ee:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8009f2:	eb d1                	jmp    8009c5 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8009f4:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8009fb:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8009fe:	89 d0                	mov    %edx,%eax
  800a00:	c1 e0 02             	shl    $0x2,%eax
  800a03:	01 d0                	add    %edx,%eax
  800a05:	01 c0                	add    %eax,%eax
  800a07:	01 d8                	add    %ebx,%eax
  800a09:	83 e8 30             	sub    $0x30,%eax
  800a0c:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800a0f:	8b 45 10             	mov    0x10(%ebp),%eax
  800a12:	8a 00                	mov    (%eax),%al
  800a14:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800a17:	83 fb 2f             	cmp    $0x2f,%ebx
  800a1a:	7e 3e                	jle    800a5a <vprintfmt+0xe9>
  800a1c:	83 fb 39             	cmp    $0x39,%ebx
  800a1f:	7f 39                	jg     800a5a <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a21:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800a24:	eb d5                	jmp    8009fb <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800a26:	8b 45 14             	mov    0x14(%ebp),%eax
  800a29:	83 c0 04             	add    $0x4,%eax
  800a2c:	89 45 14             	mov    %eax,0x14(%ebp)
  800a2f:	8b 45 14             	mov    0x14(%ebp),%eax
  800a32:	83 e8 04             	sub    $0x4,%eax
  800a35:	8b 00                	mov    (%eax),%eax
  800a37:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800a3a:	eb 1f                	jmp    800a5b <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800a3c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a40:	79 83                	jns    8009c5 <vprintfmt+0x54>
				width = 0;
  800a42:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800a49:	e9 77 ff ff ff       	jmp    8009c5 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800a4e:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800a55:	e9 6b ff ff ff       	jmp    8009c5 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800a5a:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800a5b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a5f:	0f 89 60 ff ff ff    	jns    8009c5 <vprintfmt+0x54>
				width = precision, precision = -1;
  800a65:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a68:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800a6b:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800a72:	e9 4e ff ff ff       	jmp    8009c5 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800a77:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800a7a:	e9 46 ff ff ff       	jmp    8009c5 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800a7f:	8b 45 14             	mov    0x14(%ebp),%eax
  800a82:	83 c0 04             	add    $0x4,%eax
  800a85:	89 45 14             	mov    %eax,0x14(%ebp)
  800a88:	8b 45 14             	mov    0x14(%ebp),%eax
  800a8b:	83 e8 04             	sub    $0x4,%eax
  800a8e:	8b 00                	mov    (%eax),%eax
  800a90:	83 ec 08             	sub    $0x8,%esp
  800a93:	ff 75 0c             	pushl  0xc(%ebp)
  800a96:	50                   	push   %eax
  800a97:	8b 45 08             	mov    0x8(%ebp),%eax
  800a9a:	ff d0                	call   *%eax
  800a9c:	83 c4 10             	add    $0x10,%esp
			break;
  800a9f:	e9 9b 02 00 00       	jmp    800d3f <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800aa4:	8b 45 14             	mov    0x14(%ebp),%eax
  800aa7:	83 c0 04             	add    $0x4,%eax
  800aaa:	89 45 14             	mov    %eax,0x14(%ebp)
  800aad:	8b 45 14             	mov    0x14(%ebp),%eax
  800ab0:	83 e8 04             	sub    $0x4,%eax
  800ab3:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800ab5:	85 db                	test   %ebx,%ebx
  800ab7:	79 02                	jns    800abb <vprintfmt+0x14a>
				err = -err;
  800ab9:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800abb:	83 fb 64             	cmp    $0x64,%ebx
  800abe:	7f 0b                	jg     800acb <vprintfmt+0x15a>
  800ac0:	8b 34 9d 00 28 80 00 	mov    0x802800(,%ebx,4),%esi
  800ac7:	85 f6                	test   %esi,%esi
  800ac9:	75 19                	jne    800ae4 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800acb:	53                   	push   %ebx
  800acc:	68 a5 29 80 00       	push   $0x8029a5
  800ad1:	ff 75 0c             	pushl  0xc(%ebp)
  800ad4:	ff 75 08             	pushl  0x8(%ebp)
  800ad7:	e8 70 02 00 00       	call   800d4c <printfmt>
  800adc:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800adf:	e9 5b 02 00 00       	jmp    800d3f <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800ae4:	56                   	push   %esi
  800ae5:	68 ae 29 80 00       	push   $0x8029ae
  800aea:	ff 75 0c             	pushl  0xc(%ebp)
  800aed:	ff 75 08             	pushl  0x8(%ebp)
  800af0:	e8 57 02 00 00       	call   800d4c <printfmt>
  800af5:	83 c4 10             	add    $0x10,%esp
			break;
  800af8:	e9 42 02 00 00       	jmp    800d3f <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800afd:	8b 45 14             	mov    0x14(%ebp),%eax
  800b00:	83 c0 04             	add    $0x4,%eax
  800b03:	89 45 14             	mov    %eax,0x14(%ebp)
  800b06:	8b 45 14             	mov    0x14(%ebp),%eax
  800b09:	83 e8 04             	sub    $0x4,%eax
  800b0c:	8b 30                	mov    (%eax),%esi
  800b0e:	85 f6                	test   %esi,%esi
  800b10:	75 05                	jne    800b17 <vprintfmt+0x1a6>
				p = "(null)";
  800b12:	be b1 29 80 00       	mov    $0x8029b1,%esi
			if (width > 0 && padc != '-')
  800b17:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b1b:	7e 6d                	jle    800b8a <vprintfmt+0x219>
  800b1d:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800b21:	74 67                	je     800b8a <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800b23:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b26:	83 ec 08             	sub    $0x8,%esp
  800b29:	50                   	push   %eax
  800b2a:	56                   	push   %esi
  800b2b:	e8 1e 03 00 00       	call   800e4e <strnlen>
  800b30:	83 c4 10             	add    $0x10,%esp
  800b33:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800b36:	eb 16                	jmp    800b4e <vprintfmt+0x1dd>
					putch(padc, putdat);
  800b38:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800b3c:	83 ec 08             	sub    $0x8,%esp
  800b3f:	ff 75 0c             	pushl  0xc(%ebp)
  800b42:	50                   	push   %eax
  800b43:	8b 45 08             	mov    0x8(%ebp),%eax
  800b46:	ff d0                	call   *%eax
  800b48:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800b4b:	ff 4d e4             	decl   -0x1c(%ebp)
  800b4e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b52:	7f e4                	jg     800b38 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800b54:	eb 34                	jmp    800b8a <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800b56:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800b5a:	74 1c                	je     800b78 <vprintfmt+0x207>
  800b5c:	83 fb 1f             	cmp    $0x1f,%ebx
  800b5f:	7e 05                	jle    800b66 <vprintfmt+0x1f5>
  800b61:	83 fb 7e             	cmp    $0x7e,%ebx
  800b64:	7e 12                	jle    800b78 <vprintfmt+0x207>
					putch('?', putdat);
  800b66:	83 ec 08             	sub    $0x8,%esp
  800b69:	ff 75 0c             	pushl  0xc(%ebp)
  800b6c:	6a 3f                	push   $0x3f
  800b6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800b71:	ff d0                	call   *%eax
  800b73:	83 c4 10             	add    $0x10,%esp
  800b76:	eb 0f                	jmp    800b87 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800b78:	83 ec 08             	sub    $0x8,%esp
  800b7b:	ff 75 0c             	pushl  0xc(%ebp)
  800b7e:	53                   	push   %ebx
  800b7f:	8b 45 08             	mov    0x8(%ebp),%eax
  800b82:	ff d0                	call   *%eax
  800b84:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800b87:	ff 4d e4             	decl   -0x1c(%ebp)
  800b8a:	89 f0                	mov    %esi,%eax
  800b8c:	8d 70 01             	lea    0x1(%eax),%esi
  800b8f:	8a 00                	mov    (%eax),%al
  800b91:	0f be d8             	movsbl %al,%ebx
  800b94:	85 db                	test   %ebx,%ebx
  800b96:	74 24                	je     800bbc <vprintfmt+0x24b>
  800b98:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800b9c:	78 b8                	js     800b56 <vprintfmt+0x1e5>
  800b9e:	ff 4d e0             	decl   -0x20(%ebp)
  800ba1:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800ba5:	79 af                	jns    800b56 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800ba7:	eb 13                	jmp    800bbc <vprintfmt+0x24b>
				putch(' ', putdat);
  800ba9:	83 ec 08             	sub    $0x8,%esp
  800bac:	ff 75 0c             	pushl  0xc(%ebp)
  800baf:	6a 20                	push   $0x20
  800bb1:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb4:	ff d0                	call   *%eax
  800bb6:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800bb9:	ff 4d e4             	decl   -0x1c(%ebp)
  800bbc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800bc0:	7f e7                	jg     800ba9 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800bc2:	e9 78 01 00 00       	jmp    800d3f <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800bc7:	83 ec 08             	sub    $0x8,%esp
  800bca:	ff 75 e8             	pushl  -0x18(%ebp)
  800bcd:	8d 45 14             	lea    0x14(%ebp),%eax
  800bd0:	50                   	push   %eax
  800bd1:	e8 3c fd ff ff       	call   800912 <getint>
  800bd6:	83 c4 10             	add    $0x10,%esp
  800bd9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bdc:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800bdf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800be2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800be5:	85 d2                	test   %edx,%edx
  800be7:	79 23                	jns    800c0c <vprintfmt+0x29b>
				putch('-', putdat);
  800be9:	83 ec 08             	sub    $0x8,%esp
  800bec:	ff 75 0c             	pushl  0xc(%ebp)
  800bef:	6a 2d                	push   $0x2d
  800bf1:	8b 45 08             	mov    0x8(%ebp),%eax
  800bf4:	ff d0                	call   *%eax
  800bf6:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800bf9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800bfc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800bff:	f7 d8                	neg    %eax
  800c01:	83 d2 00             	adc    $0x0,%edx
  800c04:	f7 da                	neg    %edx
  800c06:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c09:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800c0c:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800c13:	e9 bc 00 00 00       	jmp    800cd4 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800c18:	83 ec 08             	sub    $0x8,%esp
  800c1b:	ff 75 e8             	pushl  -0x18(%ebp)
  800c1e:	8d 45 14             	lea    0x14(%ebp),%eax
  800c21:	50                   	push   %eax
  800c22:	e8 84 fc ff ff       	call   8008ab <getuint>
  800c27:	83 c4 10             	add    $0x10,%esp
  800c2a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c2d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800c30:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800c37:	e9 98 00 00 00       	jmp    800cd4 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800c3c:	83 ec 08             	sub    $0x8,%esp
  800c3f:	ff 75 0c             	pushl  0xc(%ebp)
  800c42:	6a 58                	push   $0x58
  800c44:	8b 45 08             	mov    0x8(%ebp),%eax
  800c47:	ff d0                	call   *%eax
  800c49:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800c4c:	83 ec 08             	sub    $0x8,%esp
  800c4f:	ff 75 0c             	pushl  0xc(%ebp)
  800c52:	6a 58                	push   $0x58
  800c54:	8b 45 08             	mov    0x8(%ebp),%eax
  800c57:	ff d0                	call   *%eax
  800c59:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800c5c:	83 ec 08             	sub    $0x8,%esp
  800c5f:	ff 75 0c             	pushl  0xc(%ebp)
  800c62:	6a 58                	push   $0x58
  800c64:	8b 45 08             	mov    0x8(%ebp),%eax
  800c67:	ff d0                	call   *%eax
  800c69:	83 c4 10             	add    $0x10,%esp
			break;
  800c6c:	e9 ce 00 00 00       	jmp    800d3f <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800c71:	83 ec 08             	sub    $0x8,%esp
  800c74:	ff 75 0c             	pushl  0xc(%ebp)
  800c77:	6a 30                	push   $0x30
  800c79:	8b 45 08             	mov    0x8(%ebp),%eax
  800c7c:	ff d0                	call   *%eax
  800c7e:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800c81:	83 ec 08             	sub    $0x8,%esp
  800c84:	ff 75 0c             	pushl  0xc(%ebp)
  800c87:	6a 78                	push   $0x78
  800c89:	8b 45 08             	mov    0x8(%ebp),%eax
  800c8c:	ff d0                	call   *%eax
  800c8e:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800c91:	8b 45 14             	mov    0x14(%ebp),%eax
  800c94:	83 c0 04             	add    $0x4,%eax
  800c97:	89 45 14             	mov    %eax,0x14(%ebp)
  800c9a:	8b 45 14             	mov    0x14(%ebp),%eax
  800c9d:	83 e8 04             	sub    $0x4,%eax
  800ca0:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800ca2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ca5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800cac:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800cb3:	eb 1f                	jmp    800cd4 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800cb5:	83 ec 08             	sub    $0x8,%esp
  800cb8:	ff 75 e8             	pushl  -0x18(%ebp)
  800cbb:	8d 45 14             	lea    0x14(%ebp),%eax
  800cbe:	50                   	push   %eax
  800cbf:	e8 e7 fb ff ff       	call   8008ab <getuint>
  800cc4:	83 c4 10             	add    $0x10,%esp
  800cc7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cca:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800ccd:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800cd4:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800cd8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800cdb:	83 ec 04             	sub    $0x4,%esp
  800cde:	52                   	push   %edx
  800cdf:	ff 75 e4             	pushl  -0x1c(%ebp)
  800ce2:	50                   	push   %eax
  800ce3:	ff 75 f4             	pushl  -0xc(%ebp)
  800ce6:	ff 75 f0             	pushl  -0x10(%ebp)
  800ce9:	ff 75 0c             	pushl  0xc(%ebp)
  800cec:	ff 75 08             	pushl  0x8(%ebp)
  800cef:	e8 00 fb ff ff       	call   8007f4 <printnum>
  800cf4:	83 c4 20             	add    $0x20,%esp
			break;
  800cf7:	eb 46                	jmp    800d3f <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800cf9:	83 ec 08             	sub    $0x8,%esp
  800cfc:	ff 75 0c             	pushl  0xc(%ebp)
  800cff:	53                   	push   %ebx
  800d00:	8b 45 08             	mov    0x8(%ebp),%eax
  800d03:	ff d0                	call   *%eax
  800d05:	83 c4 10             	add    $0x10,%esp
			break;
  800d08:	eb 35                	jmp    800d3f <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800d0a:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800d11:	eb 2c                	jmp    800d3f <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800d13:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800d1a:	eb 23                	jmp    800d3f <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800d1c:	83 ec 08             	sub    $0x8,%esp
  800d1f:	ff 75 0c             	pushl  0xc(%ebp)
  800d22:	6a 25                	push   $0x25
  800d24:	8b 45 08             	mov    0x8(%ebp),%eax
  800d27:	ff d0                	call   *%eax
  800d29:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800d2c:	ff 4d 10             	decl   0x10(%ebp)
  800d2f:	eb 03                	jmp    800d34 <vprintfmt+0x3c3>
  800d31:	ff 4d 10             	decl   0x10(%ebp)
  800d34:	8b 45 10             	mov    0x10(%ebp),%eax
  800d37:	48                   	dec    %eax
  800d38:	8a 00                	mov    (%eax),%al
  800d3a:	3c 25                	cmp    $0x25,%al
  800d3c:	75 f3                	jne    800d31 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800d3e:	90                   	nop
		}
	}
  800d3f:	e9 35 fc ff ff       	jmp    800979 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800d44:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800d45:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800d48:	5b                   	pop    %ebx
  800d49:	5e                   	pop    %esi
  800d4a:	5d                   	pop    %ebp
  800d4b:	c3                   	ret    

00800d4c <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800d4c:	55                   	push   %ebp
  800d4d:	89 e5                	mov    %esp,%ebp
  800d4f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800d52:	8d 45 10             	lea    0x10(%ebp),%eax
  800d55:	83 c0 04             	add    $0x4,%eax
  800d58:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800d5b:	8b 45 10             	mov    0x10(%ebp),%eax
  800d5e:	ff 75 f4             	pushl  -0xc(%ebp)
  800d61:	50                   	push   %eax
  800d62:	ff 75 0c             	pushl  0xc(%ebp)
  800d65:	ff 75 08             	pushl  0x8(%ebp)
  800d68:	e8 04 fc ff ff       	call   800971 <vprintfmt>
  800d6d:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800d70:	90                   	nop
  800d71:	c9                   	leave  
  800d72:	c3                   	ret    

00800d73 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800d73:	55                   	push   %ebp
  800d74:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800d76:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d79:	8b 40 08             	mov    0x8(%eax),%eax
  800d7c:	8d 50 01             	lea    0x1(%eax),%edx
  800d7f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d82:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800d85:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d88:	8b 10                	mov    (%eax),%edx
  800d8a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d8d:	8b 40 04             	mov    0x4(%eax),%eax
  800d90:	39 c2                	cmp    %eax,%edx
  800d92:	73 12                	jae    800da6 <sprintputch+0x33>
		*b->buf++ = ch;
  800d94:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d97:	8b 00                	mov    (%eax),%eax
  800d99:	8d 48 01             	lea    0x1(%eax),%ecx
  800d9c:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d9f:	89 0a                	mov    %ecx,(%edx)
  800da1:	8b 55 08             	mov    0x8(%ebp),%edx
  800da4:	88 10                	mov    %dl,(%eax)
}
  800da6:	90                   	nop
  800da7:	5d                   	pop    %ebp
  800da8:	c3                   	ret    

00800da9 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800da9:	55                   	push   %ebp
  800daa:	89 e5                	mov    %esp,%ebp
  800dac:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800daf:	8b 45 08             	mov    0x8(%ebp),%eax
  800db2:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800db5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800db8:	8d 50 ff             	lea    -0x1(%eax),%edx
  800dbb:	8b 45 08             	mov    0x8(%ebp),%eax
  800dbe:	01 d0                	add    %edx,%eax
  800dc0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800dc3:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800dca:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800dce:	74 06                	je     800dd6 <vsnprintf+0x2d>
  800dd0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800dd4:	7f 07                	jg     800ddd <vsnprintf+0x34>
		return -E_INVAL;
  800dd6:	b8 03 00 00 00       	mov    $0x3,%eax
  800ddb:	eb 20                	jmp    800dfd <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800ddd:	ff 75 14             	pushl  0x14(%ebp)
  800de0:	ff 75 10             	pushl  0x10(%ebp)
  800de3:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800de6:	50                   	push   %eax
  800de7:	68 73 0d 80 00       	push   $0x800d73
  800dec:	e8 80 fb ff ff       	call   800971 <vprintfmt>
  800df1:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800df4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800df7:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800dfa:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800dfd:	c9                   	leave  
  800dfe:	c3                   	ret    

00800dff <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800dff:	55                   	push   %ebp
  800e00:	89 e5                	mov    %esp,%ebp
  800e02:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800e05:	8d 45 10             	lea    0x10(%ebp),%eax
  800e08:	83 c0 04             	add    $0x4,%eax
  800e0b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800e0e:	8b 45 10             	mov    0x10(%ebp),%eax
  800e11:	ff 75 f4             	pushl  -0xc(%ebp)
  800e14:	50                   	push   %eax
  800e15:	ff 75 0c             	pushl  0xc(%ebp)
  800e18:	ff 75 08             	pushl  0x8(%ebp)
  800e1b:	e8 89 ff ff ff       	call   800da9 <vsnprintf>
  800e20:	83 c4 10             	add    $0x10,%esp
  800e23:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800e26:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800e29:	c9                   	leave  
  800e2a:	c3                   	ret    

00800e2b <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800e2b:	55                   	push   %ebp
  800e2c:	89 e5                	mov    %esp,%ebp
  800e2e:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800e31:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e38:	eb 06                	jmp    800e40 <strlen+0x15>
		n++;
  800e3a:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800e3d:	ff 45 08             	incl   0x8(%ebp)
  800e40:	8b 45 08             	mov    0x8(%ebp),%eax
  800e43:	8a 00                	mov    (%eax),%al
  800e45:	84 c0                	test   %al,%al
  800e47:	75 f1                	jne    800e3a <strlen+0xf>
		n++;
	return n;
  800e49:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e4c:	c9                   	leave  
  800e4d:	c3                   	ret    

00800e4e <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800e4e:	55                   	push   %ebp
  800e4f:	89 e5                	mov    %esp,%ebp
  800e51:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800e54:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e5b:	eb 09                	jmp    800e66 <strnlen+0x18>
		n++;
  800e5d:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800e60:	ff 45 08             	incl   0x8(%ebp)
  800e63:	ff 4d 0c             	decl   0xc(%ebp)
  800e66:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e6a:	74 09                	je     800e75 <strnlen+0x27>
  800e6c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e6f:	8a 00                	mov    (%eax),%al
  800e71:	84 c0                	test   %al,%al
  800e73:	75 e8                	jne    800e5d <strnlen+0xf>
		n++;
	return n;
  800e75:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e78:	c9                   	leave  
  800e79:	c3                   	ret    

00800e7a <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800e7a:	55                   	push   %ebp
  800e7b:	89 e5                	mov    %esp,%ebp
  800e7d:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800e80:	8b 45 08             	mov    0x8(%ebp),%eax
  800e83:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800e86:	90                   	nop
  800e87:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8a:	8d 50 01             	lea    0x1(%eax),%edx
  800e8d:	89 55 08             	mov    %edx,0x8(%ebp)
  800e90:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e93:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e96:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e99:	8a 12                	mov    (%edx),%dl
  800e9b:	88 10                	mov    %dl,(%eax)
  800e9d:	8a 00                	mov    (%eax),%al
  800e9f:	84 c0                	test   %al,%al
  800ea1:	75 e4                	jne    800e87 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800ea3:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ea6:	c9                   	leave  
  800ea7:	c3                   	ret    

00800ea8 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800ea8:	55                   	push   %ebp
  800ea9:	89 e5                	mov    %esp,%ebp
  800eab:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800eae:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb1:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800eb4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ebb:	eb 1f                	jmp    800edc <strncpy+0x34>
		*dst++ = *src;
  800ebd:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec0:	8d 50 01             	lea    0x1(%eax),%edx
  800ec3:	89 55 08             	mov    %edx,0x8(%ebp)
  800ec6:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ec9:	8a 12                	mov    (%edx),%dl
  800ecb:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800ecd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ed0:	8a 00                	mov    (%eax),%al
  800ed2:	84 c0                	test   %al,%al
  800ed4:	74 03                	je     800ed9 <strncpy+0x31>
			src++;
  800ed6:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800ed9:	ff 45 fc             	incl   -0x4(%ebp)
  800edc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800edf:	3b 45 10             	cmp    0x10(%ebp),%eax
  800ee2:	72 d9                	jb     800ebd <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800ee4:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800ee7:	c9                   	leave  
  800ee8:	c3                   	ret    

00800ee9 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800ee9:	55                   	push   %ebp
  800eea:	89 e5                	mov    %esp,%ebp
  800eec:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800eef:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800ef5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ef9:	74 30                	je     800f2b <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800efb:	eb 16                	jmp    800f13 <strlcpy+0x2a>
			*dst++ = *src++;
  800efd:	8b 45 08             	mov    0x8(%ebp),%eax
  800f00:	8d 50 01             	lea    0x1(%eax),%edx
  800f03:	89 55 08             	mov    %edx,0x8(%ebp)
  800f06:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f09:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f0c:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f0f:	8a 12                	mov    (%edx),%dl
  800f11:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800f13:	ff 4d 10             	decl   0x10(%ebp)
  800f16:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f1a:	74 09                	je     800f25 <strlcpy+0x3c>
  800f1c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f1f:	8a 00                	mov    (%eax),%al
  800f21:	84 c0                	test   %al,%al
  800f23:	75 d8                	jne    800efd <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800f25:	8b 45 08             	mov    0x8(%ebp),%eax
  800f28:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800f2b:	8b 55 08             	mov    0x8(%ebp),%edx
  800f2e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f31:	29 c2                	sub    %eax,%edx
  800f33:	89 d0                	mov    %edx,%eax
}
  800f35:	c9                   	leave  
  800f36:	c3                   	ret    

00800f37 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800f37:	55                   	push   %ebp
  800f38:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800f3a:	eb 06                	jmp    800f42 <strcmp+0xb>
		p++, q++;
  800f3c:	ff 45 08             	incl   0x8(%ebp)
  800f3f:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800f42:	8b 45 08             	mov    0x8(%ebp),%eax
  800f45:	8a 00                	mov    (%eax),%al
  800f47:	84 c0                	test   %al,%al
  800f49:	74 0e                	je     800f59 <strcmp+0x22>
  800f4b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4e:	8a 10                	mov    (%eax),%dl
  800f50:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f53:	8a 00                	mov    (%eax),%al
  800f55:	38 c2                	cmp    %al,%dl
  800f57:	74 e3                	je     800f3c <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800f59:	8b 45 08             	mov    0x8(%ebp),%eax
  800f5c:	8a 00                	mov    (%eax),%al
  800f5e:	0f b6 d0             	movzbl %al,%edx
  800f61:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f64:	8a 00                	mov    (%eax),%al
  800f66:	0f b6 c0             	movzbl %al,%eax
  800f69:	29 c2                	sub    %eax,%edx
  800f6b:	89 d0                	mov    %edx,%eax
}
  800f6d:	5d                   	pop    %ebp
  800f6e:	c3                   	ret    

00800f6f <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800f6f:	55                   	push   %ebp
  800f70:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800f72:	eb 09                	jmp    800f7d <strncmp+0xe>
		n--, p++, q++;
  800f74:	ff 4d 10             	decl   0x10(%ebp)
  800f77:	ff 45 08             	incl   0x8(%ebp)
  800f7a:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800f7d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f81:	74 17                	je     800f9a <strncmp+0x2b>
  800f83:	8b 45 08             	mov    0x8(%ebp),%eax
  800f86:	8a 00                	mov    (%eax),%al
  800f88:	84 c0                	test   %al,%al
  800f8a:	74 0e                	je     800f9a <strncmp+0x2b>
  800f8c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8f:	8a 10                	mov    (%eax),%dl
  800f91:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f94:	8a 00                	mov    (%eax),%al
  800f96:	38 c2                	cmp    %al,%dl
  800f98:	74 da                	je     800f74 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800f9a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f9e:	75 07                	jne    800fa7 <strncmp+0x38>
		return 0;
  800fa0:	b8 00 00 00 00       	mov    $0x0,%eax
  800fa5:	eb 14                	jmp    800fbb <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800fa7:	8b 45 08             	mov    0x8(%ebp),%eax
  800faa:	8a 00                	mov    (%eax),%al
  800fac:	0f b6 d0             	movzbl %al,%edx
  800faf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fb2:	8a 00                	mov    (%eax),%al
  800fb4:	0f b6 c0             	movzbl %al,%eax
  800fb7:	29 c2                	sub    %eax,%edx
  800fb9:	89 d0                	mov    %edx,%eax
}
  800fbb:	5d                   	pop    %ebp
  800fbc:	c3                   	ret    

00800fbd <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800fbd:	55                   	push   %ebp
  800fbe:	89 e5                	mov    %esp,%ebp
  800fc0:	83 ec 04             	sub    $0x4,%esp
  800fc3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fc6:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800fc9:	eb 12                	jmp    800fdd <strchr+0x20>
		if (*s == c)
  800fcb:	8b 45 08             	mov    0x8(%ebp),%eax
  800fce:	8a 00                	mov    (%eax),%al
  800fd0:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800fd3:	75 05                	jne    800fda <strchr+0x1d>
			return (char *) s;
  800fd5:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd8:	eb 11                	jmp    800feb <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800fda:	ff 45 08             	incl   0x8(%ebp)
  800fdd:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe0:	8a 00                	mov    (%eax),%al
  800fe2:	84 c0                	test   %al,%al
  800fe4:	75 e5                	jne    800fcb <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800fe6:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800feb:	c9                   	leave  
  800fec:	c3                   	ret    

00800fed <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800fed:	55                   	push   %ebp
  800fee:	89 e5                	mov    %esp,%ebp
  800ff0:	83 ec 04             	sub    $0x4,%esp
  800ff3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ff6:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ff9:	eb 0d                	jmp    801008 <strfind+0x1b>
		if (*s == c)
  800ffb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ffe:	8a 00                	mov    (%eax),%al
  801000:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801003:	74 0e                	je     801013 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801005:	ff 45 08             	incl   0x8(%ebp)
  801008:	8b 45 08             	mov    0x8(%ebp),%eax
  80100b:	8a 00                	mov    (%eax),%al
  80100d:	84 c0                	test   %al,%al
  80100f:	75 ea                	jne    800ffb <strfind+0xe>
  801011:	eb 01                	jmp    801014 <strfind+0x27>
		if (*s == c)
			break;
  801013:	90                   	nop
	return (char *) s;
  801014:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801017:	c9                   	leave  
  801018:	c3                   	ret    

00801019 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801019:	55                   	push   %ebp
  80101a:	89 e5                	mov    %esp,%ebp
  80101c:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80101f:	8b 45 08             	mov    0x8(%ebp),%eax
  801022:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801025:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801029:	76 63                	jbe    80108e <memset+0x75>
		uint64 data_block = c;
  80102b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80102e:	99                   	cltd   
  80102f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801032:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801035:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801038:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80103b:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  80103f:	c1 e0 08             	shl    $0x8,%eax
  801042:	09 45 f0             	or     %eax,-0x10(%ebp)
  801045:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801048:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80104b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80104e:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801052:	c1 e0 10             	shl    $0x10,%eax
  801055:	09 45 f0             	or     %eax,-0x10(%ebp)
  801058:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80105b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80105e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801061:	89 c2                	mov    %eax,%edx
  801063:	b8 00 00 00 00       	mov    $0x0,%eax
  801068:	09 45 f0             	or     %eax,-0x10(%ebp)
  80106b:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  80106e:	eb 18                	jmp    801088 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801070:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801073:	8d 41 08             	lea    0x8(%ecx),%eax
  801076:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801079:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80107c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80107f:	89 01                	mov    %eax,(%ecx)
  801081:	89 51 04             	mov    %edx,0x4(%ecx)
  801084:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801088:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80108c:	77 e2                	ja     801070 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  80108e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801092:	74 23                	je     8010b7 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801094:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801097:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80109a:	eb 0e                	jmp    8010aa <memset+0x91>
			*p8++ = (uint8)c;
  80109c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80109f:	8d 50 01             	lea    0x1(%eax),%edx
  8010a2:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010a5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8010a8:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8010aa:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ad:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010b0:	89 55 10             	mov    %edx,0x10(%ebp)
  8010b3:	85 c0                	test   %eax,%eax
  8010b5:	75 e5                	jne    80109c <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8010b7:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010ba:	c9                   	leave  
  8010bb:	c3                   	ret    

008010bc <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8010bc:	55                   	push   %ebp
  8010bd:	89 e5                	mov    %esp,%ebp
  8010bf:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8010c2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010c5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8010c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8010cb:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8010ce:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010d2:	76 24                	jbe    8010f8 <memcpy+0x3c>
		while(n >= 8){
  8010d4:	eb 1c                	jmp    8010f2 <memcpy+0x36>
			*d64 = *s64;
  8010d6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010d9:	8b 50 04             	mov    0x4(%eax),%edx
  8010dc:	8b 00                	mov    (%eax),%eax
  8010de:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8010e1:	89 01                	mov    %eax,(%ecx)
  8010e3:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8010e6:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8010ea:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8010ee:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8010f2:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010f6:	77 de                	ja     8010d6 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8010f8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010fc:	74 31                	je     80112f <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8010fe:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801101:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801104:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801107:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80110a:	eb 16                	jmp    801122 <memcpy+0x66>
			*d8++ = *s8++;
  80110c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80110f:	8d 50 01             	lea    0x1(%eax),%edx
  801112:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801115:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801118:	8d 4a 01             	lea    0x1(%edx),%ecx
  80111b:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80111e:	8a 12                	mov    (%edx),%dl
  801120:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801122:	8b 45 10             	mov    0x10(%ebp),%eax
  801125:	8d 50 ff             	lea    -0x1(%eax),%edx
  801128:	89 55 10             	mov    %edx,0x10(%ebp)
  80112b:	85 c0                	test   %eax,%eax
  80112d:	75 dd                	jne    80110c <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80112f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801132:	c9                   	leave  
  801133:	c3                   	ret    

00801134 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801134:	55                   	push   %ebp
  801135:	89 e5                	mov    %esp,%ebp
  801137:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80113a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80113d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801140:	8b 45 08             	mov    0x8(%ebp),%eax
  801143:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801146:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801149:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80114c:	73 50                	jae    80119e <memmove+0x6a>
  80114e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801151:	8b 45 10             	mov    0x10(%ebp),%eax
  801154:	01 d0                	add    %edx,%eax
  801156:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801159:	76 43                	jbe    80119e <memmove+0x6a>
		s += n;
  80115b:	8b 45 10             	mov    0x10(%ebp),%eax
  80115e:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801161:	8b 45 10             	mov    0x10(%ebp),%eax
  801164:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801167:	eb 10                	jmp    801179 <memmove+0x45>
			*--d = *--s;
  801169:	ff 4d f8             	decl   -0x8(%ebp)
  80116c:	ff 4d fc             	decl   -0x4(%ebp)
  80116f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801172:	8a 10                	mov    (%eax),%dl
  801174:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801177:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801179:	8b 45 10             	mov    0x10(%ebp),%eax
  80117c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80117f:	89 55 10             	mov    %edx,0x10(%ebp)
  801182:	85 c0                	test   %eax,%eax
  801184:	75 e3                	jne    801169 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801186:	eb 23                	jmp    8011ab <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801188:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80118b:	8d 50 01             	lea    0x1(%eax),%edx
  80118e:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801191:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801194:	8d 4a 01             	lea    0x1(%edx),%ecx
  801197:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80119a:	8a 12                	mov    (%edx),%dl
  80119c:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80119e:	8b 45 10             	mov    0x10(%ebp),%eax
  8011a1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011a4:	89 55 10             	mov    %edx,0x10(%ebp)
  8011a7:	85 c0                	test   %eax,%eax
  8011a9:	75 dd                	jne    801188 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8011ab:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011ae:	c9                   	leave  
  8011af:	c3                   	ret    

008011b0 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8011b0:	55                   	push   %ebp
  8011b1:	89 e5                	mov    %esp,%ebp
  8011b3:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8011b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8011bc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011bf:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8011c2:	eb 2a                	jmp    8011ee <memcmp+0x3e>
		if (*s1 != *s2)
  8011c4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011c7:	8a 10                	mov    (%eax),%dl
  8011c9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011cc:	8a 00                	mov    (%eax),%al
  8011ce:	38 c2                	cmp    %al,%dl
  8011d0:	74 16                	je     8011e8 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8011d2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011d5:	8a 00                	mov    (%eax),%al
  8011d7:	0f b6 d0             	movzbl %al,%edx
  8011da:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011dd:	8a 00                	mov    (%eax),%al
  8011df:	0f b6 c0             	movzbl %al,%eax
  8011e2:	29 c2                	sub    %eax,%edx
  8011e4:	89 d0                	mov    %edx,%eax
  8011e6:	eb 18                	jmp    801200 <memcmp+0x50>
		s1++, s2++;
  8011e8:	ff 45 fc             	incl   -0x4(%ebp)
  8011eb:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8011ee:	8b 45 10             	mov    0x10(%ebp),%eax
  8011f1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011f4:	89 55 10             	mov    %edx,0x10(%ebp)
  8011f7:	85 c0                	test   %eax,%eax
  8011f9:	75 c9                	jne    8011c4 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8011fb:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801200:	c9                   	leave  
  801201:	c3                   	ret    

00801202 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801202:	55                   	push   %ebp
  801203:	89 e5                	mov    %esp,%ebp
  801205:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801208:	8b 55 08             	mov    0x8(%ebp),%edx
  80120b:	8b 45 10             	mov    0x10(%ebp),%eax
  80120e:	01 d0                	add    %edx,%eax
  801210:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801213:	eb 15                	jmp    80122a <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801215:	8b 45 08             	mov    0x8(%ebp),%eax
  801218:	8a 00                	mov    (%eax),%al
  80121a:	0f b6 d0             	movzbl %al,%edx
  80121d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801220:	0f b6 c0             	movzbl %al,%eax
  801223:	39 c2                	cmp    %eax,%edx
  801225:	74 0d                	je     801234 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801227:	ff 45 08             	incl   0x8(%ebp)
  80122a:	8b 45 08             	mov    0x8(%ebp),%eax
  80122d:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801230:	72 e3                	jb     801215 <memfind+0x13>
  801232:	eb 01                	jmp    801235 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801234:	90                   	nop
	return (void *) s;
  801235:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801238:	c9                   	leave  
  801239:	c3                   	ret    

0080123a <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80123a:	55                   	push   %ebp
  80123b:	89 e5                	mov    %esp,%ebp
  80123d:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801240:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801247:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80124e:	eb 03                	jmp    801253 <strtol+0x19>
		s++;
  801250:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801253:	8b 45 08             	mov    0x8(%ebp),%eax
  801256:	8a 00                	mov    (%eax),%al
  801258:	3c 20                	cmp    $0x20,%al
  80125a:	74 f4                	je     801250 <strtol+0x16>
  80125c:	8b 45 08             	mov    0x8(%ebp),%eax
  80125f:	8a 00                	mov    (%eax),%al
  801261:	3c 09                	cmp    $0x9,%al
  801263:	74 eb                	je     801250 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801265:	8b 45 08             	mov    0x8(%ebp),%eax
  801268:	8a 00                	mov    (%eax),%al
  80126a:	3c 2b                	cmp    $0x2b,%al
  80126c:	75 05                	jne    801273 <strtol+0x39>
		s++;
  80126e:	ff 45 08             	incl   0x8(%ebp)
  801271:	eb 13                	jmp    801286 <strtol+0x4c>
	else if (*s == '-')
  801273:	8b 45 08             	mov    0x8(%ebp),%eax
  801276:	8a 00                	mov    (%eax),%al
  801278:	3c 2d                	cmp    $0x2d,%al
  80127a:	75 0a                	jne    801286 <strtol+0x4c>
		s++, neg = 1;
  80127c:	ff 45 08             	incl   0x8(%ebp)
  80127f:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801286:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80128a:	74 06                	je     801292 <strtol+0x58>
  80128c:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801290:	75 20                	jne    8012b2 <strtol+0x78>
  801292:	8b 45 08             	mov    0x8(%ebp),%eax
  801295:	8a 00                	mov    (%eax),%al
  801297:	3c 30                	cmp    $0x30,%al
  801299:	75 17                	jne    8012b2 <strtol+0x78>
  80129b:	8b 45 08             	mov    0x8(%ebp),%eax
  80129e:	40                   	inc    %eax
  80129f:	8a 00                	mov    (%eax),%al
  8012a1:	3c 78                	cmp    $0x78,%al
  8012a3:	75 0d                	jne    8012b2 <strtol+0x78>
		s += 2, base = 16;
  8012a5:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8012a9:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8012b0:	eb 28                	jmp    8012da <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8012b2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012b6:	75 15                	jne    8012cd <strtol+0x93>
  8012b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8012bb:	8a 00                	mov    (%eax),%al
  8012bd:	3c 30                	cmp    $0x30,%al
  8012bf:	75 0c                	jne    8012cd <strtol+0x93>
		s++, base = 8;
  8012c1:	ff 45 08             	incl   0x8(%ebp)
  8012c4:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8012cb:	eb 0d                	jmp    8012da <strtol+0xa0>
	else if (base == 0)
  8012cd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012d1:	75 07                	jne    8012da <strtol+0xa0>
		base = 10;
  8012d3:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8012da:	8b 45 08             	mov    0x8(%ebp),%eax
  8012dd:	8a 00                	mov    (%eax),%al
  8012df:	3c 2f                	cmp    $0x2f,%al
  8012e1:	7e 19                	jle    8012fc <strtol+0xc2>
  8012e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e6:	8a 00                	mov    (%eax),%al
  8012e8:	3c 39                	cmp    $0x39,%al
  8012ea:	7f 10                	jg     8012fc <strtol+0xc2>
			dig = *s - '0';
  8012ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ef:	8a 00                	mov    (%eax),%al
  8012f1:	0f be c0             	movsbl %al,%eax
  8012f4:	83 e8 30             	sub    $0x30,%eax
  8012f7:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8012fa:	eb 42                	jmp    80133e <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8012fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ff:	8a 00                	mov    (%eax),%al
  801301:	3c 60                	cmp    $0x60,%al
  801303:	7e 19                	jle    80131e <strtol+0xe4>
  801305:	8b 45 08             	mov    0x8(%ebp),%eax
  801308:	8a 00                	mov    (%eax),%al
  80130a:	3c 7a                	cmp    $0x7a,%al
  80130c:	7f 10                	jg     80131e <strtol+0xe4>
			dig = *s - 'a' + 10;
  80130e:	8b 45 08             	mov    0x8(%ebp),%eax
  801311:	8a 00                	mov    (%eax),%al
  801313:	0f be c0             	movsbl %al,%eax
  801316:	83 e8 57             	sub    $0x57,%eax
  801319:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80131c:	eb 20                	jmp    80133e <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80131e:	8b 45 08             	mov    0x8(%ebp),%eax
  801321:	8a 00                	mov    (%eax),%al
  801323:	3c 40                	cmp    $0x40,%al
  801325:	7e 39                	jle    801360 <strtol+0x126>
  801327:	8b 45 08             	mov    0x8(%ebp),%eax
  80132a:	8a 00                	mov    (%eax),%al
  80132c:	3c 5a                	cmp    $0x5a,%al
  80132e:	7f 30                	jg     801360 <strtol+0x126>
			dig = *s - 'A' + 10;
  801330:	8b 45 08             	mov    0x8(%ebp),%eax
  801333:	8a 00                	mov    (%eax),%al
  801335:	0f be c0             	movsbl %al,%eax
  801338:	83 e8 37             	sub    $0x37,%eax
  80133b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80133e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801341:	3b 45 10             	cmp    0x10(%ebp),%eax
  801344:	7d 19                	jge    80135f <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801346:	ff 45 08             	incl   0x8(%ebp)
  801349:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80134c:	0f af 45 10          	imul   0x10(%ebp),%eax
  801350:	89 c2                	mov    %eax,%edx
  801352:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801355:	01 d0                	add    %edx,%eax
  801357:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80135a:	e9 7b ff ff ff       	jmp    8012da <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80135f:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801360:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801364:	74 08                	je     80136e <strtol+0x134>
		*endptr = (char *) s;
  801366:	8b 45 0c             	mov    0xc(%ebp),%eax
  801369:	8b 55 08             	mov    0x8(%ebp),%edx
  80136c:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80136e:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801372:	74 07                	je     80137b <strtol+0x141>
  801374:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801377:	f7 d8                	neg    %eax
  801379:	eb 03                	jmp    80137e <strtol+0x144>
  80137b:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80137e:	c9                   	leave  
  80137f:	c3                   	ret    

00801380 <ltostr>:

void
ltostr(long value, char *str)
{
  801380:	55                   	push   %ebp
  801381:	89 e5                	mov    %esp,%ebp
  801383:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801386:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80138d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801394:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801398:	79 13                	jns    8013ad <ltostr+0x2d>
	{
		neg = 1;
  80139a:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8013a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013a4:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8013a7:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8013aa:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8013ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b0:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8013b5:	99                   	cltd   
  8013b6:	f7 f9                	idiv   %ecx
  8013b8:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8013bb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013be:	8d 50 01             	lea    0x1(%eax),%edx
  8013c1:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8013c4:	89 c2                	mov    %eax,%edx
  8013c6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013c9:	01 d0                	add    %edx,%eax
  8013cb:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8013ce:	83 c2 30             	add    $0x30,%edx
  8013d1:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8013d3:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8013d6:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8013db:	f7 e9                	imul   %ecx
  8013dd:	c1 fa 02             	sar    $0x2,%edx
  8013e0:	89 c8                	mov    %ecx,%eax
  8013e2:	c1 f8 1f             	sar    $0x1f,%eax
  8013e5:	29 c2                	sub    %eax,%edx
  8013e7:	89 d0                	mov    %edx,%eax
  8013e9:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8013ec:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8013f0:	75 bb                	jne    8013ad <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8013f2:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8013f9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013fc:	48                   	dec    %eax
  8013fd:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801400:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801404:	74 3d                	je     801443 <ltostr+0xc3>
		start = 1 ;
  801406:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80140d:	eb 34                	jmp    801443 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80140f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801412:	8b 45 0c             	mov    0xc(%ebp),%eax
  801415:	01 d0                	add    %edx,%eax
  801417:	8a 00                	mov    (%eax),%al
  801419:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80141c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80141f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801422:	01 c2                	add    %eax,%edx
  801424:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801427:	8b 45 0c             	mov    0xc(%ebp),%eax
  80142a:	01 c8                	add    %ecx,%eax
  80142c:	8a 00                	mov    (%eax),%al
  80142e:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801430:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801433:	8b 45 0c             	mov    0xc(%ebp),%eax
  801436:	01 c2                	add    %eax,%edx
  801438:	8a 45 eb             	mov    -0x15(%ebp),%al
  80143b:	88 02                	mov    %al,(%edx)
		start++ ;
  80143d:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801440:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801443:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801446:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801449:	7c c4                	jl     80140f <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80144b:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80144e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801451:	01 d0                	add    %edx,%eax
  801453:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801456:	90                   	nop
  801457:	c9                   	leave  
  801458:	c3                   	ret    

00801459 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801459:	55                   	push   %ebp
  80145a:	89 e5                	mov    %esp,%ebp
  80145c:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80145f:	ff 75 08             	pushl  0x8(%ebp)
  801462:	e8 c4 f9 ff ff       	call   800e2b <strlen>
  801467:	83 c4 04             	add    $0x4,%esp
  80146a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80146d:	ff 75 0c             	pushl  0xc(%ebp)
  801470:	e8 b6 f9 ff ff       	call   800e2b <strlen>
  801475:	83 c4 04             	add    $0x4,%esp
  801478:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80147b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801482:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801489:	eb 17                	jmp    8014a2 <strcconcat+0x49>
		final[s] = str1[s] ;
  80148b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80148e:	8b 45 10             	mov    0x10(%ebp),%eax
  801491:	01 c2                	add    %eax,%edx
  801493:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801496:	8b 45 08             	mov    0x8(%ebp),%eax
  801499:	01 c8                	add    %ecx,%eax
  80149b:	8a 00                	mov    (%eax),%al
  80149d:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80149f:	ff 45 fc             	incl   -0x4(%ebp)
  8014a2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014a5:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8014a8:	7c e1                	jl     80148b <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8014aa:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8014b1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8014b8:	eb 1f                	jmp    8014d9 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8014ba:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014bd:	8d 50 01             	lea    0x1(%eax),%edx
  8014c0:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8014c3:	89 c2                	mov    %eax,%edx
  8014c5:	8b 45 10             	mov    0x10(%ebp),%eax
  8014c8:	01 c2                	add    %eax,%edx
  8014ca:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8014cd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d0:	01 c8                	add    %ecx,%eax
  8014d2:	8a 00                	mov    (%eax),%al
  8014d4:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8014d6:	ff 45 f8             	incl   -0x8(%ebp)
  8014d9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014dc:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8014df:	7c d9                	jl     8014ba <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8014e1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014e4:	8b 45 10             	mov    0x10(%ebp),%eax
  8014e7:	01 d0                	add    %edx,%eax
  8014e9:	c6 00 00             	movb   $0x0,(%eax)
}
  8014ec:	90                   	nop
  8014ed:	c9                   	leave  
  8014ee:	c3                   	ret    

008014ef <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8014ef:	55                   	push   %ebp
  8014f0:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8014f2:	8b 45 14             	mov    0x14(%ebp),%eax
  8014f5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8014fb:	8b 45 14             	mov    0x14(%ebp),%eax
  8014fe:	8b 00                	mov    (%eax),%eax
  801500:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801507:	8b 45 10             	mov    0x10(%ebp),%eax
  80150a:	01 d0                	add    %edx,%eax
  80150c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801512:	eb 0c                	jmp    801520 <strsplit+0x31>
			*string++ = 0;
  801514:	8b 45 08             	mov    0x8(%ebp),%eax
  801517:	8d 50 01             	lea    0x1(%eax),%edx
  80151a:	89 55 08             	mov    %edx,0x8(%ebp)
  80151d:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801520:	8b 45 08             	mov    0x8(%ebp),%eax
  801523:	8a 00                	mov    (%eax),%al
  801525:	84 c0                	test   %al,%al
  801527:	74 18                	je     801541 <strsplit+0x52>
  801529:	8b 45 08             	mov    0x8(%ebp),%eax
  80152c:	8a 00                	mov    (%eax),%al
  80152e:	0f be c0             	movsbl %al,%eax
  801531:	50                   	push   %eax
  801532:	ff 75 0c             	pushl  0xc(%ebp)
  801535:	e8 83 fa ff ff       	call   800fbd <strchr>
  80153a:	83 c4 08             	add    $0x8,%esp
  80153d:	85 c0                	test   %eax,%eax
  80153f:	75 d3                	jne    801514 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801541:	8b 45 08             	mov    0x8(%ebp),%eax
  801544:	8a 00                	mov    (%eax),%al
  801546:	84 c0                	test   %al,%al
  801548:	74 5a                	je     8015a4 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80154a:	8b 45 14             	mov    0x14(%ebp),%eax
  80154d:	8b 00                	mov    (%eax),%eax
  80154f:	83 f8 0f             	cmp    $0xf,%eax
  801552:	75 07                	jne    80155b <strsplit+0x6c>
		{
			return 0;
  801554:	b8 00 00 00 00       	mov    $0x0,%eax
  801559:	eb 66                	jmp    8015c1 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80155b:	8b 45 14             	mov    0x14(%ebp),%eax
  80155e:	8b 00                	mov    (%eax),%eax
  801560:	8d 48 01             	lea    0x1(%eax),%ecx
  801563:	8b 55 14             	mov    0x14(%ebp),%edx
  801566:	89 0a                	mov    %ecx,(%edx)
  801568:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80156f:	8b 45 10             	mov    0x10(%ebp),%eax
  801572:	01 c2                	add    %eax,%edx
  801574:	8b 45 08             	mov    0x8(%ebp),%eax
  801577:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801579:	eb 03                	jmp    80157e <strsplit+0x8f>
			string++;
  80157b:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80157e:	8b 45 08             	mov    0x8(%ebp),%eax
  801581:	8a 00                	mov    (%eax),%al
  801583:	84 c0                	test   %al,%al
  801585:	74 8b                	je     801512 <strsplit+0x23>
  801587:	8b 45 08             	mov    0x8(%ebp),%eax
  80158a:	8a 00                	mov    (%eax),%al
  80158c:	0f be c0             	movsbl %al,%eax
  80158f:	50                   	push   %eax
  801590:	ff 75 0c             	pushl  0xc(%ebp)
  801593:	e8 25 fa ff ff       	call   800fbd <strchr>
  801598:	83 c4 08             	add    $0x8,%esp
  80159b:	85 c0                	test   %eax,%eax
  80159d:	74 dc                	je     80157b <strsplit+0x8c>
			string++;
	}
  80159f:	e9 6e ff ff ff       	jmp    801512 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8015a4:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8015a5:	8b 45 14             	mov    0x14(%ebp),%eax
  8015a8:	8b 00                	mov    (%eax),%eax
  8015aa:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015b1:	8b 45 10             	mov    0x10(%ebp),%eax
  8015b4:	01 d0                	add    %edx,%eax
  8015b6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8015bc:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8015c1:	c9                   	leave  
  8015c2:	c3                   	ret    

008015c3 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8015c3:	55                   	push   %ebp
  8015c4:	89 e5                	mov    %esp,%ebp
  8015c6:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8015c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8015cc:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8015cf:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8015d6:	eb 4a                	jmp    801622 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8015d8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015db:	8b 45 08             	mov    0x8(%ebp),%eax
  8015de:	01 c2                	add    %eax,%edx
  8015e0:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015e3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015e6:	01 c8                	add    %ecx,%eax
  8015e8:	8a 00                	mov    (%eax),%al
  8015ea:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8015ec:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015ef:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015f2:	01 d0                	add    %edx,%eax
  8015f4:	8a 00                	mov    (%eax),%al
  8015f6:	3c 40                	cmp    $0x40,%al
  8015f8:	7e 25                	jle    80161f <str2lower+0x5c>
  8015fa:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015fd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801600:	01 d0                	add    %edx,%eax
  801602:	8a 00                	mov    (%eax),%al
  801604:	3c 5a                	cmp    $0x5a,%al
  801606:	7f 17                	jg     80161f <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801608:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80160b:	8b 45 08             	mov    0x8(%ebp),%eax
  80160e:	01 d0                	add    %edx,%eax
  801610:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801613:	8b 55 08             	mov    0x8(%ebp),%edx
  801616:	01 ca                	add    %ecx,%edx
  801618:	8a 12                	mov    (%edx),%dl
  80161a:	83 c2 20             	add    $0x20,%edx
  80161d:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80161f:	ff 45 fc             	incl   -0x4(%ebp)
  801622:	ff 75 0c             	pushl  0xc(%ebp)
  801625:	e8 01 f8 ff ff       	call   800e2b <strlen>
  80162a:	83 c4 04             	add    $0x4,%esp
  80162d:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801630:	7f a6                	jg     8015d8 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801632:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801635:	c9                   	leave  
  801636:	c3                   	ret    

00801637 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801637:	55                   	push   %ebp
  801638:	89 e5                	mov    %esp,%ebp
  80163a:	57                   	push   %edi
  80163b:	56                   	push   %esi
  80163c:	53                   	push   %ebx
  80163d:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801640:	8b 45 08             	mov    0x8(%ebp),%eax
  801643:	8b 55 0c             	mov    0xc(%ebp),%edx
  801646:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801649:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80164c:	8b 7d 18             	mov    0x18(%ebp),%edi
  80164f:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801652:	cd 30                	int    $0x30
  801654:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801657:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80165a:	83 c4 10             	add    $0x10,%esp
  80165d:	5b                   	pop    %ebx
  80165e:	5e                   	pop    %esi
  80165f:	5f                   	pop    %edi
  801660:	5d                   	pop    %ebp
  801661:	c3                   	ret    

00801662 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801662:	55                   	push   %ebp
  801663:	89 e5                	mov    %esp,%ebp
  801665:	83 ec 04             	sub    $0x4,%esp
  801668:	8b 45 10             	mov    0x10(%ebp),%eax
  80166b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80166e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801671:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801675:	8b 45 08             	mov    0x8(%ebp),%eax
  801678:	6a 00                	push   $0x0
  80167a:	51                   	push   %ecx
  80167b:	52                   	push   %edx
  80167c:	ff 75 0c             	pushl  0xc(%ebp)
  80167f:	50                   	push   %eax
  801680:	6a 00                	push   $0x0
  801682:	e8 b0 ff ff ff       	call   801637 <syscall>
  801687:	83 c4 18             	add    $0x18,%esp
}
  80168a:	90                   	nop
  80168b:	c9                   	leave  
  80168c:	c3                   	ret    

0080168d <sys_cgetc>:

int
sys_cgetc(void)
{
  80168d:	55                   	push   %ebp
  80168e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801690:	6a 00                	push   $0x0
  801692:	6a 00                	push   $0x0
  801694:	6a 00                	push   $0x0
  801696:	6a 00                	push   $0x0
  801698:	6a 00                	push   $0x0
  80169a:	6a 02                	push   $0x2
  80169c:	e8 96 ff ff ff       	call   801637 <syscall>
  8016a1:	83 c4 18             	add    $0x18,%esp
}
  8016a4:	c9                   	leave  
  8016a5:	c3                   	ret    

008016a6 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8016a6:	55                   	push   %ebp
  8016a7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8016a9:	6a 00                	push   $0x0
  8016ab:	6a 00                	push   $0x0
  8016ad:	6a 00                	push   $0x0
  8016af:	6a 00                	push   $0x0
  8016b1:	6a 00                	push   $0x0
  8016b3:	6a 03                	push   $0x3
  8016b5:	e8 7d ff ff ff       	call   801637 <syscall>
  8016ba:	83 c4 18             	add    $0x18,%esp
}
  8016bd:	90                   	nop
  8016be:	c9                   	leave  
  8016bf:	c3                   	ret    

008016c0 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8016c0:	55                   	push   %ebp
  8016c1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8016c3:	6a 00                	push   $0x0
  8016c5:	6a 00                	push   $0x0
  8016c7:	6a 00                	push   $0x0
  8016c9:	6a 00                	push   $0x0
  8016cb:	6a 00                	push   $0x0
  8016cd:	6a 04                	push   $0x4
  8016cf:	e8 63 ff ff ff       	call   801637 <syscall>
  8016d4:	83 c4 18             	add    $0x18,%esp
}
  8016d7:	90                   	nop
  8016d8:	c9                   	leave  
  8016d9:	c3                   	ret    

008016da <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8016da:	55                   	push   %ebp
  8016db:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8016dd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e3:	6a 00                	push   $0x0
  8016e5:	6a 00                	push   $0x0
  8016e7:	6a 00                	push   $0x0
  8016e9:	52                   	push   %edx
  8016ea:	50                   	push   %eax
  8016eb:	6a 08                	push   $0x8
  8016ed:	e8 45 ff ff ff       	call   801637 <syscall>
  8016f2:	83 c4 18             	add    $0x18,%esp
}
  8016f5:	c9                   	leave  
  8016f6:	c3                   	ret    

008016f7 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8016f7:	55                   	push   %ebp
  8016f8:	89 e5                	mov    %esp,%ebp
  8016fa:	56                   	push   %esi
  8016fb:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8016fc:	8b 75 18             	mov    0x18(%ebp),%esi
  8016ff:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801702:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801705:	8b 55 0c             	mov    0xc(%ebp),%edx
  801708:	8b 45 08             	mov    0x8(%ebp),%eax
  80170b:	56                   	push   %esi
  80170c:	53                   	push   %ebx
  80170d:	51                   	push   %ecx
  80170e:	52                   	push   %edx
  80170f:	50                   	push   %eax
  801710:	6a 09                	push   $0x9
  801712:	e8 20 ff ff ff       	call   801637 <syscall>
  801717:	83 c4 18             	add    $0x18,%esp
}
  80171a:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80171d:	5b                   	pop    %ebx
  80171e:	5e                   	pop    %esi
  80171f:	5d                   	pop    %ebp
  801720:	c3                   	ret    

00801721 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801721:	55                   	push   %ebp
  801722:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801724:	6a 00                	push   $0x0
  801726:	6a 00                	push   $0x0
  801728:	6a 00                	push   $0x0
  80172a:	6a 00                	push   $0x0
  80172c:	ff 75 08             	pushl  0x8(%ebp)
  80172f:	6a 0a                	push   $0xa
  801731:	e8 01 ff ff ff       	call   801637 <syscall>
  801736:	83 c4 18             	add    $0x18,%esp
}
  801739:	c9                   	leave  
  80173a:	c3                   	ret    

0080173b <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80173b:	55                   	push   %ebp
  80173c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80173e:	6a 00                	push   $0x0
  801740:	6a 00                	push   $0x0
  801742:	6a 00                	push   $0x0
  801744:	ff 75 0c             	pushl  0xc(%ebp)
  801747:	ff 75 08             	pushl  0x8(%ebp)
  80174a:	6a 0b                	push   $0xb
  80174c:	e8 e6 fe ff ff       	call   801637 <syscall>
  801751:	83 c4 18             	add    $0x18,%esp
}
  801754:	c9                   	leave  
  801755:	c3                   	ret    

00801756 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801756:	55                   	push   %ebp
  801757:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801759:	6a 00                	push   $0x0
  80175b:	6a 00                	push   $0x0
  80175d:	6a 00                	push   $0x0
  80175f:	6a 00                	push   $0x0
  801761:	6a 00                	push   $0x0
  801763:	6a 0c                	push   $0xc
  801765:	e8 cd fe ff ff       	call   801637 <syscall>
  80176a:	83 c4 18             	add    $0x18,%esp
}
  80176d:	c9                   	leave  
  80176e:	c3                   	ret    

0080176f <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80176f:	55                   	push   %ebp
  801770:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801772:	6a 00                	push   $0x0
  801774:	6a 00                	push   $0x0
  801776:	6a 00                	push   $0x0
  801778:	6a 00                	push   $0x0
  80177a:	6a 00                	push   $0x0
  80177c:	6a 0d                	push   $0xd
  80177e:	e8 b4 fe ff ff       	call   801637 <syscall>
  801783:	83 c4 18             	add    $0x18,%esp
}
  801786:	c9                   	leave  
  801787:	c3                   	ret    

00801788 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801788:	55                   	push   %ebp
  801789:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80178b:	6a 00                	push   $0x0
  80178d:	6a 00                	push   $0x0
  80178f:	6a 00                	push   $0x0
  801791:	6a 00                	push   $0x0
  801793:	6a 00                	push   $0x0
  801795:	6a 0e                	push   $0xe
  801797:	e8 9b fe ff ff       	call   801637 <syscall>
  80179c:	83 c4 18             	add    $0x18,%esp
}
  80179f:	c9                   	leave  
  8017a0:	c3                   	ret    

008017a1 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8017a1:	55                   	push   %ebp
  8017a2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8017a4:	6a 00                	push   $0x0
  8017a6:	6a 00                	push   $0x0
  8017a8:	6a 00                	push   $0x0
  8017aa:	6a 00                	push   $0x0
  8017ac:	6a 00                	push   $0x0
  8017ae:	6a 0f                	push   $0xf
  8017b0:	e8 82 fe ff ff       	call   801637 <syscall>
  8017b5:	83 c4 18             	add    $0x18,%esp
}
  8017b8:	c9                   	leave  
  8017b9:	c3                   	ret    

008017ba <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8017ba:	55                   	push   %ebp
  8017bb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8017bd:	6a 00                	push   $0x0
  8017bf:	6a 00                	push   $0x0
  8017c1:	6a 00                	push   $0x0
  8017c3:	6a 00                	push   $0x0
  8017c5:	ff 75 08             	pushl  0x8(%ebp)
  8017c8:	6a 10                	push   $0x10
  8017ca:	e8 68 fe ff ff       	call   801637 <syscall>
  8017cf:	83 c4 18             	add    $0x18,%esp
}
  8017d2:	c9                   	leave  
  8017d3:	c3                   	ret    

008017d4 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8017d4:	55                   	push   %ebp
  8017d5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8017d7:	6a 00                	push   $0x0
  8017d9:	6a 00                	push   $0x0
  8017db:	6a 00                	push   $0x0
  8017dd:	6a 00                	push   $0x0
  8017df:	6a 00                	push   $0x0
  8017e1:	6a 11                	push   $0x11
  8017e3:	e8 4f fe ff ff       	call   801637 <syscall>
  8017e8:	83 c4 18             	add    $0x18,%esp
}
  8017eb:	90                   	nop
  8017ec:	c9                   	leave  
  8017ed:	c3                   	ret    

008017ee <sys_cputc>:

void
sys_cputc(const char c)
{
  8017ee:	55                   	push   %ebp
  8017ef:	89 e5                	mov    %esp,%ebp
  8017f1:	83 ec 04             	sub    $0x4,%esp
  8017f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8017fa:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8017fe:	6a 00                	push   $0x0
  801800:	6a 00                	push   $0x0
  801802:	6a 00                	push   $0x0
  801804:	6a 00                	push   $0x0
  801806:	50                   	push   %eax
  801807:	6a 01                	push   $0x1
  801809:	e8 29 fe ff ff       	call   801637 <syscall>
  80180e:	83 c4 18             	add    $0x18,%esp
}
  801811:	90                   	nop
  801812:	c9                   	leave  
  801813:	c3                   	ret    

00801814 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801814:	55                   	push   %ebp
  801815:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801817:	6a 00                	push   $0x0
  801819:	6a 00                	push   $0x0
  80181b:	6a 00                	push   $0x0
  80181d:	6a 00                	push   $0x0
  80181f:	6a 00                	push   $0x0
  801821:	6a 14                	push   $0x14
  801823:	e8 0f fe ff ff       	call   801637 <syscall>
  801828:	83 c4 18             	add    $0x18,%esp
}
  80182b:	90                   	nop
  80182c:	c9                   	leave  
  80182d:	c3                   	ret    

0080182e <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80182e:	55                   	push   %ebp
  80182f:	89 e5                	mov    %esp,%ebp
  801831:	83 ec 04             	sub    $0x4,%esp
  801834:	8b 45 10             	mov    0x10(%ebp),%eax
  801837:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80183a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80183d:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801841:	8b 45 08             	mov    0x8(%ebp),%eax
  801844:	6a 00                	push   $0x0
  801846:	51                   	push   %ecx
  801847:	52                   	push   %edx
  801848:	ff 75 0c             	pushl  0xc(%ebp)
  80184b:	50                   	push   %eax
  80184c:	6a 15                	push   $0x15
  80184e:	e8 e4 fd ff ff       	call   801637 <syscall>
  801853:	83 c4 18             	add    $0x18,%esp
}
  801856:	c9                   	leave  
  801857:	c3                   	ret    

00801858 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801858:	55                   	push   %ebp
  801859:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80185b:	8b 55 10             	mov    0x10(%ebp),%edx
  80185e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801861:	6a 00                	push   $0x0
  801863:	6a 00                	push   $0x0
  801865:	52                   	push   %edx
  801866:	50                   	push   %eax
  801867:	ff 75 08             	pushl  0x8(%ebp)
  80186a:	6a 16                	push   $0x16
  80186c:	e8 c6 fd ff ff       	call   801637 <syscall>
  801871:	83 c4 18             	add    $0x18,%esp
}
  801874:	c9                   	leave  
  801875:	c3                   	ret    

00801876 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801876:	55                   	push   %ebp
  801877:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801879:	8b 55 0c             	mov    0xc(%ebp),%edx
  80187c:	8b 45 08             	mov    0x8(%ebp),%eax
  80187f:	6a 00                	push   $0x0
  801881:	6a 00                	push   $0x0
  801883:	6a 00                	push   $0x0
  801885:	52                   	push   %edx
  801886:	50                   	push   %eax
  801887:	6a 17                	push   $0x17
  801889:	e8 a9 fd ff ff       	call   801637 <syscall>
  80188e:	83 c4 18             	add    $0x18,%esp
}
  801891:	c9                   	leave  
  801892:	c3                   	ret    

00801893 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801893:	55                   	push   %ebp
  801894:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801896:	8b 55 0c             	mov    0xc(%ebp),%edx
  801899:	8b 45 08             	mov    0x8(%ebp),%eax
  80189c:	6a 00                	push   $0x0
  80189e:	6a 00                	push   $0x0
  8018a0:	6a 00                	push   $0x0
  8018a2:	52                   	push   %edx
  8018a3:	50                   	push   %eax
  8018a4:	6a 18                	push   $0x18
  8018a6:	e8 8c fd ff ff       	call   801637 <syscall>
  8018ab:	83 c4 18             	add    $0x18,%esp
}
  8018ae:	c9                   	leave  
  8018af:	c3                   	ret    

008018b0 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8018b0:	55                   	push   %ebp
  8018b1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8018b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8018b6:	6a 00                	push   $0x0
  8018b8:	ff 75 14             	pushl  0x14(%ebp)
  8018bb:	ff 75 10             	pushl  0x10(%ebp)
  8018be:	ff 75 0c             	pushl  0xc(%ebp)
  8018c1:	50                   	push   %eax
  8018c2:	6a 19                	push   $0x19
  8018c4:	e8 6e fd ff ff       	call   801637 <syscall>
  8018c9:	83 c4 18             	add    $0x18,%esp
}
  8018cc:	c9                   	leave  
  8018cd:	c3                   	ret    

008018ce <sys_run_env>:

void sys_run_env(int32 envId)
{
  8018ce:	55                   	push   %ebp
  8018cf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8018d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8018d4:	6a 00                	push   $0x0
  8018d6:	6a 00                	push   $0x0
  8018d8:	6a 00                	push   $0x0
  8018da:	6a 00                	push   $0x0
  8018dc:	50                   	push   %eax
  8018dd:	6a 1a                	push   $0x1a
  8018df:	e8 53 fd ff ff       	call   801637 <syscall>
  8018e4:	83 c4 18             	add    $0x18,%esp
}
  8018e7:	90                   	nop
  8018e8:	c9                   	leave  
  8018e9:	c3                   	ret    

008018ea <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8018ea:	55                   	push   %ebp
  8018eb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8018ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8018f0:	6a 00                	push   $0x0
  8018f2:	6a 00                	push   $0x0
  8018f4:	6a 00                	push   $0x0
  8018f6:	6a 00                	push   $0x0
  8018f8:	50                   	push   %eax
  8018f9:	6a 1b                	push   $0x1b
  8018fb:	e8 37 fd ff ff       	call   801637 <syscall>
  801900:	83 c4 18             	add    $0x18,%esp
}
  801903:	c9                   	leave  
  801904:	c3                   	ret    

00801905 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801905:	55                   	push   %ebp
  801906:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801908:	6a 00                	push   $0x0
  80190a:	6a 00                	push   $0x0
  80190c:	6a 00                	push   $0x0
  80190e:	6a 00                	push   $0x0
  801910:	6a 00                	push   $0x0
  801912:	6a 05                	push   $0x5
  801914:	e8 1e fd ff ff       	call   801637 <syscall>
  801919:	83 c4 18             	add    $0x18,%esp
}
  80191c:	c9                   	leave  
  80191d:	c3                   	ret    

0080191e <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80191e:	55                   	push   %ebp
  80191f:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801921:	6a 00                	push   $0x0
  801923:	6a 00                	push   $0x0
  801925:	6a 00                	push   $0x0
  801927:	6a 00                	push   $0x0
  801929:	6a 00                	push   $0x0
  80192b:	6a 06                	push   $0x6
  80192d:	e8 05 fd ff ff       	call   801637 <syscall>
  801932:	83 c4 18             	add    $0x18,%esp
}
  801935:	c9                   	leave  
  801936:	c3                   	ret    

00801937 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801937:	55                   	push   %ebp
  801938:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80193a:	6a 00                	push   $0x0
  80193c:	6a 00                	push   $0x0
  80193e:	6a 00                	push   $0x0
  801940:	6a 00                	push   $0x0
  801942:	6a 00                	push   $0x0
  801944:	6a 07                	push   $0x7
  801946:	e8 ec fc ff ff       	call   801637 <syscall>
  80194b:	83 c4 18             	add    $0x18,%esp
}
  80194e:	c9                   	leave  
  80194f:	c3                   	ret    

00801950 <sys_exit_env>:


void sys_exit_env(void)
{
  801950:	55                   	push   %ebp
  801951:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801953:	6a 00                	push   $0x0
  801955:	6a 00                	push   $0x0
  801957:	6a 00                	push   $0x0
  801959:	6a 00                	push   $0x0
  80195b:	6a 00                	push   $0x0
  80195d:	6a 1c                	push   $0x1c
  80195f:	e8 d3 fc ff ff       	call   801637 <syscall>
  801964:	83 c4 18             	add    $0x18,%esp
}
  801967:	90                   	nop
  801968:	c9                   	leave  
  801969:	c3                   	ret    

0080196a <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80196a:	55                   	push   %ebp
  80196b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80196d:	6a 00                	push   $0x0
  80196f:	6a 00                	push   $0x0
  801971:	ff 75 10             	pushl  0x10(%ebp)
  801974:	ff 75 0c             	pushl  0xc(%ebp)
  801977:	ff 75 08             	pushl  0x8(%ebp)
  80197a:	6a 13                	push   $0x13
  80197c:	e8 b6 fc ff ff       	call   801637 <syscall>
  801981:	83 c4 18             	add    $0x18,%esp
	return ;
  801984:	90                   	nop
}
  801985:	c9                   	leave  
  801986:	c3                   	ret    

00801987 <sys_rcr2>:
uint32 sys_rcr2()
{
  801987:	55                   	push   %ebp
  801988:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80198a:	6a 00                	push   $0x0
  80198c:	6a 00                	push   $0x0
  80198e:	6a 00                	push   $0x0
  801990:	6a 00                	push   $0x0
  801992:	6a 00                	push   $0x0
  801994:	6a 1e                	push   $0x1e
  801996:	e8 9c fc ff ff       	call   801637 <syscall>
  80199b:	83 c4 18             	add    $0x18,%esp
}
  80199e:	c9                   	leave  
  80199f:	c3                   	ret    

008019a0 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8019a0:	55                   	push   %ebp
  8019a1:	89 e5                	mov    %esp,%ebp
  8019a3:	83 ec 04             	sub    $0x4,%esp
  8019a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8019a9:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8019ac:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8019b0:	6a 00                	push   $0x0
  8019b2:	6a 00                	push   $0x0
  8019b4:	6a 00                	push   $0x0
  8019b6:	6a 00                	push   $0x0
  8019b8:	50                   	push   %eax
  8019b9:	6a 1f                	push   $0x1f
  8019bb:	e8 77 fc ff ff       	call   801637 <syscall>
  8019c0:	83 c4 18             	add    $0x18,%esp
	return ;
  8019c3:	90                   	nop
}
  8019c4:	c9                   	leave  
  8019c5:	c3                   	ret    

008019c6 <rsttst>:
void rsttst()
{
  8019c6:	55                   	push   %ebp
  8019c7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8019c9:	6a 00                	push   $0x0
  8019cb:	6a 00                	push   $0x0
  8019cd:	6a 00                	push   $0x0
  8019cf:	6a 00                	push   $0x0
  8019d1:	6a 00                	push   $0x0
  8019d3:	6a 21                	push   $0x21
  8019d5:	e8 5d fc ff ff       	call   801637 <syscall>
  8019da:	83 c4 18             	add    $0x18,%esp
	return ;
  8019dd:	90                   	nop
}
  8019de:	c9                   	leave  
  8019df:	c3                   	ret    

008019e0 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8019e0:	55                   	push   %ebp
  8019e1:	89 e5                	mov    %esp,%ebp
  8019e3:	83 ec 04             	sub    $0x4,%esp
  8019e6:	8b 45 14             	mov    0x14(%ebp),%eax
  8019e9:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8019ec:	8b 55 18             	mov    0x18(%ebp),%edx
  8019ef:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8019f3:	52                   	push   %edx
  8019f4:	50                   	push   %eax
  8019f5:	ff 75 10             	pushl  0x10(%ebp)
  8019f8:	ff 75 0c             	pushl  0xc(%ebp)
  8019fb:	ff 75 08             	pushl  0x8(%ebp)
  8019fe:	6a 20                	push   $0x20
  801a00:	e8 32 fc ff ff       	call   801637 <syscall>
  801a05:	83 c4 18             	add    $0x18,%esp
	return ;
  801a08:	90                   	nop
}
  801a09:	c9                   	leave  
  801a0a:	c3                   	ret    

00801a0b <chktst>:
void chktst(uint32 n)
{
  801a0b:	55                   	push   %ebp
  801a0c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801a0e:	6a 00                	push   $0x0
  801a10:	6a 00                	push   $0x0
  801a12:	6a 00                	push   $0x0
  801a14:	6a 00                	push   $0x0
  801a16:	ff 75 08             	pushl  0x8(%ebp)
  801a19:	6a 22                	push   $0x22
  801a1b:	e8 17 fc ff ff       	call   801637 <syscall>
  801a20:	83 c4 18             	add    $0x18,%esp
	return ;
  801a23:	90                   	nop
}
  801a24:	c9                   	leave  
  801a25:	c3                   	ret    

00801a26 <inctst>:

void inctst()
{
  801a26:	55                   	push   %ebp
  801a27:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801a29:	6a 00                	push   $0x0
  801a2b:	6a 00                	push   $0x0
  801a2d:	6a 00                	push   $0x0
  801a2f:	6a 00                	push   $0x0
  801a31:	6a 00                	push   $0x0
  801a33:	6a 23                	push   $0x23
  801a35:	e8 fd fb ff ff       	call   801637 <syscall>
  801a3a:	83 c4 18             	add    $0x18,%esp
	return ;
  801a3d:	90                   	nop
}
  801a3e:	c9                   	leave  
  801a3f:	c3                   	ret    

00801a40 <gettst>:
uint32 gettst()
{
  801a40:	55                   	push   %ebp
  801a41:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801a43:	6a 00                	push   $0x0
  801a45:	6a 00                	push   $0x0
  801a47:	6a 00                	push   $0x0
  801a49:	6a 00                	push   $0x0
  801a4b:	6a 00                	push   $0x0
  801a4d:	6a 24                	push   $0x24
  801a4f:	e8 e3 fb ff ff       	call   801637 <syscall>
  801a54:	83 c4 18             	add    $0x18,%esp
}
  801a57:	c9                   	leave  
  801a58:	c3                   	ret    

00801a59 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801a59:	55                   	push   %ebp
  801a5a:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801a5c:	6a 00                	push   $0x0
  801a5e:	6a 00                	push   $0x0
  801a60:	6a 00                	push   $0x0
  801a62:	6a 00                	push   $0x0
  801a64:	6a 00                	push   $0x0
  801a66:	6a 25                	push   $0x25
  801a68:	e8 ca fb ff ff       	call   801637 <syscall>
  801a6d:	83 c4 18             	add    $0x18,%esp
  801a70:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801a75:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801a7a:	c9                   	leave  
  801a7b:	c3                   	ret    

00801a7c <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801a7c:	55                   	push   %ebp
  801a7d:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801a7f:	8b 45 08             	mov    0x8(%ebp),%eax
  801a82:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801a87:	6a 00                	push   $0x0
  801a89:	6a 00                	push   $0x0
  801a8b:	6a 00                	push   $0x0
  801a8d:	6a 00                	push   $0x0
  801a8f:	ff 75 08             	pushl  0x8(%ebp)
  801a92:	6a 26                	push   $0x26
  801a94:	e8 9e fb ff ff       	call   801637 <syscall>
  801a99:	83 c4 18             	add    $0x18,%esp
	return ;
  801a9c:	90                   	nop
}
  801a9d:	c9                   	leave  
  801a9e:	c3                   	ret    

00801a9f <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801a9f:	55                   	push   %ebp
  801aa0:	89 e5                	mov    %esp,%ebp
  801aa2:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801aa3:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801aa6:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801aa9:	8b 55 0c             	mov    0xc(%ebp),%edx
  801aac:	8b 45 08             	mov    0x8(%ebp),%eax
  801aaf:	6a 00                	push   $0x0
  801ab1:	53                   	push   %ebx
  801ab2:	51                   	push   %ecx
  801ab3:	52                   	push   %edx
  801ab4:	50                   	push   %eax
  801ab5:	6a 27                	push   $0x27
  801ab7:	e8 7b fb ff ff       	call   801637 <syscall>
  801abc:	83 c4 18             	add    $0x18,%esp
}
  801abf:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801ac2:	c9                   	leave  
  801ac3:	c3                   	ret    

00801ac4 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801ac4:	55                   	push   %ebp
  801ac5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801ac7:	8b 55 0c             	mov    0xc(%ebp),%edx
  801aca:	8b 45 08             	mov    0x8(%ebp),%eax
  801acd:	6a 00                	push   $0x0
  801acf:	6a 00                	push   $0x0
  801ad1:	6a 00                	push   $0x0
  801ad3:	52                   	push   %edx
  801ad4:	50                   	push   %eax
  801ad5:	6a 28                	push   $0x28
  801ad7:	e8 5b fb ff ff       	call   801637 <syscall>
  801adc:	83 c4 18             	add    $0x18,%esp
}
  801adf:	c9                   	leave  
  801ae0:	c3                   	ret    

00801ae1 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801ae1:	55                   	push   %ebp
  801ae2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801ae4:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801ae7:	8b 55 0c             	mov    0xc(%ebp),%edx
  801aea:	8b 45 08             	mov    0x8(%ebp),%eax
  801aed:	6a 00                	push   $0x0
  801aef:	51                   	push   %ecx
  801af0:	ff 75 10             	pushl  0x10(%ebp)
  801af3:	52                   	push   %edx
  801af4:	50                   	push   %eax
  801af5:	6a 29                	push   $0x29
  801af7:	e8 3b fb ff ff       	call   801637 <syscall>
  801afc:	83 c4 18             	add    $0x18,%esp
}
  801aff:	c9                   	leave  
  801b00:	c3                   	ret    

00801b01 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801b01:	55                   	push   %ebp
  801b02:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801b04:	6a 00                	push   $0x0
  801b06:	6a 00                	push   $0x0
  801b08:	ff 75 10             	pushl  0x10(%ebp)
  801b0b:	ff 75 0c             	pushl  0xc(%ebp)
  801b0e:	ff 75 08             	pushl  0x8(%ebp)
  801b11:	6a 12                	push   $0x12
  801b13:	e8 1f fb ff ff       	call   801637 <syscall>
  801b18:	83 c4 18             	add    $0x18,%esp
	return ;
  801b1b:	90                   	nop
}
  801b1c:	c9                   	leave  
  801b1d:	c3                   	ret    

00801b1e <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801b1e:	55                   	push   %ebp
  801b1f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801b21:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b24:	8b 45 08             	mov    0x8(%ebp),%eax
  801b27:	6a 00                	push   $0x0
  801b29:	6a 00                	push   $0x0
  801b2b:	6a 00                	push   $0x0
  801b2d:	52                   	push   %edx
  801b2e:	50                   	push   %eax
  801b2f:	6a 2a                	push   $0x2a
  801b31:	e8 01 fb ff ff       	call   801637 <syscall>
  801b36:	83 c4 18             	add    $0x18,%esp
	return;
  801b39:	90                   	nop
}
  801b3a:	c9                   	leave  
  801b3b:	c3                   	ret    

00801b3c <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801b3c:	55                   	push   %ebp
  801b3d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801b3f:	6a 00                	push   $0x0
  801b41:	6a 00                	push   $0x0
  801b43:	6a 00                	push   $0x0
  801b45:	6a 00                	push   $0x0
  801b47:	6a 00                	push   $0x0
  801b49:	6a 2b                	push   $0x2b
  801b4b:	e8 e7 fa ff ff       	call   801637 <syscall>
  801b50:	83 c4 18             	add    $0x18,%esp
}
  801b53:	c9                   	leave  
  801b54:	c3                   	ret    

00801b55 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801b55:	55                   	push   %ebp
  801b56:	89 e5                	mov    %esp,%ebp
  801b58:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801b5b:	83 ec 04             	sub    $0x4,%esp
  801b5e:	68 28 2b 80 00       	push   $0x802b28
  801b63:	68 0a 01 00 00       	push   $0x10a
  801b68:	68 38 2b 80 00       	push   $0x802b38
  801b6d:	e8 12 e9 ff ff       	call   800484 <_panic>

00801b72 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801b72:	55                   	push   %ebp
  801b73:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801b75:	6a 00                	push   $0x0
  801b77:	6a 00                	push   $0x0
  801b79:	6a 00                	push   $0x0
  801b7b:	ff 75 0c             	pushl  0xc(%ebp)
  801b7e:	ff 75 08             	pushl  0x8(%ebp)
  801b81:	6a 33                	push   $0x33
  801b83:	e8 af fa ff ff       	call   801637 <syscall>
  801b88:	83 c4 18             	add    $0x18,%esp
	return;
  801b8b:	90                   	nop
}
  801b8c:	c9                   	leave  
  801b8d:	c3                   	ret    

00801b8e <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801b8e:	55                   	push   %ebp
  801b8f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801b91:	6a 00                	push   $0x0
  801b93:	6a 00                	push   $0x0
  801b95:	6a 00                	push   $0x0
  801b97:	ff 75 0c             	pushl  0xc(%ebp)
  801b9a:	ff 75 08             	pushl  0x8(%ebp)
  801b9d:	6a 34                	push   $0x34
  801b9f:	e8 93 fa ff ff       	call   801637 <syscall>
  801ba4:	83 c4 18             	add    $0x18,%esp
	return ;
  801ba7:	90                   	nop
}
  801ba8:	c9                   	leave  
  801ba9:	c3                   	ret    

00801baa <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  801baa:	55                   	push   %ebp
  801bab:	89 e5                	mov    %esp,%ebp
  801bad:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  801bb0:	8b 55 08             	mov    0x8(%ebp),%edx
  801bb3:	89 d0                	mov    %edx,%eax
  801bb5:	c1 e0 02             	shl    $0x2,%eax
  801bb8:	01 d0                	add    %edx,%eax
  801bba:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801bc1:	01 d0                	add    %edx,%eax
  801bc3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801bca:	01 d0                	add    %edx,%eax
  801bcc:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801bd3:	01 d0                	add    %edx,%eax
  801bd5:	c1 e0 04             	shl    $0x4,%eax
  801bd8:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  801bdb:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801be2:	0f 31                	rdtsc  
  801be4:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801be7:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801bea:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801bed:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801bf0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801bf3:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801bf6:	eb 46                	jmp    801c3e <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801bf8:	0f 31                	rdtsc  
  801bfa:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801bfd:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801c00:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801c03:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801c06:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801c09:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  801c0c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801c0f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c12:	29 c2                	sub    %eax,%edx
  801c14:	89 d0                	mov    %edx,%eax
  801c16:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  801c19:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801c1c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c1f:	89 d1                	mov    %edx,%ecx
  801c21:	29 c1                	sub    %eax,%ecx
  801c23:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801c26:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c29:	39 c2                	cmp    %eax,%edx
  801c2b:	0f 97 c0             	seta   %al
  801c2e:	0f b6 c0             	movzbl %al,%eax
  801c31:	29 c1                	sub    %eax,%ecx
  801c33:	89 c8                	mov    %ecx,%eax
  801c35:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  801c38:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c3b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801c3e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c41:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801c44:	72 b2                	jb     801bf8 <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  801c46:	90                   	nop
  801c47:	c9                   	leave  
  801c48:	c3                   	ret    

00801c49 <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  801c49:	55                   	push   %ebp
  801c4a:	89 e5                	mov    %esp,%ebp
  801c4c:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  801c4f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  801c56:	eb 03                	jmp    801c5b <busy_wait+0x12>
  801c58:	ff 45 fc             	incl   -0x4(%ebp)
  801c5b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c5e:	3b 45 08             	cmp    0x8(%ebp),%eax
  801c61:	72 f5                	jb     801c58 <busy_wait+0xf>
	return i;
  801c63:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801c66:	c9                   	leave  
  801c67:	c3                   	ret    

00801c68 <ipc_create_data_message>:
#include<inc/error.h>

/********************/
/*User IPC Functions*/
/********************/
int ipc_create_data_message(uint8 *data, uint16 length, struct Message *msg) {
  801c68:	55                   	push   %ebp
  801c69:	89 e5                	mov    %esp,%ebp
  801c6b:	83 ec 14             	sub    $0x14,%esp
  801c6e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c71:	66 89 45 ec          	mov    %ax,-0x14(%ebp)
	//TODO: [PROJECT'26.IM#4] IPC#1 - [1] ipc_create_data_message
	//Your code is here
	//Comment the following line
	//panic("ipc_create_data_message() is not implemented yet...!!");
	//Note: msg is a return param (passed by reference)
	if(msg== NULL)return E_MB_OPER_FAILED;
  801c75:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801c79:	75 07                	jne    801c82 <ipc_create_data_message+0x1a>
  801c7b:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801c80:	eb 68                	jmp    801cea <ipc_create_data_message+0x82>
	if(length > MSG_MAX_SIZE) return E_MB_INV_MSG;
  801c82:	66 81 7d ec 80 00    	cmpw   $0x80,-0x14(%ebp)
  801c88:	76 07                	jbe    801c91 <ipc_create_data_message+0x29>
  801c8a:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  801c8f:	eb 59                	jmp    801cea <ipc_create_data_message+0x82>
	if(length>0 && data==NULL) return E_MB_INV_MSG;
  801c91:	66 83 7d ec 00       	cmpw   $0x0,-0x14(%ebp)
  801c96:	74 0d                	je     801ca5 <ipc_create_data_message+0x3d>
  801c98:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801c9c:	75 07                	jne    801ca5 <ipc_create_data_message+0x3d>
  801c9e:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  801ca3:	eb 45                	jmp    801cea <ipc_create_data_message+0x82>
	msg->type =MSG_DATA;
  801ca5:	8b 45 10             	mov    0x10(%ebp),%eax
  801ca8:	c6 40 08 01          	movb   $0x1,0x8(%eax)
	msg->length = length;
  801cac:	8b 55 10             	mov    0x10(%ebp),%edx
  801caf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801cb2:	66 89 82 89 00 00 00 	mov    %ax,0x89(%edx)
	for(int i =0; i<length;i++)msg->data[i]=data[i];
  801cb9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801cc0:	eb 1a                	jmp    801cdc <ipc_create_data_message+0x74>
  801cc2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801cc5:	8b 45 08             	mov    0x8(%ebp),%eax
  801cc8:	01 d0                	add    %edx,%eax
  801cca:	8a 00                	mov    (%eax),%al
  801ccc:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801ccf:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801cd2:	01 ca                	add    %ecx,%edx
  801cd4:	83 c2 09             	add    $0x9,%edx
  801cd7:	88 02                	mov    %al,(%edx)
  801cd9:	ff 45 fc             	incl   -0x4(%ebp)
  801cdc:	0f b7 45 ec          	movzwl -0x14(%ebp),%eax
  801ce0:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801ce3:	7f dd                	jg     801cc2 <ipc_create_data_message+0x5a>
	return 0;
  801ce5:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801cea:	c9                   	leave  
  801ceb:	c3                   	ret    

00801cec <ipc_send>:


int ipc_send(uint32 destMailboxHandle, struct Message *msg) {
  801cec:	55                   	push   %ebp
  801ced:	89 e5                	mov    %esp,%ebp
  801cef:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [4] ipc_send
	//Your code is here
	//Comment the following line
	//panic("ipc_send() is not implemented yet...!!");
	if(msg==NULL)return E_MB_OPER_FAILED;
  801cf2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801cf6:	75 07                	jne    801cff <ipc_send+0x13>
  801cf8:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801cfd:	eb 6b                	jmp    801d6a <ipc_send+0x7e>
	if(msg->type==MSG_DATA && msg->length>MSG_MAX_SIZE) return E_MB_OPER_FAILED;
  801cff:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d02:	8a 40 08             	mov    0x8(%eax),%al
  801d05:	3c 01                	cmp    $0x1,%al
  801d07:	75 17                	jne    801d20 <ipc_send+0x34>
  801d09:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d0c:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801d13:	66 3d 80 00          	cmp    $0x80,%ax
  801d17:	76 07                	jbe    801d20 <ipc_send+0x34>
  801d19:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d1e:	eb 4a                	jmp    801d6a <ipc_send+0x7e>
	if(msg->senderID!=myEnv->env_id) return E_MB_OPER_FAILED;
  801d20:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d23:	8b 10                	mov    (%eax),%edx
  801d25:	a1 20 30 80 00       	mov    0x803020,%eax
  801d2a:	8b 00                	mov    (%eax),%eax
  801d2c:	39 c2                	cmp    %eax,%edx
  801d2e:	74 07                	je     801d37 <ipc_send+0x4b>
  801d30:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d35:	eb 33                	jmp    801d6a <ipc_send+0x7e>
	int Elro;
	Elro=sys_ipc_send(destMailboxHandle,msg);
  801d37:	83 ec 08             	sub    $0x8,%esp
  801d3a:	ff 75 0c             	pushl  0xc(%ebp)
  801d3d:	ff 75 08             	pushl  0x8(%ebp)
  801d40:	e8 f6 02 00 00       	call   80203b <sys_ipc_send>
  801d45:	83 c4 10             	add    $0x10,%esp
  801d48:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(Elro<0) panic("ipcSend failed");
  801d4b:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801d4f:	79 14                	jns    801d65 <ipc_send+0x79>
  801d51:	83 ec 04             	sub    $0x4,%esp
  801d54:	68 48 2b 80 00       	push   $0x802b48
  801d59:	6a 29                	push   $0x29
  801d5b:	68 57 2b 80 00       	push   $0x802b57
  801d60:	e8 1f e7 ff ff       	call   800484 <_panic>
	return 0;
  801d65:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801d6a:	c9                   	leave  
  801d6b:	c3                   	ret    

00801d6c <ipc_receive>:


int ipc_receive(uint32 srcMailboxHandle, struct Message *msg) {
  801d6c:	55                   	push   %ebp
  801d6d:	89 e5                	mov    %esp,%ebp
  801d6f:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [6] ipc_receive
	//Your code is here
	//Comment the following line
	//panic("ipc_receive() is not implemented yet...!!");
	if(msg == NULL)return E_MB_OPER_FAILED;
  801d72:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801d76:	75 07                	jne    801d7f <ipc_receive+0x13>
  801d78:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d7d:	eb 6d                	jmp    801dec <ipc_receive+0x80>
	if(msg->length>MSG_MAX_SIZE) return E_MB_OPER_FAILED;
  801d7f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d82:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801d89:	66 3d 80 00          	cmp    $0x80,%ax
  801d8d:	76 07                	jbe    801d96 <ipc_receive+0x2a>
  801d8f:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d94:	eb 56                	jmp    801dec <ipc_receive+0x80>
	if((msg->receiverID!= myEnv->env_id)&&(msg->receiverID!=UINT_MAX)) return E_MB_OPER_FAILED;
  801d96:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d99:	8b 50 04             	mov    0x4(%eax),%edx
  801d9c:	a1 20 30 80 00       	mov    0x803020,%eax
  801da1:	8b 00                	mov    (%eax),%eax
  801da3:	39 c2                	cmp    %eax,%edx
  801da5:	74 12                	je     801db9 <ipc_receive+0x4d>
  801da7:	8b 45 0c             	mov    0xc(%ebp),%eax
  801daa:	8b 40 04             	mov    0x4(%eax),%eax
  801dad:	83 f8 ff             	cmp    $0xffffffff,%eax
  801db0:	74 07                	je     801db9 <ipc_receive+0x4d>
  801db2:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801db7:	eb 33                	jmp    801dec <ipc_receive+0x80>
	int Elroo;
	Elroo=sys_ipc_receive(srcMailboxHandle,msg);
  801db9:	83 ec 08             	sub    $0x8,%esp
  801dbc:	ff 75 0c             	pushl  0xc(%ebp)
  801dbf:	ff 75 08             	pushl  0x8(%ebp)
  801dc2:	e8 96 02 00 00       	call   80205d <sys_ipc_receive>
  801dc7:	83 c4 10             	add    $0x10,%esp
  801dca:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(Elroo < 0) panic("ipcReceive failed");
  801dcd:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801dd1:	79 14                	jns    801de7 <ipc_receive+0x7b>
  801dd3:	83 ec 04             	sub    $0x4,%esp
  801dd6:	68 61 2b 80 00       	push   $0x802b61
  801ddb:	6a 38                	push   $0x38
  801ddd:	68 57 2b 80 00       	push   $0x802b57
  801de2:	e8 9d e6 ff ff       	call   800484 <_panic>
	return 0;
  801de7:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801dec:	c9                   	leave  
  801ded:	c3                   	ret    

00801dee <ipc_broadcast>:

int ipc_broadcast(uint32 destMailboxHandle, struct Message *msg) {
  801dee:	55                   	push   %ebp
  801def:	89 e5                	mov    %esp,%ebp
  801df1:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#5] IPC#2 - [6] ipc_broadcast
	//Your code is here
	//Comment the following line
	//panic("ipc_broadcast() is not implemented yet...!!");
    if(msg==NULL || (msg->type==MSG_DATA && msg->length>MSG_MAX_SIZE)) return E_MB_OPER_FAILED;
  801df4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801df8:	74 1a                	je     801e14 <ipc_broadcast+0x26>
  801dfa:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dfd:	8a 40 08             	mov    0x8(%eax),%al
  801e00:	3c 01                	cmp    $0x1,%al
  801e02:	75 17                	jne    801e1b <ipc_broadcast+0x2d>
  801e04:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e07:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801e0e:	66 3d 80 00          	cmp    $0x80,%ax
  801e12:	76 07                	jbe    801e1b <ipc_broadcast+0x2d>
  801e14:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801e19:	eb 53                	jmp    801e6e <ipc_broadcast+0x80>
    if(msg->senderID!=myEnv->env_id || msg->receiverID!=UINT_MAX) return E_MB_OPER_FAILED;
  801e1b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e1e:	8b 10                	mov    (%eax),%edx
  801e20:	a1 20 30 80 00       	mov    0x803020,%eax
  801e25:	8b 00                	mov    (%eax),%eax
  801e27:	39 c2                	cmp    %eax,%edx
  801e29:	75 0b                	jne    801e36 <ipc_broadcast+0x48>
  801e2b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e2e:	8b 40 04             	mov    0x4(%eax),%eax
  801e31:	83 f8 ff             	cmp    $0xffffffff,%eax
  801e34:	74 07                	je     801e3d <ipc_broadcast+0x4f>
  801e36:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801e3b:	eb 31                	jmp    801e6e <ipc_broadcast+0x80>
    int x=sys_ipc_broadcast(destMailboxHandle,msg);
  801e3d:	83 ec 08             	sub    $0x8,%esp
  801e40:	ff 75 0c             	pushl  0xc(%ebp)
  801e43:	ff 75 08             	pushl  0x8(%ebp)
  801e46:	e8 34 02 00 00       	call   80207f <sys_ipc_broadcast>
  801e4b:	83 c4 10             	add    $0x10,%esp
  801e4e:	89 45 f4             	mov    %eax,-0xc(%ebp)
    if(x<0) panic("error in broadcast");
  801e51:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801e55:	79 14                	jns    801e6b <ipc_broadcast+0x7d>
  801e57:	83 ec 04             	sub    $0x4,%esp
  801e5a:	68 73 2b 80 00       	push   $0x802b73
  801e5f:	6a 44                	push   $0x44
  801e61:	68 57 2b 80 00       	push   $0x802b57
  801e66:	e8 19 e6 ff ff       	call   800484 <_panic>
    return x;
  801e6b:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801e6e:	c9                   	leave  
  801e6f:	c3                   	ret    

00801e70 <ipc_create_mailbox>:
/******************************************************************************/
//TODO: [PROJECT'26.IM#5] IPC#2 - [0] GIVEN FUNCTIONS
int ipc_create_mailbox(char *mailboxName)
{
  801e70:	55                   	push   %ebp
  801e71:	89 e5                	mov    %esp,%ebp
  801e73:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  801e76:	a1 20 30 80 00       	mov    0x803020,%eax
  801e7b:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  801e81:	83 f8 20             	cmp    $0x20,%eax
  801e84:	75 21                	jne    801ea7 <ipc_create_mailbox+0x37>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't create more\n", myEnv->env_id);
  801e86:	a1 20 30 80 00       	mov    0x803020,%eax
  801e8b:	8b 00                	mov    (%eax),%eax
  801e8d:	83 ec 04             	sub    $0x4,%esp
  801e90:	50                   	push   %eax
  801e91:	68 88 2b 80 00       	push   $0x802b88
  801e96:	6a 7c                	push   $0x7c
  801e98:	e8 e2 e8 ff ff       	call   80077f <cprintf_colored>
  801e9d:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801ea0:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801ea5:	eb 21                	jmp    801ec8 <ipc_create_mailbox+0x58>
	}
	//2. Call sys_ipc_create_mailbox()
	int ret = sys_ipc_create_mailbox(mailboxName);
  801ea7:	83 ec 0c             	sub    $0xc,%esp
  801eaa:	ff 75 08             	pushl  0x8(%ebp)
  801ead:	e8 48 01 00 00       	call   801ffa <sys_ipc_create_mailbox>
  801eb2:	83 c4 10             	add    $0x10,%esp
  801eb5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//3. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  801eb8:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801ebc:	79 07                	jns    801ec5 <ipc_create_mailbox+0x55>
  801ebe:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801ec3:	eb 03                	jmp    801ec8 <ipc_create_mailbox+0x58>
	return ret;
  801ec5:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801ec8:	c9                   	leave  
  801ec9:	c3                   	ret    

00801eca <ipc_delete_mailbox>:
int ipc_delete_mailbox(uint32 mailboxHandle)
{
  801eca:	55                   	push   %ebp
  801ecb:	89 e5                	mov    %esp,%ebp
  801ecd:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_delete_mailbox()
	int ret = sys_ipc_delete_mailbox(mailboxHandle);
  801ed0:	83 ec 0c             	sub    $0xc,%esp
  801ed3:	ff 75 08             	pushl  0x8(%ebp)
  801ed6:	e8 40 01 00 00       	call   80201b <sys_ipc_delete_mailbox>
  801edb:	83 c4 10             	add    $0x10,%esp
  801ede:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  801ee1:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801ee5:	79 07                	jns    801eee <ipc_delete_mailbox+0x24>
  801ee7:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801eec:	eb 05                	jmp    801ef3 <ipc_delete_mailbox+0x29>
	return 0;
  801eee:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801ef3:	c9                   	leave  
  801ef4:	c3                   	ret    

00801ef5 <ipc_connect>:
int ipc_connect(uint32 ownerID, char *mailboxName, uint8 connectType)
{
  801ef5:	55                   	push   %ebp
  801ef6:	89 e5                	mov    %esp,%ebp
  801ef8:	83 ec 28             	sub    $0x28,%esp
  801efb:	8b 45 10             	mov    0x10(%ebp),%eax
  801efe:	88 45 e4             	mov    %al,-0x1c(%ebp)
	//panic("not implemented yet!");
	//1. If type = MB_OWNER, print error message and return E_MB_OPER_FAILED
	if (connectType == MB_OWNER)
  801f01:	80 7d e4 01          	cmpb   $0x1,-0x1c(%ebp)
  801f05:	75 21                	jne    801f28 <ipc_connect+0x33>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] is already the owner of %x mailbox! can't connect to it\n", myEnv->env_id, mailboxName);
  801f07:	a1 20 30 80 00       	mov    0x803020,%eax
  801f0c:	8b 00                	mov    (%eax),%eax
  801f0e:	ff 75 0c             	pushl  0xc(%ebp)
  801f11:	50                   	push   %eax
  801f12:	68 bc 2b 80 00       	push   $0x802bbc
  801f17:	6a 7c                	push   $0x7c
  801f19:	e8 61 e8 ff ff       	call   80077f <cprintf_colored>
  801f1e:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801f21:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801f26:	eb 5a                	jmp    801f82 <ipc_connect+0x8d>
	}
	//2. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  801f28:	a1 20 30 80 00       	mov    0x803020,%eax
  801f2d:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  801f33:	83 f8 20             	cmp    $0x20,%eax
  801f36:	75 21                	jne    801f59 <ipc_connect+0x64>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't connect more\n", myEnv->env_id);
  801f38:	a1 20 30 80 00       	mov    0x803020,%eax
  801f3d:	8b 00                	mov    (%eax),%eax
  801f3f:	83 ec 04             	sub    $0x4,%esp
  801f42:	50                   	push   %eax
  801f43:	68 fc 2b 80 00       	push   $0x802bfc
  801f48:	6a 7c                	push   $0x7c
  801f4a:	e8 30 e8 ff ff       	call   80077f <cprintf_colored>
  801f4f:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801f52:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801f57:	eb 29                	jmp    801f82 <ipc_connect+0x8d>
	}
	//3. Call sys_ipc_connect()
	int ret = sys_ipc_connect(ownerID, mailboxName, connectType);
  801f59:	0f b6 45 e4          	movzbl -0x1c(%ebp),%eax
  801f5d:	83 ec 04             	sub    $0x4,%esp
  801f60:	50                   	push   %eax
  801f61:	ff 75 0c             	pushl  0xc(%ebp)
  801f64:	ff 75 08             	pushl  0x8(%ebp)
  801f67:	e8 43 00 00 00       	call   801faf <sys_ipc_connect>
  801f6c:	83 c4 10             	add    $0x10,%esp
  801f6f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//4. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  801f72:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801f76:	79 07                	jns    801f7f <ipc_connect+0x8a>
  801f78:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801f7d:	eb 03                	jmp    801f82 <ipc_connect+0x8d>
		return ret;
  801f7f:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801f82:	c9                   	leave  
  801f83:	c3                   	ret    

00801f84 <ipc_disconnect>:

int ipc_disconnect(uint32 mailboxHandle)
{
  801f84:	55                   	push   %ebp
  801f85:	89 e5                	mov    %esp,%ebp
  801f87:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_disconnect()
	int ret = sys_ipc_disconnect(mailboxHandle);
  801f8a:	83 ec 0c             	sub    $0xc,%esp
  801f8d:	ff 75 08             	pushl  0x8(%ebp)
  801f90:	e8 45 00 00 00       	call   801fda <sys_ipc_disconnect>
  801f95:	83 c4 10             	add    $0x10,%esp
  801f98:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  801f9b:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801f9f:	79 07                	jns    801fa8 <ipc_disconnect+0x24>
  801fa1:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801fa6:	eb 05                	jmp    801fad <ipc_disconnect+0x29>
	return 0;
  801fa8:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801fad:	c9                   	leave  
  801fae:	c3                   	ret    

00801faf <sys_ipc_connect>:

/***********************/
/*User IPC System Calls*/
/***********************/
int sys_ipc_connect(uint32 ownerID, char *mailboxName, uint8 type)
{
  801faf:	55                   	push   %ebp
  801fb0:	89 e5                	mov    %esp,%ebp
  801fb2:	83 ec 18             	sub    $0x18,%esp
  801fb5:	8b 45 10             	mov    0x10(%ebp),%eax
  801fb8:	88 45 f4             	mov    %al,-0xc(%ebp)
	return syscall(SYS_ipc_connect, ownerID, (uint32)mailboxName, (uint32)type, 0, 0);
  801fbb:	0f b6 55 f4          	movzbl -0xc(%ebp),%edx
  801fbf:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fc2:	83 ec 08             	sub    $0x8,%esp
  801fc5:	6a 00                	push   $0x0
  801fc7:	6a 00                	push   $0x0
  801fc9:	52                   	push   %edx
  801fca:	50                   	push   %eax
  801fcb:	ff 75 08             	pushl  0x8(%ebp)
  801fce:	6a 2c                	push   $0x2c
  801fd0:	e8 62 f6 ff ff       	call   801637 <syscall>
  801fd5:	83 c4 20             	add    $0x20,%esp
}
  801fd8:	c9                   	leave  
  801fd9:	c3                   	ret    

00801fda <sys_ipc_disconnect>:
int sys_ipc_disconnect(uint32 mailboxHandle)
{
  801fda:	55                   	push   %ebp
  801fdb:	89 e5                	mov    %esp,%ebp
  801fdd:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_disconnect, mailboxHandle, 0, 0, 0, 0);
  801fe0:	83 ec 08             	sub    $0x8,%esp
  801fe3:	6a 00                	push   $0x0
  801fe5:	6a 00                	push   $0x0
  801fe7:	6a 00                	push   $0x0
  801fe9:	6a 00                	push   $0x0
  801feb:	ff 75 08             	pushl  0x8(%ebp)
  801fee:	6a 2d                	push   $0x2d
  801ff0:	e8 42 f6 ff ff       	call   801637 <syscall>
  801ff5:	83 c4 20             	add    $0x20,%esp
}
  801ff8:	c9                   	leave  
  801ff9:	c3                   	ret    

00801ffa <sys_ipc_create_mailbox>:
int sys_ipc_create_mailbox(char *mailboxName)
{
  801ffa:	55                   	push   %ebp
  801ffb:	89 e5                	mov    %esp,%ebp
  801ffd:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_create_mailbox, (uint32)mailboxName, 0, 0, 0, 0);
  802000:	8b 45 08             	mov    0x8(%ebp),%eax
  802003:	83 ec 08             	sub    $0x8,%esp
  802006:	6a 00                	push   $0x0
  802008:	6a 00                	push   $0x0
  80200a:	6a 00                	push   $0x0
  80200c:	6a 00                	push   $0x0
  80200e:	50                   	push   %eax
  80200f:	6a 2e                	push   $0x2e
  802011:	e8 21 f6 ff ff       	call   801637 <syscall>
  802016:	83 c4 20             	add    $0x20,%esp
}
  802019:	c9                   	leave  
  80201a:	c3                   	ret    

0080201b <sys_ipc_delete_mailbox>:
int sys_ipc_delete_mailbox(uint32 mailboxHandle)
{
  80201b:	55                   	push   %ebp
  80201c:	89 e5                	mov    %esp,%ebp
  80201e:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_delete_mailbox, mailboxHandle, 0, 0, 0, 0);
  802021:	83 ec 08             	sub    $0x8,%esp
  802024:	6a 00                	push   $0x0
  802026:	6a 00                	push   $0x0
  802028:	6a 00                	push   $0x0
  80202a:	6a 00                	push   $0x0
  80202c:	ff 75 08             	pushl  0x8(%ebp)
  80202f:	6a 2f                	push   $0x2f
  802031:	e8 01 f6 ff ff       	call   801637 <syscall>
  802036:	83 c4 20             	add    $0x20,%esp
}
  802039:	c9                   	leave  
  80203a:	c3                   	ret    

0080203b <sys_ipc_send>:
int sys_ipc_send(uint32 destMailboxHandle, struct Message *msg)
{
  80203b:	55                   	push   %ebp
  80203c:	89 e5                	mov    %esp,%ebp
  80203e:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_send, destMailboxHandle, (uint32)msg, 0, 0, 0);
  802041:	8b 45 0c             	mov    0xc(%ebp),%eax
  802044:	83 ec 08             	sub    $0x8,%esp
  802047:	6a 00                	push   $0x0
  802049:	6a 00                	push   $0x0
  80204b:	6a 00                	push   $0x0
  80204d:	50                   	push   %eax
  80204e:	ff 75 08             	pushl  0x8(%ebp)
  802051:	6a 30                	push   $0x30
  802053:	e8 df f5 ff ff       	call   801637 <syscall>
  802058:	83 c4 20             	add    $0x20,%esp
}
  80205b:	c9                   	leave  
  80205c:	c3                   	ret    

0080205d <sys_ipc_receive>:
int sys_ipc_receive(uint32 srcMailboxHandle, struct Message *msg)
{
  80205d:	55                   	push   %ebp
  80205e:	89 e5                	mov    %esp,%ebp
  802060:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_receive, srcMailboxHandle, (uint32)msg, 0, 0, 0);
  802063:	8b 45 0c             	mov    0xc(%ebp),%eax
  802066:	83 ec 08             	sub    $0x8,%esp
  802069:	6a 00                	push   $0x0
  80206b:	6a 00                	push   $0x0
  80206d:	6a 00                	push   $0x0
  80206f:	50                   	push   %eax
  802070:	ff 75 08             	pushl  0x8(%ebp)
  802073:	6a 31                	push   $0x31
  802075:	e8 bd f5 ff ff       	call   801637 <syscall>
  80207a:	83 c4 20             	add    $0x20,%esp
}
  80207d:	c9                   	leave  
  80207e:	c3                   	ret    

0080207f <sys_ipc_broadcast>:
int sys_ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  80207f:	55                   	push   %ebp
  802080:	89 e5                	mov    %esp,%ebp
  802082:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_broadcast, destMailboxHandle, (uint32)msg, 0, 0, 0);
  802085:	8b 45 0c             	mov    0xc(%ebp),%eax
  802088:	83 ec 08             	sub    $0x8,%esp
  80208b:	6a 00                	push   $0x0
  80208d:	6a 00                	push   $0x0
  80208f:	6a 00                	push   $0x0
  802091:	50                   	push   %eax
  802092:	ff 75 08             	pushl  0x8(%ebp)
  802095:	6a 32                	push   $0x32
  802097:	e8 9b f5 ff ff       	call   801637 <syscall>
  80209c:	83 c4 20             	add    $0x20,%esp
}
  80209f:	c9                   	leave  
  8020a0:	c3                   	ret    
  8020a1:	66 90                	xchg   %ax,%ax
  8020a3:	90                   	nop

008020a4 <__udivdi3>:
  8020a4:	55                   	push   %ebp
  8020a5:	57                   	push   %edi
  8020a6:	56                   	push   %esi
  8020a7:	53                   	push   %ebx
  8020a8:	83 ec 1c             	sub    $0x1c,%esp
  8020ab:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8020af:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8020b3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8020b7:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8020bb:	89 ca                	mov    %ecx,%edx
  8020bd:	89 f8                	mov    %edi,%eax
  8020bf:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8020c3:	85 f6                	test   %esi,%esi
  8020c5:	75 2d                	jne    8020f4 <__udivdi3+0x50>
  8020c7:	39 cf                	cmp    %ecx,%edi
  8020c9:	77 65                	ja     802130 <__udivdi3+0x8c>
  8020cb:	89 fd                	mov    %edi,%ebp
  8020cd:	85 ff                	test   %edi,%edi
  8020cf:	75 0b                	jne    8020dc <__udivdi3+0x38>
  8020d1:	b8 01 00 00 00       	mov    $0x1,%eax
  8020d6:	31 d2                	xor    %edx,%edx
  8020d8:	f7 f7                	div    %edi
  8020da:	89 c5                	mov    %eax,%ebp
  8020dc:	31 d2                	xor    %edx,%edx
  8020de:	89 c8                	mov    %ecx,%eax
  8020e0:	f7 f5                	div    %ebp
  8020e2:	89 c1                	mov    %eax,%ecx
  8020e4:	89 d8                	mov    %ebx,%eax
  8020e6:	f7 f5                	div    %ebp
  8020e8:	89 cf                	mov    %ecx,%edi
  8020ea:	89 fa                	mov    %edi,%edx
  8020ec:	83 c4 1c             	add    $0x1c,%esp
  8020ef:	5b                   	pop    %ebx
  8020f0:	5e                   	pop    %esi
  8020f1:	5f                   	pop    %edi
  8020f2:	5d                   	pop    %ebp
  8020f3:	c3                   	ret    
  8020f4:	39 ce                	cmp    %ecx,%esi
  8020f6:	77 28                	ja     802120 <__udivdi3+0x7c>
  8020f8:	0f bd fe             	bsr    %esi,%edi
  8020fb:	83 f7 1f             	xor    $0x1f,%edi
  8020fe:	75 40                	jne    802140 <__udivdi3+0x9c>
  802100:	39 ce                	cmp    %ecx,%esi
  802102:	72 0a                	jb     80210e <__udivdi3+0x6a>
  802104:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802108:	0f 87 9e 00 00 00    	ja     8021ac <__udivdi3+0x108>
  80210e:	b8 01 00 00 00       	mov    $0x1,%eax
  802113:	89 fa                	mov    %edi,%edx
  802115:	83 c4 1c             	add    $0x1c,%esp
  802118:	5b                   	pop    %ebx
  802119:	5e                   	pop    %esi
  80211a:	5f                   	pop    %edi
  80211b:	5d                   	pop    %ebp
  80211c:	c3                   	ret    
  80211d:	8d 76 00             	lea    0x0(%esi),%esi
  802120:	31 ff                	xor    %edi,%edi
  802122:	31 c0                	xor    %eax,%eax
  802124:	89 fa                	mov    %edi,%edx
  802126:	83 c4 1c             	add    $0x1c,%esp
  802129:	5b                   	pop    %ebx
  80212a:	5e                   	pop    %esi
  80212b:	5f                   	pop    %edi
  80212c:	5d                   	pop    %ebp
  80212d:	c3                   	ret    
  80212e:	66 90                	xchg   %ax,%ax
  802130:	89 d8                	mov    %ebx,%eax
  802132:	f7 f7                	div    %edi
  802134:	31 ff                	xor    %edi,%edi
  802136:	89 fa                	mov    %edi,%edx
  802138:	83 c4 1c             	add    $0x1c,%esp
  80213b:	5b                   	pop    %ebx
  80213c:	5e                   	pop    %esi
  80213d:	5f                   	pop    %edi
  80213e:	5d                   	pop    %ebp
  80213f:	c3                   	ret    
  802140:	bd 20 00 00 00       	mov    $0x20,%ebp
  802145:	89 eb                	mov    %ebp,%ebx
  802147:	29 fb                	sub    %edi,%ebx
  802149:	89 f9                	mov    %edi,%ecx
  80214b:	d3 e6                	shl    %cl,%esi
  80214d:	89 c5                	mov    %eax,%ebp
  80214f:	88 d9                	mov    %bl,%cl
  802151:	d3 ed                	shr    %cl,%ebp
  802153:	89 e9                	mov    %ebp,%ecx
  802155:	09 f1                	or     %esi,%ecx
  802157:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80215b:	89 f9                	mov    %edi,%ecx
  80215d:	d3 e0                	shl    %cl,%eax
  80215f:	89 c5                	mov    %eax,%ebp
  802161:	89 d6                	mov    %edx,%esi
  802163:	88 d9                	mov    %bl,%cl
  802165:	d3 ee                	shr    %cl,%esi
  802167:	89 f9                	mov    %edi,%ecx
  802169:	d3 e2                	shl    %cl,%edx
  80216b:	8b 44 24 08          	mov    0x8(%esp),%eax
  80216f:	88 d9                	mov    %bl,%cl
  802171:	d3 e8                	shr    %cl,%eax
  802173:	09 c2                	or     %eax,%edx
  802175:	89 d0                	mov    %edx,%eax
  802177:	89 f2                	mov    %esi,%edx
  802179:	f7 74 24 0c          	divl   0xc(%esp)
  80217d:	89 d6                	mov    %edx,%esi
  80217f:	89 c3                	mov    %eax,%ebx
  802181:	f7 e5                	mul    %ebp
  802183:	39 d6                	cmp    %edx,%esi
  802185:	72 19                	jb     8021a0 <__udivdi3+0xfc>
  802187:	74 0b                	je     802194 <__udivdi3+0xf0>
  802189:	89 d8                	mov    %ebx,%eax
  80218b:	31 ff                	xor    %edi,%edi
  80218d:	e9 58 ff ff ff       	jmp    8020ea <__udivdi3+0x46>
  802192:	66 90                	xchg   %ax,%ax
  802194:	8b 54 24 08          	mov    0x8(%esp),%edx
  802198:	89 f9                	mov    %edi,%ecx
  80219a:	d3 e2                	shl    %cl,%edx
  80219c:	39 c2                	cmp    %eax,%edx
  80219e:	73 e9                	jae    802189 <__udivdi3+0xe5>
  8021a0:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8021a3:	31 ff                	xor    %edi,%edi
  8021a5:	e9 40 ff ff ff       	jmp    8020ea <__udivdi3+0x46>
  8021aa:	66 90                	xchg   %ax,%ax
  8021ac:	31 c0                	xor    %eax,%eax
  8021ae:	e9 37 ff ff ff       	jmp    8020ea <__udivdi3+0x46>
  8021b3:	90                   	nop

008021b4 <__umoddi3>:
  8021b4:	55                   	push   %ebp
  8021b5:	57                   	push   %edi
  8021b6:	56                   	push   %esi
  8021b7:	53                   	push   %ebx
  8021b8:	83 ec 1c             	sub    $0x1c,%esp
  8021bb:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8021bf:	8b 74 24 34          	mov    0x34(%esp),%esi
  8021c3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8021c7:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8021cb:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8021cf:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8021d3:	89 f3                	mov    %esi,%ebx
  8021d5:	89 fa                	mov    %edi,%edx
  8021d7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8021db:	89 34 24             	mov    %esi,(%esp)
  8021de:	85 c0                	test   %eax,%eax
  8021e0:	75 1a                	jne    8021fc <__umoddi3+0x48>
  8021e2:	39 f7                	cmp    %esi,%edi
  8021e4:	0f 86 a2 00 00 00    	jbe    80228c <__umoddi3+0xd8>
  8021ea:	89 c8                	mov    %ecx,%eax
  8021ec:	89 f2                	mov    %esi,%edx
  8021ee:	f7 f7                	div    %edi
  8021f0:	89 d0                	mov    %edx,%eax
  8021f2:	31 d2                	xor    %edx,%edx
  8021f4:	83 c4 1c             	add    $0x1c,%esp
  8021f7:	5b                   	pop    %ebx
  8021f8:	5e                   	pop    %esi
  8021f9:	5f                   	pop    %edi
  8021fa:	5d                   	pop    %ebp
  8021fb:	c3                   	ret    
  8021fc:	39 f0                	cmp    %esi,%eax
  8021fe:	0f 87 ac 00 00 00    	ja     8022b0 <__umoddi3+0xfc>
  802204:	0f bd e8             	bsr    %eax,%ebp
  802207:	83 f5 1f             	xor    $0x1f,%ebp
  80220a:	0f 84 ac 00 00 00    	je     8022bc <__umoddi3+0x108>
  802210:	bf 20 00 00 00       	mov    $0x20,%edi
  802215:	29 ef                	sub    %ebp,%edi
  802217:	89 fe                	mov    %edi,%esi
  802219:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  80221d:	89 e9                	mov    %ebp,%ecx
  80221f:	d3 e0                	shl    %cl,%eax
  802221:	89 d7                	mov    %edx,%edi
  802223:	89 f1                	mov    %esi,%ecx
  802225:	d3 ef                	shr    %cl,%edi
  802227:	09 c7                	or     %eax,%edi
  802229:	89 e9                	mov    %ebp,%ecx
  80222b:	d3 e2                	shl    %cl,%edx
  80222d:	89 14 24             	mov    %edx,(%esp)
  802230:	89 d8                	mov    %ebx,%eax
  802232:	d3 e0                	shl    %cl,%eax
  802234:	89 c2                	mov    %eax,%edx
  802236:	8b 44 24 08          	mov    0x8(%esp),%eax
  80223a:	d3 e0                	shl    %cl,%eax
  80223c:	89 44 24 04          	mov    %eax,0x4(%esp)
  802240:	8b 44 24 08          	mov    0x8(%esp),%eax
  802244:	89 f1                	mov    %esi,%ecx
  802246:	d3 e8                	shr    %cl,%eax
  802248:	09 d0                	or     %edx,%eax
  80224a:	d3 eb                	shr    %cl,%ebx
  80224c:	89 da                	mov    %ebx,%edx
  80224e:	f7 f7                	div    %edi
  802250:	89 d3                	mov    %edx,%ebx
  802252:	f7 24 24             	mull   (%esp)
  802255:	89 c6                	mov    %eax,%esi
  802257:	89 d1                	mov    %edx,%ecx
  802259:	39 d3                	cmp    %edx,%ebx
  80225b:	0f 82 87 00 00 00    	jb     8022e8 <__umoddi3+0x134>
  802261:	0f 84 91 00 00 00    	je     8022f8 <__umoddi3+0x144>
  802267:	8b 54 24 04          	mov    0x4(%esp),%edx
  80226b:	29 f2                	sub    %esi,%edx
  80226d:	19 cb                	sbb    %ecx,%ebx
  80226f:	89 d8                	mov    %ebx,%eax
  802271:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802275:	d3 e0                	shl    %cl,%eax
  802277:	89 e9                	mov    %ebp,%ecx
  802279:	d3 ea                	shr    %cl,%edx
  80227b:	09 d0                	or     %edx,%eax
  80227d:	89 e9                	mov    %ebp,%ecx
  80227f:	d3 eb                	shr    %cl,%ebx
  802281:	89 da                	mov    %ebx,%edx
  802283:	83 c4 1c             	add    $0x1c,%esp
  802286:	5b                   	pop    %ebx
  802287:	5e                   	pop    %esi
  802288:	5f                   	pop    %edi
  802289:	5d                   	pop    %ebp
  80228a:	c3                   	ret    
  80228b:	90                   	nop
  80228c:	89 fd                	mov    %edi,%ebp
  80228e:	85 ff                	test   %edi,%edi
  802290:	75 0b                	jne    80229d <__umoddi3+0xe9>
  802292:	b8 01 00 00 00       	mov    $0x1,%eax
  802297:	31 d2                	xor    %edx,%edx
  802299:	f7 f7                	div    %edi
  80229b:	89 c5                	mov    %eax,%ebp
  80229d:	89 f0                	mov    %esi,%eax
  80229f:	31 d2                	xor    %edx,%edx
  8022a1:	f7 f5                	div    %ebp
  8022a3:	89 c8                	mov    %ecx,%eax
  8022a5:	f7 f5                	div    %ebp
  8022a7:	89 d0                	mov    %edx,%eax
  8022a9:	e9 44 ff ff ff       	jmp    8021f2 <__umoddi3+0x3e>
  8022ae:	66 90                	xchg   %ax,%ax
  8022b0:	89 c8                	mov    %ecx,%eax
  8022b2:	89 f2                	mov    %esi,%edx
  8022b4:	83 c4 1c             	add    $0x1c,%esp
  8022b7:	5b                   	pop    %ebx
  8022b8:	5e                   	pop    %esi
  8022b9:	5f                   	pop    %edi
  8022ba:	5d                   	pop    %ebp
  8022bb:	c3                   	ret    
  8022bc:	3b 04 24             	cmp    (%esp),%eax
  8022bf:	72 06                	jb     8022c7 <__umoddi3+0x113>
  8022c1:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8022c5:	77 0f                	ja     8022d6 <__umoddi3+0x122>
  8022c7:	89 f2                	mov    %esi,%edx
  8022c9:	29 f9                	sub    %edi,%ecx
  8022cb:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8022cf:	89 14 24             	mov    %edx,(%esp)
  8022d2:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8022d6:	8b 44 24 04          	mov    0x4(%esp),%eax
  8022da:	8b 14 24             	mov    (%esp),%edx
  8022dd:	83 c4 1c             	add    $0x1c,%esp
  8022e0:	5b                   	pop    %ebx
  8022e1:	5e                   	pop    %esi
  8022e2:	5f                   	pop    %edi
  8022e3:	5d                   	pop    %ebp
  8022e4:	c3                   	ret    
  8022e5:	8d 76 00             	lea    0x0(%esi),%esi
  8022e8:	2b 04 24             	sub    (%esp),%eax
  8022eb:	19 fa                	sbb    %edi,%edx
  8022ed:	89 d1                	mov    %edx,%ecx
  8022ef:	89 c6                	mov    %eax,%esi
  8022f1:	e9 71 ff ff ff       	jmp    802267 <__umoddi3+0xb3>
  8022f6:	66 90                	xchg   %ax,%ax
  8022f8:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8022fc:	72 ea                	jb     8022e8 <__umoddi3+0x134>
  8022fe:	89 d9                	mov    %ebx,%ecx
  802300:	e9 62 ff ff ff       	jmp    802267 <__umoddi3+0xb3>
