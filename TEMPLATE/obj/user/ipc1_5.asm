
obj/user/ipc1_5:     file format elf32-i386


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
  800031:	e8 b4 02 00 00       	call   8002ea <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#include <inc/lib.h>
extern volatile bool printStats;

#define NUM_OF_SENDERS 200
void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	81 ec e8 04 00 00    	sub    $0x4e8,%esp
	printStats = 0;
  800041:	c7 05 00 30 80 00 00 	movl   $0x0,0x803000
  800048:	00 00 00 
	rsttst();
  80004b:	e8 58 1a 00 00       	call   801aa8 <rsttst>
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
  800064:	e8 f9 13 00 00       	call   801462 <ltostr>
  800069:	83 c4 10             	add    $0x10,%esp

	//Load & Run One Receiver + Many Senders
	cprintf_colored(TEXT_cyan, "%~\n1. Load & Run One Receiver + Many Senders\n") ;
  80006c:	83 ec 08             	sub    $0x8,%esp
  80006f:	68 40 23 80 00       	push   $0x802340
  800074:	6a 03                	push   $0x3
  800076:	e8 e6 07 00 00       	call   800861 <cprintf_colored>
  80007b:	83 c4 10             	add    $0x10,%esp
	int32 envIdSenders[NUM_OF_SENDERS];
	for (int i = 0; i < NUM_OF_SENDERS; ++i)
  80007e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800085:	eb 79                	jmp    800100 <_main+0xc8>
	{
		envIdSenders[i] = sys_create_env("ipc1_sender1", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size) ,(myEnv->percentage_of_WS_pages_to_be_removed));
  800087:	a1 20 30 80 00       	mov    0x803020,%eax
  80008c:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  800092:	a1 20 30 80 00       	mov    0x803020,%eax
  800097:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  80009d:	a1 20 30 80 00       	mov    0x803020,%eax
  8000a2:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  8000a8:	51                   	push   %ecx
  8000a9:	52                   	push   %edx
  8000aa:	50                   	push   %eax
  8000ab:	68 6e 23 80 00       	push   $0x80236e
  8000b0:	e8 dd 18 00 00       	call   801992 <sys_create_env>
  8000b5:	83 c4 10             	add    $0x10,%esp
  8000b8:	89 c2                	mov    %eax,%edx
  8000ba:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8000bd:	89 94 85 84 fc ff ff 	mov    %edx,-0x37c(%ebp,%eax,4)
		if (envIdSenders[i] == E_ENV_CREATION_ERROR)
  8000c4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8000c7:	8b 84 85 84 fc ff ff 	mov    -0x37c(%ebp,%eax,4),%eax
  8000ce:	83 f8 ee             	cmp    $0xffffffee,%eax
  8000d1:	75 14                	jne    8000e7 <_main+0xaf>
			panic("NO AVAILABLE ENVs...");
  8000d3:	83 ec 04             	sub    $0x4,%esp
  8000d6:	68 7b 23 80 00       	push   $0x80237b
  8000db:	6a 1d                	push   $0x1d
  8000dd:	68 90 23 80 00       	push   $0x802390
  8000e2:	e8 7f 04 00 00       	call   800566 <_panic>
		sys_run_env(envIdSenders[i]);
  8000e7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8000ea:	8b 84 85 84 fc ff ff 	mov    -0x37c(%ebp,%eax,4),%eax
  8000f1:	83 ec 0c             	sub    $0xc,%esp
  8000f4:	50                   	push   %eax
  8000f5:	e8 b6 18 00 00       	call   8019b0 <sys_run_env>
  8000fa:	83 c4 10             	add    $0x10,%esp
	ltostr(envID, myID);

	//Load & Run One Receiver + Many Senders
	cprintf_colored(TEXT_cyan, "%~\n1. Load & Run One Receiver + Many Senders\n") ;
	int32 envIdSenders[NUM_OF_SENDERS];
	for (int i = 0; i < NUM_OF_SENDERS; ++i)
  8000fd:	ff 45 f4             	incl   -0xc(%ebp)
  800100:	81 7d f4 c7 00 00 00 	cmpl   $0xc7,-0xc(%ebp)
  800107:	0f 8e 7a ff ff ff    	jle    800087 <_main+0x4f>
		envIdSenders[i] = sys_create_env("ipc1_sender1", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size) ,(myEnv->percentage_of_WS_pages_to_be_removed));
		if (envIdSenders[i] == E_ENV_CREATION_ERROR)
			panic("NO AVAILABLE ENVs...");
		sys_run_env(envIdSenders[i]);
	}
	int32 envIdReceiver = sys_create_env("ipc1_receiver1", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size) ,(myEnv->percentage_of_WS_pages_to_be_removed));
  80010d:	a1 20 30 80 00       	mov    0x803020,%eax
  800112:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  800118:	a1 20 30 80 00       	mov    0x803020,%eax
  80011d:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  800123:	a1 20 30 80 00       	mov    0x803020,%eax
  800128:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  80012e:	51                   	push   %ecx
  80012f:	52                   	push   %edx
  800130:	50                   	push   %eax
  800131:	68 9e 23 80 00       	push   $0x80239e
  800136:	e8 57 18 00 00       	call   801992 <sys_create_env>
  80013b:	83 c4 10             	add    $0x10,%esp
  80013e:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if (envIdReceiver == E_ENV_CREATION_ERROR)
  800141:	83 7d e8 ee          	cmpl   $0xffffffee,-0x18(%ebp)
  800145:	75 14                	jne    80015b <_main+0x123>
		panic("NO AVAILABLE ENVs...");
  800147:	83 ec 04             	sub    $0x4,%esp
  80014a:	68 7b 23 80 00       	push   $0x80237b
  80014f:	6a 22                	push   $0x22
  800151:	68 90 23 80 00       	push   $0x802390
  800156:	e8 0b 04 00 00       	call   800566 <_panic>
	sys_run_env(envIdReceiver);
  80015b:	83 ec 0c             	sub    $0xc,%esp
  80015e:	ff 75 e8             	pushl  -0x18(%ebp)
  800161:	e8 4a 18 00 00       	call   8019b0 <sys_run_env>
  800166:	83 c4 10             	add    $0x10,%esp

	//Send receiverID to all senders
	cprintf_colored(TEXT_cyan, "%~\n2. Send receiverID to all senders\n") ;
  800169:	83 ec 08             	sub    $0x8,%esp
  80016c:	68 b0 23 80 00       	push   $0x8023b0
  800171:	6a 03                	push   $0x3
  800173:	e8 e9 06 00 00       	call   800861 <cprintf_colored>
  800178:	83 c4 10             	add    $0x10,%esp
	char receiverID[NAMELEN];
	ltostr(envIdReceiver, receiverID);
  80017b:	83 ec 08             	sub    $0x8,%esp
  80017e:	8d 85 44 fc ff ff    	lea    -0x3bc(%ebp),%eax
  800184:	50                   	push   %eax
  800185:	ff 75 e8             	pushl  -0x18(%ebp)
  800188:	e8 d5 12 00 00       	call   801462 <ltostr>
  80018d:	83 c4 10             	add    $0x10,%esp
	struct Message msg1 ;
	ret = ipc_create_data_message((uint8*)receiverID, strlen(receiverID), &msg1);
  800190:	83 ec 0c             	sub    $0xc,%esp
  800193:	8d 85 44 fc ff ff    	lea    -0x3bc(%ebp),%eax
  800199:	50                   	push   %eax
  80019a:	e8 6e 0d 00 00       	call   800f0d <strlen>
  80019f:	83 c4 10             	add    $0x10,%esp
  8001a2:	0f b7 c0             	movzwl %ax,%eax
  8001a5:	83 ec 04             	sub    $0x4,%esp
  8001a8:	8d 95 b1 fb ff ff    	lea    -0x44f(%ebp),%edx
  8001ae:	52                   	push   %edx
  8001af:	50                   	push   %eax
  8001b0:	8d 85 44 fc ff ff    	lea    -0x3bc(%ebp),%eax
  8001b6:	50                   	push   %eax
  8001b7:	e8 d0 1a 00 00       	call   801c8c <ipc_create_data_message>
  8001bc:	83 c4 10             	add    $0x10,%esp
  8001bf:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (ret != 0)
  8001c2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8001c6:	74 14                	je     8001dc <_main+0x1a4>
		panic("Failed to create the message");
  8001c8:	83 ec 04             	sub    $0x4,%esp
  8001cb:	68 d6 23 80 00       	push   $0x8023d6
  8001d0:	6a 2c                	push   $0x2c
  8001d2:	68 90 23 80 00       	push   $0x802390
  8001d7:	e8 8a 03 00 00       	call   800566 <_panic>

	msg1.senderID = envID;
  8001dc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8001df:	89 85 b1 fb ff ff    	mov    %eax,-0x44f(%ebp)
	for (int i = 0; i < NUM_OF_SENDERS; ++i)
  8001e5:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8001ec:	eb 44                	jmp    800232 <_main+0x1fa>
	{
		msg1.receiverID = envIdSenders[i];
  8001ee:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8001f1:	8b 84 85 84 fc ff ff 	mov    -0x37c(%ebp,%eax,4),%eax
  8001f8:	89 85 b5 fb ff ff    	mov    %eax,-0x44b(%ebp)
		ret = ipc_send(0, &msg1);
  8001fe:	83 ec 08             	sub    $0x8,%esp
  800201:	8d 85 b1 fb ff ff    	lea    -0x44f(%ebp),%eax
  800207:	50                   	push   %eax
  800208:	6a 00                	push   $0x0
  80020a:	e8 01 1b 00 00       	call   801d10 <ipc_send>
  80020f:	83 c4 10             	add    $0x10,%esp
  800212:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if (ret != 0)
  800215:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800219:	74 14                	je     80022f <_main+0x1f7>
			panic("Failed to send the message");
  80021b:	83 ec 04             	sub    $0x4,%esp
  80021e:	68 f3 23 80 00       	push   $0x8023f3
  800223:	6a 34                	push   $0x34
  800225:	68 90 23 80 00       	push   $0x802390
  80022a:	e8 37 03 00 00       	call   800566 <_panic>
	ret = ipc_create_data_message((uint8*)receiverID, strlen(receiverID), &msg1);
	if (ret != 0)
		panic("Failed to create the message");

	msg1.senderID = envID;
	for (int i = 0; i < NUM_OF_SENDERS; ++i)
  80022f:	ff 45 f0             	incl   -0x10(%ebp)
  800232:	81 7d f0 c7 00 00 00 	cmpl   $0xc7,-0x10(%ebp)
  800239:	7e b3                	jle    8001ee <_main+0x1b6>
		if (ret != 0)
			panic("Failed to send the message");
	}

	//Wait until all senders send their messages to receiver
	cprintf_colored(TEXT_cyan, "%~\n3. Wait until all senders send their messages to receiver\n") ;
  80023b:	83 ec 08             	sub    $0x8,%esp
  80023e:	68 10 24 80 00       	push   $0x802410
  800243:	6a 03                	push   $0x3
  800245:	e8 17 06 00 00       	call   800861 <cprintf_colored>
  80024a:	83 c4 10             	add    $0x10,%esp
	while (gettst() != NUM_OF_SENDERS);
  80024d:	90                   	nop
  80024e:	e8 cf 18 00 00       	call   801b22 <gettst>
  800253:	3d c8 00 00 00       	cmp    $0xc8,%eax
  800258:	75 f4                	jne    80024e <_main+0x216>

	//Send a NULL message to the receiver
	cprintf_colored(TEXT_cyan, "%~\n4. Send a NULL message to the receiver\n") ;
  80025a:	83 ec 08             	sub    $0x8,%esp
  80025d:	68 50 24 80 00       	push   $0x802450
  800262:	6a 03                	push   $0x3
  800264:	e8 f8 05 00 00       	call   800861 <cprintf_colored>
  800269:	83 c4 10             	add    $0x10,%esp
	struct Message msg2 ;
	msg2.type = MSG_NULL ;
  80026c:	c6 85 26 fb ff ff 02 	movb   $0x2,-0x4da(%ebp)
	msg2.senderID = envID;
  800273:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800276:	89 85 1e fb ff ff    	mov    %eax,-0x4e2(%ebp)
	msg2.receiverID = envIdReceiver;
  80027c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80027f:	89 85 22 fb ff ff    	mov    %eax,-0x4de(%ebp)
	{
		ret = ipc_send(0, &msg2);
  800285:	83 ec 08             	sub    $0x8,%esp
  800288:	8d 85 1e fb ff ff    	lea    -0x4e2(%ebp),%eax
  80028e:	50                   	push   %eax
  80028f:	6a 00                	push   $0x0
  800291:	e8 7a 1a 00 00       	call   801d10 <ipc_send>
  800296:	83 c4 10             	add    $0x10,%esp
  800299:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if (ret != 0)
  80029c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8002a0:	74 14                	je     8002b6 <_main+0x27e>
			panic("Failed to send the message");
  8002a2:	83 ec 04             	sub    $0x4,%esp
  8002a5:	68 f3 23 80 00       	push   $0x8023f3
  8002aa:	6a 44                	push   $0x44
  8002ac:	68 90 23 80 00       	push   $0x802390
  8002b1:	e8 b0 02 00 00       	call   800566 <_panic>
	}

	//Wait until acknowledgment from the receiver
	cprintf_colored(TEXT_cyan, "%~\n5. Wait until acknowledgment from the receiver\n") ;
  8002b6:	83 ec 08             	sub    $0x8,%esp
  8002b9:	68 7c 24 80 00       	push   $0x80247c
  8002be:	6a 03                	push   $0x3
  8002c0:	e8 9c 05 00 00       	call   800861 <cprintf_colored>
  8002c5:	83 c4 10             	add    $0x10,%esp
	while (gettst() != NUM_OF_SENDERS + 1);
  8002c8:	90                   	nop
  8002c9:	e8 54 18 00 00       	call   801b22 <gettst>
  8002ce:	3d c9 00 00 00       	cmp    $0xc9,%eax
  8002d3:	75 f4                	jne    8002c9 <_main+0x291>

	cprintf_colored(TEXT_light_green, "Congratulations!! IPC#1 M-1 model with blocking sender & receiver is completed successfully!!\n\n\n");
  8002d5:	83 ec 08             	sub    $0x8,%esp
  8002d8:	68 b0 24 80 00       	push   $0x8024b0
  8002dd:	6a 0a                	push   $0xa
  8002df:	e8 7d 05 00 00       	call   800861 <cprintf_colored>
  8002e4:	83 c4 10             	add    $0x10,%esp

}
  8002e7:	90                   	nop
  8002e8:	c9                   	leave  
  8002e9:	c3                   	ret    

008002ea <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8002ea:	55                   	push   %ebp
  8002eb:	89 e5                	mov    %esp,%ebp
  8002ed:	57                   	push   %edi
  8002ee:	56                   	push   %esi
  8002ef:	53                   	push   %ebx
  8002f0:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8002f6:	e8 05 17 00 00       	call   801a00 <sys_getenvindex>
  8002fb:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8002fe:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800301:	89 d0                	mov    %edx,%eax
  800303:	c1 e0 03             	shl    $0x3,%eax
  800306:	01 d0                	add    %edx,%eax
  800308:	c1 e0 05             	shl    $0x5,%eax
  80030b:	01 d0                	add    %edx,%eax
  80030d:	c1 e0 04             	shl    $0x4,%eax
  800310:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800315:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80031a:	a1 20 30 80 00       	mov    0x803020,%eax
  80031f:	8a 40 10             	mov    0x10(%eax),%al
  800322:	84 c0                	test   %al,%al
  800324:	74 0d                	je     800333 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800326:	a1 20 30 80 00       	mov    0x803020,%eax
  80032b:	83 c0 10             	add    $0x10,%eax
  80032e:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800333:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800337:	7e 0a                	jle    800343 <libmain+0x59>
		binaryname = argv[0];
  800339:	8b 45 0c             	mov    0xc(%ebp),%eax
  80033c:	8b 00                	mov    (%eax),%eax
  80033e:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  800343:	83 ec 08             	sub    $0x8,%esp
  800346:	ff 75 0c             	pushl  0xc(%ebp)
  800349:	ff 75 08             	pushl  0x8(%ebp)
  80034c:	e8 e7 fc ff ff       	call   800038 <_main>
  800351:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800354:	a1 00 30 80 00       	mov    0x803000,%eax
  800359:	85 c0                	test   %eax,%eax
  80035b:	0f 84 d3 01 00 00    	je     800534 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800361:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800367:	bb 8f 26 80 00       	mov    $0x80268f,%ebx
  80036c:	ba 0e 00 00 00       	mov    $0xe,%edx
  800371:	89 c7                	mov    %eax,%edi
  800373:	89 de                	mov    %ebx,%esi
  800375:	89 d1                	mov    %edx,%ecx
  800377:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800379:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80037f:	b9 56 00 00 00       	mov    $0x56,%ecx
  800384:	b0 00                	mov    $0x0,%al
  800386:	89 d7                	mov    %edx,%edi
  800388:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80038a:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800391:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800394:	83 ec 08             	sub    $0x8,%esp
  800397:	50                   	push   %eax
  800398:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80039e:	50                   	push   %eax
  80039f:	e8 5c 18 00 00       	call   801c00 <sys_utilities>
  8003a4:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8003a7:	e8 dc 13 00 00       	call   801788 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8003ac:	83 ec 0c             	sub    $0xc,%esp
  8003af:	68 2c 25 80 00       	push   $0x80252c
  8003b4:	e8 7b 04 00 00       	call   800834 <cprintf>
  8003b9:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8003bc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8003bf:	85 c0                	test   %eax,%eax
  8003c1:	74 58                	je     80041b <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8003c3:	e8 56 18 00 00       	call   801c1e <sys_get_optimal_num_faults>
  8003c8:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8003cb:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003d1:	bb f3 26 80 00       	mov    $0x8026f3,%ebx
  8003d6:	ba 11 00 00 00       	mov    $0x11,%edx
  8003db:	89 c7                	mov    %eax,%edi
  8003dd:	89 de                	mov    %ebx,%esi
  8003df:	89 d1                	mov    %edx,%ecx
  8003e1:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8003e3:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8003e6:	b9 53 00 00 00       	mov    $0x53,%ecx
  8003eb:	b0 00                	mov    $0x0,%al
  8003ed:	89 d7                	mov    %edx,%edi
  8003ef:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8003f1:	83 ec 08             	sub    $0x8,%esp
  8003f4:	ff 75 dc             	pushl  -0x24(%ebp)
  8003f7:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003fd:	50                   	push   %eax
  8003fe:	e8 fd 17 00 00       	call   801c00 <sys_utilities>
  800403:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800406:	83 ec 08             	sub    $0x8,%esp
  800409:	ff 75 dc             	pushl  -0x24(%ebp)
  80040c:	68 54 25 80 00       	push   $0x802554
  800411:	e8 1e 04 00 00       	call   800834 <cprintf>
  800416:	83 c4 10             	add    $0x10,%esp
  800419:	eb 59                	jmp    800474 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80041b:	a1 20 30 80 00       	mov    0x803020,%eax
  800420:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800426:	a1 20 30 80 00       	mov    0x803020,%eax
  80042b:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800431:	83 ec 04             	sub    $0x4,%esp
  800434:	52                   	push   %edx
  800435:	50                   	push   %eax
  800436:	68 78 25 80 00       	push   $0x802578
  80043b:	e8 f4 03 00 00       	call   800834 <cprintf>
  800440:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800443:	a1 20 30 80 00       	mov    0x803020,%eax
  800448:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  80044e:	a1 20 30 80 00       	mov    0x803020,%eax
  800453:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800459:	a1 20 30 80 00       	mov    0x803020,%eax
  80045e:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800464:	51                   	push   %ecx
  800465:	52                   	push   %edx
  800466:	50                   	push   %eax
  800467:	68 a4 25 80 00       	push   $0x8025a4
  80046c:	e8 c3 03 00 00       	call   800834 <cprintf>
  800471:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800474:	a1 20 30 80 00       	mov    0x803020,%eax
  800479:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  80047f:	83 ec 08             	sub    $0x8,%esp
  800482:	50                   	push   %eax
  800483:	68 01 26 80 00       	push   $0x802601
  800488:	e8 a7 03 00 00       	call   800834 <cprintf>
  80048d:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800490:	83 ec 0c             	sub    $0xc,%esp
  800493:	68 1a 26 80 00       	push   $0x80261a
  800498:	e8 97 03 00 00       	call   800834 <cprintf>
  80049d:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8004a0:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8004a7:	eb 28                	jmp    8004d1 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8004a9:	a1 20 30 80 00       	mov    0x803020,%eax
  8004ae:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8004b1:	81 c2 74 04 00 00    	add    $0x474,%edx
  8004b7:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8004ba:	83 ec 04             	sub    $0x4,%esp
  8004bd:	50                   	push   %eax
  8004be:	ff 75 e4             	pushl  -0x1c(%ebp)
  8004c1:	68 36 26 80 00       	push   $0x802636
  8004c6:	e8 69 03 00 00       	call   800834 <cprintf>
  8004cb:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8004ce:	ff 45 e4             	incl   -0x1c(%ebp)
  8004d1:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8004d5:	7e d2                	jle    8004a9 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8004d7:	83 ec 0c             	sub    $0xc,%esp
  8004da:	68 45 26 80 00       	push   $0x802645
  8004df:	e8 50 03 00 00       	call   800834 <cprintf>
  8004e4:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8004e7:	a1 20 30 80 00       	mov    0x803020,%eax
  8004ec:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8004f2:	83 ec 08             	sub    $0x8,%esp
  8004f5:	50                   	push   %eax
  8004f6:	68 4c 26 80 00       	push   $0x80264c
  8004fb:	e8 34 03 00 00       	call   800834 <cprintf>
  800500:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800503:	a1 20 30 80 00       	mov    0x803020,%eax
  800508:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  80050e:	83 ec 08             	sub    $0x8,%esp
  800511:	50                   	push   %eax
  800512:	68 6c 26 80 00       	push   $0x80266c
  800517:	e8 18 03 00 00       	call   800834 <cprintf>
  80051c:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80051f:	83 ec 0c             	sub    $0xc,%esp
  800522:	68 2c 25 80 00       	push   $0x80252c
  800527:	e8 08 03 00 00       	call   800834 <cprintf>
  80052c:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80052f:	e8 6e 12 00 00       	call   8017a2 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800534:	e8 1f 00 00 00       	call   800558 <exit>
}
  800539:	90                   	nop
  80053a:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80053d:	5b                   	pop    %ebx
  80053e:	5e                   	pop    %esi
  80053f:	5f                   	pop    %edi
  800540:	5d                   	pop    %ebp
  800541:	c3                   	ret    

00800542 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800542:	55                   	push   %ebp
  800543:	89 e5                	mov    %esp,%ebp
  800545:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800548:	83 ec 0c             	sub    $0xc,%esp
  80054b:	6a 00                	push   $0x0
  80054d:	e8 7a 14 00 00       	call   8019cc <sys_destroy_env>
  800552:	83 c4 10             	add    $0x10,%esp
}
  800555:	90                   	nop
  800556:	c9                   	leave  
  800557:	c3                   	ret    

00800558 <exit>:

void
exit(void)
{
  800558:	55                   	push   %ebp
  800559:	89 e5                	mov    %esp,%ebp
  80055b:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80055e:	e8 cf 14 00 00       	call   801a32 <sys_exit_env>
}
  800563:	90                   	nop
  800564:	c9                   	leave  
  800565:	c3                   	ret    

00800566 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800566:	55                   	push   %ebp
  800567:	89 e5                	mov    %esp,%ebp
  800569:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80056c:	8d 45 10             	lea    0x10(%ebp),%eax
  80056f:	83 c0 04             	add    $0x4,%eax
  800572:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800575:	a1 28 31 80 00       	mov    0x803128,%eax
  80057a:	85 c0                	test   %eax,%eax
  80057c:	74 16                	je     800594 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80057e:	a1 28 31 80 00       	mov    0x803128,%eax
  800583:	83 ec 08             	sub    $0x8,%esp
  800586:	50                   	push   %eax
  800587:	68 58 27 80 00       	push   $0x802758
  80058c:	e8 a3 02 00 00       	call   800834 <cprintf>
  800591:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800594:	a1 04 30 80 00       	mov    0x803004,%eax
  800599:	83 ec 0c             	sub    $0xc,%esp
  80059c:	ff 75 0c             	pushl  0xc(%ebp)
  80059f:	ff 75 08             	pushl  0x8(%ebp)
  8005a2:	50                   	push   %eax
  8005a3:	68 60 27 80 00       	push   $0x802760
  8005a8:	6a 74                	push   $0x74
  8005aa:	e8 b2 02 00 00       	call   800861 <cprintf_colored>
  8005af:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8005b2:	8b 45 10             	mov    0x10(%ebp),%eax
  8005b5:	83 ec 08             	sub    $0x8,%esp
  8005b8:	ff 75 f4             	pushl  -0xc(%ebp)
  8005bb:	50                   	push   %eax
  8005bc:	e8 04 02 00 00       	call   8007c5 <vcprintf>
  8005c1:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8005c4:	83 ec 08             	sub    $0x8,%esp
  8005c7:	6a 00                	push   $0x0
  8005c9:	68 88 27 80 00       	push   $0x802788
  8005ce:	e8 f2 01 00 00       	call   8007c5 <vcprintf>
  8005d3:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8005d6:	e8 7d ff ff ff       	call   800558 <exit>

	// should not return here
	while (1) ;
  8005db:	eb fe                	jmp    8005db <_panic+0x75>

008005dd <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8005dd:	55                   	push   %ebp
  8005de:	89 e5                	mov    %esp,%ebp
  8005e0:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8005e3:	a1 20 30 80 00       	mov    0x803020,%eax
  8005e8:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8005ee:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005f1:	39 c2                	cmp    %eax,%edx
  8005f3:	74 14                	je     800609 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8005f5:	83 ec 04             	sub    $0x4,%esp
  8005f8:	68 8c 27 80 00       	push   $0x80278c
  8005fd:	6a 26                	push   $0x26
  8005ff:	68 d8 27 80 00       	push   $0x8027d8
  800604:	e8 5d ff ff ff       	call   800566 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800609:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800610:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800617:	e9 c5 00 00 00       	jmp    8006e1 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80061c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80061f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800626:	8b 45 08             	mov    0x8(%ebp),%eax
  800629:	01 d0                	add    %edx,%eax
  80062b:	8b 00                	mov    (%eax),%eax
  80062d:	85 c0                	test   %eax,%eax
  80062f:	75 08                	jne    800639 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800631:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800634:	e9 a5 00 00 00       	jmp    8006de <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800639:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800640:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800647:	eb 69                	jmp    8006b2 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800649:	a1 20 30 80 00       	mov    0x803020,%eax
  80064e:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800654:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800657:	89 d0                	mov    %edx,%eax
  800659:	01 c0                	add    %eax,%eax
  80065b:	01 d0                	add    %edx,%eax
  80065d:	c1 e0 03             	shl    $0x3,%eax
  800660:	01 c8                	add    %ecx,%eax
  800662:	8a 40 04             	mov    0x4(%eax),%al
  800665:	84 c0                	test   %al,%al
  800667:	75 46                	jne    8006af <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800669:	a1 20 30 80 00       	mov    0x803020,%eax
  80066e:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800674:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800677:	89 d0                	mov    %edx,%eax
  800679:	01 c0                	add    %eax,%eax
  80067b:	01 d0                	add    %edx,%eax
  80067d:	c1 e0 03             	shl    $0x3,%eax
  800680:	01 c8                	add    %ecx,%eax
  800682:	8b 00                	mov    (%eax),%eax
  800684:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800687:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80068a:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80068f:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800691:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800694:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80069b:	8b 45 08             	mov    0x8(%ebp),%eax
  80069e:	01 c8                	add    %ecx,%eax
  8006a0:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8006a2:	39 c2                	cmp    %eax,%edx
  8006a4:	75 09                	jne    8006af <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8006a6:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8006ad:	eb 15                	jmp    8006c4 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006af:	ff 45 e8             	incl   -0x18(%ebp)
  8006b2:	a1 20 30 80 00       	mov    0x803020,%eax
  8006b7:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8006bd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8006c0:	39 c2                	cmp    %eax,%edx
  8006c2:	77 85                	ja     800649 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8006c4:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8006c8:	75 14                	jne    8006de <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8006ca:	83 ec 04             	sub    $0x4,%esp
  8006cd:	68 e4 27 80 00       	push   $0x8027e4
  8006d2:	6a 3a                	push   $0x3a
  8006d4:	68 d8 27 80 00       	push   $0x8027d8
  8006d9:	e8 88 fe ff ff       	call   800566 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8006de:	ff 45 f0             	incl   -0x10(%ebp)
  8006e1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006e4:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8006e7:	0f 8c 2f ff ff ff    	jl     80061c <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8006ed:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006f4:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8006fb:	eb 26                	jmp    800723 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8006fd:	a1 20 30 80 00       	mov    0x803020,%eax
  800702:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800708:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80070b:	89 d0                	mov    %edx,%eax
  80070d:	01 c0                	add    %eax,%eax
  80070f:	01 d0                	add    %edx,%eax
  800711:	c1 e0 03             	shl    $0x3,%eax
  800714:	01 c8                	add    %ecx,%eax
  800716:	8a 40 04             	mov    0x4(%eax),%al
  800719:	3c 01                	cmp    $0x1,%al
  80071b:	75 03                	jne    800720 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80071d:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800720:	ff 45 e0             	incl   -0x20(%ebp)
  800723:	a1 20 30 80 00       	mov    0x803020,%eax
  800728:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80072e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800731:	39 c2                	cmp    %eax,%edx
  800733:	77 c8                	ja     8006fd <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800735:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800738:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80073b:	74 14                	je     800751 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80073d:	83 ec 04             	sub    $0x4,%esp
  800740:	68 38 28 80 00       	push   $0x802838
  800745:	6a 44                	push   $0x44
  800747:	68 d8 27 80 00       	push   $0x8027d8
  80074c:	e8 15 fe ff ff       	call   800566 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800751:	90                   	nop
  800752:	c9                   	leave  
  800753:	c3                   	ret    

00800754 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800754:	55                   	push   %ebp
  800755:	89 e5                	mov    %esp,%ebp
  800757:	53                   	push   %ebx
  800758:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80075b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80075e:	8b 00                	mov    (%eax),%eax
  800760:	8d 48 01             	lea    0x1(%eax),%ecx
  800763:	8b 55 0c             	mov    0xc(%ebp),%edx
  800766:	89 0a                	mov    %ecx,(%edx)
  800768:	8b 55 08             	mov    0x8(%ebp),%edx
  80076b:	88 d1                	mov    %dl,%cl
  80076d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800770:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800774:	8b 45 0c             	mov    0xc(%ebp),%eax
  800777:	8b 00                	mov    (%eax),%eax
  800779:	3d ff 00 00 00       	cmp    $0xff,%eax
  80077e:	75 30                	jne    8007b0 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800780:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  800786:	a0 40 30 80 00       	mov    0x803040,%al
  80078b:	0f b6 c0             	movzbl %al,%eax
  80078e:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800791:	8b 09                	mov    (%ecx),%ecx
  800793:	89 cb                	mov    %ecx,%ebx
  800795:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800798:	83 c1 08             	add    $0x8,%ecx
  80079b:	52                   	push   %edx
  80079c:	50                   	push   %eax
  80079d:	53                   	push   %ebx
  80079e:	51                   	push   %ecx
  80079f:	e8 a0 0f 00 00       	call   801744 <sys_cputs>
  8007a4:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8007a7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007aa:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8007b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007b3:	8b 40 04             	mov    0x4(%eax),%eax
  8007b6:	8d 50 01             	lea    0x1(%eax),%edx
  8007b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007bc:	89 50 04             	mov    %edx,0x4(%eax)
}
  8007bf:	90                   	nop
  8007c0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007c3:	c9                   	leave  
  8007c4:	c3                   	ret    

008007c5 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8007c5:	55                   	push   %ebp
  8007c6:	89 e5                	mov    %esp,%ebp
  8007c8:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8007ce:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8007d5:	00 00 00 
	b.cnt = 0;
  8007d8:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8007df:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8007e2:	ff 75 0c             	pushl  0xc(%ebp)
  8007e5:	ff 75 08             	pushl  0x8(%ebp)
  8007e8:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8007ee:	50                   	push   %eax
  8007ef:	68 54 07 80 00       	push   $0x800754
  8007f4:	e8 5a 02 00 00       	call   800a53 <vprintfmt>
  8007f9:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8007fc:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  800802:	a0 40 30 80 00       	mov    0x803040,%al
  800807:	0f b6 c0             	movzbl %al,%eax
  80080a:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800810:	52                   	push   %edx
  800811:	50                   	push   %eax
  800812:	51                   	push   %ecx
  800813:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800819:	83 c0 08             	add    $0x8,%eax
  80081c:	50                   	push   %eax
  80081d:	e8 22 0f 00 00       	call   801744 <sys_cputs>
  800822:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800825:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  80082c:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800832:	c9                   	leave  
  800833:	c3                   	ret    

00800834 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800834:	55                   	push   %ebp
  800835:	89 e5                	mov    %esp,%ebp
  800837:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80083a:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800841:	8d 45 0c             	lea    0xc(%ebp),%eax
  800844:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800847:	8b 45 08             	mov    0x8(%ebp),%eax
  80084a:	83 ec 08             	sub    $0x8,%esp
  80084d:	ff 75 f4             	pushl  -0xc(%ebp)
  800850:	50                   	push   %eax
  800851:	e8 6f ff ff ff       	call   8007c5 <vcprintf>
  800856:	83 c4 10             	add    $0x10,%esp
  800859:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80085c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80085f:	c9                   	leave  
  800860:	c3                   	ret    

00800861 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800861:	55                   	push   %ebp
  800862:	89 e5                	mov    %esp,%ebp
  800864:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800867:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  80086e:	8b 45 08             	mov    0x8(%ebp),%eax
  800871:	c1 e0 08             	shl    $0x8,%eax
  800874:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  800879:	8d 45 0c             	lea    0xc(%ebp),%eax
  80087c:	83 c0 04             	add    $0x4,%eax
  80087f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800882:	8b 45 0c             	mov    0xc(%ebp),%eax
  800885:	83 ec 08             	sub    $0x8,%esp
  800888:	ff 75 f4             	pushl  -0xc(%ebp)
  80088b:	50                   	push   %eax
  80088c:	e8 34 ff ff ff       	call   8007c5 <vcprintf>
  800891:	83 c4 10             	add    $0x10,%esp
  800894:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800897:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  80089e:	07 00 00 

	return cnt;
  8008a1:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8008a4:	c9                   	leave  
  8008a5:	c3                   	ret    

008008a6 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8008a6:	55                   	push   %ebp
  8008a7:	89 e5                	mov    %esp,%ebp
  8008a9:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8008ac:	e8 d7 0e 00 00       	call   801788 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8008b1:	8d 45 0c             	lea    0xc(%ebp),%eax
  8008b4:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8008b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ba:	83 ec 08             	sub    $0x8,%esp
  8008bd:	ff 75 f4             	pushl  -0xc(%ebp)
  8008c0:	50                   	push   %eax
  8008c1:	e8 ff fe ff ff       	call   8007c5 <vcprintf>
  8008c6:	83 c4 10             	add    $0x10,%esp
  8008c9:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8008cc:	e8 d1 0e 00 00       	call   8017a2 <sys_unlock_cons>
	return cnt;
  8008d1:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8008d4:	c9                   	leave  
  8008d5:	c3                   	ret    

008008d6 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8008d6:	55                   	push   %ebp
  8008d7:	89 e5                	mov    %esp,%ebp
  8008d9:	53                   	push   %ebx
  8008da:	83 ec 14             	sub    $0x14,%esp
  8008dd:	8b 45 10             	mov    0x10(%ebp),%eax
  8008e0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008e3:	8b 45 14             	mov    0x14(%ebp),%eax
  8008e6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8008e9:	8b 45 18             	mov    0x18(%ebp),%eax
  8008ec:	ba 00 00 00 00       	mov    $0x0,%edx
  8008f1:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8008f4:	77 55                	ja     80094b <printnum+0x75>
  8008f6:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8008f9:	72 05                	jb     800900 <printnum+0x2a>
  8008fb:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8008fe:	77 4b                	ja     80094b <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800900:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800903:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800906:	8b 45 18             	mov    0x18(%ebp),%eax
  800909:	ba 00 00 00 00       	mov    $0x0,%edx
  80090e:	52                   	push   %edx
  80090f:	50                   	push   %eax
  800910:	ff 75 f4             	pushl  -0xc(%ebp)
  800913:	ff 75 f0             	pushl  -0x10(%ebp)
  800916:	e8 ad 17 00 00       	call   8020c8 <__udivdi3>
  80091b:	83 c4 10             	add    $0x10,%esp
  80091e:	83 ec 04             	sub    $0x4,%esp
  800921:	ff 75 20             	pushl  0x20(%ebp)
  800924:	53                   	push   %ebx
  800925:	ff 75 18             	pushl  0x18(%ebp)
  800928:	52                   	push   %edx
  800929:	50                   	push   %eax
  80092a:	ff 75 0c             	pushl  0xc(%ebp)
  80092d:	ff 75 08             	pushl  0x8(%ebp)
  800930:	e8 a1 ff ff ff       	call   8008d6 <printnum>
  800935:	83 c4 20             	add    $0x20,%esp
  800938:	eb 1a                	jmp    800954 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80093a:	83 ec 08             	sub    $0x8,%esp
  80093d:	ff 75 0c             	pushl  0xc(%ebp)
  800940:	ff 75 20             	pushl  0x20(%ebp)
  800943:	8b 45 08             	mov    0x8(%ebp),%eax
  800946:	ff d0                	call   *%eax
  800948:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80094b:	ff 4d 1c             	decl   0x1c(%ebp)
  80094e:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800952:	7f e6                	jg     80093a <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800954:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800957:	bb 00 00 00 00       	mov    $0x0,%ebx
  80095c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80095f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800962:	53                   	push   %ebx
  800963:	51                   	push   %ecx
  800964:	52                   	push   %edx
  800965:	50                   	push   %eax
  800966:	e8 6d 18 00 00       	call   8021d8 <__umoddi3>
  80096b:	83 c4 10             	add    $0x10,%esp
  80096e:	05 b4 2a 80 00       	add    $0x802ab4,%eax
  800973:	8a 00                	mov    (%eax),%al
  800975:	0f be c0             	movsbl %al,%eax
  800978:	83 ec 08             	sub    $0x8,%esp
  80097b:	ff 75 0c             	pushl  0xc(%ebp)
  80097e:	50                   	push   %eax
  80097f:	8b 45 08             	mov    0x8(%ebp),%eax
  800982:	ff d0                	call   *%eax
  800984:	83 c4 10             	add    $0x10,%esp
}
  800987:	90                   	nop
  800988:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80098b:	c9                   	leave  
  80098c:	c3                   	ret    

0080098d <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80098d:	55                   	push   %ebp
  80098e:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800990:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800994:	7e 1c                	jle    8009b2 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800996:	8b 45 08             	mov    0x8(%ebp),%eax
  800999:	8b 00                	mov    (%eax),%eax
  80099b:	8d 50 08             	lea    0x8(%eax),%edx
  80099e:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a1:	89 10                	mov    %edx,(%eax)
  8009a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a6:	8b 00                	mov    (%eax),%eax
  8009a8:	83 e8 08             	sub    $0x8,%eax
  8009ab:	8b 50 04             	mov    0x4(%eax),%edx
  8009ae:	8b 00                	mov    (%eax),%eax
  8009b0:	eb 40                	jmp    8009f2 <getuint+0x65>
	else if (lflag)
  8009b2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8009b6:	74 1e                	je     8009d6 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8009b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8009bb:	8b 00                	mov    (%eax),%eax
  8009bd:	8d 50 04             	lea    0x4(%eax),%edx
  8009c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c3:	89 10                	mov    %edx,(%eax)
  8009c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c8:	8b 00                	mov    (%eax),%eax
  8009ca:	83 e8 04             	sub    $0x4,%eax
  8009cd:	8b 00                	mov    (%eax),%eax
  8009cf:	ba 00 00 00 00       	mov    $0x0,%edx
  8009d4:	eb 1c                	jmp    8009f2 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8009d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d9:	8b 00                	mov    (%eax),%eax
  8009db:	8d 50 04             	lea    0x4(%eax),%edx
  8009de:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e1:	89 10                	mov    %edx,(%eax)
  8009e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e6:	8b 00                	mov    (%eax),%eax
  8009e8:	83 e8 04             	sub    $0x4,%eax
  8009eb:	8b 00                	mov    (%eax),%eax
  8009ed:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8009f2:	5d                   	pop    %ebp
  8009f3:	c3                   	ret    

008009f4 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8009f4:	55                   	push   %ebp
  8009f5:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8009f7:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8009fb:	7e 1c                	jle    800a19 <getint+0x25>
		return va_arg(*ap, long long);
  8009fd:	8b 45 08             	mov    0x8(%ebp),%eax
  800a00:	8b 00                	mov    (%eax),%eax
  800a02:	8d 50 08             	lea    0x8(%eax),%edx
  800a05:	8b 45 08             	mov    0x8(%ebp),%eax
  800a08:	89 10                	mov    %edx,(%eax)
  800a0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800a0d:	8b 00                	mov    (%eax),%eax
  800a0f:	83 e8 08             	sub    $0x8,%eax
  800a12:	8b 50 04             	mov    0x4(%eax),%edx
  800a15:	8b 00                	mov    (%eax),%eax
  800a17:	eb 38                	jmp    800a51 <getint+0x5d>
	else if (lflag)
  800a19:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a1d:	74 1a                	je     800a39 <getint+0x45>
		return va_arg(*ap, long);
  800a1f:	8b 45 08             	mov    0x8(%ebp),%eax
  800a22:	8b 00                	mov    (%eax),%eax
  800a24:	8d 50 04             	lea    0x4(%eax),%edx
  800a27:	8b 45 08             	mov    0x8(%ebp),%eax
  800a2a:	89 10                	mov    %edx,(%eax)
  800a2c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a2f:	8b 00                	mov    (%eax),%eax
  800a31:	83 e8 04             	sub    $0x4,%eax
  800a34:	8b 00                	mov    (%eax),%eax
  800a36:	99                   	cltd   
  800a37:	eb 18                	jmp    800a51 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800a39:	8b 45 08             	mov    0x8(%ebp),%eax
  800a3c:	8b 00                	mov    (%eax),%eax
  800a3e:	8d 50 04             	lea    0x4(%eax),%edx
  800a41:	8b 45 08             	mov    0x8(%ebp),%eax
  800a44:	89 10                	mov    %edx,(%eax)
  800a46:	8b 45 08             	mov    0x8(%ebp),%eax
  800a49:	8b 00                	mov    (%eax),%eax
  800a4b:	83 e8 04             	sub    $0x4,%eax
  800a4e:	8b 00                	mov    (%eax),%eax
  800a50:	99                   	cltd   
}
  800a51:	5d                   	pop    %ebp
  800a52:	c3                   	ret    

00800a53 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800a53:	55                   	push   %ebp
  800a54:	89 e5                	mov    %esp,%ebp
  800a56:	56                   	push   %esi
  800a57:	53                   	push   %ebx
  800a58:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a5b:	eb 17                	jmp    800a74 <vprintfmt+0x21>
			if (ch == '\0')
  800a5d:	85 db                	test   %ebx,%ebx
  800a5f:	0f 84 c1 03 00 00    	je     800e26 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800a65:	83 ec 08             	sub    $0x8,%esp
  800a68:	ff 75 0c             	pushl  0xc(%ebp)
  800a6b:	53                   	push   %ebx
  800a6c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a6f:	ff d0                	call   *%eax
  800a71:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a74:	8b 45 10             	mov    0x10(%ebp),%eax
  800a77:	8d 50 01             	lea    0x1(%eax),%edx
  800a7a:	89 55 10             	mov    %edx,0x10(%ebp)
  800a7d:	8a 00                	mov    (%eax),%al
  800a7f:	0f b6 d8             	movzbl %al,%ebx
  800a82:	83 fb 25             	cmp    $0x25,%ebx
  800a85:	75 d6                	jne    800a5d <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800a87:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800a8b:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800a92:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800a99:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800aa0:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800aa7:	8b 45 10             	mov    0x10(%ebp),%eax
  800aaa:	8d 50 01             	lea    0x1(%eax),%edx
  800aad:	89 55 10             	mov    %edx,0x10(%ebp)
  800ab0:	8a 00                	mov    (%eax),%al
  800ab2:	0f b6 d8             	movzbl %al,%ebx
  800ab5:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800ab8:	83 f8 5b             	cmp    $0x5b,%eax
  800abb:	0f 87 3d 03 00 00    	ja     800dfe <vprintfmt+0x3ab>
  800ac1:	8b 04 85 d8 2a 80 00 	mov    0x802ad8(,%eax,4),%eax
  800ac8:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800aca:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800ace:	eb d7                	jmp    800aa7 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800ad0:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800ad4:	eb d1                	jmp    800aa7 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800ad6:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800add:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800ae0:	89 d0                	mov    %edx,%eax
  800ae2:	c1 e0 02             	shl    $0x2,%eax
  800ae5:	01 d0                	add    %edx,%eax
  800ae7:	01 c0                	add    %eax,%eax
  800ae9:	01 d8                	add    %ebx,%eax
  800aeb:	83 e8 30             	sub    $0x30,%eax
  800aee:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800af1:	8b 45 10             	mov    0x10(%ebp),%eax
  800af4:	8a 00                	mov    (%eax),%al
  800af6:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800af9:	83 fb 2f             	cmp    $0x2f,%ebx
  800afc:	7e 3e                	jle    800b3c <vprintfmt+0xe9>
  800afe:	83 fb 39             	cmp    $0x39,%ebx
  800b01:	7f 39                	jg     800b3c <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800b03:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800b06:	eb d5                	jmp    800add <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800b08:	8b 45 14             	mov    0x14(%ebp),%eax
  800b0b:	83 c0 04             	add    $0x4,%eax
  800b0e:	89 45 14             	mov    %eax,0x14(%ebp)
  800b11:	8b 45 14             	mov    0x14(%ebp),%eax
  800b14:	83 e8 04             	sub    $0x4,%eax
  800b17:	8b 00                	mov    (%eax),%eax
  800b19:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800b1c:	eb 1f                	jmp    800b3d <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800b1e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b22:	79 83                	jns    800aa7 <vprintfmt+0x54>
				width = 0;
  800b24:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800b2b:	e9 77 ff ff ff       	jmp    800aa7 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800b30:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800b37:	e9 6b ff ff ff       	jmp    800aa7 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800b3c:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800b3d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b41:	0f 89 60 ff ff ff    	jns    800aa7 <vprintfmt+0x54>
				width = precision, precision = -1;
  800b47:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b4a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800b4d:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800b54:	e9 4e ff ff ff       	jmp    800aa7 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800b59:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800b5c:	e9 46 ff ff ff       	jmp    800aa7 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800b61:	8b 45 14             	mov    0x14(%ebp),%eax
  800b64:	83 c0 04             	add    $0x4,%eax
  800b67:	89 45 14             	mov    %eax,0x14(%ebp)
  800b6a:	8b 45 14             	mov    0x14(%ebp),%eax
  800b6d:	83 e8 04             	sub    $0x4,%eax
  800b70:	8b 00                	mov    (%eax),%eax
  800b72:	83 ec 08             	sub    $0x8,%esp
  800b75:	ff 75 0c             	pushl  0xc(%ebp)
  800b78:	50                   	push   %eax
  800b79:	8b 45 08             	mov    0x8(%ebp),%eax
  800b7c:	ff d0                	call   *%eax
  800b7e:	83 c4 10             	add    $0x10,%esp
			break;
  800b81:	e9 9b 02 00 00       	jmp    800e21 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800b86:	8b 45 14             	mov    0x14(%ebp),%eax
  800b89:	83 c0 04             	add    $0x4,%eax
  800b8c:	89 45 14             	mov    %eax,0x14(%ebp)
  800b8f:	8b 45 14             	mov    0x14(%ebp),%eax
  800b92:	83 e8 04             	sub    $0x4,%eax
  800b95:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800b97:	85 db                	test   %ebx,%ebx
  800b99:	79 02                	jns    800b9d <vprintfmt+0x14a>
				err = -err;
  800b9b:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800b9d:	83 fb 64             	cmp    $0x64,%ebx
  800ba0:	7f 0b                	jg     800bad <vprintfmt+0x15a>
  800ba2:	8b 34 9d 20 29 80 00 	mov    0x802920(,%ebx,4),%esi
  800ba9:	85 f6                	test   %esi,%esi
  800bab:	75 19                	jne    800bc6 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800bad:	53                   	push   %ebx
  800bae:	68 c5 2a 80 00       	push   $0x802ac5
  800bb3:	ff 75 0c             	pushl  0xc(%ebp)
  800bb6:	ff 75 08             	pushl  0x8(%ebp)
  800bb9:	e8 70 02 00 00       	call   800e2e <printfmt>
  800bbe:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800bc1:	e9 5b 02 00 00       	jmp    800e21 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800bc6:	56                   	push   %esi
  800bc7:	68 ce 2a 80 00       	push   $0x802ace
  800bcc:	ff 75 0c             	pushl  0xc(%ebp)
  800bcf:	ff 75 08             	pushl  0x8(%ebp)
  800bd2:	e8 57 02 00 00       	call   800e2e <printfmt>
  800bd7:	83 c4 10             	add    $0x10,%esp
			break;
  800bda:	e9 42 02 00 00       	jmp    800e21 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800bdf:	8b 45 14             	mov    0x14(%ebp),%eax
  800be2:	83 c0 04             	add    $0x4,%eax
  800be5:	89 45 14             	mov    %eax,0x14(%ebp)
  800be8:	8b 45 14             	mov    0x14(%ebp),%eax
  800beb:	83 e8 04             	sub    $0x4,%eax
  800bee:	8b 30                	mov    (%eax),%esi
  800bf0:	85 f6                	test   %esi,%esi
  800bf2:	75 05                	jne    800bf9 <vprintfmt+0x1a6>
				p = "(null)";
  800bf4:	be d1 2a 80 00       	mov    $0x802ad1,%esi
			if (width > 0 && padc != '-')
  800bf9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800bfd:	7e 6d                	jle    800c6c <vprintfmt+0x219>
  800bff:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800c03:	74 67                	je     800c6c <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800c05:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800c08:	83 ec 08             	sub    $0x8,%esp
  800c0b:	50                   	push   %eax
  800c0c:	56                   	push   %esi
  800c0d:	e8 1e 03 00 00       	call   800f30 <strnlen>
  800c12:	83 c4 10             	add    $0x10,%esp
  800c15:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800c18:	eb 16                	jmp    800c30 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800c1a:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800c1e:	83 ec 08             	sub    $0x8,%esp
  800c21:	ff 75 0c             	pushl  0xc(%ebp)
  800c24:	50                   	push   %eax
  800c25:	8b 45 08             	mov    0x8(%ebp),%eax
  800c28:	ff d0                	call   *%eax
  800c2a:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800c2d:	ff 4d e4             	decl   -0x1c(%ebp)
  800c30:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c34:	7f e4                	jg     800c1a <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800c36:	eb 34                	jmp    800c6c <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800c38:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800c3c:	74 1c                	je     800c5a <vprintfmt+0x207>
  800c3e:	83 fb 1f             	cmp    $0x1f,%ebx
  800c41:	7e 05                	jle    800c48 <vprintfmt+0x1f5>
  800c43:	83 fb 7e             	cmp    $0x7e,%ebx
  800c46:	7e 12                	jle    800c5a <vprintfmt+0x207>
					putch('?', putdat);
  800c48:	83 ec 08             	sub    $0x8,%esp
  800c4b:	ff 75 0c             	pushl  0xc(%ebp)
  800c4e:	6a 3f                	push   $0x3f
  800c50:	8b 45 08             	mov    0x8(%ebp),%eax
  800c53:	ff d0                	call   *%eax
  800c55:	83 c4 10             	add    $0x10,%esp
  800c58:	eb 0f                	jmp    800c69 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800c5a:	83 ec 08             	sub    $0x8,%esp
  800c5d:	ff 75 0c             	pushl  0xc(%ebp)
  800c60:	53                   	push   %ebx
  800c61:	8b 45 08             	mov    0x8(%ebp),%eax
  800c64:	ff d0                	call   *%eax
  800c66:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800c69:	ff 4d e4             	decl   -0x1c(%ebp)
  800c6c:	89 f0                	mov    %esi,%eax
  800c6e:	8d 70 01             	lea    0x1(%eax),%esi
  800c71:	8a 00                	mov    (%eax),%al
  800c73:	0f be d8             	movsbl %al,%ebx
  800c76:	85 db                	test   %ebx,%ebx
  800c78:	74 24                	je     800c9e <vprintfmt+0x24b>
  800c7a:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c7e:	78 b8                	js     800c38 <vprintfmt+0x1e5>
  800c80:	ff 4d e0             	decl   -0x20(%ebp)
  800c83:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c87:	79 af                	jns    800c38 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c89:	eb 13                	jmp    800c9e <vprintfmt+0x24b>
				putch(' ', putdat);
  800c8b:	83 ec 08             	sub    $0x8,%esp
  800c8e:	ff 75 0c             	pushl  0xc(%ebp)
  800c91:	6a 20                	push   $0x20
  800c93:	8b 45 08             	mov    0x8(%ebp),%eax
  800c96:	ff d0                	call   *%eax
  800c98:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c9b:	ff 4d e4             	decl   -0x1c(%ebp)
  800c9e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ca2:	7f e7                	jg     800c8b <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800ca4:	e9 78 01 00 00       	jmp    800e21 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800ca9:	83 ec 08             	sub    $0x8,%esp
  800cac:	ff 75 e8             	pushl  -0x18(%ebp)
  800caf:	8d 45 14             	lea    0x14(%ebp),%eax
  800cb2:	50                   	push   %eax
  800cb3:	e8 3c fd ff ff       	call   8009f4 <getint>
  800cb8:	83 c4 10             	add    $0x10,%esp
  800cbb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cbe:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800cc1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cc4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cc7:	85 d2                	test   %edx,%edx
  800cc9:	79 23                	jns    800cee <vprintfmt+0x29b>
				putch('-', putdat);
  800ccb:	83 ec 08             	sub    $0x8,%esp
  800cce:	ff 75 0c             	pushl  0xc(%ebp)
  800cd1:	6a 2d                	push   $0x2d
  800cd3:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd6:	ff d0                	call   *%eax
  800cd8:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800cdb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cde:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ce1:	f7 d8                	neg    %eax
  800ce3:	83 d2 00             	adc    $0x0,%edx
  800ce6:	f7 da                	neg    %edx
  800ce8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ceb:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800cee:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800cf5:	e9 bc 00 00 00       	jmp    800db6 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800cfa:	83 ec 08             	sub    $0x8,%esp
  800cfd:	ff 75 e8             	pushl  -0x18(%ebp)
  800d00:	8d 45 14             	lea    0x14(%ebp),%eax
  800d03:	50                   	push   %eax
  800d04:	e8 84 fc ff ff       	call   80098d <getuint>
  800d09:	83 c4 10             	add    $0x10,%esp
  800d0c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d0f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800d12:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800d19:	e9 98 00 00 00       	jmp    800db6 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800d1e:	83 ec 08             	sub    $0x8,%esp
  800d21:	ff 75 0c             	pushl  0xc(%ebp)
  800d24:	6a 58                	push   $0x58
  800d26:	8b 45 08             	mov    0x8(%ebp),%eax
  800d29:	ff d0                	call   *%eax
  800d2b:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800d2e:	83 ec 08             	sub    $0x8,%esp
  800d31:	ff 75 0c             	pushl  0xc(%ebp)
  800d34:	6a 58                	push   $0x58
  800d36:	8b 45 08             	mov    0x8(%ebp),%eax
  800d39:	ff d0                	call   *%eax
  800d3b:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800d3e:	83 ec 08             	sub    $0x8,%esp
  800d41:	ff 75 0c             	pushl  0xc(%ebp)
  800d44:	6a 58                	push   $0x58
  800d46:	8b 45 08             	mov    0x8(%ebp),%eax
  800d49:	ff d0                	call   *%eax
  800d4b:	83 c4 10             	add    $0x10,%esp
			break;
  800d4e:	e9 ce 00 00 00       	jmp    800e21 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800d53:	83 ec 08             	sub    $0x8,%esp
  800d56:	ff 75 0c             	pushl  0xc(%ebp)
  800d59:	6a 30                	push   $0x30
  800d5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d5e:	ff d0                	call   *%eax
  800d60:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800d63:	83 ec 08             	sub    $0x8,%esp
  800d66:	ff 75 0c             	pushl  0xc(%ebp)
  800d69:	6a 78                	push   $0x78
  800d6b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d6e:	ff d0                	call   *%eax
  800d70:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800d73:	8b 45 14             	mov    0x14(%ebp),%eax
  800d76:	83 c0 04             	add    $0x4,%eax
  800d79:	89 45 14             	mov    %eax,0x14(%ebp)
  800d7c:	8b 45 14             	mov    0x14(%ebp),%eax
  800d7f:	83 e8 04             	sub    $0x4,%eax
  800d82:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800d84:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d87:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800d8e:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800d95:	eb 1f                	jmp    800db6 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800d97:	83 ec 08             	sub    $0x8,%esp
  800d9a:	ff 75 e8             	pushl  -0x18(%ebp)
  800d9d:	8d 45 14             	lea    0x14(%ebp),%eax
  800da0:	50                   	push   %eax
  800da1:	e8 e7 fb ff ff       	call   80098d <getuint>
  800da6:	83 c4 10             	add    $0x10,%esp
  800da9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800dac:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800daf:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800db6:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800dba:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800dbd:	83 ec 04             	sub    $0x4,%esp
  800dc0:	52                   	push   %edx
  800dc1:	ff 75 e4             	pushl  -0x1c(%ebp)
  800dc4:	50                   	push   %eax
  800dc5:	ff 75 f4             	pushl  -0xc(%ebp)
  800dc8:	ff 75 f0             	pushl  -0x10(%ebp)
  800dcb:	ff 75 0c             	pushl  0xc(%ebp)
  800dce:	ff 75 08             	pushl  0x8(%ebp)
  800dd1:	e8 00 fb ff ff       	call   8008d6 <printnum>
  800dd6:	83 c4 20             	add    $0x20,%esp
			break;
  800dd9:	eb 46                	jmp    800e21 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800ddb:	83 ec 08             	sub    $0x8,%esp
  800dde:	ff 75 0c             	pushl  0xc(%ebp)
  800de1:	53                   	push   %ebx
  800de2:	8b 45 08             	mov    0x8(%ebp),%eax
  800de5:	ff d0                	call   *%eax
  800de7:	83 c4 10             	add    $0x10,%esp
			break;
  800dea:	eb 35                	jmp    800e21 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800dec:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800df3:	eb 2c                	jmp    800e21 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800df5:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800dfc:	eb 23                	jmp    800e21 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800dfe:	83 ec 08             	sub    $0x8,%esp
  800e01:	ff 75 0c             	pushl  0xc(%ebp)
  800e04:	6a 25                	push   $0x25
  800e06:	8b 45 08             	mov    0x8(%ebp),%eax
  800e09:	ff d0                	call   *%eax
  800e0b:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800e0e:	ff 4d 10             	decl   0x10(%ebp)
  800e11:	eb 03                	jmp    800e16 <vprintfmt+0x3c3>
  800e13:	ff 4d 10             	decl   0x10(%ebp)
  800e16:	8b 45 10             	mov    0x10(%ebp),%eax
  800e19:	48                   	dec    %eax
  800e1a:	8a 00                	mov    (%eax),%al
  800e1c:	3c 25                	cmp    $0x25,%al
  800e1e:	75 f3                	jne    800e13 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800e20:	90                   	nop
		}
	}
  800e21:	e9 35 fc ff ff       	jmp    800a5b <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800e26:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800e27:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800e2a:	5b                   	pop    %ebx
  800e2b:	5e                   	pop    %esi
  800e2c:	5d                   	pop    %ebp
  800e2d:	c3                   	ret    

00800e2e <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800e2e:	55                   	push   %ebp
  800e2f:	89 e5                	mov    %esp,%ebp
  800e31:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800e34:	8d 45 10             	lea    0x10(%ebp),%eax
  800e37:	83 c0 04             	add    $0x4,%eax
  800e3a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800e3d:	8b 45 10             	mov    0x10(%ebp),%eax
  800e40:	ff 75 f4             	pushl  -0xc(%ebp)
  800e43:	50                   	push   %eax
  800e44:	ff 75 0c             	pushl  0xc(%ebp)
  800e47:	ff 75 08             	pushl  0x8(%ebp)
  800e4a:	e8 04 fc ff ff       	call   800a53 <vprintfmt>
  800e4f:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800e52:	90                   	nop
  800e53:	c9                   	leave  
  800e54:	c3                   	ret    

00800e55 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800e55:	55                   	push   %ebp
  800e56:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800e58:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e5b:	8b 40 08             	mov    0x8(%eax),%eax
  800e5e:	8d 50 01             	lea    0x1(%eax),%edx
  800e61:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e64:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800e67:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e6a:	8b 10                	mov    (%eax),%edx
  800e6c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e6f:	8b 40 04             	mov    0x4(%eax),%eax
  800e72:	39 c2                	cmp    %eax,%edx
  800e74:	73 12                	jae    800e88 <sprintputch+0x33>
		*b->buf++ = ch;
  800e76:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e79:	8b 00                	mov    (%eax),%eax
  800e7b:	8d 48 01             	lea    0x1(%eax),%ecx
  800e7e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e81:	89 0a                	mov    %ecx,(%edx)
  800e83:	8b 55 08             	mov    0x8(%ebp),%edx
  800e86:	88 10                	mov    %dl,(%eax)
}
  800e88:	90                   	nop
  800e89:	5d                   	pop    %ebp
  800e8a:	c3                   	ret    

00800e8b <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800e8b:	55                   	push   %ebp
  800e8c:	89 e5                	mov    %esp,%ebp
  800e8e:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800e91:	8b 45 08             	mov    0x8(%ebp),%eax
  800e94:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800e97:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e9a:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e9d:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea0:	01 d0                	add    %edx,%eax
  800ea2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ea5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800eac:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800eb0:	74 06                	je     800eb8 <vsnprintf+0x2d>
  800eb2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800eb6:	7f 07                	jg     800ebf <vsnprintf+0x34>
		return -E_INVAL;
  800eb8:	b8 03 00 00 00       	mov    $0x3,%eax
  800ebd:	eb 20                	jmp    800edf <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800ebf:	ff 75 14             	pushl  0x14(%ebp)
  800ec2:	ff 75 10             	pushl  0x10(%ebp)
  800ec5:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800ec8:	50                   	push   %eax
  800ec9:	68 55 0e 80 00       	push   $0x800e55
  800ece:	e8 80 fb ff ff       	call   800a53 <vprintfmt>
  800ed3:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800ed6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800ed9:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800edc:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800edf:	c9                   	leave  
  800ee0:	c3                   	ret    

00800ee1 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800ee1:	55                   	push   %ebp
  800ee2:	89 e5                	mov    %esp,%ebp
  800ee4:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800ee7:	8d 45 10             	lea    0x10(%ebp),%eax
  800eea:	83 c0 04             	add    $0x4,%eax
  800eed:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800ef0:	8b 45 10             	mov    0x10(%ebp),%eax
  800ef3:	ff 75 f4             	pushl  -0xc(%ebp)
  800ef6:	50                   	push   %eax
  800ef7:	ff 75 0c             	pushl  0xc(%ebp)
  800efa:	ff 75 08             	pushl  0x8(%ebp)
  800efd:	e8 89 ff ff ff       	call   800e8b <vsnprintf>
  800f02:	83 c4 10             	add    $0x10,%esp
  800f05:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800f08:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800f0b:	c9                   	leave  
  800f0c:	c3                   	ret    

00800f0d <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800f0d:	55                   	push   %ebp
  800f0e:	89 e5                	mov    %esp,%ebp
  800f10:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800f13:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f1a:	eb 06                	jmp    800f22 <strlen+0x15>
		n++;
  800f1c:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800f1f:	ff 45 08             	incl   0x8(%ebp)
  800f22:	8b 45 08             	mov    0x8(%ebp),%eax
  800f25:	8a 00                	mov    (%eax),%al
  800f27:	84 c0                	test   %al,%al
  800f29:	75 f1                	jne    800f1c <strlen+0xf>
		n++;
	return n;
  800f2b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f2e:	c9                   	leave  
  800f2f:	c3                   	ret    

00800f30 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800f30:	55                   	push   %ebp
  800f31:	89 e5                	mov    %esp,%ebp
  800f33:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800f36:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f3d:	eb 09                	jmp    800f48 <strnlen+0x18>
		n++;
  800f3f:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800f42:	ff 45 08             	incl   0x8(%ebp)
  800f45:	ff 4d 0c             	decl   0xc(%ebp)
  800f48:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f4c:	74 09                	je     800f57 <strnlen+0x27>
  800f4e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f51:	8a 00                	mov    (%eax),%al
  800f53:	84 c0                	test   %al,%al
  800f55:	75 e8                	jne    800f3f <strnlen+0xf>
		n++;
	return n;
  800f57:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f5a:	c9                   	leave  
  800f5b:	c3                   	ret    

00800f5c <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800f5c:	55                   	push   %ebp
  800f5d:	89 e5                	mov    %esp,%ebp
  800f5f:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800f62:	8b 45 08             	mov    0x8(%ebp),%eax
  800f65:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800f68:	90                   	nop
  800f69:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6c:	8d 50 01             	lea    0x1(%eax),%edx
  800f6f:	89 55 08             	mov    %edx,0x8(%ebp)
  800f72:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f75:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f78:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f7b:	8a 12                	mov    (%edx),%dl
  800f7d:	88 10                	mov    %dl,(%eax)
  800f7f:	8a 00                	mov    (%eax),%al
  800f81:	84 c0                	test   %al,%al
  800f83:	75 e4                	jne    800f69 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800f85:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f88:	c9                   	leave  
  800f89:	c3                   	ret    

00800f8a <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800f8a:	55                   	push   %ebp
  800f8b:	89 e5                	mov    %esp,%ebp
  800f8d:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800f90:	8b 45 08             	mov    0x8(%ebp),%eax
  800f93:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800f96:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f9d:	eb 1f                	jmp    800fbe <strncpy+0x34>
		*dst++ = *src;
  800f9f:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa2:	8d 50 01             	lea    0x1(%eax),%edx
  800fa5:	89 55 08             	mov    %edx,0x8(%ebp)
  800fa8:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fab:	8a 12                	mov    (%edx),%dl
  800fad:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800faf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fb2:	8a 00                	mov    (%eax),%al
  800fb4:	84 c0                	test   %al,%al
  800fb6:	74 03                	je     800fbb <strncpy+0x31>
			src++;
  800fb8:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800fbb:	ff 45 fc             	incl   -0x4(%ebp)
  800fbe:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fc1:	3b 45 10             	cmp    0x10(%ebp),%eax
  800fc4:	72 d9                	jb     800f9f <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800fc6:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800fc9:	c9                   	leave  
  800fca:	c3                   	ret    

00800fcb <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800fcb:	55                   	push   %ebp
  800fcc:	89 e5                	mov    %esp,%ebp
  800fce:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800fd1:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800fd7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fdb:	74 30                	je     80100d <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800fdd:	eb 16                	jmp    800ff5 <strlcpy+0x2a>
			*dst++ = *src++;
  800fdf:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe2:	8d 50 01             	lea    0x1(%eax),%edx
  800fe5:	89 55 08             	mov    %edx,0x8(%ebp)
  800fe8:	8b 55 0c             	mov    0xc(%ebp),%edx
  800feb:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fee:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800ff1:	8a 12                	mov    (%edx),%dl
  800ff3:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800ff5:	ff 4d 10             	decl   0x10(%ebp)
  800ff8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ffc:	74 09                	je     801007 <strlcpy+0x3c>
  800ffe:	8b 45 0c             	mov    0xc(%ebp),%eax
  801001:	8a 00                	mov    (%eax),%al
  801003:	84 c0                	test   %al,%al
  801005:	75 d8                	jne    800fdf <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801007:	8b 45 08             	mov    0x8(%ebp),%eax
  80100a:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  80100d:	8b 55 08             	mov    0x8(%ebp),%edx
  801010:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801013:	29 c2                	sub    %eax,%edx
  801015:	89 d0                	mov    %edx,%eax
}
  801017:	c9                   	leave  
  801018:	c3                   	ret    

00801019 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801019:	55                   	push   %ebp
  80101a:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80101c:	eb 06                	jmp    801024 <strcmp+0xb>
		p++, q++;
  80101e:	ff 45 08             	incl   0x8(%ebp)
  801021:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801024:	8b 45 08             	mov    0x8(%ebp),%eax
  801027:	8a 00                	mov    (%eax),%al
  801029:	84 c0                	test   %al,%al
  80102b:	74 0e                	je     80103b <strcmp+0x22>
  80102d:	8b 45 08             	mov    0x8(%ebp),%eax
  801030:	8a 10                	mov    (%eax),%dl
  801032:	8b 45 0c             	mov    0xc(%ebp),%eax
  801035:	8a 00                	mov    (%eax),%al
  801037:	38 c2                	cmp    %al,%dl
  801039:	74 e3                	je     80101e <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80103b:	8b 45 08             	mov    0x8(%ebp),%eax
  80103e:	8a 00                	mov    (%eax),%al
  801040:	0f b6 d0             	movzbl %al,%edx
  801043:	8b 45 0c             	mov    0xc(%ebp),%eax
  801046:	8a 00                	mov    (%eax),%al
  801048:	0f b6 c0             	movzbl %al,%eax
  80104b:	29 c2                	sub    %eax,%edx
  80104d:	89 d0                	mov    %edx,%eax
}
  80104f:	5d                   	pop    %ebp
  801050:	c3                   	ret    

00801051 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801051:	55                   	push   %ebp
  801052:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801054:	eb 09                	jmp    80105f <strncmp+0xe>
		n--, p++, q++;
  801056:	ff 4d 10             	decl   0x10(%ebp)
  801059:	ff 45 08             	incl   0x8(%ebp)
  80105c:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  80105f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801063:	74 17                	je     80107c <strncmp+0x2b>
  801065:	8b 45 08             	mov    0x8(%ebp),%eax
  801068:	8a 00                	mov    (%eax),%al
  80106a:	84 c0                	test   %al,%al
  80106c:	74 0e                	je     80107c <strncmp+0x2b>
  80106e:	8b 45 08             	mov    0x8(%ebp),%eax
  801071:	8a 10                	mov    (%eax),%dl
  801073:	8b 45 0c             	mov    0xc(%ebp),%eax
  801076:	8a 00                	mov    (%eax),%al
  801078:	38 c2                	cmp    %al,%dl
  80107a:	74 da                	je     801056 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  80107c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801080:	75 07                	jne    801089 <strncmp+0x38>
		return 0;
  801082:	b8 00 00 00 00       	mov    $0x0,%eax
  801087:	eb 14                	jmp    80109d <strncmp+0x4c>
	else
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

0080109f <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  80109f:	55                   	push   %ebp
  8010a0:	89 e5                	mov    %esp,%ebp
  8010a2:	83 ec 04             	sub    $0x4,%esp
  8010a5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010a8:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8010ab:	eb 12                	jmp    8010bf <strchr+0x20>
		if (*s == c)
  8010ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b0:	8a 00                	mov    (%eax),%al
  8010b2:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8010b5:	75 05                	jne    8010bc <strchr+0x1d>
			return (char *) s;
  8010b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ba:	eb 11                	jmp    8010cd <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8010bc:	ff 45 08             	incl   0x8(%ebp)
  8010bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c2:	8a 00                	mov    (%eax),%al
  8010c4:	84 c0                	test   %al,%al
  8010c6:	75 e5                	jne    8010ad <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8010c8:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8010cd:	c9                   	leave  
  8010ce:	c3                   	ret    

008010cf <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8010cf:	55                   	push   %ebp
  8010d0:	89 e5                	mov    %esp,%ebp
  8010d2:	83 ec 04             	sub    $0x4,%esp
  8010d5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010d8:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8010db:	eb 0d                	jmp    8010ea <strfind+0x1b>
		if (*s == c)
  8010dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e0:	8a 00                	mov    (%eax),%al
  8010e2:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8010e5:	74 0e                	je     8010f5 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8010e7:	ff 45 08             	incl   0x8(%ebp)
  8010ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ed:	8a 00                	mov    (%eax),%al
  8010ef:	84 c0                	test   %al,%al
  8010f1:	75 ea                	jne    8010dd <strfind+0xe>
  8010f3:	eb 01                	jmp    8010f6 <strfind+0x27>
		if (*s == c)
			break;
  8010f5:	90                   	nop
	return (char *) s;
  8010f6:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010f9:	c9                   	leave  
  8010fa:	c3                   	ret    

008010fb <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8010fb:	55                   	push   %ebp
  8010fc:	89 e5                	mov    %esp,%ebp
  8010fe:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801101:	8b 45 08             	mov    0x8(%ebp),%eax
  801104:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801107:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80110b:	76 63                	jbe    801170 <memset+0x75>
		uint64 data_block = c;
  80110d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801110:	99                   	cltd   
  801111:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801114:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801117:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80111a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80111d:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801121:	c1 e0 08             	shl    $0x8,%eax
  801124:	09 45 f0             	or     %eax,-0x10(%ebp)
  801127:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80112a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80112d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801130:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801134:	c1 e0 10             	shl    $0x10,%eax
  801137:	09 45 f0             	or     %eax,-0x10(%ebp)
  80113a:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80113d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801140:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801143:	89 c2                	mov    %eax,%edx
  801145:	b8 00 00 00 00       	mov    $0x0,%eax
  80114a:	09 45 f0             	or     %eax,-0x10(%ebp)
  80114d:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801150:	eb 18                	jmp    80116a <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801152:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801155:	8d 41 08             	lea    0x8(%ecx),%eax
  801158:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80115b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80115e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801161:	89 01                	mov    %eax,(%ecx)
  801163:	89 51 04             	mov    %edx,0x4(%ecx)
  801166:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80116a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80116e:	77 e2                	ja     801152 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801170:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801174:	74 23                	je     801199 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801176:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801179:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80117c:	eb 0e                	jmp    80118c <memset+0x91>
			*p8++ = (uint8)c;
  80117e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801181:	8d 50 01             	lea    0x1(%eax),%edx
  801184:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801187:	8b 55 0c             	mov    0xc(%ebp),%edx
  80118a:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80118c:	8b 45 10             	mov    0x10(%ebp),%eax
  80118f:	8d 50 ff             	lea    -0x1(%eax),%edx
  801192:	89 55 10             	mov    %edx,0x10(%ebp)
  801195:	85 c0                	test   %eax,%eax
  801197:	75 e5                	jne    80117e <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801199:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80119c:	c9                   	leave  
  80119d:	c3                   	ret    

0080119e <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80119e:	55                   	push   %ebp
  80119f:	89 e5                	mov    %esp,%ebp
  8011a1:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8011a4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011a7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8011aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ad:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8011b0:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8011b4:	76 24                	jbe    8011da <memcpy+0x3c>
		while(n >= 8){
  8011b6:	eb 1c                	jmp    8011d4 <memcpy+0x36>
			*d64 = *s64;
  8011b8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011bb:	8b 50 04             	mov    0x4(%eax),%edx
  8011be:	8b 00                	mov    (%eax),%eax
  8011c0:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8011c3:	89 01                	mov    %eax,(%ecx)
  8011c5:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8011c8:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8011cc:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8011d0:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8011d4:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8011d8:	77 de                	ja     8011b8 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8011da:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011de:	74 31                	je     801211 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8011e0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011e3:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8011e6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011e9:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8011ec:	eb 16                	jmp    801204 <memcpy+0x66>
			*d8++ = *s8++;
  8011ee:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011f1:	8d 50 01             	lea    0x1(%eax),%edx
  8011f4:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8011f7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011fa:	8d 4a 01             	lea    0x1(%edx),%ecx
  8011fd:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801200:	8a 12                	mov    (%edx),%dl
  801202:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801204:	8b 45 10             	mov    0x10(%ebp),%eax
  801207:	8d 50 ff             	lea    -0x1(%eax),%edx
  80120a:	89 55 10             	mov    %edx,0x10(%ebp)
  80120d:	85 c0                	test   %eax,%eax
  80120f:	75 dd                	jne    8011ee <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801211:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801214:	c9                   	leave  
  801215:	c3                   	ret    

00801216 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801216:	55                   	push   %ebp
  801217:	89 e5                	mov    %esp,%ebp
  801219:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80121c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80121f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801222:	8b 45 08             	mov    0x8(%ebp),%eax
  801225:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801228:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80122b:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80122e:	73 50                	jae    801280 <memmove+0x6a>
  801230:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801233:	8b 45 10             	mov    0x10(%ebp),%eax
  801236:	01 d0                	add    %edx,%eax
  801238:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80123b:	76 43                	jbe    801280 <memmove+0x6a>
		s += n;
  80123d:	8b 45 10             	mov    0x10(%ebp),%eax
  801240:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801243:	8b 45 10             	mov    0x10(%ebp),%eax
  801246:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801249:	eb 10                	jmp    80125b <memmove+0x45>
			*--d = *--s;
  80124b:	ff 4d f8             	decl   -0x8(%ebp)
  80124e:	ff 4d fc             	decl   -0x4(%ebp)
  801251:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801254:	8a 10                	mov    (%eax),%dl
  801256:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801259:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80125b:	8b 45 10             	mov    0x10(%ebp),%eax
  80125e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801261:	89 55 10             	mov    %edx,0x10(%ebp)
  801264:	85 c0                	test   %eax,%eax
  801266:	75 e3                	jne    80124b <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801268:	eb 23                	jmp    80128d <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80126a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80126d:	8d 50 01             	lea    0x1(%eax),%edx
  801270:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801273:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801276:	8d 4a 01             	lea    0x1(%edx),%ecx
  801279:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80127c:	8a 12                	mov    (%edx),%dl
  80127e:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801280:	8b 45 10             	mov    0x10(%ebp),%eax
  801283:	8d 50 ff             	lea    -0x1(%eax),%edx
  801286:	89 55 10             	mov    %edx,0x10(%ebp)
  801289:	85 c0                	test   %eax,%eax
  80128b:	75 dd                	jne    80126a <memmove+0x54>
			*d++ = *s++;

	return dst;
  80128d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801290:	c9                   	leave  
  801291:	c3                   	ret    

00801292 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801292:	55                   	push   %ebp
  801293:	89 e5                	mov    %esp,%ebp
  801295:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801298:	8b 45 08             	mov    0x8(%ebp),%eax
  80129b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80129e:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012a1:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8012a4:	eb 2a                	jmp    8012d0 <memcmp+0x3e>
		if (*s1 != *s2)
  8012a6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012a9:	8a 10                	mov    (%eax),%dl
  8012ab:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012ae:	8a 00                	mov    (%eax),%al
  8012b0:	38 c2                	cmp    %al,%dl
  8012b2:	74 16                	je     8012ca <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8012b4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012b7:	8a 00                	mov    (%eax),%al
  8012b9:	0f b6 d0             	movzbl %al,%edx
  8012bc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012bf:	8a 00                	mov    (%eax),%al
  8012c1:	0f b6 c0             	movzbl %al,%eax
  8012c4:	29 c2                	sub    %eax,%edx
  8012c6:	89 d0                	mov    %edx,%eax
  8012c8:	eb 18                	jmp    8012e2 <memcmp+0x50>
		s1++, s2++;
  8012ca:	ff 45 fc             	incl   -0x4(%ebp)
  8012cd:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8012d0:	8b 45 10             	mov    0x10(%ebp),%eax
  8012d3:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012d6:	89 55 10             	mov    %edx,0x10(%ebp)
  8012d9:	85 c0                	test   %eax,%eax
  8012db:	75 c9                	jne    8012a6 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8012dd:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8012e2:	c9                   	leave  
  8012e3:	c3                   	ret    

008012e4 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8012e4:	55                   	push   %ebp
  8012e5:	89 e5                	mov    %esp,%ebp
  8012e7:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8012ea:	8b 55 08             	mov    0x8(%ebp),%edx
  8012ed:	8b 45 10             	mov    0x10(%ebp),%eax
  8012f0:	01 d0                	add    %edx,%eax
  8012f2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8012f5:	eb 15                	jmp    80130c <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8012f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8012fa:	8a 00                	mov    (%eax),%al
  8012fc:	0f b6 d0             	movzbl %al,%edx
  8012ff:	8b 45 0c             	mov    0xc(%ebp),%eax
  801302:	0f b6 c0             	movzbl %al,%eax
  801305:	39 c2                	cmp    %eax,%edx
  801307:	74 0d                	je     801316 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801309:	ff 45 08             	incl   0x8(%ebp)
  80130c:	8b 45 08             	mov    0x8(%ebp),%eax
  80130f:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801312:	72 e3                	jb     8012f7 <memfind+0x13>
  801314:	eb 01                	jmp    801317 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801316:	90                   	nop
	return (void *) s;
  801317:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80131a:	c9                   	leave  
  80131b:	c3                   	ret    

0080131c <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80131c:	55                   	push   %ebp
  80131d:	89 e5                	mov    %esp,%ebp
  80131f:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801322:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801329:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801330:	eb 03                	jmp    801335 <strtol+0x19>
		s++;
  801332:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801335:	8b 45 08             	mov    0x8(%ebp),%eax
  801338:	8a 00                	mov    (%eax),%al
  80133a:	3c 20                	cmp    $0x20,%al
  80133c:	74 f4                	je     801332 <strtol+0x16>
  80133e:	8b 45 08             	mov    0x8(%ebp),%eax
  801341:	8a 00                	mov    (%eax),%al
  801343:	3c 09                	cmp    $0x9,%al
  801345:	74 eb                	je     801332 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801347:	8b 45 08             	mov    0x8(%ebp),%eax
  80134a:	8a 00                	mov    (%eax),%al
  80134c:	3c 2b                	cmp    $0x2b,%al
  80134e:	75 05                	jne    801355 <strtol+0x39>
		s++;
  801350:	ff 45 08             	incl   0x8(%ebp)
  801353:	eb 13                	jmp    801368 <strtol+0x4c>
	else if (*s == '-')
  801355:	8b 45 08             	mov    0x8(%ebp),%eax
  801358:	8a 00                	mov    (%eax),%al
  80135a:	3c 2d                	cmp    $0x2d,%al
  80135c:	75 0a                	jne    801368 <strtol+0x4c>
		s++, neg = 1;
  80135e:	ff 45 08             	incl   0x8(%ebp)
  801361:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801368:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80136c:	74 06                	je     801374 <strtol+0x58>
  80136e:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801372:	75 20                	jne    801394 <strtol+0x78>
  801374:	8b 45 08             	mov    0x8(%ebp),%eax
  801377:	8a 00                	mov    (%eax),%al
  801379:	3c 30                	cmp    $0x30,%al
  80137b:	75 17                	jne    801394 <strtol+0x78>
  80137d:	8b 45 08             	mov    0x8(%ebp),%eax
  801380:	40                   	inc    %eax
  801381:	8a 00                	mov    (%eax),%al
  801383:	3c 78                	cmp    $0x78,%al
  801385:	75 0d                	jne    801394 <strtol+0x78>
		s += 2, base = 16;
  801387:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80138b:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801392:	eb 28                	jmp    8013bc <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801394:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801398:	75 15                	jne    8013af <strtol+0x93>
  80139a:	8b 45 08             	mov    0x8(%ebp),%eax
  80139d:	8a 00                	mov    (%eax),%al
  80139f:	3c 30                	cmp    $0x30,%al
  8013a1:	75 0c                	jne    8013af <strtol+0x93>
		s++, base = 8;
  8013a3:	ff 45 08             	incl   0x8(%ebp)
  8013a6:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8013ad:	eb 0d                	jmp    8013bc <strtol+0xa0>
	else if (base == 0)
  8013af:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8013b3:	75 07                	jne    8013bc <strtol+0xa0>
		base = 10;
  8013b5:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8013bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8013bf:	8a 00                	mov    (%eax),%al
  8013c1:	3c 2f                	cmp    $0x2f,%al
  8013c3:	7e 19                	jle    8013de <strtol+0xc2>
  8013c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c8:	8a 00                	mov    (%eax),%al
  8013ca:	3c 39                	cmp    $0x39,%al
  8013cc:	7f 10                	jg     8013de <strtol+0xc2>
			dig = *s - '0';
  8013ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d1:	8a 00                	mov    (%eax),%al
  8013d3:	0f be c0             	movsbl %al,%eax
  8013d6:	83 e8 30             	sub    $0x30,%eax
  8013d9:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8013dc:	eb 42                	jmp    801420 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8013de:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e1:	8a 00                	mov    (%eax),%al
  8013e3:	3c 60                	cmp    $0x60,%al
  8013e5:	7e 19                	jle    801400 <strtol+0xe4>
  8013e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ea:	8a 00                	mov    (%eax),%al
  8013ec:	3c 7a                	cmp    $0x7a,%al
  8013ee:	7f 10                	jg     801400 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8013f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f3:	8a 00                	mov    (%eax),%al
  8013f5:	0f be c0             	movsbl %al,%eax
  8013f8:	83 e8 57             	sub    $0x57,%eax
  8013fb:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8013fe:	eb 20                	jmp    801420 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801400:	8b 45 08             	mov    0x8(%ebp),%eax
  801403:	8a 00                	mov    (%eax),%al
  801405:	3c 40                	cmp    $0x40,%al
  801407:	7e 39                	jle    801442 <strtol+0x126>
  801409:	8b 45 08             	mov    0x8(%ebp),%eax
  80140c:	8a 00                	mov    (%eax),%al
  80140e:	3c 5a                	cmp    $0x5a,%al
  801410:	7f 30                	jg     801442 <strtol+0x126>
			dig = *s - 'A' + 10;
  801412:	8b 45 08             	mov    0x8(%ebp),%eax
  801415:	8a 00                	mov    (%eax),%al
  801417:	0f be c0             	movsbl %al,%eax
  80141a:	83 e8 37             	sub    $0x37,%eax
  80141d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801420:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801423:	3b 45 10             	cmp    0x10(%ebp),%eax
  801426:	7d 19                	jge    801441 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801428:	ff 45 08             	incl   0x8(%ebp)
  80142b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80142e:	0f af 45 10          	imul   0x10(%ebp),%eax
  801432:	89 c2                	mov    %eax,%edx
  801434:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801437:	01 d0                	add    %edx,%eax
  801439:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80143c:	e9 7b ff ff ff       	jmp    8013bc <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801441:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801442:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801446:	74 08                	je     801450 <strtol+0x134>
		*endptr = (char *) s;
  801448:	8b 45 0c             	mov    0xc(%ebp),%eax
  80144b:	8b 55 08             	mov    0x8(%ebp),%edx
  80144e:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801450:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801454:	74 07                	je     80145d <strtol+0x141>
  801456:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801459:	f7 d8                	neg    %eax
  80145b:	eb 03                	jmp    801460 <strtol+0x144>
  80145d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801460:	c9                   	leave  
  801461:	c3                   	ret    

00801462 <ltostr>:

void
ltostr(long value, char *str)
{
  801462:	55                   	push   %ebp
  801463:	89 e5                	mov    %esp,%ebp
  801465:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801468:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80146f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801476:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80147a:	79 13                	jns    80148f <ltostr+0x2d>
	{
		neg = 1;
  80147c:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801483:	8b 45 0c             	mov    0xc(%ebp),%eax
  801486:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801489:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80148c:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80148f:	8b 45 08             	mov    0x8(%ebp),%eax
  801492:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801497:	99                   	cltd   
  801498:	f7 f9                	idiv   %ecx
  80149a:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80149d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014a0:	8d 50 01             	lea    0x1(%eax),%edx
  8014a3:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8014a6:	89 c2                	mov    %eax,%edx
  8014a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014ab:	01 d0                	add    %edx,%eax
  8014ad:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8014b0:	83 c2 30             	add    $0x30,%edx
  8014b3:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8014b5:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8014b8:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8014bd:	f7 e9                	imul   %ecx
  8014bf:	c1 fa 02             	sar    $0x2,%edx
  8014c2:	89 c8                	mov    %ecx,%eax
  8014c4:	c1 f8 1f             	sar    $0x1f,%eax
  8014c7:	29 c2                	sub    %eax,%edx
  8014c9:	89 d0                	mov    %edx,%eax
  8014cb:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8014ce:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8014d2:	75 bb                	jne    80148f <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8014d4:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8014db:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014de:	48                   	dec    %eax
  8014df:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8014e2:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8014e6:	74 3d                	je     801525 <ltostr+0xc3>
		start = 1 ;
  8014e8:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8014ef:	eb 34                	jmp    801525 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8014f1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014f7:	01 d0                	add    %edx,%eax
  8014f9:	8a 00                	mov    (%eax),%al
  8014fb:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8014fe:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801501:	8b 45 0c             	mov    0xc(%ebp),%eax
  801504:	01 c2                	add    %eax,%edx
  801506:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801509:	8b 45 0c             	mov    0xc(%ebp),%eax
  80150c:	01 c8                	add    %ecx,%eax
  80150e:	8a 00                	mov    (%eax),%al
  801510:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801512:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801515:	8b 45 0c             	mov    0xc(%ebp),%eax
  801518:	01 c2                	add    %eax,%edx
  80151a:	8a 45 eb             	mov    -0x15(%ebp),%al
  80151d:	88 02                	mov    %al,(%edx)
		start++ ;
  80151f:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801522:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801525:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801528:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80152b:	7c c4                	jl     8014f1 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80152d:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801530:	8b 45 0c             	mov    0xc(%ebp),%eax
  801533:	01 d0                	add    %edx,%eax
  801535:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801538:	90                   	nop
  801539:	c9                   	leave  
  80153a:	c3                   	ret    

0080153b <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80153b:	55                   	push   %ebp
  80153c:	89 e5                	mov    %esp,%ebp
  80153e:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801541:	ff 75 08             	pushl  0x8(%ebp)
  801544:	e8 c4 f9 ff ff       	call   800f0d <strlen>
  801549:	83 c4 04             	add    $0x4,%esp
  80154c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80154f:	ff 75 0c             	pushl  0xc(%ebp)
  801552:	e8 b6 f9 ff ff       	call   800f0d <strlen>
  801557:	83 c4 04             	add    $0x4,%esp
  80155a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80155d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801564:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80156b:	eb 17                	jmp    801584 <strcconcat+0x49>
		final[s] = str1[s] ;
  80156d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801570:	8b 45 10             	mov    0x10(%ebp),%eax
  801573:	01 c2                	add    %eax,%edx
  801575:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801578:	8b 45 08             	mov    0x8(%ebp),%eax
  80157b:	01 c8                	add    %ecx,%eax
  80157d:	8a 00                	mov    (%eax),%al
  80157f:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801581:	ff 45 fc             	incl   -0x4(%ebp)
  801584:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801587:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80158a:	7c e1                	jl     80156d <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80158c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801593:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80159a:	eb 1f                	jmp    8015bb <strcconcat+0x80>
		final[s++] = str2[i] ;
  80159c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80159f:	8d 50 01             	lea    0x1(%eax),%edx
  8015a2:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8015a5:	89 c2                	mov    %eax,%edx
  8015a7:	8b 45 10             	mov    0x10(%ebp),%eax
  8015aa:	01 c2                	add    %eax,%edx
  8015ac:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8015af:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015b2:	01 c8                	add    %ecx,%eax
  8015b4:	8a 00                	mov    (%eax),%al
  8015b6:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8015b8:	ff 45 f8             	incl   -0x8(%ebp)
  8015bb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015be:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8015c1:	7c d9                	jl     80159c <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8015c3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015c6:	8b 45 10             	mov    0x10(%ebp),%eax
  8015c9:	01 d0                	add    %edx,%eax
  8015cb:	c6 00 00             	movb   $0x0,(%eax)
}
  8015ce:	90                   	nop
  8015cf:	c9                   	leave  
  8015d0:	c3                   	ret    

008015d1 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8015d1:	55                   	push   %ebp
  8015d2:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8015d4:	8b 45 14             	mov    0x14(%ebp),%eax
  8015d7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8015dd:	8b 45 14             	mov    0x14(%ebp),%eax
  8015e0:	8b 00                	mov    (%eax),%eax
  8015e2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015e9:	8b 45 10             	mov    0x10(%ebp),%eax
  8015ec:	01 d0                	add    %edx,%eax
  8015ee:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8015f4:	eb 0c                	jmp    801602 <strsplit+0x31>
			*string++ = 0;
  8015f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f9:	8d 50 01             	lea    0x1(%eax),%edx
  8015fc:	89 55 08             	mov    %edx,0x8(%ebp)
  8015ff:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801602:	8b 45 08             	mov    0x8(%ebp),%eax
  801605:	8a 00                	mov    (%eax),%al
  801607:	84 c0                	test   %al,%al
  801609:	74 18                	je     801623 <strsplit+0x52>
  80160b:	8b 45 08             	mov    0x8(%ebp),%eax
  80160e:	8a 00                	mov    (%eax),%al
  801610:	0f be c0             	movsbl %al,%eax
  801613:	50                   	push   %eax
  801614:	ff 75 0c             	pushl  0xc(%ebp)
  801617:	e8 83 fa ff ff       	call   80109f <strchr>
  80161c:	83 c4 08             	add    $0x8,%esp
  80161f:	85 c0                	test   %eax,%eax
  801621:	75 d3                	jne    8015f6 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801623:	8b 45 08             	mov    0x8(%ebp),%eax
  801626:	8a 00                	mov    (%eax),%al
  801628:	84 c0                	test   %al,%al
  80162a:	74 5a                	je     801686 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80162c:	8b 45 14             	mov    0x14(%ebp),%eax
  80162f:	8b 00                	mov    (%eax),%eax
  801631:	83 f8 0f             	cmp    $0xf,%eax
  801634:	75 07                	jne    80163d <strsplit+0x6c>
		{
			return 0;
  801636:	b8 00 00 00 00       	mov    $0x0,%eax
  80163b:	eb 66                	jmp    8016a3 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80163d:	8b 45 14             	mov    0x14(%ebp),%eax
  801640:	8b 00                	mov    (%eax),%eax
  801642:	8d 48 01             	lea    0x1(%eax),%ecx
  801645:	8b 55 14             	mov    0x14(%ebp),%edx
  801648:	89 0a                	mov    %ecx,(%edx)
  80164a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801651:	8b 45 10             	mov    0x10(%ebp),%eax
  801654:	01 c2                	add    %eax,%edx
  801656:	8b 45 08             	mov    0x8(%ebp),%eax
  801659:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80165b:	eb 03                	jmp    801660 <strsplit+0x8f>
			string++;
  80165d:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801660:	8b 45 08             	mov    0x8(%ebp),%eax
  801663:	8a 00                	mov    (%eax),%al
  801665:	84 c0                	test   %al,%al
  801667:	74 8b                	je     8015f4 <strsplit+0x23>
  801669:	8b 45 08             	mov    0x8(%ebp),%eax
  80166c:	8a 00                	mov    (%eax),%al
  80166e:	0f be c0             	movsbl %al,%eax
  801671:	50                   	push   %eax
  801672:	ff 75 0c             	pushl  0xc(%ebp)
  801675:	e8 25 fa ff ff       	call   80109f <strchr>
  80167a:	83 c4 08             	add    $0x8,%esp
  80167d:	85 c0                	test   %eax,%eax
  80167f:	74 dc                	je     80165d <strsplit+0x8c>
			string++;
	}
  801681:	e9 6e ff ff ff       	jmp    8015f4 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801686:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801687:	8b 45 14             	mov    0x14(%ebp),%eax
  80168a:	8b 00                	mov    (%eax),%eax
  80168c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801693:	8b 45 10             	mov    0x10(%ebp),%eax
  801696:	01 d0                	add    %edx,%eax
  801698:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80169e:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8016a3:	c9                   	leave  
  8016a4:	c3                   	ret    

008016a5 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8016a5:	55                   	push   %ebp
  8016a6:	89 e5                	mov    %esp,%ebp
  8016a8:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8016ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ae:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8016b1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8016b8:	eb 4a                	jmp    801704 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8016ba:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c0:	01 c2                	add    %eax,%edx
  8016c2:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8016c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016c8:	01 c8                	add    %ecx,%eax
  8016ca:	8a 00                	mov    (%eax),%al
  8016cc:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8016ce:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016d1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016d4:	01 d0                	add    %edx,%eax
  8016d6:	8a 00                	mov    (%eax),%al
  8016d8:	3c 40                	cmp    $0x40,%al
  8016da:	7e 25                	jle    801701 <str2lower+0x5c>
  8016dc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016df:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016e2:	01 d0                	add    %edx,%eax
  8016e4:	8a 00                	mov    (%eax),%al
  8016e6:	3c 5a                	cmp    $0x5a,%al
  8016e8:	7f 17                	jg     801701 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8016ea:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f0:	01 d0                	add    %edx,%eax
  8016f2:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8016f5:	8b 55 08             	mov    0x8(%ebp),%edx
  8016f8:	01 ca                	add    %ecx,%edx
  8016fa:	8a 12                	mov    (%edx),%dl
  8016fc:	83 c2 20             	add    $0x20,%edx
  8016ff:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801701:	ff 45 fc             	incl   -0x4(%ebp)
  801704:	ff 75 0c             	pushl  0xc(%ebp)
  801707:	e8 01 f8 ff ff       	call   800f0d <strlen>
  80170c:	83 c4 04             	add    $0x4,%esp
  80170f:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801712:	7f a6                	jg     8016ba <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801714:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801717:	c9                   	leave  
  801718:	c3                   	ret    

00801719 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801719:	55                   	push   %ebp
  80171a:	89 e5                	mov    %esp,%ebp
  80171c:	57                   	push   %edi
  80171d:	56                   	push   %esi
  80171e:	53                   	push   %ebx
  80171f:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801722:	8b 45 08             	mov    0x8(%ebp),%eax
  801725:	8b 55 0c             	mov    0xc(%ebp),%edx
  801728:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80172b:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80172e:	8b 7d 18             	mov    0x18(%ebp),%edi
  801731:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801734:	cd 30                	int    $0x30
  801736:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801739:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80173c:	83 c4 10             	add    $0x10,%esp
  80173f:	5b                   	pop    %ebx
  801740:	5e                   	pop    %esi
  801741:	5f                   	pop    %edi
  801742:	5d                   	pop    %ebp
  801743:	c3                   	ret    

00801744 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801744:	55                   	push   %ebp
  801745:	89 e5                	mov    %esp,%ebp
  801747:	83 ec 04             	sub    $0x4,%esp
  80174a:	8b 45 10             	mov    0x10(%ebp),%eax
  80174d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801750:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801753:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801757:	8b 45 08             	mov    0x8(%ebp),%eax
  80175a:	6a 00                	push   $0x0
  80175c:	51                   	push   %ecx
  80175d:	52                   	push   %edx
  80175e:	ff 75 0c             	pushl  0xc(%ebp)
  801761:	50                   	push   %eax
  801762:	6a 00                	push   $0x0
  801764:	e8 b0 ff ff ff       	call   801719 <syscall>
  801769:	83 c4 18             	add    $0x18,%esp
}
  80176c:	90                   	nop
  80176d:	c9                   	leave  
  80176e:	c3                   	ret    

0080176f <sys_cgetc>:

int
sys_cgetc(void)
{
  80176f:	55                   	push   %ebp
  801770:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801772:	6a 00                	push   $0x0
  801774:	6a 00                	push   $0x0
  801776:	6a 00                	push   $0x0
  801778:	6a 00                	push   $0x0
  80177a:	6a 00                	push   $0x0
  80177c:	6a 02                	push   $0x2
  80177e:	e8 96 ff ff ff       	call   801719 <syscall>
  801783:	83 c4 18             	add    $0x18,%esp
}
  801786:	c9                   	leave  
  801787:	c3                   	ret    

00801788 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801788:	55                   	push   %ebp
  801789:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80178b:	6a 00                	push   $0x0
  80178d:	6a 00                	push   $0x0
  80178f:	6a 00                	push   $0x0
  801791:	6a 00                	push   $0x0
  801793:	6a 00                	push   $0x0
  801795:	6a 03                	push   $0x3
  801797:	e8 7d ff ff ff       	call   801719 <syscall>
  80179c:	83 c4 18             	add    $0x18,%esp
}
  80179f:	90                   	nop
  8017a0:	c9                   	leave  
  8017a1:	c3                   	ret    

008017a2 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8017a2:	55                   	push   %ebp
  8017a3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8017a5:	6a 00                	push   $0x0
  8017a7:	6a 00                	push   $0x0
  8017a9:	6a 00                	push   $0x0
  8017ab:	6a 00                	push   $0x0
  8017ad:	6a 00                	push   $0x0
  8017af:	6a 04                	push   $0x4
  8017b1:	e8 63 ff ff ff       	call   801719 <syscall>
  8017b6:	83 c4 18             	add    $0x18,%esp
}
  8017b9:	90                   	nop
  8017ba:	c9                   	leave  
  8017bb:	c3                   	ret    

008017bc <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8017bc:	55                   	push   %ebp
  8017bd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8017bf:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c5:	6a 00                	push   $0x0
  8017c7:	6a 00                	push   $0x0
  8017c9:	6a 00                	push   $0x0
  8017cb:	52                   	push   %edx
  8017cc:	50                   	push   %eax
  8017cd:	6a 08                	push   $0x8
  8017cf:	e8 45 ff ff ff       	call   801719 <syscall>
  8017d4:	83 c4 18             	add    $0x18,%esp
}
  8017d7:	c9                   	leave  
  8017d8:	c3                   	ret    

008017d9 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8017d9:	55                   	push   %ebp
  8017da:	89 e5                	mov    %esp,%ebp
  8017dc:	56                   	push   %esi
  8017dd:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8017de:	8b 75 18             	mov    0x18(%ebp),%esi
  8017e1:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8017e4:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8017e7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ed:	56                   	push   %esi
  8017ee:	53                   	push   %ebx
  8017ef:	51                   	push   %ecx
  8017f0:	52                   	push   %edx
  8017f1:	50                   	push   %eax
  8017f2:	6a 09                	push   $0x9
  8017f4:	e8 20 ff ff ff       	call   801719 <syscall>
  8017f9:	83 c4 18             	add    $0x18,%esp
}
  8017fc:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8017ff:	5b                   	pop    %ebx
  801800:	5e                   	pop    %esi
  801801:	5d                   	pop    %ebp
  801802:	c3                   	ret    

00801803 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801803:	55                   	push   %ebp
  801804:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801806:	6a 00                	push   $0x0
  801808:	6a 00                	push   $0x0
  80180a:	6a 00                	push   $0x0
  80180c:	6a 00                	push   $0x0
  80180e:	ff 75 08             	pushl  0x8(%ebp)
  801811:	6a 0a                	push   $0xa
  801813:	e8 01 ff ff ff       	call   801719 <syscall>
  801818:	83 c4 18             	add    $0x18,%esp
}
  80181b:	c9                   	leave  
  80181c:	c3                   	ret    

0080181d <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80181d:	55                   	push   %ebp
  80181e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801820:	6a 00                	push   $0x0
  801822:	6a 00                	push   $0x0
  801824:	6a 00                	push   $0x0
  801826:	ff 75 0c             	pushl  0xc(%ebp)
  801829:	ff 75 08             	pushl  0x8(%ebp)
  80182c:	6a 0b                	push   $0xb
  80182e:	e8 e6 fe ff ff       	call   801719 <syscall>
  801833:	83 c4 18             	add    $0x18,%esp
}
  801836:	c9                   	leave  
  801837:	c3                   	ret    

00801838 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801838:	55                   	push   %ebp
  801839:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80183b:	6a 00                	push   $0x0
  80183d:	6a 00                	push   $0x0
  80183f:	6a 00                	push   $0x0
  801841:	6a 00                	push   $0x0
  801843:	6a 00                	push   $0x0
  801845:	6a 0c                	push   $0xc
  801847:	e8 cd fe ff ff       	call   801719 <syscall>
  80184c:	83 c4 18             	add    $0x18,%esp
}
  80184f:	c9                   	leave  
  801850:	c3                   	ret    

00801851 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801851:	55                   	push   %ebp
  801852:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801854:	6a 00                	push   $0x0
  801856:	6a 00                	push   $0x0
  801858:	6a 00                	push   $0x0
  80185a:	6a 00                	push   $0x0
  80185c:	6a 00                	push   $0x0
  80185e:	6a 0d                	push   $0xd
  801860:	e8 b4 fe ff ff       	call   801719 <syscall>
  801865:	83 c4 18             	add    $0x18,%esp
}
  801868:	c9                   	leave  
  801869:	c3                   	ret    

0080186a <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80186a:	55                   	push   %ebp
  80186b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80186d:	6a 00                	push   $0x0
  80186f:	6a 00                	push   $0x0
  801871:	6a 00                	push   $0x0
  801873:	6a 00                	push   $0x0
  801875:	6a 00                	push   $0x0
  801877:	6a 0e                	push   $0xe
  801879:	e8 9b fe ff ff       	call   801719 <syscall>
  80187e:	83 c4 18             	add    $0x18,%esp
}
  801881:	c9                   	leave  
  801882:	c3                   	ret    

00801883 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801883:	55                   	push   %ebp
  801884:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801886:	6a 00                	push   $0x0
  801888:	6a 00                	push   $0x0
  80188a:	6a 00                	push   $0x0
  80188c:	6a 00                	push   $0x0
  80188e:	6a 00                	push   $0x0
  801890:	6a 0f                	push   $0xf
  801892:	e8 82 fe ff ff       	call   801719 <syscall>
  801897:	83 c4 18             	add    $0x18,%esp
}
  80189a:	c9                   	leave  
  80189b:	c3                   	ret    

0080189c <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80189c:	55                   	push   %ebp
  80189d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80189f:	6a 00                	push   $0x0
  8018a1:	6a 00                	push   $0x0
  8018a3:	6a 00                	push   $0x0
  8018a5:	6a 00                	push   $0x0
  8018a7:	ff 75 08             	pushl  0x8(%ebp)
  8018aa:	6a 10                	push   $0x10
  8018ac:	e8 68 fe ff ff       	call   801719 <syscall>
  8018b1:	83 c4 18             	add    $0x18,%esp
}
  8018b4:	c9                   	leave  
  8018b5:	c3                   	ret    

008018b6 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8018b6:	55                   	push   %ebp
  8018b7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8018b9:	6a 00                	push   $0x0
  8018bb:	6a 00                	push   $0x0
  8018bd:	6a 00                	push   $0x0
  8018bf:	6a 00                	push   $0x0
  8018c1:	6a 00                	push   $0x0
  8018c3:	6a 11                	push   $0x11
  8018c5:	e8 4f fe ff ff       	call   801719 <syscall>
  8018ca:	83 c4 18             	add    $0x18,%esp
}
  8018cd:	90                   	nop
  8018ce:	c9                   	leave  
  8018cf:	c3                   	ret    

008018d0 <sys_cputc>:

void
sys_cputc(const char c)
{
  8018d0:	55                   	push   %ebp
  8018d1:	89 e5                	mov    %esp,%ebp
  8018d3:	83 ec 04             	sub    $0x4,%esp
  8018d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8018d9:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8018dc:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8018e0:	6a 00                	push   $0x0
  8018e2:	6a 00                	push   $0x0
  8018e4:	6a 00                	push   $0x0
  8018e6:	6a 00                	push   $0x0
  8018e8:	50                   	push   %eax
  8018e9:	6a 01                	push   $0x1
  8018eb:	e8 29 fe ff ff       	call   801719 <syscall>
  8018f0:	83 c4 18             	add    $0x18,%esp
}
  8018f3:	90                   	nop
  8018f4:	c9                   	leave  
  8018f5:	c3                   	ret    

008018f6 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8018f6:	55                   	push   %ebp
  8018f7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8018f9:	6a 00                	push   $0x0
  8018fb:	6a 00                	push   $0x0
  8018fd:	6a 00                	push   $0x0
  8018ff:	6a 00                	push   $0x0
  801901:	6a 00                	push   $0x0
  801903:	6a 14                	push   $0x14
  801905:	e8 0f fe ff ff       	call   801719 <syscall>
  80190a:	83 c4 18             	add    $0x18,%esp
}
  80190d:	90                   	nop
  80190e:	c9                   	leave  
  80190f:	c3                   	ret    

00801910 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801910:	55                   	push   %ebp
  801911:	89 e5                	mov    %esp,%ebp
  801913:	83 ec 04             	sub    $0x4,%esp
  801916:	8b 45 10             	mov    0x10(%ebp),%eax
  801919:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80191c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80191f:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801923:	8b 45 08             	mov    0x8(%ebp),%eax
  801926:	6a 00                	push   $0x0
  801928:	51                   	push   %ecx
  801929:	52                   	push   %edx
  80192a:	ff 75 0c             	pushl  0xc(%ebp)
  80192d:	50                   	push   %eax
  80192e:	6a 15                	push   $0x15
  801930:	e8 e4 fd ff ff       	call   801719 <syscall>
  801935:	83 c4 18             	add    $0x18,%esp
}
  801938:	c9                   	leave  
  801939:	c3                   	ret    

0080193a <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80193a:	55                   	push   %ebp
  80193b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80193d:	8b 55 10             	mov    0x10(%ebp),%edx
  801940:	8b 45 0c             	mov    0xc(%ebp),%eax
  801943:	6a 00                	push   $0x0
  801945:	6a 00                	push   $0x0
  801947:	52                   	push   %edx
  801948:	50                   	push   %eax
  801949:	ff 75 08             	pushl  0x8(%ebp)
  80194c:	6a 16                	push   $0x16
  80194e:	e8 c6 fd ff ff       	call   801719 <syscall>
  801953:	83 c4 18             	add    $0x18,%esp
}
  801956:	c9                   	leave  
  801957:	c3                   	ret    

00801958 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801958:	55                   	push   %ebp
  801959:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80195b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80195e:	8b 45 08             	mov    0x8(%ebp),%eax
  801961:	6a 00                	push   $0x0
  801963:	6a 00                	push   $0x0
  801965:	6a 00                	push   $0x0
  801967:	52                   	push   %edx
  801968:	50                   	push   %eax
  801969:	6a 17                	push   $0x17
  80196b:	e8 a9 fd ff ff       	call   801719 <syscall>
  801970:	83 c4 18             	add    $0x18,%esp
}
  801973:	c9                   	leave  
  801974:	c3                   	ret    

00801975 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801975:	55                   	push   %ebp
  801976:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801978:	8b 55 0c             	mov    0xc(%ebp),%edx
  80197b:	8b 45 08             	mov    0x8(%ebp),%eax
  80197e:	6a 00                	push   $0x0
  801980:	6a 00                	push   $0x0
  801982:	6a 00                	push   $0x0
  801984:	52                   	push   %edx
  801985:	50                   	push   %eax
  801986:	6a 18                	push   $0x18
  801988:	e8 8c fd ff ff       	call   801719 <syscall>
  80198d:	83 c4 18             	add    $0x18,%esp
}
  801990:	c9                   	leave  
  801991:	c3                   	ret    

00801992 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801992:	55                   	push   %ebp
  801993:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801995:	8b 45 08             	mov    0x8(%ebp),%eax
  801998:	6a 00                	push   $0x0
  80199a:	ff 75 14             	pushl  0x14(%ebp)
  80199d:	ff 75 10             	pushl  0x10(%ebp)
  8019a0:	ff 75 0c             	pushl  0xc(%ebp)
  8019a3:	50                   	push   %eax
  8019a4:	6a 19                	push   $0x19
  8019a6:	e8 6e fd ff ff       	call   801719 <syscall>
  8019ab:	83 c4 18             	add    $0x18,%esp
}
  8019ae:	c9                   	leave  
  8019af:	c3                   	ret    

008019b0 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8019b0:	55                   	push   %ebp
  8019b1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8019b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8019b6:	6a 00                	push   $0x0
  8019b8:	6a 00                	push   $0x0
  8019ba:	6a 00                	push   $0x0
  8019bc:	6a 00                	push   $0x0
  8019be:	50                   	push   %eax
  8019bf:	6a 1a                	push   $0x1a
  8019c1:	e8 53 fd ff ff       	call   801719 <syscall>
  8019c6:	83 c4 18             	add    $0x18,%esp
}
  8019c9:	90                   	nop
  8019ca:	c9                   	leave  
  8019cb:	c3                   	ret    

008019cc <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8019cc:	55                   	push   %ebp
  8019cd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8019cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8019d2:	6a 00                	push   $0x0
  8019d4:	6a 00                	push   $0x0
  8019d6:	6a 00                	push   $0x0
  8019d8:	6a 00                	push   $0x0
  8019da:	50                   	push   %eax
  8019db:	6a 1b                	push   $0x1b
  8019dd:	e8 37 fd ff ff       	call   801719 <syscall>
  8019e2:	83 c4 18             	add    $0x18,%esp
}
  8019e5:	c9                   	leave  
  8019e6:	c3                   	ret    

008019e7 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8019e7:	55                   	push   %ebp
  8019e8:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8019ea:	6a 00                	push   $0x0
  8019ec:	6a 00                	push   $0x0
  8019ee:	6a 00                	push   $0x0
  8019f0:	6a 00                	push   $0x0
  8019f2:	6a 00                	push   $0x0
  8019f4:	6a 05                	push   $0x5
  8019f6:	e8 1e fd ff ff       	call   801719 <syscall>
  8019fb:	83 c4 18             	add    $0x18,%esp
}
  8019fe:	c9                   	leave  
  8019ff:	c3                   	ret    

00801a00 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801a00:	55                   	push   %ebp
  801a01:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801a03:	6a 00                	push   $0x0
  801a05:	6a 00                	push   $0x0
  801a07:	6a 00                	push   $0x0
  801a09:	6a 00                	push   $0x0
  801a0b:	6a 00                	push   $0x0
  801a0d:	6a 06                	push   $0x6
  801a0f:	e8 05 fd ff ff       	call   801719 <syscall>
  801a14:	83 c4 18             	add    $0x18,%esp
}
  801a17:	c9                   	leave  
  801a18:	c3                   	ret    

00801a19 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801a19:	55                   	push   %ebp
  801a1a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801a1c:	6a 00                	push   $0x0
  801a1e:	6a 00                	push   $0x0
  801a20:	6a 00                	push   $0x0
  801a22:	6a 00                	push   $0x0
  801a24:	6a 00                	push   $0x0
  801a26:	6a 07                	push   $0x7
  801a28:	e8 ec fc ff ff       	call   801719 <syscall>
  801a2d:	83 c4 18             	add    $0x18,%esp
}
  801a30:	c9                   	leave  
  801a31:	c3                   	ret    

00801a32 <sys_exit_env>:


void sys_exit_env(void)
{
  801a32:	55                   	push   %ebp
  801a33:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801a35:	6a 00                	push   $0x0
  801a37:	6a 00                	push   $0x0
  801a39:	6a 00                	push   $0x0
  801a3b:	6a 00                	push   $0x0
  801a3d:	6a 00                	push   $0x0
  801a3f:	6a 1c                	push   $0x1c
  801a41:	e8 d3 fc ff ff       	call   801719 <syscall>
  801a46:	83 c4 18             	add    $0x18,%esp
}
  801a49:	90                   	nop
  801a4a:	c9                   	leave  
  801a4b:	c3                   	ret    

00801a4c <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801a4c:	55                   	push   %ebp
  801a4d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801a4f:	6a 00                	push   $0x0
  801a51:	6a 00                	push   $0x0
  801a53:	ff 75 10             	pushl  0x10(%ebp)
  801a56:	ff 75 0c             	pushl  0xc(%ebp)
  801a59:	ff 75 08             	pushl  0x8(%ebp)
  801a5c:	6a 13                	push   $0x13
  801a5e:	e8 b6 fc ff ff       	call   801719 <syscall>
  801a63:	83 c4 18             	add    $0x18,%esp
	return ;
  801a66:	90                   	nop
}
  801a67:	c9                   	leave  
  801a68:	c3                   	ret    

00801a69 <sys_rcr2>:
uint32 sys_rcr2()
{
  801a69:	55                   	push   %ebp
  801a6a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801a6c:	6a 00                	push   $0x0
  801a6e:	6a 00                	push   $0x0
  801a70:	6a 00                	push   $0x0
  801a72:	6a 00                	push   $0x0
  801a74:	6a 00                	push   $0x0
  801a76:	6a 1e                	push   $0x1e
  801a78:	e8 9c fc ff ff       	call   801719 <syscall>
  801a7d:	83 c4 18             	add    $0x18,%esp
}
  801a80:	c9                   	leave  
  801a81:	c3                   	ret    

00801a82 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801a82:	55                   	push   %ebp
  801a83:	89 e5                	mov    %esp,%ebp
  801a85:	83 ec 04             	sub    $0x4,%esp
  801a88:	8b 45 08             	mov    0x8(%ebp),%eax
  801a8b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801a8e:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801a92:	6a 00                	push   $0x0
  801a94:	6a 00                	push   $0x0
  801a96:	6a 00                	push   $0x0
  801a98:	6a 00                	push   $0x0
  801a9a:	50                   	push   %eax
  801a9b:	6a 1f                	push   $0x1f
  801a9d:	e8 77 fc ff ff       	call   801719 <syscall>
  801aa2:	83 c4 18             	add    $0x18,%esp
	return ;
  801aa5:	90                   	nop
}
  801aa6:	c9                   	leave  
  801aa7:	c3                   	ret    

00801aa8 <rsttst>:
void rsttst()
{
  801aa8:	55                   	push   %ebp
  801aa9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801aab:	6a 00                	push   $0x0
  801aad:	6a 00                	push   $0x0
  801aaf:	6a 00                	push   $0x0
  801ab1:	6a 00                	push   $0x0
  801ab3:	6a 00                	push   $0x0
  801ab5:	6a 21                	push   $0x21
  801ab7:	e8 5d fc ff ff       	call   801719 <syscall>
  801abc:	83 c4 18             	add    $0x18,%esp
	return ;
  801abf:	90                   	nop
}
  801ac0:	c9                   	leave  
  801ac1:	c3                   	ret    

00801ac2 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801ac2:	55                   	push   %ebp
  801ac3:	89 e5                	mov    %esp,%ebp
  801ac5:	83 ec 04             	sub    $0x4,%esp
  801ac8:	8b 45 14             	mov    0x14(%ebp),%eax
  801acb:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801ace:	8b 55 18             	mov    0x18(%ebp),%edx
  801ad1:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801ad5:	52                   	push   %edx
  801ad6:	50                   	push   %eax
  801ad7:	ff 75 10             	pushl  0x10(%ebp)
  801ada:	ff 75 0c             	pushl  0xc(%ebp)
  801add:	ff 75 08             	pushl  0x8(%ebp)
  801ae0:	6a 20                	push   $0x20
  801ae2:	e8 32 fc ff ff       	call   801719 <syscall>
  801ae7:	83 c4 18             	add    $0x18,%esp
	return ;
  801aea:	90                   	nop
}
  801aeb:	c9                   	leave  
  801aec:	c3                   	ret    

00801aed <chktst>:
void chktst(uint32 n)
{
  801aed:	55                   	push   %ebp
  801aee:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801af0:	6a 00                	push   $0x0
  801af2:	6a 00                	push   $0x0
  801af4:	6a 00                	push   $0x0
  801af6:	6a 00                	push   $0x0
  801af8:	ff 75 08             	pushl  0x8(%ebp)
  801afb:	6a 22                	push   $0x22
  801afd:	e8 17 fc ff ff       	call   801719 <syscall>
  801b02:	83 c4 18             	add    $0x18,%esp
	return ;
  801b05:	90                   	nop
}
  801b06:	c9                   	leave  
  801b07:	c3                   	ret    

00801b08 <inctst>:

void inctst()
{
  801b08:	55                   	push   %ebp
  801b09:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801b0b:	6a 00                	push   $0x0
  801b0d:	6a 00                	push   $0x0
  801b0f:	6a 00                	push   $0x0
  801b11:	6a 00                	push   $0x0
  801b13:	6a 00                	push   $0x0
  801b15:	6a 23                	push   $0x23
  801b17:	e8 fd fb ff ff       	call   801719 <syscall>
  801b1c:	83 c4 18             	add    $0x18,%esp
	return ;
  801b1f:	90                   	nop
}
  801b20:	c9                   	leave  
  801b21:	c3                   	ret    

00801b22 <gettst>:
uint32 gettst()
{
  801b22:	55                   	push   %ebp
  801b23:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801b25:	6a 00                	push   $0x0
  801b27:	6a 00                	push   $0x0
  801b29:	6a 00                	push   $0x0
  801b2b:	6a 00                	push   $0x0
  801b2d:	6a 00                	push   $0x0
  801b2f:	6a 24                	push   $0x24
  801b31:	e8 e3 fb ff ff       	call   801719 <syscall>
  801b36:	83 c4 18             	add    $0x18,%esp
}
  801b39:	c9                   	leave  
  801b3a:	c3                   	ret    

00801b3b <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801b3b:	55                   	push   %ebp
  801b3c:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801b3e:	6a 00                	push   $0x0
  801b40:	6a 00                	push   $0x0
  801b42:	6a 00                	push   $0x0
  801b44:	6a 00                	push   $0x0
  801b46:	6a 00                	push   $0x0
  801b48:	6a 25                	push   $0x25
  801b4a:	e8 ca fb ff ff       	call   801719 <syscall>
  801b4f:	83 c4 18             	add    $0x18,%esp
  801b52:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801b57:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801b5c:	c9                   	leave  
  801b5d:	c3                   	ret    

00801b5e <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801b5e:	55                   	push   %ebp
  801b5f:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801b61:	8b 45 08             	mov    0x8(%ebp),%eax
  801b64:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801b69:	6a 00                	push   $0x0
  801b6b:	6a 00                	push   $0x0
  801b6d:	6a 00                	push   $0x0
  801b6f:	6a 00                	push   $0x0
  801b71:	ff 75 08             	pushl  0x8(%ebp)
  801b74:	6a 26                	push   $0x26
  801b76:	e8 9e fb ff ff       	call   801719 <syscall>
  801b7b:	83 c4 18             	add    $0x18,%esp
	return ;
  801b7e:	90                   	nop
}
  801b7f:	c9                   	leave  
  801b80:	c3                   	ret    

00801b81 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801b81:	55                   	push   %ebp
  801b82:	89 e5                	mov    %esp,%ebp
  801b84:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801b85:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801b88:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b8b:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b8e:	8b 45 08             	mov    0x8(%ebp),%eax
  801b91:	6a 00                	push   $0x0
  801b93:	53                   	push   %ebx
  801b94:	51                   	push   %ecx
  801b95:	52                   	push   %edx
  801b96:	50                   	push   %eax
  801b97:	6a 27                	push   $0x27
  801b99:	e8 7b fb ff ff       	call   801719 <syscall>
  801b9e:	83 c4 18             	add    $0x18,%esp
}
  801ba1:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801ba4:	c9                   	leave  
  801ba5:	c3                   	ret    

00801ba6 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801ba6:	55                   	push   %ebp
  801ba7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801ba9:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bac:	8b 45 08             	mov    0x8(%ebp),%eax
  801baf:	6a 00                	push   $0x0
  801bb1:	6a 00                	push   $0x0
  801bb3:	6a 00                	push   $0x0
  801bb5:	52                   	push   %edx
  801bb6:	50                   	push   %eax
  801bb7:	6a 28                	push   $0x28
  801bb9:	e8 5b fb ff ff       	call   801719 <syscall>
  801bbe:	83 c4 18             	add    $0x18,%esp
}
  801bc1:	c9                   	leave  
  801bc2:	c3                   	ret    

00801bc3 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801bc3:	55                   	push   %ebp
  801bc4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801bc6:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801bc9:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bcc:	8b 45 08             	mov    0x8(%ebp),%eax
  801bcf:	6a 00                	push   $0x0
  801bd1:	51                   	push   %ecx
  801bd2:	ff 75 10             	pushl  0x10(%ebp)
  801bd5:	52                   	push   %edx
  801bd6:	50                   	push   %eax
  801bd7:	6a 29                	push   $0x29
  801bd9:	e8 3b fb ff ff       	call   801719 <syscall>
  801bde:	83 c4 18             	add    $0x18,%esp
}
  801be1:	c9                   	leave  
  801be2:	c3                   	ret    

00801be3 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801be3:	55                   	push   %ebp
  801be4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801be6:	6a 00                	push   $0x0
  801be8:	6a 00                	push   $0x0
  801bea:	ff 75 10             	pushl  0x10(%ebp)
  801bed:	ff 75 0c             	pushl  0xc(%ebp)
  801bf0:	ff 75 08             	pushl  0x8(%ebp)
  801bf3:	6a 12                	push   $0x12
  801bf5:	e8 1f fb ff ff       	call   801719 <syscall>
  801bfa:	83 c4 18             	add    $0x18,%esp
	return ;
  801bfd:	90                   	nop
}
  801bfe:	c9                   	leave  
  801bff:	c3                   	ret    

00801c00 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801c00:	55                   	push   %ebp
  801c01:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801c03:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c06:	8b 45 08             	mov    0x8(%ebp),%eax
  801c09:	6a 00                	push   $0x0
  801c0b:	6a 00                	push   $0x0
  801c0d:	6a 00                	push   $0x0
  801c0f:	52                   	push   %edx
  801c10:	50                   	push   %eax
  801c11:	6a 2a                	push   $0x2a
  801c13:	e8 01 fb ff ff       	call   801719 <syscall>
  801c18:	83 c4 18             	add    $0x18,%esp
	return;
  801c1b:	90                   	nop
}
  801c1c:	c9                   	leave  
  801c1d:	c3                   	ret    

00801c1e <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801c1e:	55                   	push   %ebp
  801c1f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801c21:	6a 00                	push   $0x0
  801c23:	6a 00                	push   $0x0
  801c25:	6a 00                	push   $0x0
  801c27:	6a 00                	push   $0x0
  801c29:	6a 00                	push   $0x0
  801c2b:	6a 2b                	push   $0x2b
  801c2d:	e8 e7 fa ff ff       	call   801719 <syscall>
  801c32:	83 c4 18             	add    $0x18,%esp
}
  801c35:	c9                   	leave  
  801c36:	c3                   	ret    

00801c37 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801c37:	55                   	push   %ebp
  801c38:	89 e5                	mov    %esp,%ebp
  801c3a:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801c3d:	83 ec 04             	sub    $0x4,%esp
  801c40:	68 48 2c 80 00       	push   $0x802c48
  801c45:	68 0a 01 00 00       	push   $0x10a
  801c4a:	68 58 2c 80 00       	push   $0x802c58
  801c4f:	e8 12 e9 ff ff       	call   800566 <_panic>

00801c54 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801c54:	55                   	push   %ebp
  801c55:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801c57:	6a 00                	push   $0x0
  801c59:	6a 00                	push   $0x0
  801c5b:	6a 00                	push   $0x0
  801c5d:	ff 75 0c             	pushl  0xc(%ebp)
  801c60:	ff 75 08             	pushl  0x8(%ebp)
  801c63:	6a 33                	push   $0x33
  801c65:	e8 af fa ff ff       	call   801719 <syscall>
  801c6a:	83 c4 18             	add    $0x18,%esp
	return;
  801c6d:	90                   	nop
}
  801c6e:	c9                   	leave  
  801c6f:	c3                   	ret    

00801c70 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801c70:	55                   	push   %ebp
  801c71:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801c73:	6a 00                	push   $0x0
  801c75:	6a 00                	push   $0x0
  801c77:	6a 00                	push   $0x0
  801c79:	ff 75 0c             	pushl  0xc(%ebp)
  801c7c:	ff 75 08             	pushl  0x8(%ebp)
  801c7f:	6a 34                	push   $0x34
  801c81:	e8 93 fa ff ff       	call   801719 <syscall>
  801c86:	83 c4 18             	add    $0x18,%esp
	return ;
  801c89:	90                   	nop
}
  801c8a:	c9                   	leave  
  801c8b:	c3                   	ret    

00801c8c <ipc_create_data_message>:
#include<inc/error.h>

/********************/
/*User IPC Functions*/
/********************/
int ipc_create_data_message(uint8 *data, uint16 length, struct Message *msg) {
  801c8c:	55                   	push   %ebp
  801c8d:	89 e5                	mov    %esp,%ebp
  801c8f:	83 ec 14             	sub    $0x14,%esp
  801c92:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c95:	66 89 45 ec          	mov    %ax,-0x14(%ebp)
	//TODO: [PROJECT'26.IM#4] IPC#1 - [1] ipc_create_data_message
	//Your code is here
	//Comment the following line
	//panic("ipc_create_data_message() is not implemented yet...!!");
	//Note: msg is a return param (passed by reference)
	if(msg== NULL)return E_MB_OPER_FAILED;
  801c99:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801c9d:	75 07                	jne    801ca6 <ipc_create_data_message+0x1a>
  801c9f:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801ca4:	eb 68                	jmp    801d0e <ipc_create_data_message+0x82>
	if(length > MSG_MAX_SIZE) return E_MB_INV_MSG;
  801ca6:	66 81 7d ec 80 00    	cmpw   $0x80,-0x14(%ebp)
  801cac:	76 07                	jbe    801cb5 <ipc_create_data_message+0x29>
  801cae:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  801cb3:	eb 59                	jmp    801d0e <ipc_create_data_message+0x82>
	if(length>0 && data==NULL) return E_MB_INV_MSG;
  801cb5:	66 83 7d ec 00       	cmpw   $0x0,-0x14(%ebp)
  801cba:	74 0d                	je     801cc9 <ipc_create_data_message+0x3d>
  801cbc:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801cc0:	75 07                	jne    801cc9 <ipc_create_data_message+0x3d>
  801cc2:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  801cc7:	eb 45                	jmp    801d0e <ipc_create_data_message+0x82>
	msg->type =MSG_DATA;
  801cc9:	8b 45 10             	mov    0x10(%ebp),%eax
  801ccc:	c6 40 08 01          	movb   $0x1,0x8(%eax)
	msg->length = length;
  801cd0:	8b 55 10             	mov    0x10(%ebp),%edx
  801cd3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801cd6:	66 89 82 89 00 00 00 	mov    %ax,0x89(%edx)
	for(int i =0; i<length;i++)msg->data[i]=data[i];
  801cdd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801ce4:	eb 1a                	jmp    801d00 <ipc_create_data_message+0x74>
  801ce6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801ce9:	8b 45 08             	mov    0x8(%ebp),%eax
  801cec:	01 d0                	add    %edx,%eax
  801cee:	8a 00                	mov    (%eax),%al
  801cf0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801cf3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801cf6:	01 ca                	add    %ecx,%edx
  801cf8:	83 c2 09             	add    $0x9,%edx
  801cfb:	88 02                	mov    %al,(%edx)
  801cfd:	ff 45 fc             	incl   -0x4(%ebp)
  801d00:	0f b7 45 ec          	movzwl -0x14(%ebp),%eax
  801d04:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801d07:	7f dd                	jg     801ce6 <ipc_create_data_message+0x5a>
	return 0;
  801d09:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801d0e:	c9                   	leave  
  801d0f:	c3                   	ret    

00801d10 <ipc_send>:


int ipc_send(uint32 destMailboxHandle, struct Message *msg) {
  801d10:	55                   	push   %ebp
  801d11:	89 e5                	mov    %esp,%ebp
  801d13:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [4] ipc_send
	//Your code is here
	//Comment the following line
	//panic("ipc_send() is not implemented yet...!!");
	if(msg==NULL)return E_MB_OPER_FAILED;
  801d16:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801d1a:	75 07                	jne    801d23 <ipc_send+0x13>
  801d1c:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d21:	eb 6b                	jmp    801d8e <ipc_send+0x7e>
	if(msg->type==MSG_DATA && msg->length>MSG_MAX_SIZE) return E_MB_OPER_FAILED;
  801d23:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d26:	8a 40 08             	mov    0x8(%eax),%al
  801d29:	3c 01                	cmp    $0x1,%al
  801d2b:	75 17                	jne    801d44 <ipc_send+0x34>
  801d2d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d30:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801d37:	66 3d 80 00          	cmp    $0x80,%ax
  801d3b:	76 07                	jbe    801d44 <ipc_send+0x34>
  801d3d:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d42:	eb 4a                	jmp    801d8e <ipc_send+0x7e>
	if(msg->senderID!=myEnv->env_id) return E_MB_OPER_FAILED;
  801d44:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d47:	8b 10                	mov    (%eax),%edx
  801d49:	a1 20 30 80 00       	mov    0x803020,%eax
  801d4e:	8b 00                	mov    (%eax),%eax
  801d50:	39 c2                	cmp    %eax,%edx
  801d52:	74 07                	je     801d5b <ipc_send+0x4b>
  801d54:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d59:	eb 33                	jmp    801d8e <ipc_send+0x7e>
	int Elro;
	Elro=sys_ipc_send(destMailboxHandle,msg);
  801d5b:	83 ec 08             	sub    $0x8,%esp
  801d5e:	ff 75 0c             	pushl  0xc(%ebp)
  801d61:	ff 75 08             	pushl  0x8(%ebp)
  801d64:	e8 f6 02 00 00       	call   80205f <sys_ipc_send>
  801d69:	83 c4 10             	add    $0x10,%esp
  801d6c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(Elro<0) panic("ipcSend failed");
  801d6f:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801d73:	79 14                	jns    801d89 <ipc_send+0x79>
  801d75:	83 ec 04             	sub    $0x4,%esp
  801d78:	68 68 2c 80 00       	push   $0x802c68
  801d7d:	6a 29                	push   $0x29
  801d7f:	68 77 2c 80 00       	push   $0x802c77
  801d84:	e8 dd e7 ff ff       	call   800566 <_panic>
	return 0;
  801d89:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801d8e:	c9                   	leave  
  801d8f:	c3                   	ret    

00801d90 <ipc_receive>:


int ipc_receive(uint32 srcMailboxHandle, struct Message *msg) {
  801d90:	55                   	push   %ebp
  801d91:	89 e5                	mov    %esp,%ebp
  801d93:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [6] ipc_receive
	//Your code is here
	//Comment the following line
	//panic("ipc_receive() is not implemented yet...!!");
	if(msg == NULL)return E_MB_OPER_FAILED;
  801d96:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801d9a:	75 07                	jne    801da3 <ipc_receive+0x13>
  801d9c:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801da1:	eb 6d                	jmp    801e10 <ipc_receive+0x80>
	if(msg->length>MSG_MAX_SIZE) return E_MB_OPER_FAILED;
  801da3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801da6:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801dad:	66 3d 80 00          	cmp    $0x80,%ax
  801db1:	76 07                	jbe    801dba <ipc_receive+0x2a>
  801db3:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801db8:	eb 56                	jmp    801e10 <ipc_receive+0x80>
	if((msg->receiverID!= myEnv->env_id)&&(msg->receiverID!=UINT_MAX)) return E_MB_OPER_FAILED;
  801dba:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dbd:	8b 50 04             	mov    0x4(%eax),%edx
  801dc0:	a1 20 30 80 00       	mov    0x803020,%eax
  801dc5:	8b 00                	mov    (%eax),%eax
  801dc7:	39 c2                	cmp    %eax,%edx
  801dc9:	74 12                	je     801ddd <ipc_receive+0x4d>
  801dcb:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dce:	8b 40 04             	mov    0x4(%eax),%eax
  801dd1:	83 f8 ff             	cmp    $0xffffffff,%eax
  801dd4:	74 07                	je     801ddd <ipc_receive+0x4d>
  801dd6:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801ddb:	eb 33                	jmp    801e10 <ipc_receive+0x80>
	int Elroo;
	Elroo=sys_ipc_receive(srcMailboxHandle,msg);
  801ddd:	83 ec 08             	sub    $0x8,%esp
  801de0:	ff 75 0c             	pushl  0xc(%ebp)
  801de3:	ff 75 08             	pushl  0x8(%ebp)
  801de6:	e8 96 02 00 00       	call   802081 <sys_ipc_receive>
  801deb:	83 c4 10             	add    $0x10,%esp
  801dee:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(Elroo < 0) panic("ipcReceive failed");
  801df1:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801df5:	79 14                	jns    801e0b <ipc_receive+0x7b>
  801df7:	83 ec 04             	sub    $0x4,%esp
  801dfa:	68 81 2c 80 00       	push   $0x802c81
  801dff:	6a 38                	push   $0x38
  801e01:	68 77 2c 80 00       	push   $0x802c77
  801e06:	e8 5b e7 ff ff       	call   800566 <_panic>
	return 0;
  801e0b:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801e10:	c9                   	leave  
  801e11:	c3                   	ret    

00801e12 <ipc_broadcast>:

int ipc_broadcast(uint32 destMailboxHandle, struct Message *msg) {
  801e12:	55                   	push   %ebp
  801e13:	89 e5                	mov    %esp,%ebp
  801e15:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#5] IPC#2 - [6] ipc_broadcast
	//Your code is here
	//Comment the following line
	//panic("ipc_broadcast() is not implemented yet...!!");
    if(msg==NULL || (msg->type==MSG_DATA && msg->length>MSG_MAX_SIZE)) return E_MB_OPER_FAILED;
  801e18:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801e1c:	74 1a                	je     801e38 <ipc_broadcast+0x26>
  801e1e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e21:	8a 40 08             	mov    0x8(%eax),%al
  801e24:	3c 01                	cmp    $0x1,%al
  801e26:	75 17                	jne    801e3f <ipc_broadcast+0x2d>
  801e28:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e2b:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801e32:	66 3d 80 00          	cmp    $0x80,%ax
  801e36:	76 07                	jbe    801e3f <ipc_broadcast+0x2d>
  801e38:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801e3d:	eb 53                	jmp    801e92 <ipc_broadcast+0x80>
    if(msg->senderID!=myEnv->env_id || msg->receiverID!=UINT_MAX) return E_MB_OPER_FAILED;
  801e3f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e42:	8b 10                	mov    (%eax),%edx
  801e44:	a1 20 30 80 00       	mov    0x803020,%eax
  801e49:	8b 00                	mov    (%eax),%eax
  801e4b:	39 c2                	cmp    %eax,%edx
  801e4d:	75 0b                	jne    801e5a <ipc_broadcast+0x48>
  801e4f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e52:	8b 40 04             	mov    0x4(%eax),%eax
  801e55:	83 f8 ff             	cmp    $0xffffffff,%eax
  801e58:	74 07                	je     801e61 <ipc_broadcast+0x4f>
  801e5a:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801e5f:	eb 31                	jmp    801e92 <ipc_broadcast+0x80>
    int x=sys_ipc_broadcast(destMailboxHandle,msg);
  801e61:	83 ec 08             	sub    $0x8,%esp
  801e64:	ff 75 0c             	pushl  0xc(%ebp)
  801e67:	ff 75 08             	pushl  0x8(%ebp)
  801e6a:	e8 34 02 00 00       	call   8020a3 <sys_ipc_broadcast>
  801e6f:	83 c4 10             	add    $0x10,%esp
  801e72:	89 45 f4             	mov    %eax,-0xc(%ebp)
    if(x<0) panic("error in broadcast");
  801e75:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801e79:	79 14                	jns    801e8f <ipc_broadcast+0x7d>
  801e7b:	83 ec 04             	sub    $0x4,%esp
  801e7e:	68 93 2c 80 00       	push   $0x802c93
  801e83:	6a 44                	push   $0x44
  801e85:	68 77 2c 80 00       	push   $0x802c77
  801e8a:	e8 d7 e6 ff ff       	call   800566 <_panic>
    return x;
  801e8f:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801e92:	c9                   	leave  
  801e93:	c3                   	ret    

00801e94 <ipc_create_mailbox>:
/******************************************************************************/
//TODO: [PROJECT'26.IM#5] IPC#2 - [0] GIVEN FUNCTIONS
int ipc_create_mailbox(char *mailboxName)
{
  801e94:	55                   	push   %ebp
  801e95:	89 e5                	mov    %esp,%ebp
  801e97:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  801e9a:	a1 20 30 80 00       	mov    0x803020,%eax
  801e9f:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  801ea5:	83 f8 20             	cmp    $0x20,%eax
  801ea8:	75 21                	jne    801ecb <ipc_create_mailbox+0x37>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't create more\n", myEnv->env_id);
  801eaa:	a1 20 30 80 00       	mov    0x803020,%eax
  801eaf:	8b 00                	mov    (%eax),%eax
  801eb1:	83 ec 04             	sub    $0x4,%esp
  801eb4:	50                   	push   %eax
  801eb5:	68 a8 2c 80 00       	push   $0x802ca8
  801eba:	6a 7c                	push   $0x7c
  801ebc:	e8 a0 e9 ff ff       	call   800861 <cprintf_colored>
  801ec1:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801ec4:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801ec9:	eb 21                	jmp    801eec <ipc_create_mailbox+0x58>
	}
	//2. Call sys_ipc_create_mailbox()
	int ret = sys_ipc_create_mailbox(mailboxName);
  801ecb:	83 ec 0c             	sub    $0xc,%esp
  801ece:	ff 75 08             	pushl  0x8(%ebp)
  801ed1:	e8 48 01 00 00       	call   80201e <sys_ipc_create_mailbox>
  801ed6:	83 c4 10             	add    $0x10,%esp
  801ed9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//3. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  801edc:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801ee0:	79 07                	jns    801ee9 <ipc_create_mailbox+0x55>
  801ee2:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801ee7:	eb 03                	jmp    801eec <ipc_create_mailbox+0x58>
	return ret;
  801ee9:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801eec:	c9                   	leave  
  801eed:	c3                   	ret    

00801eee <ipc_delete_mailbox>:
int ipc_delete_mailbox(uint32 mailboxHandle)
{
  801eee:	55                   	push   %ebp
  801eef:	89 e5                	mov    %esp,%ebp
  801ef1:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_delete_mailbox()
	int ret = sys_ipc_delete_mailbox(mailboxHandle);
  801ef4:	83 ec 0c             	sub    $0xc,%esp
  801ef7:	ff 75 08             	pushl  0x8(%ebp)
  801efa:	e8 40 01 00 00       	call   80203f <sys_ipc_delete_mailbox>
  801eff:	83 c4 10             	add    $0x10,%esp
  801f02:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  801f05:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801f09:	79 07                	jns    801f12 <ipc_delete_mailbox+0x24>
  801f0b:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801f10:	eb 05                	jmp    801f17 <ipc_delete_mailbox+0x29>
	return 0;
  801f12:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801f17:	c9                   	leave  
  801f18:	c3                   	ret    

00801f19 <ipc_connect>:
int ipc_connect(uint32 ownerID, char *mailboxName, uint8 connectType)
{
  801f19:	55                   	push   %ebp
  801f1a:	89 e5                	mov    %esp,%ebp
  801f1c:	83 ec 28             	sub    $0x28,%esp
  801f1f:	8b 45 10             	mov    0x10(%ebp),%eax
  801f22:	88 45 e4             	mov    %al,-0x1c(%ebp)
	//panic("not implemented yet!");
	//1. If type = MB_OWNER, print error message and return E_MB_OPER_FAILED
	if (connectType == MB_OWNER)
  801f25:	80 7d e4 01          	cmpb   $0x1,-0x1c(%ebp)
  801f29:	75 21                	jne    801f4c <ipc_connect+0x33>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] is already the owner of %x mailbox! can't connect to it\n", myEnv->env_id, mailboxName);
  801f2b:	a1 20 30 80 00       	mov    0x803020,%eax
  801f30:	8b 00                	mov    (%eax),%eax
  801f32:	ff 75 0c             	pushl  0xc(%ebp)
  801f35:	50                   	push   %eax
  801f36:	68 dc 2c 80 00       	push   $0x802cdc
  801f3b:	6a 7c                	push   $0x7c
  801f3d:	e8 1f e9 ff ff       	call   800861 <cprintf_colored>
  801f42:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801f45:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801f4a:	eb 5a                	jmp    801fa6 <ipc_connect+0x8d>
	}
	//2. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  801f4c:	a1 20 30 80 00       	mov    0x803020,%eax
  801f51:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  801f57:	83 f8 20             	cmp    $0x20,%eax
  801f5a:	75 21                	jne    801f7d <ipc_connect+0x64>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't connect more\n", myEnv->env_id);
  801f5c:	a1 20 30 80 00       	mov    0x803020,%eax
  801f61:	8b 00                	mov    (%eax),%eax
  801f63:	83 ec 04             	sub    $0x4,%esp
  801f66:	50                   	push   %eax
  801f67:	68 1c 2d 80 00       	push   $0x802d1c
  801f6c:	6a 7c                	push   $0x7c
  801f6e:	e8 ee e8 ff ff       	call   800861 <cprintf_colored>
  801f73:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801f76:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801f7b:	eb 29                	jmp    801fa6 <ipc_connect+0x8d>
	}
	//3. Call sys_ipc_connect()
	int ret = sys_ipc_connect(ownerID, mailboxName, connectType);
  801f7d:	0f b6 45 e4          	movzbl -0x1c(%ebp),%eax
  801f81:	83 ec 04             	sub    $0x4,%esp
  801f84:	50                   	push   %eax
  801f85:	ff 75 0c             	pushl  0xc(%ebp)
  801f88:	ff 75 08             	pushl  0x8(%ebp)
  801f8b:	e8 43 00 00 00       	call   801fd3 <sys_ipc_connect>
  801f90:	83 c4 10             	add    $0x10,%esp
  801f93:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//4. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  801f96:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801f9a:	79 07                	jns    801fa3 <ipc_connect+0x8a>
  801f9c:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801fa1:	eb 03                	jmp    801fa6 <ipc_connect+0x8d>
		return ret;
  801fa3:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801fa6:	c9                   	leave  
  801fa7:	c3                   	ret    

00801fa8 <ipc_disconnect>:

int ipc_disconnect(uint32 mailboxHandle)
{
  801fa8:	55                   	push   %ebp
  801fa9:	89 e5                	mov    %esp,%ebp
  801fab:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_disconnect()
	int ret = sys_ipc_disconnect(mailboxHandle);
  801fae:	83 ec 0c             	sub    $0xc,%esp
  801fb1:	ff 75 08             	pushl  0x8(%ebp)
  801fb4:	e8 45 00 00 00       	call   801ffe <sys_ipc_disconnect>
  801fb9:	83 c4 10             	add    $0x10,%esp
  801fbc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  801fbf:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801fc3:	79 07                	jns    801fcc <ipc_disconnect+0x24>
  801fc5:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801fca:	eb 05                	jmp    801fd1 <ipc_disconnect+0x29>
	return 0;
  801fcc:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801fd1:	c9                   	leave  
  801fd2:	c3                   	ret    

00801fd3 <sys_ipc_connect>:

/***********************/
/*User IPC System Calls*/
/***********************/
int sys_ipc_connect(uint32 ownerID, char *mailboxName, uint8 type)
{
  801fd3:	55                   	push   %ebp
  801fd4:	89 e5                	mov    %esp,%ebp
  801fd6:	83 ec 18             	sub    $0x18,%esp
  801fd9:	8b 45 10             	mov    0x10(%ebp),%eax
  801fdc:	88 45 f4             	mov    %al,-0xc(%ebp)
	return syscall(SYS_ipc_connect, ownerID, (uint32)mailboxName, (uint32)type, 0, 0);
  801fdf:	0f b6 55 f4          	movzbl -0xc(%ebp),%edx
  801fe3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fe6:	83 ec 08             	sub    $0x8,%esp
  801fe9:	6a 00                	push   $0x0
  801feb:	6a 00                	push   $0x0
  801fed:	52                   	push   %edx
  801fee:	50                   	push   %eax
  801fef:	ff 75 08             	pushl  0x8(%ebp)
  801ff2:	6a 2c                	push   $0x2c
  801ff4:	e8 20 f7 ff ff       	call   801719 <syscall>
  801ff9:	83 c4 20             	add    $0x20,%esp
}
  801ffc:	c9                   	leave  
  801ffd:	c3                   	ret    

00801ffe <sys_ipc_disconnect>:
int sys_ipc_disconnect(uint32 mailboxHandle)
{
  801ffe:	55                   	push   %ebp
  801fff:	89 e5                	mov    %esp,%ebp
  802001:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_disconnect, mailboxHandle, 0, 0, 0, 0);
  802004:	83 ec 08             	sub    $0x8,%esp
  802007:	6a 00                	push   $0x0
  802009:	6a 00                	push   $0x0
  80200b:	6a 00                	push   $0x0
  80200d:	6a 00                	push   $0x0
  80200f:	ff 75 08             	pushl  0x8(%ebp)
  802012:	6a 2d                	push   $0x2d
  802014:	e8 00 f7 ff ff       	call   801719 <syscall>
  802019:	83 c4 20             	add    $0x20,%esp
}
  80201c:	c9                   	leave  
  80201d:	c3                   	ret    

0080201e <sys_ipc_create_mailbox>:
int sys_ipc_create_mailbox(char *mailboxName)
{
  80201e:	55                   	push   %ebp
  80201f:	89 e5                	mov    %esp,%ebp
  802021:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_create_mailbox, (uint32)mailboxName, 0, 0, 0, 0);
  802024:	8b 45 08             	mov    0x8(%ebp),%eax
  802027:	83 ec 08             	sub    $0x8,%esp
  80202a:	6a 00                	push   $0x0
  80202c:	6a 00                	push   $0x0
  80202e:	6a 00                	push   $0x0
  802030:	6a 00                	push   $0x0
  802032:	50                   	push   %eax
  802033:	6a 2e                	push   $0x2e
  802035:	e8 df f6 ff ff       	call   801719 <syscall>
  80203a:	83 c4 20             	add    $0x20,%esp
}
  80203d:	c9                   	leave  
  80203e:	c3                   	ret    

0080203f <sys_ipc_delete_mailbox>:
int sys_ipc_delete_mailbox(uint32 mailboxHandle)
{
  80203f:	55                   	push   %ebp
  802040:	89 e5                	mov    %esp,%ebp
  802042:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_delete_mailbox, mailboxHandle, 0, 0, 0, 0);
  802045:	83 ec 08             	sub    $0x8,%esp
  802048:	6a 00                	push   $0x0
  80204a:	6a 00                	push   $0x0
  80204c:	6a 00                	push   $0x0
  80204e:	6a 00                	push   $0x0
  802050:	ff 75 08             	pushl  0x8(%ebp)
  802053:	6a 2f                	push   $0x2f
  802055:	e8 bf f6 ff ff       	call   801719 <syscall>
  80205a:	83 c4 20             	add    $0x20,%esp
}
  80205d:	c9                   	leave  
  80205e:	c3                   	ret    

0080205f <sys_ipc_send>:
int sys_ipc_send(uint32 destMailboxHandle, struct Message *msg)
{
  80205f:	55                   	push   %ebp
  802060:	89 e5                	mov    %esp,%ebp
  802062:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_send, destMailboxHandle, (uint32)msg, 0, 0, 0);
  802065:	8b 45 0c             	mov    0xc(%ebp),%eax
  802068:	83 ec 08             	sub    $0x8,%esp
  80206b:	6a 00                	push   $0x0
  80206d:	6a 00                	push   $0x0
  80206f:	6a 00                	push   $0x0
  802071:	50                   	push   %eax
  802072:	ff 75 08             	pushl  0x8(%ebp)
  802075:	6a 30                	push   $0x30
  802077:	e8 9d f6 ff ff       	call   801719 <syscall>
  80207c:	83 c4 20             	add    $0x20,%esp
}
  80207f:	c9                   	leave  
  802080:	c3                   	ret    

00802081 <sys_ipc_receive>:
int sys_ipc_receive(uint32 srcMailboxHandle, struct Message *msg)
{
  802081:	55                   	push   %ebp
  802082:	89 e5                	mov    %esp,%ebp
  802084:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_receive, srcMailboxHandle, (uint32)msg, 0, 0, 0);
  802087:	8b 45 0c             	mov    0xc(%ebp),%eax
  80208a:	83 ec 08             	sub    $0x8,%esp
  80208d:	6a 00                	push   $0x0
  80208f:	6a 00                	push   $0x0
  802091:	6a 00                	push   $0x0
  802093:	50                   	push   %eax
  802094:	ff 75 08             	pushl  0x8(%ebp)
  802097:	6a 31                	push   $0x31
  802099:	e8 7b f6 ff ff       	call   801719 <syscall>
  80209e:	83 c4 20             	add    $0x20,%esp
}
  8020a1:	c9                   	leave  
  8020a2:	c3                   	ret    

008020a3 <sys_ipc_broadcast>:
int sys_ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  8020a3:	55                   	push   %ebp
  8020a4:	89 e5                	mov    %esp,%ebp
  8020a6:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_broadcast, destMailboxHandle, (uint32)msg, 0, 0, 0);
  8020a9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8020ac:	83 ec 08             	sub    $0x8,%esp
  8020af:	6a 00                	push   $0x0
  8020b1:	6a 00                	push   $0x0
  8020b3:	6a 00                	push   $0x0
  8020b5:	50                   	push   %eax
  8020b6:	ff 75 08             	pushl  0x8(%ebp)
  8020b9:	6a 32                	push   $0x32
  8020bb:	e8 59 f6 ff ff       	call   801719 <syscall>
  8020c0:	83 c4 20             	add    $0x20,%esp
}
  8020c3:	c9                   	leave  
  8020c4:	c3                   	ret    
  8020c5:	66 90                	xchg   %ax,%ax
  8020c7:	90                   	nop

008020c8 <__udivdi3>:
  8020c8:	55                   	push   %ebp
  8020c9:	57                   	push   %edi
  8020ca:	56                   	push   %esi
  8020cb:	53                   	push   %ebx
  8020cc:	83 ec 1c             	sub    $0x1c,%esp
  8020cf:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8020d3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8020d7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8020db:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8020df:	89 ca                	mov    %ecx,%edx
  8020e1:	89 f8                	mov    %edi,%eax
  8020e3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8020e7:	85 f6                	test   %esi,%esi
  8020e9:	75 2d                	jne    802118 <__udivdi3+0x50>
  8020eb:	39 cf                	cmp    %ecx,%edi
  8020ed:	77 65                	ja     802154 <__udivdi3+0x8c>
  8020ef:	89 fd                	mov    %edi,%ebp
  8020f1:	85 ff                	test   %edi,%edi
  8020f3:	75 0b                	jne    802100 <__udivdi3+0x38>
  8020f5:	b8 01 00 00 00       	mov    $0x1,%eax
  8020fa:	31 d2                	xor    %edx,%edx
  8020fc:	f7 f7                	div    %edi
  8020fe:	89 c5                	mov    %eax,%ebp
  802100:	31 d2                	xor    %edx,%edx
  802102:	89 c8                	mov    %ecx,%eax
  802104:	f7 f5                	div    %ebp
  802106:	89 c1                	mov    %eax,%ecx
  802108:	89 d8                	mov    %ebx,%eax
  80210a:	f7 f5                	div    %ebp
  80210c:	89 cf                	mov    %ecx,%edi
  80210e:	89 fa                	mov    %edi,%edx
  802110:	83 c4 1c             	add    $0x1c,%esp
  802113:	5b                   	pop    %ebx
  802114:	5e                   	pop    %esi
  802115:	5f                   	pop    %edi
  802116:	5d                   	pop    %ebp
  802117:	c3                   	ret    
  802118:	39 ce                	cmp    %ecx,%esi
  80211a:	77 28                	ja     802144 <__udivdi3+0x7c>
  80211c:	0f bd fe             	bsr    %esi,%edi
  80211f:	83 f7 1f             	xor    $0x1f,%edi
  802122:	75 40                	jne    802164 <__udivdi3+0x9c>
  802124:	39 ce                	cmp    %ecx,%esi
  802126:	72 0a                	jb     802132 <__udivdi3+0x6a>
  802128:	3b 44 24 08          	cmp    0x8(%esp),%eax
  80212c:	0f 87 9e 00 00 00    	ja     8021d0 <__udivdi3+0x108>
  802132:	b8 01 00 00 00       	mov    $0x1,%eax
  802137:	89 fa                	mov    %edi,%edx
  802139:	83 c4 1c             	add    $0x1c,%esp
  80213c:	5b                   	pop    %ebx
  80213d:	5e                   	pop    %esi
  80213e:	5f                   	pop    %edi
  80213f:	5d                   	pop    %ebp
  802140:	c3                   	ret    
  802141:	8d 76 00             	lea    0x0(%esi),%esi
  802144:	31 ff                	xor    %edi,%edi
  802146:	31 c0                	xor    %eax,%eax
  802148:	89 fa                	mov    %edi,%edx
  80214a:	83 c4 1c             	add    $0x1c,%esp
  80214d:	5b                   	pop    %ebx
  80214e:	5e                   	pop    %esi
  80214f:	5f                   	pop    %edi
  802150:	5d                   	pop    %ebp
  802151:	c3                   	ret    
  802152:	66 90                	xchg   %ax,%ax
  802154:	89 d8                	mov    %ebx,%eax
  802156:	f7 f7                	div    %edi
  802158:	31 ff                	xor    %edi,%edi
  80215a:	89 fa                	mov    %edi,%edx
  80215c:	83 c4 1c             	add    $0x1c,%esp
  80215f:	5b                   	pop    %ebx
  802160:	5e                   	pop    %esi
  802161:	5f                   	pop    %edi
  802162:	5d                   	pop    %ebp
  802163:	c3                   	ret    
  802164:	bd 20 00 00 00       	mov    $0x20,%ebp
  802169:	89 eb                	mov    %ebp,%ebx
  80216b:	29 fb                	sub    %edi,%ebx
  80216d:	89 f9                	mov    %edi,%ecx
  80216f:	d3 e6                	shl    %cl,%esi
  802171:	89 c5                	mov    %eax,%ebp
  802173:	88 d9                	mov    %bl,%cl
  802175:	d3 ed                	shr    %cl,%ebp
  802177:	89 e9                	mov    %ebp,%ecx
  802179:	09 f1                	or     %esi,%ecx
  80217b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80217f:	89 f9                	mov    %edi,%ecx
  802181:	d3 e0                	shl    %cl,%eax
  802183:	89 c5                	mov    %eax,%ebp
  802185:	89 d6                	mov    %edx,%esi
  802187:	88 d9                	mov    %bl,%cl
  802189:	d3 ee                	shr    %cl,%esi
  80218b:	89 f9                	mov    %edi,%ecx
  80218d:	d3 e2                	shl    %cl,%edx
  80218f:	8b 44 24 08          	mov    0x8(%esp),%eax
  802193:	88 d9                	mov    %bl,%cl
  802195:	d3 e8                	shr    %cl,%eax
  802197:	09 c2                	or     %eax,%edx
  802199:	89 d0                	mov    %edx,%eax
  80219b:	89 f2                	mov    %esi,%edx
  80219d:	f7 74 24 0c          	divl   0xc(%esp)
  8021a1:	89 d6                	mov    %edx,%esi
  8021a3:	89 c3                	mov    %eax,%ebx
  8021a5:	f7 e5                	mul    %ebp
  8021a7:	39 d6                	cmp    %edx,%esi
  8021a9:	72 19                	jb     8021c4 <__udivdi3+0xfc>
  8021ab:	74 0b                	je     8021b8 <__udivdi3+0xf0>
  8021ad:	89 d8                	mov    %ebx,%eax
  8021af:	31 ff                	xor    %edi,%edi
  8021b1:	e9 58 ff ff ff       	jmp    80210e <__udivdi3+0x46>
  8021b6:	66 90                	xchg   %ax,%ax
  8021b8:	8b 54 24 08          	mov    0x8(%esp),%edx
  8021bc:	89 f9                	mov    %edi,%ecx
  8021be:	d3 e2                	shl    %cl,%edx
  8021c0:	39 c2                	cmp    %eax,%edx
  8021c2:	73 e9                	jae    8021ad <__udivdi3+0xe5>
  8021c4:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8021c7:	31 ff                	xor    %edi,%edi
  8021c9:	e9 40 ff ff ff       	jmp    80210e <__udivdi3+0x46>
  8021ce:	66 90                	xchg   %ax,%ax
  8021d0:	31 c0                	xor    %eax,%eax
  8021d2:	e9 37 ff ff ff       	jmp    80210e <__udivdi3+0x46>
  8021d7:	90                   	nop

008021d8 <__umoddi3>:
  8021d8:	55                   	push   %ebp
  8021d9:	57                   	push   %edi
  8021da:	56                   	push   %esi
  8021db:	53                   	push   %ebx
  8021dc:	83 ec 1c             	sub    $0x1c,%esp
  8021df:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8021e3:	8b 74 24 34          	mov    0x34(%esp),%esi
  8021e7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8021eb:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8021ef:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8021f3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8021f7:	89 f3                	mov    %esi,%ebx
  8021f9:	89 fa                	mov    %edi,%edx
  8021fb:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8021ff:	89 34 24             	mov    %esi,(%esp)
  802202:	85 c0                	test   %eax,%eax
  802204:	75 1a                	jne    802220 <__umoddi3+0x48>
  802206:	39 f7                	cmp    %esi,%edi
  802208:	0f 86 a2 00 00 00    	jbe    8022b0 <__umoddi3+0xd8>
  80220e:	89 c8                	mov    %ecx,%eax
  802210:	89 f2                	mov    %esi,%edx
  802212:	f7 f7                	div    %edi
  802214:	89 d0                	mov    %edx,%eax
  802216:	31 d2                	xor    %edx,%edx
  802218:	83 c4 1c             	add    $0x1c,%esp
  80221b:	5b                   	pop    %ebx
  80221c:	5e                   	pop    %esi
  80221d:	5f                   	pop    %edi
  80221e:	5d                   	pop    %ebp
  80221f:	c3                   	ret    
  802220:	39 f0                	cmp    %esi,%eax
  802222:	0f 87 ac 00 00 00    	ja     8022d4 <__umoddi3+0xfc>
  802228:	0f bd e8             	bsr    %eax,%ebp
  80222b:	83 f5 1f             	xor    $0x1f,%ebp
  80222e:	0f 84 ac 00 00 00    	je     8022e0 <__umoddi3+0x108>
  802234:	bf 20 00 00 00       	mov    $0x20,%edi
  802239:	29 ef                	sub    %ebp,%edi
  80223b:	89 fe                	mov    %edi,%esi
  80223d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802241:	89 e9                	mov    %ebp,%ecx
  802243:	d3 e0                	shl    %cl,%eax
  802245:	89 d7                	mov    %edx,%edi
  802247:	89 f1                	mov    %esi,%ecx
  802249:	d3 ef                	shr    %cl,%edi
  80224b:	09 c7                	or     %eax,%edi
  80224d:	89 e9                	mov    %ebp,%ecx
  80224f:	d3 e2                	shl    %cl,%edx
  802251:	89 14 24             	mov    %edx,(%esp)
  802254:	89 d8                	mov    %ebx,%eax
  802256:	d3 e0                	shl    %cl,%eax
  802258:	89 c2                	mov    %eax,%edx
  80225a:	8b 44 24 08          	mov    0x8(%esp),%eax
  80225e:	d3 e0                	shl    %cl,%eax
  802260:	89 44 24 04          	mov    %eax,0x4(%esp)
  802264:	8b 44 24 08          	mov    0x8(%esp),%eax
  802268:	89 f1                	mov    %esi,%ecx
  80226a:	d3 e8                	shr    %cl,%eax
  80226c:	09 d0                	or     %edx,%eax
  80226e:	d3 eb                	shr    %cl,%ebx
  802270:	89 da                	mov    %ebx,%edx
  802272:	f7 f7                	div    %edi
  802274:	89 d3                	mov    %edx,%ebx
  802276:	f7 24 24             	mull   (%esp)
  802279:	89 c6                	mov    %eax,%esi
  80227b:	89 d1                	mov    %edx,%ecx
  80227d:	39 d3                	cmp    %edx,%ebx
  80227f:	0f 82 87 00 00 00    	jb     80230c <__umoddi3+0x134>
  802285:	0f 84 91 00 00 00    	je     80231c <__umoddi3+0x144>
  80228b:	8b 54 24 04          	mov    0x4(%esp),%edx
  80228f:	29 f2                	sub    %esi,%edx
  802291:	19 cb                	sbb    %ecx,%ebx
  802293:	89 d8                	mov    %ebx,%eax
  802295:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802299:	d3 e0                	shl    %cl,%eax
  80229b:	89 e9                	mov    %ebp,%ecx
  80229d:	d3 ea                	shr    %cl,%edx
  80229f:	09 d0                	or     %edx,%eax
  8022a1:	89 e9                	mov    %ebp,%ecx
  8022a3:	d3 eb                	shr    %cl,%ebx
  8022a5:	89 da                	mov    %ebx,%edx
  8022a7:	83 c4 1c             	add    $0x1c,%esp
  8022aa:	5b                   	pop    %ebx
  8022ab:	5e                   	pop    %esi
  8022ac:	5f                   	pop    %edi
  8022ad:	5d                   	pop    %ebp
  8022ae:	c3                   	ret    
  8022af:	90                   	nop
  8022b0:	89 fd                	mov    %edi,%ebp
  8022b2:	85 ff                	test   %edi,%edi
  8022b4:	75 0b                	jne    8022c1 <__umoddi3+0xe9>
  8022b6:	b8 01 00 00 00       	mov    $0x1,%eax
  8022bb:	31 d2                	xor    %edx,%edx
  8022bd:	f7 f7                	div    %edi
  8022bf:	89 c5                	mov    %eax,%ebp
  8022c1:	89 f0                	mov    %esi,%eax
  8022c3:	31 d2                	xor    %edx,%edx
  8022c5:	f7 f5                	div    %ebp
  8022c7:	89 c8                	mov    %ecx,%eax
  8022c9:	f7 f5                	div    %ebp
  8022cb:	89 d0                	mov    %edx,%eax
  8022cd:	e9 44 ff ff ff       	jmp    802216 <__umoddi3+0x3e>
  8022d2:	66 90                	xchg   %ax,%ax
  8022d4:	89 c8                	mov    %ecx,%eax
  8022d6:	89 f2                	mov    %esi,%edx
  8022d8:	83 c4 1c             	add    $0x1c,%esp
  8022db:	5b                   	pop    %ebx
  8022dc:	5e                   	pop    %esi
  8022dd:	5f                   	pop    %edi
  8022de:	5d                   	pop    %ebp
  8022df:	c3                   	ret    
  8022e0:	3b 04 24             	cmp    (%esp),%eax
  8022e3:	72 06                	jb     8022eb <__umoddi3+0x113>
  8022e5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8022e9:	77 0f                	ja     8022fa <__umoddi3+0x122>
  8022eb:	89 f2                	mov    %esi,%edx
  8022ed:	29 f9                	sub    %edi,%ecx
  8022ef:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8022f3:	89 14 24             	mov    %edx,(%esp)
  8022f6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8022fa:	8b 44 24 04          	mov    0x4(%esp),%eax
  8022fe:	8b 14 24             	mov    (%esp),%edx
  802301:	83 c4 1c             	add    $0x1c,%esp
  802304:	5b                   	pop    %ebx
  802305:	5e                   	pop    %esi
  802306:	5f                   	pop    %edi
  802307:	5d                   	pop    %ebp
  802308:	c3                   	ret    
  802309:	8d 76 00             	lea    0x0(%esi),%esi
  80230c:	2b 04 24             	sub    (%esp),%eax
  80230f:	19 fa                	sbb    %edi,%edx
  802311:	89 d1                	mov    %edx,%ecx
  802313:	89 c6                	mov    %eax,%esi
  802315:	e9 71 ff ff ff       	jmp    80228b <__umoddi3+0xb3>
  80231a:	66 90                	xchg   %ax,%ax
  80231c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802320:	72 ea                	jb     80230c <__umoddi3+0x134>
  802322:	89 d9                	mov    %ebx,%ecx
  802324:	e9 62 ff ff ff       	jmp    80228b <__umoddi3+0xb3>
