
obj/user/ipc1_0:     file format elf32-i386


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
  800031:	e8 02 03 00 00       	call   800338 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#include <inc/lib.h>
#include <inc/ipc.h>
extern volatile bool printStats;

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	57                   	push   %edi
  80003c:	56                   	push   %esi
  80003d:	53                   	push   %ebx
  80003e:	81 ec 7c 01 00 00    	sub    $0x17c,%esp
	printStats = 0;
  800044:	c7 05 00 30 80 00 00 	movl   $0x0,0x803000
  80004b:	00 00 00 
	rsttst();
  80004e:	e8 a3 1a 00 00       	call   801af6 <rsttst>
	int ret;
	struct Message msg1 ;

	//Env ID
	int envID = myEnv->env_id;
  800053:	a1 20 30 80 00       	mov    0x803020,%eax
  800058:	8b 00                	mov    (%eax),%eax
  80005a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	char myID[NAMELEN];
	ltostr(envID, myID);
  80005d:	83 ec 08             	sub    $0x8,%esp
  800060:	8d 85 05 ff ff ff    	lea    -0xfb(%ebp),%eax
  800066:	50                   	push   %eax
  800067:	ff 75 e4             	pushl  -0x1c(%ebp)
  80006a:	e8 41 14 00 00       	call   8014b0 <ltostr>
  80006f:	83 c4 10             	add    $0x10,%esp

	//Temporarily set senderID & receiverID to the current Env
	int32 envIdSender = envID;
  800072:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800075:	89 45 e0             	mov    %eax,-0x20(%ebp)
	int32 envIdReceiver = envID;
  800078:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80007b:	89 45 dc             	mov    %eax,-0x24(%ebp)

	//Create LONG MESSAGE
	cprintf_colored(TEXT_cyan, "%~\n1. Create LONG MESSAGE\n") ;
  80007e:	83 ec 08             	sub    $0x8,%esp
  800081:	68 80 23 80 00       	push   $0x802380
  800086:	6a 03                	push   $0x3
  800088:	e8 22 08 00 00       	call   8008af <cprintf_colored>
  80008d:	83 c4 10             	add    $0x10,%esp
	{
		char receiverID[MSG_MAX_SIZE + 10] = "0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789";
  800090:	8d 85 7b fe ff ff    	lea    -0x185(%ebp),%eax
  800096:	bb ec 25 80 00       	mov    $0x8025ec,%ebx
  80009b:	ba 83 00 00 00       	mov    $0x83,%edx
  8000a0:	89 c7                	mov    %eax,%edi
  8000a2:	89 de                	mov    %ebx,%esi
  8000a4:	89 d1                	mov    %edx,%ecx
  8000a6:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8000a8:	8d 95 fe fe ff ff    	lea    -0x102(%ebp),%edx
  8000ae:	b9 07 00 00 00       	mov    $0x7,%ecx
  8000b3:	b0 00                	mov    $0x0,%al
  8000b5:	89 d7                	mov    %edx,%edi
  8000b7:	f3 aa                	rep stos %al,%es:(%edi)
		ret = ipc_create_data_message((uint8*)receiverID, strlen(receiverID), &msg1);
  8000b9:	83 ec 0c             	sub    $0xc,%esp
  8000bc:	8d 85 7b fe ff ff    	lea    -0x185(%ebp),%eax
  8000c2:	50                   	push   %eax
  8000c3:	e8 93 0e 00 00       	call   800f5b <strlen>
  8000c8:	83 c4 10             	add    $0x10,%esp
  8000cb:	0f b7 c0             	movzwl %ax,%eax
  8000ce:	83 ec 04             	sub    $0x4,%esp
  8000d1:	8d 95 45 ff ff ff    	lea    -0xbb(%ebp),%edx
  8000d7:	52                   	push   %edx
  8000d8:	50                   	push   %eax
  8000d9:	8d 85 7b fe ff ff    	lea    -0x185(%ebp),%eax
  8000df:	50                   	push   %eax
  8000e0:	e8 f5 1b 00 00       	call   801cda <ipc_create_data_message>
  8000e5:	83 c4 10             	add    $0x10,%esp
  8000e8:	89 45 d8             	mov    %eax,-0x28(%ebp)
		if (ret != E_MB_INV_MSG)
  8000eb:	83 7d d8 f7          	cmpl   $0xfffffff7,-0x28(%ebp)
  8000ef:	74 14                	je     800105 <_main+0xcd>
			panic("unexpected return! message is invalid");
  8000f1:	83 ec 04             	sub    $0x4,%esp
  8000f4:	68 9c 23 80 00       	push   $0x80239c
  8000f9:	6a 21                	push   $0x21
  8000fb:	68 c2 23 80 00       	push   $0x8023c2
  800100:	e8 af 04 00 00       	call   8005b4 <_panic>
	}
	//Send MESSAGE with WRONG senderID
	cprintf_colored(TEXT_cyan, "%~\n2. Send MESSAGE with WRONG senderID\n") ;
  800105:	83 ec 08             	sub    $0x8,%esp
  800108:	68 d0 23 80 00       	push   $0x8023d0
  80010d:	6a 03                	push   $0x3
  80010f:	e8 9b 07 00 00       	call   8008af <cprintf_colored>
  800114:	83 c4 10             	add    $0x10,%esp
	{
		char receiverID[MSG_MAX_SIZE + 10];
		ltostr(envIdReceiver, receiverID);
  800117:	83 ec 08             	sub    $0x8,%esp
  80011a:	8d 85 7b fe ff ff    	lea    -0x185(%ebp),%eax
  800120:	50                   	push   %eax
  800121:	ff 75 dc             	pushl  -0x24(%ebp)
  800124:	e8 87 13 00 00       	call   8014b0 <ltostr>
  800129:	83 c4 10             	add    $0x10,%esp
		ret = ipc_create_data_message((uint8*)receiverID, strlen(receiverID), &msg1);
  80012c:	83 ec 0c             	sub    $0xc,%esp
  80012f:	8d 85 7b fe ff ff    	lea    -0x185(%ebp),%eax
  800135:	50                   	push   %eax
  800136:	e8 20 0e 00 00       	call   800f5b <strlen>
  80013b:	83 c4 10             	add    $0x10,%esp
  80013e:	0f b7 c0             	movzwl %ax,%eax
  800141:	83 ec 04             	sub    $0x4,%esp
  800144:	8d 95 45 ff ff ff    	lea    -0xbb(%ebp),%edx
  80014a:	52                   	push   %edx
  80014b:	50                   	push   %eax
  80014c:	8d 85 7b fe ff ff    	lea    -0x185(%ebp),%eax
  800152:	50                   	push   %eax
  800153:	e8 82 1b 00 00       	call   801cda <ipc_create_data_message>
  800158:	83 c4 10             	add    $0x10,%esp
  80015b:	89 45 d8             	mov    %eax,-0x28(%ebp)
		if (ret != 0)
  80015e:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  800162:	74 14                	je     800178 <_main+0x140>
			panic("Failed to create the message");
  800164:	83 ec 04             	sub    $0x4,%esp
  800167:	68 f8 23 80 00       	push   $0x8023f8
  80016c:	6a 2a                	push   $0x2a
  80016e:	68 c2 23 80 00       	push   $0x8023c2
  800173:	e8 3c 04 00 00       	call   8005b4 <_panic>
		msg1.senderID = envID + 1;
  800178:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80017b:	40                   	inc    %eax
  80017c:	89 85 45 ff ff ff    	mov    %eax,-0xbb(%ebp)
		msg1.receiverID = envIdSender;
  800182:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800185:	89 85 49 ff ff ff    	mov    %eax,-0xb7(%ebp)
		{
			ret = ipc_send(0, &msg1);
  80018b:	83 ec 08             	sub    $0x8,%esp
  80018e:	8d 85 45 ff ff ff    	lea    -0xbb(%ebp),%eax
  800194:	50                   	push   %eax
  800195:	6a 00                	push   $0x0
  800197:	e8 c2 1b 00 00       	call   801d5e <ipc_send>
  80019c:	83 c4 10             	add    $0x10,%esp
  80019f:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (ret != E_MB_OPER_FAILED)
  8001a2:	83 7d d8 f8          	cmpl   $0xfffffff8,-0x28(%ebp)
  8001a6:	74 14                	je     8001bc <_main+0x184>
				panic("unexpected return! attempt to send message with wrong senderID");
  8001a8:	83 ec 04             	sub    $0x4,%esp
  8001ab:	68 18 24 80 00       	push   $0x802418
  8001b0:	6a 30                	push   $0x30
  8001b2:	68 c2 23 80 00       	push   $0x8023c2
  8001b7:	e8 f8 03 00 00       	call   8005b4 <_panic>
		}
	}
	//Send MESSAGE with WRONG Length
	cprintf_colored(TEXT_cyan, "%~\n3. Send MESSAGE with WRONG Length\n") ;
  8001bc:	83 ec 08             	sub    $0x8,%esp
  8001bf:	68 58 24 80 00       	push   $0x802458
  8001c4:	6a 03                	push   $0x3
  8001c6:	e8 e4 06 00 00       	call   8008af <cprintf_colored>
  8001cb:	83 c4 10             	add    $0x10,%esp
	{
		char receiverID[MSG_MAX_SIZE + 10];
		ltostr(envIdReceiver, receiverID);
  8001ce:	83 ec 08             	sub    $0x8,%esp
  8001d1:	8d 85 7b fe ff ff    	lea    -0x185(%ebp),%eax
  8001d7:	50                   	push   %eax
  8001d8:	ff 75 dc             	pushl  -0x24(%ebp)
  8001db:	e8 d0 12 00 00       	call   8014b0 <ltostr>
  8001e0:	83 c4 10             	add    $0x10,%esp
		ret = ipc_create_data_message((uint8*)receiverID, strlen(receiverID), &msg1);
  8001e3:	83 ec 0c             	sub    $0xc,%esp
  8001e6:	8d 85 7b fe ff ff    	lea    -0x185(%ebp),%eax
  8001ec:	50                   	push   %eax
  8001ed:	e8 69 0d 00 00       	call   800f5b <strlen>
  8001f2:	83 c4 10             	add    $0x10,%esp
  8001f5:	0f b7 c0             	movzwl %ax,%eax
  8001f8:	83 ec 04             	sub    $0x4,%esp
  8001fb:	8d 95 45 ff ff ff    	lea    -0xbb(%ebp),%edx
  800201:	52                   	push   %edx
  800202:	50                   	push   %eax
  800203:	8d 85 7b fe ff ff    	lea    -0x185(%ebp),%eax
  800209:	50                   	push   %eax
  80020a:	e8 cb 1a 00 00       	call   801cda <ipc_create_data_message>
  80020f:	83 c4 10             	add    $0x10,%esp
  800212:	89 45 d8             	mov    %eax,-0x28(%ebp)
		if (ret != 0)
  800215:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  800219:	74 14                	je     80022f <_main+0x1f7>
			panic("Failed to create the message");
  80021b:	83 ec 04             	sub    $0x4,%esp
  80021e:	68 f8 23 80 00       	push   $0x8023f8
  800223:	6a 3a                	push   $0x3a
  800225:	68 c2 23 80 00       	push   $0x8023c2
  80022a:	e8 85 03 00 00       	call   8005b4 <_panic>
		msg1.length = MSG_MAX_SIZE + 1;
  80022f:	66 c7 45 ce 81 00    	movw   $0x81,-0x32(%ebp)
		msg1.senderID = envID ;
  800235:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800238:	89 85 45 ff ff ff    	mov    %eax,-0xbb(%ebp)
		msg1.receiverID = envIdSender;
  80023e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800241:	89 85 49 ff ff ff    	mov    %eax,-0xb7(%ebp)
		{
			ret = ipc_send(0, &msg1);
  800247:	83 ec 08             	sub    $0x8,%esp
  80024a:	8d 85 45 ff ff ff    	lea    -0xbb(%ebp),%eax
  800250:	50                   	push   %eax
  800251:	6a 00                	push   $0x0
  800253:	e8 06 1b 00 00       	call   801d5e <ipc_send>
  800258:	83 c4 10             	add    $0x10,%esp
  80025b:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (ret != E_MB_OPER_FAILED)
  80025e:	83 7d d8 f8          	cmpl   $0xfffffff8,-0x28(%ebp)
  800262:	74 14                	je     800278 <_main+0x240>
				panic("unexpected return! attempt to send message with invalid length");
  800264:	83 ec 04             	sub    $0x4,%esp
  800267:	68 80 24 80 00       	push   $0x802480
  80026c:	6a 41                	push   $0x41
  80026e:	68 c2 23 80 00       	push   $0x8023c2
  800273:	e8 3c 03 00 00       	call   8005b4 <_panic>
		}
	}
	//Receive MESSAGE with WRONG receiverID
	cprintf_colored(TEXT_cyan, "%~\n4. Receive MESSAGE with WRONG receiverID\n") ;
  800278:	83 ec 08             	sub    $0x8,%esp
  80027b:	68 c0 24 80 00       	push   $0x8024c0
  800280:	6a 03                	push   $0x3
  800282:	e8 28 06 00 00       	call   8008af <cprintf_colored>
  800287:	83 c4 10             	add    $0x10,%esp
	{
		msg1.receiverID = envID - 1;
  80028a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80028d:	48                   	dec    %eax
  80028e:	89 85 49 ff ff ff    	mov    %eax,-0xb7(%ebp)
		msg1.length = MSG_MAX_SIZE;
  800294:	66 c7 45 ce 80 00    	movw   $0x80,-0x32(%ebp)
		{
			ret = ipc_receive(0, &msg1);
  80029a:	83 ec 08             	sub    $0x8,%esp
  80029d:	8d 85 45 ff ff ff    	lea    -0xbb(%ebp),%eax
  8002a3:	50                   	push   %eax
  8002a4:	6a 00                	push   $0x0
  8002a6:	e8 33 1b 00 00       	call   801dde <ipc_receive>
  8002ab:	83 c4 10             	add    $0x10,%esp
  8002ae:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (ret != E_MB_OPER_FAILED)
  8002b1:	83 7d d8 f8          	cmpl   $0xfffffff8,-0x28(%ebp)
  8002b5:	74 14                	je     8002cb <_main+0x293>
				panic("unexpected return! attempt to receive message with wrong receiverID");
  8002b7:	83 ec 04             	sub    $0x4,%esp
  8002ba:	68 f0 24 80 00       	push   $0x8024f0
  8002bf:	6a 4c                	push   $0x4c
  8002c1:	68 c2 23 80 00       	push   $0x8023c2
  8002c6:	e8 e9 02 00 00       	call   8005b4 <_panic>
		}
	}
	//Receive MESSAGE with INV Length
	cprintf_colored(TEXT_cyan, "%~\n5. Receive MESSAGE with INV Length\n") ;
  8002cb:	83 ec 08             	sub    $0x8,%esp
  8002ce:	68 34 25 80 00       	push   $0x802534
  8002d3:	6a 03                	push   $0x3
  8002d5:	e8 d5 05 00 00       	call   8008af <cprintf_colored>
  8002da:	83 c4 10             	add    $0x10,%esp
	{
		msg1.receiverID = envID;
  8002dd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8002e0:	89 85 49 ff ff ff    	mov    %eax,-0xb7(%ebp)
		msg1.length = MSG_MAX_SIZE + 1;
  8002e6:	66 c7 45 ce 81 00    	movw   $0x81,-0x32(%ebp)
		{
			ret = ipc_receive(0, &msg1);
  8002ec:	83 ec 08             	sub    $0x8,%esp
  8002ef:	8d 85 45 ff ff ff    	lea    -0xbb(%ebp),%eax
  8002f5:	50                   	push   %eax
  8002f6:	6a 00                	push   $0x0
  8002f8:	e8 e1 1a 00 00       	call   801dde <ipc_receive>
  8002fd:	83 c4 10             	add    $0x10,%esp
  800300:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (ret != E_MB_OPER_FAILED)
  800303:	83 7d d8 f8          	cmpl   $0xfffffff8,-0x28(%ebp)
  800307:	74 14                	je     80031d <_main+0x2e5>
				panic("unexpected return! attempt to receive message with invalid length");
  800309:	83 ec 04             	sub    $0x4,%esp
  80030c:	68 5c 25 80 00       	push   $0x80255c
  800311:	6a 57                	push   $0x57
  800313:	68 c2 23 80 00       	push   $0x8023c2
  800318:	e8 97 02 00 00       	call   8005b4 <_panic>
		}
	}
	cprintf_colored(TEXT_light_green, "Congratulations!! IPC#1 message validation is completed successfully!!\n\n\n");
  80031d:	83 ec 08             	sub    $0x8,%esp
  800320:	68 a0 25 80 00       	push   $0x8025a0
  800325:	6a 0a                	push   $0xa
  800327:	e8 83 05 00 00       	call   8008af <cprintf_colored>
  80032c:	83 c4 10             	add    $0x10,%esp

}
  80032f:	90                   	nop
  800330:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800333:	5b                   	pop    %ebx
  800334:	5e                   	pop    %esi
  800335:	5f                   	pop    %edi
  800336:	5d                   	pop    %ebp
  800337:	c3                   	ret    

00800338 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800338:	55                   	push   %ebp
  800339:	89 e5                	mov    %esp,%ebp
  80033b:	57                   	push   %edi
  80033c:	56                   	push   %esi
  80033d:	53                   	push   %ebx
  80033e:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800344:	e8 05 17 00 00       	call   801a4e <sys_getenvindex>
  800349:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80034c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80034f:	89 d0                	mov    %edx,%eax
  800351:	c1 e0 03             	shl    $0x3,%eax
  800354:	01 d0                	add    %edx,%eax
  800356:	c1 e0 05             	shl    $0x5,%eax
  800359:	01 d0                	add    %edx,%eax
  80035b:	c1 e0 04             	shl    $0x4,%eax
  80035e:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800363:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800368:	a1 20 30 80 00       	mov    0x803020,%eax
  80036d:	8a 40 10             	mov    0x10(%eax),%al
  800370:	84 c0                	test   %al,%al
  800372:	74 0d                	je     800381 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800374:	a1 20 30 80 00       	mov    0x803020,%eax
  800379:	83 c0 10             	add    $0x10,%eax
  80037c:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800381:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800385:	7e 0a                	jle    800391 <libmain+0x59>
		binaryname = argv[0];
  800387:	8b 45 0c             	mov    0xc(%ebp),%eax
  80038a:	8b 00                	mov    (%eax),%eax
  80038c:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  800391:	83 ec 08             	sub    $0x8,%esp
  800394:	ff 75 0c             	pushl  0xc(%ebp)
  800397:	ff 75 08             	pushl  0x8(%ebp)
  80039a:	e8 99 fc ff ff       	call   800038 <_main>
  80039f:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8003a2:	a1 00 30 80 00       	mov    0x803000,%eax
  8003a7:	85 c0                	test   %eax,%eax
  8003a9:	0f 84 d3 01 00 00    	je     800582 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8003af:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8003b5:	bb f3 27 80 00       	mov    $0x8027f3,%ebx
  8003ba:	ba 0e 00 00 00       	mov    $0xe,%edx
  8003bf:	89 c7                	mov    %eax,%edi
  8003c1:	89 de                	mov    %ebx,%esi
  8003c3:	89 d1                	mov    %edx,%ecx
  8003c5:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8003c7:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8003cd:	b9 56 00 00 00       	mov    $0x56,%ecx
  8003d2:	b0 00                	mov    $0x0,%al
  8003d4:	89 d7                	mov    %edx,%edi
  8003d6:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8003d8:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8003df:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8003e2:	83 ec 08             	sub    $0x8,%esp
  8003e5:	50                   	push   %eax
  8003e6:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8003ec:	50                   	push   %eax
  8003ed:	e8 5c 18 00 00       	call   801c4e <sys_utilities>
  8003f2:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8003f5:	e8 dc 13 00 00       	call   8017d6 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8003fa:	83 ec 0c             	sub    $0xc,%esp
  8003fd:	68 90 26 80 00       	push   $0x802690
  800402:	e8 7b 04 00 00       	call   800882 <cprintf>
  800407:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80040a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80040d:	85 c0                	test   %eax,%eax
  80040f:	74 58                	je     800469 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800411:	e8 56 18 00 00       	call   801c6c <sys_get_optimal_num_faults>
  800416:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800419:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80041f:	bb 57 28 80 00       	mov    $0x802857,%ebx
  800424:	ba 11 00 00 00       	mov    $0x11,%edx
  800429:	89 c7                	mov    %eax,%edi
  80042b:	89 de                	mov    %ebx,%esi
  80042d:	89 d1                	mov    %edx,%ecx
  80042f:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800431:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800434:	b9 53 00 00 00       	mov    $0x53,%ecx
  800439:	b0 00                	mov    $0x0,%al
  80043b:	89 d7                	mov    %edx,%edi
  80043d:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80043f:	83 ec 08             	sub    $0x8,%esp
  800442:	ff 75 dc             	pushl  -0x24(%ebp)
  800445:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80044b:	50                   	push   %eax
  80044c:	e8 fd 17 00 00       	call   801c4e <sys_utilities>
  800451:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800454:	83 ec 08             	sub    $0x8,%esp
  800457:	ff 75 dc             	pushl  -0x24(%ebp)
  80045a:	68 b8 26 80 00       	push   $0x8026b8
  80045f:	e8 1e 04 00 00       	call   800882 <cprintf>
  800464:	83 c4 10             	add    $0x10,%esp
  800467:	eb 59                	jmp    8004c2 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800469:	a1 20 30 80 00       	mov    0x803020,%eax
  80046e:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800474:	a1 20 30 80 00       	mov    0x803020,%eax
  800479:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80047f:	83 ec 04             	sub    $0x4,%esp
  800482:	52                   	push   %edx
  800483:	50                   	push   %eax
  800484:	68 dc 26 80 00       	push   $0x8026dc
  800489:	e8 f4 03 00 00       	call   800882 <cprintf>
  80048e:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800491:	a1 20 30 80 00       	mov    0x803020,%eax
  800496:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  80049c:	a1 20 30 80 00       	mov    0x803020,%eax
  8004a1:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8004a7:	a1 20 30 80 00       	mov    0x803020,%eax
  8004ac:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8004b2:	51                   	push   %ecx
  8004b3:	52                   	push   %edx
  8004b4:	50                   	push   %eax
  8004b5:	68 08 27 80 00       	push   $0x802708
  8004ba:	e8 c3 03 00 00       	call   800882 <cprintf>
  8004bf:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8004c2:	a1 20 30 80 00       	mov    0x803020,%eax
  8004c7:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8004cd:	83 ec 08             	sub    $0x8,%esp
  8004d0:	50                   	push   %eax
  8004d1:	68 65 27 80 00       	push   $0x802765
  8004d6:	e8 a7 03 00 00       	call   800882 <cprintf>
  8004db:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8004de:	83 ec 0c             	sub    $0xc,%esp
  8004e1:	68 7e 27 80 00       	push   $0x80277e
  8004e6:	e8 97 03 00 00       	call   800882 <cprintf>
  8004eb:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8004ee:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8004f5:	eb 28                	jmp    80051f <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8004f7:	a1 20 30 80 00       	mov    0x803020,%eax
  8004fc:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8004ff:	81 c2 74 04 00 00    	add    $0x474,%edx
  800505:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800508:	83 ec 04             	sub    $0x4,%esp
  80050b:	50                   	push   %eax
  80050c:	ff 75 e4             	pushl  -0x1c(%ebp)
  80050f:	68 9a 27 80 00       	push   $0x80279a
  800514:	e8 69 03 00 00       	call   800882 <cprintf>
  800519:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80051c:	ff 45 e4             	incl   -0x1c(%ebp)
  80051f:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800523:	7e d2                	jle    8004f7 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800525:	83 ec 0c             	sub    $0xc,%esp
  800528:	68 a9 27 80 00       	push   $0x8027a9
  80052d:	e8 50 03 00 00       	call   800882 <cprintf>
  800532:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800535:	a1 20 30 80 00       	mov    0x803020,%eax
  80053a:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800540:	83 ec 08             	sub    $0x8,%esp
  800543:	50                   	push   %eax
  800544:	68 b0 27 80 00       	push   $0x8027b0
  800549:	e8 34 03 00 00       	call   800882 <cprintf>
  80054e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800551:	a1 20 30 80 00       	mov    0x803020,%eax
  800556:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  80055c:	83 ec 08             	sub    $0x8,%esp
  80055f:	50                   	push   %eax
  800560:	68 d0 27 80 00       	push   $0x8027d0
  800565:	e8 18 03 00 00       	call   800882 <cprintf>
  80056a:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80056d:	83 ec 0c             	sub    $0xc,%esp
  800570:	68 90 26 80 00       	push   $0x802690
  800575:	e8 08 03 00 00       	call   800882 <cprintf>
  80057a:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80057d:	e8 6e 12 00 00       	call   8017f0 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800582:	e8 1f 00 00 00       	call   8005a6 <exit>
}
  800587:	90                   	nop
  800588:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80058b:	5b                   	pop    %ebx
  80058c:	5e                   	pop    %esi
  80058d:	5f                   	pop    %edi
  80058e:	5d                   	pop    %ebp
  80058f:	c3                   	ret    

00800590 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800590:	55                   	push   %ebp
  800591:	89 e5                	mov    %esp,%ebp
  800593:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800596:	83 ec 0c             	sub    $0xc,%esp
  800599:	6a 00                	push   $0x0
  80059b:	e8 7a 14 00 00       	call   801a1a <sys_destroy_env>
  8005a0:	83 c4 10             	add    $0x10,%esp
}
  8005a3:	90                   	nop
  8005a4:	c9                   	leave  
  8005a5:	c3                   	ret    

008005a6 <exit>:

void
exit(void)
{
  8005a6:	55                   	push   %ebp
  8005a7:	89 e5                	mov    %esp,%ebp
  8005a9:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8005ac:	e8 cf 14 00 00       	call   801a80 <sys_exit_env>
}
  8005b1:	90                   	nop
  8005b2:	c9                   	leave  
  8005b3:	c3                   	ret    

008005b4 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8005b4:	55                   	push   %ebp
  8005b5:	89 e5                	mov    %esp,%ebp
  8005b7:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8005ba:	8d 45 10             	lea    0x10(%ebp),%eax
  8005bd:	83 c0 04             	add    $0x4,%eax
  8005c0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8005c3:	a1 28 31 80 00       	mov    0x803128,%eax
  8005c8:	85 c0                	test   %eax,%eax
  8005ca:	74 16                	je     8005e2 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8005cc:	a1 28 31 80 00       	mov    0x803128,%eax
  8005d1:	83 ec 08             	sub    $0x8,%esp
  8005d4:	50                   	push   %eax
  8005d5:	68 bc 28 80 00       	push   $0x8028bc
  8005da:	e8 a3 02 00 00       	call   800882 <cprintf>
  8005df:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8005e2:	a1 04 30 80 00       	mov    0x803004,%eax
  8005e7:	83 ec 0c             	sub    $0xc,%esp
  8005ea:	ff 75 0c             	pushl  0xc(%ebp)
  8005ed:	ff 75 08             	pushl  0x8(%ebp)
  8005f0:	50                   	push   %eax
  8005f1:	68 c4 28 80 00       	push   $0x8028c4
  8005f6:	6a 74                	push   $0x74
  8005f8:	e8 b2 02 00 00       	call   8008af <cprintf_colored>
  8005fd:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800600:	8b 45 10             	mov    0x10(%ebp),%eax
  800603:	83 ec 08             	sub    $0x8,%esp
  800606:	ff 75 f4             	pushl  -0xc(%ebp)
  800609:	50                   	push   %eax
  80060a:	e8 04 02 00 00       	call   800813 <vcprintf>
  80060f:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800612:	83 ec 08             	sub    $0x8,%esp
  800615:	6a 00                	push   $0x0
  800617:	68 ec 28 80 00       	push   $0x8028ec
  80061c:	e8 f2 01 00 00       	call   800813 <vcprintf>
  800621:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800624:	e8 7d ff ff ff       	call   8005a6 <exit>

	// should not return here
	while (1) ;
  800629:	eb fe                	jmp    800629 <_panic+0x75>

0080062b <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80062b:	55                   	push   %ebp
  80062c:	89 e5                	mov    %esp,%ebp
  80062e:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800631:	a1 20 30 80 00       	mov    0x803020,%eax
  800636:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80063c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80063f:	39 c2                	cmp    %eax,%edx
  800641:	74 14                	je     800657 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800643:	83 ec 04             	sub    $0x4,%esp
  800646:	68 f0 28 80 00       	push   $0x8028f0
  80064b:	6a 26                	push   $0x26
  80064d:	68 3c 29 80 00       	push   $0x80293c
  800652:	e8 5d ff ff ff       	call   8005b4 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800657:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80065e:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800665:	e9 c5 00 00 00       	jmp    80072f <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80066a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80066d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800674:	8b 45 08             	mov    0x8(%ebp),%eax
  800677:	01 d0                	add    %edx,%eax
  800679:	8b 00                	mov    (%eax),%eax
  80067b:	85 c0                	test   %eax,%eax
  80067d:	75 08                	jne    800687 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80067f:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800682:	e9 a5 00 00 00       	jmp    80072c <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800687:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80068e:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800695:	eb 69                	jmp    800700 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800697:	a1 20 30 80 00       	mov    0x803020,%eax
  80069c:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8006a2:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8006a5:	89 d0                	mov    %edx,%eax
  8006a7:	01 c0                	add    %eax,%eax
  8006a9:	01 d0                	add    %edx,%eax
  8006ab:	c1 e0 03             	shl    $0x3,%eax
  8006ae:	01 c8                	add    %ecx,%eax
  8006b0:	8a 40 04             	mov    0x4(%eax),%al
  8006b3:	84 c0                	test   %al,%al
  8006b5:	75 46                	jne    8006fd <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8006b7:	a1 20 30 80 00       	mov    0x803020,%eax
  8006bc:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8006c2:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8006c5:	89 d0                	mov    %edx,%eax
  8006c7:	01 c0                	add    %eax,%eax
  8006c9:	01 d0                	add    %edx,%eax
  8006cb:	c1 e0 03             	shl    $0x3,%eax
  8006ce:	01 c8                	add    %ecx,%eax
  8006d0:	8b 00                	mov    (%eax),%eax
  8006d2:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8006d5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8006d8:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8006dd:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8006df:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006e2:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8006e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ec:	01 c8                	add    %ecx,%eax
  8006ee:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8006f0:	39 c2                	cmp    %eax,%edx
  8006f2:	75 09                	jne    8006fd <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8006f4:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8006fb:	eb 15                	jmp    800712 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006fd:	ff 45 e8             	incl   -0x18(%ebp)
  800700:	a1 20 30 80 00       	mov    0x803020,%eax
  800705:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80070b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80070e:	39 c2                	cmp    %eax,%edx
  800710:	77 85                	ja     800697 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800712:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800716:	75 14                	jne    80072c <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800718:	83 ec 04             	sub    $0x4,%esp
  80071b:	68 48 29 80 00       	push   $0x802948
  800720:	6a 3a                	push   $0x3a
  800722:	68 3c 29 80 00       	push   $0x80293c
  800727:	e8 88 fe ff ff       	call   8005b4 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80072c:	ff 45 f0             	incl   -0x10(%ebp)
  80072f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800732:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800735:	0f 8c 2f ff ff ff    	jl     80066a <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80073b:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800742:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800749:	eb 26                	jmp    800771 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80074b:	a1 20 30 80 00       	mov    0x803020,%eax
  800750:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800756:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800759:	89 d0                	mov    %edx,%eax
  80075b:	01 c0                	add    %eax,%eax
  80075d:	01 d0                	add    %edx,%eax
  80075f:	c1 e0 03             	shl    $0x3,%eax
  800762:	01 c8                	add    %ecx,%eax
  800764:	8a 40 04             	mov    0x4(%eax),%al
  800767:	3c 01                	cmp    $0x1,%al
  800769:	75 03                	jne    80076e <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80076b:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80076e:	ff 45 e0             	incl   -0x20(%ebp)
  800771:	a1 20 30 80 00       	mov    0x803020,%eax
  800776:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80077c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80077f:	39 c2                	cmp    %eax,%edx
  800781:	77 c8                	ja     80074b <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800783:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800786:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800789:	74 14                	je     80079f <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80078b:	83 ec 04             	sub    $0x4,%esp
  80078e:	68 9c 29 80 00       	push   $0x80299c
  800793:	6a 44                	push   $0x44
  800795:	68 3c 29 80 00       	push   $0x80293c
  80079a:	e8 15 fe ff ff       	call   8005b4 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  80079f:	90                   	nop
  8007a0:	c9                   	leave  
  8007a1:	c3                   	ret    

008007a2 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8007a2:	55                   	push   %ebp
  8007a3:	89 e5                	mov    %esp,%ebp
  8007a5:	53                   	push   %ebx
  8007a6:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8007a9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007ac:	8b 00                	mov    (%eax),%eax
  8007ae:	8d 48 01             	lea    0x1(%eax),%ecx
  8007b1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8007b4:	89 0a                	mov    %ecx,(%edx)
  8007b6:	8b 55 08             	mov    0x8(%ebp),%edx
  8007b9:	88 d1                	mov    %dl,%cl
  8007bb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8007be:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8007c2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007c5:	8b 00                	mov    (%eax),%eax
  8007c7:	3d ff 00 00 00       	cmp    $0xff,%eax
  8007cc:	75 30                	jne    8007fe <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8007ce:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  8007d4:	a0 40 30 80 00       	mov    0x803040,%al
  8007d9:	0f b6 c0             	movzbl %al,%eax
  8007dc:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8007df:	8b 09                	mov    (%ecx),%ecx
  8007e1:	89 cb                	mov    %ecx,%ebx
  8007e3:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8007e6:	83 c1 08             	add    $0x8,%ecx
  8007e9:	52                   	push   %edx
  8007ea:	50                   	push   %eax
  8007eb:	53                   	push   %ebx
  8007ec:	51                   	push   %ecx
  8007ed:	e8 a0 0f 00 00       	call   801792 <sys_cputs>
  8007f2:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8007f5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007f8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8007fe:	8b 45 0c             	mov    0xc(%ebp),%eax
  800801:	8b 40 04             	mov    0x4(%eax),%eax
  800804:	8d 50 01             	lea    0x1(%eax),%edx
  800807:	8b 45 0c             	mov    0xc(%ebp),%eax
  80080a:	89 50 04             	mov    %edx,0x4(%eax)
}
  80080d:	90                   	nop
  80080e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800811:	c9                   	leave  
  800812:	c3                   	ret    

00800813 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800813:	55                   	push   %ebp
  800814:	89 e5                	mov    %esp,%ebp
  800816:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80081c:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800823:	00 00 00 
	b.cnt = 0;
  800826:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80082d:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800830:	ff 75 0c             	pushl  0xc(%ebp)
  800833:	ff 75 08             	pushl  0x8(%ebp)
  800836:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80083c:	50                   	push   %eax
  80083d:	68 a2 07 80 00       	push   $0x8007a2
  800842:	e8 5a 02 00 00       	call   800aa1 <vprintfmt>
  800847:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80084a:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  800850:	a0 40 30 80 00       	mov    0x803040,%al
  800855:	0f b6 c0             	movzbl %al,%eax
  800858:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  80085e:	52                   	push   %edx
  80085f:	50                   	push   %eax
  800860:	51                   	push   %ecx
  800861:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800867:	83 c0 08             	add    $0x8,%eax
  80086a:	50                   	push   %eax
  80086b:	e8 22 0f 00 00       	call   801792 <sys_cputs>
  800870:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800873:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  80087a:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800880:	c9                   	leave  
  800881:	c3                   	ret    

00800882 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800882:	55                   	push   %ebp
  800883:	89 e5                	mov    %esp,%ebp
  800885:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800888:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  80088f:	8d 45 0c             	lea    0xc(%ebp),%eax
  800892:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800895:	8b 45 08             	mov    0x8(%ebp),%eax
  800898:	83 ec 08             	sub    $0x8,%esp
  80089b:	ff 75 f4             	pushl  -0xc(%ebp)
  80089e:	50                   	push   %eax
  80089f:	e8 6f ff ff ff       	call   800813 <vcprintf>
  8008a4:	83 c4 10             	add    $0x10,%esp
  8008a7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8008aa:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8008ad:	c9                   	leave  
  8008ae:	c3                   	ret    

008008af <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8008af:	55                   	push   %ebp
  8008b0:	89 e5                	mov    %esp,%ebp
  8008b2:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8008b5:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8008bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8008bf:	c1 e0 08             	shl    $0x8,%eax
  8008c2:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  8008c7:	8d 45 0c             	lea    0xc(%ebp),%eax
  8008ca:	83 c0 04             	add    $0x4,%eax
  8008cd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8008d0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8008d3:	83 ec 08             	sub    $0x8,%esp
  8008d6:	ff 75 f4             	pushl  -0xc(%ebp)
  8008d9:	50                   	push   %eax
  8008da:	e8 34 ff ff ff       	call   800813 <vcprintf>
  8008df:	83 c4 10             	add    $0x10,%esp
  8008e2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8008e5:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  8008ec:	07 00 00 

	return cnt;
  8008ef:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8008f2:	c9                   	leave  
  8008f3:	c3                   	ret    

008008f4 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8008f4:	55                   	push   %ebp
  8008f5:	89 e5                	mov    %esp,%ebp
  8008f7:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8008fa:	e8 d7 0e 00 00       	call   8017d6 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8008ff:	8d 45 0c             	lea    0xc(%ebp),%eax
  800902:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800905:	8b 45 08             	mov    0x8(%ebp),%eax
  800908:	83 ec 08             	sub    $0x8,%esp
  80090b:	ff 75 f4             	pushl  -0xc(%ebp)
  80090e:	50                   	push   %eax
  80090f:	e8 ff fe ff ff       	call   800813 <vcprintf>
  800914:	83 c4 10             	add    $0x10,%esp
  800917:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80091a:	e8 d1 0e 00 00       	call   8017f0 <sys_unlock_cons>
	return cnt;
  80091f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800922:	c9                   	leave  
  800923:	c3                   	ret    

00800924 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800924:	55                   	push   %ebp
  800925:	89 e5                	mov    %esp,%ebp
  800927:	53                   	push   %ebx
  800928:	83 ec 14             	sub    $0x14,%esp
  80092b:	8b 45 10             	mov    0x10(%ebp),%eax
  80092e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800931:	8b 45 14             	mov    0x14(%ebp),%eax
  800934:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800937:	8b 45 18             	mov    0x18(%ebp),%eax
  80093a:	ba 00 00 00 00       	mov    $0x0,%edx
  80093f:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800942:	77 55                	ja     800999 <printnum+0x75>
  800944:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800947:	72 05                	jb     80094e <printnum+0x2a>
  800949:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80094c:	77 4b                	ja     800999 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80094e:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800951:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800954:	8b 45 18             	mov    0x18(%ebp),%eax
  800957:	ba 00 00 00 00       	mov    $0x0,%edx
  80095c:	52                   	push   %edx
  80095d:	50                   	push   %eax
  80095e:	ff 75 f4             	pushl  -0xc(%ebp)
  800961:	ff 75 f0             	pushl  -0x10(%ebp)
  800964:	e8 ab 17 00 00       	call   802114 <__udivdi3>
  800969:	83 c4 10             	add    $0x10,%esp
  80096c:	83 ec 04             	sub    $0x4,%esp
  80096f:	ff 75 20             	pushl  0x20(%ebp)
  800972:	53                   	push   %ebx
  800973:	ff 75 18             	pushl  0x18(%ebp)
  800976:	52                   	push   %edx
  800977:	50                   	push   %eax
  800978:	ff 75 0c             	pushl  0xc(%ebp)
  80097b:	ff 75 08             	pushl  0x8(%ebp)
  80097e:	e8 a1 ff ff ff       	call   800924 <printnum>
  800983:	83 c4 20             	add    $0x20,%esp
  800986:	eb 1a                	jmp    8009a2 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800988:	83 ec 08             	sub    $0x8,%esp
  80098b:	ff 75 0c             	pushl  0xc(%ebp)
  80098e:	ff 75 20             	pushl  0x20(%ebp)
  800991:	8b 45 08             	mov    0x8(%ebp),%eax
  800994:	ff d0                	call   *%eax
  800996:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800999:	ff 4d 1c             	decl   0x1c(%ebp)
  80099c:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8009a0:	7f e6                	jg     800988 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8009a2:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8009a5:	bb 00 00 00 00       	mov    $0x0,%ebx
  8009aa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009ad:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8009b0:	53                   	push   %ebx
  8009b1:	51                   	push   %ecx
  8009b2:	52                   	push   %edx
  8009b3:	50                   	push   %eax
  8009b4:	e8 6b 18 00 00       	call   802224 <__umoddi3>
  8009b9:	83 c4 10             	add    $0x10,%esp
  8009bc:	05 14 2c 80 00       	add    $0x802c14,%eax
  8009c1:	8a 00                	mov    (%eax),%al
  8009c3:	0f be c0             	movsbl %al,%eax
  8009c6:	83 ec 08             	sub    $0x8,%esp
  8009c9:	ff 75 0c             	pushl  0xc(%ebp)
  8009cc:	50                   	push   %eax
  8009cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d0:	ff d0                	call   *%eax
  8009d2:	83 c4 10             	add    $0x10,%esp
}
  8009d5:	90                   	nop
  8009d6:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8009d9:	c9                   	leave  
  8009da:	c3                   	ret    

008009db <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8009db:	55                   	push   %ebp
  8009dc:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8009de:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8009e2:	7e 1c                	jle    800a00 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8009e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e7:	8b 00                	mov    (%eax),%eax
  8009e9:	8d 50 08             	lea    0x8(%eax),%edx
  8009ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ef:	89 10                	mov    %edx,(%eax)
  8009f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f4:	8b 00                	mov    (%eax),%eax
  8009f6:	83 e8 08             	sub    $0x8,%eax
  8009f9:	8b 50 04             	mov    0x4(%eax),%edx
  8009fc:	8b 00                	mov    (%eax),%eax
  8009fe:	eb 40                	jmp    800a40 <getuint+0x65>
	else if (lflag)
  800a00:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a04:	74 1e                	je     800a24 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800a06:	8b 45 08             	mov    0x8(%ebp),%eax
  800a09:	8b 00                	mov    (%eax),%eax
  800a0b:	8d 50 04             	lea    0x4(%eax),%edx
  800a0e:	8b 45 08             	mov    0x8(%ebp),%eax
  800a11:	89 10                	mov    %edx,(%eax)
  800a13:	8b 45 08             	mov    0x8(%ebp),%eax
  800a16:	8b 00                	mov    (%eax),%eax
  800a18:	83 e8 04             	sub    $0x4,%eax
  800a1b:	8b 00                	mov    (%eax),%eax
  800a1d:	ba 00 00 00 00       	mov    $0x0,%edx
  800a22:	eb 1c                	jmp    800a40 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800a24:	8b 45 08             	mov    0x8(%ebp),%eax
  800a27:	8b 00                	mov    (%eax),%eax
  800a29:	8d 50 04             	lea    0x4(%eax),%edx
  800a2c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a2f:	89 10                	mov    %edx,(%eax)
  800a31:	8b 45 08             	mov    0x8(%ebp),%eax
  800a34:	8b 00                	mov    (%eax),%eax
  800a36:	83 e8 04             	sub    $0x4,%eax
  800a39:	8b 00                	mov    (%eax),%eax
  800a3b:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800a40:	5d                   	pop    %ebp
  800a41:	c3                   	ret    

00800a42 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800a42:	55                   	push   %ebp
  800a43:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800a45:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800a49:	7e 1c                	jle    800a67 <getint+0x25>
		return va_arg(*ap, long long);
  800a4b:	8b 45 08             	mov    0x8(%ebp),%eax
  800a4e:	8b 00                	mov    (%eax),%eax
  800a50:	8d 50 08             	lea    0x8(%eax),%edx
  800a53:	8b 45 08             	mov    0x8(%ebp),%eax
  800a56:	89 10                	mov    %edx,(%eax)
  800a58:	8b 45 08             	mov    0x8(%ebp),%eax
  800a5b:	8b 00                	mov    (%eax),%eax
  800a5d:	83 e8 08             	sub    $0x8,%eax
  800a60:	8b 50 04             	mov    0x4(%eax),%edx
  800a63:	8b 00                	mov    (%eax),%eax
  800a65:	eb 38                	jmp    800a9f <getint+0x5d>
	else if (lflag)
  800a67:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a6b:	74 1a                	je     800a87 <getint+0x45>
		return va_arg(*ap, long);
  800a6d:	8b 45 08             	mov    0x8(%ebp),%eax
  800a70:	8b 00                	mov    (%eax),%eax
  800a72:	8d 50 04             	lea    0x4(%eax),%edx
  800a75:	8b 45 08             	mov    0x8(%ebp),%eax
  800a78:	89 10                	mov    %edx,(%eax)
  800a7a:	8b 45 08             	mov    0x8(%ebp),%eax
  800a7d:	8b 00                	mov    (%eax),%eax
  800a7f:	83 e8 04             	sub    $0x4,%eax
  800a82:	8b 00                	mov    (%eax),%eax
  800a84:	99                   	cltd   
  800a85:	eb 18                	jmp    800a9f <getint+0x5d>
	else
		return va_arg(*ap, int);
  800a87:	8b 45 08             	mov    0x8(%ebp),%eax
  800a8a:	8b 00                	mov    (%eax),%eax
  800a8c:	8d 50 04             	lea    0x4(%eax),%edx
  800a8f:	8b 45 08             	mov    0x8(%ebp),%eax
  800a92:	89 10                	mov    %edx,(%eax)
  800a94:	8b 45 08             	mov    0x8(%ebp),%eax
  800a97:	8b 00                	mov    (%eax),%eax
  800a99:	83 e8 04             	sub    $0x4,%eax
  800a9c:	8b 00                	mov    (%eax),%eax
  800a9e:	99                   	cltd   
}
  800a9f:	5d                   	pop    %ebp
  800aa0:	c3                   	ret    

00800aa1 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800aa1:	55                   	push   %ebp
  800aa2:	89 e5                	mov    %esp,%ebp
  800aa4:	56                   	push   %esi
  800aa5:	53                   	push   %ebx
  800aa6:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800aa9:	eb 17                	jmp    800ac2 <vprintfmt+0x21>
			if (ch == '\0')
  800aab:	85 db                	test   %ebx,%ebx
  800aad:	0f 84 c1 03 00 00    	je     800e74 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800ab3:	83 ec 08             	sub    $0x8,%esp
  800ab6:	ff 75 0c             	pushl  0xc(%ebp)
  800ab9:	53                   	push   %ebx
  800aba:	8b 45 08             	mov    0x8(%ebp),%eax
  800abd:	ff d0                	call   *%eax
  800abf:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800ac2:	8b 45 10             	mov    0x10(%ebp),%eax
  800ac5:	8d 50 01             	lea    0x1(%eax),%edx
  800ac8:	89 55 10             	mov    %edx,0x10(%ebp)
  800acb:	8a 00                	mov    (%eax),%al
  800acd:	0f b6 d8             	movzbl %al,%ebx
  800ad0:	83 fb 25             	cmp    $0x25,%ebx
  800ad3:	75 d6                	jne    800aab <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800ad5:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800ad9:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800ae0:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800ae7:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800aee:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800af5:	8b 45 10             	mov    0x10(%ebp),%eax
  800af8:	8d 50 01             	lea    0x1(%eax),%edx
  800afb:	89 55 10             	mov    %edx,0x10(%ebp)
  800afe:	8a 00                	mov    (%eax),%al
  800b00:	0f b6 d8             	movzbl %al,%ebx
  800b03:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800b06:	83 f8 5b             	cmp    $0x5b,%eax
  800b09:	0f 87 3d 03 00 00    	ja     800e4c <vprintfmt+0x3ab>
  800b0f:	8b 04 85 38 2c 80 00 	mov    0x802c38(,%eax,4),%eax
  800b16:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800b18:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800b1c:	eb d7                	jmp    800af5 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800b1e:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800b22:	eb d1                	jmp    800af5 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800b24:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800b2b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800b2e:	89 d0                	mov    %edx,%eax
  800b30:	c1 e0 02             	shl    $0x2,%eax
  800b33:	01 d0                	add    %edx,%eax
  800b35:	01 c0                	add    %eax,%eax
  800b37:	01 d8                	add    %ebx,%eax
  800b39:	83 e8 30             	sub    $0x30,%eax
  800b3c:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800b3f:	8b 45 10             	mov    0x10(%ebp),%eax
  800b42:	8a 00                	mov    (%eax),%al
  800b44:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800b47:	83 fb 2f             	cmp    $0x2f,%ebx
  800b4a:	7e 3e                	jle    800b8a <vprintfmt+0xe9>
  800b4c:	83 fb 39             	cmp    $0x39,%ebx
  800b4f:	7f 39                	jg     800b8a <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800b51:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800b54:	eb d5                	jmp    800b2b <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800b56:	8b 45 14             	mov    0x14(%ebp),%eax
  800b59:	83 c0 04             	add    $0x4,%eax
  800b5c:	89 45 14             	mov    %eax,0x14(%ebp)
  800b5f:	8b 45 14             	mov    0x14(%ebp),%eax
  800b62:	83 e8 04             	sub    $0x4,%eax
  800b65:	8b 00                	mov    (%eax),%eax
  800b67:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800b6a:	eb 1f                	jmp    800b8b <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800b6c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b70:	79 83                	jns    800af5 <vprintfmt+0x54>
				width = 0;
  800b72:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800b79:	e9 77 ff ff ff       	jmp    800af5 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800b7e:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800b85:	e9 6b ff ff ff       	jmp    800af5 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800b8a:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800b8b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b8f:	0f 89 60 ff ff ff    	jns    800af5 <vprintfmt+0x54>
				width = precision, precision = -1;
  800b95:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b98:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800b9b:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800ba2:	e9 4e ff ff ff       	jmp    800af5 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800ba7:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800baa:	e9 46 ff ff ff       	jmp    800af5 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800baf:	8b 45 14             	mov    0x14(%ebp),%eax
  800bb2:	83 c0 04             	add    $0x4,%eax
  800bb5:	89 45 14             	mov    %eax,0x14(%ebp)
  800bb8:	8b 45 14             	mov    0x14(%ebp),%eax
  800bbb:	83 e8 04             	sub    $0x4,%eax
  800bbe:	8b 00                	mov    (%eax),%eax
  800bc0:	83 ec 08             	sub    $0x8,%esp
  800bc3:	ff 75 0c             	pushl  0xc(%ebp)
  800bc6:	50                   	push   %eax
  800bc7:	8b 45 08             	mov    0x8(%ebp),%eax
  800bca:	ff d0                	call   *%eax
  800bcc:	83 c4 10             	add    $0x10,%esp
			break;
  800bcf:	e9 9b 02 00 00       	jmp    800e6f <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800bd4:	8b 45 14             	mov    0x14(%ebp),%eax
  800bd7:	83 c0 04             	add    $0x4,%eax
  800bda:	89 45 14             	mov    %eax,0x14(%ebp)
  800bdd:	8b 45 14             	mov    0x14(%ebp),%eax
  800be0:	83 e8 04             	sub    $0x4,%eax
  800be3:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800be5:	85 db                	test   %ebx,%ebx
  800be7:	79 02                	jns    800beb <vprintfmt+0x14a>
				err = -err;
  800be9:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800beb:	83 fb 64             	cmp    $0x64,%ebx
  800bee:	7f 0b                	jg     800bfb <vprintfmt+0x15a>
  800bf0:	8b 34 9d 80 2a 80 00 	mov    0x802a80(,%ebx,4),%esi
  800bf7:	85 f6                	test   %esi,%esi
  800bf9:	75 19                	jne    800c14 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800bfb:	53                   	push   %ebx
  800bfc:	68 25 2c 80 00       	push   $0x802c25
  800c01:	ff 75 0c             	pushl  0xc(%ebp)
  800c04:	ff 75 08             	pushl  0x8(%ebp)
  800c07:	e8 70 02 00 00       	call   800e7c <printfmt>
  800c0c:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800c0f:	e9 5b 02 00 00       	jmp    800e6f <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800c14:	56                   	push   %esi
  800c15:	68 2e 2c 80 00       	push   $0x802c2e
  800c1a:	ff 75 0c             	pushl  0xc(%ebp)
  800c1d:	ff 75 08             	pushl  0x8(%ebp)
  800c20:	e8 57 02 00 00       	call   800e7c <printfmt>
  800c25:	83 c4 10             	add    $0x10,%esp
			break;
  800c28:	e9 42 02 00 00       	jmp    800e6f <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800c2d:	8b 45 14             	mov    0x14(%ebp),%eax
  800c30:	83 c0 04             	add    $0x4,%eax
  800c33:	89 45 14             	mov    %eax,0x14(%ebp)
  800c36:	8b 45 14             	mov    0x14(%ebp),%eax
  800c39:	83 e8 04             	sub    $0x4,%eax
  800c3c:	8b 30                	mov    (%eax),%esi
  800c3e:	85 f6                	test   %esi,%esi
  800c40:	75 05                	jne    800c47 <vprintfmt+0x1a6>
				p = "(null)";
  800c42:	be 31 2c 80 00       	mov    $0x802c31,%esi
			if (width > 0 && padc != '-')
  800c47:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c4b:	7e 6d                	jle    800cba <vprintfmt+0x219>
  800c4d:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800c51:	74 67                	je     800cba <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800c53:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800c56:	83 ec 08             	sub    $0x8,%esp
  800c59:	50                   	push   %eax
  800c5a:	56                   	push   %esi
  800c5b:	e8 1e 03 00 00       	call   800f7e <strnlen>
  800c60:	83 c4 10             	add    $0x10,%esp
  800c63:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800c66:	eb 16                	jmp    800c7e <vprintfmt+0x1dd>
					putch(padc, putdat);
  800c68:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800c6c:	83 ec 08             	sub    $0x8,%esp
  800c6f:	ff 75 0c             	pushl  0xc(%ebp)
  800c72:	50                   	push   %eax
  800c73:	8b 45 08             	mov    0x8(%ebp),%eax
  800c76:	ff d0                	call   *%eax
  800c78:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800c7b:	ff 4d e4             	decl   -0x1c(%ebp)
  800c7e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c82:	7f e4                	jg     800c68 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800c84:	eb 34                	jmp    800cba <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800c86:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800c8a:	74 1c                	je     800ca8 <vprintfmt+0x207>
  800c8c:	83 fb 1f             	cmp    $0x1f,%ebx
  800c8f:	7e 05                	jle    800c96 <vprintfmt+0x1f5>
  800c91:	83 fb 7e             	cmp    $0x7e,%ebx
  800c94:	7e 12                	jle    800ca8 <vprintfmt+0x207>
					putch('?', putdat);
  800c96:	83 ec 08             	sub    $0x8,%esp
  800c99:	ff 75 0c             	pushl  0xc(%ebp)
  800c9c:	6a 3f                	push   $0x3f
  800c9e:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca1:	ff d0                	call   *%eax
  800ca3:	83 c4 10             	add    $0x10,%esp
  800ca6:	eb 0f                	jmp    800cb7 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800ca8:	83 ec 08             	sub    $0x8,%esp
  800cab:	ff 75 0c             	pushl  0xc(%ebp)
  800cae:	53                   	push   %ebx
  800caf:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb2:	ff d0                	call   *%eax
  800cb4:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800cb7:	ff 4d e4             	decl   -0x1c(%ebp)
  800cba:	89 f0                	mov    %esi,%eax
  800cbc:	8d 70 01             	lea    0x1(%eax),%esi
  800cbf:	8a 00                	mov    (%eax),%al
  800cc1:	0f be d8             	movsbl %al,%ebx
  800cc4:	85 db                	test   %ebx,%ebx
  800cc6:	74 24                	je     800cec <vprintfmt+0x24b>
  800cc8:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800ccc:	78 b8                	js     800c86 <vprintfmt+0x1e5>
  800cce:	ff 4d e0             	decl   -0x20(%ebp)
  800cd1:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800cd5:	79 af                	jns    800c86 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800cd7:	eb 13                	jmp    800cec <vprintfmt+0x24b>
				putch(' ', putdat);
  800cd9:	83 ec 08             	sub    $0x8,%esp
  800cdc:	ff 75 0c             	pushl  0xc(%ebp)
  800cdf:	6a 20                	push   $0x20
  800ce1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce4:	ff d0                	call   *%eax
  800ce6:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800ce9:	ff 4d e4             	decl   -0x1c(%ebp)
  800cec:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800cf0:	7f e7                	jg     800cd9 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800cf2:	e9 78 01 00 00       	jmp    800e6f <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800cf7:	83 ec 08             	sub    $0x8,%esp
  800cfa:	ff 75 e8             	pushl  -0x18(%ebp)
  800cfd:	8d 45 14             	lea    0x14(%ebp),%eax
  800d00:	50                   	push   %eax
  800d01:	e8 3c fd ff ff       	call   800a42 <getint>
  800d06:	83 c4 10             	add    $0x10,%esp
  800d09:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d0c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800d0f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d12:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d15:	85 d2                	test   %edx,%edx
  800d17:	79 23                	jns    800d3c <vprintfmt+0x29b>
				putch('-', putdat);
  800d19:	83 ec 08             	sub    $0x8,%esp
  800d1c:	ff 75 0c             	pushl  0xc(%ebp)
  800d1f:	6a 2d                	push   $0x2d
  800d21:	8b 45 08             	mov    0x8(%ebp),%eax
  800d24:	ff d0                	call   *%eax
  800d26:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800d29:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d2c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d2f:	f7 d8                	neg    %eax
  800d31:	83 d2 00             	adc    $0x0,%edx
  800d34:	f7 da                	neg    %edx
  800d36:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d39:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800d3c:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800d43:	e9 bc 00 00 00       	jmp    800e04 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800d48:	83 ec 08             	sub    $0x8,%esp
  800d4b:	ff 75 e8             	pushl  -0x18(%ebp)
  800d4e:	8d 45 14             	lea    0x14(%ebp),%eax
  800d51:	50                   	push   %eax
  800d52:	e8 84 fc ff ff       	call   8009db <getuint>
  800d57:	83 c4 10             	add    $0x10,%esp
  800d5a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d5d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800d60:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800d67:	e9 98 00 00 00       	jmp    800e04 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800d6c:	83 ec 08             	sub    $0x8,%esp
  800d6f:	ff 75 0c             	pushl  0xc(%ebp)
  800d72:	6a 58                	push   $0x58
  800d74:	8b 45 08             	mov    0x8(%ebp),%eax
  800d77:	ff d0                	call   *%eax
  800d79:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800d7c:	83 ec 08             	sub    $0x8,%esp
  800d7f:	ff 75 0c             	pushl  0xc(%ebp)
  800d82:	6a 58                	push   $0x58
  800d84:	8b 45 08             	mov    0x8(%ebp),%eax
  800d87:	ff d0                	call   *%eax
  800d89:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800d8c:	83 ec 08             	sub    $0x8,%esp
  800d8f:	ff 75 0c             	pushl  0xc(%ebp)
  800d92:	6a 58                	push   $0x58
  800d94:	8b 45 08             	mov    0x8(%ebp),%eax
  800d97:	ff d0                	call   *%eax
  800d99:	83 c4 10             	add    $0x10,%esp
			break;
  800d9c:	e9 ce 00 00 00       	jmp    800e6f <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800da1:	83 ec 08             	sub    $0x8,%esp
  800da4:	ff 75 0c             	pushl  0xc(%ebp)
  800da7:	6a 30                	push   $0x30
  800da9:	8b 45 08             	mov    0x8(%ebp),%eax
  800dac:	ff d0                	call   *%eax
  800dae:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800db1:	83 ec 08             	sub    $0x8,%esp
  800db4:	ff 75 0c             	pushl  0xc(%ebp)
  800db7:	6a 78                	push   $0x78
  800db9:	8b 45 08             	mov    0x8(%ebp),%eax
  800dbc:	ff d0                	call   *%eax
  800dbe:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800dc1:	8b 45 14             	mov    0x14(%ebp),%eax
  800dc4:	83 c0 04             	add    $0x4,%eax
  800dc7:	89 45 14             	mov    %eax,0x14(%ebp)
  800dca:	8b 45 14             	mov    0x14(%ebp),%eax
  800dcd:	83 e8 04             	sub    $0x4,%eax
  800dd0:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800dd2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800dd5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800ddc:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800de3:	eb 1f                	jmp    800e04 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800de5:	83 ec 08             	sub    $0x8,%esp
  800de8:	ff 75 e8             	pushl  -0x18(%ebp)
  800deb:	8d 45 14             	lea    0x14(%ebp),%eax
  800dee:	50                   	push   %eax
  800def:	e8 e7 fb ff ff       	call   8009db <getuint>
  800df4:	83 c4 10             	add    $0x10,%esp
  800df7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800dfa:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800dfd:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800e04:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800e08:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800e0b:	83 ec 04             	sub    $0x4,%esp
  800e0e:	52                   	push   %edx
  800e0f:	ff 75 e4             	pushl  -0x1c(%ebp)
  800e12:	50                   	push   %eax
  800e13:	ff 75 f4             	pushl  -0xc(%ebp)
  800e16:	ff 75 f0             	pushl  -0x10(%ebp)
  800e19:	ff 75 0c             	pushl  0xc(%ebp)
  800e1c:	ff 75 08             	pushl  0x8(%ebp)
  800e1f:	e8 00 fb ff ff       	call   800924 <printnum>
  800e24:	83 c4 20             	add    $0x20,%esp
			break;
  800e27:	eb 46                	jmp    800e6f <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800e29:	83 ec 08             	sub    $0x8,%esp
  800e2c:	ff 75 0c             	pushl  0xc(%ebp)
  800e2f:	53                   	push   %ebx
  800e30:	8b 45 08             	mov    0x8(%ebp),%eax
  800e33:	ff d0                	call   *%eax
  800e35:	83 c4 10             	add    $0x10,%esp
			break;
  800e38:	eb 35                	jmp    800e6f <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800e3a:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800e41:	eb 2c                	jmp    800e6f <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800e43:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800e4a:	eb 23                	jmp    800e6f <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800e4c:	83 ec 08             	sub    $0x8,%esp
  800e4f:	ff 75 0c             	pushl  0xc(%ebp)
  800e52:	6a 25                	push   $0x25
  800e54:	8b 45 08             	mov    0x8(%ebp),%eax
  800e57:	ff d0                	call   *%eax
  800e59:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800e5c:	ff 4d 10             	decl   0x10(%ebp)
  800e5f:	eb 03                	jmp    800e64 <vprintfmt+0x3c3>
  800e61:	ff 4d 10             	decl   0x10(%ebp)
  800e64:	8b 45 10             	mov    0x10(%ebp),%eax
  800e67:	48                   	dec    %eax
  800e68:	8a 00                	mov    (%eax),%al
  800e6a:	3c 25                	cmp    $0x25,%al
  800e6c:	75 f3                	jne    800e61 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800e6e:	90                   	nop
		}
	}
  800e6f:	e9 35 fc ff ff       	jmp    800aa9 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800e74:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800e75:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800e78:	5b                   	pop    %ebx
  800e79:	5e                   	pop    %esi
  800e7a:	5d                   	pop    %ebp
  800e7b:	c3                   	ret    

00800e7c <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800e7c:	55                   	push   %ebp
  800e7d:	89 e5                	mov    %esp,%ebp
  800e7f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800e82:	8d 45 10             	lea    0x10(%ebp),%eax
  800e85:	83 c0 04             	add    $0x4,%eax
  800e88:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800e8b:	8b 45 10             	mov    0x10(%ebp),%eax
  800e8e:	ff 75 f4             	pushl  -0xc(%ebp)
  800e91:	50                   	push   %eax
  800e92:	ff 75 0c             	pushl  0xc(%ebp)
  800e95:	ff 75 08             	pushl  0x8(%ebp)
  800e98:	e8 04 fc ff ff       	call   800aa1 <vprintfmt>
  800e9d:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800ea0:	90                   	nop
  800ea1:	c9                   	leave  
  800ea2:	c3                   	ret    

00800ea3 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800ea3:	55                   	push   %ebp
  800ea4:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800ea6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ea9:	8b 40 08             	mov    0x8(%eax),%eax
  800eac:	8d 50 01             	lea    0x1(%eax),%edx
  800eaf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eb2:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800eb5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eb8:	8b 10                	mov    (%eax),%edx
  800eba:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ebd:	8b 40 04             	mov    0x4(%eax),%eax
  800ec0:	39 c2                	cmp    %eax,%edx
  800ec2:	73 12                	jae    800ed6 <sprintputch+0x33>
		*b->buf++ = ch;
  800ec4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ec7:	8b 00                	mov    (%eax),%eax
  800ec9:	8d 48 01             	lea    0x1(%eax),%ecx
  800ecc:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ecf:	89 0a                	mov    %ecx,(%edx)
  800ed1:	8b 55 08             	mov    0x8(%ebp),%edx
  800ed4:	88 10                	mov    %dl,(%eax)
}
  800ed6:	90                   	nop
  800ed7:	5d                   	pop    %ebp
  800ed8:	c3                   	ret    

00800ed9 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800ed9:	55                   	push   %ebp
  800eda:	89 e5                	mov    %esp,%ebp
  800edc:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800edf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee2:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800ee5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ee8:	8d 50 ff             	lea    -0x1(%eax),%edx
  800eeb:	8b 45 08             	mov    0x8(%ebp),%eax
  800eee:	01 d0                	add    %edx,%eax
  800ef0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ef3:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800efa:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800efe:	74 06                	je     800f06 <vsnprintf+0x2d>
  800f00:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f04:	7f 07                	jg     800f0d <vsnprintf+0x34>
		return -E_INVAL;
  800f06:	b8 03 00 00 00       	mov    $0x3,%eax
  800f0b:	eb 20                	jmp    800f2d <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800f0d:	ff 75 14             	pushl  0x14(%ebp)
  800f10:	ff 75 10             	pushl  0x10(%ebp)
  800f13:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800f16:	50                   	push   %eax
  800f17:	68 a3 0e 80 00       	push   $0x800ea3
  800f1c:	e8 80 fb ff ff       	call   800aa1 <vprintfmt>
  800f21:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800f24:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800f27:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800f2a:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800f2d:	c9                   	leave  
  800f2e:	c3                   	ret    

00800f2f <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800f2f:	55                   	push   %ebp
  800f30:	89 e5                	mov    %esp,%ebp
  800f32:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800f35:	8d 45 10             	lea    0x10(%ebp),%eax
  800f38:	83 c0 04             	add    $0x4,%eax
  800f3b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800f3e:	8b 45 10             	mov    0x10(%ebp),%eax
  800f41:	ff 75 f4             	pushl  -0xc(%ebp)
  800f44:	50                   	push   %eax
  800f45:	ff 75 0c             	pushl  0xc(%ebp)
  800f48:	ff 75 08             	pushl  0x8(%ebp)
  800f4b:	e8 89 ff ff ff       	call   800ed9 <vsnprintf>
  800f50:	83 c4 10             	add    $0x10,%esp
  800f53:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800f56:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800f59:	c9                   	leave  
  800f5a:	c3                   	ret    

00800f5b <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800f5b:	55                   	push   %ebp
  800f5c:	89 e5                	mov    %esp,%ebp
  800f5e:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800f61:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f68:	eb 06                	jmp    800f70 <strlen+0x15>
		n++;
  800f6a:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800f6d:	ff 45 08             	incl   0x8(%ebp)
  800f70:	8b 45 08             	mov    0x8(%ebp),%eax
  800f73:	8a 00                	mov    (%eax),%al
  800f75:	84 c0                	test   %al,%al
  800f77:	75 f1                	jne    800f6a <strlen+0xf>
		n++;
	return n;
  800f79:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f7c:	c9                   	leave  
  800f7d:	c3                   	ret    

00800f7e <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800f7e:	55                   	push   %ebp
  800f7f:	89 e5                	mov    %esp,%ebp
  800f81:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800f84:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f8b:	eb 09                	jmp    800f96 <strnlen+0x18>
		n++;
  800f8d:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800f90:	ff 45 08             	incl   0x8(%ebp)
  800f93:	ff 4d 0c             	decl   0xc(%ebp)
  800f96:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f9a:	74 09                	je     800fa5 <strnlen+0x27>
  800f9c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f9f:	8a 00                	mov    (%eax),%al
  800fa1:	84 c0                	test   %al,%al
  800fa3:	75 e8                	jne    800f8d <strnlen+0xf>
		n++;
	return n;
  800fa5:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800fa8:	c9                   	leave  
  800fa9:	c3                   	ret    

00800faa <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800faa:	55                   	push   %ebp
  800fab:	89 e5                	mov    %esp,%ebp
  800fad:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800fb0:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800fb6:	90                   	nop
  800fb7:	8b 45 08             	mov    0x8(%ebp),%eax
  800fba:	8d 50 01             	lea    0x1(%eax),%edx
  800fbd:	89 55 08             	mov    %edx,0x8(%ebp)
  800fc0:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fc3:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fc6:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800fc9:	8a 12                	mov    (%edx),%dl
  800fcb:	88 10                	mov    %dl,(%eax)
  800fcd:	8a 00                	mov    (%eax),%al
  800fcf:	84 c0                	test   %al,%al
  800fd1:	75 e4                	jne    800fb7 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800fd3:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800fd6:	c9                   	leave  
  800fd7:	c3                   	ret    

00800fd8 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800fd8:	55                   	push   %ebp
  800fd9:	89 e5                	mov    %esp,%ebp
  800fdb:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800fde:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe1:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800fe4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800feb:	eb 1f                	jmp    80100c <strncpy+0x34>
		*dst++ = *src;
  800fed:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff0:	8d 50 01             	lea    0x1(%eax),%edx
  800ff3:	89 55 08             	mov    %edx,0x8(%ebp)
  800ff6:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ff9:	8a 12                	mov    (%edx),%dl
  800ffb:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800ffd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801000:	8a 00                	mov    (%eax),%al
  801002:	84 c0                	test   %al,%al
  801004:	74 03                	je     801009 <strncpy+0x31>
			src++;
  801006:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  801009:	ff 45 fc             	incl   -0x4(%ebp)
  80100c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80100f:	3b 45 10             	cmp    0x10(%ebp),%eax
  801012:	72 d9                	jb     800fed <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  801014:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801017:	c9                   	leave  
  801018:	c3                   	ret    

00801019 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  801019:	55                   	push   %ebp
  80101a:	89 e5                	mov    %esp,%ebp
  80101c:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  80101f:	8b 45 08             	mov    0x8(%ebp),%eax
  801022:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801025:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801029:	74 30                	je     80105b <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  80102b:	eb 16                	jmp    801043 <strlcpy+0x2a>
			*dst++ = *src++;
  80102d:	8b 45 08             	mov    0x8(%ebp),%eax
  801030:	8d 50 01             	lea    0x1(%eax),%edx
  801033:	89 55 08             	mov    %edx,0x8(%ebp)
  801036:	8b 55 0c             	mov    0xc(%ebp),%edx
  801039:	8d 4a 01             	lea    0x1(%edx),%ecx
  80103c:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80103f:	8a 12                	mov    (%edx),%dl
  801041:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801043:	ff 4d 10             	decl   0x10(%ebp)
  801046:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80104a:	74 09                	je     801055 <strlcpy+0x3c>
  80104c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80104f:	8a 00                	mov    (%eax),%al
  801051:	84 c0                	test   %al,%al
  801053:	75 d8                	jne    80102d <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801055:	8b 45 08             	mov    0x8(%ebp),%eax
  801058:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  80105b:	8b 55 08             	mov    0x8(%ebp),%edx
  80105e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801061:	29 c2                	sub    %eax,%edx
  801063:	89 d0                	mov    %edx,%eax
}
  801065:	c9                   	leave  
  801066:	c3                   	ret    

00801067 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801067:	55                   	push   %ebp
  801068:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80106a:	eb 06                	jmp    801072 <strcmp+0xb>
		p++, q++;
  80106c:	ff 45 08             	incl   0x8(%ebp)
  80106f:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801072:	8b 45 08             	mov    0x8(%ebp),%eax
  801075:	8a 00                	mov    (%eax),%al
  801077:	84 c0                	test   %al,%al
  801079:	74 0e                	je     801089 <strcmp+0x22>
  80107b:	8b 45 08             	mov    0x8(%ebp),%eax
  80107e:	8a 10                	mov    (%eax),%dl
  801080:	8b 45 0c             	mov    0xc(%ebp),%eax
  801083:	8a 00                	mov    (%eax),%al
  801085:	38 c2                	cmp    %al,%dl
  801087:	74 e3                	je     80106c <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801089:	8b 45 08             	mov    0x8(%ebp),%eax
  80108c:	8a 00                	mov    (%eax),%al
  80108e:	0f b6 d0             	movzbl %al,%edx
  801091:	8b 45 0c             	mov    0xc(%ebp),%eax
  801094:	8a 00                	mov    (%eax),%al
  801096:	0f b6 c0             	movzbl %al,%eax
  801099:	29 c2                	sub    %eax,%edx
  80109b:	89 d0                	mov    %edx,%eax
}
  80109d:	5d                   	pop    %ebp
  80109e:	c3                   	ret    

0080109f <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  80109f:	55                   	push   %ebp
  8010a0:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8010a2:	eb 09                	jmp    8010ad <strncmp+0xe>
		n--, p++, q++;
  8010a4:	ff 4d 10             	decl   0x10(%ebp)
  8010a7:	ff 45 08             	incl   0x8(%ebp)
  8010aa:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8010ad:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010b1:	74 17                	je     8010ca <strncmp+0x2b>
  8010b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b6:	8a 00                	mov    (%eax),%al
  8010b8:	84 c0                	test   %al,%al
  8010ba:	74 0e                	je     8010ca <strncmp+0x2b>
  8010bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8010bf:	8a 10                	mov    (%eax),%dl
  8010c1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010c4:	8a 00                	mov    (%eax),%al
  8010c6:	38 c2                	cmp    %al,%dl
  8010c8:	74 da                	je     8010a4 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8010ca:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010ce:	75 07                	jne    8010d7 <strncmp+0x38>
		return 0;
  8010d0:	b8 00 00 00 00       	mov    $0x0,%eax
  8010d5:	eb 14                	jmp    8010eb <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8010d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8010da:	8a 00                	mov    (%eax),%al
  8010dc:	0f b6 d0             	movzbl %al,%edx
  8010df:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010e2:	8a 00                	mov    (%eax),%al
  8010e4:	0f b6 c0             	movzbl %al,%eax
  8010e7:	29 c2                	sub    %eax,%edx
  8010e9:	89 d0                	mov    %edx,%eax
}
  8010eb:	5d                   	pop    %ebp
  8010ec:	c3                   	ret    

008010ed <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8010ed:	55                   	push   %ebp
  8010ee:	89 e5                	mov    %esp,%ebp
  8010f0:	83 ec 04             	sub    $0x4,%esp
  8010f3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010f6:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8010f9:	eb 12                	jmp    80110d <strchr+0x20>
		if (*s == c)
  8010fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8010fe:	8a 00                	mov    (%eax),%al
  801100:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801103:	75 05                	jne    80110a <strchr+0x1d>
			return (char *) s;
  801105:	8b 45 08             	mov    0x8(%ebp),%eax
  801108:	eb 11                	jmp    80111b <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80110a:	ff 45 08             	incl   0x8(%ebp)
  80110d:	8b 45 08             	mov    0x8(%ebp),%eax
  801110:	8a 00                	mov    (%eax),%al
  801112:	84 c0                	test   %al,%al
  801114:	75 e5                	jne    8010fb <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801116:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80111b:	c9                   	leave  
  80111c:	c3                   	ret    

0080111d <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  80111d:	55                   	push   %ebp
  80111e:	89 e5                	mov    %esp,%ebp
  801120:	83 ec 04             	sub    $0x4,%esp
  801123:	8b 45 0c             	mov    0xc(%ebp),%eax
  801126:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801129:	eb 0d                	jmp    801138 <strfind+0x1b>
		if (*s == c)
  80112b:	8b 45 08             	mov    0x8(%ebp),%eax
  80112e:	8a 00                	mov    (%eax),%al
  801130:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801133:	74 0e                	je     801143 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801135:	ff 45 08             	incl   0x8(%ebp)
  801138:	8b 45 08             	mov    0x8(%ebp),%eax
  80113b:	8a 00                	mov    (%eax),%al
  80113d:	84 c0                	test   %al,%al
  80113f:	75 ea                	jne    80112b <strfind+0xe>
  801141:	eb 01                	jmp    801144 <strfind+0x27>
		if (*s == c)
			break;
  801143:	90                   	nop
	return (char *) s;
  801144:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801147:	c9                   	leave  
  801148:	c3                   	ret    

00801149 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801149:	55                   	push   %ebp
  80114a:	89 e5                	mov    %esp,%ebp
  80114c:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80114f:	8b 45 08             	mov    0x8(%ebp),%eax
  801152:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801155:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801159:	76 63                	jbe    8011be <memset+0x75>
		uint64 data_block = c;
  80115b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80115e:	99                   	cltd   
  80115f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801162:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801165:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801168:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80116b:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  80116f:	c1 e0 08             	shl    $0x8,%eax
  801172:	09 45 f0             	or     %eax,-0x10(%ebp)
  801175:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801178:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80117b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80117e:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801182:	c1 e0 10             	shl    $0x10,%eax
  801185:	09 45 f0             	or     %eax,-0x10(%ebp)
  801188:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80118b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80118e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801191:	89 c2                	mov    %eax,%edx
  801193:	b8 00 00 00 00       	mov    $0x0,%eax
  801198:	09 45 f0             	or     %eax,-0x10(%ebp)
  80119b:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  80119e:	eb 18                	jmp    8011b8 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8011a0:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8011a3:	8d 41 08             	lea    0x8(%ecx),%eax
  8011a6:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8011a9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011ac:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011af:	89 01                	mov    %eax,(%ecx)
  8011b1:	89 51 04             	mov    %edx,0x4(%ecx)
  8011b4:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8011b8:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8011bc:	77 e2                	ja     8011a0 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8011be:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011c2:	74 23                	je     8011e7 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8011c4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011c7:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8011ca:	eb 0e                	jmp    8011da <memset+0x91>
			*p8++ = (uint8)c;
  8011cc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011cf:	8d 50 01             	lea    0x1(%eax),%edx
  8011d2:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8011d5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8011d8:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8011da:	8b 45 10             	mov    0x10(%ebp),%eax
  8011dd:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011e0:	89 55 10             	mov    %edx,0x10(%ebp)
  8011e3:	85 c0                	test   %eax,%eax
  8011e5:	75 e5                	jne    8011cc <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8011e7:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011ea:	c9                   	leave  
  8011eb:	c3                   	ret    

008011ec <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8011ec:	55                   	push   %ebp
  8011ed:	89 e5                	mov    %esp,%ebp
  8011ef:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8011f2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011f5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8011f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011fb:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8011fe:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801202:	76 24                	jbe    801228 <memcpy+0x3c>
		while(n >= 8){
  801204:	eb 1c                	jmp    801222 <memcpy+0x36>
			*d64 = *s64;
  801206:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801209:	8b 50 04             	mov    0x4(%eax),%edx
  80120c:	8b 00                	mov    (%eax),%eax
  80120e:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801211:	89 01                	mov    %eax,(%ecx)
  801213:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801216:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80121a:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  80121e:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801222:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801226:	77 de                	ja     801206 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801228:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80122c:	74 31                	je     80125f <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80122e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801231:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801234:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801237:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80123a:	eb 16                	jmp    801252 <memcpy+0x66>
			*d8++ = *s8++;
  80123c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80123f:	8d 50 01             	lea    0x1(%eax),%edx
  801242:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801245:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801248:	8d 4a 01             	lea    0x1(%edx),%ecx
  80124b:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80124e:	8a 12                	mov    (%edx),%dl
  801250:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801252:	8b 45 10             	mov    0x10(%ebp),%eax
  801255:	8d 50 ff             	lea    -0x1(%eax),%edx
  801258:	89 55 10             	mov    %edx,0x10(%ebp)
  80125b:	85 c0                	test   %eax,%eax
  80125d:	75 dd                	jne    80123c <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80125f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801262:	c9                   	leave  
  801263:	c3                   	ret    

00801264 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801264:	55                   	push   %ebp
  801265:	89 e5                	mov    %esp,%ebp
  801267:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80126a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80126d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801270:	8b 45 08             	mov    0x8(%ebp),%eax
  801273:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801276:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801279:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80127c:	73 50                	jae    8012ce <memmove+0x6a>
  80127e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801281:	8b 45 10             	mov    0x10(%ebp),%eax
  801284:	01 d0                	add    %edx,%eax
  801286:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801289:	76 43                	jbe    8012ce <memmove+0x6a>
		s += n;
  80128b:	8b 45 10             	mov    0x10(%ebp),%eax
  80128e:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801291:	8b 45 10             	mov    0x10(%ebp),%eax
  801294:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801297:	eb 10                	jmp    8012a9 <memmove+0x45>
			*--d = *--s;
  801299:	ff 4d f8             	decl   -0x8(%ebp)
  80129c:	ff 4d fc             	decl   -0x4(%ebp)
  80129f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012a2:	8a 10                	mov    (%eax),%dl
  8012a4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012a7:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8012a9:	8b 45 10             	mov    0x10(%ebp),%eax
  8012ac:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012af:	89 55 10             	mov    %edx,0x10(%ebp)
  8012b2:	85 c0                	test   %eax,%eax
  8012b4:	75 e3                	jne    801299 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8012b6:	eb 23                	jmp    8012db <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8012b8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012bb:	8d 50 01             	lea    0x1(%eax),%edx
  8012be:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8012c1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012c4:	8d 4a 01             	lea    0x1(%edx),%ecx
  8012c7:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8012ca:	8a 12                	mov    (%edx),%dl
  8012cc:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8012ce:	8b 45 10             	mov    0x10(%ebp),%eax
  8012d1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012d4:	89 55 10             	mov    %edx,0x10(%ebp)
  8012d7:	85 c0                	test   %eax,%eax
  8012d9:	75 dd                	jne    8012b8 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8012db:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8012de:	c9                   	leave  
  8012df:	c3                   	ret    

008012e0 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8012e0:	55                   	push   %ebp
  8012e1:	89 e5                	mov    %esp,%ebp
  8012e3:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8012e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8012ec:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ef:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8012f2:	eb 2a                	jmp    80131e <memcmp+0x3e>
		if (*s1 != *s2)
  8012f4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012f7:	8a 10                	mov    (%eax),%dl
  8012f9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012fc:	8a 00                	mov    (%eax),%al
  8012fe:	38 c2                	cmp    %al,%dl
  801300:	74 16                	je     801318 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801302:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801305:	8a 00                	mov    (%eax),%al
  801307:	0f b6 d0             	movzbl %al,%edx
  80130a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80130d:	8a 00                	mov    (%eax),%al
  80130f:	0f b6 c0             	movzbl %al,%eax
  801312:	29 c2                	sub    %eax,%edx
  801314:	89 d0                	mov    %edx,%eax
  801316:	eb 18                	jmp    801330 <memcmp+0x50>
		s1++, s2++;
  801318:	ff 45 fc             	incl   -0x4(%ebp)
  80131b:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80131e:	8b 45 10             	mov    0x10(%ebp),%eax
  801321:	8d 50 ff             	lea    -0x1(%eax),%edx
  801324:	89 55 10             	mov    %edx,0x10(%ebp)
  801327:	85 c0                	test   %eax,%eax
  801329:	75 c9                	jne    8012f4 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80132b:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801330:	c9                   	leave  
  801331:	c3                   	ret    

00801332 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801332:	55                   	push   %ebp
  801333:	89 e5                	mov    %esp,%ebp
  801335:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801338:	8b 55 08             	mov    0x8(%ebp),%edx
  80133b:	8b 45 10             	mov    0x10(%ebp),%eax
  80133e:	01 d0                	add    %edx,%eax
  801340:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801343:	eb 15                	jmp    80135a <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801345:	8b 45 08             	mov    0x8(%ebp),%eax
  801348:	8a 00                	mov    (%eax),%al
  80134a:	0f b6 d0             	movzbl %al,%edx
  80134d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801350:	0f b6 c0             	movzbl %al,%eax
  801353:	39 c2                	cmp    %eax,%edx
  801355:	74 0d                	je     801364 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801357:	ff 45 08             	incl   0x8(%ebp)
  80135a:	8b 45 08             	mov    0x8(%ebp),%eax
  80135d:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801360:	72 e3                	jb     801345 <memfind+0x13>
  801362:	eb 01                	jmp    801365 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801364:	90                   	nop
	return (void *) s;
  801365:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801368:	c9                   	leave  
  801369:	c3                   	ret    

0080136a <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80136a:	55                   	push   %ebp
  80136b:	89 e5                	mov    %esp,%ebp
  80136d:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801370:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801377:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80137e:	eb 03                	jmp    801383 <strtol+0x19>
		s++;
  801380:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801383:	8b 45 08             	mov    0x8(%ebp),%eax
  801386:	8a 00                	mov    (%eax),%al
  801388:	3c 20                	cmp    $0x20,%al
  80138a:	74 f4                	je     801380 <strtol+0x16>
  80138c:	8b 45 08             	mov    0x8(%ebp),%eax
  80138f:	8a 00                	mov    (%eax),%al
  801391:	3c 09                	cmp    $0x9,%al
  801393:	74 eb                	je     801380 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801395:	8b 45 08             	mov    0x8(%ebp),%eax
  801398:	8a 00                	mov    (%eax),%al
  80139a:	3c 2b                	cmp    $0x2b,%al
  80139c:	75 05                	jne    8013a3 <strtol+0x39>
		s++;
  80139e:	ff 45 08             	incl   0x8(%ebp)
  8013a1:	eb 13                	jmp    8013b6 <strtol+0x4c>
	else if (*s == '-')
  8013a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a6:	8a 00                	mov    (%eax),%al
  8013a8:	3c 2d                	cmp    $0x2d,%al
  8013aa:	75 0a                	jne    8013b6 <strtol+0x4c>
		s++, neg = 1;
  8013ac:	ff 45 08             	incl   0x8(%ebp)
  8013af:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8013b6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8013ba:	74 06                	je     8013c2 <strtol+0x58>
  8013bc:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8013c0:	75 20                	jne    8013e2 <strtol+0x78>
  8013c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c5:	8a 00                	mov    (%eax),%al
  8013c7:	3c 30                	cmp    $0x30,%al
  8013c9:	75 17                	jne    8013e2 <strtol+0x78>
  8013cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ce:	40                   	inc    %eax
  8013cf:	8a 00                	mov    (%eax),%al
  8013d1:	3c 78                	cmp    $0x78,%al
  8013d3:	75 0d                	jne    8013e2 <strtol+0x78>
		s += 2, base = 16;
  8013d5:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8013d9:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8013e0:	eb 28                	jmp    80140a <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8013e2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8013e6:	75 15                	jne    8013fd <strtol+0x93>
  8013e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013eb:	8a 00                	mov    (%eax),%al
  8013ed:	3c 30                	cmp    $0x30,%al
  8013ef:	75 0c                	jne    8013fd <strtol+0x93>
		s++, base = 8;
  8013f1:	ff 45 08             	incl   0x8(%ebp)
  8013f4:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8013fb:	eb 0d                	jmp    80140a <strtol+0xa0>
	else if (base == 0)
  8013fd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801401:	75 07                	jne    80140a <strtol+0xa0>
		base = 10;
  801403:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80140a:	8b 45 08             	mov    0x8(%ebp),%eax
  80140d:	8a 00                	mov    (%eax),%al
  80140f:	3c 2f                	cmp    $0x2f,%al
  801411:	7e 19                	jle    80142c <strtol+0xc2>
  801413:	8b 45 08             	mov    0x8(%ebp),%eax
  801416:	8a 00                	mov    (%eax),%al
  801418:	3c 39                	cmp    $0x39,%al
  80141a:	7f 10                	jg     80142c <strtol+0xc2>
			dig = *s - '0';
  80141c:	8b 45 08             	mov    0x8(%ebp),%eax
  80141f:	8a 00                	mov    (%eax),%al
  801421:	0f be c0             	movsbl %al,%eax
  801424:	83 e8 30             	sub    $0x30,%eax
  801427:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80142a:	eb 42                	jmp    80146e <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80142c:	8b 45 08             	mov    0x8(%ebp),%eax
  80142f:	8a 00                	mov    (%eax),%al
  801431:	3c 60                	cmp    $0x60,%al
  801433:	7e 19                	jle    80144e <strtol+0xe4>
  801435:	8b 45 08             	mov    0x8(%ebp),%eax
  801438:	8a 00                	mov    (%eax),%al
  80143a:	3c 7a                	cmp    $0x7a,%al
  80143c:	7f 10                	jg     80144e <strtol+0xe4>
			dig = *s - 'a' + 10;
  80143e:	8b 45 08             	mov    0x8(%ebp),%eax
  801441:	8a 00                	mov    (%eax),%al
  801443:	0f be c0             	movsbl %al,%eax
  801446:	83 e8 57             	sub    $0x57,%eax
  801449:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80144c:	eb 20                	jmp    80146e <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80144e:	8b 45 08             	mov    0x8(%ebp),%eax
  801451:	8a 00                	mov    (%eax),%al
  801453:	3c 40                	cmp    $0x40,%al
  801455:	7e 39                	jle    801490 <strtol+0x126>
  801457:	8b 45 08             	mov    0x8(%ebp),%eax
  80145a:	8a 00                	mov    (%eax),%al
  80145c:	3c 5a                	cmp    $0x5a,%al
  80145e:	7f 30                	jg     801490 <strtol+0x126>
			dig = *s - 'A' + 10;
  801460:	8b 45 08             	mov    0x8(%ebp),%eax
  801463:	8a 00                	mov    (%eax),%al
  801465:	0f be c0             	movsbl %al,%eax
  801468:	83 e8 37             	sub    $0x37,%eax
  80146b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80146e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801471:	3b 45 10             	cmp    0x10(%ebp),%eax
  801474:	7d 19                	jge    80148f <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801476:	ff 45 08             	incl   0x8(%ebp)
  801479:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80147c:	0f af 45 10          	imul   0x10(%ebp),%eax
  801480:	89 c2                	mov    %eax,%edx
  801482:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801485:	01 d0                	add    %edx,%eax
  801487:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80148a:	e9 7b ff ff ff       	jmp    80140a <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80148f:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801490:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801494:	74 08                	je     80149e <strtol+0x134>
		*endptr = (char *) s;
  801496:	8b 45 0c             	mov    0xc(%ebp),%eax
  801499:	8b 55 08             	mov    0x8(%ebp),%edx
  80149c:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80149e:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8014a2:	74 07                	je     8014ab <strtol+0x141>
  8014a4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014a7:	f7 d8                	neg    %eax
  8014a9:	eb 03                	jmp    8014ae <strtol+0x144>
  8014ab:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8014ae:	c9                   	leave  
  8014af:	c3                   	ret    

008014b0 <ltostr>:

void
ltostr(long value, char *str)
{
  8014b0:	55                   	push   %ebp
  8014b1:	89 e5                	mov    %esp,%ebp
  8014b3:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8014b6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8014bd:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8014c4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8014c8:	79 13                	jns    8014dd <ltostr+0x2d>
	{
		neg = 1;
  8014ca:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8014d1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d4:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8014d7:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8014da:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8014dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e0:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8014e5:	99                   	cltd   
  8014e6:	f7 f9                	idiv   %ecx
  8014e8:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8014eb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014ee:	8d 50 01             	lea    0x1(%eax),%edx
  8014f1:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8014f4:	89 c2                	mov    %eax,%edx
  8014f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014f9:	01 d0                	add    %edx,%eax
  8014fb:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8014fe:	83 c2 30             	add    $0x30,%edx
  801501:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801503:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801506:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80150b:	f7 e9                	imul   %ecx
  80150d:	c1 fa 02             	sar    $0x2,%edx
  801510:	89 c8                	mov    %ecx,%eax
  801512:	c1 f8 1f             	sar    $0x1f,%eax
  801515:	29 c2                	sub    %eax,%edx
  801517:	89 d0                	mov    %edx,%eax
  801519:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80151c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801520:	75 bb                	jne    8014dd <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801522:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801529:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80152c:	48                   	dec    %eax
  80152d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801530:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801534:	74 3d                	je     801573 <ltostr+0xc3>
		start = 1 ;
  801536:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80153d:	eb 34                	jmp    801573 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80153f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801542:	8b 45 0c             	mov    0xc(%ebp),%eax
  801545:	01 d0                	add    %edx,%eax
  801547:	8a 00                	mov    (%eax),%al
  801549:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80154c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80154f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801552:	01 c2                	add    %eax,%edx
  801554:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801557:	8b 45 0c             	mov    0xc(%ebp),%eax
  80155a:	01 c8                	add    %ecx,%eax
  80155c:	8a 00                	mov    (%eax),%al
  80155e:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801560:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801563:	8b 45 0c             	mov    0xc(%ebp),%eax
  801566:	01 c2                	add    %eax,%edx
  801568:	8a 45 eb             	mov    -0x15(%ebp),%al
  80156b:	88 02                	mov    %al,(%edx)
		start++ ;
  80156d:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801570:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801573:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801576:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801579:	7c c4                	jl     80153f <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80157b:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80157e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801581:	01 d0                	add    %edx,%eax
  801583:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801586:	90                   	nop
  801587:	c9                   	leave  
  801588:	c3                   	ret    

00801589 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801589:	55                   	push   %ebp
  80158a:	89 e5                	mov    %esp,%ebp
  80158c:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80158f:	ff 75 08             	pushl  0x8(%ebp)
  801592:	e8 c4 f9 ff ff       	call   800f5b <strlen>
  801597:	83 c4 04             	add    $0x4,%esp
  80159a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80159d:	ff 75 0c             	pushl  0xc(%ebp)
  8015a0:	e8 b6 f9 ff ff       	call   800f5b <strlen>
  8015a5:	83 c4 04             	add    $0x4,%esp
  8015a8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8015ab:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8015b2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8015b9:	eb 17                	jmp    8015d2 <strcconcat+0x49>
		final[s] = str1[s] ;
  8015bb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015be:	8b 45 10             	mov    0x10(%ebp),%eax
  8015c1:	01 c2                	add    %eax,%edx
  8015c3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c9:	01 c8                	add    %ecx,%eax
  8015cb:	8a 00                	mov    (%eax),%al
  8015cd:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8015cf:	ff 45 fc             	incl   -0x4(%ebp)
  8015d2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015d5:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8015d8:	7c e1                	jl     8015bb <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8015da:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8015e1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8015e8:	eb 1f                	jmp    801609 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8015ea:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015ed:	8d 50 01             	lea    0x1(%eax),%edx
  8015f0:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8015f3:	89 c2                	mov    %eax,%edx
  8015f5:	8b 45 10             	mov    0x10(%ebp),%eax
  8015f8:	01 c2                	add    %eax,%edx
  8015fa:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8015fd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801600:	01 c8                	add    %ecx,%eax
  801602:	8a 00                	mov    (%eax),%al
  801604:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801606:	ff 45 f8             	incl   -0x8(%ebp)
  801609:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80160c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80160f:	7c d9                	jl     8015ea <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801611:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801614:	8b 45 10             	mov    0x10(%ebp),%eax
  801617:	01 d0                	add    %edx,%eax
  801619:	c6 00 00             	movb   $0x0,(%eax)
}
  80161c:	90                   	nop
  80161d:	c9                   	leave  
  80161e:	c3                   	ret    

0080161f <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80161f:	55                   	push   %ebp
  801620:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801622:	8b 45 14             	mov    0x14(%ebp),%eax
  801625:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80162b:	8b 45 14             	mov    0x14(%ebp),%eax
  80162e:	8b 00                	mov    (%eax),%eax
  801630:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801637:	8b 45 10             	mov    0x10(%ebp),%eax
  80163a:	01 d0                	add    %edx,%eax
  80163c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801642:	eb 0c                	jmp    801650 <strsplit+0x31>
			*string++ = 0;
  801644:	8b 45 08             	mov    0x8(%ebp),%eax
  801647:	8d 50 01             	lea    0x1(%eax),%edx
  80164a:	89 55 08             	mov    %edx,0x8(%ebp)
  80164d:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801650:	8b 45 08             	mov    0x8(%ebp),%eax
  801653:	8a 00                	mov    (%eax),%al
  801655:	84 c0                	test   %al,%al
  801657:	74 18                	je     801671 <strsplit+0x52>
  801659:	8b 45 08             	mov    0x8(%ebp),%eax
  80165c:	8a 00                	mov    (%eax),%al
  80165e:	0f be c0             	movsbl %al,%eax
  801661:	50                   	push   %eax
  801662:	ff 75 0c             	pushl  0xc(%ebp)
  801665:	e8 83 fa ff ff       	call   8010ed <strchr>
  80166a:	83 c4 08             	add    $0x8,%esp
  80166d:	85 c0                	test   %eax,%eax
  80166f:	75 d3                	jne    801644 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801671:	8b 45 08             	mov    0x8(%ebp),%eax
  801674:	8a 00                	mov    (%eax),%al
  801676:	84 c0                	test   %al,%al
  801678:	74 5a                	je     8016d4 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80167a:	8b 45 14             	mov    0x14(%ebp),%eax
  80167d:	8b 00                	mov    (%eax),%eax
  80167f:	83 f8 0f             	cmp    $0xf,%eax
  801682:	75 07                	jne    80168b <strsplit+0x6c>
		{
			return 0;
  801684:	b8 00 00 00 00       	mov    $0x0,%eax
  801689:	eb 66                	jmp    8016f1 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80168b:	8b 45 14             	mov    0x14(%ebp),%eax
  80168e:	8b 00                	mov    (%eax),%eax
  801690:	8d 48 01             	lea    0x1(%eax),%ecx
  801693:	8b 55 14             	mov    0x14(%ebp),%edx
  801696:	89 0a                	mov    %ecx,(%edx)
  801698:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80169f:	8b 45 10             	mov    0x10(%ebp),%eax
  8016a2:	01 c2                	add    %eax,%edx
  8016a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a7:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8016a9:	eb 03                	jmp    8016ae <strsplit+0x8f>
			string++;
  8016ab:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8016ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8016b1:	8a 00                	mov    (%eax),%al
  8016b3:	84 c0                	test   %al,%al
  8016b5:	74 8b                	je     801642 <strsplit+0x23>
  8016b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ba:	8a 00                	mov    (%eax),%al
  8016bc:	0f be c0             	movsbl %al,%eax
  8016bf:	50                   	push   %eax
  8016c0:	ff 75 0c             	pushl  0xc(%ebp)
  8016c3:	e8 25 fa ff ff       	call   8010ed <strchr>
  8016c8:	83 c4 08             	add    $0x8,%esp
  8016cb:	85 c0                	test   %eax,%eax
  8016cd:	74 dc                	je     8016ab <strsplit+0x8c>
			string++;
	}
  8016cf:	e9 6e ff ff ff       	jmp    801642 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8016d4:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8016d5:	8b 45 14             	mov    0x14(%ebp),%eax
  8016d8:	8b 00                	mov    (%eax),%eax
  8016da:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8016e1:	8b 45 10             	mov    0x10(%ebp),%eax
  8016e4:	01 d0                	add    %edx,%eax
  8016e6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8016ec:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8016f1:	c9                   	leave  
  8016f2:	c3                   	ret    

008016f3 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8016f3:	55                   	push   %ebp
  8016f4:	89 e5                	mov    %esp,%ebp
  8016f6:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8016f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8016fc:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8016ff:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801706:	eb 4a                	jmp    801752 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801708:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80170b:	8b 45 08             	mov    0x8(%ebp),%eax
  80170e:	01 c2                	add    %eax,%edx
  801710:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801713:	8b 45 0c             	mov    0xc(%ebp),%eax
  801716:	01 c8                	add    %ecx,%eax
  801718:	8a 00                	mov    (%eax),%al
  80171a:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80171c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80171f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801722:	01 d0                	add    %edx,%eax
  801724:	8a 00                	mov    (%eax),%al
  801726:	3c 40                	cmp    $0x40,%al
  801728:	7e 25                	jle    80174f <str2lower+0x5c>
  80172a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80172d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801730:	01 d0                	add    %edx,%eax
  801732:	8a 00                	mov    (%eax),%al
  801734:	3c 5a                	cmp    $0x5a,%al
  801736:	7f 17                	jg     80174f <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801738:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80173b:	8b 45 08             	mov    0x8(%ebp),%eax
  80173e:	01 d0                	add    %edx,%eax
  801740:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801743:	8b 55 08             	mov    0x8(%ebp),%edx
  801746:	01 ca                	add    %ecx,%edx
  801748:	8a 12                	mov    (%edx),%dl
  80174a:	83 c2 20             	add    $0x20,%edx
  80174d:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80174f:	ff 45 fc             	incl   -0x4(%ebp)
  801752:	ff 75 0c             	pushl  0xc(%ebp)
  801755:	e8 01 f8 ff ff       	call   800f5b <strlen>
  80175a:	83 c4 04             	add    $0x4,%esp
  80175d:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801760:	7f a6                	jg     801708 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801762:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801765:	c9                   	leave  
  801766:	c3                   	ret    

00801767 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801767:	55                   	push   %ebp
  801768:	89 e5                	mov    %esp,%ebp
  80176a:	57                   	push   %edi
  80176b:	56                   	push   %esi
  80176c:	53                   	push   %ebx
  80176d:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801770:	8b 45 08             	mov    0x8(%ebp),%eax
  801773:	8b 55 0c             	mov    0xc(%ebp),%edx
  801776:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801779:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80177c:	8b 7d 18             	mov    0x18(%ebp),%edi
  80177f:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801782:	cd 30                	int    $0x30
  801784:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801787:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80178a:	83 c4 10             	add    $0x10,%esp
  80178d:	5b                   	pop    %ebx
  80178e:	5e                   	pop    %esi
  80178f:	5f                   	pop    %edi
  801790:	5d                   	pop    %ebp
  801791:	c3                   	ret    

00801792 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801792:	55                   	push   %ebp
  801793:	89 e5                	mov    %esp,%ebp
  801795:	83 ec 04             	sub    $0x4,%esp
  801798:	8b 45 10             	mov    0x10(%ebp),%eax
  80179b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80179e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8017a1:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8017a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a8:	6a 00                	push   $0x0
  8017aa:	51                   	push   %ecx
  8017ab:	52                   	push   %edx
  8017ac:	ff 75 0c             	pushl  0xc(%ebp)
  8017af:	50                   	push   %eax
  8017b0:	6a 00                	push   $0x0
  8017b2:	e8 b0 ff ff ff       	call   801767 <syscall>
  8017b7:	83 c4 18             	add    $0x18,%esp
}
  8017ba:	90                   	nop
  8017bb:	c9                   	leave  
  8017bc:	c3                   	ret    

008017bd <sys_cgetc>:

int
sys_cgetc(void)
{
  8017bd:	55                   	push   %ebp
  8017be:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8017c0:	6a 00                	push   $0x0
  8017c2:	6a 00                	push   $0x0
  8017c4:	6a 00                	push   $0x0
  8017c6:	6a 00                	push   $0x0
  8017c8:	6a 00                	push   $0x0
  8017ca:	6a 02                	push   $0x2
  8017cc:	e8 96 ff ff ff       	call   801767 <syscall>
  8017d1:	83 c4 18             	add    $0x18,%esp
}
  8017d4:	c9                   	leave  
  8017d5:	c3                   	ret    

008017d6 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8017d6:	55                   	push   %ebp
  8017d7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8017d9:	6a 00                	push   $0x0
  8017db:	6a 00                	push   $0x0
  8017dd:	6a 00                	push   $0x0
  8017df:	6a 00                	push   $0x0
  8017e1:	6a 00                	push   $0x0
  8017e3:	6a 03                	push   $0x3
  8017e5:	e8 7d ff ff ff       	call   801767 <syscall>
  8017ea:	83 c4 18             	add    $0x18,%esp
}
  8017ed:	90                   	nop
  8017ee:	c9                   	leave  
  8017ef:	c3                   	ret    

008017f0 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8017f0:	55                   	push   %ebp
  8017f1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8017f3:	6a 00                	push   $0x0
  8017f5:	6a 00                	push   $0x0
  8017f7:	6a 00                	push   $0x0
  8017f9:	6a 00                	push   $0x0
  8017fb:	6a 00                	push   $0x0
  8017fd:	6a 04                	push   $0x4
  8017ff:	e8 63 ff ff ff       	call   801767 <syscall>
  801804:	83 c4 18             	add    $0x18,%esp
}
  801807:	90                   	nop
  801808:	c9                   	leave  
  801809:	c3                   	ret    

0080180a <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80180a:	55                   	push   %ebp
  80180b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80180d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801810:	8b 45 08             	mov    0x8(%ebp),%eax
  801813:	6a 00                	push   $0x0
  801815:	6a 00                	push   $0x0
  801817:	6a 00                	push   $0x0
  801819:	52                   	push   %edx
  80181a:	50                   	push   %eax
  80181b:	6a 08                	push   $0x8
  80181d:	e8 45 ff ff ff       	call   801767 <syscall>
  801822:	83 c4 18             	add    $0x18,%esp
}
  801825:	c9                   	leave  
  801826:	c3                   	ret    

00801827 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801827:	55                   	push   %ebp
  801828:	89 e5                	mov    %esp,%ebp
  80182a:	56                   	push   %esi
  80182b:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80182c:	8b 75 18             	mov    0x18(%ebp),%esi
  80182f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801832:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801835:	8b 55 0c             	mov    0xc(%ebp),%edx
  801838:	8b 45 08             	mov    0x8(%ebp),%eax
  80183b:	56                   	push   %esi
  80183c:	53                   	push   %ebx
  80183d:	51                   	push   %ecx
  80183e:	52                   	push   %edx
  80183f:	50                   	push   %eax
  801840:	6a 09                	push   $0x9
  801842:	e8 20 ff ff ff       	call   801767 <syscall>
  801847:	83 c4 18             	add    $0x18,%esp
}
  80184a:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80184d:	5b                   	pop    %ebx
  80184e:	5e                   	pop    %esi
  80184f:	5d                   	pop    %ebp
  801850:	c3                   	ret    

00801851 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801851:	55                   	push   %ebp
  801852:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801854:	6a 00                	push   $0x0
  801856:	6a 00                	push   $0x0
  801858:	6a 00                	push   $0x0
  80185a:	6a 00                	push   $0x0
  80185c:	ff 75 08             	pushl  0x8(%ebp)
  80185f:	6a 0a                	push   $0xa
  801861:	e8 01 ff ff ff       	call   801767 <syscall>
  801866:	83 c4 18             	add    $0x18,%esp
}
  801869:	c9                   	leave  
  80186a:	c3                   	ret    

0080186b <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80186b:	55                   	push   %ebp
  80186c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80186e:	6a 00                	push   $0x0
  801870:	6a 00                	push   $0x0
  801872:	6a 00                	push   $0x0
  801874:	ff 75 0c             	pushl  0xc(%ebp)
  801877:	ff 75 08             	pushl  0x8(%ebp)
  80187a:	6a 0b                	push   $0xb
  80187c:	e8 e6 fe ff ff       	call   801767 <syscall>
  801881:	83 c4 18             	add    $0x18,%esp
}
  801884:	c9                   	leave  
  801885:	c3                   	ret    

00801886 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801886:	55                   	push   %ebp
  801887:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801889:	6a 00                	push   $0x0
  80188b:	6a 00                	push   $0x0
  80188d:	6a 00                	push   $0x0
  80188f:	6a 00                	push   $0x0
  801891:	6a 00                	push   $0x0
  801893:	6a 0c                	push   $0xc
  801895:	e8 cd fe ff ff       	call   801767 <syscall>
  80189a:	83 c4 18             	add    $0x18,%esp
}
  80189d:	c9                   	leave  
  80189e:	c3                   	ret    

0080189f <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80189f:	55                   	push   %ebp
  8018a0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8018a2:	6a 00                	push   $0x0
  8018a4:	6a 00                	push   $0x0
  8018a6:	6a 00                	push   $0x0
  8018a8:	6a 00                	push   $0x0
  8018aa:	6a 00                	push   $0x0
  8018ac:	6a 0d                	push   $0xd
  8018ae:	e8 b4 fe ff ff       	call   801767 <syscall>
  8018b3:	83 c4 18             	add    $0x18,%esp
}
  8018b6:	c9                   	leave  
  8018b7:	c3                   	ret    

008018b8 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8018b8:	55                   	push   %ebp
  8018b9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8018bb:	6a 00                	push   $0x0
  8018bd:	6a 00                	push   $0x0
  8018bf:	6a 00                	push   $0x0
  8018c1:	6a 00                	push   $0x0
  8018c3:	6a 00                	push   $0x0
  8018c5:	6a 0e                	push   $0xe
  8018c7:	e8 9b fe ff ff       	call   801767 <syscall>
  8018cc:	83 c4 18             	add    $0x18,%esp
}
  8018cf:	c9                   	leave  
  8018d0:	c3                   	ret    

008018d1 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8018d1:	55                   	push   %ebp
  8018d2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8018d4:	6a 00                	push   $0x0
  8018d6:	6a 00                	push   $0x0
  8018d8:	6a 00                	push   $0x0
  8018da:	6a 00                	push   $0x0
  8018dc:	6a 00                	push   $0x0
  8018de:	6a 0f                	push   $0xf
  8018e0:	e8 82 fe ff ff       	call   801767 <syscall>
  8018e5:	83 c4 18             	add    $0x18,%esp
}
  8018e8:	c9                   	leave  
  8018e9:	c3                   	ret    

008018ea <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8018ea:	55                   	push   %ebp
  8018eb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8018ed:	6a 00                	push   $0x0
  8018ef:	6a 00                	push   $0x0
  8018f1:	6a 00                	push   $0x0
  8018f3:	6a 00                	push   $0x0
  8018f5:	ff 75 08             	pushl  0x8(%ebp)
  8018f8:	6a 10                	push   $0x10
  8018fa:	e8 68 fe ff ff       	call   801767 <syscall>
  8018ff:	83 c4 18             	add    $0x18,%esp
}
  801902:	c9                   	leave  
  801903:	c3                   	ret    

00801904 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801904:	55                   	push   %ebp
  801905:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801907:	6a 00                	push   $0x0
  801909:	6a 00                	push   $0x0
  80190b:	6a 00                	push   $0x0
  80190d:	6a 00                	push   $0x0
  80190f:	6a 00                	push   $0x0
  801911:	6a 11                	push   $0x11
  801913:	e8 4f fe ff ff       	call   801767 <syscall>
  801918:	83 c4 18             	add    $0x18,%esp
}
  80191b:	90                   	nop
  80191c:	c9                   	leave  
  80191d:	c3                   	ret    

0080191e <sys_cputc>:

void
sys_cputc(const char c)
{
  80191e:	55                   	push   %ebp
  80191f:	89 e5                	mov    %esp,%ebp
  801921:	83 ec 04             	sub    $0x4,%esp
  801924:	8b 45 08             	mov    0x8(%ebp),%eax
  801927:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80192a:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80192e:	6a 00                	push   $0x0
  801930:	6a 00                	push   $0x0
  801932:	6a 00                	push   $0x0
  801934:	6a 00                	push   $0x0
  801936:	50                   	push   %eax
  801937:	6a 01                	push   $0x1
  801939:	e8 29 fe ff ff       	call   801767 <syscall>
  80193e:	83 c4 18             	add    $0x18,%esp
}
  801941:	90                   	nop
  801942:	c9                   	leave  
  801943:	c3                   	ret    

00801944 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801944:	55                   	push   %ebp
  801945:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801947:	6a 00                	push   $0x0
  801949:	6a 00                	push   $0x0
  80194b:	6a 00                	push   $0x0
  80194d:	6a 00                	push   $0x0
  80194f:	6a 00                	push   $0x0
  801951:	6a 14                	push   $0x14
  801953:	e8 0f fe ff ff       	call   801767 <syscall>
  801958:	83 c4 18             	add    $0x18,%esp
}
  80195b:	90                   	nop
  80195c:	c9                   	leave  
  80195d:	c3                   	ret    

0080195e <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80195e:	55                   	push   %ebp
  80195f:	89 e5                	mov    %esp,%ebp
  801961:	83 ec 04             	sub    $0x4,%esp
  801964:	8b 45 10             	mov    0x10(%ebp),%eax
  801967:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80196a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80196d:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801971:	8b 45 08             	mov    0x8(%ebp),%eax
  801974:	6a 00                	push   $0x0
  801976:	51                   	push   %ecx
  801977:	52                   	push   %edx
  801978:	ff 75 0c             	pushl  0xc(%ebp)
  80197b:	50                   	push   %eax
  80197c:	6a 15                	push   $0x15
  80197e:	e8 e4 fd ff ff       	call   801767 <syscall>
  801983:	83 c4 18             	add    $0x18,%esp
}
  801986:	c9                   	leave  
  801987:	c3                   	ret    

00801988 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801988:	55                   	push   %ebp
  801989:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80198b:	8b 55 10             	mov    0x10(%ebp),%edx
  80198e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801991:	6a 00                	push   $0x0
  801993:	6a 00                	push   $0x0
  801995:	52                   	push   %edx
  801996:	50                   	push   %eax
  801997:	ff 75 08             	pushl  0x8(%ebp)
  80199a:	6a 16                	push   $0x16
  80199c:	e8 c6 fd ff ff       	call   801767 <syscall>
  8019a1:	83 c4 18             	add    $0x18,%esp
}
  8019a4:	c9                   	leave  
  8019a5:	c3                   	ret    

008019a6 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8019a6:	55                   	push   %ebp
  8019a7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8019a9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8019af:	6a 00                	push   $0x0
  8019b1:	6a 00                	push   $0x0
  8019b3:	6a 00                	push   $0x0
  8019b5:	52                   	push   %edx
  8019b6:	50                   	push   %eax
  8019b7:	6a 17                	push   $0x17
  8019b9:	e8 a9 fd ff ff       	call   801767 <syscall>
  8019be:	83 c4 18             	add    $0x18,%esp
}
  8019c1:	c9                   	leave  
  8019c2:	c3                   	ret    

008019c3 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8019c3:	55                   	push   %ebp
  8019c4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8019c6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8019cc:	6a 00                	push   $0x0
  8019ce:	6a 00                	push   $0x0
  8019d0:	6a 00                	push   $0x0
  8019d2:	52                   	push   %edx
  8019d3:	50                   	push   %eax
  8019d4:	6a 18                	push   $0x18
  8019d6:	e8 8c fd ff ff       	call   801767 <syscall>
  8019db:	83 c4 18             	add    $0x18,%esp
}
  8019de:	c9                   	leave  
  8019df:	c3                   	ret    

008019e0 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8019e0:	55                   	push   %ebp
  8019e1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8019e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8019e6:	6a 00                	push   $0x0
  8019e8:	ff 75 14             	pushl  0x14(%ebp)
  8019eb:	ff 75 10             	pushl  0x10(%ebp)
  8019ee:	ff 75 0c             	pushl  0xc(%ebp)
  8019f1:	50                   	push   %eax
  8019f2:	6a 19                	push   $0x19
  8019f4:	e8 6e fd ff ff       	call   801767 <syscall>
  8019f9:	83 c4 18             	add    $0x18,%esp
}
  8019fc:	c9                   	leave  
  8019fd:	c3                   	ret    

008019fe <sys_run_env>:

void sys_run_env(int32 envId)
{
  8019fe:	55                   	push   %ebp
  8019ff:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801a01:	8b 45 08             	mov    0x8(%ebp),%eax
  801a04:	6a 00                	push   $0x0
  801a06:	6a 00                	push   $0x0
  801a08:	6a 00                	push   $0x0
  801a0a:	6a 00                	push   $0x0
  801a0c:	50                   	push   %eax
  801a0d:	6a 1a                	push   $0x1a
  801a0f:	e8 53 fd ff ff       	call   801767 <syscall>
  801a14:	83 c4 18             	add    $0x18,%esp
}
  801a17:	90                   	nop
  801a18:	c9                   	leave  
  801a19:	c3                   	ret    

00801a1a <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801a1a:	55                   	push   %ebp
  801a1b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801a1d:	8b 45 08             	mov    0x8(%ebp),%eax
  801a20:	6a 00                	push   $0x0
  801a22:	6a 00                	push   $0x0
  801a24:	6a 00                	push   $0x0
  801a26:	6a 00                	push   $0x0
  801a28:	50                   	push   %eax
  801a29:	6a 1b                	push   $0x1b
  801a2b:	e8 37 fd ff ff       	call   801767 <syscall>
  801a30:	83 c4 18             	add    $0x18,%esp
}
  801a33:	c9                   	leave  
  801a34:	c3                   	ret    

00801a35 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801a35:	55                   	push   %ebp
  801a36:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801a38:	6a 00                	push   $0x0
  801a3a:	6a 00                	push   $0x0
  801a3c:	6a 00                	push   $0x0
  801a3e:	6a 00                	push   $0x0
  801a40:	6a 00                	push   $0x0
  801a42:	6a 05                	push   $0x5
  801a44:	e8 1e fd ff ff       	call   801767 <syscall>
  801a49:	83 c4 18             	add    $0x18,%esp
}
  801a4c:	c9                   	leave  
  801a4d:	c3                   	ret    

00801a4e <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801a4e:	55                   	push   %ebp
  801a4f:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801a51:	6a 00                	push   $0x0
  801a53:	6a 00                	push   $0x0
  801a55:	6a 00                	push   $0x0
  801a57:	6a 00                	push   $0x0
  801a59:	6a 00                	push   $0x0
  801a5b:	6a 06                	push   $0x6
  801a5d:	e8 05 fd ff ff       	call   801767 <syscall>
  801a62:	83 c4 18             	add    $0x18,%esp
}
  801a65:	c9                   	leave  
  801a66:	c3                   	ret    

00801a67 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801a67:	55                   	push   %ebp
  801a68:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801a6a:	6a 00                	push   $0x0
  801a6c:	6a 00                	push   $0x0
  801a6e:	6a 00                	push   $0x0
  801a70:	6a 00                	push   $0x0
  801a72:	6a 00                	push   $0x0
  801a74:	6a 07                	push   $0x7
  801a76:	e8 ec fc ff ff       	call   801767 <syscall>
  801a7b:	83 c4 18             	add    $0x18,%esp
}
  801a7e:	c9                   	leave  
  801a7f:	c3                   	ret    

00801a80 <sys_exit_env>:


void sys_exit_env(void)
{
  801a80:	55                   	push   %ebp
  801a81:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801a83:	6a 00                	push   $0x0
  801a85:	6a 00                	push   $0x0
  801a87:	6a 00                	push   $0x0
  801a89:	6a 00                	push   $0x0
  801a8b:	6a 00                	push   $0x0
  801a8d:	6a 1c                	push   $0x1c
  801a8f:	e8 d3 fc ff ff       	call   801767 <syscall>
  801a94:	83 c4 18             	add    $0x18,%esp
}
  801a97:	90                   	nop
  801a98:	c9                   	leave  
  801a99:	c3                   	ret    

00801a9a <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801a9a:	55                   	push   %ebp
  801a9b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801a9d:	6a 00                	push   $0x0
  801a9f:	6a 00                	push   $0x0
  801aa1:	ff 75 10             	pushl  0x10(%ebp)
  801aa4:	ff 75 0c             	pushl  0xc(%ebp)
  801aa7:	ff 75 08             	pushl  0x8(%ebp)
  801aaa:	6a 13                	push   $0x13
  801aac:	e8 b6 fc ff ff       	call   801767 <syscall>
  801ab1:	83 c4 18             	add    $0x18,%esp
	return ;
  801ab4:	90                   	nop
}
  801ab5:	c9                   	leave  
  801ab6:	c3                   	ret    

00801ab7 <sys_rcr2>:
uint32 sys_rcr2()
{
  801ab7:	55                   	push   %ebp
  801ab8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801aba:	6a 00                	push   $0x0
  801abc:	6a 00                	push   $0x0
  801abe:	6a 00                	push   $0x0
  801ac0:	6a 00                	push   $0x0
  801ac2:	6a 00                	push   $0x0
  801ac4:	6a 1e                	push   $0x1e
  801ac6:	e8 9c fc ff ff       	call   801767 <syscall>
  801acb:	83 c4 18             	add    $0x18,%esp
}
  801ace:	c9                   	leave  
  801acf:	c3                   	ret    

00801ad0 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801ad0:	55                   	push   %ebp
  801ad1:	89 e5                	mov    %esp,%ebp
  801ad3:	83 ec 04             	sub    $0x4,%esp
  801ad6:	8b 45 08             	mov    0x8(%ebp),%eax
  801ad9:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801adc:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801ae0:	6a 00                	push   $0x0
  801ae2:	6a 00                	push   $0x0
  801ae4:	6a 00                	push   $0x0
  801ae6:	6a 00                	push   $0x0
  801ae8:	50                   	push   %eax
  801ae9:	6a 1f                	push   $0x1f
  801aeb:	e8 77 fc ff ff       	call   801767 <syscall>
  801af0:	83 c4 18             	add    $0x18,%esp
	return ;
  801af3:	90                   	nop
}
  801af4:	c9                   	leave  
  801af5:	c3                   	ret    

00801af6 <rsttst>:
void rsttst()
{
  801af6:	55                   	push   %ebp
  801af7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801af9:	6a 00                	push   $0x0
  801afb:	6a 00                	push   $0x0
  801afd:	6a 00                	push   $0x0
  801aff:	6a 00                	push   $0x0
  801b01:	6a 00                	push   $0x0
  801b03:	6a 21                	push   $0x21
  801b05:	e8 5d fc ff ff       	call   801767 <syscall>
  801b0a:	83 c4 18             	add    $0x18,%esp
	return ;
  801b0d:	90                   	nop
}
  801b0e:	c9                   	leave  
  801b0f:	c3                   	ret    

00801b10 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801b10:	55                   	push   %ebp
  801b11:	89 e5                	mov    %esp,%ebp
  801b13:	83 ec 04             	sub    $0x4,%esp
  801b16:	8b 45 14             	mov    0x14(%ebp),%eax
  801b19:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801b1c:	8b 55 18             	mov    0x18(%ebp),%edx
  801b1f:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801b23:	52                   	push   %edx
  801b24:	50                   	push   %eax
  801b25:	ff 75 10             	pushl  0x10(%ebp)
  801b28:	ff 75 0c             	pushl  0xc(%ebp)
  801b2b:	ff 75 08             	pushl  0x8(%ebp)
  801b2e:	6a 20                	push   $0x20
  801b30:	e8 32 fc ff ff       	call   801767 <syscall>
  801b35:	83 c4 18             	add    $0x18,%esp
	return ;
  801b38:	90                   	nop
}
  801b39:	c9                   	leave  
  801b3a:	c3                   	ret    

00801b3b <chktst>:
void chktst(uint32 n)
{
  801b3b:	55                   	push   %ebp
  801b3c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801b3e:	6a 00                	push   $0x0
  801b40:	6a 00                	push   $0x0
  801b42:	6a 00                	push   $0x0
  801b44:	6a 00                	push   $0x0
  801b46:	ff 75 08             	pushl  0x8(%ebp)
  801b49:	6a 22                	push   $0x22
  801b4b:	e8 17 fc ff ff       	call   801767 <syscall>
  801b50:	83 c4 18             	add    $0x18,%esp
	return ;
  801b53:	90                   	nop
}
  801b54:	c9                   	leave  
  801b55:	c3                   	ret    

00801b56 <inctst>:

void inctst()
{
  801b56:	55                   	push   %ebp
  801b57:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801b59:	6a 00                	push   $0x0
  801b5b:	6a 00                	push   $0x0
  801b5d:	6a 00                	push   $0x0
  801b5f:	6a 00                	push   $0x0
  801b61:	6a 00                	push   $0x0
  801b63:	6a 23                	push   $0x23
  801b65:	e8 fd fb ff ff       	call   801767 <syscall>
  801b6a:	83 c4 18             	add    $0x18,%esp
	return ;
  801b6d:	90                   	nop
}
  801b6e:	c9                   	leave  
  801b6f:	c3                   	ret    

00801b70 <gettst>:
uint32 gettst()
{
  801b70:	55                   	push   %ebp
  801b71:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801b73:	6a 00                	push   $0x0
  801b75:	6a 00                	push   $0x0
  801b77:	6a 00                	push   $0x0
  801b79:	6a 00                	push   $0x0
  801b7b:	6a 00                	push   $0x0
  801b7d:	6a 24                	push   $0x24
  801b7f:	e8 e3 fb ff ff       	call   801767 <syscall>
  801b84:	83 c4 18             	add    $0x18,%esp
}
  801b87:	c9                   	leave  
  801b88:	c3                   	ret    

00801b89 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801b89:	55                   	push   %ebp
  801b8a:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801b8c:	6a 00                	push   $0x0
  801b8e:	6a 00                	push   $0x0
  801b90:	6a 00                	push   $0x0
  801b92:	6a 00                	push   $0x0
  801b94:	6a 00                	push   $0x0
  801b96:	6a 25                	push   $0x25
  801b98:	e8 ca fb ff ff       	call   801767 <syscall>
  801b9d:	83 c4 18             	add    $0x18,%esp
  801ba0:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801ba5:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801baa:	c9                   	leave  
  801bab:	c3                   	ret    

00801bac <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801bac:	55                   	push   %ebp
  801bad:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801baf:	8b 45 08             	mov    0x8(%ebp),%eax
  801bb2:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801bb7:	6a 00                	push   $0x0
  801bb9:	6a 00                	push   $0x0
  801bbb:	6a 00                	push   $0x0
  801bbd:	6a 00                	push   $0x0
  801bbf:	ff 75 08             	pushl  0x8(%ebp)
  801bc2:	6a 26                	push   $0x26
  801bc4:	e8 9e fb ff ff       	call   801767 <syscall>
  801bc9:	83 c4 18             	add    $0x18,%esp
	return ;
  801bcc:	90                   	nop
}
  801bcd:	c9                   	leave  
  801bce:	c3                   	ret    

00801bcf <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801bcf:	55                   	push   %ebp
  801bd0:	89 e5                	mov    %esp,%ebp
  801bd2:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801bd3:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801bd6:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801bd9:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bdc:	8b 45 08             	mov    0x8(%ebp),%eax
  801bdf:	6a 00                	push   $0x0
  801be1:	53                   	push   %ebx
  801be2:	51                   	push   %ecx
  801be3:	52                   	push   %edx
  801be4:	50                   	push   %eax
  801be5:	6a 27                	push   $0x27
  801be7:	e8 7b fb ff ff       	call   801767 <syscall>
  801bec:	83 c4 18             	add    $0x18,%esp
}
  801bef:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801bf2:	c9                   	leave  
  801bf3:	c3                   	ret    

00801bf4 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801bf4:	55                   	push   %ebp
  801bf5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801bf7:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bfa:	8b 45 08             	mov    0x8(%ebp),%eax
  801bfd:	6a 00                	push   $0x0
  801bff:	6a 00                	push   $0x0
  801c01:	6a 00                	push   $0x0
  801c03:	52                   	push   %edx
  801c04:	50                   	push   %eax
  801c05:	6a 28                	push   $0x28
  801c07:	e8 5b fb ff ff       	call   801767 <syscall>
  801c0c:	83 c4 18             	add    $0x18,%esp
}
  801c0f:	c9                   	leave  
  801c10:	c3                   	ret    

00801c11 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801c11:	55                   	push   %ebp
  801c12:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801c14:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801c17:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c1a:	8b 45 08             	mov    0x8(%ebp),%eax
  801c1d:	6a 00                	push   $0x0
  801c1f:	51                   	push   %ecx
  801c20:	ff 75 10             	pushl  0x10(%ebp)
  801c23:	52                   	push   %edx
  801c24:	50                   	push   %eax
  801c25:	6a 29                	push   $0x29
  801c27:	e8 3b fb ff ff       	call   801767 <syscall>
  801c2c:	83 c4 18             	add    $0x18,%esp
}
  801c2f:	c9                   	leave  
  801c30:	c3                   	ret    

00801c31 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801c31:	55                   	push   %ebp
  801c32:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801c34:	6a 00                	push   $0x0
  801c36:	6a 00                	push   $0x0
  801c38:	ff 75 10             	pushl  0x10(%ebp)
  801c3b:	ff 75 0c             	pushl  0xc(%ebp)
  801c3e:	ff 75 08             	pushl  0x8(%ebp)
  801c41:	6a 12                	push   $0x12
  801c43:	e8 1f fb ff ff       	call   801767 <syscall>
  801c48:	83 c4 18             	add    $0x18,%esp
	return ;
  801c4b:	90                   	nop
}
  801c4c:	c9                   	leave  
  801c4d:	c3                   	ret    

00801c4e <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801c4e:	55                   	push   %ebp
  801c4f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801c51:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c54:	8b 45 08             	mov    0x8(%ebp),%eax
  801c57:	6a 00                	push   $0x0
  801c59:	6a 00                	push   $0x0
  801c5b:	6a 00                	push   $0x0
  801c5d:	52                   	push   %edx
  801c5e:	50                   	push   %eax
  801c5f:	6a 2a                	push   $0x2a
  801c61:	e8 01 fb ff ff       	call   801767 <syscall>
  801c66:	83 c4 18             	add    $0x18,%esp
	return;
  801c69:	90                   	nop
}
  801c6a:	c9                   	leave  
  801c6b:	c3                   	ret    

00801c6c <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801c6c:	55                   	push   %ebp
  801c6d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801c6f:	6a 00                	push   $0x0
  801c71:	6a 00                	push   $0x0
  801c73:	6a 00                	push   $0x0
  801c75:	6a 00                	push   $0x0
  801c77:	6a 00                	push   $0x0
  801c79:	6a 2b                	push   $0x2b
  801c7b:	e8 e7 fa ff ff       	call   801767 <syscall>
  801c80:	83 c4 18             	add    $0x18,%esp
}
  801c83:	c9                   	leave  
  801c84:	c3                   	ret    

00801c85 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801c85:	55                   	push   %ebp
  801c86:	89 e5                	mov    %esp,%ebp
  801c88:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801c8b:	83 ec 04             	sub    $0x4,%esp
  801c8e:	68 a8 2d 80 00       	push   $0x802da8
  801c93:	68 0a 01 00 00       	push   $0x10a
  801c98:	68 b8 2d 80 00       	push   $0x802db8
  801c9d:	e8 12 e9 ff ff       	call   8005b4 <_panic>

00801ca2 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801ca2:	55                   	push   %ebp
  801ca3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801ca5:	6a 00                	push   $0x0
  801ca7:	6a 00                	push   $0x0
  801ca9:	6a 00                	push   $0x0
  801cab:	ff 75 0c             	pushl  0xc(%ebp)
  801cae:	ff 75 08             	pushl  0x8(%ebp)
  801cb1:	6a 33                	push   $0x33
  801cb3:	e8 af fa ff ff       	call   801767 <syscall>
  801cb8:	83 c4 18             	add    $0x18,%esp
	return;
  801cbb:	90                   	nop
}
  801cbc:	c9                   	leave  
  801cbd:	c3                   	ret    

00801cbe <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801cbe:	55                   	push   %ebp
  801cbf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801cc1:	6a 00                	push   $0x0
  801cc3:	6a 00                	push   $0x0
  801cc5:	6a 00                	push   $0x0
  801cc7:	ff 75 0c             	pushl  0xc(%ebp)
  801cca:	ff 75 08             	pushl  0x8(%ebp)
  801ccd:	6a 34                	push   $0x34
  801ccf:	e8 93 fa ff ff       	call   801767 <syscall>
  801cd4:	83 c4 18             	add    $0x18,%esp
	return ;
  801cd7:	90                   	nop
}
  801cd8:	c9                   	leave  
  801cd9:	c3                   	ret    

00801cda <ipc_create_data_message>:
#include<inc/error.h>

/********************/
/*User IPC Functions*/
/********************/
int ipc_create_data_message(uint8 *data, uint16 length, struct Message *msg) {
  801cda:	55                   	push   %ebp
  801cdb:	89 e5                	mov    %esp,%ebp
  801cdd:	83 ec 14             	sub    $0x14,%esp
  801ce0:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ce3:	66 89 45 ec          	mov    %ax,-0x14(%ebp)
	//TODO: [PROJECT'26.IM#4] IPC#1 - [1] ipc_create_data_message
	//Your code is here
	//Comment the following line
	//panic("ipc_create_data_message() is not implemented yet...!!");
	//Note: msg is a return param (passed by reference)
	if(msg== NULL)return E_MB_OPER_FAILED;
  801ce7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801ceb:	75 07                	jne    801cf4 <ipc_create_data_message+0x1a>
  801ced:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801cf2:	eb 68                	jmp    801d5c <ipc_create_data_message+0x82>
	if(length > MSG_MAX_SIZE) return E_MB_INV_MSG;
  801cf4:	66 81 7d ec 80 00    	cmpw   $0x80,-0x14(%ebp)
  801cfa:	76 07                	jbe    801d03 <ipc_create_data_message+0x29>
  801cfc:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  801d01:	eb 59                	jmp    801d5c <ipc_create_data_message+0x82>
	if(length>0 && data==NULL) return E_MB_INV_MSG;
  801d03:	66 83 7d ec 00       	cmpw   $0x0,-0x14(%ebp)
  801d08:	74 0d                	je     801d17 <ipc_create_data_message+0x3d>
  801d0a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801d0e:	75 07                	jne    801d17 <ipc_create_data_message+0x3d>
  801d10:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  801d15:	eb 45                	jmp    801d5c <ipc_create_data_message+0x82>
	msg->type =MSG_DATA;
  801d17:	8b 45 10             	mov    0x10(%ebp),%eax
  801d1a:	c6 40 08 01          	movb   $0x1,0x8(%eax)
	msg->length = length;
  801d1e:	8b 55 10             	mov    0x10(%ebp),%edx
  801d21:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d24:	66 89 82 89 00 00 00 	mov    %ax,0x89(%edx)
	for(int i =0; i<length;i++)msg->data[i]=data[i];
  801d2b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801d32:	eb 1a                	jmp    801d4e <ipc_create_data_message+0x74>
  801d34:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801d37:	8b 45 08             	mov    0x8(%ebp),%eax
  801d3a:	01 d0                	add    %edx,%eax
  801d3c:	8a 00                	mov    (%eax),%al
  801d3e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801d41:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801d44:	01 ca                	add    %ecx,%edx
  801d46:	83 c2 09             	add    $0x9,%edx
  801d49:	88 02                	mov    %al,(%edx)
  801d4b:	ff 45 fc             	incl   -0x4(%ebp)
  801d4e:	0f b7 45 ec          	movzwl -0x14(%ebp),%eax
  801d52:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801d55:	7f dd                	jg     801d34 <ipc_create_data_message+0x5a>
	return 0;
  801d57:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801d5c:	c9                   	leave  
  801d5d:	c3                   	ret    

00801d5e <ipc_send>:


int ipc_send(uint32 destMailboxHandle, struct Message *msg) {
  801d5e:	55                   	push   %ebp
  801d5f:	89 e5                	mov    %esp,%ebp
  801d61:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [4] ipc_send
	//Your code is here
	//Comment the following line
	//panic("ipc_send() is not implemented yet...!!");
	if(msg==NULL)return E_MB_OPER_FAILED;
  801d64:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801d68:	75 07                	jne    801d71 <ipc_send+0x13>
  801d6a:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d6f:	eb 6b                	jmp    801ddc <ipc_send+0x7e>
	if(msg->type==MSG_DATA && msg->length>MSG_MAX_SIZE) return E_MB_OPER_FAILED;
  801d71:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d74:	8a 40 08             	mov    0x8(%eax),%al
  801d77:	3c 01                	cmp    $0x1,%al
  801d79:	75 17                	jne    801d92 <ipc_send+0x34>
  801d7b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d7e:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801d85:	66 3d 80 00          	cmp    $0x80,%ax
  801d89:	76 07                	jbe    801d92 <ipc_send+0x34>
  801d8b:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d90:	eb 4a                	jmp    801ddc <ipc_send+0x7e>
	if(msg->senderID!=myEnv->env_id) return E_MB_OPER_FAILED;
  801d92:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d95:	8b 10                	mov    (%eax),%edx
  801d97:	a1 20 30 80 00       	mov    0x803020,%eax
  801d9c:	8b 00                	mov    (%eax),%eax
  801d9e:	39 c2                	cmp    %eax,%edx
  801da0:	74 07                	je     801da9 <ipc_send+0x4b>
  801da2:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801da7:	eb 33                	jmp    801ddc <ipc_send+0x7e>
	int Elro;
	Elro=sys_ipc_send(destMailboxHandle,msg);
  801da9:	83 ec 08             	sub    $0x8,%esp
  801dac:	ff 75 0c             	pushl  0xc(%ebp)
  801daf:	ff 75 08             	pushl  0x8(%ebp)
  801db2:	e8 f6 02 00 00       	call   8020ad <sys_ipc_send>
  801db7:	83 c4 10             	add    $0x10,%esp
  801dba:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(Elro<0) panic("ipcSend failed");
  801dbd:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801dc1:	79 14                	jns    801dd7 <ipc_send+0x79>
  801dc3:	83 ec 04             	sub    $0x4,%esp
  801dc6:	68 c8 2d 80 00       	push   $0x802dc8
  801dcb:	6a 29                	push   $0x29
  801dcd:	68 d7 2d 80 00       	push   $0x802dd7
  801dd2:	e8 dd e7 ff ff       	call   8005b4 <_panic>
	return 0;
  801dd7:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801ddc:	c9                   	leave  
  801ddd:	c3                   	ret    

00801dde <ipc_receive>:


int ipc_receive(uint32 srcMailboxHandle, struct Message *msg) {
  801dde:	55                   	push   %ebp
  801ddf:	89 e5                	mov    %esp,%ebp
  801de1:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [6] ipc_receive
	//Your code is here
	//Comment the following line
	//panic("ipc_receive() is not implemented yet...!!");
	if(msg == NULL)return E_MB_OPER_FAILED;
  801de4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801de8:	75 07                	jne    801df1 <ipc_receive+0x13>
  801dea:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801def:	eb 6d                	jmp    801e5e <ipc_receive+0x80>
	if(msg->length>MSG_MAX_SIZE) return E_MB_OPER_FAILED;
  801df1:	8b 45 0c             	mov    0xc(%ebp),%eax
  801df4:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801dfb:	66 3d 80 00          	cmp    $0x80,%ax
  801dff:	76 07                	jbe    801e08 <ipc_receive+0x2a>
  801e01:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801e06:	eb 56                	jmp    801e5e <ipc_receive+0x80>
	if((msg->receiverID!= myEnv->env_id)&&(msg->receiverID!=UINT_MAX)) return E_MB_OPER_FAILED;
  801e08:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e0b:	8b 50 04             	mov    0x4(%eax),%edx
  801e0e:	a1 20 30 80 00       	mov    0x803020,%eax
  801e13:	8b 00                	mov    (%eax),%eax
  801e15:	39 c2                	cmp    %eax,%edx
  801e17:	74 12                	je     801e2b <ipc_receive+0x4d>
  801e19:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e1c:	8b 40 04             	mov    0x4(%eax),%eax
  801e1f:	83 f8 ff             	cmp    $0xffffffff,%eax
  801e22:	74 07                	je     801e2b <ipc_receive+0x4d>
  801e24:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801e29:	eb 33                	jmp    801e5e <ipc_receive+0x80>
	int Elroo;
	Elroo=sys_ipc_receive(srcMailboxHandle,msg);
  801e2b:	83 ec 08             	sub    $0x8,%esp
  801e2e:	ff 75 0c             	pushl  0xc(%ebp)
  801e31:	ff 75 08             	pushl  0x8(%ebp)
  801e34:	e8 96 02 00 00       	call   8020cf <sys_ipc_receive>
  801e39:	83 c4 10             	add    $0x10,%esp
  801e3c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(Elroo < 0) panic("ipcReceive failed");
  801e3f:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801e43:	79 14                	jns    801e59 <ipc_receive+0x7b>
  801e45:	83 ec 04             	sub    $0x4,%esp
  801e48:	68 e1 2d 80 00       	push   $0x802de1
  801e4d:	6a 38                	push   $0x38
  801e4f:	68 d7 2d 80 00       	push   $0x802dd7
  801e54:	e8 5b e7 ff ff       	call   8005b4 <_panic>
	return 0;
  801e59:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801e5e:	c9                   	leave  
  801e5f:	c3                   	ret    

00801e60 <ipc_broadcast>:

int ipc_broadcast(uint32 destMailboxHandle, struct Message *msg) {
  801e60:	55                   	push   %ebp
  801e61:	89 e5                	mov    %esp,%ebp
  801e63:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#5] IPC#2 - [6] ipc_broadcast
	//Your code is here
	//Comment the following line
	//panic("ipc_broadcast() is not implemented yet...!!");
    if(msg==NULL || (msg->type==MSG_DATA && msg->length>MSG_MAX_SIZE)) return E_MB_OPER_FAILED;
  801e66:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801e6a:	74 1a                	je     801e86 <ipc_broadcast+0x26>
  801e6c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e6f:	8a 40 08             	mov    0x8(%eax),%al
  801e72:	3c 01                	cmp    $0x1,%al
  801e74:	75 17                	jne    801e8d <ipc_broadcast+0x2d>
  801e76:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e79:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801e80:	66 3d 80 00          	cmp    $0x80,%ax
  801e84:	76 07                	jbe    801e8d <ipc_broadcast+0x2d>
  801e86:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801e8b:	eb 53                	jmp    801ee0 <ipc_broadcast+0x80>
    if(msg->senderID!=myEnv->env_id || msg->receiverID!=UINT_MAX) return E_MB_OPER_FAILED;
  801e8d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e90:	8b 10                	mov    (%eax),%edx
  801e92:	a1 20 30 80 00       	mov    0x803020,%eax
  801e97:	8b 00                	mov    (%eax),%eax
  801e99:	39 c2                	cmp    %eax,%edx
  801e9b:	75 0b                	jne    801ea8 <ipc_broadcast+0x48>
  801e9d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ea0:	8b 40 04             	mov    0x4(%eax),%eax
  801ea3:	83 f8 ff             	cmp    $0xffffffff,%eax
  801ea6:	74 07                	je     801eaf <ipc_broadcast+0x4f>
  801ea8:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801ead:	eb 31                	jmp    801ee0 <ipc_broadcast+0x80>
    int x=sys_ipc_broadcast(destMailboxHandle,msg);
  801eaf:	83 ec 08             	sub    $0x8,%esp
  801eb2:	ff 75 0c             	pushl  0xc(%ebp)
  801eb5:	ff 75 08             	pushl  0x8(%ebp)
  801eb8:	e8 34 02 00 00       	call   8020f1 <sys_ipc_broadcast>
  801ebd:	83 c4 10             	add    $0x10,%esp
  801ec0:	89 45 f4             	mov    %eax,-0xc(%ebp)
    if(x<0) panic("error in broadcast");
  801ec3:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801ec7:	79 14                	jns    801edd <ipc_broadcast+0x7d>
  801ec9:	83 ec 04             	sub    $0x4,%esp
  801ecc:	68 f3 2d 80 00       	push   $0x802df3
  801ed1:	6a 44                	push   $0x44
  801ed3:	68 d7 2d 80 00       	push   $0x802dd7
  801ed8:	e8 d7 e6 ff ff       	call   8005b4 <_panic>
    return x;
  801edd:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801ee0:	c9                   	leave  
  801ee1:	c3                   	ret    

00801ee2 <ipc_create_mailbox>:
/******************************************************************************/
//TODO: [PROJECT'26.IM#5] IPC#2 - [0] GIVEN FUNCTIONS
int ipc_create_mailbox(char *mailboxName)
{
  801ee2:	55                   	push   %ebp
  801ee3:	89 e5                	mov    %esp,%ebp
  801ee5:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  801ee8:	a1 20 30 80 00       	mov    0x803020,%eax
  801eed:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  801ef3:	83 f8 20             	cmp    $0x20,%eax
  801ef6:	75 21                	jne    801f19 <ipc_create_mailbox+0x37>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't create more\n", myEnv->env_id);
  801ef8:	a1 20 30 80 00       	mov    0x803020,%eax
  801efd:	8b 00                	mov    (%eax),%eax
  801eff:	83 ec 04             	sub    $0x4,%esp
  801f02:	50                   	push   %eax
  801f03:	68 08 2e 80 00       	push   $0x802e08
  801f08:	6a 7c                	push   $0x7c
  801f0a:	e8 a0 e9 ff ff       	call   8008af <cprintf_colored>
  801f0f:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801f12:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801f17:	eb 21                	jmp    801f3a <ipc_create_mailbox+0x58>
	}
	//2. Call sys_ipc_create_mailbox()
	int ret = sys_ipc_create_mailbox(mailboxName);
  801f19:	83 ec 0c             	sub    $0xc,%esp
  801f1c:	ff 75 08             	pushl  0x8(%ebp)
  801f1f:	e8 48 01 00 00       	call   80206c <sys_ipc_create_mailbox>
  801f24:	83 c4 10             	add    $0x10,%esp
  801f27:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//3. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  801f2a:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801f2e:	79 07                	jns    801f37 <ipc_create_mailbox+0x55>
  801f30:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801f35:	eb 03                	jmp    801f3a <ipc_create_mailbox+0x58>
	return ret;
  801f37:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801f3a:	c9                   	leave  
  801f3b:	c3                   	ret    

00801f3c <ipc_delete_mailbox>:
int ipc_delete_mailbox(uint32 mailboxHandle)
{
  801f3c:	55                   	push   %ebp
  801f3d:	89 e5                	mov    %esp,%ebp
  801f3f:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_delete_mailbox()
	int ret = sys_ipc_delete_mailbox(mailboxHandle);
  801f42:	83 ec 0c             	sub    $0xc,%esp
  801f45:	ff 75 08             	pushl  0x8(%ebp)
  801f48:	e8 40 01 00 00       	call   80208d <sys_ipc_delete_mailbox>
  801f4d:	83 c4 10             	add    $0x10,%esp
  801f50:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  801f53:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801f57:	79 07                	jns    801f60 <ipc_delete_mailbox+0x24>
  801f59:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801f5e:	eb 05                	jmp    801f65 <ipc_delete_mailbox+0x29>
	return 0;
  801f60:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801f65:	c9                   	leave  
  801f66:	c3                   	ret    

00801f67 <ipc_connect>:
int ipc_connect(uint32 ownerID, char *mailboxName, uint8 connectType)
{
  801f67:	55                   	push   %ebp
  801f68:	89 e5                	mov    %esp,%ebp
  801f6a:	83 ec 28             	sub    $0x28,%esp
  801f6d:	8b 45 10             	mov    0x10(%ebp),%eax
  801f70:	88 45 e4             	mov    %al,-0x1c(%ebp)
	//panic("not implemented yet!");
	//1. If type = MB_OWNER, print error message and return E_MB_OPER_FAILED
	if (connectType == MB_OWNER)
  801f73:	80 7d e4 01          	cmpb   $0x1,-0x1c(%ebp)
  801f77:	75 21                	jne    801f9a <ipc_connect+0x33>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] is already the owner of %x mailbox! can't connect to it\n", myEnv->env_id, mailboxName);
  801f79:	a1 20 30 80 00       	mov    0x803020,%eax
  801f7e:	8b 00                	mov    (%eax),%eax
  801f80:	ff 75 0c             	pushl  0xc(%ebp)
  801f83:	50                   	push   %eax
  801f84:	68 3c 2e 80 00       	push   $0x802e3c
  801f89:	6a 7c                	push   $0x7c
  801f8b:	e8 1f e9 ff ff       	call   8008af <cprintf_colored>
  801f90:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801f93:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801f98:	eb 5a                	jmp    801ff4 <ipc_connect+0x8d>
	}
	//2. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  801f9a:	a1 20 30 80 00       	mov    0x803020,%eax
  801f9f:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  801fa5:	83 f8 20             	cmp    $0x20,%eax
  801fa8:	75 21                	jne    801fcb <ipc_connect+0x64>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't connect more\n", myEnv->env_id);
  801faa:	a1 20 30 80 00       	mov    0x803020,%eax
  801faf:	8b 00                	mov    (%eax),%eax
  801fb1:	83 ec 04             	sub    $0x4,%esp
  801fb4:	50                   	push   %eax
  801fb5:	68 7c 2e 80 00       	push   $0x802e7c
  801fba:	6a 7c                	push   $0x7c
  801fbc:	e8 ee e8 ff ff       	call   8008af <cprintf_colored>
  801fc1:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801fc4:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801fc9:	eb 29                	jmp    801ff4 <ipc_connect+0x8d>
	}
	//3. Call sys_ipc_connect()
	int ret = sys_ipc_connect(ownerID, mailboxName, connectType);
  801fcb:	0f b6 45 e4          	movzbl -0x1c(%ebp),%eax
  801fcf:	83 ec 04             	sub    $0x4,%esp
  801fd2:	50                   	push   %eax
  801fd3:	ff 75 0c             	pushl  0xc(%ebp)
  801fd6:	ff 75 08             	pushl  0x8(%ebp)
  801fd9:	e8 43 00 00 00       	call   802021 <sys_ipc_connect>
  801fde:	83 c4 10             	add    $0x10,%esp
  801fe1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//4. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  801fe4:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801fe8:	79 07                	jns    801ff1 <ipc_connect+0x8a>
  801fea:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801fef:	eb 03                	jmp    801ff4 <ipc_connect+0x8d>
		return ret;
  801ff1:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801ff4:	c9                   	leave  
  801ff5:	c3                   	ret    

00801ff6 <ipc_disconnect>:

int ipc_disconnect(uint32 mailboxHandle)
{
  801ff6:	55                   	push   %ebp
  801ff7:	89 e5                	mov    %esp,%ebp
  801ff9:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_disconnect()
	int ret = sys_ipc_disconnect(mailboxHandle);
  801ffc:	83 ec 0c             	sub    $0xc,%esp
  801fff:	ff 75 08             	pushl  0x8(%ebp)
  802002:	e8 45 00 00 00       	call   80204c <sys_ipc_disconnect>
  802007:	83 c4 10             	add    $0x10,%esp
  80200a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  80200d:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802011:	79 07                	jns    80201a <ipc_disconnect+0x24>
  802013:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  802018:	eb 05                	jmp    80201f <ipc_disconnect+0x29>
	return 0;
  80201a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80201f:	c9                   	leave  
  802020:	c3                   	ret    

00802021 <sys_ipc_connect>:

/***********************/
/*User IPC System Calls*/
/***********************/
int sys_ipc_connect(uint32 ownerID, char *mailboxName, uint8 type)
{
  802021:	55                   	push   %ebp
  802022:	89 e5                	mov    %esp,%ebp
  802024:	83 ec 18             	sub    $0x18,%esp
  802027:	8b 45 10             	mov    0x10(%ebp),%eax
  80202a:	88 45 f4             	mov    %al,-0xc(%ebp)
	return syscall(SYS_ipc_connect, ownerID, (uint32)mailboxName, (uint32)type, 0, 0);
  80202d:	0f b6 55 f4          	movzbl -0xc(%ebp),%edx
  802031:	8b 45 0c             	mov    0xc(%ebp),%eax
  802034:	83 ec 08             	sub    $0x8,%esp
  802037:	6a 00                	push   $0x0
  802039:	6a 00                	push   $0x0
  80203b:	52                   	push   %edx
  80203c:	50                   	push   %eax
  80203d:	ff 75 08             	pushl  0x8(%ebp)
  802040:	6a 2c                	push   $0x2c
  802042:	e8 20 f7 ff ff       	call   801767 <syscall>
  802047:	83 c4 20             	add    $0x20,%esp
}
  80204a:	c9                   	leave  
  80204b:	c3                   	ret    

0080204c <sys_ipc_disconnect>:
int sys_ipc_disconnect(uint32 mailboxHandle)
{
  80204c:	55                   	push   %ebp
  80204d:	89 e5                	mov    %esp,%ebp
  80204f:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_disconnect, mailboxHandle, 0, 0, 0, 0);
  802052:	83 ec 08             	sub    $0x8,%esp
  802055:	6a 00                	push   $0x0
  802057:	6a 00                	push   $0x0
  802059:	6a 00                	push   $0x0
  80205b:	6a 00                	push   $0x0
  80205d:	ff 75 08             	pushl  0x8(%ebp)
  802060:	6a 2d                	push   $0x2d
  802062:	e8 00 f7 ff ff       	call   801767 <syscall>
  802067:	83 c4 20             	add    $0x20,%esp
}
  80206a:	c9                   	leave  
  80206b:	c3                   	ret    

0080206c <sys_ipc_create_mailbox>:
int sys_ipc_create_mailbox(char *mailboxName)
{
  80206c:	55                   	push   %ebp
  80206d:	89 e5                	mov    %esp,%ebp
  80206f:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_create_mailbox, (uint32)mailboxName, 0, 0, 0, 0);
  802072:	8b 45 08             	mov    0x8(%ebp),%eax
  802075:	83 ec 08             	sub    $0x8,%esp
  802078:	6a 00                	push   $0x0
  80207a:	6a 00                	push   $0x0
  80207c:	6a 00                	push   $0x0
  80207e:	6a 00                	push   $0x0
  802080:	50                   	push   %eax
  802081:	6a 2e                	push   $0x2e
  802083:	e8 df f6 ff ff       	call   801767 <syscall>
  802088:	83 c4 20             	add    $0x20,%esp
}
  80208b:	c9                   	leave  
  80208c:	c3                   	ret    

0080208d <sys_ipc_delete_mailbox>:
int sys_ipc_delete_mailbox(uint32 mailboxHandle)
{
  80208d:	55                   	push   %ebp
  80208e:	89 e5                	mov    %esp,%ebp
  802090:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_delete_mailbox, mailboxHandle, 0, 0, 0, 0);
  802093:	83 ec 08             	sub    $0x8,%esp
  802096:	6a 00                	push   $0x0
  802098:	6a 00                	push   $0x0
  80209a:	6a 00                	push   $0x0
  80209c:	6a 00                	push   $0x0
  80209e:	ff 75 08             	pushl  0x8(%ebp)
  8020a1:	6a 2f                	push   $0x2f
  8020a3:	e8 bf f6 ff ff       	call   801767 <syscall>
  8020a8:	83 c4 20             	add    $0x20,%esp
}
  8020ab:	c9                   	leave  
  8020ac:	c3                   	ret    

008020ad <sys_ipc_send>:
int sys_ipc_send(uint32 destMailboxHandle, struct Message *msg)
{
  8020ad:	55                   	push   %ebp
  8020ae:	89 e5                	mov    %esp,%ebp
  8020b0:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_send, destMailboxHandle, (uint32)msg, 0, 0, 0);
  8020b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8020b6:	83 ec 08             	sub    $0x8,%esp
  8020b9:	6a 00                	push   $0x0
  8020bb:	6a 00                	push   $0x0
  8020bd:	6a 00                	push   $0x0
  8020bf:	50                   	push   %eax
  8020c0:	ff 75 08             	pushl  0x8(%ebp)
  8020c3:	6a 30                	push   $0x30
  8020c5:	e8 9d f6 ff ff       	call   801767 <syscall>
  8020ca:	83 c4 20             	add    $0x20,%esp
}
  8020cd:	c9                   	leave  
  8020ce:	c3                   	ret    

008020cf <sys_ipc_receive>:
int sys_ipc_receive(uint32 srcMailboxHandle, struct Message *msg)
{
  8020cf:	55                   	push   %ebp
  8020d0:	89 e5                	mov    %esp,%ebp
  8020d2:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_receive, srcMailboxHandle, (uint32)msg, 0, 0, 0);
  8020d5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8020d8:	83 ec 08             	sub    $0x8,%esp
  8020db:	6a 00                	push   $0x0
  8020dd:	6a 00                	push   $0x0
  8020df:	6a 00                	push   $0x0
  8020e1:	50                   	push   %eax
  8020e2:	ff 75 08             	pushl  0x8(%ebp)
  8020e5:	6a 31                	push   $0x31
  8020e7:	e8 7b f6 ff ff       	call   801767 <syscall>
  8020ec:	83 c4 20             	add    $0x20,%esp
}
  8020ef:	c9                   	leave  
  8020f0:	c3                   	ret    

008020f1 <sys_ipc_broadcast>:
int sys_ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  8020f1:	55                   	push   %ebp
  8020f2:	89 e5                	mov    %esp,%ebp
  8020f4:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_broadcast, destMailboxHandle, (uint32)msg, 0, 0, 0);
  8020f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8020fa:	83 ec 08             	sub    $0x8,%esp
  8020fd:	6a 00                	push   $0x0
  8020ff:	6a 00                	push   $0x0
  802101:	6a 00                	push   $0x0
  802103:	50                   	push   %eax
  802104:	ff 75 08             	pushl  0x8(%ebp)
  802107:	6a 32                	push   $0x32
  802109:	e8 59 f6 ff ff       	call   801767 <syscall>
  80210e:	83 c4 20             	add    $0x20,%esp
}
  802111:	c9                   	leave  
  802112:	c3                   	ret    
  802113:	90                   	nop

00802114 <__udivdi3>:
  802114:	55                   	push   %ebp
  802115:	57                   	push   %edi
  802116:	56                   	push   %esi
  802117:	53                   	push   %ebx
  802118:	83 ec 1c             	sub    $0x1c,%esp
  80211b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80211f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802123:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802127:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80212b:	89 ca                	mov    %ecx,%edx
  80212d:	89 f8                	mov    %edi,%eax
  80212f:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802133:	85 f6                	test   %esi,%esi
  802135:	75 2d                	jne    802164 <__udivdi3+0x50>
  802137:	39 cf                	cmp    %ecx,%edi
  802139:	77 65                	ja     8021a0 <__udivdi3+0x8c>
  80213b:	89 fd                	mov    %edi,%ebp
  80213d:	85 ff                	test   %edi,%edi
  80213f:	75 0b                	jne    80214c <__udivdi3+0x38>
  802141:	b8 01 00 00 00       	mov    $0x1,%eax
  802146:	31 d2                	xor    %edx,%edx
  802148:	f7 f7                	div    %edi
  80214a:	89 c5                	mov    %eax,%ebp
  80214c:	31 d2                	xor    %edx,%edx
  80214e:	89 c8                	mov    %ecx,%eax
  802150:	f7 f5                	div    %ebp
  802152:	89 c1                	mov    %eax,%ecx
  802154:	89 d8                	mov    %ebx,%eax
  802156:	f7 f5                	div    %ebp
  802158:	89 cf                	mov    %ecx,%edi
  80215a:	89 fa                	mov    %edi,%edx
  80215c:	83 c4 1c             	add    $0x1c,%esp
  80215f:	5b                   	pop    %ebx
  802160:	5e                   	pop    %esi
  802161:	5f                   	pop    %edi
  802162:	5d                   	pop    %ebp
  802163:	c3                   	ret    
  802164:	39 ce                	cmp    %ecx,%esi
  802166:	77 28                	ja     802190 <__udivdi3+0x7c>
  802168:	0f bd fe             	bsr    %esi,%edi
  80216b:	83 f7 1f             	xor    $0x1f,%edi
  80216e:	75 40                	jne    8021b0 <__udivdi3+0x9c>
  802170:	39 ce                	cmp    %ecx,%esi
  802172:	72 0a                	jb     80217e <__udivdi3+0x6a>
  802174:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802178:	0f 87 9e 00 00 00    	ja     80221c <__udivdi3+0x108>
  80217e:	b8 01 00 00 00       	mov    $0x1,%eax
  802183:	89 fa                	mov    %edi,%edx
  802185:	83 c4 1c             	add    $0x1c,%esp
  802188:	5b                   	pop    %ebx
  802189:	5e                   	pop    %esi
  80218a:	5f                   	pop    %edi
  80218b:	5d                   	pop    %ebp
  80218c:	c3                   	ret    
  80218d:	8d 76 00             	lea    0x0(%esi),%esi
  802190:	31 ff                	xor    %edi,%edi
  802192:	31 c0                	xor    %eax,%eax
  802194:	89 fa                	mov    %edi,%edx
  802196:	83 c4 1c             	add    $0x1c,%esp
  802199:	5b                   	pop    %ebx
  80219a:	5e                   	pop    %esi
  80219b:	5f                   	pop    %edi
  80219c:	5d                   	pop    %ebp
  80219d:	c3                   	ret    
  80219e:	66 90                	xchg   %ax,%ax
  8021a0:	89 d8                	mov    %ebx,%eax
  8021a2:	f7 f7                	div    %edi
  8021a4:	31 ff                	xor    %edi,%edi
  8021a6:	89 fa                	mov    %edi,%edx
  8021a8:	83 c4 1c             	add    $0x1c,%esp
  8021ab:	5b                   	pop    %ebx
  8021ac:	5e                   	pop    %esi
  8021ad:	5f                   	pop    %edi
  8021ae:	5d                   	pop    %ebp
  8021af:	c3                   	ret    
  8021b0:	bd 20 00 00 00       	mov    $0x20,%ebp
  8021b5:	89 eb                	mov    %ebp,%ebx
  8021b7:	29 fb                	sub    %edi,%ebx
  8021b9:	89 f9                	mov    %edi,%ecx
  8021bb:	d3 e6                	shl    %cl,%esi
  8021bd:	89 c5                	mov    %eax,%ebp
  8021bf:	88 d9                	mov    %bl,%cl
  8021c1:	d3 ed                	shr    %cl,%ebp
  8021c3:	89 e9                	mov    %ebp,%ecx
  8021c5:	09 f1                	or     %esi,%ecx
  8021c7:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8021cb:	89 f9                	mov    %edi,%ecx
  8021cd:	d3 e0                	shl    %cl,%eax
  8021cf:	89 c5                	mov    %eax,%ebp
  8021d1:	89 d6                	mov    %edx,%esi
  8021d3:	88 d9                	mov    %bl,%cl
  8021d5:	d3 ee                	shr    %cl,%esi
  8021d7:	89 f9                	mov    %edi,%ecx
  8021d9:	d3 e2                	shl    %cl,%edx
  8021db:	8b 44 24 08          	mov    0x8(%esp),%eax
  8021df:	88 d9                	mov    %bl,%cl
  8021e1:	d3 e8                	shr    %cl,%eax
  8021e3:	09 c2                	or     %eax,%edx
  8021e5:	89 d0                	mov    %edx,%eax
  8021e7:	89 f2                	mov    %esi,%edx
  8021e9:	f7 74 24 0c          	divl   0xc(%esp)
  8021ed:	89 d6                	mov    %edx,%esi
  8021ef:	89 c3                	mov    %eax,%ebx
  8021f1:	f7 e5                	mul    %ebp
  8021f3:	39 d6                	cmp    %edx,%esi
  8021f5:	72 19                	jb     802210 <__udivdi3+0xfc>
  8021f7:	74 0b                	je     802204 <__udivdi3+0xf0>
  8021f9:	89 d8                	mov    %ebx,%eax
  8021fb:	31 ff                	xor    %edi,%edi
  8021fd:	e9 58 ff ff ff       	jmp    80215a <__udivdi3+0x46>
  802202:	66 90                	xchg   %ax,%ax
  802204:	8b 54 24 08          	mov    0x8(%esp),%edx
  802208:	89 f9                	mov    %edi,%ecx
  80220a:	d3 e2                	shl    %cl,%edx
  80220c:	39 c2                	cmp    %eax,%edx
  80220e:	73 e9                	jae    8021f9 <__udivdi3+0xe5>
  802210:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802213:	31 ff                	xor    %edi,%edi
  802215:	e9 40 ff ff ff       	jmp    80215a <__udivdi3+0x46>
  80221a:	66 90                	xchg   %ax,%ax
  80221c:	31 c0                	xor    %eax,%eax
  80221e:	e9 37 ff ff ff       	jmp    80215a <__udivdi3+0x46>
  802223:	90                   	nop

00802224 <__umoddi3>:
  802224:	55                   	push   %ebp
  802225:	57                   	push   %edi
  802226:	56                   	push   %esi
  802227:	53                   	push   %ebx
  802228:	83 ec 1c             	sub    $0x1c,%esp
  80222b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80222f:	8b 74 24 34          	mov    0x34(%esp),%esi
  802233:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802237:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80223b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80223f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802243:	89 f3                	mov    %esi,%ebx
  802245:	89 fa                	mov    %edi,%edx
  802247:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80224b:	89 34 24             	mov    %esi,(%esp)
  80224e:	85 c0                	test   %eax,%eax
  802250:	75 1a                	jne    80226c <__umoddi3+0x48>
  802252:	39 f7                	cmp    %esi,%edi
  802254:	0f 86 a2 00 00 00    	jbe    8022fc <__umoddi3+0xd8>
  80225a:	89 c8                	mov    %ecx,%eax
  80225c:	89 f2                	mov    %esi,%edx
  80225e:	f7 f7                	div    %edi
  802260:	89 d0                	mov    %edx,%eax
  802262:	31 d2                	xor    %edx,%edx
  802264:	83 c4 1c             	add    $0x1c,%esp
  802267:	5b                   	pop    %ebx
  802268:	5e                   	pop    %esi
  802269:	5f                   	pop    %edi
  80226a:	5d                   	pop    %ebp
  80226b:	c3                   	ret    
  80226c:	39 f0                	cmp    %esi,%eax
  80226e:	0f 87 ac 00 00 00    	ja     802320 <__umoddi3+0xfc>
  802274:	0f bd e8             	bsr    %eax,%ebp
  802277:	83 f5 1f             	xor    $0x1f,%ebp
  80227a:	0f 84 ac 00 00 00    	je     80232c <__umoddi3+0x108>
  802280:	bf 20 00 00 00       	mov    $0x20,%edi
  802285:	29 ef                	sub    %ebp,%edi
  802287:	89 fe                	mov    %edi,%esi
  802289:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  80228d:	89 e9                	mov    %ebp,%ecx
  80228f:	d3 e0                	shl    %cl,%eax
  802291:	89 d7                	mov    %edx,%edi
  802293:	89 f1                	mov    %esi,%ecx
  802295:	d3 ef                	shr    %cl,%edi
  802297:	09 c7                	or     %eax,%edi
  802299:	89 e9                	mov    %ebp,%ecx
  80229b:	d3 e2                	shl    %cl,%edx
  80229d:	89 14 24             	mov    %edx,(%esp)
  8022a0:	89 d8                	mov    %ebx,%eax
  8022a2:	d3 e0                	shl    %cl,%eax
  8022a4:	89 c2                	mov    %eax,%edx
  8022a6:	8b 44 24 08          	mov    0x8(%esp),%eax
  8022aa:	d3 e0                	shl    %cl,%eax
  8022ac:	89 44 24 04          	mov    %eax,0x4(%esp)
  8022b0:	8b 44 24 08          	mov    0x8(%esp),%eax
  8022b4:	89 f1                	mov    %esi,%ecx
  8022b6:	d3 e8                	shr    %cl,%eax
  8022b8:	09 d0                	or     %edx,%eax
  8022ba:	d3 eb                	shr    %cl,%ebx
  8022bc:	89 da                	mov    %ebx,%edx
  8022be:	f7 f7                	div    %edi
  8022c0:	89 d3                	mov    %edx,%ebx
  8022c2:	f7 24 24             	mull   (%esp)
  8022c5:	89 c6                	mov    %eax,%esi
  8022c7:	89 d1                	mov    %edx,%ecx
  8022c9:	39 d3                	cmp    %edx,%ebx
  8022cb:	0f 82 87 00 00 00    	jb     802358 <__umoddi3+0x134>
  8022d1:	0f 84 91 00 00 00    	je     802368 <__umoddi3+0x144>
  8022d7:	8b 54 24 04          	mov    0x4(%esp),%edx
  8022db:	29 f2                	sub    %esi,%edx
  8022dd:	19 cb                	sbb    %ecx,%ebx
  8022df:	89 d8                	mov    %ebx,%eax
  8022e1:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8022e5:	d3 e0                	shl    %cl,%eax
  8022e7:	89 e9                	mov    %ebp,%ecx
  8022e9:	d3 ea                	shr    %cl,%edx
  8022eb:	09 d0                	or     %edx,%eax
  8022ed:	89 e9                	mov    %ebp,%ecx
  8022ef:	d3 eb                	shr    %cl,%ebx
  8022f1:	89 da                	mov    %ebx,%edx
  8022f3:	83 c4 1c             	add    $0x1c,%esp
  8022f6:	5b                   	pop    %ebx
  8022f7:	5e                   	pop    %esi
  8022f8:	5f                   	pop    %edi
  8022f9:	5d                   	pop    %ebp
  8022fa:	c3                   	ret    
  8022fb:	90                   	nop
  8022fc:	89 fd                	mov    %edi,%ebp
  8022fe:	85 ff                	test   %edi,%edi
  802300:	75 0b                	jne    80230d <__umoddi3+0xe9>
  802302:	b8 01 00 00 00       	mov    $0x1,%eax
  802307:	31 d2                	xor    %edx,%edx
  802309:	f7 f7                	div    %edi
  80230b:	89 c5                	mov    %eax,%ebp
  80230d:	89 f0                	mov    %esi,%eax
  80230f:	31 d2                	xor    %edx,%edx
  802311:	f7 f5                	div    %ebp
  802313:	89 c8                	mov    %ecx,%eax
  802315:	f7 f5                	div    %ebp
  802317:	89 d0                	mov    %edx,%eax
  802319:	e9 44 ff ff ff       	jmp    802262 <__umoddi3+0x3e>
  80231e:	66 90                	xchg   %ax,%ax
  802320:	89 c8                	mov    %ecx,%eax
  802322:	89 f2                	mov    %esi,%edx
  802324:	83 c4 1c             	add    $0x1c,%esp
  802327:	5b                   	pop    %ebx
  802328:	5e                   	pop    %esi
  802329:	5f                   	pop    %edi
  80232a:	5d                   	pop    %ebp
  80232b:	c3                   	ret    
  80232c:	3b 04 24             	cmp    (%esp),%eax
  80232f:	72 06                	jb     802337 <__umoddi3+0x113>
  802331:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802335:	77 0f                	ja     802346 <__umoddi3+0x122>
  802337:	89 f2                	mov    %esi,%edx
  802339:	29 f9                	sub    %edi,%ecx
  80233b:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80233f:	89 14 24             	mov    %edx,(%esp)
  802342:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802346:	8b 44 24 04          	mov    0x4(%esp),%eax
  80234a:	8b 14 24             	mov    (%esp),%edx
  80234d:	83 c4 1c             	add    $0x1c,%esp
  802350:	5b                   	pop    %ebx
  802351:	5e                   	pop    %esi
  802352:	5f                   	pop    %edi
  802353:	5d                   	pop    %ebp
  802354:	c3                   	ret    
  802355:	8d 76 00             	lea    0x0(%esi),%esi
  802358:	2b 04 24             	sub    (%esp),%eax
  80235b:	19 fa                	sbb    %edi,%edx
  80235d:	89 d1                	mov    %edx,%ecx
  80235f:	89 c6                	mov    %eax,%esi
  802361:	e9 71 ff ff ff       	jmp    8022d7 <__umoddi3+0xb3>
  802366:	66 90                	xchg   %ax,%ax
  802368:	39 44 24 04          	cmp    %eax,0x4(%esp)
  80236c:	72 ea                	jb     802358 <__umoddi3+0x134>
  80236e:	89 d9                	mov    %ebx,%ecx
  802370:	e9 62 ff ff ff       	jmp    8022d7 <__umoddi3+0xb3>
