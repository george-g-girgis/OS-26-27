
obj/user/ipc1_4:     file format elf32-i386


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
  800031:	e8 a6 02 00 00       	call   8002dc <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#include <inc/lib.h>
extern volatile bool printStats;

#define NUM_OF_SENDERS 20
void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	81 ec 18 02 00 00    	sub    $0x218,%esp
	printStats = 0;
  800041:	c7 05 00 30 80 00 00 	movl   $0x0,0x803000
  800048:	00 00 00 
	rsttst();
  80004b:	e8 4a 1a 00 00       	call   801a9a <rsttst>
	int ret;

	//Env ID
	int envID = myEnv->env_id;
  800050:	a1 20 30 80 00       	mov    0x803020,%eax
  800055:	8b 00                	mov    (%eax),%eax
  800057:	89 45 ec             	mov    %eax,-0x14(%ebp)
	char myID[NAMELEN];
	ltostr(envID, myID);
  80005a:	83 ec 08             	sub    $0x8,%esp
  80005d:	8d 45 a4             	lea    -0x5c(%ebp),%eax
  800060:	50                   	push   %eax
  800061:	ff 75 ec             	pushl  -0x14(%ebp)
  800064:	e8 eb 13 00 00       	call   801454 <ltostr>
  800069:	83 c4 10             	add    $0x10,%esp

	//Load & Run One Receiver + Many Senders
	cprintf_colored(TEXT_cyan, "%~\n1. Load & Run One Receiver + Many Senders\n") ;
  80006c:	83 ec 08             	sub    $0x8,%esp
  80006f:	68 20 23 80 00       	push   $0x802320
  800074:	6a 03                	push   $0x3
  800076:	e8 d8 07 00 00       	call   800853 <cprintf_colored>
  80007b:	83 c4 10             	add    $0x10,%esp
	int32 envIdReceiver = sys_create_env("ipc1_receiver1", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size) ,(myEnv->percentage_of_WS_pages_to_be_removed));
  80007e:	a1 20 30 80 00       	mov    0x803020,%eax
  800083:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  800089:	a1 20 30 80 00       	mov    0x803020,%eax
  80008e:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  800094:	a1 20 30 80 00       	mov    0x803020,%eax
  800099:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  80009f:	51                   	push   %ecx
  8000a0:	52                   	push   %edx
  8000a1:	50                   	push   %eax
  8000a2:	68 4e 23 80 00       	push   $0x80234e
  8000a7:	e8 d8 18 00 00       	call   801984 <sys_create_env>
  8000ac:	83 c4 10             	add    $0x10,%esp
  8000af:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if (envIdReceiver == E_ENV_CREATION_ERROR)
  8000b2:	83 7d e8 ee          	cmpl   $0xffffffee,-0x18(%ebp)
  8000b6:	75 14                	jne    8000cc <_main+0x94>
		panic("NO AVAILABLE ENVs...");
  8000b8:	83 ec 04             	sub    $0x4,%esp
  8000bb:	68 5d 23 80 00       	push   $0x80235d
  8000c0:	6a 1a                	push   $0x1a
  8000c2:	68 72 23 80 00       	push   $0x802372
  8000c7:	e8 8c 04 00 00       	call   800558 <_panic>
	sys_run_env(envIdReceiver);
  8000cc:	83 ec 0c             	sub    $0xc,%esp
  8000cf:	ff 75 e8             	pushl  -0x18(%ebp)
  8000d2:	e8 cb 18 00 00       	call   8019a2 <sys_run_env>
  8000d7:	83 c4 10             	add    $0x10,%esp

	int32 envIdSenders[NUM_OF_SENDERS];
	for (int i = 0; i < NUM_OF_SENDERS; ++i)
  8000da:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8000e1:	eb 79                	jmp    80015c <_main+0x124>
	{
		envIdSenders[i] = sys_create_env("ipc1_sender1", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size) ,(myEnv->percentage_of_WS_pages_to_be_removed));
  8000e3:	a1 20 30 80 00       	mov    0x803020,%eax
  8000e8:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  8000ee:	a1 20 30 80 00       	mov    0x803020,%eax
  8000f3:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  8000f9:	a1 20 30 80 00       	mov    0x803020,%eax
  8000fe:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  800104:	51                   	push   %ecx
  800105:	52                   	push   %edx
  800106:	50                   	push   %eax
  800107:	68 80 23 80 00       	push   $0x802380
  80010c:	e8 73 18 00 00       	call   801984 <sys_create_env>
  800111:	83 c4 10             	add    $0x10,%esp
  800114:	89 c2                	mov    %eax,%edx
  800116:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800119:	89 94 85 54 ff ff ff 	mov    %edx,-0xac(%ebp,%eax,4)
		if (envIdSenders[i] == E_ENV_CREATION_ERROR)
  800120:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800123:	8b 84 85 54 ff ff ff 	mov    -0xac(%ebp,%eax,4),%eax
  80012a:	83 f8 ee             	cmp    $0xffffffee,%eax
  80012d:	75 14                	jne    800143 <_main+0x10b>
			panic("NO AVAILABLE ENVs...");
  80012f:	83 ec 04             	sub    $0x4,%esp
  800132:	68 5d 23 80 00       	push   $0x80235d
  800137:	6a 22                	push   $0x22
  800139:	68 72 23 80 00       	push   $0x802372
  80013e:	e8 15 04 00 00       	call   800558 <_panic>
		sys_run_env(envIdSenders[i]);
  800143:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800146:	8b 84 85 54 ff ff ff 	mov    -0xac(%ebp,%eax,4),%eax
  80014d:	83 ec 0c             	sub    $0xc,%esp
  800150:	50                   	push   %eax
  800151:	e8 4c 18 00 00       	call   8019a2 <sys_run_env>
  800156:	83 c4 10             	add    $0x10,%esp
	if (envIdReceiver == E_ENV_CREATION_ERROR)
		panic("NO AVAILABLE ENVs...");
	sys_run_env(envIdReceiver);

	int32 envIdSenders[NUM_OF_SENDERS];
	for (int i = 0; i < NUM_OF_SENDERS; ++i)
  800159:	ff 45 f4             	incl   -0xc(%ebp)
  80015c:	83 7d f4 13          	cmpl   $0x13,-0xc(%ebp)
  800160:	7e 81                	jle    8000e3 <_main+0xab>
			panic("NO AVAILABLE ENVs...");
		sys_run_env(envIdSenders[i]);
	}

	//Send receiverID to all senders
	cprintf_colored(TEXT_cyan, "%~\n2. Send receiverID to all senders\n") ;
  800162:	83 ec 08             	sub    $0x8,%esp
  800165:	68 90 23 80 00       	push   $0x802390
  80016a:	6a 03                	push   $0x3
  80016c:	e8 e2 06 00 00       	call   800853 <cprintf_colored>
  800171:	83 c4 10             	add    $0x10,%esp
	char receiverID[NAMELEN];
	ltostr(envIdReceiver, receiverID);
  800174:	83 ec 08             	sub    $0x8,%esp
  800177:	8d 85 14 ff ff ff    	lea    -0xec(%ebp),%eax
  80017d:	50                   	push   %eax
  80017e:	ff 75 e8             	pushl  -0x18(%ebp)
  800181:	e8 ce 12 00 00       	call   801454 <ltostr>
  800186:	83 c4 10             	add    $0x10,%esp
	struct Message msg1 ;
	ret = ipc_create_data_message((uint8*)receiverID, strlen(receiverID), &msg1);
  800189:	83 ec 0c             	sub    $0xc,%esp
  80018c:	8d 85 14 ff ff ff    	lea    -0xec(%ebp),%eax
  800192:	50                   	push   %eax
  800193:	e8 67 0d 00 00       	call   800eff <strlen>
  800198:	83 c4 10             	add    $0x10,%esp
  80019b:	0f b7 c0             	movzwl %ax,%eax
  80019e:	83 ec 04             	sub    $0x4,%esp
  8001a1:	8d 95 81 fe ff ff    	lea    -0x17f(%ebp),%edx
  8001a7:	52                   	push   %edx
  8001a8:	50                   	push   %eax
  8001a9:	8d 85 14 ff ff ff    	lea    -0xec(%ebp),%eax
  8001af:	50                   	push   %eax
  8001b0:	e8 c9 1a 00 00       	call   801c7e <ipc_create_data_message>
  8001b5:	83 c4 10             	add    $0x10,%esp
  8001b8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (ret != 0)
  8001bb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8001bf:	74 14                	je     8001d5 <_main+0x19d>
		panic("Failed to create the message");
  8001c1:	83 ec 04             	sub    $0x4,%esp
  8001c4:	68 b6 23 80 00       	push   $0x8023b6
  8001c9:	6a 2d                	push   $0x2d
  8001cb:	68 72 23 80 00       	push   $0x802372
  8001d0:	e8 83 03 00 00       	call   800558 <_panic>

	msg1.senderID = envID;
  8001d5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8001d8:	89 85 81 fe ff ff    	mov    %eax,-0x17f(%ebp)
	for (int i = 0; i < NUM_OF_SENDERS; ++i)
  8001de:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8001e5:	eb 44                	jmp    80022b <_main+0x1f3>
	{
		msg1.receiverID = envIdSenders[i];
  8001e7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8001ea:	8b 84 85 54 ff ff ff 	mov    -0xac(%ebp,%eax,4),%eax
  8001f1:	89 85 85 fe ff ff    	mov    %eax,-0x17b(%ebp)
		ret = ipc_send(0, &msg1);
  8001f7:	83 ec 08             	sub    $0x8,%esp
  8001fa:	8d 85 81 fe ff ff    	lea    -0x17f(%ebp),%eax
  800200:	50                   	push   %eax
  800201:	6a 00                	push   $0x0
  800203:	e8 fa 1a 00 00       	call   801d02 <ipc_send>
  800208:	83 c4 10             	add    $0x10,%esp
  80020b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if (ret != 0)
  80020e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800212:	74 14                	je     800228 <_main+0x1f0>
			panic("Failed to send the message");
  800214:	83 ec 04             	sub    $0x4,%esp
  800217:	68 d3 23 80 00       	push   $0x8023d3
  80021c:	6a 35                	push   $0x35
  80021e:	68 72 23 80 00       	push   $0x802372
  800223:	e8 30 03 00 00       	call   800558 <_panic>
	ret = ipc_create_data_message((uint8*)receiverID, strlen(receiverID), &msg1);
	if (ret != 0)
		panic("Failed to create the message");

	msg1.senderID = envID;
	for (int i = 0; i < NUM_OF_SENDERS; ++i)
  800228:	ff 45 f0             	incl   -0x10(%ebp)
  80022b:	83 7d f0 13          	cmpl   $0x13,-0x10(%ebp)
  80022f:	7e b6                	jle    8001e7 <_main+0x1af>
		if (ret != 0)
			panic("Failed to send the message");
	}

	//Wait until all senders send their messages to receiver
	cprintf_colored(TEXT_cyan, "%~\n3. Wait until all senders send their messages to receiver\n") ;
  800231:	83 ec 08             	sub    $0x8,%esp
  800234:	68 f0 23 80 00       	push   $0x8023f0
  800239:	6a 03                	push   $0x3
  80023b:	e8 13 06 00 00       	call   800853 <cprintf_colored>
  800240:	83 c4 10             	add    $0x10,%esp
	while (gettst() != NUM_OF_SENDERS);
  800243:	90                   	nop
  800244:	e8 cb 18 00 00       	call   801b14 <gettst>
  800249:	83 f8 14             	cmp    $0x14,%eax
  80024c:	75 f6                	jne    800244 <_main+0x20c>

	//Send a NULL message to the receiver
	cprintf_colored(TEXT_cyan, "%~\n4. Send a NULL message to the receiver\n") ;
  80024e:	83 ec 08             	sub    $0x8,%esp
  800251:	68 30 24 80 00       	push   $0x802430
  800256:	6a 03                	push   $0x3
  800258:	e8 f6 05 00 00       	call   800853 <cprintf_colored>
  80025d:	83 c4 10             	add    $0x10,%esp
	struct Message msg2 ;
	msg2.type = MSG_NULL ;
  800260:	c6 85 f6 fd ff ff 02 	movb   $0x2,-0x20a(%ebp)
	msg2.senderID = envID;
  800267:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80026a:	89 85 ee fd ff ff    	mov    %eax,-0x212(%ebp)
	msg2.receiverID = envIdReceiver;
  800270:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800273:	89 85 f2 fd ff ff    	mov    %eax,-0x20e(%ebp)
	{
		ret = ipc_send(0, &msg2);
  800279:	83 ec 08             	sub    $0x8,%esp
  80027c:	8d 85 ee fd ff ff    	lea    -0x212(%ebp),%eax
  800282:	50                   	push   %eax
  800283:	6a 00                	push   $0x0
  800285:	e8 78 1a 00 00       	call   801d02 <ipc_send>
  80028a:	83 c4 10             	add    $0x10,%esp
  80028d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if (ret != 0)
  800290:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800294:	74 14                	je     8002aa <_main+0x272>
			panic("Failed to send the message");
  800296:	83 ec 04             	sub    $0x4,%esp
  800299:	68 d3 23 80 00       	push   $0x8023d3
  80029e:	6a 45                	push   $0x45
  8002a0:	68 72 23 80 00       	push   $0x802372
  8002a5:	e8 ae 02 00 00       	call   800558 <_panic>
	}

	//Wait until acknowledgment from the receiver
	cprintf_colored(TEXT_cyan, "%~\n5. Wait until acknowledgment from the receiver\n") ;
  8002aa:	83 ec 08             	sub    $0x8,%esp
  8002ad:	68 5c 24 80 00       	push   $0x80245c
  8002b2:	6a 03                	push   $0x3
  8002b4:	e8 9a 05 00 00       	call   800853 <cprintf_colored>
  8002b9:	83 c4 10             	add    $0x10,%esp
	while (gettst() != NUM_OF_SENDERS + 1);
  8002bc:	90                   	nop
  8002bd:	e8 52 18 00 00       	call   801b14 <gettst>
  8002c2:	83 f8 15             	cmp    $0x15,%eax
  8002c5:	75 f6                	jne    8002bd <_main+0x285>

	cprintf_colored(TEXT_light_green, "Congratulations!! IPC#1 M-1 model with blocking receiver is completed successfully!!\n\n\n");
  8002c7:	83 ec 08             	sub    $0x8,%esp
  8002ca:	68 90 24 80 00       	push   $0x802490
  8002cf:	6a 0a                	push   $0xa
  8002d1:	e8 7d 05 00 00       	call   800853 <cprintf_colored>
  8002d6:	83 c4 10             	add    $0x10,%esp

}
  8002d9:	90                   	nop
  8002da:	c9                   	leave  
  8002db:	c3                   	ret    

008002dc <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8002dc:	55                   	push   %ebp
  8002dd:	89 e5                	mov    %esp,%ebp
  8002df:	57                   	push   %edi
  8002e0:	56                   	push   %esi
  8002e1:	53                   	push   %ebx
  8002e2:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8002e8:	e8 05 17 00 00       	call   8019f2 <sys_getenvindex>
  8002ed:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8002f0:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8002f3:	89 d0                	mov    %edx,%eax
  8002f5:	c1 e0 03             	shl    $0x3,%eax
  8002f8:	01 d0                	add    %edx,%eax
  8002fa:	c1 e0 05             	shl    $0x5,%eax
  8002fd:	01 d0                	add    %edx,%eax
  8002ff:	c1 e0 04             	shl    $0x4,%eax
  800302:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800307:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80030c:	a1 20 30 80 00       	mov    0x803020,%eax
  800311:	8a 40 10             	mov    0x10(%eax),%al
  800314:	84 c0                	test   %al,%al
  800316:	74 0d                	je     800325 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800318:	a1 20 30 80 00       	mov    0x803020,%eax
  80031d:	83 c0 10             	add    $0x10,%eax
  800320:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800325:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800329:	7e 0a                	jle    800335 <libmain+0x59>
		binaryname = argv[0];
  80032b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80032e:	8b 00                	mov    (%eax),%eax
  800330:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  800335:	83 ec 08             	sub    $0x8,%esp
  800338:	ff 75 0c             	pushl  0xc(%ebp)
  80033b:	ff 75 08             	pushl  0x8(%ebp)
  80033e:	e8 f5 fc ff ff       	call   800038 <_main>
  800343:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800346:	a1 00 30 80 00       	mov    0x803000,%eax
  80034b:	85 c0                	test   %eax,%eax
  80034d:	0f 84 d3 01 00 00    	je     800526 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800353:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800359:	bb 63 26 80 00       	mov    $0x802663,%ebx
  80035e:	ba 0e 00 00 00       	mov    $0xe,%edx
  800363:	89 c7                	mov    %eax,%edi
  800365:	89 de                	mov    %ebx,%esi
  800367:	89 d1                	mov    %edx,%ecx
  800369:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80036b:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800371:	b9 56 00 00 00       	mov    $0x56,%ecx
  800376:	b0 00                	mov    $0x0,%al
  800378:	89 d7                	mov    %edx,%edi
  80037a:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80037c:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800383:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800386:	83 ec 08             	sub    $0x8,%esp
  800389:	50                   	push   %eax
  80038a:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800390:	50                   	push   %eax
  800391:	e8 5c 18 00 00       	call   801bf2 <sys_utilities>
  800396:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800399:	e8 dc 13 00 00       	call   80177a <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80039e:	83 ec 0c             	sub    $0xc,%esp
  8003a1:	68 00 25 80 00       	push   $0x802500
  8003a6:	e8 7b 04 00 00       	call   800826 <cprintf>
  8003ab:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8003ae:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8003b1:	85 c0                	test   %eax,%eax
  8003b3:	74 58                	je     80040d <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8003b5:	e8 56 18 00 00       	call   801c10 <sys_get_optimal_num_faults>
  8003ba:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8003bd:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003c3:	bb c7 26 80 00       	mov    $0x8026c7,%ebx
  8003c8:	ba 11 00 00 00       	mov    $0x11,%edx
  8003cd:	89 c7                	mov    %eax,%edi
  8003cf:	89 de                	mov    %ebx,%esi
  8003d1:	89 d1                	mov    %edx,%ecx
  8003d3:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8003d5:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8003d8:	b9 53 00 00 00       	mov    $0x53,%ecx
  8003dd:	b0 00                	mov    $0x0,%al
  8003df:	89 d7                	mov    %edx,%edi
  8003e1:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8003e3:	83 ec 08             	sub    $0x8,%esp
  8003e6:	ff 75 dc             	pushl  -0x24(%ebp)
  8003e9:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003ef:	50                   	push   %eax
  8003f0:	e8 fd 17 00 00       	call   801bf2 <sys_utilities>
  8003f5:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8003f8:	83 ec 08             	sub    $0x8,%esp
  8003fb:	ff 75 dc             	pushl  -0x24(%ebp)
  8003fe:	68 28 25 80 00       	push   $0x802528
  800403:	e8 1e 04 00 00       	call   800826 <cprintf>
  800408:	83 c4 10             	add    $0x10,%esp
  80040b:	eb 59                	jmp    800466 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80040d:	a1 20 30 80 00       	mov    0x803020,%eax
  800412:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800418:	a1 20 30 80 00       	mov    0x803020,%eax
  80041d:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800423:	83 ec 04             	sub    $0x4,%esp
  800426:	52                   	push   %edx
  800427:	50                   	push   %eax
  800428:	68 4c 25 80 00       	push   $0x80254c
  80042d:	e8 f4 03 00 00       	call   800826 <cprintf>
  800432:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800435:	a1 20 30 80 00       	mov    0x803020,%eax
  80043a:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800440:	a1 20 30 80 00       	mov    0x803020,%eax
  800445:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  80044b:	a1 20 30 80 00       	mov    0x803020,%eax
  800450:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800456:	51                   	push   %ecx
  800457:	52                   	push   %edx
  800458:	50                   	push   %eax
  800459:	68 78 25 80 00       	push   $0x802578
  80045e:	e8 c3 03 00 00       	call   800826 <cprintf>
  800463:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800466:	a1 20 30 80 00       	mov    0x803020,%eax
  80046b:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800471:	83 ec 08             	sub    $0x8,%esp
  800474:	50                   	push   %eax
  800475:	68 d5 25 80 00       	push   $0x8025d5
  80047a:	e8 a7 03 00 00       	call   800826 <cprintf>
  80047f:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800482:	83 ec 0c             	sub    $0xc,%esp
  800485:	68 ee 25 80 00       	push   $0x8025ee
  80048a:	e8 97 03 00 00       	call   800826 <cprintf>
  80048f:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800492:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800499:	eb 28                	jmp    8004c3 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80049b:	a1 20 30 80 00       	mov    0x803020,%eax
  8004a0:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8004a3:	81 c2 74 04 00 00    	add    $0x474,%edx
  8004a9:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8004ac:	83 ec 04             	sub    $0x4,%esp
  8004af:	50                   	push   %eax
  8004b0:	ff 75 e4             	pushl  -0x1c(%ebp)
  8004b3:	68 0a 26 80 00       	push   $0x80260a
  8004b8:	e8 69 03 00 00       	call   800826 <cprintf>
  8004bd:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8004c0:	ff 45 e4             	incl   -0x1c(%ebp)
  8004c3:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8004c7:	7e d2                	jle    80049b <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8004c9:	83 ec 0c             	sub    $0xc,%esp
  8004cc:	68 19 26 80 00       	push   $0x802619
  8004d1:	e8 50 03 00 00       	call   800826 <cprintf>
  8004d6:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8004d9:	a1 20 30 80 00       	mov    0x803020,%eax
  8004de:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8004e4:	83 ec 08             	sub    $0x8,%esp
  8004e7:	50                   	push   %eax
  8004e8:	68 20 26 80 00       	push   $0x802620
  8004ed:	e8 34 03 00 00       	call   800826 <cprintf>
  8004f2:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8004f5:	a1 20 30 80 00       	mov    0x803020,%eax
  8004fa:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800500:	83 ec 08             	sub    $0x8,%esp
  800503:	50                   	push   %eax
  800504:	68 40 26 80 00       	push   $0x802640
  800509:	e8 18 03 00 00       	call   800826 <cprintf>
  80050e:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800511:	83 ec 0c             	sub    $0xc,%esp
  800514:	68 00 25 80 00       	push   $0x802500
  800519:	e8 08 03 00 00       	call   800826 <cprintf>
  80051e:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800521:	e8 6e 12 00 00       	call   801794 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800526:	e8 1f 00 00 00       	call   80054a <exit>
}
  80052b:	90                   	nop
  80052c:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80052f:	5b                   	pop    %ebx
  800530:	5e                   	pop    %esi
  800531:	5f                   	pop    %edi
  800532:	5d                   	pop    %ebp
  800533:	c3                   	ret    

00800534 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800534:	55                   	push   %ebp
  800535:	89 e5                	mov    %esp,%ebp
  800537:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80053a:	83 ec 0c             	sub    $0xc,%esp
  80053d:	6a 00                	push   $0x0
  80053f:	e8 7a 14 00 00       	call   8019be <sys_destroy_env>
  800544:	83 c4 10             	add    $0x10,%esp
}
  800547:	90                   	nop
  800548:	c9                   	leave  
  800549:	c3                   	ret    

0080054a <exit>:

void
exit(void)
{
  80054a:	55                   	push   %ebp
  80054b:	89 e5                	mov    %esp,%ebp
  80054d:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800550:	e8 cf 14 00 00       	call   801a24 <sys_exit_env>
}
  800555:	90                   	nop
  800556:	c9                   	leave  
  800557:	c3                   	ret    

00800558 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800558:	55                   	push   %ebp
  800559:	89 e5                	mov    %esp,%ebp
  80055b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80055e:	8d 45 10             	lea    0x10(%ebp),%eax
  800561:	83 c0 04             	add    $0x4,%eax
  800564:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800567:	a1 28 31 80 00       	mov    0x803128,%eax
  80056c:	85 c0                	test   %eax,%eax
  80056e:	74 16                	je     800586 <_panic+0x2e>
		cprintf("%s: ", argv0);
  800570:	a1 28 31 80 00       	mov    0x803128,%eax
  800575:	83 ec 08             	sub    $0x8,%esp
  800578:	50                   	push   %eax
  800579:	68 2c 27 80 00       	push   $0x80272c
  80057e:	e8 a3 02 00 00       	call   800826 <cprintf>
  800583:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800586:	a1 04 30 80 00       	mov    0x803004,%eax
  80058b:	83 ec 0c             	sub    $0xc,%esp
  80058e:	ff 75 0c             	pushl  0xc(%ebp)
  800591:	ff 75 08             	pushl  0x8(%ebp)
  800594:	50                   	push   %eax
  800595:	68 34 27 80 00       	push   $0x802734
  80059a:	6a 74                	push   $0x74
  80059c:	e8 b2 02 00 00       	call   800853 <cprintf_colored>
  8005a1:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8005a4:	8b 45 10             	mov    0x10(%ebp),%eax
  8005a7:	83 ec 08             	sub    $0x8,%esp
  8005aa:	ff 75 f4             	pushl  -0xc(%ebp)
  8005ad:	50                   	push   %eax
  8005ae:	e8 04 02 00 00       	call   8007b7 <vcprintf>
  8005b3:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8005b6:	83 ec 08             	sub    $0x8,%esp
  8005b9:	6a 00                	push   $0x0
  8005bb:	68 5c 27 80 00       	push   $0x80275c
  8005c0:	e8 f2 01 00 00       	call   8007b7 <vcprintf>
  8005c5:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8005c8:	e8 7d ff ff ff       	call   80054a <exit>

	// should not return here
	while (1) ;
  8005cd:	eb fe                	jmp    8005cd <_panic+0x75>

008005cf <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8005cf:	55                   	push   %ebp
  8005d0:	89 e5                	mov    %esp,%ebp
  8005d2:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8005d5:	a1 20 30 80 00       	mov    0x803020,%eax
  8005da:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8005e0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005e3:	39 c2                	cmp    %eax,%edx
  8005e5:	74 14                	je     8005fb <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8005e7:	83 ec 04             	sub    $0x4,%esp
  8005ea:	68 60 27 80 00       	push   $0x802760
  8005ef:	6a 26                	push   $0x26
  8005f1:	68 ac 27 80 00       	push   $0x8027ac
  8005f6:	e8 5d ff ff ff       	call   800558 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8005fb:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800602:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800609:	e9 c5 00 00 00       	jmp    8006d3 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80060e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800611:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800618:	8b 45 08             	mov    0x8(%ebp),%eax
  80061b:	01 d0                	add    %edx,%eax
  80061d:	8b 00                	mov    (%eax),%eax
  80061f:	85 c0                	test   %eax,%eax
  800621:	75 08                	jne    80062b <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800623:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800626:	e9 a5 00 00 00       	jmp    8006d0 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80062b:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800632:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800639:	eb 69                	jmp    8006a4 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80063b:	a1 20 30 80 00       	mov    0x803020,%eax
  800640:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800646:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800649:	89 d0                	mov    %edx,%eax
  80064b:	01 c0                	add    %eax,%eax
  80064d:	01 d0                	add    %edx,%eax
  80064f:	c1 e0 03             	shl    $0x3,%eax
  800652:	01 c8                	add    %ecx,%eax
  800654:	8a 40 04             	mov    0x4(%eax),%al
  800657:	84 c0                	test   %al,%al
  800659:	75 46                	jne    8006a1 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80065b:	a1 20 30 80 00       	mov    0x803020,%eax
  800660:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800666:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800669:	89 d0                	mov    %edx,%eax
  80066b:	01 c0                	add    %eax,%eax
  80066d:	01 d0                	add    %edx,%eax
  80066f:	c1 e0 03             	shl    $0x3,%eax
  800672:	01 c8                	add    %ecx,%eax
  800674:	8b 00                	mov    (%eax),%eax
  800676:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800679:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80067c:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800681:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800683:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800686:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80068d:	8b 45 08             	mov    0x8(%ebp),%eax
  800690:	01 c8                	add    %ecx,%eax
  800692:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800694:	39 c2                	cmp    %eax,%edx
  800696:	75 09                	jne    8006a1 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800698:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80069f:	eb 15                	jmp    8006b6 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006a1:	ff 45 e8             	incl   -0x18(%ebp)
  8006a4:	a1 20 30 80 00       	mov    0x803020,%eax
  8006a9:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8006af:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8006b2:	39 c2                	cmp    %eax,%edx
  8006b4:	77 85                	ja     80063b <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8006b6:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8006ba:	75 14                	jne    8006d0 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8006bc:	83 ec 04             	sub    $0x4,%esp
  8006bf:	68 b8 27 80 00       	push   $0x8027b8
  8006c4:	6a 3a                	push   $0x3a
  8006c6:	68 ac 27 80 00       	push   $0x8027ac
  8006cb:	e8 88 fe ff ff       	call   800558 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8006d0:	ff 45 f0             	incl   -0x10(%ebp)
  8006d3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006d6:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8006d9:	0f 8c 2f ff ff ff    	jl     80060e <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8006df:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006e6:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8006ed:	eb 26                	jmp    800715 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8006ef:	a1 20 30 80 00       	mov    0x803020,%eax
  8006f4:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8006fa:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006fd:	89 d0                	mov    %edx,%eax
  8006ff:	01 c0                	add    %eax,%eax
  800701:	01 d0                	add    %edx,%eax
  800703:	c1 e0 03             	shl    $0x3,%eax
  800706:	01 c8                	add    %ecx,%eax
  800708:	8a 40 04             	mov    0x4(%eax),%al
  80070b:	3c 01                	cmp    $0x1,%al
  80070d:	75 03                	jne    800712 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80070f:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800712:	ff 45 e0             	incl   -0x20(%ebp)
  800715:	a1 20 30 80 00       	mov    0x803020,%eax
  80071a:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800720:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800723:	39 c2                	cmp    %eax,%edx
  800725:	77 c8                	ja     8006ef <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800727:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80072a:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80072d:	74 14                	je     800743 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80072f:	83 ec 04             	sub    $0x4,%esp
  800732:	68 0c 28 80 00       	push   $0x80280c
  800737:	6a 44                	push   $0x44
  800739:	68 ac 27 80 00       	push   $0x8027ac
  80073e:	e8 15 fe ff ff       	call   800558 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800743:	90                   	nop
  800744:	c9                   	leave  
  800745:	c3                   	ret    

00800746 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800746:	55                   	push   %ebp
  800747:	89 e5                	mov    %esp,%ebp
  800749:	53                   	push   %ebx
  80074a:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80074d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800750:	8b 00                	mov    (%eax),%eax
  800752:	8d 48 01             	lea    0x1(%eax),%ecx
  800755:	8b 55 0c             	mov    0xc(%ebp),%edx
  800758:	89 0a                	mov    %ecx,(%edx)
  80075a:	8b 55 08             	mov    0x8(%ebp),%edx
  80075d:	88 d1                	mov    %dl,%cl
  80075f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800762:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800766:	8b 45 0c             	mov    0xc(%ebp),%eax
  800769:	8b 00                	mov    (%eax),%eax
  80076b:	3d ff 00 00 00       	cmp    $0xff,%eax
  800770:	75 30                	jne    8007a2 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800772:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  800778:	a0 40 30 80 00       	mov    0x803040,%al
  80077d:	0f b6 c0             	movzbl %al,%eax
  800780:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800783:	8b 09                	mov    (%ecx),%ecx
  800785:	89 cb                	mov    %ecx,%ebx
  800787:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80078a:	83 c1 08             	add    $0x8,%ecx
  80078d:	52                   	push   %edx
  80078e:	50                   	push   %eax
  80078f:	53                   	push   %ebx
  800790:	51                   	push   %ecx
  800791:	e8 a0 0f 00 00       	call   801736 <sys_cputs>
  800796:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800799:	8b 45 0c             	mov    0xc(%ebp),%eax
  80079c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8007a2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007a5:	8b 40 04             	mov    0x4(%eax),%eax
  8007a8:	8d 50 01             	lea    0x1(%eax),%edx
  8007ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007ae:	89 50 04             	mov    %edx,0x4(%eax)
}
  8007b1:	90                   	nop
  8007b2:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007b5:	c9                   	leave  
  8007b6:	c3                   	ret    

008007b7 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8007b7:	55                   	push   %ebp
  8007b8:	89 e5                	mov    %esp,%ebp
  8007ba:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8007c0:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8007c7:	00 00 00 
	b.cnt = 0;
  8007ca:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8007d1:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8007d4:	ff 75 0c             	pushl  0xc(%ebp)
  8007d7:	ff 75 08             	pushl  0x8(%ebp)
  8007da:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8007e0:	50                   	push   %eax
  8007e1:	68 46 07 80 00       	push   $0x800746
  8007e6:	e8 5a 02 00 00       	call   800a45 <vprintfmt>
  8007eb:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8007ee:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  8007f4:	a0 40 30 80 00       	mov    0x803040,%al
  8007f9:	0f b6 c0             	movzbl %al,%eax
  8007fc:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800802:	52                   	push   %edx
  800803:	50                   	push   %eax
  800804:	51                   	push   %ecx
  800805:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80080b:	83 c0 08             	add    $0x8,%eax
  80080e:	50                   	push   %eax
  80080f:	e8 22 0f 00 00       	call   801736 <sys_cputs>
  800814:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800817:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  80081e:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800824:	c9                   	leave  
  800825:	c3                   	ret    

00800826 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800826:	55                   	push   %ebp
  800827:	89 e5                	mov    %esp,%ebp
  800829:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80082c:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800833:	8d 45 0c             	lea    0xc(%ebp),%eax
  800836:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800839:	8b 45 08             	mov    0x8(%ebp),%eax
  80083c:	83 ec 08             	sub    $0x8,%esp
  80083f:	ff 75 f4             	pushl  -0xc(%ebp)
  800842:	50                   	push   %eax
  800843:	e8 6f ff ff ff       	call   8007b7 <vcprintf>
  800848:	83 c4 10             	add    $0x10,%esp
  80084b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80084e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800851:	c9                   	leave  
  800852:	c3                   	ret    

00800853 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800853:	55                   	push   %ebp
  800854:	89 e5                	mov    %esp,%ebp
  800856:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800859:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800860:	8b 45 08             	mov    0x8(%ebp),%eax
  800863:	c1 e0 08             	shl    $0x8,%eax
  800866:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  80086b:	8d 45 0c             	lea    0xc(%ebp),%eax
  80086e:	83 c0 04             	add    $0x4,%eax
  800871:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800874:	8b 45 0c             	mov    0xc(%ebp),%eax
  800877:	83 ec 08             	sub    $0x8,%esp
  80087a:	ff 75 f4             	pushl  -0xc(%ebp)
  80087d:	50                   	push   %eax
  80087e:	e8 34 ff ff ff       	call   8007b7 <vcprintf>
  800883:	83 c4 10             	add    $0x10,%esp
  800886:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800889:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  800890:	07 00 00 

	return cnt;
  800893:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800896:	c9                   	leave  
  800897:	c3                   	ret    

00800898 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800898:	55                   	push   %ebp
  800899:	89 e5                	mov    %esp,%ebp
  80089b:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80089e:	e8 d7 0e 00 00       	call   80177a <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8008a3:	8d 45 0c             	lea    0xc(%ebp),%eax
  8008a6:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8008a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ac:	83 ec 08             	sub    $0x8,%esp
  8008af:	ff 75 f4             	pushl  -0xc(%ebp)
  8008b2:	50                   	push   %eax
  8008b3:	e8 ff fe ff ff       	call   8007b7 <vcprintf>
  8008b8:	83 c4 10             	add    $0x10,%esp
  8008bb:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8008be:	e8 d1 0e 00 00       	call   801794 <sys_unlock_cons>
	return cnt;
  8008c3:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8008c6:	c9                   	leave  
  8008c7:	c3                   	ret    

008008c8 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8008c8:	55                   	push   %ebp
  8008c9:	89 e5                	mov    %esp,%ebp
  8008cb:	53                   	push   %ebx
  8008cc:	83 ec 14             	sub    $0x14,%esp
  8008cf:	8b 45 10             	mov    0x10(%ebp),%eax
  8008d2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008d5:	8b 45 14             	mov    0x14(%ebp),%eax
  8008d8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8008db:	8b 45 18             	mov    0x18(%ebp),%eax
  8008de:	ba 00 00 00 00       	mov    $0x0,%edx
  8008e3:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8008e6:	77 55                	ja     80093d <printnum+0x75>
  8008e8:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8008eb:	72 05                	jb     8008f2 <printnum+0x2a>
  8008ed:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8008f0:	77 4b                	ja     80093d <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8008f2:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8008f5:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8008f8:	8b 45 18             	mov    0x18(%ebp),%eax
  8008fb:	ba 00 00 00 00       	mov    $0x0,%edx
  800900:	52                   	push   %edx
  800901:	50                   	push   %eax
  800902:	ff 75 f4             	pushl  -0xc(%ebp)
  800905:	ff 75 f0             	pushl  -0x10(%ebp)
  800908:	e8 ab 17 00 00       	call   8020b8 <__udivdi3>
  80090d:	83 c4 10             	add    $0x10,%esp
  800910:	83 ec 04             	sub    $0x4,%esp
  800913:	ff 75 20             	pushl  0x20(%ebp)
  800916:	53                   	push   %ebx
  800917:	ff 75 18             	pushl  0x18(%ebp)
  80091a:	52                   	push   %edx
  80091b:	50                   	push   %eax
  80091c:	ff 75 0c             	pushl  0xc(%ebp)
  80091f:	ff 75 08             	pushl  0x8(%ebp)
  800922:	e8 a1 ff ff ff       	call   8008c8 <printnum>
  800927:	83 c4 20             	add    $0x20,%esp
  80092a:	eb 1a                	jmp    800946 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80092c:	83 ec 08             	sub    $0x8,%esp
  80092f:	ff 75 0c             	pushl  0xc(%ebp)
  800932:	ff 75 20             	pushl  0x20(%ebp)
  800935:	8b 45 08             	mov    0x8(%ebp),%eax
  800938:	ff d0                	call   *%eax
  80093a:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80093d:	ff 4d 1c             	decl   0x1c(%ebp)
  800940:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800944:	7f e6                	jg     80092c <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800946:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800949:	bb 00 00 00 00       	mov    $0x0,%ebx
  80094e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800951:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800954:	53                   	push   %ebx
  800955:	51                   	push   %ecx
  800956:	52                   	push   %edx
  800957:	50                   	push   %eax
  800958:	e8 6b 18 00 00       	call   8021c8 <__umoddi3>
  80095d:	83 c4 10             	add    $0x10,%esp
  800960:	05 74 2a 80 00       	add    $0x802a74,%eax
  800965:	8a 00                	mov    (%eax),%al
  800967:	0f be c0             	movsbl %al,%eax
  80096a:	83 ec 08             	sub    $0x8,%esp
  80096d:	ff 75 0c             	pushl  0xc(%ebp)
  800970:	50                   	push   %eax
  800971:	8b 45 08             	mov    0x8(%ebp),%eax
  800974:	ff d0                	call   *%eax
  800976:	83 c4 10             	add    $0x10,%esp
}
  800979:	90                   	nop
  80097a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80097d:	c9                   	leave  
  80097e:	c3                   	ret    

0080097f <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80097f:	55                   	push   %ebp
  800980:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800982:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800986:	7e 1c                	jle    8009a4 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800988:	8b 45 08             	mov    0x8(%ebp),%eax
  80098b:	8b 00                	mov    (%eax),%eax
  80098d:	8d 50 08             	lea    0x8(%eax),%edx
  800990:	8b 45 08             	mov    0x8(%ebp),%eax
  800993:	89 10                	mov    %edx,(%eax)
  800995:	8b 45 08             	mov    0x8(%ebp),%eax
  800998:	8b 00                	mov    (%eax),%eax
  80099a:	83 e8 08             	sub    $0x8,%eax
  80099d:	8b 50 04             	mov    0x4(%eax),%edx
  8009a0:	8b 00                	mov    (%eax),%eax
  8009a2:	eb 40                	jmp    8009e4 <getuint+0x65>
	else if (lflag)
  8009a4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8009a8:	74 1e                	je     8009c8 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8009aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ad:	8b 00                	mov    (%eax),%eax
  8009af:	8d 50 04             	lea    0x4(%eax),%edx
  8009b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b5:	89 10                	mov    %edx,(%eax)
  8009b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ba:	8b 00                	mov    (%eax),%eax
  8009bc:	83 e8 04             	sub    $0x4,%eax
  8009bf:	8b 00                	mov    (%eax),%eax
  8009c1:	ba 00 00 00 00       	mov    $0x0,%edx
  8009c6:	eb 1c                	jmp    8009e4 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8009c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8009cb:	8b 00                	mov    (%eax),%eax
  8009cd:	8d 50 04             	lea    0x4(%eax),%edx
  8009d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d3:	89 10                	mov    %edx,(%eax)
  8009d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d8:	8b 00                	mov    (%eax),%eax
  8009da:	83 e8 04             	sub    $0x4,%eax
  8009dd:	8b 00                	mov    (%eax),%eax
  8009df:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8009e4:	5d                   	pop    %ebp
  8009e5:	c3                   	ret    

008009e6 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8009e6:	55                   	push   %ebp
  8009e7:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8009e9:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8009ed:	7e 1c                	jle    800a0b <getint+0x25>
		return va_arg(*ap, long long);
  8009ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f2:	8b 00                	mov    (%eax),%eax
  8009f4:	8d 50 08             	lea    0x8(%eax),%edx
  8009f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8009fa:	89 10                	mov    %edx,(%eax)
  8009fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ff:	8b 00                	mov    (%eax),%eax
  800a01:	83 e8 08             	sub    $0x8,%eax
  800a04:	8b 50 04             	mov    0x4(%eax),%edx
  800a07:	8b 00                	mov    (%eax),%eax
  800a09:	eb 38                	jmp    800a43 <getint+0x5d>
	else if (lflag)
  800a0b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a0f:	74 1a                	je     800a2b <getint+0x45>
		return va_arg(*ap, long);
  800a11:	8b 45 08             	mov    0x8(%ebp),%eax
  800a14:	8b 00                	mov    (%eax),%eax
  800a16:	8d 50 04             	lea    0x4(%eax),%edx
  800a19:	8b 45 08             	mov    0x8(%ebp),%eax
  800a1c:	89 10                	mov    %edx,(%eax)
  800a1e:	8b 45 08             	mov    0x8(%ebp),%eax
  800a21:	8b 00                	mov    (%eax),%eax
  800a23:	83 e8 04             	sub    $0x4,%eax
  800a26:	8b 00                	mov    (%eax),%eax
  800a28:	99                   	cltd   
  800a29:	eb 18                	jmp    800a43 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800a2b:	8b 45 08             	mov    0x8(%ebp),%eax
  800a2e:	8b 00                	mov    (%eax),%eax
  800a30:	8d 50 04             	lea    0x4(%eax),%edx
  800a33:	8b 45 08             	mov    0x8(%ebp),%eax
  800a36:	89 10                	mov    %edx,(%eax)
  800a38:	8b 45 08             	mov    0x8(%ebp),%eax
  800a3b:	8b 00                	mov    (%eax),%eax
  800a3d:	83 e8 04             	sub    $0x4,%eax
  800a40:	8b 00                	mov    (%eax),%eax
  800a42:	99                   	cltd   
}
  800a43:	5d                   	pop    %ebp
  800a44:	c3                   	ret    

00800a45 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800a45:	55                   	push   %ebp
  800a46:	89 e5                	mov    %esp,%ebp
  800a48:	56                   	push   %esi
  800a49:	53                   	push   %ebx
  800a4a:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a4d:	eb 17                	jmp    800a66 <vprintfmt+0x21>
			if (ch == '\0')
  800a4f:	85 db                	test   %ebx,%ebx
  800a51:	0f 84 c1 03 00 00    	je     800e18 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800a57:	83 ec 08             	sub    $0x8,%esp
  800a5a:	ff 75 0c             	pushl  0xc(%ebp)
  800a5d:	53                   	push   %ebx
  800a5e:	8b 45 08             	mov    0x8(%ebp),%eax
  800a61:	ff d0                	call   *%eax
  800a63:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a66:	8b 45 10             	mov    0x10(%ebp),%eax
  800a69:	8d 50 01             	lea    0x1(%eax),%edx
  800a6c:	89 55 10             	mov    %edx,0x10(%ebp)
  800a6f:	8a 00                	mov    (%eax),%al
  800a71:	0f b6 d8             	movzbl %al,%ebx
  800a74:	83 fb 25             	cmp    $0x25,%ebx
  800a77:	75 d6                	jne    800a4f <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800a79:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800a7d:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800a84:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800a8b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800a92:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800a99:	8b 45 10             	mov    0x10(%ebp),%eax
  800a9c:	8d 50 01             	lea    0x1(%eax),%edx
  800a9f:	89 55 10             	mov    %edx,0x10(%ebp)
  800aa2:	8a 00                	mov    (%eax),%al
  800aa4:	0f b6 d8             	movzbl %al,%ebx
  800aa7:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800aaa:	83 f8 5b             	cmp    $0x5b,%eax
  800aad:	0f 87 3d 03 00 00    	ja     800df0 <vprintfmt+0x3ab>
  800ab3:	8b 04 85 98 2a 80 00 	mov    0x802a98(,%eax,4),%eax
  800aba:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800abc:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800ac0:	eb d7                	jmp    800a99 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800ac2:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800ac6:	eb d1                	jmp    800a99 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800ac8:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800acf:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800ad2:	89 d0                	mov    %edx,%eax
  800ad4:	c1 e0 02             	shl    $0x2,%eax
  800ad7:	01 d0                	add    %edx,%eax
  800ad9:	01 c0                	add    %eax,%eax
  800adb:	01 d8                	add    %ebx,%eax
  800add:	83 e8 30             	sub    $0x30,%eax
  800ae0:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800ae3:	8b 45 10             	mov    0x10(%ebp),%eax
  800ae6:	8a 00                	mov    (%eax),%al
  800ae8:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800aeb:	83 fb 2f             	cmp    $0x2f,%ebx
  800aee:	7e 3e                	jle    800b2e <vprintfmt+0xe9>
  800af0:	83 fb 39             	cmp    $0x39,%ebx
  800af3:	7f 39                	jg     800b2e <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800af5:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800af8:	eb d5                	jmp    800acf <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800afa:	8b 45 14             	mov    0x14(%ebp),%eax
  800afd:	83 c0 04             	add    $0x4,%eax
  800b00:	89 45 14             	mov    %eax,0x14(%ebp)
  800b03:	8b 45 14             	mov    0x14(%ebp),%eax
  800b06:	83 e8 04             	sub    $0x4,%eax
  800b09:	8b 00                	mov    (%eax),%eax
  800b0b:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800b0e:	eb 1f                	jmp    800b2f <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800b10:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b14:	79 83                	jns    800a99 <vprintfmt+0x54>
				width = 0;
  800b16:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800b1d:	e9 77 ff ff ff       	jmp    800a99 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800b22:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800b29:	e9 6b ff ff ff       	jmp    800a99 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800b2e:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800b2f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b33:	0f 89 60 ff ff ff    	jns    800a99 <vprintfmt+0x54>
				width = precision, precision = -1;
  800b39:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b3c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800b3f:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800b46:	e9 4e ff ff ff       	jmp    800a99 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800b4b:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800b4e:	e9 46 ff ff ff       	jmp    800a99 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800b53:	8b 45 14             	mov    0x14(%ebp),%eax
  800b56:	83 c0 04             	add    $0x4,%eax
  800b59:	89 45 14             	mov    %eax,0x14(%ebp)
  800b5c:	8b 45 14             	mov    0x14(%ebp),%eax
  800b5f:	83 e8 04             	sub    $0x4,%eax
  800b62:	8b 00                	mov    (%eax),%eax
  800b64:	83 ec 08             	sub    $0x8,%esp
  800b67:	ff 75 0c             	pushl  0xc(%ebp)
  800b6a:	50                   	push   %eax
  800b6b:	8b 45 08             	mov    0x8(%ebp),%eax
  800b6e:	ff d0                	call   *%eax
  800b70:	83 c4 10             	add    $0x10,%esp
			break;
  800b73:	e9 9b 02 00 00       	jmp    800e13 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800b78:	8b 45 14             	mov    0x14(%ebp),%eax
  800b7b:	83 c0 04             	add    $0x4,%eax
  800b7e:	89 45 14             	mov    %eax,0x14(%ebp)
  800b81:	8b 45 14             	mov    0x14(%ebp),%eax
  800b84:	83 e8 04             	sub    $0x4,%eax
  800b87:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800b89:	85 db                	test   %ebx,%ebx
  800b8b:	79 02                	jns    800b8f <vprintfmt+0x14a>
				err = -err;
  800b8d:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800b8f:	83 fb 64             	cmp    $0x64,%ebx
  800b92:	7f 0b                	jg     800b9f <vprintfmt+0x15a>
  800b94:	8b 34 9d e0 28 80 00 	mov    0x8028e0(,%ebx,4),%esi
  800b9b:	85 f6                	test   %esi,%esi
  800b9d:	75 19                	jne    800bb8 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800b9f:	53                   	push   %ebx
  800ba0:	68 85 2a 80 00       	push   $0x802a85
  800ba5:	ff 75 0c             	pushl  0xc(%ebp)
  800ba8:	ff 75 08             	pushl  0x8(%ebp)
  800bab:	e8 70 02 00 00       	call   800e20 <printfmt>
  800bb0:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800bb3:	e9 5b 02 00 00       	jmp    800e13 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800bb8:	56                   	push   %esi
  800bb9:	68 8e 2a 80 00       	push   $0x802a8e
  800bbe:	ff 75 0c             	pushl  0xc(%ebp)
  800bc1:	ff 75 08             	pushl  0x8(%ebp)
  800bc4:	e8 57 02 00 00       	call   800e20 <printfmt>
  800bc9:	83 c4 10             	add    $0x10,%esp
			break;
  800bcc:	e9 42 02 00 00       	jmp    800e13 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800bd1:	8b 45 14             	mov    0x14(%ebp),%eax
  800bd4:	83 c0 04             	add    $0x4,%eax
  800bd7:	89 45 14             	mov    %eax,0x14(%ebp)
  800bda:	8b 45 14             	mov    0x14(%ebp),%eax
  800bdd:	83 e8 04             	sub    $0x4,%eax
  800be0:	8b 30                	mov    (%eax),%esi
  800be2:	85 f6                	test   %esi,%esi
  800be4:	75 05                	jne    800beb <vprintfmt+0x1a6>
				p = "(null)";
  800be6:	be 91 2a 80 00       	mov    $0x802a91,%esi
			if (width > 0 && padc != '-')
  800beb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800bef:	7e 6d                	jle    800c5e <vprintfmt+0x219>
  800bf1:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800bf5:	74 67                	je     800c5e <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800bf7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800bfa:	83 ec 08             	sub    $0x8,%esp
  800bfd:	50                   	push   %eax
  800bfe:	56                   	push   %esi
  800bff:	e8 1e 03 00 00       	call   800f22 <strnlen>
  800c04:	83 c4 10             	add    $0x10,%esp
  800c07:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800c0a:	eb 16                	jmp    800c22 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800c0c:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800c10:	83 ec 08             	sub    $0x8,%esp
  800c13:	ff 75 0c             	pushl  0xc(%ebp)
  800c16:	50                   	push   %eax
  800c17:	8b 45 08             	mov    0x8(%ebp),%eax
  800c1a:	ff d0                	call   *%eax
  800c1c:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800c1f:	ff 4d e4             	decl   -0x1c(%ebp)
  800c22:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c26:	7f e4                	jg     800c0c <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800c28:	eb 34                	jmp    800c5e <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800c2a:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800c2e:	74 1c                	je     800c4c <vprintfmt+0x207>
  800c30:	83 fb 1f             	cmp    $0x1f,%ebx
  800c33:	7e 05                	jle    800c3a <vprintfmt+0x1f5>
  800c35:	83 fb 7e             	cmp    $0x7e,%ebx
  800c38:	7e 12                	jle    800c4c <vprintfmt+0x207>
					putch('?', putdat);
  800c3a:	83 ec 08             	sub    $0x8,%esp
  800c3d:	ff 75 0c             	pushl  0xc(%ebp)
  800c40:	6a 3f                	push   $0x3f
  800c42:	8b 45 08             	mov    0x8(%ebp),%eax
  800c45:	ff d0                	call   *%eax
  800c47:	83 c4 10             	add    $0x10,%esp
  800c4a:	eb 0f                	jmp    800c5b <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800c4c:	83 ec 08             	sub    $0x8,%esp
  800c4f:	ff 75 0c             	pushl  0xc(%ebp)
  800c52:	53                   	push   %ebx
  800c53:	8b 45 08             	mov    0x8(%ebp),%eax
  800c56:	ff d0                	call   *%eax
  800c58:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800c5b:	ff 4d e4             	decl   -0x1c(%ebp)
  800c5e:	89 f0                	mov    %esi,%eax
  800c60:	8d 70 01             	lea    0x1(%eax),%esi
  800c63:	8a 00                	mov    (%eax),%al
  800c65:	0f be d8             	movsbl %al,%ebx
  800c68:	85 db                	test   %ebx,%ebx
  800c6a:	74 24                	je     800c90 <vprintfmt+0x24b>
  800c6c:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c70:	78 b8                	js     800c2a <vprintfmt+0x1e5>
  800c72:	ff 4d e0             	decl   -0x20(%ebp)
  800c75:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c79:	79 af                	jns    800c2a <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c7b:	eb 13                	jmp    800c90 <vprintfmt+0x24b>
				putch(' ', putdat);
  800c7d:	83 ec 08             	sub    $0x8,%esp
  800c80:	ff 75 0c             	pushl  0xc(%ebp)
  800c83:	6a 20                	push   $0x20
  800c85:	8b 45 08             	mov    0x8(%ebp),%eax
  800c88:	ff d0                	call   *%eax
  800c8a:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c8d:	ff 4d e4             	decl   -0x1c(%ebp)
  800c90:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c94:	7f e7                	jg     800c7d <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800c96:	e9 78 01 00 00       	jmp    800e13 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800c9b:	83 ec 08             	sub    $0x8,%esp
  800c9e:	ff 75 e8             	pushl  -0x18(%ebp)
  800ca1:	8d 45 14             	lea    0x14(%ebp),%eax
  800ca4:	50                   	push   %eax
  800ca5:	e8 3c fd ff ff       	call   8009e6 <getint>
  800caa:	83 c4 10             	add    $0x10,%esp
  800cad:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cb0:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800cb3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cb6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cb9:	85 d2                	test   %edx,%edx
  800cbb:	79 23                	jns    800ce0 <vprintfmt+0x29b>
				putch('-', putdat);
  800cbd:	83 ec 08             	sub    $0x8,%esp
  800cc0:	ff 75 0c             	pushl  0xc(%ebp)
  800cc3:	6a 2d                	push   $0x2d
  800cc5:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc8:	ff d0                	call   *%eax
  800cca:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800ccd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cd0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cd3:	f7 d8                	neg    %eax
  800cd5:	83 d2 00             	adc    $0x0,%edx
  800cd8:	f7 da                	neg    %edx
  800cda:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cdd:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800ce0:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ce7:	e9 bc 00 00 00       	jmp    800da8 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800cec:	83 ec 08             	sub    $0x8,%esp
  800cef:	ff 75 e8             	pushl  -0x18(%ebp)
  800cf2:	8d 45 14             	lea    0x14(%ebp),%eax
  800cf5:	50                   	push   %eax
  800cf6:	e8 84 fc ff ff       	call   80097f <getuint>
  800cfb:	83 c4 10             	add    $0x10,%esp
  800cfe:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d01:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800d04:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800d0b:	e9 98 00 00 00       	jmp    800da8 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800d10:	83 ec 08             	sub    $0x8,%esp
  800d13:	ff 75 0c             	pushl  0xc(%ebp)
  800d16:	6a 58                	push   $0x58
  800d18:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1b:	ff d0                	call   *%eax
  800d1d:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800d20:	83 ec 08             	sub    $0x8,%esp
  800d23:	ff 75 0c             	pushl  0xc(%ebp)
  800d26:	6a 58                	push   $0x58
  800d28:	8b 45 08             	mov    0x8(%ebp),%eax
  800d2b:	ff d0                	call   *%eax
  800d2d:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800d30:	83 ec 08             	sub    $0x8,%esp
  800d33:	ff 75 0c             	pushl  0xc(%ebp)
  800d36:	6a 58                	push   $0x58
  800d38:	8b 45 08             	mov    0x8(%ebp),%eax
  800d3b:	ff d0                	call   *%eax
  800d3d:	83 c4 10             	add    $0x10,%esp
			break;
  800d40:	e9 ce 00 00 00       	jmp    800e13 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800d45:	83 ec 08             	sub    $0x8,%esp
  800d48:	ff 75 0c             	pushl  0xc(%ebp)
  800d4b:	6a 30                	push   $0x30
  800d4d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d50:	ff d0                	call   *%eax
  800d52:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800d55:	83 ec 08             	sub    $0x8,%esp
  800d58:	ff 75 0c             	pushl  0xc(%ebp)
  800d5b:	6a 78                	push   $0x78
  800d5d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d60:	ff d0                	call   *%eax
  800d62:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800d65:	8b 45 14             	mov    0x14(%ebp),%eax
  800d68:	83 c0 04             	add    $0x4,%eax
  800d6b:	89 45 14             	mov    %eax,0x14(%ebp)
  800d6e:	8b 45 14             	mov    0x14(%ebp),%eax
  800d71:	83 e8 04             	sub    $0x4,%eax
  800d74:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800d76:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d79:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800d80:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800d87:	eb 1f                	jmp    800da8 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800d89:	83 ec 08             	sub    $0x8,%esp
  800d8c:	ff 75 e8             	pushl  -0x18(%ebp)
  800d8f:	8d 45 14             	lea    0x14(%ebp),%eax
  800d92:	50                   	push   %eax
  800d93:	e8 e7 fb ff ff       	call   80097f <getuint>
  800d98:	83 c4 10             	add    $0x10,%esp
  800d9b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d9e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800da1:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800da8:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800dac:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800daf:	83 ec 04             	sub    $0x4,%esp
  800db2:	52                   	push   %edx
  800db3:	ff 75 e4             	pushl  -0x1c(%ebp)
  800db6:	50                   	push   %eax
  800db7:	ff 75 f4             	pushl  -0xc(%ebp)
  800dba:	ff 75 f0             	pushl  -0x10(%ebp)
  800dbd:	ff 75 0c             	pushl  0xc(%ebp)
  800dc0:	ff 75 08             	pushl  0x8(%ebp)
  800dc3:	e8 00 fb ff ff       	call   8008c8 <printnum>
  800dc8:	83 c4 20             	add    $0x20,%esp
			break;
  800dcb:	eb 46                	jmp    800e13 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800dcd:	83 ec 08             	sub    $0x8,%esp
  800dd0:	ff 75 0c             	pushl  0xc(%ebp)
  800dd3:	53                   	push   %ebx
  800dd4:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd7:	ff d0                	call   *%eax
  800dd9:	83 c4 10             	add    $0x10,%esp
			break;
  800ddc:	eb 35                	jmp    800e13 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800dde:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800de5:	eb 2c                	jmp    800e13 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800de7:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800dee:	eb 23                	jmp    800e13 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800df0:	83 ec 08             	sub    $0x8,%esp
  800df3:	ff 75 0c             	pushl  0xc(%ebp)
  800df6:	6a 25                	push   $0x25
  800df8:	8b 45 08             	mov    0x8(%ebp),%eax
  800dfb:	ff d0                	call   *%eax
  800dfd:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800e00:	ff 4d 10             	decl   0x10(%ebp)
  800e03:	eb 03                	jmp    800e08 <vprintfmt+0x3c3>
  800e05:	ff 4d 10             	decl   0x10(%ebp)
  800e08:	8b 45 10             	mov    0x10(%ebp),%eax
  800e0b:	48                   	dec    %eax
  800e0c:	8a 00                	mov    (%eax),%al
  800e0e:	3c 25                	cmp    $0x25,%al
  800e10:	75 f3                	jne    800e05 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800e12:	90                   	nop
		}
	}
  800e13:	e9 35 fc ff ff       	jmp    800a4d <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800e18:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800e19:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800e1c:	5b                   	pop    %ebx
  800e1d:	5e                   	pop    %esi
  800e1e:	5d                   	pop    %ebp
  800e1f:	c3                   	ret    

00800e20 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800e20:	55                   	push   %ebp
  800e21:	89 e5                	mov    %esp,%ebp
  800e23:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800e26:	8d 45 10             	lea    0x10(%ebp),%eax
  800e29:	83 c0 04             	add    $0x4,%eax
  800e2c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800e2f:	8b 45 10             	mov    0x10(%ebp),%eax
  800e32:	ff 75 f4             	pushl  -0xc(%ebp)
  800e35:	50                   	push   %eax
  800e36:	ff 75 0c             	pushl  0xc(%ebp)
  800e39:	ff 75 08             	pushl  0x8(%ebp)
  800e3c:	e8 04 fc ff ff       	call   800a45 <vprintfmt>
  800e41:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800e44:	90                   	nop
  800e45:	c9                   	leave  
  800e46:	c3                   	ret    

00800e47 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800e47:	55                   	push   %ebp
  800e48:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800e4a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e4d:	8b 40 08             	mov    0x8(%eax),%eax
  800e50:	8d 50 01             	lea    0x1(%eax),%edx
  800e53:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e56:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800e59:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e5c:	8b 10                	mov    (%eax),%edx
  800e5e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e61:	8b 40 04             	mov    0x4(%eax),%eax
  800e64:	39 c2                	cmp    %eax,%edx
  800e66:	73 12                	jae    800e7a <sprintputch+0x33>
		*b->buf++ = ch;
  800e68:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e6b:	8b 00                	mov    (%eax),%eax
  800e6d:	8d 48 01             	lea    0x1(%eax),%ecx
  800e70:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e73:	89 0a                	mov    %ecx,(%edx)
  800e75:	8b 55 08             	mov    0x8(%ebp),%edx
  800e78:	88 10                	mov    %dl,(%eax)
}
  800e7a:	90                   	nop
  800e7b:	5d                   	pop    %ebp
  800e7c:	c3                   	ret    

00800e7d <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800e7d:	55                   	push   %ebp
  800e7e:	89 e5                	mov    %esp,%ebp
  800e80:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800e83:	8b 45 08             	mov    0x8(%ebp),%eax
  800e86:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800e89:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e8c:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e8f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e92:	01 d0                	add    %edx,%eax
  800e94:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e97:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800e9e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800ea2:	74 06                	je     800eaa <vsnprintf+0x2d>
  800ea4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ea8:	7f 07                	jg     800eb1 <vsnprintf+0x34>
		return -E_INVAL;
  800eaa:	b8 03 00 00 00       	mov    $0x3,%eax
  800eaf:	eb 20                	jmp    800ed1 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800eb1:	ff 75 14             	pushl  0x14(%ebp)
  800eb4:	ff 75 10             	pushl  0x10(%ebp)
  800eb7:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800eba:	50                   	push   %eax
  800ebb:	68 47 0e 80 00       	push   $0x800e47
  800ec0:	e8 80 fb ff ff       	call   800a45 <vprintfmt>
  800ec5:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800ec8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800ecb:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800ece:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800ed1:	c9                   	leave  
  800ed2:	c3                   	ret    

00800ed3 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800ed3:	55                   	push   %ebp
  800ed4:	89 e5                	mov    %esp,%ebp
  800ed6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800ed9:	8d 45 10             	lea    0x10(%ebp),%eax
  800edc:	83 c0 04             	add    $0x4,%eax
  800edf:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800ee2:	8b 45 10             	mov    0x10(%ebp),%eax
  800ee5:	ff 75 f4             	pushl  -0xc(%ebp)
  800ee8:	50                   	push   %eax
  800ee9:	ff 75 0c             	pushl  0xc(%ebp)
  800eec:	ff 75 08             	pushl  0x8(%ebp)
  800eef:	e8 89 ff ff ff       	call   800e7d <vsnprintf>
  800ef4:	83 c4 10             	add    $0x10,%esp
  800ef7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800efa:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800efd:	c9                   	leave  
  800efe:	c3                   	ret    

00800eff <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800eff:	55                   	push   %ebp
  800f00:	89 e5                	mov    %esp,%ebp
  800f02:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800f05:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f0c:	eb 06                	jmp    800f14 <strlen+0x15>
		n++;
  800f0e:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800f11:	ff 45 08             	incl   0x8(%ebp)
  800f14:	8b 45 08             	mov    0x8(%ebp),%eax
  800f17:	8a 00                	mov    (%eax),%al
  800f19:	84 c0                	test   %al,%al
  800f1b:	75 f1                	jne    800f0e <strlen+0xf>
		n++;
	return n;
  800f1d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f20:	c9                   	leave  
  800f21:	c3                   	ret    

00800f22 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800f22:	55                   	push   %ebp
  800f23:	89 e5                	mov    %esp,%ebp
  800f25:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800f28:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f2f:	eb 09                	jmp    800f3a <strnlen+0x18>
		n++;
  800f31:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800f34:	ff 45 08             	incl   0x8(%ebp)
  800f37:	ff 4d 0c             	decl   0xc(%ebp)
  800f3a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f3e:	74 09                	je     800f49 <strnlen+0x27>
  800f40:	8b 45 08             	mov    0x8(%ebp),%eax
  800f43:	8a 00                	mov    (%eax),%al
  800f45:	84 c0                	test   %al,%al
  800f47:	75 e8                	jne    800f31 <strnlen+0xf>
		n++;
	return n;
  800f49:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f4c:	c9                   	leave  
  800f4d:	c3                   	ret    

00800f4e <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800f4e:	55                   	push   %ebp
  800f4f:	89 e5                	mov    %esp,%ebp
  800f51:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800f54:	8b 45 08             	mov    0x8(%ebp),%eax
  800f57:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800f5a:	90                   	nop
  800f5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f5e:	8d 50 01             	lea    0x1(%eax),%edx
  800f61:	89 55 08             	mov    %edx,0x8(%ebp)
  800f64:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f67:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f6a:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f6d:	8a 12                	mov    (%edx),%dl
  800f6f:	88 10                	mov    %dl,(%eax)
  800f71:	8a 00                	mov    (%eax),%al
  800f73:	84 c0                	test   %al,%al
  800f75:	75 e4                	jne    800f5b <strcpy+0xd>
		/* do nothing */;
	return ret;
  800f77:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f7a:	c9                   	leave  
  800f7b:	c3                   	ret    

00800f7c <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800f7c:	55                   	push   %ebp
  800f7d:	89 e5                	mov    %esp,%ebp
  800f7f:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800f82:	8b 45 08             	mov    0x8(%ebp),%eax
  800f85:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800f88:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f8f:	eb 1f                	jmp    800fb0 <strncpy+0x34>
		*dst++ = *src;
  800f91:	8b 45 08             	mov    0x8(%ebp),%eax
  800f94:	8d 50 01             	lea    0x1(%eax),%edx
  800f97:	89 55 08             	mov    %edx,0x8(%ebp)
  800f9a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f9d:	8a 12                	mov    (%edx),%dl
  800f9f:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800fa1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fa4:	8a 00                	mov    (%eax),%al
  800fa6:	84 c0                	test   %al,%al
  800fa8:	74 03                	je     800fad <strncpy+0x31>
			src++;
  800faa:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800fad:	ff 45 fc             	incl   -0x4(%ebp)
  800fb0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fb3:	3b 45 10             	cmp    0x10(%ebp),%eax
  800fb6:	72 d9                	jb     800f91 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800fb8:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800fbb:	c9                   	leave  
  800fbc:	c3                   	ret    

00800fbd <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800fbd:	55                   	push   %ebp
  800fbe:	89 e5                	mov    %esp,%ebp
  800fc0:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800fc3:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800fc9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fcd:	74 30                	je     800fff <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800fcf:	eb 16                	jmp    800fe7 <strlcpy+0x2a>
			*dst++ = *src++;
  800fd1:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd4:	8d 50 01             	lea    0x1(%eax),%edx
  800fd7:	89 55 08             	mov    %edx,0x8(%ebp)
  800fda:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fdd:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fe0:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800fe3:	8a 12                	mov    (%edx),%dl
  800fe5:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800fe7:	ff 4d 10             	decl   0x10(%ebp)
  800fea:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fee:	74 09                	je     800ff9 <strlcpy+0x3c>
  800ff0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ff3:	8a 00                	mov    (%eax),%al
  800ff5:	84 c0                	test   %al,%al
  800ff7:	75 d8                	jne    800fd1 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800ff9:	8b 45 08             	mov    0x8(%ebp),%eax
  800ffc:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800fff:	8b 55 08             	mov    0x8(%ebp),%edx
  801002:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801005:	29 c2                	sub    %eax,%edx
  801007:	89 d0                	mov    %edx,%eax
}
  801009:	c9                   	leave  
  80100a:	c3                   	ret    

0080100b <strcmp>:

int
strcmp(const char *p, const char *q)
{
  80100b:	55                   	push   %ebp
  80100c:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80100e:	eb 06                	jmp    801016 <strcmp+0xb>
		p++, q++;
  801010:	ff 45 08             	incl   0x8(%ebp)
  801013:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801016:	8b 45 08             	mov    0x8(%ebp),%eax
  801019:	8a 00                	mov    (%eax),%al
  80101b:	84 c0                	test   %al,%al
  80101d:	74 0e                	je     80102d <strcmp+0x22>
  80101f:	8b 45 08             	mov    0x8(%ebp),%eax
  801022:	8a 10                	mov    (%eax),%dl
  801024:	8b 45 0c             	mov    0xc(%ebp),%eax
  801027:	8a 00                	mov    (%eax),%al
  801029:	38 c2                	cmp    %al,%dl
  80102b:	74 e3                	je     801010 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80102d:	8b 45 08             	mov    0x8(%ebp),%eax
  801030:	8a 00                	mov    (%eax),%al
  801032:	0f b6 d0             	movzbl %al,%edx
  801035:	8b 45 0c             	mov    0xc(%ebp),%eax
  801038:	8a 00                	mov    (%eax),%al
  80103a:	0f b6 c0             	movzbl %al,%eax
  80103d:	29 c2                	sub    %eax,%edx
  80103f:	89 d0                	mov    %edx,%eax
}
  801041:	5d                   	pop    %ebp
  801042:	c3                   	ret    

00801043 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801043:	55                   	push   %ebp
  801044:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801046:	eb 09                	jmp    801051 <strncmp+0xe>
		n--, p++, q++;
  801048:	ff 4d 10             	decl   0x10(%ebp)
  80104b:	ff 45 08             	incl   0x8(%ebp)
  80104e:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801051:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801055:	74 17                	je     80106e <strncmp+0x2b>
  801057:	8b 45 08             	mov    0x8(%ebp),%eax
  80105a:	8a 00                	mov    (%eax),%al
  80105c:	84 c0                	test   %al,%al
  80105e:	74 0e                	je     80106e <strncmp+0x2b>
  801060:	8b 45 08             	mov    0x8(%ebp),%eax
  801063:	8a 10                	mov    (%eax),%dl
  801065:	8b 45 0c             	mov    0xc(%ebp),%eax
  801068:	8a 00                	mov    (%eax),%al
  80106a:	38 c2                	cmp    %al,%dl
  80106c:	74 da                	je     801048 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  80106e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801072:	75 07                	jne    80107b <strncmp+0x38>
		return 0;
  801074:	b8 00 00 00 00       	mov    $0x0,%eax
  801079:	eb 14                	jmp    80108f <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  80107b:	8b 45 08             	mov    0x8(%ebp),%eax
  80107e:	8a 00                	mov    (%eax),%al
  801080:	0f b6 d0             	movzbl %al,%edx
  801083:	8b 45 0c             	mov    0xc(%ebp),%eax
  801086:	8a 00                	mov    (%eax),%al
  801088:	0f b6 c0             	movzbl %al,%eax
  80108b:	29 c2                	sub    %eax,%edx
  80108d:	89 d0                	mov    %edx,%eax
}
  80108f:	5d                   	pop    %ebp
  801090:	c3                   	ret    

00801091 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801091:	55                   	push   %ebp
  801092:	89 e5                	mov    %esp,%ebp
  801094:	83 ec 04             	sub    $0x4,%esp
  801097:	8b 45 0c             	mov    0xc(%ebp),%eax
  80109a:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80109d:	eb 12                	jmp    8010b1 <strchr+0x20>
		if (*s == c)
  80109f:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a2:	8a 00                	mov    (%eax),%al
  8010a4:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8010a7:	75 05                	jne    8010ae <strchr+0x1d>
			return (char *) s;
  8010a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ac:	eb 11                	jmp    8010bf <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8010ae:	ff 45 08             	incl   0x8(%ebp)
  8010b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b4:	8a 00                	mov    (%eax),%al
  8010b6:	84 c0                	test   %al,%al
  8010b8:	75 e5                	jne    80109f <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8010ba:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8010bf:	c9                   	leave  
  8010c0:	c3                   	ret    

008010c1 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8010c1:	55                   	push   %ebp
  8010c2:	89 e5                	mov    %esp,%ebp
  8010c4:	83 ec 04             	sub    $0x4,%esp
  8010c7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ca:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8010cd:	eb 0d                	jmp    8010dc <strfind+0x1b>
		if (*s == c)
  8010cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8010d2:	8a 00                	mov    (%eax),%al
  8010d4:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8010d7:	74 0e                	je     8010e7 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8010d9:	ff 45 08             	incl   0x8(%ebp)
  8010dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8010df:	8a 00                	mov    (%eax),%al
  8010e1:	84 c0                	test   %al,%al
  8010e3:	75 ea                	jne    8010cf <strfind+0xe>
  8010e5:	eb 01                	jmp    8010e8 <strfind+0x27>
		if (*s == c)
			break;
  8010e7:	90                   	nop
	return (char *) s;
  8010e8:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010eb:	c9                   	leave  
  8010ec:	c3                   	ret    

008010ed <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8010ed:	55                   	push   %ebp
  8010ee:	89 e5                	mov    %esp,%ebp
  8010f0:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8010f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8010f9:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010fd:	76 63                	jbe    801162 <memset+0x75>
		uint64 data_block = c;
  8010ff:	8b 45 0c             	mov    0xc(%ebp),%eax
  801102:	99                   	cltd   
  801103:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801106:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801109:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80110c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80110f:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801113:	c1 e0 08             	shl    $0x8,%eax
  801116:	09 45 f0             	or     %eax,-0x10(%ebp)
  801119:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80111c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80111f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801122:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801126:	c1 e0 10             	shl    $0x10,%eax
  801129:	09 45 f0             	or     %eax,-0x10(%ebp)
  80112c:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80112f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801132:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801135:	89 c2                	mov    %eax,%edx
  801137:	b8 00 00 00 00       	mov    $0x0,%eax
  80113c:	09 45 f0             	or     %eax,-0x10(%ebp)
  80113f:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801142:	eb 18                	jmp    80115c <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801144:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801147:	8d 41 08             	lea    0x8(%ecx),%eax
  80114a:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80114d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801150:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801153:	89 01                	mov    %eax,(%ecx)
  801155:	89 51 04             	mov    %edx,0x4(%ecx)
  801158:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80115c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801160:	77 e2                	ja     801144 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801162:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801166:	74 23                	je     80118b <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801168:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80116b:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80116e:	eb 0e                	jmp    80117e <memset+0x91>
			*p8++ = (uint8)c;
  801170:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801173:	8d 50 01             	lea    0x1(%eax),%edx
  801176:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801179:	8b 55 0c             	mov    0xc(%ebp),%edx
  80117c:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80117e:	8b 45 10             	mov    0x10(%ebp),%eax
  801181:	8d 50 ff             	lea    -0x1(%eax),%edx
  801184:	89 55 10             	mov    %edx,0x10(%ebp)
  801187:	85 c0                	test   %eax,%eax
  801189:	75 e5                	jne    801170 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80118b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80118e:	c9                   	leave  
  80118f:	c3                   	ret    

00801190 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801190:	55                   	push   %ebp
  801191:	89 e5                	mov    %esp,%ebp
  801193:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801196:	8b 45 0c             	mov    0xc(%ebp),%eax
  801199:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80119c:	8b 45 08             	mov    0x8(%ebp),%eax
  80119f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8011a2:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8011a6:	76 24                	jbe    8011cc <memcpy+0x3c>
		while(n >= 8){
  8011a8:	eb 1c                	jmp    8011c6 <memcpy+0x36>
			*d64 = *s64;
  8011aa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011ad:	8b 50 04             	mov    0x4(%eax),%edx
  8011b0:	8b 00                	mov    (%eax),%eax
  8011b2:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8011b5:	89 01                	mov    %eax,(%ecx)
  8011b7:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8011ba:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8011be:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8011c2:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8011c6:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8011ca:	77 de                	ja     8011aa <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8011cc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011d0:	74 31                	je     801203 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8011d2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011d5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8011d8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011db:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8011de:	eb 16                	jmp    8011f6 <memcpy+0x66>
			*d8++ = *s8++;
  8011e0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011e3:	8d 50 01             	lea    0x1(%eax),%edx
  8011e6:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8011e9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011ec:	8d 4a 01             	lea    0x1(%edx),%ecx
  8011ef:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8011f2:	8a 12                	mov    (%edx),%dl
  8011f4:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8011f6:	8b 45 10             	mov    0x10(%ebp),%eax
  8011f9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011fc:	89 55 10             	mov    %edx,0x10(%ebp)
  8011ff:	85 c0                	test   %eax,%eax
  801201:	75 dd                	jne    8011e0 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801203:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801206:	c9                   	leave  
  801207:	c3                   	ret    

00801208 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801208:	55                   	push   %ebp
  801209:	89 e5                	mov    %esp,%ebp
  80120b:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80120e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801211:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801214:	8b 45 08             	mov    0x8(%ebp),%eax
  801217:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80121a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80121d:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801220:	73 50                	jae    801272 <memmove+0x6a>
  801222:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801225:	8b 45 10             	mov    0x10(%ebp),%eax
  801228:	01 d0                	add    %edx,%eax
  80122a:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80122d:	76 43                	jbe    801272 <memmove+0x6a>
		s += n;
  80122f:	8b 45 10             	mov    0x10(%ebp),%eax
  801232:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801235:	8b 45 10             	mov    0x10(%ebp),%eax
  801238:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80123b:	eb 10                	jmp    80124d <memmove+0x45>
			*--d = *--s;
  80123d:	ff 4d f8             	decl   -0x8(%ebp)
  801240:	ff 4d fc             	decl   -0x4(%ebp)
  801243:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801246:	8a 10                	mov    (%eax),%dl
  801248:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80124b:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80124d:	8b 45 10             	mov    0x10(%ebp),%eax
  801250:	8d 50 ff             	lea    -0x1(%eax),%edx
  801253:	89 55 10             	mov    %edx,0x10(%ebp)
  801256:	85 c0                	test   %eax,%eax
  801258:	75 e3                	jne    80123d <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80125a:	eb 23                	jmp    80127f <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80125c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80125f:	8d 50 01             	lea    0x1(%eax),%edx
  801262:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801265:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801268:	8d 4a 01             	lea    0x1(%edx),%ecx
  80126b:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80126e:	8a 12                	mov    (%edx),%dl
  801270:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801272:	8b 45 10             	mov    0x10(%ebp),%eax
  801275:	8d 50 ff             	lea    -0x1(%eax),%edx
  801278:	89 55 10             	mov    %edx,0x10(%ebp)
  80127b:	85 c0                	test   %eax,%eax
  80127d:	75 dd                	jne    80125c <memmove+0x54>
			*d++ = *s++;

	return dst;
  80127f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801282:	c9                   	leave  
  801283:	c3                   	ret    

00801284 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801284:	55                   	push   %ebp
  801285:	89 e5                	mov    %esp,%ebp
  801287:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80128a:	8b 45 08             	mov    0x8(%ebp),%eax
  80128d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801290:	8b 45 0c             	mov    0xc(%ebp),%eax
  801293:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801296:	eb 2a                	jmp    8012c2 <memcmp+0x3e>
		if (*s1 != *s2)
  801298:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80129b:	8a 10                	mov    (%eax),%dl
  80129d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012a0:	8a 00                	mov    (%eax),%al
  8012a2:	38 c2                	cmp    %al,%dl
  8012a4:	74 16                	je     8012bc <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8012a6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012a9:	8a 00                	mov    (%eax),%al
  8012ab:	0f b6 d0             	movzbl %al,%edx
  8012ae:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012b1:	8a 00                	mov    (%eax),%al
  8012b3:	0f b6 c0             	movzbl %al,%eax
  8012b6:	29 c2                	sub    %eax,%edx
  8012b8:	89 d0                	mov    %edx,%eax
  8012ba:	eb 18                	jmp    8012d4 <memcmp+0x50>
		s1++, s2++;
  8012bc:	ff 45 fc             	incl   -0x4(%ebp)
  8012bf:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8012c2:	8b 45 10             	mov    0x10(%ebp),%eax
  8012c5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012c8:	89 55 10             	mov    %edx,0x10(%ebp)
  8012cb:	85 c0                	test   %eax,%eax
  8012cd:	75 c9                	jne    801298 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8012cf:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8012d4:	c9                   	leave  
  8012d5:	c3                   	ret    

008012d6 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8012d6:	55                   	push   %ebp
  8012d7:	89 e5                	mov    %esp,%ebp
  8012d9:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8012dc:	8b 55 08             	mov    0x8(%ebp),%edx
  8012df:	8b 45 10             	mov    0x10(%ebp),%eax
  8012e2:	01 d0                	add    %edx,%eax
  8012e4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8012e7:	eb 15                	jmp    8012fe <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8012e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ec:	8a 00                	mov    (%eax),%al
  8012ee:	0f b6 d0             	movzbl %al,%edx
  8012f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012f4:	0f b6 c0             	movzbl %al,%eax
  8012f7:	39 c2                	cmp    %eax,%edx
  8012f9:	74 0d                	je     801308 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8012fb:	ff 45 08             	incl   0x8(%ebp)
  8012fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801301:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801304:	72 e3                	jb     8012e9 <memfind+0x13>
  801306:	eb 01                	jmp    801309 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801308:	90                   	nop
	return (void *) s;
  801309:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80130c:	c9                   	leave  
  80130d:	c3                   	ret    

0080130e <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80130e:	55                   	push   %ebp
  80130f:	89 e5                	mov    %esp,%ebp
  801311:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801314:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80131b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801322:	eb 03                	jmp    801327 <strtol+0x19>
		s++;
  801324:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801327:	8b 45 08             	mov    0x8(%ebp),%eax
  80132a:	8a 00                	mov    (%eax),%al
  80132c:	3c 20                	cmp    $0x20,%al
  80132e:	74 f4                	je     801324 <strtol+0x16>
  801330:	8b 45 08             	mov    0x8(%ebp),%eax
  801333:	8a 00                	mov    (%eax),%al
  801335:	3c 09                	cmp    $0x9,%al
  801337:	74 eb                	je     801324 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801339:	8b 45 08             	mov    0x8(%ebp),%eax
  80133c:	8a 00                	mov    (%eax),%al
  80133e:	3c 2b                	cmp    $0x2b,%al
  801340:	75 05                	jne    801347 <strtol+0x39>
		s++;
  801342:	ff 45 08             	incl   0x8(%ebp)
  801345:	eb 13                	jmp    80135a <strtol+0x4c>
	else if (*s == '-')
  801347:	8b 45 08             	mov    0x8(%ebp),%eax
  80134a:	8a 00                	mov    (%eax),%al
  80134c:	3c 2d                	cmp    $0x2d,%al
  80134e:	75 0a                	jne    80135a <strtol+0x4c>
		s++, neg = 1;
  801350:	ff 45 08             	incl   0x8(%ebp)
  801353:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80135a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80135e:	74 06                	je     801366 <strtol+0x58>
  801360:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801364:	75 20                	jne    801386 <strtol+0x78>
  801366:	8b 45 08             	mov    0x8(%ebp),%eax
  801369:	8a 00                	mov    (%eax),%al
  80136b:	3c 30                	cmp    $0x30,%al
  80136d:	75 17                	jne    801386 <strtol+0x78>
  80136f:	8b 45 08             	mov    0x8(%ebp),%eax
  801372:	40                   	inc    %eax
  801373:	8a 00                	mov    (%eax),%al
  801375:	3c 78                	cmp    $0x78,%al
  801377:	75 0d                	jne    801386 <strtol+0x78>
		s += 2, base = 16;
  801379:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80137d:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801384:	eb 28                	jmp    8013ae <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801386:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80138a:	75 15                	jne    8013a1 <strtol+0x93>
  80138c:	8b 45 08             	mov    0x8(%ebp),%eax
  80138f:	8a 00                	mov    (%eax),%al
  801391:	3c 30                	cmp    $0x30,%al
  801393:	75 0c                	jne    8013a1 <strtol+0x93>
		s++, base = 8;
  801395:	ff 45 08             	incl   0x8(%ebp)
  801398:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80139f:	eb 0d                	jmp    8013ae <strtol+0xa0>
	else if (base == 0)
  8013a1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8013a5:	75 07                	jne    8013ae <strtol+0xa0>
		base = 10;
  8013a7:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8013ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b1:	8a 00                	mov    (%eax),%al
  8013b3:	3c 2f                	cmp    $0x2f,%al
  8013b5:	7e 19                	jle    8013d0 <strtol+0xc2>
  8013b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ba:	8a 00                	mov    (%eax),%al
  8013bc:	3c 39                	cmp    $0x39,%al
  8013be:	7f 10                	jg     8013d0 <strtol+0xc2>
			dig = *s - '0';
  8013c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c3:	8a 00                	mov    (%eax),%al
  8013c5:	0f be c0             	movsbl %al,%eax
  8013c8:	83 e8 30             	sub    $0x30,%eax
  8013cb:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8013ce:	eb 42                	jmp    801412 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8013d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d3:	8a 00                	mov    (%eax),%al
  8013d5:	3c 60                	cmp    $0x60,%al
  8013d7:	7e 19                	jle    8013f2 <strtol+0xe4>
  8013d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8013dc:	8a 00                	mov    (%eax),%al
  8013de:	3c 7a                	cmp    $0x7a,%al
  8013e0:	7f 10                	jg     8013f2 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8013e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e5:	8a 00                	mov    (%eax),%al
  8013e7:	0f be c0             	movsbl %al,%eax
  8013ea:	83 e8 57             	sub    $0x57,%eax
  8013ed:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8013f0:	eb 20                	jmp    801412 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8013f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f5:	8a 00                	mov    (%eax),%al
  8013f7:	3c 40                	cmp    $0x40,%al
  8013f9:	7e 39                	jle    801434 <strtol+0x126>
  8013fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8013fe:	8a 00                	mov    (%eax),%al
  801400:	3c 5a                	cmp    $0x5a,%al
  801402:	7f 30                	jg     801434 <strtol+0x126>
			dig = *s - 'A' + 10;
  801404:	8b 45 08             	mov    0x8(%ebp),%eax
  801407:	8a 00                	mov    (%eax),%al
  801409:	0f be c0             	movsbl %al,%eax
  80140c:	83 e8 37             	sub    $0x37,%eax
  80140f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801412:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801415:	3b 45 10             	cmp    0x10(%ebp),%eax
  801418:	7d 19                	jge    801433 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80141a:	ff 45 08             	incl   0x8(%ebp)
  80141d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801420:	0f af 45 10          	imul   0x10(%ebp),%eax
  801424:	89 c2                	mov    %eax,%edx
  801426:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801429:	01 d0                	add    %edx,%eax
  80142b:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80142e:	e9 7b ff ff ff       	jmp    8013ae <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801433:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801434:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801438:	74 08                	je     801442 <strtol+0x134>
		*endptr = (char *) s;
  80143a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80143d:	8b 55 08             	mov    0x8(%ebp),%edx
  801440:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801442:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801446:	74 07                	je     80144f <strtol+0x141>
  801448:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80144b:	f7 d8                	neg    %eax
  80144d:	eb 03                	jmp    801452 <strtol+0x144>
  80144f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801452:	c9                   	leave  
  801453:	c3                   	ret    

00801454 <ltostr>:

void
ltostr(long value, char *str)
{
  801454:	55                   	push   %ebp
  801455:	89 e5                	mov    %esp,%ebp
  801457:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80145a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801461:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801468:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80146c:	79 13                	jns    801481 <ltostr+0x2d>
	{
		neg = 1;
  80146e:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801475:	8b 45 0c             	mov    0xc(%ebp),%eax
  801478:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80147b:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80147e:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801481:	8b 45 08             	mov    0x8(%ebp),%eax
  801484:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801489:	99                   	cltd   
  80148a:	f7 f9                	idiv   %ecx
  80148c:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80148f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801492:	8d 50 01             	lea    0x1(%eax),%edx
  801495:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801498:	89 c2                	mov    %eax,%edx
  80149a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80149d:	01 d0                	add    %edx,%eax
  80149f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8014a2:	83 c2 30             	add    $0x30,%edx
  8014a5:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8014a7:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8014aa:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8014af:	f7 e9                	imul   %ecx
  8014b1:	c1 fa 02             	sar    $0x2,%edx
  8014b4:	89 c8                	mov    %ecx,%eax
  8014b6:	c1 f8 1f             	sar    $0x1f,%eax
  8014b9:	29 c2                	sub    %eax,%edx
  8014bb:	89 d0                	mov    %edx,%eax
  8014bd:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8014c0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8014c4:	75 bb                	jne    801481 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8014c6:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8014cd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014d0:	48                   	dec    %eax
  8014d1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8014d4:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8014d8:	74 3d                	je     801517 <ltostr+0xc3>
		start = 1 ;
  8014da:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8014e1:	eb 34                	jmp    801517 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8014e3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014e6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014e9:	01 d0                	add    %edx,%eax
  8014eb:	8a 00                	mov    (%eax),%al
  8014ed:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8014f0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014f3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014f6:	01 c2                	add    %eax,%edx
  8014f8:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8014fb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014fe:	01 c8                	add    %ecx,%eax
  801500:	8a 00                	mov    (%eax),%al
  801502:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801504:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801507:	8b 45 0c             	mov    0xc(%ebp),%eax
  80150a:	01 c2                	add    %eax,%edx
  80150c:	8a 45 eb             	mov    -0x15(%ebp),%al
  80150f:	88 02                	mov    %al,(%edx)
		start++ ;
  801511:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801514:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801517:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80151a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80151d:	7c c4                	jl     8014e3 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80151f:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801522:	8b 45 0c             	mov    0xc(%ebp),%eax
  801525:	01 d0                	add    %edx,%eax
  801527:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80152a:	90                   	nop
  80152b:	c9                   	leave  
  80152c:	c3                   	ret    

0080152d <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80152d:	55                   	push   %ebp
  80152e:	89 e5                	mov    %esp,%ebp
  801530:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801533:	ff 75 08             	pushl  0x8(%ebp)
  801536:	e8 c4 f9 ff ff       	call   800eff <strlen>
  80153b:	83 c4 04             	add    $0x4,%esp
  80153e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801541:	ff 75 0c             	pushl  0xc(%ebp)
  801544:	e8 b6 f9 ff ff       	call   800eff <strlen>
  801549:	83 c4 04             	add    $0x4,%esp
  80154c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80154f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801556:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80155d:	eb 17                	jmp    801576 <strcconcat+0x49>
		final[s] = str1[s] ;
  80155f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801562:	8b 45 10             	mov    0x10(%ebp),%eax
  801565:	01 c2                	add    %eax,%edx
  801567:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80156a:	8b 45 08             	mov    0x8(%ebp),%eax
  80156d:	01 c8                	add    %ecx,%eax
  80156f:	8a 00                	mov    (%eax),%al
  801571:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801573:	ff 45 fc             	incl   -0x4(%ebp)
  801576:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801579:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80157c:	7c e1                	jl     80155f <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80157e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801585:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80158c:	eb 1f                	jmp    8015ad <strcconcat+0x80>
		final[s++] = str2[i] ;
  80158e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801591:	8d 50 01             	lea    0x1(%eax),%edx
  801594:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801597:	89 c2                	mov    %eax,%edx
  801599:	8b 45 10             	mov    0x10(%ebp),%eax
  80159c:	01 c2                	add    %eax,%edx
  80159e:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8015a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015a4:	01 c8                	add    %ecx,%eax
  8015a6:	8a 00                	mov    (%eax),%al
  8015a8:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8015aa:	ff 45 f8             	incl   -0x8(%ebp)
  8015ad:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015b0:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8015b3:	7c d9                	jl     80158e <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8015b5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015b8:	8b 45 10             	mov    0x10(%ebp),%eax
  8015bb:	01 d0                	add    %edx,%eax
  8015bd:	c6 00 00             	movb   $0x0,(%eax)
}
  8015c0:	90                   	nop
  8015c1:	c9                   	leave  
  8015c2:	c3                   	ret    

008015c3 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8015c3:	55                   	push   %ebp
  8015c4:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8015c6:	8b 45 14             	mov    0x14(%ebp),%eax
  8015c9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8015cf:	8b 45 14             	mov    0x14(%ebp),%eax
  8015d2:	8b 00                	mov    (%eax),%eax
  8015d4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015db:	8b 45 10             	mov    0x10(%ebp),%eax
  8015de:	01 d0                	add    %edx,%eax
  8015e0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8015e6:	eb 0c                	jmp    8015f4 <strsplit+0x31>
			*string++ = 0;
  8015e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8015eb:	8d 50 01             	lea    0x1(%eax),%edx
  8015ee:	89 55 08             	mov    %edx,0x8(%ebp)
  8015f1:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8015f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f7:	8a 00                	mov    (%eax),%al
  8015f9:	84 c0                	test   %al,%al
  8015fb:	74 18                	je     801615 <strsplit+0x52>
  8015fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801600:	8a 00                	mov    (%eax),%al
  801602:	0f be c0             	movsbl %al,%eax
  801605:	50                   	push   %eax
  801606:	ff 75 0c             	pushl  0xc(%ebp)
  801609:	e8 83 fa ff ff       	call   801091 <strchr>
  80160e:	83 c4 08             	add    $0x8,%esp
  801611:	85 c0                	test   %eax,%eax
  801613:	75 d3                	jne    8015e8 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801615:	8b 45 08             	mov    0x8(%ebp),%eax
  801618:	8a 00                	mov    (%eax),%al
  80161a:	84 c0                	test   %al,%al
  80161c:	74 5a                	je     801678 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80161e:	8b 45 14             	mov    0x14(%ebp),%eax
  801621:	8b 00                	mov    (%eax),%eax
  801623:	83 f8 0f             	cmp    $0xf,%eax
  801626:	75 07                	jne    80162f <strsplit+0x6c>
		{
			return 0;
  801628:	b8 00 00 00 00       	mov    $0x0,%eax
  80162d:	eb 66                	jmp    801695 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80162f:	8b 45 14             	mov    0x14(%ebp),%eax
  801632:	8b 00                	mov    (%eax),%eax
  801634:	8d 48 01             	lea    0x1(%eax),%ecx
  801637:	8b 55 14             	mov    0x14(%ebp),%edx
  80163a:	89 0a                	mov    %ecx,(%edx)
  80163c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801643:	8b 45 10             	mov    0x10(%ebp),%eax
  801646:	01 c2                	add    %eax,%edx
  801648:	8b 45 08             	mov    0x8(%ebp),%eax
  80164b:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80164d:	eb 03                	jmp    801652 <strsplit+0x8f>
			string++;
  80164f:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801652:	8b 45 08             	mov    0x8(%ebp),%eax
  801655:	8a 00                	mov    (%eax),%al
  801657:	84 c0                	test   %al,%al
  801659:	74 8b                	je     8015e6 <strsplit+0x23>
  80165b:	8b 45 08             	mov    0x8(%ebp),%eax
  80165e:	8a 00                	mov    (%eax),%al
  801660:	0f be c0             	movsbl %al,%eax
  801663:	50                   	push   %eax
  801664:	ff 75 0c             	pushl  0xc(%ebp)
  801667:	e8 25 fa ff ff       	call   801091 <strchr>
  80166c:	83 c4 08             	add    $0x8,%esp
  80166f:	85 c0                	test   %eax,%eax
  801671:	74 dc                	je     80164f <strsplit+0x8c>
			string++;
	}
  801673:	e9 6e ff ff ff       	jmp    8015e6 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801678:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801679:	8b 45 14             	mov    0x14(%ebp),%eax
  80167c:	8b 00                	mov    (%eax),%eax
  80167e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801685:	8b 45 10             	mov    0x10(%ebp),%eax
  801688:	01 d0                	add    %edx,%eax
  80168a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801690:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801695:	c9                   	leave  
  801696:	c3                   	ret    

00801697 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801697:	55                   	push   %ebp
  801698:	89 e5                	mov    %esp,%ebp
  80169a:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80169d:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a0:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8016a3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8016aa:	eb 4a                	jmp    8016f6 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8016ac:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016af:	8b 45 08             	mov    0x8(%ebp),%eax
  8016b2:	01 c2                	add    %eax,%edx
  8016b4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8016b7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016ba:	01 c8                	add    %ecx,%eax
  8016bc:	8a 00                	mov    (%eax),%al
  8016be:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8016c0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016c3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016c6:	01 d0                	add    %edx,%eax
  8016c8:	8a 00                	mov    (%eax),%al
  8016ca:	3c 40                	cmp    $0x40,%al
  8016cc:	7e 25                	jle    8016f3 <str2lower+0x5c>
  8016ce:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016d1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016d4:	01 d0                	add    %edx,%eax
  8016d6:	8a 00                	mov    (%eax),%al
  8016d8:	3c 5a                	cmp    $0x5a,%al
  8016da:	7f 17                	jg     8016f3 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8016dc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016df:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e2:	01 d0                	add    %edx,%eax
  8016e4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8016e7:	8b 55 08             	mov    0x8(%ebp),%edx
  8016ea:	01 ca                	add    %ecx,%edx
  8016ec:	8a 12                	mov    (%edx),%dl
  8016ee:	83 c2 20             	add    $0x20,%edx
  8016f1:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8016f3:	ff 45 fc             	incl   -0x4(%ebp)
  8016f6:	ff 75 0c             	pushl  0xc(%ebp)
  8016f9:	e8 01 f8 ff ff       	call   800eff <strlen>
  8016fe:	83 c4 04             	add    $0x4,%esp
  801701:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801704:	7f a6                	jg     8016ac <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801706:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801709:	c9                   	leave  
  80170a:	c3                   	ret    

0080170b <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80170b:	55                   	push   %ebp
  80170c:	89 e5                	mov    %esp,%ebp
  80170e:	57                   	push   %edi
  80170f:	56                   	push   %esi
  801710:	53                   	push   %ebx
  801711:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801714:	8b 45 08             	mov    0x8(%ebp),%eax
  801717:	8b 55 0c             	mov    0xc(%ebp),%edx
  80171a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80171d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801720:	8b 7d 18             	mov    0x18(%ebp),%edi
  801723:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801726:	cd 30                	int    $0x30
  801728:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80172b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80172e:	83 c4 10             	add    $0x10,%esp
  801731:	5b                   	pop    %ebx
  801732:	5e                   	pop    %esi
  801733:	5f                   	pop    %edi
  801734:	5d                   	pop    %ebp
  801735:	c3                   	ret    

00801736 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801736:	55                   	push   %ebp
  801737:	89 e5                	mov    %esp,%ebp
  801739:	83 ec 04             	sub    $0x4,%esp
  80173c:	8b 45 10             	mov    0x10(%ebp),%eax
  80173f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801742:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801745:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801749:	8b 45 08             	mov    0x8(%ebp),%eax
  80174c:	6a 00                	push   $0x0
  80174e:	51                   	push   %ecx
  80174f:	52                   	push   %edx
  801750:	ff 75 0c             	pushl  0xc(%ebp)
  801753:	50                   	push   %eax
  801754:	6a 00                	push   $0x0
  801756:	e8 b0 ff ff ff       	call   80170b <syscall>
  80175b:	83 c4 18             	add    $0x18,%esp
}
  80175e:	90                   	nop
  80175f:	c9                   	leave  
  801760:	c3                   	ret    

00801761 <sys_cgetc>:

int
sys_cgetc(void)
{
  801761:	55                   	push   %ebp
  801762:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801764:	6a 00                	push   $0x0
  801766:	6a 00                	push   $0x0
  801768:	6a 00                	push   $0x0
  80176a:	6a 00                	push   $0x0
  80176c:	6a 00                	push   $0x0
  80176e:	6a 02                	push   $0x2
  801770:	e8 96 ff ff ff       	call   80170b <syscall>
  801775:	83 c4 18             	add    $0x18,%esp
}
  801778:	c9                   	leave  
  801779:	c3                   	ret    

0080177a <sys_lock_cons>:

void sys_lock_cons(void)
{
  80177a:	55                   	push   %ebp
  80177b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80177d:	6a 00                	push   $0x0
  80177f:	6a 00                	push   $0x0
  801781:	6a 00                	push   $0x0
  801783:	6a 00                	push   $0x0
  801785:	6a 00                	push   $0x0
  801787:	6a 03                	push   $0x3
  801789:	e8 7d ff ff ff       	call   80170b <syscall>
  80178e:	83 c4 18             	add    $0x18,%esp
}
  801791:	90                   	nop
  801792:	c9                   	leave  
  801793:	c3                   	ret    

00801794 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801794:	55                   	push   %ebp
  801795:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801797:	6a 00                	push   $0x0
  801799:	6a 00                	push   $0x0
  80179b:	6a 00                	push   $0x0
  80179d:	6a 00                	push   $0x0
  80179f:	6a 00                	push   $0x0
  8017a1:	6a 04                	push   $0x4
  8017a3:	e8 63 ff ff ff       	call   80170b <syscall>
  8017a8:	83 c4 18             	add    $0x18,%esp
}
  8017ab:	90                   	nop
  8017ac:	c9                   	leave  
  8017ad:	c3                   	ret    

008017ae <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8017ae:	55                   	push   %ebp
  8017af:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8017b1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b7:	6a 00                	push   $0x0
  8017b9:	6a 00                	push   $0x0
  8017bb:	6a 00                	push   $0x0
  8017bd:	52                   	push   %edx
  8017be:	50                   	push   %eax
  8017bf:	6a 08                	push   $0x8
  8017c1:	e8 45 ff ff ff       	call   80170b <syscall>
  8017c6:	83 c4 18             	add    $0x18,%esp
}
  8017c9:	c9                   	leave  
  8017ca:	c3                   	ret    

008017cb <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8017cb:	55                   	push   %ebp
  8017cc:	89 e5                	mov    %esp,%ebp
  8017ce:	56                   	push   %esi
  8017cf:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8017d0:	8b 75 18             	mov    0x18(%ebp),%esi
  8017d3:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8017d6:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8017d9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8017df:	56                   	push   %esi
  8017e0:	53                   	push   %ebx
  8017e1:	51                   	push   %ecx
  8017e2:	52                   	push   %edx
  8017e3:	50                   	push   %eax
  8017e4:	6a 09                	push   $0x9
  8017e6:	e8 20 ff ff ff       	call   80170b <syscall>
  8017eb:	83 c4 18             	add    $0x18,%esp
}
  8017ee:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8017f1:	5b                   	pop    %ebx
  8017f2:	5e                   	pop    %esi
  8017f3:	5d                   	pop    %ebp
  8017f4:	c3                   	ret    

008017f5 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8017f5:	55                   	push   %ebp
  8017f6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8017f8:	6a 00                	push   $0x0
  8017fa:	6a 00                	push   $0x0
  8017fc:	6a 00                	push   $0x0
  8017fe:	6a 00                	push   $0x0
  801800:	ff 75 08             	pushl  0x8(%ebp)
  801803:	6a 0a                	push   $0xa
  801805:	e8 01 ff ff ff       	call   80170b <syscall>
  80180a:	83 c4 18             	add    $0x18,%esp
}
  80180d:	c9                   	leave  
  80180e:	c3                   	ret    

0080180f <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80180f:	55                   	push   %ebp
  801810:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801812:	6a 00                	push   $0x0
  801814:	6a 00                	push   $0x0
  801816:	6a 00                	push   $0x0
  801818:	ff 75 0c             	pushl  0xc(%ebp)
  80181b:	ff 75 08             	pushl  0x8(%ebp)
  80181e:	6a 0b                	push   $0xb
  801820:	e8 e6 fe ff ff       	call   80170b <syscall>
  801825:	83 c4 18             	add    $0x18,%esp
}
  801828:	c9                   	leave  
  801829:	c3                   	ret    

0080182a <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80182a:	55                   	push   %ebp
  80182b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80182d:	6a 00                	push   $0x0
  80182f:	6a 00                	push   $0x0
  801831:	6a 00                	push   $0x0
  801833:	6a 00                	push   $0x0
  801835:	6a 00                	push   $0x0
  801837:	6a 0c                	push   $0xc
  801839:	e8 cd fe ff ff       	call   80170b <syscall>
  80183e:	83 c4 18             	add    $0x18,%esp
}
  801841:	c9                   	leave  
  801842:	c3                   	ret    

00801843 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801843:	55                   	push   %ebp
  801844:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801846:	6a 00                	push   $0x0
  801848:	6a 00                	push   $0x0
  80184a:	6a 00                	push   $0x0
  80184c:	6a 00                	push   $0x0
  80184e:	6a 00                	push   $0x0
  801850:	6a 0d                	push   $0xd
  801852:	e8 b4 fe ff ff       	call   80170b <syscall>
  801857:	83 c4 18             	add    $0x18,%esp
}
  80185a:	c9                   	leave  
  80185b:	c3                   	ret    

0080185c <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80185c:	55                   	push   %ebp
  80185d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80185f:	6a 00                	push   $0x0
  801861:	6a 00                	push   $0x0
  801863:	6a 00                	push   $0x0
  801865:	6a 00                	push   $0x0
  801867:	6a 00                	push   $0x0
  801869:	6a 0e                	push   $0xe
  80186b:	e8 9b fe ff ff       	call   80170b <syscall>
  801870:	83 c4 18             	add    $0x18,%esp
}
  801873:	c9                   	leave  
  801874:	c3                   	ret    

00801875 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801875:	55                   	push   %ebp
  801876:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801878:	6a 00                	push   $0x0
  80187a:	6a 00                	push   $0x0
  80187c:	6a 00                	push   $0x0
  80187e:	6a 00                	push   $0x0
  801880:	6a 00                	push   $0x0
  801882:	6a 0f                	push   $0xf
  801884:	e8 82 fe ff ff       	call   80170b <syscall>
  801889:	83 c4 18             	add    $0x18,%esp
}
  80188c:	c9                   	leave  
  80188d:	c3                   	ret    

0080188e <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80188e:	55                   	push   %ebp
  80188f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801891:	6a 00                	push   $0x0
  801893:	6a 00                	push   $0x0
  801895:	6a 00                	push   $0x0
  801897:	6a 00                	push   $0x0
  801899:	ff 75 08             	pushl  0x8(%ebp)
  80189c:	6a 10                	push   $0x10
  80189e:	e8 68 fe ff ff       	call   80170b <syscall>
  8018a3:	83 c4 18             	add    $0x18,%esp
}
  8018a6:	c9                   	leave  
  8018a7:	c3                   	ret    

008018a8 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8018a8:	55                   	push   %ebp
  8018a9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8018ab:	6a 00                	push   $0x0
  8018ad:	6a 00                	push   $0x0
  8018af:	6a 00                	push   $0x0
  8018b1:	6a 00                	push   $0x0
  8018b3:	6a 00                	push   $0x0
  8018b5:	6a 11                	push   $0x11
  8018b7:	e8 4f fe ff ff       	call   80170b <syscall>
  8018bc:	83 c4 18             	add    $0x18,%esp
}
  8018bf:	90                   	nop
  8018c0:	c9                   	leave  
  8018c1:	c3                   	ret    

008018c2 <sys_cputc>:

void
sys_cputc(const char c)
{
  8018c2:	55                   	push   %ebp
  8018c3:	89 e5                	mov    %esp,%ebp
  8018c5:	83 ec 04             	sub    $0x4,%esp
  8018c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8018cb:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8018ce:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8018d2:	6a 00                	push   $0x0
  8018d4:	6a 00                	push   $0x0
  8018d6:	6a 00                	push   $0x0
  8018d8:	6a 00                	push   $0x0
  8018da:	50                   	push   %eax
  8018db:	6a 01                	push   $0x1
  8018dd:	e8 29 fe ff ff       	call   80170b <syscall>
  8018e2:	83 c4 18             	add    $0x18,%esp
}
  8018e5:	90                   	nop
  8018e6:	c9                   	leave  
  8018e7:	c3                   	ret    

008018e8 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8018e8:	55                   	push   %ebp
  8018e9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8018eb:	6a 00                	push   $0x0
  8018ed:	6a 00                	push   $0x0
  8018ef:	6a 00                	push   $0x0
  8018f1:	6a 00                	push   $0x0
  8018f3:	6a 00                	push   $0x0
  8018f5:	6a 14                	push   $0x14
  8018f7:	e8 0f fe ff ff       	call   80170b <syscall>
  8018fc:	83 c4 18             	add    $0x18,%esp
}
  8018ff:	90                   	nop
  801900:	c9                   	leave  
  801901:	c3                   	ret    

00801902 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801902:	55                   	push   %ebp
  801903:	89 e5                	mov    %esp,%ebp
  801905:	83 ec 04             	sub    $0x4,%esp
  801908:	8b 45 10             	mov    0x10(%ebp),%eax
  80190b:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80190e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801911:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801915:	8b 45 08             	mov    0x8(%ebp),%eax
  801918:	6a 00                	push   $0x0
  80191a:	51                   	push   %ecx
  80191b:	52                   	push   %edx
  80191c:	ff 75 0c             	pushl  0xc(%ebp)
  80191f:	50                   	push   %eax
  801920:	6a 15                	push   $0x15
  801922:	e8 e4 fd ff ff       	call   80170b <syscall>
  801927:	83 c4 18             	add    $0x18,%esp
}
  80192a:	c9                   	leave  
  80192b:	c3                   	ret    

0080192c <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80192c:	55                   	push   %ebp
  80192d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80192f:	8b 55 10             	mov    0x10(%ebp),%edx
  801932:	8b 45 0c             	mov    0xc(%ebp),%eax
  801935:	6a 00                	push   $0x0
  801937:	6a 00                	push   $0x0
  801939:	52                   	push   %edx
  80193a:	50                   	push   %eax
  80193b:	ff 75 08             	pushl  0x8(%ebp)
  80193e:	6a 16                	push   $0x16
  801940:	e8 c6 fd ff ff       	call   80170b <syscall>
  801945:	83 c4 18             	add    $0x18,%esp
}
  801948:	c9                   	leave  
  801949:	c3                   	ret    

0080194a <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80194a:	55                   	push   %ebp
  80194b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80194d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801950:	8b 45 08             	mov    0x8(%ebp),%eax
  801953:	6a 00                	push   $0x0
  801955:	6a 00                	push   $0x0
  801957:	6a 00                	push   $0x0
  801959:	52                   	push   %edx
  80195a:	50                   	push   %eax
  80195b:	6a 17                	push   $0x17
  80195d:	e8 a9 fd ff ff       	call   80170b <syscall>
  801962:	83 c4 18             	add    $0x18,%esp
}
  801965:	c9                   	leave  
  801966:	c3                   	ret    

00801967 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801967:	55                   	push   %ebp
  801968:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80196a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80196d:	8b 45 08             	mov    0x8(%ebp),%eax
  801970:	6a 00                	push   $0x0
  801972:	6a 00                	push   $0x0
  801974:	6a 00                	push   $0x0
  801976:	52                   	push   %edx
  801977:	50                   	push   %eax
  801978:	6a 18                	push   $0x18
  80197a:	e8 8c fd ff ff       	call   80170b <syscall>
  80197f:	83 c4 18             	add    $0x18,%esp
}
  801982:	c9                   	leave  
  801983:	c3                   	ret    

00801984 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801984:	55                   	push   %ebp
  801985:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801987:	8b 45 08             	mov    0x8(%ebp),%eax
  80198a:	6a 00                	push   $0x0
  80198c:	ff 75 14             	pushl  0x14(%ebp)
  80198f:	ff 75 10             	pushl  0x10(%ebp)
  801992:	ff 75 0c             	pushl  0xc(%ebp)
  801995:	50                   	push   %eax
  801996:	6a 19                	push   $0x19
  801998:	e8 6e fd ff ff       	call   80170b <syscall>
  80199d:	83 c4 18             	add    $0x18,%esp
}
  8019a0:	c9                   	leave  
  8019a1:	c3                   	ret    

008019a2 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8019a2:	55                   	push   %ebp
  8019a3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8019a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8019a8:	6a 00                	push   $0x0
  8019aa:	6a 00                	push   $0x0
  8019ac:	6a 00                	push   $0x0
  8019ae:	6a 00                	push   $0x0
  8019b0:	50                   	push   %eax
  8019b1:	6a 1a                	push   $0x1a
  8019b3:	e8 53 fd ff ff       	call   80170b <syscall>
  8019b8:	83 c4 18             	add    $0x18,%esp
}
  8019bb:	90                   	nop
  8019bc:	c9                   	leave  
  8019bd:	c3                   	ret    

008019be <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8019be:	55                   	push   %ebp
  8019bf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8019c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8019c4:	6a 00                	push   $0x0
  8019c6:	6a 00                	push   $0x0
  8019c8:	6a 00                	push   $0x0
  8019ca:	6a 00                	push   $0x0
  8019cc:	50                   	push   %eax
  8019cd:	6a 1b                	push   $0x1b
  8019cf:	e8 37 fd ff ff       	call   80170b <syscall>
  8019d4:	83 c4 18             	add    $0x18,%esp
}
  8019d7:	c9                   	leave  
  8019d8:	c3                   	ret    

008019d9 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8019d9:	55                   	push   %ebp
  8019da:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8019dc:	6a 00                	push   $0x0
  8019de:	6a 00                	push   $0x0
  8019e0:	6a 00                	push   $0x0
  8019e2:	6a 00                	push   $0x0
  8019e4:	6a 00                	push   $0x0
  8019e6:	6a 05                	push   $0x5
  8019e8:	e8 1e fd ff ff       	call   80170b <syscall>
  8019ed:	83 c4 18             	add    $0x18,%esp
}
  8019f0:	c9                   	leave  
  8019f1:	c3                   	ret    

008019f2 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8019f2:	55                   	push   %ebp
  8019f3:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8019f5:	6a 00                	push   $0x0
  8019f7:	6a 00                	push   $0x0
  8019f9:	6a 00                	push   $0x0
  8019fb:	6a 00                	push   $0x0
  8019fd:	6a 00                	push   $0x0
  8019ff:	6a 06                	push   $0x6
  801a01:	e8 05 fd ff ff       	call   80170b <syscall>
  801a06:	83 c4 18             	add    $0x18,%esp
}
  801a09:	c9                   	leave  
  801a0a:	c3                   	ret    

00801a0b <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801a0b:	55                   	push   %ebp
  801a0c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801a0e:	6a 00                	push   $0x0
  801a10:	6a 00                	push   $0x0
  801a12:	6a 00                	push   $0x0
  801a14:	6a 00                	push   $0x0
  801a16:	6a 00                	push   $0x0
  801a18:	6a 07                	push   $0x7
  801a1a:	e8 ec fc ff ff       	call   80170b <syscall>
  801a1f:	83 c4 18             	add    $0x18,%esp
}
  801a22:	c9                   	leave  
  801a23:	c3                   	ret    

00801a24 <sys_exit_env>:


void sys_exit_env(void)
{
  801a24:	55                   	push   %ebp
  801a25:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801a27:	6a 00                	push   $0x0
  801a29:	6a 00                	push   $0x0
  801a2b:	6a 00                	push   $0x0
  801a2d:	6a 00                	push   $0x0
  801a2f:	6a 00                	push   $0x0
  801a31:	6a 1c                	push   $0x1c
  801a33:	e8 d3 fc ff ff       	call   80170b <syscall>
  801a38:	83 c4 18             	add    $0x18,%esp
}
  801a3b:	90                   	nop
  801a3c:	c9                   	leave  
  801a3d:	c3                   	ret    

00801a3e <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801a3e:	55                   	push   %ebp
  801a3f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801a41:	6a 00                	push   $0x0
  801a43:	6a 00                	push   $0x0
  801a45:	ff 75 10             	pushl  0x10(%ebp)
  801a48:	ff 75 0c             	pushl  0xc(%ebp)
  801a4b:	ff 75 08             	pushl  0x8(%ebp)
  801a4e:	6a 13                	push   $0x13
  801a50:	e8 b6 fc ff ff       	call   80170b <syscall>
  801a55:	83 c4 18             	add    $0x18,%esp
	return ;
  801a58:	90                   	nop
}
  801a59:	c9                   	leave  
  801a5a:	c3                   	ret    

00801a5b <sys_rcr2>:
uint32 sys_rcr2()
{
  801a5b:	55                   	push   %ebp
  801a5c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801a5e:	6a 00                	push   $0x0
  801a60:	6a 00                	push   $0x0
  801a62:	6a 00                	push   $0x0
  801a64:	6a 00                	push   $0x0
  801a66:	6a 00                	push   $0x0
  801a68:	6a 1e                	push   $0x1e
  801a6a:	e8 9c fc ff ff       	call   80170b <syscall>
  801a6f:	83 c4 18             	add    $0x18,%esp
}
  801a72:	c9                   	leave  
  801a73:	c3                   	ret    

00801a74 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801a74:	55                   	push   %ebp
  801a75:	89 e5                	mov    %esp,%ebp
  801a77:	83 ec 04             	sub    $0x4,%esp
  801a7a:	8b 45 08             	mov    0x8(%ebp),%eax
  801a7d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801a80:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801a84:	6a 00                	push   $0x0
  801a86:	6a 00                	push   $0x0
  801a88:	6a 00                	push   $0x0
  801a8a:	6a 00                	push   $0x0
  801a8c:	50                   	push   %eax
  801a8d:	6a 1f                	push   $0x1f
  801a8f:	e8 77 fc ff ff       	call   80170b <syscall>
  801a94:	83 c4 18             	add    $0x18,%esp
	return ;
  801a97:	90                   	nop
}
  801a98:	c9                   	leave  
  801a99:	c3                   	ret    

00801a9a <rsttst>:
void rsttst()
{
  801a9a:	55                   	push   %ebp
  801a9b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801a9d:	6a 00                	push   $0x0
  801a9f:	6a 00                	push   $0x0
  801aa1:	6a 00                	push   $0x0
  801aa3:	6a 00                	push   $0x0
  801aa5:	6a 00                	push   $0x0
  801aa7:	6a 21                	push   $0x21
  801aa9:	e8 5d fc ff ff       	call   80170b <syscall>
  801aae:	83 c4 18             	add    $0x18,%esp
	return ;
  801ab1:	90                   	nop
}
  801ab2:	c9                   	leave  
  801ab3:	c3                   	ret    

00801ab4 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801ab4:	55                   	push   %ebp
  801ab5:	89 e5                	mov    %esp,%ebp
  801ab7:	83 ec 04             	sub    $0x4,%esp
  801aba:	8b 45 14             	mov    0x14(%ebp),%eax
  801abd:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801ac0:	8b 55 18             	mov    0x18(%ebp),%edx
  801ac3:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801ac7:	52                   	push   %edx
  801ac8:	50                   	push   %eax
  801ac9:	ff 75 10             	pushl  0x10(%ebp)
  801acc:	ff 75 0c             	pushl  0xc(%ebp)
  801acf:	ff 75 08             	pushl  0x8(%ebp)
  801ad2:	6a 20                	push   $0x20
  801ad4:	e8 32 fc ff ff       	call   80170b <syscall>
  801ad9:	83 c4 18             	add    $0x18,%esp
	return ;
  801adc:	90                   	nop
}
  801add:	c9                   	leave  
  801ade:	c3                   	ret    

00801adf <chktst>:
void chktst(uint32 n)
{
  801adf:	55                   	push   %ebp
  801ae0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801ae2:	6a 00                	push   $0x0
  801ae4:	6a 00                	push   $0x0
  801ae6:	6a 00                	push   $0x0
  801ae8:	6a 00                	push   $0x0
  801aea:	ff 75 08             	pushl  0x8(%ebp)
  801aed:	6a 22                	push   $0x22
  801aef:	e8 17 fc ff ff       	call   80170b <syscall>
  801af4:	83 c4 18             	add    $0x18,%esp
	return ;
  801af7:	90                   	nop
}
  801af8:	c9                   	leave  
  801af9:	c3                   	ret    

00801afa <inctst>:

void inctst()
{
  801afa:	55                   	push   %ebp
  801afb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801afd:	6a 00                	push   $0x0
  801aff:	6a 00                	push   $0x0
  801b01:	6a 00                	push   $0x0
  801b03:	6a 00                	push   $0x0
  801b05:	6a 00                	push   $0x0
  801b07:	6a 23                	push   $0x23
  801b09:	e8 fd fb ff ff       	call   80170b <syscall>
  801b0e:	83 c4 18             	add    $0x18,%esp
	return ;
  801b11:	90                   	nop
}
  801b12:	c9                   	leave  
  801b13:	c3                   	ret    

00801b14 <gettst>:
uint32 gettst()
{
  801b14:	55                   	push   %ebp
  801b15:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801b17:	6a 00                	push   $0x0
  801b19:	6a 00                	push   $0x0
  801b1b:	6a 00                	push   $0x0
  801b1d:	6a 00                	push   $0x0
  801b1f:	6a 00                	push   $0x0
  801b21:	6a 24                	push   $0x24
  801b23:	e8 e3 fb ff ff       	call   80170b <syscall>
  801b28:	83 c4 18             	add    $0x18,%esp
}
  801b2b:	c9                   	leave  
  801b2c:	c3                   	ret    

00801b2d <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801b2d:	55                   	push   %ebp
  801b2e:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801b30:	6a 00                	push   $0x0
  801b32:	6a 00                	push   $0x0
  801b34:	6a 00                	push   $0x0
  801b36:	6a 00                	push   $0x0
  801b38:	6a 00                	push   $0x0
  801b3a:	6a 25                	push   $0x25
  801b3c:	e8 ca fb ff ff       	call   80170b <syscall>
  801b41:	83 c4 18             	add    $0x18,%esp
  801b44:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801b49:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801b4e:	c9                   	leave  
  801b4f:	c3                   	ret    

00801b50 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801b50:	55                   	push   %ebp
  801b51:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801b53:	8b 45 08             	mov    0x8(%ebp),%eax
  801b56:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801b5b:	6a 00                	push   $0x0
  801b5d:	6a 00                	push   $0x0
  801b5f:	6a 00                	push   $0x0
  801b61:	6a 00                	push   $0x0
  801b63:	ff 75 08             	pushl  0x8(%ebp)
  801b66:	6a 26                	push   $0x26
  801b68:	e8 9e fb ff ff       	call   80170b <syscall>
  801b6d:	83 c4 18             	add    $0x18,%esp
	return ;
  801b70:	90                   	nop
}
  801b71:	c9                   	leave  
  801b72:	c3                   	ret    

00801b73 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801b73:	55                   	push   %ebp
  801b74:	89 e5                	mov    %esp,%ebp
  801b76:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801b77:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801b7a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b7d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b80:	8b 45 08             	mov    0x8(%ebp),%eax
  801b83:	6a 00                	push   $0x0
  801b85:	53                   	push   %ebx
  801b86:	51                   	push   %ecx
  801b87:	52                   	push   %edx
  801b88:	50                   	push   %eax
  801b89:	6a 27                	push   $0x27
  801b8b:	e8 7b fb ff ff       	call   80170b <syscall>
  801b90:	83 c4 18             	add    $0x18,%esp
}
  801b93:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801b96:	c9                   	leave  
  801b97:	c3                   	ret    

00801b98 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801b98:	55                   	push   %ebp
  801b99:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801b9b:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b9e:	8b 45 08             	mov    0x8(%ebp),%eax
  801ba1:	6a 00                	push   $0x0
  801ba3:	6a 00                	push   $0x0
  801ba5:	6a 00                	push   $0x0
  801ba7:	52                   	push   %edx
  801ba8:	50                   	push   %eax
  801ba9:	6a 28                	push   $0x28
  801bab:	e8 5b fb ff ff       	call   80170b <syscall>
  801bb0:	83 c4 18             	add    $0x18,%esp
}
  801bb3:	c9                   	leave  
  801bb4:	c3                   	ret    

00801bb5 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801bb5:	55                   	push   %ebp
  801bb6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801bb8:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801bbb:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bbe:	8b 45 08             	mov    0x8(%ebp),%eax
  801bc1:	6a 00                	push   $0x0
  801bc3:	51                   	push   %ecx
  801bc4:	ff 75 10             	pushl  0x10(%ebp)
  801bc7:	52                   	push   %edx
  801bc8:	50                   	push   %eax
  801bc9:	6a 29                	push   $0x29
  801bcb:	e8 3b fb ff ff       	call   80170b <syscall>
  801bd0:	83 c4 18             	add    $0x18,%esp
}
  801bd3:	c9                   	leave  
  801bd4:	c3                   	ret    

00801bd5 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801bd5:	55                   	push   %ebp
  801bd6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801bd8:	6a 00                	push   $0x0
  801bda:	6a 00                	push   $0x0
  801bdc:	ff 75 10             	pushl  0x10(%ebp)
  801bdf:	ff 75 0c             	pushl  0xc(%ebp)
  801be2:	ff 75 08             	pushl  0x8(%ebp)
  801be5:	6a 12                	push   $0x12
  801be7:	e8 1f fb ff ff       	call   80170b <syscall>
  801bec:	83 c4 18             	add    $0x18,%esp
	return ;
  801bef:	90                   	nop
}
  801bf0:	c9                   	leave  
  801bf1:	c3                   	ret    

00801bf2 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801bf2:	55                   	push   %ebp
  801bf3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801bf5:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bf8:	8b 45 08             	mov    0x8(%ebp),%eax
  801bfb:	6a 00                	push   $0x0
  801bfd:	6a 00                	push   $0x0
  801bff:	6a 00                	push   $0x0
  801c01:	52                   	push   %edx
  801c02:	50                   	push   %eax
  801c03:	6a 2a                	push   $0x2a
  801c05:	e8 01 fb ff ff       	call   80170b <syscall>
  801c0a:	83 c4 18             	add    $0x18,%esp
	return;
  801c0d:	90                   	nop
}
  801c0e:	c9                   	leave  
  801c0f:	c3                   	ret    

00801c10 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801c10:	55                   	push   %ebp
  801c11:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801c13:	6a 00                	push   $0x0
  801c15:	6a 00                	push   $0x0
  801c17:	6a 00                	push   $0x0
  801c19:	6a 00                	push   $0x0
  801c1b:	6a 00                	push   $0x0
  801c1d:	6a 2b                	push   $0x2b
  801c1f:	e8 e7 fa ff ff       	call   80170b <syscall>
  801c24:	83 c4 18             	add    $0x18,%esp
}
  801c27:	c9                   	leave  
  801c28:	c3                   	ret    

00801c29 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801c29:	55                   	push   %ebp
  801c2a:	89 e5                	mov    %esp,%ebp
  801c2c:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801c2f:	83 ec 04             	sub    $0x4,%esp
  801c32:	68 08 2c 80 00       	push   $0x802c08
  801c37:	68 0a 01 00 00       	push   $0x10a
  801c3c:	68 18 2c 80 00       	push   $0x802c18
  801c41:	e8 12 e9 ff ff       	call   800558 <_panic>

00801c46 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801c46:	55                   	push   %ebp
  801c47:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801c49:	6a 00                	push   $0x0
  801c4b:	6a 00                	push   $0x0
  801c4d:	6a 00                	push   $0x0
  801c4f:	ff 75 0c             	pushl  0xc(%ebp)
  801c52:	ff 75 08             	pushl  0x8(%ebp)
  801c55:	6a 33                	push   $0x33
  801c57:	e8 af fa ff ff       	call   80170b <syscall>
  801c5c:	83 c4 18             	add    $0x18,%esp
	return;
  801c5f:	90                   	nop
}
  801c60:	c9                   	leave  
  801c61:	c3                   	ret    

00801c62 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801c62:	55                   	push   %ebp
  801c63:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801c65:	6a 00                	push   $0x0
  801c67:	6a 00                	push   $0x0
  801c69:	6a 00                	push   $0x0
  801c6b:	ff 75 0c             	pushl  0xc(%ebp)
  801c6e:	ff 75 08             	pushl  0x8(%ebp)
  801c71:	6a 34                	push   $0x34
  801c73:	e8 93 fa ff ff       	call   80170b <syscall>
  801c78:	83 c4 18             	add    $0x18,%esp
	return ;
  801c7b:	90                   	nop
}
  801c7c:	c9                   	leave  
  801c7d:	c3                   	ret    

00801c7e <ipc_create_data_message>:
#include<inc/error.h>

/********************/
/*User IPC Functions*/
/********************/
int ipc_create_data_message(uint8 *data, uint16 length, struct Message *msg) {
  801c7e:	55                   	push   %ebp
  801c7f:	89 e5                	mov    %esp,%ebp
  801c81:	83 ec 14             	sub    $0x14,%esp
  801c84:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c87:	66 89 45 ec          	mov    %ax,-0x14(%ebp)
	//TODO: [PROJECT'26.IM#4] IPC#1 - [1] ipc_create_data_message
	//Your code is here
	//Comment the following line
	//panic("ipc_create_data_message() is not implemented yet...!!");
	//Note: msg is a return param (passed by reference)
	if(msg== NULL)return E_MB_OPER_FAILED;
  801c8b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801c8f:	75 07                	jne    801c98 <ipc_create_data_message+0x1a>
  801c91:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801c96:	eb 68                	jmp    801d00 <ipc_create_data_message+0x82>
	if(length > MSG_MAX_SIZE) return E_MB_INV_MSG;
  801c98:	66 81 7d ec 80 00    	cmpw   $0x80,-0x14(%ebp)
  801c9e:	76 07                	jbe    801ca7 <ipc_create_data_message+0x29>
  801ca0:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  801ca5:	eb 59                	jmp    801d00 <ipc_create_data_message+0x82>
	if(length>0 && data==NULL) return E_MB_INV_MSG;
  801ca7:	66 83 7d ec 00       	cmpw   $0x0,-0x14(%ebp)
  801cac:	74 0d                	je     801cbb <ipc_create_data_message+0x3d>
  801cae:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801cb2:	75 07                	jne    801cbb <ipc_create_data_message+0x3d>
  801cb4:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  801cb9:	eb 45                	jmp    801d00 <ipc_create_data_message+0x82>
	msg->type =MSG_DATA;
  801cbb:	8b 45 10             	mov    0x10(%ebp),%eax
  801cbe:	c6 40 08 01          	movb   $0x1,0x8(%eax)
	msg->length = length;
  801cc2:	8b 55 10             	mov    0x10(%ebp),%edx
  801cc5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801cc8:	66 89 82 89 00 00 00 	mov    %ax,0x89(%edx)
	for(int i =0; i<length;i++)msg->data[i]=data[i];
  801ccf:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801cd6:	eb 1a                	jmp    801cf2 <ipc_create_data_message+0x74>
  801cd8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801cdb:	8b 45 08             	mov    0x8(%ebp),%eax
  801cde:	01 d0                	add    %edx,%eax
  801ce0:	8a 00                	mov    (%eax),%al
  801ce2:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801ce5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801ce8:	01 ca                	add    %ecx,%edx
  801cea:	83 c2 09             	add    $0x9,%edx
  801ced:	88 02                	mov    %al,(%edx)
  801cef:	ff 45 fc             	incl   -0x4(%ebp)
  801cf2:	0f b7 45 ec          	movzwl -0x14(%ebp),%eax
  801cf6:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801cf9:	7f dd                	jg     801cd8 <ipc_create_data_message+0x5a>
	return 0;
  801cfb:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801d00:	c9                   	leave  
  801d01:	c3                   	ret    

00801d02 <ipc_send>:


int ipc_send(uint32 destMailboxHandle, struct Message *msg) {
  801d02:	55                   	push   %ebp
  801d03:	89 e5                	mov    %esp,%ebp
  801d05:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [4] ipc_send
	//Your code is here
	//Comment the following line
	//panic("ipc_send() is not implemented yet...!!");
	if(msg==NULL)return E_MB_OPER_FAILED;
  801d08:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801d0c:	75 07                	jne    801d15 <ipc_send+0x13>
  801d0e:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d13:	eb 6b                	jmp    801d80 <ipc_send+0x7e>
	if(msg->type==MSG_DATA && msg->length>MSG_MAX_SIZE) return E_MB_OPER_FAILED;
  801d15:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d18:	8a 40 08             	mov    0x8(%eax),%al
  801d1b:	3c 01                	cmp    $0x1,%al
  801d1d:	75 17                	jne    801d36 <ipc_send+0x34>
  801d1f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d22:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801d29:	66 3d 80 00          	cmp    $0x80,%ax
  801d2d:	76 07                	jbe    801d36 <ipc_send+0x34>
  801d2f:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d34:	eb 4a                	jmp    801d80 <ipc_send+0x7e>
	if(msg->senderID!=myEnv->env_id) return E_MB_OPER_FAILED;
  801d36:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d39:	8b 10                	mov    (%eax),%edx
  801d3b:	a1 20 30 80 00       	mov    0x803020,%eax
  801d40:	8b 00                	mov    (%eax),%eax
  801d42:	39 c2                	cmp    %eax,%edx
  801d44:	74 07                	je     801d4d <ipc_send+0x4b>
  801d46:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d4b:	eb 33                	jmp    801d80 <ipc_send+0x7e>
	int Elro;
	Elro=sys_ipc_send(destMailboxHandle,msg);
  801d4d:	83 ec 08             	sub    $0x8,%esp
  801d50:	ff 75 0c             	pushl  0xc(%ebp)
  801d53:	ff 75 08             	pushl  0x8(%ebp)
  801d56:	e8 f6 02 00 00       	call   802051 <sys_ipc_send>
  801d5b:	83 c4 10             	add    $0x10,%esp
  801d5e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(Elro<0) panic("ipcSend failed");
  801d61:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801d65:	79 14                	jns    801d7b <ipc_send+0x79>
  801d67:	83 ec 04             	sub    $0x4,%esp
  801d6a:	68 28 2c 80 00       	push   $0x802c28
  801d6f:	6a 29                	push   $0x29
  801d71:	68 37 2c 80 00       	push   $0x802c37
  801d76:	e8 dd e7 ff ff       	call   800558 <_panic>
	return 0;
  801d7b:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801d80:	c9                   	leave  
  801d81:	c3                   	ret    

00801d82 <ipc_receive>:


int ipc_receive(uint32 srcMailboxHandle, struct Message *msg) {
  801d82:	55                   	push   %ebp
  801d83:	89 e5                	mov    %esp,%ebp
  801d85:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [6] ipc_receive
	//Your code is here
	//Comment the following line
	//panic("ipc_receive() is not implemented yet...!!");
	if(msg == NULL)return E_MB_OPER_FAILED;
  801d88:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801d8c:	75 07                	jne    801d95 <ipc_receive+0x13>
  801d8e:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d93:	eb 6d                	jmp    801e02 <ipc_receive+0x80>
	if(msg->length>MSG_MAX_SIZE) return E_MB_OPER_FAILED;
  801d95:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d98:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801d9f:	66 3d 80 00          	cmp    $0x80,%ax
  801da3:	76 07                	jbe    801dac <ipc_receive+0x2a>
  801da5:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801daa:	eb 56                	jmp    801e02 <ipc_receive+0x80>
	if((msg->receiverID!= myEnv->env_id)&&(msg->receiverID!=UINT_MAX)) return E_MB_OPER_FAILED;
  801dac:	8b 45 0c             	mov    0xc(%ebp),%eax
  801daf:	8b 50 04             	mov    0x4(%eax),%edx
  801db2:	a1 20 30 80 00       	mov    0x803020,%eax
  801db7:	8b 00                	mov    (%eax),%eax
  801db9:	39 c2                	cmp    %eax,%edx
  801dbb:	74 12                	je     801dcf <ipc_receive+0x4d>
  801dbd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dc0:	8b 40 04             	mov    0x4(%eax),%eax
  801dc3:	83 f8 ff             	cmp    $0xffffffff,%eax
  801dc6:	74 07                	je     801dcf <ipc_receive+0x4d>
  801dc8:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801dcd:	eb 33                	jmp    801e02 <ipc_receive+0x80>
	int Elroo;
	Elroo=sys_ipc_receive(srcMailboxHandle,msg);
  801dcf:	83 ec 08             	sub    $0x8,%esp
  801dd2:	ff 75 0c             	pushl  0xc(%ebp)
  801dd5:	ff 75 08             	pushl  0x8(%ebp)
  801dd8:	e8 96 02 00 00       	call   802073 <sys_ipc_receive>
  801ddd:	83 c4 10             	add    $0x10,%esp
  801de0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(Elroo < 0) panic("ipcReceive failed");
  801de3:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801de7:	79 14                	jns    801dfd <ipc_receive+0x7b>
  801de9:	83 ec 04             	sub    $0x4,%esp
  801dec:	68 41 2c 80 00       	push   $0x802c41
  801df1:	6a 38                	push   $0x38
  801df3:	68 37 2c 80 00       	push   $0x802c37
  801df8:	e8 5b e7 ff ff       	call   800558 <_panic>
	return 0;
  801dfd:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801e02:	c9                   	leave  
  801e03:	c3                   	ret    

00801e04 <ipc_broadcast>:

int ipc_broadcast(uint32 destMailboxHandle, struct Message *msg) {
  801e04:	55                   	push   %ebp
  801e05:	89 e5                	mov    %esp,%ebp
  801e07:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#5] IPC#2 - [6] ipc_broadcast
	//Your code is here
	//Comment the following line
	//panic("ipc_broadcast() is not implemented yet...!!");
    if(msg==NULL || (msg->type==MSG_DATA && msg->length>MSG_MAX_SIZE)) return E_MB_OPER_FAILED;
  801e0a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801e0e:	74 1a                	je     801e2a <ipc_broadcast+0x26>
  801e10:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e13:	8a 40 08             	mov    0x8(%eax),%al
  801e16:	3c 01                	cmp    $0x1,%al
  801e18:	75 17                	jne    801e31 <ipc_broadcast+0x2d>
  801e1a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e1d:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801e24:	66 3d 80 00          	cmp    $0x80,%ax
  801e28:	76 07                	jbe    801e31 <ipc_broadcast+0x2d>
  801e2a:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801e2f:	eb 53                	jmp    801e84 <ipc_broadcast+0x80>
    if(msg->senderID!=myEnv->env_id || msg->receiverID!=UINT_MAX) return E_MB_OPER_FAILED;
  801e31:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e34:	8b 10                	mov    (%eax),%edx
  801e36:	a1 20 30 80 00       	mov    0x803020,%eax
  801e3b:	8b 00                	mov    (%eax),%eax
  801e3d:	39 c2                	cmp    %eax,%edx
  801e3f:	75 0b                	jne    801e4c <ipc_broadcast+0x48>
  801e41:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e44:	8b 40 04             	mov    0x4(%eax),%eax
  801e47:	83 f8 ff             	cmp    $0xffffffff,%eax
  801e4a:	74 07                	je     801e53 <ipc_broadcast+0x4f>
  801e4c:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801e51:	eb 31                	jmp    801e84 <ipc_broadcast+0x80>
    int x=sys_ipc_broadcast(destMailboxHandle,msg);
  801e53:	83 ec 08             	sub    $0x8,%esp
  801e56:	ff 75 0c             	pushl  0xc(%ebp)
  801e59:	ff 75 08             	pushl  0x8(%ebp)
  801e5c:	e8 34 02 00 00       	call   802095 <sys_ipc_broadcast>
  801e61:	83 c4 10             	add    $0x10,%esp
  801e64:	89 45 f4             	mov    %eax,-0xc(%ebp)
    if(x<0) panic("error in broadcast");
  801e67:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801e6b:	79 14                	jns    801e81 <ipc_broadcast+0x7d>
  801e6d:	83 ec 04             	sub    $0x4,%esp
  801e70:	68 53 2c 80 00       	push   $0x802c53
  801e75:	6a 44                	push   $0x44
  801e77:	68 37 2c 80 00       	push   $0x802c37
  801e7c:	e8 d7 e6 ff ff       	call   800558 <_panic>
    return x;
  801e81:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801e84:	c9                   	leave  
  801e85:	c3                   	ret    

00801e86 <ipc_create_mailbox>:
/******************************************************************************/
//TODO: [PROJECT'26.IM#5] IPC#2 - [0] GIVEN FUNCTIONS
int ipc_create_mailbox(char *mailboxName)
{
  801e86:	55                   	push   %ebp
  801e87:	89 e5                	mov    %esp,%ebp
  801e89:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  801e8c:	a1 20 30 80 00       	mov    0x803020,%eax
  801e91:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  801e97:	83 f8 20             	cmp    $0x20,%eax
  801e9a:	75 21                	jne    801ebd <ipc_create_mailbox+0x37>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't create more\n", myEnv->env_id);
  801e9c:	a1 20 30 80 00       	mov    0x803020,%eax
  801ea1:	8b 00                	mov    (%eax),%eax
  801ea3:	83 ec 04             	sub    $0x4,%esp
  801ea6:	50                   	push   %eax
  801ea7:	68 68 2c 80 00       	push   $0x802c68
  801eac:	6a 7c                	push   $0x7c
  801eae:	e8 a0 e9 ff ff       	call   800853 <cprintf_colored>
  801eb3:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801eb6:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801ebb:	eb 21                	jmp    801ede <ipc_create_mailbox+0x58>
	}
	//2. Call sys_ipc_create_mailbox()
	int ret = sys_ipc_create_mailbox(mailboxName);
  801ebd:	83 ec 0c             	sub    $0xc,%esp
  801ec0:	ff 75 08             	pushl  0x8(%ebp)
  801ec3:	e8 48 01 00 00       	call   802010 <sys_ipc_create_mailbox>
  801ec8:	83 c4 10             	add    $0x10,%esp
  801ecb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//3. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  801ece:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801ed2:	79 07                	jns    801edb <ipc_create_mailbox+0x55>
  801ed4:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801ed9:	eb 03                	jmp    801ede <ipc_create_mailbox+0x58>
	return ret;
  801edb:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801ede:	c9                   	leave  
  801edf:	c3                   	ret    

00801ee0 <ipc_delete_mailbox>:
int ipc_delete_mailbox(uint32 mailboxHandle)
{
  801ee0:	55                   	push   %ebp
  801ee1:	89 e5                	mov    %esp,%ebp
  801ee3:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_delete_mailbox()
	int ret = sys_ipc_delete_mailbox(mailboxHandle);
  801ee6:	83 ec 0c             	sub    $0xc,%esp
  801ee9:	ff 75 08             	pushl  0x8(%ebp)
  801eec:	e8 40 01 00 00       	call   802031 <sys_ipc_delete_mailbox>
  801ef1:	83 c4 10             	add    $0x10,%esp
  801ef4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  801ef7:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801efb:	79 07                	jns    801f04 <ipc_delete_mailbox+0x24>
  801efd:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801f02:	eb 05                	jmp    801f09 <ipc_delete_mailbox+0x29>
	return 0;
  801f04:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801f09:	c9                   	leave  
  801f0a:	c3                   	ret    

00801f0b <ipc_connect>:
int ipc_connect(uint32 ownerID, char *mailboxName, uint8 connectType)
{
  801f0b:	55                   	push   %ebp
  801f0c:	89 e5                	mov    %esp,%ebp
  801f0e:	83 ec 28             	sub    $0x28,%esp
  801f11:	8b 45 10             	mov    0x10(%ebp),%eax
  801f14:	88 45 e4             	mov    %al,-0x1c(%ebp)
	//panic("not implemented yet!");
	//1. If type = MB_OWNER, print error message and return E_MB_OPER_FAILED
	if (connectType == MB_OWNER)
  801f17:	80 7d e4 01          	cmpb   $0x1,-0x1c(%ebp)
  801f1b:	75 21                	jne    801f3e <ipc_connect+0x33>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] is already the owner of %x mailbox! can't connect to it\n", myEnv->env_id, mailboxName);
  801f1d:	a1 20 30 80 00       	mov    0x803020,%eax
  801f22:	8b 00                	mov    (%eax),%eax
  801f24:	ff 75 0c             	pushl  0xc(%ebp)
  801f27:	50                   	push   %eax
  801f28:	68 9c 2c 80 00       	push   $0x802c9c
  801f2d:	6a 7c                	push   $0x7c
  801f2f:	e8 1f e9 ff ff       	call   800853 <cprintf_colored>
  801f34:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801f37:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801f3c:	eb 5a                	jmp    801f98 <ipc_connect+0x8d>
	}
	//2. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  801f3e:	a1 20 30 80 00       	mov    0x803020,%eax
  801f43:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  801f49:	83 f8 20             	cmp    $0x20,%eax
  801f4c:	75 21                	jne    801f6f <ipc_connect+0x64>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't connect more\n", myEnv->env_id);
  801f4e:	a1 20 30 80 00       	mov    0x803020,%eax
  801f53:	8b 00                	mov    (%eax),%eax
  801f55:	83 ec 04             	sub    $0x4,%esp
  801f58:	50                   	push   %eax
  801f59:	68 dc 2c 80 00       	push   $0x802cdc
  801f5e:	6a 7c                	push   $0x7c
  801f60:	e8 ee e8 ff ff       	call   800853 <cprintf_colored>
  801f65:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801f68:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801f6d:	eb 29                	jmp    801f98 <ipc_connect+0x8d>
	}
	//3. Call sys_ipc_connect()
	int ret = sys_ipc_connect(ownerID, mailboxName, connectType);
  801f6f:	0f b6 45 e4          	movzbl -0x1c(%ebp),%eax
  801f73:	83 ec 04             	sub    $0x4,%esp
  801f76:	50                   	push   %eax
  801f77:	ff 75 0c             	pushl  0xc(%ebp)
  801f7a:	ff 75 08             	pushl  0x8(%ebp)
  801f7d:	e8 43 00 00 00       	call   801fc5 <sys_ipc_connect>
  801f82:	83 c4 10             	add    $0x10,%esp
  801f85:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//4. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  801f88:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801f8c:	79 07                	jns    801f95 <ipc_connect+0x8a>
  801f8e:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801f93:	eb 03                	jmp    801f98 <ipc_connect+0x8d>
		return ret;
  801f95:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801f98:	c9                   	leave  
  801f99:	c3                   	ret    

00801f9a <ipc_disconnect>:

int ipc_disconnect(uint32 mailboxHandle)
{
  801f9a:	55                   	push   %ebp
  801f9b:	89 e5                	mov    %esp,%ebp
  801f9d:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_disconnect()
	int ret = sys_ipc_disconnect(mailboxHandle);
  801fa0:	83 ec 0c             	sub    $0xc,%esp
  801fa3:	ff 75 08             	pushl  0x8(%ebp)
  801fa6:	e8 45 00 00 00       	call   801ff0 <sys_ipc_disconnect>
  801fab:	83 c4 10             	add    $0x10,%esp
  801fae:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  801fb1:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801fb5:	79 07                	jns    801fbe <ipc_disconnect+0x24>
  801fb7:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801fbc:	eb 05                	jmp    801fc3 <ipc_disconnect+0x29>
	return 0;
  801fbe:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801fc3:	c9                   	leave  
  801fc4:	c3                   	ret    

00801fc5 <sys_ipc_connect>:

/***********************/
/*User IPC System Calls*/
/***********************/
int sys_ipc_connect(uint32 ownerID, char *mailboxName, uint8 type)
{
  801fc5:	55                   	push   %ebp
  801fc6:	89 e5                	mov    %esp,%ebp
  801fc8:	83 ec 18             	sub    $0x18,%esp
  801fcb:	8b 45 10             	mov    0x10(%ebp),%eax
  801fce:	88 45 f4             	mov    %al,-0xc(%ebp)
	return syscall(SYS_ipc_connect, ownerID, (uint32)mailboxName, (uint32)type, 0, 0);
  801fd1:	0f b6 55 f4          	movzbl -0xc(%ebp),%edx
  801fd5:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fd8:	83 ec 08             	sub    $0x8,%esp
  801fdb:	6a 00                	push   $0x0
  801fdd:	6a 00                	push   $0x0
  801fdf:	52                   	push   %edx
  801fe0:	50                   	push   %eax
  801fe1:	ff 75 08             	pushl  0x8(%ebp)
  801fe4:	6a 2c                	push   $0x2c
  801fe6:	e8 20 f7 ff ff       	call   80170b <syscall>
  801feb:	83 c4 20             	add    $0x20,%esp
}
  801fee:	c9                   	leave  
  801fef:	c3                   	ret    

00801ff0 <sys_ipc_disconnect>:
int sys_ipc_disconnect(uint32 mailboxHandle)
{
  801ff0:	55                   	push   %ebp
  801ff1:	89 e5                	mov    %esp,%ebp
  801ff3:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_disconnect, mailboxHandle, 0, 0, 0, 0);
  801ff6:	83 ec 08             	sub    $0x8,%esp
  801ff9:	6a 00                	push   $0x0
  801ffb:	6a 00                	push   $0x0
  801ffd:	6a 00                	push   $0x0
  801fff:	6a 00                	push   $0x0
  802001:	ff 75 08             	pushl  0x8(%ebp)
  802004:	6a 2d                	push   $0x2d
  802006:	e8 00 f7 ff ff       	call   80170b <syscall>
  80200b:	83 c4 20             	add    $0x20,%esp
}
  80200e:	c9                   	leave  
  80200f:	c3                   	ret    

00802010 <sys_ipc_create_mailbox>:
int sys_ipc_create_mailbox(char *mailboxName)
{
  802010:	55                   	push   %ebp
  802011:	89 e5                	mov    %esp,%ebp
  802013:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_create_mailbox, (uint32)mailboxName, 0, 0, 0, 0);
  802016:	8b 45 08             	mov    0x8(%ebp),%eax
  802019:	83 ec 08             	sub    $0x8,%esp
  80201c:	6a 00                	push   $0x0
  80201e:	6a 00                	push   $0x0
  802020:	6a 00                	push   $0x0
  802022:	6a 00                	push   $0x0
  802024:	50                   	push   %eax
  802025:	6a 2e                	push   $0x2e
  802027:	e8 df f6 ff ff       	call   80170b <syscall>
  80202c:	83 c4 20             	add    $0x20,%esp
}
  80202f:	c9                   	leave  
  802030:	c3                   	ret    

00802031 <sys_ipc_delete_mailbox>:
int sys_ipc_delete_mailbox(uint32 mailboxHandle)
{
  802031:	55                   	push   %ebp
  802032:	89 e5                	mov    %esp,%ebp
  802034:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_delete_mailbox, mailboxHandle, 0, 0, 0, 0);
  802037:	83 ec 08             	sub    $0x8,%esp
  80203a:	6a 00                	push   $0x0
  80203c:	6a 00                	push   $0x0
  80203e:	6a 00                	push   $0x0
  802040:	6a 00                	push   $0x0
  802042:	ff 75 08             	pushl  0x8(%ebp)
  802045:	6a 2f                	push   $0x2f
  802047:	e8 bf f6 ff ff       	call   80170b <syscall>
  80204c:	83 c4 20             	add    $0x20,%esp
}
  80204f:	c9                   	leave  
  802050:	c3                   	ret    

00802051 <sys_ipc_send>:
int sys_ipc_send(uint32 destMailboxHandle, struct Message *msg)
{
  802051:	55                   	push   %ebp
  802052:	89 e5                	mov    %esp,%ebp
  802054:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_send, destMailboxHandle, (uint32)msg, 0, 0, 0);
  802057:	8b 45 0c             	mov    0xc(%ebp),%eax
  80205a:	83 ec 08             	sub    $0x8,%esp
  80205d:	6a 00                	push   $0x0
  80205f:	6a 00                	push   $0x0
  802061:	6a 00                	push   $0x0
  802063:	50                   	push   %eax
  802064:	ff 75 08             	pushl  0x8(%ebp)
  802067:	6a 30                	push   $0x30
  802069:	e8 9d f6 ff ff       	call   80170b <syscall>
  80206e:	83 c4 20             	add    $0x20,%esp
}
  802071:	c9                   	leave  
  802072:	c3                   	ret    

00802073 <sys_ipc_receive>:
int sys_ipc_receive(uint32 srcMailboxHandle, struct Message *msg)
{
  802073:	55                   	push   %ebp
  802074:	89 e5                	mov    %esp,%ebp
  802076:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_receive, srcMailboxHandle, (uint32)msg, 0, 0, 0);
  802079:	8b 45 0c             	mov    0xc(%ebp),%eax
  80207c:	83 ec 08             	sub    $0x8,%esp
  80207f:	6a 00                	push   $0x0
  802081:	6a 00                	push   $0x0
  802083:	6a 00                	push   $0x0
  802085:	50                   	push   %eax
  802086:	ff 75 08             	pushl  0x8(%ebp)
  802089:	6a 31                	push   $0x31
  80208b:	e8 7b f6 ff ff       	call   80170b <syscall>
  802090:	83 c4 20             	add    $0x20,%esp
}
  802093:	c9                   	leave  
  802094:	c3                   	ret    

00802095 <sys_ipc_broadcast>:
int sys_ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  802095:	55                   	push   %ebp
  802096:	89 e5                	mov    %esp,%ebp
  802098:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_broadcast, destMailboxHandle, (uint32)msg, 0, 0, 0);
  80209b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80209e:	83 ec 08             	sub    $0x8,%esp
  8020a1:	6a 00                	push   $0x0
  8020a3:	6a 00                	push   $0x0
  8020a5:	6a 00                	push   $0x0
  8020a7:	50                   	push   %eax
  8020a8:	ff 75 08             	pushl  0x8(%ebp)
  8020ab:	6a 32                	push   $0x32
  8020ad:	e8 59 f6 ff ff       	call   80170b <syscall>
  8020b2:	83 c4 20             	add    $0x20,%esp
}
  8020b5:	c9                   	leave  
  8020b6:	c3                   	ret    
  8020b7:	90                   	nop

008020b8 <__udivdi3>:
  8020b8:	55                   	push   %ebp
  8020b9:	57                   	push   %edi
  8020ba:	56                   	push   %esi
  8020bb:	53                   	push   %ebx
  8020bc:	83 ec 1c             	sub    $0x1c,%esp
  8020bf:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8020c3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8020c7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8020cb:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8020cf:	89 ca                	mov    %ecx,%edx
  8020d1:	89 f8                	mov    %edi,%eax
  8020d3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8020d7:	85 f6                	test   %esi,%esi
  8020d9:	75 2d                	jne    802108 <__udivdi3+0x50>
  8020db:	39 cf                	cmp    %ecx,%edi
  8020dd:	77 65                	ja     802144 <__udivdi3+0x8c>
  8020df:	89 fd                	mov    %edi,%ebp
  8020e1:	85 ff                	test   %edi,%edi
  8020e3:	75 0b                	jne    8020f0 <__udivdi3+0x38>
  8020e5:	b8 01 00 00 00       	mov    $0x1,%eax
  8020ea:	31 d2                	xor    %edx,%edx
  8020ec:	f7 f7                	div    %edi
  8020ee:	89 c5                	mov    %eax,%ebp
  8020f0:	31 d2                	xor    %edx,%edx
  8020f2:	89 c8                	mov    %ecx,%eax
  8020f4:	f7 f5                	div    %ebp
  8020f6:	89 c1                	mov    %eax,%ecx
  8020f8:	89 d8                	mov    %ebx,%eax
  8020fa:	f7 f5                	div    %ebp
  8020fc:	89 cf                	mov    %ecx,%edi
  8020fe:	89 fa                	mov    %edi,%edx
  802100:	83 c4 1c             	add    $0x1c,%esp
  802103:	5b                   	pop    %ebx
  802104:	5e                   	pop    %esi
  802105:	5f                   	pop    %edi
  802106:	5d                   	pop    %ebp
  802107:	c3                   	ret    
  802108:	39 ce                	cmp    %ecx,%esi
  80210a:	77 28                	ja     802134 <__udivdi3+0x7c>
  80210c:	0f bd fe             	bsr    %esi,%edi
  80210f:	83 f7 1f             	xor    $0x1f,%edi
  802112:	75 40                	jne    802154 <__udivdi3+0x9c>
  802114:	39 ce                	cmp    %ecx,%esi
  802116:	72 0a                	jb     802122 <__udivdi3+0x6a>
  802118:	3b 44 24 08          	cmp    0x8(%esp),%eax
  80211c:	0f 87 9e 00 00 00    	ja     8021c0 <__udivdi3+0x108>
  802122:	b8 01 00 00 00       	mov    $0x1,%eax
  802127:	89 fa                	mov    %edi,%edx
  802129:	83 c4 1c             	add    $0x1c,%esp
  80212c:	5b                   	pop    %ebx
  80212d:	5e                   	pop    %esi
  80212e:	5f                   	pop    %edi
  80212f:	5d                   	pop    %ebp
  802130:	c3                   	ret    
  802131:	8d 76 00             	lea    0x0(%esi),%esi
  802134:	31 ff                	xor    %edi,%edi
  802136:	31 c0                	xor    %eax,%eax
  802138:	89 fa                	mov    %edi,%edx
  80213a:	83 c4 1c             	add    $0x1c,%esp
  80213d:	5b                   	pop    %ebx
  80213e:	5e                   	pop    %esi
  80213f:	5f                   	pop    %edi
  802140:	5d                   	pop    %ebp
  802141:	c3                   	ret    
  802142:	66 90                	xchg   %ax,%ax
  802144:	89 d8                	mov    %ebx,%eax
  802146:	f7 f7                	div    %edi
  802148:	31 ff                	xor    %edi,%edi
  80214a:	89 fa                	mov    %edi,%edx
  80214c:	83 c4 1c             	add    $0x1c,%esp
  80214f:	5b                   	pop    %ebx
  802150:	5e                   	pop    %esi
  802151:	5f                   	pop    %edi
  802152:	5d                   	pop    %ebp
  802153:	c3                   	ret    
  802154:	bd 20 00 00 00       	mov    $0x20,%ebp
  802159:	89 eb                	mov    %ebp,%ebx
  80215b:	29 fb                	sub    %edi,%ebx
  80215d:	89 f9                	mov    %edi,%ecx
  80215f:	d3 e6                	shl    %cl,%esi
  802161:	89 c5                	mov    %eax,%ebp
  802163:	88 d9                	mov    %bl,%cl
  802165:	d3 ed                	shr    %cl,%ebp
  802167:	89 e9                	mov    %ebp,%ecx
  802169:	09 f1                	or     %esi,%ecx
  80216b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80216f:	89 f9                	mov    %edi,%ecx
  802171:	d3 e0                	shl    %cl,%eax
  802173:	89 c5                	mov    %eax,%ebp
  802175:	89 d6                	mov    %edx,%esi
  802177:	88 d9                	mov    %bl,%cl
  802179:	d3 ee                	shr    %cl,%esi
  80217b:	89 f9                	mov    %edi,%ecx
  80217d:	d3 e2                	shl    %cl,%edx
  80217f:	8b 44 24 08          	mov    0x8(%esp),%eax
  802183:	88 d9                	mov    %bl,%cl
  802185:	d3 e8                	shr    %cl,%eax
  802187:	09 c2                	or     %eax,%edx
  802189:	89 d0                	mov    %edx,%eax
  80218b:	89 f2                	mov    %esi,%edx
  80218d:	f7 74 24 0c          	divl   0xc(%esp)
  802191:	89 d6                	mov    %edx,%esi
  802193:	89 c3                	mov    %eax,%ebx
  802195:	f7 e5                	mul    %ebp
  802197:	39 d6                	cmp    %edx,%esi
  802199:	72 19                	jb     8021b4 <__udivdi3+0xfc>
  80219b:	74 0b                	je     8021a8 <__udivdi3+0xf0>
  80219d:	89 d8                	mov    %ebx,%eax
  80219f:	31 ff                	xor    %edi,%edi
  8021a1:	e9 58 ff ff ff       	jmp    8020fe <__udivdi3+0x46>
  8021a6:	66 90                	xchg   %ax,%ax
  8021a8:	8b 54 24 08          	mov    0x8(%esp),%edx
  8021ac:	89 f9                	mov    %edi,%ecx
  8021ae:	d3 e2                	shl    %cl,%edx
  8021b0:	39 c2                	cmp    %eax,%edx
  8021b2:	73 e9                	jae    80219d <__udivdi3+0xe5>
  8021b4:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8021b7:	31 ff                	xor    %edi,%edi
  8021b9:	e9 40 ff ff ff       	jmp    8020fe <__udivdi3+0x46>
  8021be:	66 90                	xchg   %ax,%ax
  8021c0:	31 c0                	xor    %eax,%eax
  8021c2:	e9 37 ff ff ff       	jmp    8020fe <__udivdi3+0x46>
  8021c7:	90                   	nop

008021c8 <__umoddi3>:
  8021c8:	55                   	push   %ebp
  8021c9:	57                   	push   %edi
  8021ca:	56                   	push   %esi
  8021cb:	53                   	push   %ebx
  8021cc:	83 ec 1c             	sub    $0x1c,%esp
  8021cf:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8021d3:	8b 74 24 34          	mov    0x34(%esp),%esi
  8021d7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8021db:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8021df:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8021e3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8021e7:	89 f3                	mov    %esi,%ebx
  8021e9:	89 fa                	mov    %edi,%edx
  8021eb:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8021ef:	89 34 24             	mov    %esi,(%esp)
  8021f2:	85 c0                	test   %eax,%eax
  8021f4:	75 1a                	jne    802210 <__umoddi3+0x48>
  8021f6:	39 f7                	cmp    %esi,%edi
  8021f8:	0f 86 a2 00 00 00    	jbe    8022a0 <__umoddi3+0xd8>
  8021fe:	89 c8                	mov    %ecx,%eax
  802200:	89 f2                	mov    %esi,%edx
  802202:	f7 f7                	div    %edi
  802204:	89 d0                	mov    %edx,%eax
  802206:	31 d2                	xor    %edx,%edx
  802208:	83 c4 1c             	add    $0x1c,%esp
  80220b:	5b                   	pop    %ebx
  80220c:	5e                   	pop    %esi
  80220d:	5f                   	pop    %edi
  80220e:	5d                   	pop    %ebp
  80220f:	c3                   	ret    
  802210:	39 f0                	cmp    %esi,%eax
  802212:	0f 87 ac 00 00 00    	ja     8022c4 <__umoddi3+0xfc>
  802218:	0f bd e8             	bsr    %eax,%ebp
  80221b:	83 f5 1f             	xor    $0x1f,%ebp
  80221e:	0f 84 ac 00 00 00    	je     8022d0 <__umoddi3+0x108>
  802224:	bf 20 00 00 00       	mov    $0x20,%edi
  802229:	29 ef                	sub    %ebp,%edi
  80222b:	89 fe                	mov    %edi,%esi
  80222d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802231:	89 e9                	mov    %ebp,%ecx
  802233:	d3 e0                	shl    %cl,%eax
  802235:	89 d7                	mov    %edx,%edi
  802237:	89 f1                	mov    %esi,%ecx
  802239:	d3 ef                	shr    %cl,%edi
  80223b:	09 c7                	or     %eax,%edi
  80223d:	89 e9                	mov    %ebp,%ecx
  80223f:	d3 e2                	shl    %cl,%edx
  802241:	89 14 24             	mov    %edx,(%esp)
  802244:	89 d8                	mov    %ebx,%eax
  802246:	d3 e0                	shl    %cl,%eax
  802248:	89 c2                	mov    %eax,%edx
  80224a:	8b 44 24 08          	mov    0x8(%esp),%eax
  80224e:	d3 e0                	shl    %cl,%eax
  802250:	89 44 24 04          	mov    %eax,0x4(%esp)
  802254:	8b 44 24 08          	mov    0x8(%esp),%eax
  802258:	89 f1                	mov    %esi,%ecx
  80225a:	d3 e8                	shr    %cl,%eax
  80225c:	09 d0                	or     %edx,%eax
  80225e:	d3 eb                	shr    %cl,%ebx
  802260:	89 da                	mov    %ebx,%edx
  802262:	f7 f7                	div    %edi
  802264:	89 d3                	mov    %edx,%ebx
  802266:	f7 24 24             	mull   (%esp)
  802269:	89 c6                	mov    %eax,%esi
  80226b:	89 d1                	mov    %edx,%ecx
  80226d:	39 d3                	cmp    %edx,%ebx
  80226f:	0f 82 87 00 00 00    	jb     8022fc <__umoddi3+0x134>
  802275:	0f 84 91 00 00 00    	je     80230c <__umoddi3+0x144>
  80227b:	8b 54 24 04          	mov    0x4(%esp),%edx
  80227f:	29 f2                	sub    %esi,%edx
  802281:	19 cb                	sbb    %ecx,%ebx
  802283:	89 d8                	mov    %ebx,%eax
  802285:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802289:	d3 e0                	shl    %cl,%eax
  80228b:	89 e9                	mov    %ebp,%ecx
  80228d:	d3 ea                	shr    %cl,%edx
  80228f:	09 d0                	or     %edx,%eax
  802291:	89 e9                	mov    %ebp,%ecx
  802293:	d3 eb                	shr    %cl,%ebx
  802295:	89 da                	mov    %ebx,%edx
  802297:	83 c4 1c             	add    $0x1c,%esp
  80229a:	5b                   	pop    %ebx
  80229b:	5e                   	pop    %esi
  80229c:	5f                   	pop    %edi
  80229d:	5d                   	pop    %ebp
  80229e:	c3                   	ret    
  80229f:	90                   	nop
  8022a0:	89 fd                	mov    %edi,%ebp
  8022a2:	85 ff                	test   %edi,%edi
  8022a4:	75 0b                	jne    8022b1 <__umoddi3+0xe9>
  8022a6:	b8 01 00 00 00       	mov    $0x1,%eax
  8022ab:	31 d2                	xor    %edx,%edx
  8022ad:	f7 f7                	div    %edi
  8022af:	89 c5                	mov    %eax,%ebp
  8022b1:	89 f0                	mov    %esi,%eax
  8022b3:	31 d2                	xor    %edx,%edx
  8022b5:	f7 f5                	div    %ebp
  8022b7:	89 c8                	mov    %ecx,%eax
  8022b9:	f7 f5                	div    %ebp
  8022bb:	89 d0                	mov    %edx,%eax
  8022bd:	e9 44 ff ff ff       	jmp    802206 <__umoddi3+0x3e>
  8022c2:	66 90                	xchg   %ax,%ax
  8022c4:	89 c8                	mov    %ecx,%eax
  8022c6:	89 f2                	mov    %esi,%edx
  8022c8:	83 c4 1c             	add    $0x1c,%esp
  8022cb:	5b                   	pop    %ebx
  8022cc:	5e                   	pop    %esi
  8022cd:	5f                   	pop    %edi
  8022ce:	5d                   	pop    %ebp
  8022cf:	c3                   	ret    
  8022d0:	3b 04 24             	cmp    (%esp),%eax
  8022d3:	72 06                	jb     8022db <__umoddi3+0x113>
  8022d5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8022d9:	77 0f                	ja     8022ea <__umoddi3+0x122>
  8022db:	89 f2                	mov    %esi,%edx
  8022dd:	29 f9                	sub    %edi,%ecx
  8022df:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8022e3:	89 14 24             	mov    %edx,(%esp)
  8022e6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8022ea:	8b 44 24 04          	mov    0x4(%esp),%eax
  8022ee:	8b 14 24             	mov    (%esp),%edx
  8022f1:	83 c4 1c             	add    $0x1c,%esp
  8022f4:	5b                   	pop    %ebx
  8022f5:	5e                   	pop    %esi
  8022f6:	5f                   	pop    %edi
  8022f7:	5d                   	pop    %ebp
  8022f8:	c3                   	ret    
  8022f9:	8d 76 00             	lea    0x0(%esi),%esi
  8022fc:	2b 04 24             	sub    (%esp),%eax
  8022ff:	19 fa                	sbb    %edi,%edx
  802301:	89 d1                	mov    %edx,%ecx
  802303:	89 c6                	mov    %eax,%esi
  802305:	e9 71 ff ff ff       	jmp    80227b <__umoddi3+0xb3>
  80230a:	66 90                	xchg   %ax,%ax
  80230c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802310:	72 ea                	jb     8022fc <__umoddi3+0x134>
  802312:	89 d9                	mov    %ebx,%ecx
  802314:	e9 62 ff ff ff       	jmp    80227b <__umoddi3+0xb3>
