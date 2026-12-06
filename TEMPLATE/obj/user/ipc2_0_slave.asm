
obj/user/ipc2_0_slave:     file format elf32-i386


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
  800031:	e8 92 09 00 00       	call   8009c8 <libmain>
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
  80003e:	81 ec 0c 01 00 00    	sub    $0x10c,%esp
	printStats = 0;
  800044:	c7 05 00 40 80 00 00 	movl   $0x0,0x804000
  80004b:	00 00 00 

	rsttst();
  80004e:	e8 33 21 00 00       	call   802186 <rsttst>
	int ret;

	//Env ID
	int envID = myEnv->env_id;
  800053:	a1 20 40 80 00       	mov    0x804020,%eax
  800058:	8b 00                	mov    (%eax),%eax
  80005a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	char myID[NAMELEN];
	ltostr(envID, myID);
  80005d:	83 ec 08             	sub    $0x8,%esp
  800060:	8d 45 8c             	lea    -0x74(%ebp),%eax
  800063:	50                   	push   %eax
  800064:	ff 75 e4             	pushl  -0x1c(%ebp)
  800067:	e8 d4 1a 00 00       	call   801b40 <ltostr>
  80006c:	83 c4 10             	add    $0x10,%esp

	//Create Mailboxes
	cprintf_colored(TEXT_cyan, "%~\n1. Create Mailboxes\n") ;
  80006f:	83 ec 08             	sub    $0x8,%esp
  800072:	68 20 2a 80 00       	push   $0x802a20
  800077:	6a 03                	push   $0x3
  800079:	e8 c1 0e 00 00       	call   800f3f <cprintf_colored>
  80007e:	83 c4 10             	add    $0x10,%esp
	int handle1 = sys_ipc_create_mailbox("MB1");
  800081:	83 ec 0c             	sub    $0xc,%esp
  800084:	68 38 2a 80 00       	push   $0x802a38
  800089:	e8 6e 26 00 00       	call   8026fc <sys_ipc_create_mailbox>
  80008e:	83 c4 10             	add    $0x10,%esp
  800091:	89 45 e0             	mov    %eax,-0x20(%ebp)
	if (handle1 < 0) {panic("%~Failed to create MB\n"); }
  800094:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800098:	79 14                	jns    8000ae <_main+0x76>
  80009a:	83 ec 04             	sub    $0x4,%esp
  80009d:	68 3c 2a 80 00       	push   $0x802a3c
  8000a2:	6a 1a                	push   $0x1a
  8000a4:	68 53 2a 80 00       	push   $0x802a53
  8000a9:	e8 96 0b 00 00       	call   800c44 <_panic>
	int handle2 = sys_ipc_create_mailbox("MB2");
  8000ae:	83 ec 0c             	sub    $0xc,%esp
  8000b1:	68 67 2a 80 00       	push   $0x802a67
  8000b6:	e8 41 26 00 00       	call   8026fc <sys_ipc_create_mailbox>
  8000bb:	83 c4 10             	add    $0x10,%esp
  8000be:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (handle2 < 0) {panic("%~Failed to create MB\n"); }
  8000c1:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8000c5:	79 14                	jns    8000db <_main+0xa3>
  8000c7:	83 ec 04             	sub    $0x4,%esp
  8000ca:	68 3c 2a 80 00       	push   $0x802a3c
  8000cf:	6a 1c                	push   $0x1c
  8000d1:	68 53 2a 80 00       	push   $0x802a53
  8000d6:	e8 69 0b 00 00       	call   800c44 <_panic>
	int handle3 = sys_ipc_create_mailbox("MB3");
  8000db:	83 ec 0c             	sub    $0xc,%esp
  8000de:	68 6b 2a 80 00       	push   $0x802a6b
  8000e3:	e8 14 26 00 00       	call   8026fc <sys_ipc_create_mailbox>
  8000e8:	83 c4 10             	add    $0x10,%esp
  8000eb:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if (handle3 < 0) {panic("%~Failed to create MB\n"); }
  8000ee:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  8000f2:	79 14                	jns    800108 <_main+0xd0>
  8000f4:	83 ec 04             	sub    $0x4,%esp
  8000f7:	68 3c 2a 80 00       	push   $0x802a3c
  8000fc:	6a 1e                	push   $0x1e
  8000fe:	68 53 2a 80 00       	push   $0x802a53
  800103:	e8 3c 0b 00 00       	call   800c44 <_panic>

	char token[20] ;
	char separator[2] = "@";
  800108:	66 c7 85 76 ff ff ff 	movw   $0x40,-0x8a(%ebp)
  80010f:	40 00 
	char getMBCmd[NAMELEN] = "__GetMailbox@";
  800111:	8d 85 36 ff ff ff    	lea    -0xca(%ebp),%eax
  800117:	bb e9 2d 80 00       	mov    $0x802de9,%ebx
  80011c:	ba 0e 00 00 00       	mov    $0xe,%edx
  800121:	89 c7                	mov    %eax,%edi
  800123:	89 de                	mov    %ebx,%esi
  800125:	89 d1                	mov    %edx,%ecx
  800127:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800129:	8d 95 44 ff ff ff    	lea    -0xbc(%ebp),%edx
  80012f:	b9 32 00 00 00       	mov    $0x32,%ecx
  800134:	b0 00                	mov    $0x0,%al
  800136:	89 d7                	mov    %edx,%edi
  800138:	f3 aa                	rep stos %al,%es:(%edi)
	char cmd1[NAMELEN]  ;

	//Connect to the Master Mailboxes
	int senderHandle, receiverHandle ;
	cprintf_colored(TEXT_cyan, "%~\n2. Connect to the Master Mailboxes\n") ;
  80013a:	83 ec 08             	sub    $0x8,%esp
  80013d:	68 70 2a 80 00       	push   $0x802a70
  800142:	6a 03                	push   $0x3
  800144:	e8 f6 0d 00 00       	call   800f3f <cprintf_colored>
  800149:	83 c4 10             	add    $0x10,%esp
	{
		senderHandle = ipc_connect(myEnv->env_parent_id, "MainMB1", MB_SENDER);
  80014c:	a1 20 40 80 00       	mov    0x804020,%eax
  800151:	8b 40 04             	mov    0x4(%eax),%eax
  800154:	83 ec 04             	sub    $0x4,%esp
  800157:	6a 02                	push   $0x2
  800159:	68 97 2a 80 00       	push   $0x802a97
  80015e:	50                   	push   %eax
  80015f:	e8 93 24 00 00       	call   8025f7 <ipc_connect>
  800164:	83 c4 10             	add    $0x10,%esp
  800167:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		receiverHandle = ipc_connect(myEnv->env_parent_id, "MainMB2", MB_RECEIVER);
  80016a:	a1 20 40 80 00       	mov    0x804020,%eax
  80016f:	8b 40 04             	mov    0x4(%eax),%eax
  800172:	83 ec 04             	sub    $0x4,%esp
  800175:	6a 03                	push   $0x3
  800177:	68 9f 2a 80 00       	push   $0x802a9f
  80017c:	50                   	push   %eax
  80017d:	e8 75 24 00 00       	call   8025f7 <ipc_connect>
  800182:	83 c4 10             	add    $0x10,%esp
  800185:	89 45 d0             	mov    %eax,-0x30(%ebp)
	}
	//Test Successful Cases of Get Mailbox
	cprintf_colored(TEXT_cyan, "%~\n3. Test Successful Cases of Get Mailbox\n") ;
  800188:	83 ec 08             	sub    $0x8,%esp
  80018b:	68 a8 2a 80 00       	push   $0x802aa8
  800190:	6a 03                	push   $0x3
  800192:	e8 a8 0d 00 00       	call   800f3f <cprintf_colored>
  800197:	83 c4 10             	add    $0x10,%esp
	{
		cprintf_colored(TEXT_light_cyan, "%~\n	a. Owner and get as Owner\n") ;
  80019a:	83 ec 08             	sub    $0x8,%esp
  80019d:	68 d4 2a 80 00       	push   $0x802ad4
  8001a2:	6a 0b                	push   $0xb
  8001a4:	e8 96 0d 00 00       	call   800f3f <cprintf_colored>
  8001a9:	83 c4 10             	add    $0x10,%esp
		ltostr(handle1, token);strcconcat(getMBCmd, token, cmd1);strcconcat(cmd1, separator, cmd1);
  8001ac:	83 ec 08             	sub    $0x8,%esp
  8001af:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  8001b5:	50                   	push   %eax
  8001b6:	ff 75 e0             	pushl  -0x20(%ebp)
  8001b9:	e8 82 19 00 00       	call   801b40 <ltostr>
  8001be:	83 c4 10             	add    $0x10,%esp
  8001c1:	83 ec 04             	sub    $0x4,%esp
  8001c4:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  8001ca:	50                   	push   %eax
  8001cb:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  8001d1:	50                   	push   %eax
  8001d2:	8d 85 36 ff ff ff    	lea    -0xca(%ebp),%eax
  8001d8:	50                   	push   %eax
  8001d9:	e8 3b 1a 00 00       	call   801c19 <strcconcat>
  8001de:	83 c4 10             	add    $0x10,%esp
  8001e1:	83 ec 04             	sub    $0x4,%esp
  8001e4:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  8001ea:	50                   	push   %eax
  8001eb:	8d 85 76 ff ff ff    	lea    -0x8a(%ebp),%eax
  8001f1:	50                   	push   %eax
  8001f2:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  8001f8:	50                   	push   %eax
  8001f9:	e8 1b 1a 00 00       	call   801c19 <strcconcat>
  8001fe:	83 c4 10             	add    $0x10,%esp
		ltostr(MB_OWNER, token);strcconcat(cmd1, token, cmd1);
  800201:	83 ec 08             	sub    $0x8,%esp
  800204:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  80020a:	50                   	push   %eax
  80020b:	6a 01                	push   $0x1
  80020d:	e8 2e 19 00 00       	call   801b40 <ltostr>
  800212:	83 c4 10             	add    $0x10,%esp
  800215:	83 ec 04             	sub    $0x4,%esp
  800218:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  80021e:	50                   	push   %eax
  80021f:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  800225:	50                   	push   %eax
  800226:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  80022c:	50                   	push   %eax
  80022d:	e8 e7 19 00 00       	call   801c19 <strcconcat>
  800232:	83 c4 10             	add    $0x10,%esp
		sys_utilities(cmd1, (uint32)&ret);
  800235:	8d 45 cc             	lea    -0x34(%ebp),%eax
  800238:	83 ec 08             	sub    $0x8,%esp
  80023b:	50                   	push   %eax
  80023c:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  800242:	50                   	push   %eax
  800243:	e8 96 20 00 00       	call   8022de <sys_utilities>
  800248:	83 c4 10             	add    $0x10,%esp
		if (ret != 0) { panic("ERROR: failed to get mailbox as owner!"); }
  80024b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80024e:	85 c0                	test   %eax,%eax
  800250:	74 14                	je     800266 <_main+0x22e>
  800252:	83 ec 04             	sub    $0x4,%esp
  800255:	68 f4 2a 80 00       	push   $0x802af4
  80025a:	6a 33                	push   $0x33
  80025c:	68 53 2a 80 00       	push   $0x802a53
  800261:	e8 de 09 00 00       	call   800c44 <_panic>

		cprintf_colored(TEXT_light_cyan, "%~\n	b. Owner and get as Sender\n") ;
  800266:	83 ec 08             	sub    $0x8,%esp
  800269:	68 1c 2b 80 00       	push   $0x802b1c
  80026e:	6a 0b                	push   $0xb
  800270:	e8 ca 0c 00 00       	call   800f3f <cprintf_colored>
  800275:	83 c4 10             	add    $0x10,%esp
		ltostr(handle2, token);strcconcat(getMBCmd, token, cmd1);strcconcat(cmd1, separator, cmd1);
  800278:	83 ec 08             	sub    $0x8,%esp
  80027b:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  800281:	50                   	push   %eax
  800282:	ff 75 dc             	pushl  -0x24(%ebp)
  800285:	e8 b6 18 00 00       	call   801b40 <ltostr>
  80028a:	83 c4 10             	add    $0x10,%esp
  80028d:	83 ec 04             	sub    $0x4,%esp
  800290:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  800296:	50                   	push   %eax
  800297:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  80029d:	50                   	push   %eax
  80029e:	8d 85 36 ff ff ff    	lea    -0xca(%ebp),%eax
  8002a4:	50                   	push   %eax
  8002a5:	e8 6f 19 00 00       	call   801c19 <strcconcat>
  8002aa:	83 c4 10             	add    $0x10,%esp
  8002ad:	83 ec 04             	sub    $0x4,%esp
  8002b0:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  8002b6:	50                   	push   %eax
  8002b7:	8d 85 76 ff ff ff    	lea    -0x8a(%ebp),%eax
  8002bd:	50                   	push   %eax
  8002be:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  8002c4:	50                   	push   %eax
  8002c5:	e8 4f 19 00 00       	call   801c19 <strcconcat>
  8002ca:	83 c4 10             	add    $0x10,%esp
		ltostr(MB_SENDER, token);strcconcat(cmd1, token, cmd1);
  8002cd:	83 ec 08             	sub    $0x8,%esp
  8002d0:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  8002d6:	50                   	push   %eax
  8002d7:	6a 02                	push   $0x2
  8002d9:	e8 62 18 00 00       	call   801b40 <ltostr>
  8002de:	83 c4 10             	add    $0x10,%esp
  8002e1:	83 ec 04             	sub    $0x4,%esp
  8002e4:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  8002ea:	50                   	push   %eax
  8002eb:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  8002f1:	50                   	push   %eax
  8002f2:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  8002f8:	50                   	push   %eax
  8002f9:	e8 1b 19 00 00       	call   801c19 <strcconcat>
  8002fe:	83 c4 10             	add    $0x10,%esp
		sys_utilities(cmd1, (uint32)&ret);
  800301:	8d 45 cc             	lea    -0x34(%ebp),%eax
  800304:	83 ec 08             	sub    $0x8,%esp
  800307:	50                   	push   %eax
  800308:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  80030e:	50                   	push   %eax
  80030f:	e8 ca 1f 00 00       	call   8022de <sys_utilities>
  800314:	83 c4 10             	add    $0x10,%esp
		if (ret != 0) { panic("ERROR: failed to get mailbox as sender!"); }
  800317:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80031a:	85 c0                	test   %eax,%eax
  80031c:	74 14                	je     800332 <_main+0x2fa>
  80031e:	83 ec 04             	sub    $0x4,%esp
  800321:	68 3c 2b 80 00       	push   $0x802b3c
  800326:	6a 39                	push   $0x39
  800328:	68 53 2a 80 00       	push   $0x802a53
  80032d:	e8 12 09 00 00       	call   800c44 <_panic>

		cprintf_colored(TEXT_light_cyan, "%~\n	c. Owner and get as Receiver\n") ;
  800332:	83 ec 08             	sub    $0x8,%esp
  800335:	68 64 2b 80 00       	push   $0x802b64
  80033a:	6a 0b                	push   $0xb
  80033c:	e8 fe 0b 00 00       	call   800f3f <cprintf_colored>
  800341:	83 c4 10             	add    $0x10,%esp
		ltostr(handle3, token);strcconcat(getMBCmd, token, cmd1);strcconcat(cmd1, separator, cmd1);
  800344:	83 ec 08             	sub    $0x8,%esp
  800347:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  80034d:	50                   	push   %eax
  80034e:	ff 75 d8             	pushl  -0x28(%ebp)
  800351:	e8 ea 17 00 00       	call   801b40 <ltostr>
  800356:	83 c4 10             	add    $0x10,%esp
  800359:	83 ec 04             	sub    $0x4,%esp
  80035c:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  800362:	50                   	push   %eax
  800363:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  800369:	50                   	push   %eax
  80036a:	8d 85 36 ff ff ff    	lea    -0xca(%ebp),%eax
  800370:	50                   	push   %eax
  800371:	e8 a3 18 00 00       	call   801c19 <strcconcat>
  800376:	83 c4 10             	add    $0x10,%esp
  800379:	83 ec 04             	sub    $0x4,%esp
  80037c:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  800382:	50                   	push   %eax
  800383:	8d 85 76 ff ff ff    	lea    -0x8a(%ebp),%eax
  800389:	50                   	push   %eax
  80038a:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  800390:	50                   	push   %eax
  800391:	e8 83 18 00 00       	call   801c19 <strcconcat>
  800396:	83 c4 10             	add    $0x10,%esp
		ltostr(MB_RECEIVER, token);strcconcat(cmd1, token, cmd1);
  800399:	83 ec 08             	sub    $0x8,%esp
  80039c:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  8003a2:	50                   	push   %eax
  8003a3:	6a 03                	push   $0x3
  8003a5:	e8 96 17 00 00       	call   801b40 <ltostr>
  8003aa:	83 c4 10             	add    $0x10,%esp
  8003ad:	83 ec 04             	sub    $0x4,%esp
  8003b0:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  8003b6:	50                   	push   %eax
  8003b7:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  8003bd:	50                   	push   %eax
  8003be:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  8003c4:	50                   	push   %eax
  8003c5:	e8 4f 18 00 00       	call   801c19 <strcconcat>
  8003ca:	83 c4 10             	add    $0x10,%esp
		sys_utilities(cmd1, (uint32)&ret);
  8003cd:	8d 45 cc             	lea    -0x34(%ebp),%eax
  8003d0:	83 ec 08             	sub    $0x8,%esp
  8003d3:	50                   	push   %eax
  8003d4:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  8003da:	50                   	push   %eax
  8003db:	e8 fe 1e 00 00       	call   8022de <sys_utilities>
  8003e0:	83 c4 10             	add    $0x10,%esp
		if (ret != 0) { panic("ERROR: failed to get mailbox as receiver!"); }
  8003e3:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8003e6:	85 c0                	test   %eax,%eax
  8003e8:	74 14                	je     8003fe <_main+0x3c6>
  8003ea:	83 ec 04             	sub    $0x4,%esp
  8003ed:	68 88 2b 80 00       	push   $0x802b88
  8003f2:	6a 3f                	push   $0x3f
  8003f4:	68 53 2a 80 00       	push   $0x802a53
  8003f9:	e8 46 08 00 00       	call   800c44 <_panic>

		cprintf_colored(TEXT_light_cyan, "%~\n	d. Sender and get as Sender\n") ;
  8003fe:	83 ec 08             	sub    $0x8,%esp
  800401:	68 b4 2b 80 00       	push   $0x802bb4
  800406:	6a 0b                	push   $0xb
  800408:	e8 32 0b 00 00       	call   800f3f <cprintf_colored>
  80040d:	83 c4 10             	add    $0x10,%esp
		ltostr(senderHandle, token);strcconcat(getMBCmd, token, cmd1);strcconcat(cmd1, separator, cmd1);
  800410:	83 ec 08             	sub    $0x8,%esp
  800413:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  800419:	50                   	push   %eax
  80041a:	ff 75 d4             	pushl  -0x2c(%ebp)
  80041d:	e8 1e 17 00 00       	call   801b40 <ltostr>
  800422:	83 c4 10             	add    $0x10,%esp
  800425:	83 ec 04             	sub    $0x4,%esp
  800428:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  80042e:	50                   	push   %eax
  80042f:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  800435:	50                   	push   %eax
  800436:	8d 85 36 ff ff ff    	lea    -0xca(%ebp),%eax
  80043c:	50                   	push   %eax
  80043d:	e8 d7 17 00 00       	call   801c19 <strcconcat>
  800442:	83 c4 10             	add    $0x10,%esp
  800445:	83 ec 04             	sub    $0x4,%esp
  800448:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  80044e:	50                   	push   %eax
  80044f:	8d 85 76 ff ff ff    	lea    -0x8a(%ebp),%eax
  800455:	50                   	push   %eax
  800456:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  80045c:	50                   	push   %eax
  80045d:	e8 b7 17 00 00       	call   801c19 <strcconcat>
  800462:	83 c4 10             	add    $0x10,%esp
		ltostr(MB_SENDER, token);strcconcat(cmd1, token, cmd1);
  800465:	83 ec 08             	sub    $0x8,%esp
  800468:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  80046e:	50                   	push   %eax
  80046f:	6a 02                	push   $0x2
  800471:	e8 ca 16 00 00       	call   801b40 <ltostr>
  800476:	83 c4 10             	add    $0x10,%esp
  800479:	83 ec 04             	sub    $0x4,%esp
  80047c:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  800482:	50                   	push   %eax
  800483:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  800489:	50                   	push   %eax
  80048a:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  800490:	50                   	push   %eax
  800491:	e8 83 17 00 00       	call   801c19 <strcconcat>
  800496:	83 c4 10             	add    $0x10,%esp
		sys_utilities(cmd1, (uint32)&ret);
  800499:	8d 45 cc             	lea    -0x34(%ebp),%eax
  80049c:	83 ec 08             	sub    $0x8,%esp
  80049f:	50                   	push   %eax
  8004a0:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  8004a6:	50                   	push   %eax
  8004a7:	e8 32 1e 00 00       	call   8022de <sys_utilities>
  8004ac:	83 c4 10             	add    $0x10,%esp
		if (ret != 0) { panic("ERROR: failed to get mailbox as sender!"); }
  8004af:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8004b2:	85 c0                	test   %eax,%eax
  8004b4:	74 14                	je     8004ca <_main+0x492>
  8004b6:	83 ec 04             	sub    $0x4,%esp
  8004b9:	68 3c 2b 80 00       	push   $0x802b3c
  8004be:	6a 45                	push   $0x45
  8004c0:	68 53 2a 80 00       	push   $0x802a53
  8004c5:	e8 7a 07 00 00       	call   800c44 <_panic>

		cprintf_colored(TEXT_light_cyan, "%~\n	e. Receiver and get as Receiver\n") ;
  8004ca:	83 ec 08             	sub    $0x8,%esp
  8004cd:	68 d8 2b 80 00       	push   $0x802bd8
  8004d2:	6a 0b                	push   $0xb
  8004d4:	e8 66 0a 00 00       	call   800f3f <cprintf_colored>
  8004d9:	83 c4 10             	add    $0x10,%esp
		ltostr(receiverHandle, token);strcconcat(getMBCmd, token, cmd1);strcconcat(cmd1, separator, cmd1);
  8004dc:	83 ec 08             	sub    $0x8,%esp
  8004df:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  8004e5:	50                   	push   %eax
  8004e6:	ff 75 d0             	pushl  -0x30(%ebp)
  8004e9:	e8 52 16 00 00       	call   801b40 <ltostr>
  8004ee:	83 c4 10             	add    $0x10,%esp
  8004f1:	83 ec 04             	sub    $0x4,%esp
  8004f4:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  8004fa:	50                   	push   %eax
  8004fb:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  800501:	50                   	push   %eax
  800502:	8d 85 36 ff ff ff    	lea    -0xca(%ebp),%eax
  800508:	50                   	push   %eax
  800509:	e8 0b 17 00 00       	call   801c19 <strcconcat>
  80050e:	83 c4 10             	add    $0x10,%esp
  800511:	83 ec 04             	sub    $0x4,%esp
  800514:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  80051a:	50                   	push   %eax
  80051b:	8d 85 76 ff ff ff    	lea    -0x8a(%ebp),%eax
  800521:	50                   	push   %eax
  800522:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  800528:	50                   	push   %eax
  800529:	e8 eb 16 00 00       	call   801c19 <strcconcat>
  80052e:	83 c4 10             	add    $0x10,%esp
		ltostr(MB_RECEIVER, token);strcconcat(cmd1, token, cmd1);
  800531:	83 ec 08             	sub    $0x8,%esp
  800534:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  80053a:	50                   	push   %eax
  80053b:	6a 03                	push   $0x3
  80053d:	e8 fe 15 00 00       	call   801b40 <ltostr>
  800542:	83 c4 10             	add    $0x10,%esp
  800545:	83 ec 04             	sub    $0x4,%esp
  800548:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  80054e:	50                   	push   %eax
  80054f:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  800555:	50                   	push   %eax
  800556:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  80055c:	50                   	push   %eax
  80055d:	e8 b7 16 00 00       	call   801c19 <strcconcat>
  800562:	83 c4 10             	add    $0x10,%esp
		sys_utilities(cmd1, (uint32)&ret);
  800565:	8d 45 cc             	lea    -0x34(%ebp),%eax
  800568:	83 ec 08             	sub    $0x8,%esp
  80056b:	50                   	push   %eax
  80056c:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  800572:	50                   	push   %eax
  800573:	e8 66 1d 00 00       	call   8022de <sys_utilities>
  800578:	83 c4 10             	add    $0x10,%esp
		if (ret != 0) { panic("ERROR: failed to get mailbox as receiver!"); }
  80057b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80057e:	85 c0                	test   %eax,%eax
  800580:	74 14                	je     800596 <_main+0x55e>
  800582:	83 ec 04             	sub    $0x4,%esp
  800585:	68 88 2b 80 00       	push   $0x802b88
  80058a:	6a 4b                	push   $0x4b
  80058c:	68 53 2a 80 00       	push   $0x802a53
  800591:	e8 ae 06 00 00       	call   800c44 <_panic>

	}

	//Test Failure Cases of Get Mailbox
	cprintf_colored(TEXT_cyan, "%~\n4. Test Failure Cases of Get Mailbox\n") ;
  800596:	83 ec 08             	sub    $0x8,%esp
  800599:	68 00 2c 80 00       	push   $0x802c00
  80059e:	6a 03                	push   $0x3
  8005a0:	e8 9a 09 00 00       	call   800f3f <cprintf_colored>
  8005a5:	83 c4 10             	add    $0x10,%esp
	{
		cprintf_colored(TEXT_light_cyan, "%~\n	a. mailbox handle not exist\n") ;
  8005a8:	83 ec 08             	sub    $0x8,%esp
  8005ab:	68 2c 2c 80 00       	push   $0x802c2c
  8005b0:	6a 0b                	push   $0xb
  8005b2:	e8 88 09 00 00       	call   800f3f <cprintf_colored>
  8005b7:	83 c4 10             	add    $0x10,%esp
		ltostr(handle1+1, token);strcconcat(getMBCmd, token, cmd1);strcconcat(cmd1, separator, cmd1);
  8005ba:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005bd:	8d 50 01             	lea    0x1(%eax),%edx
  8005c0:	83 ec 08             	sub    $0x8,%esp
  8005c3:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  8005c9:	50                   	push   %eax
  8005ca:	52                   	push   %edx
  8005cb:	e8 70 15 00 00       	call   801b40 <ltostr>
  8005d0:	83 c4 10             	add    $0x10,%esp
  8005d3:	83 ec 04             	sub    $0x4,%esp
  8005d6:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  8005dc:	50                   	push   %eax
  8005dd:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  8005e3:	50                   	push   %eax
  8005e4:	8d 85 36 ff ff ff    	lea    -0xca(%ebp),%eax
  8005ea:	50                   	push   %eax
  8005eb:	e8 29 16 00 00       	call   801c19 <strcconcat>
  8005f0:	83 c4 10             	add    $0x10,%esp
  8005f3:	83 ec 04             	sub    $0x4,%esp
  8005f6:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  8005fc:	50                   	push   %eax
  8005fd:	8d 85 76 ff ff ff    	lea    -0x8a(%ebp),%eax
  800603:	50                   	push   %eax
  800604:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  80060a:	50                   	push   %eax
  80060b:	e8 09 16 00 00       	call   801c19 <strcconcat>
  800610:	83 c4 10             	add    $0x10,%esp
		ltostr(MB_OWNER, token);strcconcat(cmd1, token, cmd1);
  800613:	83 ec 08             	sub    $0x8,%esp
  800616:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  80061c:	50                   	push   %eax
  80061d:	6a 01                	push   $0x1
  80061f:	e8 1c 15 00 00       	call   801b40 <ltostr>
  800624:	83 c4 10             	add    $0x10,%esp
  800627:	83 ec 04             	sub    $0x4,%esp
  80062a:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  800630:	50                   	push   %eax
  800631:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  800637:	50                   	push   %eax
  800638:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  80063e:	50                   	push   %eax
  80063f:	e8 d5 15 00 00       	call   801c19 <strcconcat>
  800644:	83 c4 10             	add    $0x10,%esp
		sys_utilities(cmd1, (uint32)&ret);
  800647:	8d 45 cc             	lea    -0x34(%ebp),%eax
  80064a:	83 ec 08             	sub    $0x8,%esp
  80064d:	50                   	push   %eax
  80064e:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  800654:	50                   	push   %eax
  800655:	e8 84 1c 00 00       	call   8022de <sys_utilities>
  80065a:	83 c4 10             	add    $0x10,%esp
		if (ret != E_MB_NOT_EXIST) { panic("ERROR: attempt to access a non-exist mailbox!"); }
  80065d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  800660:	83 f8 ff             	cmp    $0xffffffff,%eax
  800663:	74 14                	je     800679 <_main+0x641>
  800665:	83 ec 04             	sub    $0x4,%esp
  800668:	68 50 2c 80 00       	push   $0x802c50
  80066d:	6a 56                	push   $0x56
  80066f:	68 53 2a 80 00       	push   $0x802a53
  800674:	e8 cb 05 00 00       	call   800c44 <_panic>

		cprintf_colored(TEXT_light_cyan, "%~\n	b. Sender and get as Owner (Inv Ownership)\n") ;
  800679:	83 ec 08             	sub    $0x8,%esp
  80067c:	68 80 2c 80 00       	push   $0x802c80
  800681:	6a 0b                	push   $0xb
  800683:	e8 b7 08 00 00       	call   800f3f <cprintf_colored>
  800688:	83 c4 10             	add    $0x10,%esp
		ltostr(senderHandle, token);strcconcat(getMBCmd, token, cmd1);strcconcat(cmd1, separator, cmd1);
  80068b:	83 ec 08             	sub    $0x8,%esp
  80068e:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  800694:	50                   	push   %eax
  800695:	ff 75 d4             	pushl  -0x2c(%ebp)
  800698:	e8 a3 14 00 00       	call   801b40 <ltostr>
  80069d:	83 c4 10             	add    $0x10,%esp
  8006a0:	83 ec 04             	sub    $0x4,%esp
  8006a3:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  8006a9:	50                   	push   %eax
  8006aa:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  8006b0:	50                   	push   %eax
  8006b1:	8d 85 36 ff ff ff    	lea    -0xca(%ebp),%eax
  8006b7:	50                   	push   %eax
  8006b8:	e8 5c 15 00 00       	call   801c19 <strcconcat>
  8006bd:	83 c4 10             	add    $0x10,%esp
  8006c0:	83 ec 04             	sub    $0x4,%esp
  8006c3:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  8006c9:	50                   	push   %eax
  8006ca:	8d 85 76 ff ff ff    	lea    -0x8a(%ebp),%eax
  8006d0:	50                   	push   %eax
  8006d1:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  8006d7:	50                   	push   %eax
  8006d8:	e8 3c 15 00 00       	call   801c19 <strcconcat>
  8006dd:	83 c4 10             	add    $0x10,%esp
		ltostr(MB_OWNER, token);strcconcat(cmd1, token, cmd1);
  8006e0:	83 ec 08             	sub    $0x8,%esp
  8006e3:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  8006e9:	50                   	push   %eax
  8006ea:	6a 01                	push   $0x1
  8006ec:	e8 4f 14 00 00       	call   801b40 <ltostr>
  8006f1:	83 c4 10             	add    $0x10,%esp
  8006f4:	83 ec 04             	sub    $0x4,%esp
  8006f7:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  8006fd:	50                   	push   %eax
  8006fe:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  800704:	50                   	push   %eax
  800705:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  80070b:	50                   	push   %eax
  80070c:	e8 08 15 00 00       	call   801c19 <strcconcat>
  800711:	83 c4 10             	add    $0x10,%esp
		sys_utilities(cmd1, (uint32)&ret);
  800714:	8d 45 cc             	lea    -0x34(%ebp),%eax
  800717:	83 ec 08             	sub    $0x8,%esp
  80071a:	50                   	push   %eax
  80071b:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  800721:	50                   	push   %eax
  800722:	e8 b7 1b 00 00       	call   8022de <sys_utilities>
  800727:	83 c4 10             	add    $0x10,%esp
		if (ret != E_MB_INV_OWNER) { panic("ERROR: attempt to access a mailbox with invalid ownership!"); }
  80072a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80072d:	83 f8 fb             	cmp    $0xfffffffb,%eax
  800730:	74 14                	je     800746 <_main+0x70e>
  800732:	83 ec 04             	sub    $0x4,%esp
  800735:	68 b0 2c 80 00       	push   $0x802cb0
  80073a:	6a 5c                	push   $0x5c
  80073c:	68 53 2a 80 00       	push   $0x802a53
  800741:	e8 fe 04 00 00       	call   800c44 <_panic>

		cprintf_colored(TEXT_light_cyan, "%~\n	c. Receiver and get as Owner (Inv Ownership)\n") ;
  800746:	83 ec 08             	sub    $0x8,%esp
  800749:	68 ec 2c 80 00       	push   $0x802cec
  80074e:	6a 0b                	push   $0xb
  800750:	e8 ea 07 00 00       	call   800f3f <cprintf_colored>
  800755:	83 c4 10             	add    $0x10,%esp
		ltostr(receiverHandle, token);strcconcat(getMBCmd, token, cmd1);strcconcat(cmd1, separator, cmd1);
  800758:	83 ec 08             	sub    $0x8,%esp
  80075b:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  800761:	50                   	push   %eax
  800762:	ff 75 d0             	pushl  -0x30(%ebp)
  800765:	e8 d6 13 00 00       	call   801b40 <ltostr>
  80076a:	83 c4 10             	add    $0x10,%esp
  80076d:	83 ec 04             	sub    $0x4,%esp
  800770:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  800776:	50                   	push   %eax
  800777:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  80077d:	50                   	push   %eax
  80077e:	8d 85 36 ff ff ff    	lea    -0xca(%ebp),%eax
  800784:	50                   	push   %eax
  800785:	e8 8f 14 00 00       	call   801c19 <strcconcat>
  80078a:	83 c4 10             	add    $0x10,%esp
  80078d:	83 ec 04             	sub    $0x4,%esp
  800790:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  800796:	50                   	push   %eax
  800797:	8d 85 76 ff ff ff    	lea    -0x8a(%ebp),%eax
  80079d:	50                   	push   %eax
  80079e:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  8007a4:	50                   	push   %eax
  8007a5:	e8 6f 14 00 00       	call   801c19 <strcconcat>
  8007aa:	83 c4 10             	add    $0x10,%esp
		ltostr(MB_OWNER, token);strcconcat(cmd1, token, cmd1);
  8007ad:	83 ec 08             	sub    $0x8,%esp
  8007b0:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  8007b6:	50                   	push   %eax
  8007b7:	6a 01                	push   $0x1
  8007b9:	e8 82 13 00 00       	call   801b40 <ltostr>
  8007be:	83 c4 10             	add    $0x10,%esp
  8007c1:	83 ec 04             	sub    $0x4,%esp
  8007c4:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  8007ca:	50                   	push   %eax
  8007cb:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  8007d1:	50                   	push   %eax
  8007d2:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  8007d8:	50                   	push   %eax
  8007d9:	e8 3b 14 00 00       	call   801c19 <strcconcat>
  8007de:	83 c4 10             	add    $0x10,%esp
		sys_utilities(cmd1, (uint32)&ret);
  8007e1:	8d 45 cc             	lea    -0x34(%ebp),%eax
  8007e4:	83 ec 08             	sub    $0x8,%esp
  8007e7:	50                   	push   %eax
  8007e8:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  8007ee:	50                   	push   %eax
  8007ef:	e8 ea 1a 00 00       	call   8022de <sys_utilities>
  8007f4:	83 c4 10             	add    $0x10,%esp
		if (ret != E_MB_INV_OWNER) { panic("ERROR: attempt to access a mailbox with invalid ownership!"); }
  8007f7:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8007fa:	83 f8 fb             	cmp    $0xfffffffb,%eax
  8007fd:	74 14                	je     800813 <_main+0x7db>
  8007ff:	83 ec 04             	sub    $0x4,%esp
  800802:	68 b0 2c 80 00       	push   $0x802cb0
  800807:	6a 62                	push   $0x62
  800809:	68 53 2a 80 00       	push   $0x802a53
  80080e:	e8 31 04 00 00       	call   800c44 <_panic>

		cprintf_colored(TEXT_light_cyan, "%~\n	d. Sender and get as Receiver\n") ;
  800813:	83 ec 08             	sub    $0x8,%esp
  800816:	68 20 2d 80 00       	push   $0x802d20
  80081b:	6a 0b                	push   $0xb
  80081d:	e8 1d 07 00 00       	call   800f3f <cprintf_colored>
  800822:	83 c4 10             	add    $0x10,%esp
		ltostr(senderHandle, token);strcconcat(getMBCmd, token, cmd1);strcconcat(cmd1, separator, cmd1);
  800825:	83 ec 08             	sub    $0x8,%esp
  800828:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  80082e:	50                   	push   %eax
  80082f:	ff 75 d4             	pushl  -0x2c(%ebp)
  800832:	e8 09 13 00 00       	call   801b40 <ltostr>
  800837:	83 c4 10             	add    $0x10,%esp
  80083a:	83 ec 04             	sub    $0x4,%esp
  80083d:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  800843:	50                   	push   %eax
  800844:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  80084a:	50                   	push   %eax
  80084b:	8d 85 36 ff ff ff    	lea    -0xca(%ebp),%eax
  800851:	50                   	push   %eax
  800852:	e8 c2 13 00 00       	call   801c19 <strcconcat>
  800857:	83 c4 10             	add    $0x10,%esp
  80085a:	83 ec 04             	sub    $0x4,%esp
  80085d:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  800863:	50                   	push   %eax
  800864:	8d 85 76 ff ff ff    	lea    -0x8a(%ebp),%eax
  80086a:	50                   	push   %eax
  80086b:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  800871:	50                   	push   %eax
  800872:	e8 a2 13 00 00       	call   801c19 <strcconcat>
  800877:	83 c4 10             	add    $0x10,%esp
		ltostr(MB_RECEIVER, token);strcconcat(cmd1, token, cmd1);
  80087a:	83 ec 08             	sub    $0x8,%esp
  80087d:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  800883:	50                   	push   %eax
  800884:	6a 03                	push   $0x3
  800886:	e8 b5 12 00 00       	call   801b40 <ltostr>
  80088b:	83 c4 10             	add    $0x10,%esp
  80088e:	83 ec 04             	sub    $0x4,%esp
  800891:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  800897:	50                   	push   %eax
  800898:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  80089e:	50                   	push   %eax
  80089f:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  8008a5:	50                   	push   %eax
  8008a6:	e8 6e 13 00 00       	call   801c19 <strcconcat>
  8008ab:	83 c4 10             	add    $0x10,%esp
		sys_utilities(cmd1, (uint32)&ret);
  8008ae:	8d 45 cc             	lea    -0x34(%ebp),%eax
  8008b1:	83 ec 08             	sub    $0x8,%esp
  8008b4:	50                   	push   %eax
  8008b5:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  8008bb:	50                   	push   %eax
  8008bc:	e8 1d 1a 00 00       	call   8022de <sys_utilities>
  8008c1:	83 c4 10             	add    $0x10,%esp
		if (ret != E_MB_INV_REQUEST) { panic("ERROR: attempt to access a mailbox with wrong connection!"); }
  8008c4:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8008c7:	83 f8 f9             	cmp    $0xfffffff9,%eax
  8008ca:	74 14                	je     8008e0 <_main+0x8a8>
  8008cc:	83 ec 04             	sub    $0x4,%esp
  8008cf:	68 44 2d 80 00       	push   $0x802d44
  8008d4:	6a 68                	push   $0x68
  8008d6:	68 53 2a 80 00       	push   $0x802a53
  8008db:	e8 64 03 00 00       	call   800c44 <_panic>

		cprintf_colored(TEXT_light_cyan, "%~\n	e. Receiver and get as Sender \n") ;
  8008e0:	83 ec 08             	sub    $0x8,%esp
  8008e3:	68 80 2d 80 00       	push   $0x802d80
  8008e8:	6a 0b                	push   $0xb
  8008ea:	e8 50 06 00 00       	call   800f3f <cprintf_colored>
  8008ef:	83 c4 10             	add    $0x10,%esp
		ltostr(receiverHandle, token);strcconcat(getMBCmd, token, cmd1);strcconcat(cmd1, separator, cmd1);
  8008f2:	83 ec 08             	sub    $0x8,%esp
  8008f5:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  8008fb:	50                   	push   %eax
  8008fc:	ff 75 d0             	pushl  -0x30(%ebp)
  8008ff:	e8 3c 12 00 00       	call   801b40 <ltostr>
  800904:	83 c4 10             	add    $0x10,%esp
  800907:	83 ec 04             	sub    $0x4,%esp
  80090a:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  800910:	50                   	push   %eax
  800911:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  800917:	50                   	push   %eax
  800918:	8d 85 36 ff ff ff    	lea    -0xca(%ebp),%eax
  80091e:	50                   	push   %eax
  80091f:	e8 f5 12 00 00       	call   801c19 <strcconcat>
  800924:	83 c4 10             	add    $0x10,%esp
  800927:	83 ec 04             	sub    $0x4,%esp
  80092a:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  800930:	50                   	push   %eax
  800931:	8d 85 76 ff ff ff    	lea    -0x8a(%ebp),%eax
  800937:	50                   	push   %eax
  800938:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  80093e:	50                   	push   %eax
  80093f:	e8 d5 12 00 00       	call   801c19 <strcconcat>
  800944:	83 c4 10             	add    $0x10,%esp
		ltostr(MB_SENDER, token);strcconcat(cmd1, token, cmd1);
  800947:	83 ec 08             	sub    $0x8,%esp
  80094a:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  800950:	50                   	push   %eax
  800951:	6a 02                	push   $0x2
  800953:	e8 e8 11 00 00       	call   801b40 <ltostr>
  800958:	83 c4 10             	add    $0x10,%esp
  80095b:	83 ec 04             	sub    $0x4,%esp
  80095e:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  800964:	50                   	push   %eax
  800965:	8d 85 78 ff ff ff    	lea    -0x88(%ebp),%eax
  80096b:	50                   	push   %eax
  80096c:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  800972:	50                   	push   %eax
  800973:	e8 a1 12 00 00       	call   801c19 <strcconcat>
  800978:	83 c4 10             	add    $0x10,%esp
		sys_utilities(cmd1, (uint32)&ret);
  80097b:	8d 45 cc             	lea    -0x34(%ebp),%eax
  80097e:	83 ec 08             	sub    $0x8,%esp
  800981:	50                   	push   %eax
  800982:	8d 85 f6 fe ff ff    	lea    -0x10a(%ebp),%eax
  800988:	50                   	push   %eax
  800989:	e8 50 19 00 00       	call   8022de <sys_utilities>
  80098e:	83 c4 10             	add    $0x10,%esp
		if (ret != E_MB_INV_REQUEST) { panic("ERROR: attempt to access a mailbox with wrong connection!"); }
  800991:	8b 45 cc             	mov    -0x34(%ebp),%eax
  800994:	83 f8 f9             	cmp    $0xfffffff9,%eax
  800997:	74 14                	je     8009ad <_main+0x975>
  800999:	83 ec 04             	sub    $0x4,%esp
  80099c:	68 44 2d 80 00       	push   $0x802d44
  8009a1:	6a 6e                	push   $0x6e
  8009a3:	68 53 2a 80 00       	push   $0x802a53
  8009a8:	e8 97 02 00 00       	call   800c44 <_panic>
	}

	cprintf_colored(TEXT_light_green, "Congratulations!! IPC#2 test get mailbox completed successfully!!\n\n\n");
  8009ad:	83 ec 08             	sub    $0x8,%esp
  8009b0:	68 a4 2d 80 00       	push   $0x802da4
  8009b5:	6a 0a                	push   $0xa
  8009b7:	e8 83 05 00 00       	call   800f3f <cprintf_colored>
  8009bc:	83 c4 10             	add    $0x10,%esp

}
  8009bf:	90                   	nop
  8009c0:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8009c3:	5b                   	pop    %ebx
  8009c4:	5e                   	pop    %esi
  8009c5:	5f                   	pop    %edi
  8009c6:	5d                   	pop    %ebp
  8009c7:	c3                   	ret    

008009c8 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8009c8:	55                   	push   %ebp
  8009c9:	89 e5                	mov    %esp,%ebp
  8009cb:	57                   	push   %edi
  8009cc:	56                   	push   %esi
  8009cd:	53                   	push   %ebx
  8009ce:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8009d4:	e8 05 17 00 00       	call   8020de <sys_getenvindex>
  8009d9:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8009dc:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8009df:	89 d0                	mov    %edx,%eax
  8009e1:	c1 e0 03             	shl    $0x3,%eax
  8009e4:	01 d0                	add    %edx,%eax
  8009e6:	c1 e0 05             	shl    $0x5,%eax
  8009e9:	01 d0                	add    %edx,%eax
  8009eb:	c1 e0 04             	shl    $0x4,%eax
  8009ee:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8009f3:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8009f8:	a1 20 40 80 00       	mov    0x804020,%eax
  8009fd:	8a 40 10             	mov    0x10(%eax),%al
  800a00:	84 c0                	test   %al,%al
  800a02:	74 0d                	je     800a11 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800a04:	a1 20 40 80 00       	mov    0x804020,%eax
  800a09:	83 c0 10             	add    $0x10,%eax
  800a0c:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800a11:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800a15:	7e 0a                	jle    800a21 <libmain+0x59>
		binaryname = argv[0];
  800a17:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a1a:	8b 00                	mov    (%eax),%eax
  800a1c:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  800a21:	83 ec 08             	sub    $0x8,%esp
  800a24:	ff 75 0c             	pushl  0xc(%ebp)
  800a27:	ff 75 08             	pushl  0x8(%ebp)
  800a2a:	e8 09 f6 ff ff       	call   800038 <_main>
  800a2f:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800a32:	a1 00 40 80 00       	mov    0x804000,%eax
  800a37:	85 c0                	test   %eax,%eax
  800a39:	0f 84 d3 01 00 00    	je     800c12 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800a3f:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800a45:	bb a7 2f 80 00       	mov    $0x802fa7,%ebx
  800a4a:	ba 0e 00 00 00       	mov    $0xe,%edx
  800a4f:	89 c7                	mov    %eax,%edi
  800a51:	89 de                	mov    %ebx,%esi
  800a53:	89 d1                	mov    %edx,%ecx
  800a55:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800a57:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800a5d:	b9 56 00 00 00       	mov    $0x56,%ecx
  800a62:	b0 00                	mov    $0x0,%al
  800a64:	89 d7                	mov    %edx,%edi
  800a66:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800a68:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800a6f:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800a72:	83 ec 08             	sub    $0x8,%esp
  800a75:	50                   	push   %eax
  800a76:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800a7c:	50                   	push   %eax
  800a7d:	e8 5c 18 00 00       	call   8022de <sys_utilities>
  800a82:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800a85:	e8 dc 13 00 00       	call   801e66 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800a8a:	83 ec 0c             	sub    $0xc,%esp
  800a8d:	68 44 2e 80 00       	push   $0x802e44
  800a92:	e8 7b 04 00 00       	call   800f12 <cprintf>
  800a97:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800a9a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800a9d:	85 c0                	test   %eax,%eax
  800a9f:	74 58                	je     800af9 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800aa1:	e8 56 18 00 00       	call   8022fc <sys_get_optimal_num_faults>
  800aa6:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800aa9:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800aaf:	bb 0b 30 80 00       	mov    $0x80300b,%ebx
  800ab4:	ba 11 00 00 00       	mov    $0x11,%edx
  800ab9:	89 c7                	mov    %eax,%edi
  800abb:	89 de                	mov    %ebx,%esi
  800abd:	89 d1                	mov    %edx,%ecx
  800abf:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800ac1:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800ac4:	b9 53 00 00 00       	mov    $0x53,%ecx
  800ac9:	b0 00                	mov    $0x0,%al
  800acb:	89 d7                	mov    %edx,%edi
  800acd:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800acf:	83 ec 08             	sub    $0x8,%esp
  800ad2:	ff 75 dc             	pushl  -0x24(%ebp)
  800ad5:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800adb:	50                   	push   %eax
  800adc:	e8 fd 17 00 00       	call   8022de <sys_utilities>
  800ae1:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800ae4:	83 ec 08             	sub    $0x8,%esp
  800ae7:	ff 75 dc             	pushl  -0x24(%ebp)
  800aea:	68 6c 2e 80 00       	push   $0x802e6c
  800aef:	e8 1e 04 00 00       	call   800f12 <cprintf>
  800af4:	83 c4 10             	add    $0x10,%esp
  800af7:	eb 59                	jmp    800b52 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800af9:	a1 20 40 80 00       	mov    0x804020,%eax
  800afe:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800b04:	a1 20 40 80 00       	mov    0x804020,%eax
  800b09:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800b0f:	83 ec 04             	sub    $0x4,%esp
  800b12:	52                   	push   %edx
  800b13:	50                   	push   %eax
  800b14:	68 90 2e 80 00       	push   $0x802e90
  800b19:	e8 f4 03 00 00       	call   800f12 <cprintf>
  800b1e:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800b21:	a1 20 40 80 00       	mov    0x804020,%eax
  800b26:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800b2c:	a1 20 40 80 00       	mov    0x804020,%eax
  800b31:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800b37:	a1 20 40 80 00       	mov    0x804020,%eax
  800b3c:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800b42:	51                   	push   %ecx
  800b43:	52                   	push   %edx
  800b44:	50                   	push   %eax
  800b45:	68 bc 2e 80 00       	push   $0x802ebc
  800b4a:	e8 c3 03 00 00       	call   800f12 <cprintf>
  800b4f:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800b52:	a1 20 40 80 00       	mov    0x804020,%eax
  800b57:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800b5d:	83 ec 08             	sub    $0x8,%esp
  800b60:	50                   	push   %eax
  800b61:	68 19 2f 80 00       	push   $0x802f19
  800b66:	e8 a7 03 00 00       	call   800f12 <cprintf>
  800b6b:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800b6e:	83 ec 0c             	sub    $0xc,%esp
  800b71:	68 32 2f 80 00       	push   $0x802f32
  800b76:	e8 97 03 00 00       	call   800f12 <cprintf>
  800b7b:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800b7e:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800b85:	eb 28                	jmp    800baf <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800b87:	a1 20 40 80 00       	mov    0x804020,%eax
  800b8c:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800b8f:	81 c2 74 04 00 00    	add    $0x474,%edx
  800b95:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800b98:	83 ec 04             	sub    $0x4,%esp
  800b9b:	50                   	push   %eax
  800b9c:	ff 75 e4             	pushl  -0x1c(%ebp)
  800b9f:	68 4e 2f 80 00       	push   $0x802f4e
  800ba4:	e8 69 03 00 00       	call   800f12 <cprintf>
  800ba9:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800bac:	ff 45 e4             	incl   -0x1c(%ebp)
  800baf:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800bb3:	7e d2                	jle    800b87 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800bb5:	83 ec 0c             	sub    $0xc,%esp
  800bb8:	68 5d 2f 80 00       	push   $0x802f5d
  800bbd:	e8 50 03 00 00       	call   800f12 <cprintf>
  800bc2:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800bc5:	a1 20 40 80 00       	mov    0x804020,%eax
  800bca:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800bd0:	83 ec 08             	sub    $0x8,%esp
  800bd3:	50                   	push   %eax
  800bd4:	68 64 2f 80 00       	push   $0x802f64
  800bd9:	e8 34 03 00 00       	call   800f12 <cprintf>
  800bde:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800be1:	a1 20 40 80 00       	mov    0x804020,%eax
  800be6:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800bec:	83 ec 08             	sub    $0x8,%esp
  800bef:	50                   	push   %eax
  800bf0:	68 84 2f 80 00       	push   $0x802f84
  800bf5:	e8 18 03 00 00       	call   800f12 <cprintf>
  800bfa:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800bfd:	83 ec 0c             	sub    $0xc,%esp
  800c00:	68 44 2e 80 00       	push   $0x802e44
  800c05:	e8 08 03 00 00       	call   800f12 <cprintf>
  800c0a:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800c0d:	e8 6e 12 00 00       	call   801e80 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800c12:	e8 1f 00 00 00       	call   800c36 <exit>
}
  800c17:	90                   	nop
  800c18:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800c1b:	5b                   	pop    %ebx
  800c1c:	5e                   	pop    %esi
  800c1d:	5f                   	pop    %edi
  800c1e:	5d                   	pop    %ebp
  800c1f:	c3                   	ret    

00800c20 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800c20:	55                   	push   %ebp
  800c21:	89 e5                	mov    %esp,%ebp
  800c23:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800c26:	83 ec 0c             	sub    $0xc,%esp
  800c29:	6a 00                	push   $0x0
  800c2b:	e8 7a 14 00 00       	call   8020aa <sys_destroy_env>
  800c30:	83 c4 10             	add    $0x10,%esp
}
  800c33:	90                   	nop
  800c34:	c9                   	leave  
  800c35:	c3                   	ret    

00800c36 <exit>:

void
exit(void)
{
  800c36:	55                   	push   %ebp
  800c37:	89 e5                	mov    %esp,%ebp
  800c39:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800c3c:	e8 cf 14 00 00       	call   802110 <sys_exit_env>
}
  800c41:	90                   	nop
  800c42:	c9                   	leave  
  800c43:	c3                   	ret    

00800c44 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800c44:	55                   	push   %ebp
  800c45:	89 e5                	mov    %esp,%ebp
  800c47:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800c4a:	8d 45 10             	lea    0x10(%ebp),%eax
  800c4d:	83 c0 04             	add    $0x4,%eax
  800c50:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800c53:	a1 28 41 80 00       	mov    0x804128,%eax
  800c58:	85 c0                	test   %eax,%eax
  800c5a:	74 16                	je     800c72 <_panic+0x2e>
		cprintf("%s: ", argv0);
  800c5c:	a1 28 41 80 00       	mov    0x804128,%eax
  800c61:	83 ec 08             	sub    $0x8,%esp
  800c64:	50                   	push   %eax
  800c65:	68 70 30 80 00       	push   $0x803070
  800c6a:	e8 a3 02 00 00       	call   800f12 <cprintf>
  800c6f:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800c72:	a1 04 40 80 00       	mov    0x804004,%eax
  800c77:	83 ec 0c             	sub    $0xc,%esp
  800c7a:	ff 75 0c             	pushl  0xc(%ebp)
  800c7d:	ff 75 08             	pushl  0x8(%ebp)
  800c80:	50                   	push   %eax
  800c81:	68 78 30 80 00       	push   $0x803078
  800c86:	6a 74                	push   $0x74
  800c88:	e8 b2 02 00 00       	call   800f3f <cprintf_colored>
  800c8d:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800c90:	8b 45 10             	mov    0x10(%ebp),%eax
  800c93:	83 ec 08             	sub    $0x8,%esp
  800c96:	ff 75 f4             	pushl  -0xc(%ebp)
  800c99:	50                   	push   %eax
  800c9a:	e8 04 02 00 00       	call   800ea3 <vcprintf>
  800c9f:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800ca2:	83 ec 08             	sub    $0x8,%esp
  800ca5:	6a 00                	push   $0x0
  800ca7:	68 a0 30 80 00       	push   $0x8030a0
  800cac:	e8 f2 01 00 00       	call   800ea3 <vcprintf>
  800cb1:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800cb4:	e8 7d ff ff ff       	call   800c36 <exit>

	// should not return here
	while (1) ;
  800cb9:	eb fe                	jmp    800cb9 <_panic+0x75>

00800cbb <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800cbb:	55                   	push   %ebp
  800cbc:	89 e5                	mov    %esp,%ebp
  800cbe:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800cc1:	a1 20 40 80 00       	mov    0x804020,%eax
  800cc6:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800ccc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ccf:	39 c2                	cmp    %eax,%edx
  800cd1:	74 14                	je     800ce7 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800cd3:	83 ec 04             	sub    $0x4,%esp
  800cd6:	68 a4 30 80 00       	push   $0x8030a4
  800cdb:	6a 26                	push   $0x26
  800cdd:	68 f0 30 80 00       	push   $0x8030f0
  800ce2:	e8 5d ff ff ff       	call   800c44 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800ce7:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800cee:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800cf5:	e9 c5 00 00 00       	jmp    800dbf <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800cfa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cfd:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800d04:	8b 45 08             	mov    0x8(%ebp),%eax
  800d07:	01 d0                	add    %edx,%eax
  800d09:	8b 00                	mov    (%eax),%eax
  800d0b:	85 c0                	test   %eax,%eax
  800d0d:	75 08                	jne    800d17 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800d0f:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800d12:	e9 a5 00 00 00       	jmp    800dbc <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800d17:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800d1e:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800d25:	eb 69                	jmp    800d90 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800d27:	a1 20 40 80 00       	mov    0x804020,%eax
  800d2c:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800d32:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800d35:	89 d0                	mov    %edx,%eax
  800d37:	01 c0                	add    %eax,%eax
  800d39:	01 d0                	add    %edx,%eax
  800d3b:	c1 e0 03             	shl    $0x3,%eax
  800d3e:	01 c8                	add    %ecx,%eax
  800d40:	8a 40 04             	mov    0x4(%eax),%al
  800d43:	84 c0                	test   %al,%al
  800d45:	75 46                	jne    800d8d <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800d47:	a1 20 40 80 00       	mov    0x804020,%eax
  800d4c:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800d52:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800d55:	89 d0                	mov    %edx,%eax
  800d57:	01 c0                	add    %eax,%eax
  800d59:	01 d0                	add    %edx,%eax
  800d5b:	c1 e0 03             	shl    $0x3,%eax
  800d5e:	01 c8                	add    %ecx,%eax
  800d60:	8b 00                	mov    (%eax),%eax
  800d62:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800d65:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800d68:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800d6d:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800d6f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d72:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800d79:	8b 45 08             	mov    0x8(%ebp),%eax
  800d7c:	01 c8                	add    %ecx,%eax
  800d7e:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800d80:	39 c2                	cmp    %eax,%edx
  800d82:	75 09                	jne    800d8d <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800d84:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800d8b:	eb 15                	jmp    800da2 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800d8d:	ff 45 e8             	incl   -0x18(%ebp)
  800d90:	a1 20 40 80 00       	mov    0x804020,%eax
  800d95:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800d9b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800d9e:	39 c2                	cmp    %eax,%edx
  800da0:	77 85                	ja     800d27 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800da2:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800da6:	75 14                	jne    800dbc <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800da8:	83 ec 04             	sub    $0x4,%esp
  800dab:	68 fc 30 80 00       	push   $0x8030fc
  800db0:	6a 3a                	push   $0x3a
  800db2:	68 f0 30 80 00       	push   $0x8030f0
  800db7:	e8 88 fe ff ff       	call   800c44 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800dbc:	ff 45 f0             	incl   -0x10(%ebp)
  800dbf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800dc2:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800dc5:	0f 8c 2f ff ff ff    	jl     800cfa <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800dcb:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800dd2:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800dd9:	eb 26                	jmp    800e01 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800ddb:	a1 20 40 80 00       	mov    0x804020,%eax
  800de0:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800de6:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800de9:	89 d0                	mov    %edx,%eax
  800deb:	01 c0                	add    %eax,%eax
  800ded:	01 d0                	add    %edx,%eax
  800def:	c1 e0 03             	shl    $0x3,%eax
  800df2:	01 c8                	add    %ecx,%eax
  800df4:	8a 40 04             	mov    0x4(%eax),%al
  800df7:	3c 01                	cmp    $0x1,%al
  800df9:	75 03                	jne    800dfe <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800dfb:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800dfe:	ff 45 e0             	incl   -0x20(%ebp)
  800e01:	a1 20 40 80 00       	mov    0x804020,%eax
  800e06:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800e0c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e0f:	39 c2                	cmp    %eax,%edx
  800e11:	77 c8                	ja     800ddb <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800e13:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800e16:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800e19:	74 14                	je     800e2f <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800e1b:	83 ec 04             	sub    $0x4,%esp
  800e1e:	68 50 31 80 00       	push   $0x803150
  800e23:	6a 44                	push   $0x44
  800e25:	68 f0 30 80 00       	push   $0x8030f0
  800e2a:	e8 15 fe ff ff       	call   800c44 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800e2f:	90                   	nop
  800e30:	c9                   	leave  
  800e31:	c3                   	ret    

00800e32 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800e32:	55                   	push   %ebp
  800e33:	89 e5                	mov    %esp,%ebp
  800e35:	53                   	push   %ebx
  800e36:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800e39:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e3c:	8b 00                	mov    (%eax),%eax
  800e3e:	8d 48 01             	lea    0x1(%eax),%ecx
  800e41:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e44:	89 0a                	mov    %ecx,(%edx)
  800e46:	8b 55 08             	mov    0x8(%ebp),%edx
  800e49:	88 d1                	mov    %dl,%cl
  800e4b:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e4e:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800e52:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e55:	8b 00                	mov    (%eax),%eax
  800e57:	3d ff 00 00 00       	cmp    $0xff,%eax
  800e5c:	75 30                	jne    800e8e <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800e5e:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800e64:	a0 40 40 80 00       	mov    0x804040,%al
  800e69:	0f b6 c0             	movzbl %al,%eax
  800e6c:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800e6f:	8b 09                	mov    (%ecx),%ecx
  800e71:	89 cb                	mov    %ecx,%ebx
  800e73:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800e76:	83 c1 08             	add    $0x8,%ecx
  800e79:	52                   	push   %edx
  800e7a:	50                   	push   %eax
  800e7b:	53                   	push   %ebx
  800e7c:	51                   	push   %ecx
  800e7d:	e8 a0 0f 00 00       	call   801e22 <sys_cputs>
  800e82:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800e85:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e88:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800e8e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e91:	8b 40 04             	mov    0x4(%eax),%eax
  800e94:	8d 50 01             	lea    0x1(%eax),%edx
  800e97:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e9a:	89 50 04             	mov    %edx,0x4(%eax)
}
  800e9d:	90                   	nop
  800e9e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800ea1:	c9                   	leave  
  800ea2:	c3                   	ret    

00800ea3 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800ea3:	55                   	push   %ebp
  800ea4:	89 e5                	mov    %esp,%ebp
  800ea6:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800eac:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800eb3:	00 00 00 
	b.cnt = 0;
  800eb6:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800ebd:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800ec0:	ff 75 0c             	pushl  0xc(%ebp)
  800ec3:	ff 75 08             	pushl  0x8(%ebp)
  800ec6:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800ecc:	50                   	push   %eax
  800ecd:	68 32 0e 80 00       	push   $0x800e32
  800ed2:	e8 5a 02 00 00       	call   801131 <vprintfmt>
  800ed7:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800eda:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800ee0:	a0 40 40 80 00       	mov    0x804040,%al
  800ee5:	0f b6 c0             	movzbl %al,%eax
  800ee8:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800eee:	52                   	push   %edx
  800eef:	50                   	push   %eax
  800ef0:	51                   	push   %ecx
  800ef1:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800ef7:	83 c0 08             	add    $0x8,%eax
  800efa:	50                   	push   %eax
  800efb:	e8 22 0f 00 00       	call   801e22 <sys_cputs>
  800f00:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800f03:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800f0a:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800f10:	c9                   	leave  
  800f11:	c3                   	ret    

00800f12 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800f12:	55                   	push   %ebp
  800f13:	89 e5                	mov    %esp,%ebp
  800f15:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800f18:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800f1f:	8d 45 0c             	lea    0xc(%ebp),%eax
  800f22:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800f25:	8b 45 08             	mov    0x8(%ebp),%eax
  800f28:	83 ec 08             	sub    $0x8,%esp
  800f2b:	ff 75 f4             	pushl  -0xc(%ebp)
  800f2e:	50                   	push   %eax
  800f2f:	e8 6f ff ff ff       	call   800ea3 <vcprintf>
  800f34:	83 c4 10             	add    $0x10,%esp
  800f37:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800f3a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800f3d:	c9                   	leave  
  800f3e:	c3                   	ret    

00800f3f <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800f3f:	55                   	push   %ebp
  800f40:	89 e5                	mov    %esp,%ebp
  800f42:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800f45:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800f4c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4f:	c1 e0 08             	shl    $0x8,%eax
  800f52:	a3 2c 41 80 00       	mov    %eax,0x80412c
	va_start(ap, fmt);
  800f57:	8d 45 0c             	lea    0xc(%ebp),%eax
  800f5a:	83 c0 04             	add    $0x4,%eax
  800f5d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800f60:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f63:	83 ec 08             	sub    $0x8,%esp
  800f66:	ff 75 f4             	pushl  -0xc(%ebp)
  800f69:	50                   	push   %eax
  800f6a:	e8 34 ff ff ff       	call   800ea3 <vcprintf>
  800f6f:	83 c4 10             	add    $0x10,%esp
  800f72:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800f75:	c7 05 2c 41 80 00 00 	movl   $0x700,0x80412c
  800f7c:	07 00 00 

	return cnt;
  800f7f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800f82:	c9                   	leave  
  800f83:	c3                   	ret    

00800f84 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800f84:	55                   	push   %ebp
  800f85:	89 e5                	mov    %esp,%ebp
  800f87:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800f8a:	e8 d7 0e 00 00       	call   801e66 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800f8f:	8d 45 0c             	lea    0xc(%ebp),%eax
  800f92:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800f95:	8b 45 08             	mov    0x8(%ebp),%eax
  800f98:	83 ec 08             	sub    $0x8,%esp
  800f9b:	ff 75 f4             	pushl  -0xc(%ebp)
  800f9e:	50                   	push   %eax
  800f9f:	e8 ff fe ff ff       	call   800ea3 <vcprintf>
  800fa4:	83 c4 10             	add    $0x10,%esp
  800fa7:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800faa:	e8 d1 0e 00 00       	call   801e80 <sys_unlock_cons>
	return cnt;
  800faf:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800fb2:	c9                   	leave  
  800fb3:	c3                   	ret    

00800fb4 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800fb4:	55                   	push   %ebp
  800fb5:	89 e5                	mov    %esp,%ebp
  800fb7:	53                   	push   %ebx
  800fb8:	83 ec 14             	sub    $0x14,%esp
  800fbb:	8b 45 10             	mov    0x10(%ebp),%eax
  800fbe:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fc1:	8b 45 14             	mov    0x14(%ebp),%eax
  800fc4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800fc7:	8b 45 18             	mov    0x18(%ebp),%eax
  800fca:	ba 00 00 00 00       	mov    $0x0,%edx
  800fcf:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800fd2:	77 55                	ja     801029 <printnum+0x75>
  800fd4:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800fd7:	72 05                	jb     800fde <printnum+0x2a>
  800fd9:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800fdc:	77 4b                	ja     801029 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800fde:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800fe1:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800fe4:	8b 45 18             	mov    0x18(%ebp),%eax
  800fe7:	ba 00 00 00 00       	mov    $0x0,%edx
  800fec:	52                   	push   %edx
  800fed:	50                   	push   %eax
  800fee:	ff 75 f4             	pushl  -0xc(%ebp)
  800ff1:	ff 75 f0             	pushl  -0x10(%ebp)
  800ff4:	e8 ab 17 00 00       	call   8027a4 <__udivdi3>
  800ff9:	83 c4 10             	add    $0x10,%esp
  800ffc:	83 ec 04             	sub    $0x4,%esp
  800fff:	ff 75 20             	pushl  0x20(%ebp)
  801002:	53                   	push   %ebx
  801003:	ff 75 18             	pushl  0x18(%ebp)
  801006:	52                   	push   %edx
  801007:	50                   	push   %eax
  801008:	ff 75 0c             	pushl  0xc(%ebp)
  80100b:	ff 75 08             	pushl  0x8(%ebp)
  80100e:	e8 a1 ff ff ff       	call   800fb4 <printnum>
  801013:	83 c4 20             	add    $0x20,%esp
  801016:	eb 1a                	jmp    801032 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  801018:	83 ec 08             	sub    $0x8,%esp
  80101b:	ff 75 0c             	pushl  0xc(%ebp)
  80101e:	ff 75 20             	pushl  0x20(%ebp)
  801021:	8b 45 08             	mov    0x8(%ebp),%eax
  801024:	ff d0                	call   *%eax
  801026:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  801029:	ff 4d 1c             	decl   0x1c(%ebp)
  80102c:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  801030:	7f e6                	jg     801018 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  801032:	8b 4d 18             	mov    0x18(%ebp),%ecx
  801035:	bb 00 00 00 00       	mov    $0x0,%ebx
  80103a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80103d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801040:	53                   	push   %ebx
  801041:	51                   	push   %ecx
  801042:	52                   	push   %edx
  801043:	50                   	push   %eax
  801044:	e8 6b 18 00 00       	call   8028b4 <__umoddi3>
  801049:	83 c4 10             	add    $0x10,%esp
  80104c:	05 b4 33 80 00       	add    $0x8033b4,%eax
  801051:	8a 00                	mov    (%eax),%al
  801053:	0f be c0             	movsbl %al,%eax
  801056:	83 ec 08             	sub    $0x8,%esp
  801059:	ff 75 0c             	pushl  0xc(%ebp)
  80105c:	50                   	push   %eax
  80105d:	8b 45 08             	mov    0x8(%ebp),%eax
  801060:	ff d0                	call   *%eax
  801062:	83 c4 10             	add    $0x10,%esp
}
  801065:	90                   	nop
  801066:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801069:	c9                   	leave  
  80106a:	c3                   	ret    

0080106b <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80106b:	55                   	push   %ebp
  80106c:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80106e:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  801072:	7e 1c                	jle    801090 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  801074:	8b 45 08             	mov    0x8(%ebp),%eax
  801077:	8b 00                	mov    (%eax),%eax
  801079:	8d 50 08             	lea    0x8(%eax),%edx
  80107c:	8b 45 08             	mov    0x8(%ebp),%eax
  80107f:	89 10                	mov    %edx,(%eax)
  801081:	8b 45 08             	mov    0x8(%ebp),%eax
  801084:	8b 00                	mov    (%eax),%eax
  801086:	83 e8 08             	sub    $0x8,%eax
  801089:	8b 50 04             	mov    0x4(%eax),%edx
  80108c:	8b 00                	mov    (%eax),%eax
  80108e:	eb 40                	jmp    8010d0 <getuint+0x65>
	else if (lflag)
  801090:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801094:	74 1e                	je     8010b4 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  801096:	8b 45 08             	mov    0x8(%ebp),%eax
  801099:	8b 00                	mov    (%eax),%eax
  80109b:	8d 50 04             	lea    0x4(%eax),%edx
  80109e:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a1:	89 10                	mov    %edx,(%eax)
  8010a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a6:	8b 00                	mov    (%eax),%eax
  8010a8:	83 e8 04             	sub    $0x4,%eax
  8010ab:	8b 00                	mov    (%eax),%eax
  8010ad:	ba 00 00 00 00       	mov    $0x0,%edx
  8010b2:	eb 1c                	jmp    8010d0 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8010b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b7:	8b 00                	mov    (%eax),%eax
  8010b9:	8d 50 04             	lea    0x4(%eax),%edx
  8010bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8010bf:	89 10                	mov    %edx,(%eax)
  8010c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c4:	8b 00                	mov    (%eax),%eax
  8010c6:	83 e8 04             	sub    $0x4,%eax
  8010c9:	8b 00                	mov    (%eax),%eax
  8010cb:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8010d0:	5d                   	pop    %ebp
  8010d1:	c3                   	ret    

008010d2 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8010d2:	55                   	push   %ebp
  8010d3:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8010d5:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8010d9:	7e 1c                	jle    8010f7 <getint+0x25>
		return va_arg(*ap, long long);
  8010db:	8b 45 08             	mov    0x8(%ebp),%eax
  8010de:	8b 00                	mov    (%eax),%eax
  8010e0:	8d 50 08             	lea    0x8(%eax),%edx
  8010e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e6:	89 10                	mov    %edx,(%eax)
  8010e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8010eb:	8b 00                	mov    (%eax),%eax
  8010ed:	83 e8 08             	sub    $0x8,%eax
  8010f0:	8b 50 04             	mov    0x4(%eax),%edx
  8010f3:	8b 00                	mov    (%eax),%eax
  8010f5:	eb 38                	jmp    80112f <getint+0x5d>
	else if (lflag)
  8010f7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8010fb:	74 1a                	je     801117 <getint+0x45>
		return va_arg(*ap, long);
  8010fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801100:	8b 00                	mov    (%eax),%eax
  801102:	8d 50 04             	lea    0x4(%eax),%edx
  801105:	8b 45 08             	mov    0x8(%ebp),%eax
  801108:	89 10                	mov    %edx,(%eax)
  80110a:	8b 45 08             	mov    0x8(%ebp),%eax
  80110d:	8b 00                	mov    (%eax),%eax
  80110f:	83 e8 04             	sub    $0x4,%eax
  801112:	8b 00                	mov    (%eax),%eax
  801114:	99                   	cltd   
  801115:	eb 18                	jmp    80112f <getint+0x5d>
	else
		return va_arg(*ap, int);
  801117:	8b 45 08             	mov    0x8(%ebp),%eax
  80111a:	8b 00                	mov    (%eax),%eax
  80111c:	8d 50 04             	lea    0x4(%eax),%edx
  80111f:	8b 45 08             	mov    0x8(%ebp),%eax
  801122:	89 10                	mov    %edx,(%eax)
  801124:	8b 45 08             	mov    0x8(%ebp),%eax
  801127:	8b 00                	mov    (%eax),%eax
  801129:	83 e8 04             	sub    $0x4,%eax
  80112c:	8b 00                	mov    (%eax),%eax
  80112e:	99                   	cltd   
}
  80112f:	5d                   	pop    %ebp
  801130:	c3                   	ret    

00801131 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  801131:	55                   	push   %ebp
  801132:	89 e5                	mov    %esp,%ebp
  801134:	56                   	push   %esi
  801135:	53                   	push   %ebx
  801136:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  801139:	eb 17                	jmp    801152 <vprintfmt+0x21>
			if (ch == '\0')
  80113b:	85 db                	test   %ebx,%ebx
  80113d:	0f 84 c1 03 00 00    	je     801504 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  801143:	83 ec 08             	sub    $0x8,%esp
  801146:	ff 75 0c             	pushl  0xc(%ebp)
  801149:	53                   	push   %ebx
  80114a:	8b 45 08             	mov    0x8(%ebp),%eax
  80114d:	ff d0                	call   *%eax
  80114f:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  801152:	8b 45 10             	mov    0x10(%ebp),%eax
  801155:	8d 50 01             	lea    0x1(%eax),%edx
  801158:	89 55 10             	mov    %edx,0x10(%ebp)
  80115b:	8a 00                	mov    (%eax),%al
  80115d:	0f b6 d8             	movzbl %al,%ebx
  801160:	83 fb 25             	cmp    $0x25,%ebx
  801163:	75 d6                	jne    80113b <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  801165:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  801169:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  801170:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  801177:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80117e:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  801185:	8b 45 10             	mov    0x10(%ebp),%eax
  801188:	8d 50 01             	lea    0x1(%eax),%edx
  80118b:	89 55 10             	mov    %edx,0x10(%ebp)
  80118e:	8a 00                	mov    (%eax),%al
  801190:	0f b6 d8             	movzbl %al,%ebx
  801193:	8d 43 dd             	lea    -0x23(%ebx),%eax
  801196:	83 f8 5b             	cmp    $0x5b,%eax
  801199:	0f 87 3d 03 00 00    	ja     8014dc <vprintfmt+0x3ab>
  80119f:	8b 04 85 d8 33 80 00 	mov    0x8033d8(,%eax,4),%eax
  8011a6:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8011a8:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8011ac:	eb d7                	jmp    801185 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8011ae:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8011b2:	eb d1                	jmp    801185 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8011b4:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8011bb:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8011be:	89 d0                	mov    %edx,%eax
  8011c0:	c1 e0 02             	shl    $0x2,%eax
  8011c3:	01 d0                	add    %edx,%eax
  8011c5:	01 c0                	add    %eax,%eax
  8011c7:	01 d8                	add    %ebx,%eax
  8011c9:	83 e8 30             	sub    $0x30,%eax
  8011cc:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8011cf:	8b 45 10             	mov    0x10(%ebp),%eax
  8011d2:	8a 00                	mov    (%eax),%al
  8011d4:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8011d7:	83 fb 2f             	cmp    $0x2f,%ebx
  8011da:	7e 3e                	jle    80121a <vprintfmt+0xe9>
  8011dc:	83 fb 39             	cmp    $0x39,%ebx
  8011df:	7f 39                	jg     80121a <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8011e1:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8011e4:	eb d5                	jmp    8011bb <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8011e6:	8b 45 14             	mov    0x14(%ebp),%eax
  8011e9:	83 c0 04             	add    $0x4,%eax
  8011ec:	89 45 14             	mov    %eax,0x14(%ebp)
  8011ef:	8b 45 14             	mov    0x14(%ebp),%eax
  8011f2:	83 e8 04             	sub    $0x4,%eax
  8011f5:	8b 00                	mov    (%eax),%eax
  8011f7:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8011fa:	eb 1f                	jmp    80121b <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8011fc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801200:	79 83                	jns    801185 <vprintfmt+0x54>
				width = 0;
  801202:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  801209:	e9 77 ff ff ff       	jmp    801185 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  80120e:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  801215:	e9 6b ff ff ff       	jmp    801185 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80121a:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80121b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80121f:	0f 89 60 ff ff ff    	jns    801185 <vprintfmt+0x54>
				width = precision, precision = -1;
  801225:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801228:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80122b:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  801232:	e9 4e ff ff ff       	jmp    801185 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  801237:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80123a:	e9 46 ff ff ff       	jmp    801185 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  80123f:	8b 45 14             	mov    0x14(%ebp),%eax
  801242:	83 c0 04             	add    $0x4,%eax
  801245:	89 45 14             	mov    %eax,0x14(%ebp)
  801248:	8b 45 14             	mov    0x14(%ebp),%eax
  80124b:	83 e8 04             	sub    $0x4,%eax
  80124e:	8b 00                	mov    (%eax),%eax
  801250:	83 ec 08             	sub    $0x8,%esp
  801253:	ff 75 0c             	pushl  0xc(%ebp)
  801256:	50                   	push   %eax
  801257:	8b 45 08             	mov    0x8(%ebp),%eax
  80125a:	ff d0                	call   *%eax
  80125c:	83 c4 10             	add    $0x10,%esp
			break;
  80125f:	e9 9b 02 00 00       	jmp    8014ff <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  801264:	8b 45 14             	mov    0x14(%ebp),%eax
  801267:	83 c0 04             	add    $0x4,%eax
  80126a:	89 45 14             	mov    %eax,0x14(%ebp)
  80126d:	8b 45 14             	mov    0x14(%ebp),%eax
  801270:	83 e8 04             	sub    $0x4,%eax
  801273:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  801275:	85 db                	test   %ebx,%ebx
  801277:	79 02                	jns    80127b <vprintfmt+0x14a>
				err = -err;
  801279:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80127b:	83 fb 64             	cmp    $0x64,%ebx
  80127e:	7f 0b                	jg     80128b <vprintfmt+0x15a>
  801280:	8b 34 9d 20 32 80 00 	mov    0x803220(,%ebx,4),%esi
  801287:	85 f6                	test   %esi,%esi
  801289:	75 19                	jne    8012a4 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80128b:	53                   	push   %ebx
  80128c:	68 c5 33 80 00       	push   $0x8033c5
  801291:	ff 75 0c             	pushl  0xc(%ebp)
  801294:	ff 75 08             	pushl  0x8(%ebp)
  801297:	e8 70 02 00 00       	call   80150c <printfmt>
  80129c:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80129f:	e9 5b 02 00 00       	jmp    8014ff <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8012a4:	56                   	push   %esi
  8012a5:	68 ce 33 80 00       	push   $0x8033ce
  8012aa:	ff 75 0c             	pushl  0xc(%ebp)
  8012ad:	ff 75 08             	pushl  0x8(%ebp)
  8012b0:	e8 57 02 00 00       	call   80150c <printfmt>
  8012b5:	83 c4 10             	add    $0x10,%esp
			break;
  8012b8:	e9 42 02 00 00       	jmp    8014ff <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8012bd:	8b 45 14             	mov    0x14(%ebp),%eax
  8012c0:	83 c0 04             	add    $0x4,%eax
  8012c3:	89 45 14             	mov    %eax,0x14(%ebp)
  8012c6:	8b 45 14             	mov    0x14(%ebp),%eax
  8012c9:	83 e8 04             	sub    $0x4,%eax
  8012cc:	8b 30                	mov    (%eax),%esi
  8012ce:	85 f6                	test   %esi,%esi
  8012d0:	75 05                	jne    8012d7 <vprintfmt+0x1a6>
				p = "(null)";
  8012d2:	be d1 33 80 00       	mov    $0x8033d1,%esi
			if (width > 0 && padc != '-')
  8012d7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8012db:	7e 6d                	jle    80134a <vprintfmt+0x219>
  8012dd:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8012e1:	74 67                	je     80134a <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8012e3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8012e6:	83 ec 08             	sub    $0x8,%esp
  8012e9:	50                   	push   %eax
  8012ea:	56                   	push   %esi
  8012eb:	e8 1e 03 00 00       	call   80160e <strnlen>
  8012f0:	83 c4 10             	add    $0x10,%esp
  8012f3:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8012f6:	eb 16                	jmp    80130e <vprintfmt+0x1dd>
					putch(padc, putdat);
  8012f8:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8012fc:	83 ec 08             	sub    $0x8,%esp
  8012ff:	ff 75 0c             	pushl  0xc(%ebp)
  801302:	50                   	push   %eax
  801303:	8b 45 08             	mov    0x8(%ebp),%eax
  801306:	ff d0                	call   *%eax
  801308:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  80130b:	ff 4d e4             	decl   -0x1c(%ebp)
  80130e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801312:	7f e4                	jg     8012f8 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  801314:	eb 34                	jmp    80134a <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  801316:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80131a:	74 1c                	je     801338 <vprintfmt+0x207>
  80131c:	83 fb 1f             	cmp    $0x1f,%ebx
  80131f:	7e 05                	jle    801326 <vprintfmt+0x1f5>
  801321:	83 fb 7e             	cmp    $0x7e,%ebx
  801324:	7e 12                	jle    801338 <vprintfmt+0x207>
					putch('?', putdat);
  801326:	83 ec 08             	sub    $0x8,%esp
  801329:	ff 75 0c             	pushl  0xc(%ebp)
  80132c:	6a 3f                	push   $0x3f
  80132e:	8b 45 08             	mov    0x8(%ebp),%eax
  801331:	ff d0                	call   *%eax
  801333:	83 c4 10             	add    $0x10,%esp
  801336:	eb 0f                	jmp    801347 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  801338:	83 ec 08             	sub    $0x8,%esp
  80133b:	ff 75 0c             	pushl  0xc(%ebp)
  80133e:	53                   	push   %ebx
  80133f:	8b 45 08             	mov    0x8(%ebp),%eax
  801342:	ff d0                	call   *%eax
  801344:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  801347:	ff 4d e4             	decl   -0x1c(%ebp)
  80134a:	89 f0                	mov    %esi,%eax
  80134c:	8d 70 01             	lea    0x1(%eax),%esi
  80134f:	8a 00                	mov    (%eax),%al
  801351:	0f be d8             	movsbl %al,%ebx
  801354:	85 db                	test   %ebx,%ebx
  801356:	74 24                	je     80137c <vprintfmt+0x24b>
  801358:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80135c:	78 b8                	js     801316 <vprintfmt+0x1e5>
  80135e:	ff 4d e0             	decl   -0x20(%ebp)
  801361:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801365:	79 af                	jns    801316 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  801367:	eb 13                	jmp    80137c <vprintfmt+0x24b>
				putch(' ', putdat);
  801369:	83 ec 08             	sub    $0x8,%esp
  80136c:	ff 75 0c             	pushl  0xc(%ebp)
  80136f:	6a 20                	push   $0x20
  801371:	8b 45 08             	mov    0x8(%ebp),%eax
  801374:	ff d0                	call   *%eax
  801376:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  801379:	ff 4d e4             	decl   -0x1c(%ebp)
  80137c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801380:	7f e7                	jg     801369 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  801382:	e9 78 01 00 00       	jmp    8014ff <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  801387:	83 ec 08             	sub    $0x8,%esp
  80138a:	ff 75 e8             	pushl  -0x18(%ebp)
  80138d:	8d 45 14             	lea    0x14(%ebp),%eax
  801390:	50                   	push   %eax
  801391:	e8 3c fd ff ff       	call   8010d2 <getint>
  801396:	83 c4 10             	add    $0x10,%esp
  801399:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80139c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  80139f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8013a2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013a5:	85 d2                	test   %edx,%edx
  8013a7:	79 23                	jns    8013cc <vprintfmt+0x29b>
				putch('-', putdat);
  8013a9:	83 ec 08             	sub    $0x8,%esp
  8013ac:	ff 75 0c             	pushl  0xc(%ebp)
  8013af:	6a 2d                	push   $0x2d
  8013b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b4:	ff d0                	call   *%eax
  8013b6:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8013b9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8013bc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013bf:	f7 d8                	neg    %eax
  8013c1:	83 d2 00             	adc    $0x0,%edx
  8013c4:	f7 da                	neg    %edx
  8013c6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8013c9:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8013cc:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8013d3:	e9 bc 00 00 00       	jmp    801494 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8013d8:	83 ec 08             	sub    $0x8,%esp
  8013db:	ff 75 e8             	pushl  -0x18(%ebp)
  8013de:	8d 45 14             	lea    0x14(%ebp),%eax
  8013e1:	50                   	push   %eax
  8013e2:	e8 84 fc ff ff       	call   80106b <getuint>
  8013e7:	83 c4 10             	add    $0x10,%esp
  8013ea:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8013ed:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8013f0:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8013f7:	e9 98 00 00 00       	jmp    801494 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8013fc:	83 ec 08             	sub    $0x8,%esp
  8013ff:	ff 75 0c             	pushl  0xc(%ebp)
  801402:	6a 58                	push   $0x58
  801404:	8b 45 08             	mov    0x8(%ebp),%eax
  801407:	ff d0                	call   *%eax
  801409:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80140c:	83 ec 08             	sub    $0x8,%esp
  80140f:	ff 75 0c             	pushl  0xc(%ebp)
  801412:	6a 58                	push   $0x58
  801414:	8b 45 08             	mov    0x8(%ebp),%eax
  801417:	ff d0                	call   *%eax
  801419:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80141c:	83 ec 08             	sub    $0x8,%esp
  80141f:	ff 75 0c             	pushl  0xc(%ebp)
  801422:	6a 58                	push   $0x58
  801424:	8b 45 08             	mov    0x8(%ebp),%eax
  801427:	ff d0                	call   *%eax
  801429:	83 c4 10             	add    $0x10,%esp
			break;
  80142c:	e9 ce 00 00 00       	jmp    8014ff <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  801431:	83 ec 08             	sub    $0x8,%esp
  801434:	ff 75 0c             	pushl  0xc(%ebp)
  801437:	6a 30                	push   $0x30
  801439:	8b 45 08             	mov    0x8(%ebp),%eax
  80143c:	ff d0                	call   *%eax
  80143e:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  801441:	83 ec 08             	sub    $0x8,%esp
  801444:	ff 75 0c             	pushl  0xc(%ebp)
  801447:	6a 78                	push   $0x78
  801449:	8b 45 08             	mov    0x8(%ebp),%eax
  80144c:	ff d0                	call   *%eax
  80144e:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  801451:	8b 45 14             	mov    0x14(%ebp),%eax
  801454:	83 c0 04             	add    $0x4,%eax
  801457:	89 45 14             	mov    %eax,0x14(%ebp)
  80145a:	8b 45 14             	mov    0x14(%ebp),%eax
  80145d:	83 e8 04             	sub    $0x4,%eax
  801460:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  801462:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801465:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80146c:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  801473:	eb 1f                	jmp    801494 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  801475:	83 ec 08             	sub    $0x8,%esp
  801478:	ff 75 e8             	pushl  -0x18(%ebp)
  80147b:	8d 45 14             	lea    0x14(%ebp),%eax
  80147e:	50                   	push   %eax
  80147f:	e8 e7 fb ff ff       	call   80106b <getuint>
  801484:	83 c4 10             	add    $0x10,%esp
  801487:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80148a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  80148d:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  801494:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  801498:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80149b:	83 ec 04             	sub    $0x4,%esp
  80149e:	52                   	push   %edx
  80149f:	ff 75 e4             	pushl  -0x1c(%ebp)
  8014a2:	50                   	push   %eax
  8014a3:	ff 75 f4             	pushl  -0xc(%ebp)
  8014a6:	ff 75 f0             	pushl  -0x10(%ebp)
  8014a9:	ff 75 0c             	pushl  0xc(%ebp)
  8014ac:	ff 75 08             	pushl  0x8(%ebp)
  8014af:	e8 00 fb ff ff       	call   800fb4 <printnum>
  8014b4:	83 c4 20             	add    $0x20,%esp
			break;
  8014b7:	eb 46                	jmp    8014ff <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8014b9:	83 ec 08             	sub    $0x8,%esp
  8014bc:	ff 75 0c             	pushl  0xc(%ebp)
  8014bf:	53                   	push   %ebx
  8014c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c3:	ff d0                	call   *%eax
  8014c5:	83 c4 10             	add    $0x10,%esp
			break;
  8014c8:	eb 35                	jmp    8014ff <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8014ca:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  8014d1:	eb 2c                	jmp    8014ff <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8014d3:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  8014da:	eb 23                	jmp    8014ff <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8014dc:	83 ec 08             	sub    $0x8,%esp
  8014df:	ff 75 0c             	pushl  0xc(%ebp)
  8014e2:	6a 25                	push   $0x25
  8014e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e7:	ff d0                	call   *%eax
  8014e9:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8014ec:	ff 4d 10             	decl   0x10(%ebp)
  8014ef:	eb 03                	jmp    8014f4 <vprintfmt+0x3c3>
  8014f1:	ff 4d 10             	decl   0x10(%ebp)
  8014f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8014f7:	48                   	dec    %eax
  8014f8:	8a 00                	mov    (%eax),%al
  8014fa:	3c 25                	cmp    $0x25,%al
  8014fc:	75 f3                	jne    8014f1 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8014fe:	90                   	nop
		}
	}
  8014ff:	e9 35 fc ff ff       	jmp    801139 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801504:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801505:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801508:	5b                   	pop    %ebx
  801509:	5e                   	pop    %esi
  80150a:	5d                   	pop    %ebp
  80150b:	c3                   	ret    

0080150c <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  80150c:	55                   	push   %ebp
  80150d:	89 e5                	mov    %esp,%ebp
  80150f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  801512:	8d 45 10             	lea    0x10(%ebp),%eax
  801515:	83 c0 04             	add    $0x4,%eax
  801518:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  80151b:	8b 45 10             	mov    0x10(%ebp),%eax
  80151e:	ff 75 f4             	pushl  -0xc(%ebp)
  801521:	50                   	push   %eax
  801522:	ff 75 0c             	pushl  0xc(%ebp)
  801525:	ff 75 08             	pushl  0x8(%ebp)
  801528:	e8 04 fc ff ff       	call   801131 <vprintfmt>
  80152d:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  801530:	90                   	nop
  801531:	c9                   	leave  
  801532:	c3                   	ret    

00801533 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  801533:	55                   	push   %ebp
  801534:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  801536:	8b 45 0c             	mov    0xc(%ebp),%eax
  801539:	8b 40 08             	mov    0x8(%eax),%eax
  80153c:	8d 50 01             	lea    0x1(%eax),%edx
  80153f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801542:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  801545:	8b 45 0c             	mov    0xc(%ebp),%eax
  801548:	8b 10                	mov    (%eax),%edx
  80154a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80154d:	8b 40 04             	mov    0x4(%eax),%eax
  801550:	39 c2                	cmp    %eax,%edx
  801552:	73 12                	jae    801566 <sprintputch+0x33>
		*b->buf++ = ch;
  801554:	8b 45 0c             	mov    0xc(%ebp),%eax
  801557:	8b 00                	mov    (%eax),%eax
  801559:	8d 48 01             	lea    0x1(%eax),%ecx
  80155c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80155f:	89 0a                	mov    %ecx,(%edx)
  801561:	8b 55 08             	mov    0x8(%ebp),%edx
  801564:	88 10                	mov    %dl,(%eax)
}
  801566:	90                   	nop
  801567:	5d                   	pop    %ebp
  801568:	c3                   	ret    

00801569 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  801569:	55                   	push   %ebp
  80156a:	89 e5                	mov    %esp,%ebp
  80156c:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  80156f:	8b 45 08             	mov    0x8(%ebp),%eax
  801572:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801575:	8b 45 0c             	mov    0xc(%ebp),%eax
  801578:	8d 50 ff             	lea    -0x1(%eax),%edx
  80157b:	8b 45 08             	mov    0x8(%ebp),%eax
  80157e:	01 d0                	add    %edx,%eax
  801580:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801583:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  80158a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80158e:	74 06                	je     801596 <vsnprintf+0x2d>
  801590:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801594:	7f 07                	jg     80159d <vsnprintf+0x34>
		return -E_INVAL;
  801596:	b8 03 00 00 00       	mov    $0x3,%eax
  80159b:	eb 20                	jmp    8015bd <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  80159d:	ff 75 14             	pushl  0x14(%ebp)
  8015a0:	ff 75 10             	pushl  0x10(%ebp)
  8015a3:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8015a6:	50                   	push   %eax
  8015a7:	68 33 15 80 00       	push   $0x801533
  8015ac:	e8 80 fb ff ff       	call   801131 <vprintfmt>
  8015b1:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8015b4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8015b7:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  8015ba:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8015bd:	c9                   	leave  
  8015be:	c3                   	ret    

008015bf <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  8015bf:	55                   	push   %ebp
  8015c0:	89 e5                	mov    %esp,%ebp
  8015c2:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  8015c5:	8d 45 10             	lea    0x10(%ebp),%eax
  8015c8:	83 c0 04             	add    $0x4,%eax
  8015cb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  8015ce:	8b 45 10             	mov    0x10(%ebp),%eax
  8015d1:	ff 75 f4             	pushl  -0xc(%ebp)
  8015d4:	50                   	push   %eax
  8015d5:	ff 75 0c             	pushl  0xc(%ebp)
  8015d8:	ff 75 08             	pushl  0x8(%ebp)
  8015db:	e8 89 ff ff ff       	call   801569 <vsnprintf>
  8015e0:	83 c4 10             	add    $0x10,%esp
  8015e3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8015e6:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8015e9:	c9                   	leave  
  8015ea:	c3                   	ret    

008015eb <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8015eb:	55                   	push   %ebp
  8015ec:	89 e5                	mov    %esp,%ebp
  8015ee:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  8015f1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8015f8:	eb 06                	jmp    801600 <strlen+0x15>
		n++;
  8015fa:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  8015fd:	ff 45 08             	incl   0x8(%ebp)
  801600:	8b 45 08             	mov    0x8(%ebp),%eax
  801603:	8a 00                	mov    (%eax),%al
  801605:	84 c0                	test   %al,%al
  801607:	75 f1                	jne    8015fa <strlen+0xf>
		n++;
	return n;
  801609:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80160c:	c9                   	leave  
  80160d:	c3                   	ret    

0080160e <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  80160e:	55                   	push   %ebp
  80160f:	89 e5                	mov    %esp,%ebp
  801611:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801614:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80161b:	eb 09                	jmp    801626 <strnlen+0x18>
		n++;
  80161d:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801620:	ff 45 08             	incl   0x8(%ebp)
  801623:	ff 4d 0c             	decl   0xc(%ebp)
  801626:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80162a:	74 09                	je     801635 <strnlen+0x27>
  80162c:	8b 45 08             	mov    0x8(%ebp),%eax
  80162f:	8a 00                	mov    (%eax),%al
  801631:	84 c0                	test   %al,%al
  801633:	75 e8                	jne    80161d <strnlen+0xf>
		n++;
	return n;
  801635:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801638:	c9                   	leave  
  801639:	c3                   	ret    

0080163a <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  80163a:	55                   	push   %ebp
  80163b:	89 e5                	mov    %esp,%ebp
  80163d:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801640:	8b 45 08             	mov    0x8(%ebp),%eax
  801643:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  801646:	90                   	nop
  801647:	8b 45 08             	mov    0x8(%ebp),%eax
  80164a:	8d 50 01             	lea    0x1(%eax),%edx
  80164d:	89 55 08             	mov    %edx,0x8(%ebp)
  801650:	8b 55 0c             	mov    0xc(%ebp),%edx
  801653:	8d 4a 01             	lea    0x1(%edx),%ecx
  801656:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801659:	8a 12                	mov    (%edx),%dl
  80165b:	88 10                	mov    %dl,(%eax)
  80165d:	8a 00                	mov    (%eax),%al
  80165f:	84 c0                	test   %al,%al
  801661:	75 e4                	jne    801647 <strcpy+0xd>
		/* do nothing */;
	return ret;
  801663:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801666:	c9                   	leave  
  801667:	c3                   	ret    

00801668 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  801668:	55                   	push   %ebp
  801669:	89 e5                	mov    %esp,%ebp
  80166b:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  80166e:	8b 45 08             	mov    0x8(%ebp),%eax
  801671:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  801674:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80167b:	eb 1f                	jmp    80169c <strncpy+0x34>
		*dst++ = *src;
  80167d:	8b 45 08             	mov    0x8(%ebp),%eax
  801680:	8d 50 01             	lea    0x1(%eax),%edx
  801683:	89 55 08             	mov    %edx,0x8(%ebp)
  801686:	8b 55 0c             	mov    0xc(%ebp),%edx
  801689:	8a 12                	mov    (%edx),%dl
  80168b:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  80168d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801690:	8a 00                	mov    (%eax),%al
  801692:	84 c0                	test   %al,%al
  801694:	74 03                	je     801699 <strncpy+0x31>
			src++;
  801696:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  801699:	ff 45 fc             	incl   -0x4(%ebp)
  80169c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80169f:	3b 45 10             	cmp    0x10(%ebp),%eax
  8016a2:	72 d9                	jb     80167d <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8016a4:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8016a7:	c9                   	leave  
  8016a8:	c3                   	ret    

008016a9 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8016a9:	55                   	push   %ebp
  8016aa:	89 e5                	mov    %esp,%ebp
  8016ac:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8016af:	8b 45 08             	mov    0x8(%ebp),%eax
  8016b2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  8016b5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016b9:	74 30                	je     8016eb <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8016bb:	eb 16                	jmp    8016d3 <strlcpy+0x2a>
			*dst++ = *src++;
  8016bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c0:	8d 50 01             	lea    0x1(%eax),%edx
  8016c3:	89 55 08             	mov    %edx,0x8(%ebp)
  8016c6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016c9:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016cc:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8016cf:	8a 12                	mov    (%edx),%dl
  8016d1:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  8016d3:	ff 4d 10             	decl   0x10(%ebp)
  8016d6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016da:	74 09                	je     8016e5 <strlcpy+0x3c>
  8016dc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016df:	8a 00                	mov    (%eax),%al
  8016e1:	84 c0                	test   %al,%al
  8016e3:	75 d8                	jne    8016bd <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8016e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e8:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8016eb:	8b 55 08             	mov    0x8(%ebp),%edx
  8016ee:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016f1:	29 c2                	sub    %eax,%edx
  8016f3:	89 d0                	mov    %edx,%eax
}
  8016f5:	c9                   	leave  
  8016f6:	c3                   	ret    

008016f7 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8016f7:	55                   	push   %ebp
  8016f8:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8016fa:	eb 06                	jmp    801702 <strcmp+0xb>
		p++, q++;
  8016fc:	ff 45 08             	incl   0x8(%ebp)
  8016ff:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801702:	8b 45 08             	mov    0x8(%ebp),%eax
  801705:	8a 00                	mov    (%eax),%al
  801707:	84 c0                	test   %al,%al
  801709:	74 0e                	je     801719 <strcmp+0x22>
  80170b:	8b 45 08             	mov    0x8(%ebp),%eax
  80170e:	8a 10                	mov    (%eax),%dl
  801710:	8b 45 0c             	mov    0xc(%ebp),%eax
  801713:	8a 00                	mov    (%eax),%al
  801715:	38 c2                	cmp    %al,%dl
  801717:	74 e3                	je     8016fc <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801719:	8b 45 08             	mov    0x8(%ebp),%eax
  80171c:	8a 00                	mov    (%eax),%al
  80171e:	0f b6 d0             	movzbl %al,%edx
  801721:	8b 45 0c             	mov    0xc(%ebp),%eax
  801724:	8a 00                	mov    (%eax),%al
  801726:	0f b6 c0             	movzbl %al,%eax
  801729:	29 c2                	sub    %eax,%edx
  80172b:	89 d0                	mov    %edx,%eax
}
  80172d:	5d                   	pop    %ebp
  80172e:	c3                   	ret    

0080172f <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  80172f:	55                   	push   %ebp
  801730:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801732:	eb 09                	jmp    80173d <strncmp+0xe>
		n--, p++, q++;
  801734:	ff 4d 10             	decl   0x10(%ebp)
  801737:	ff 45 08             	incl   0x8(%ebp)
  80173a:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  80173d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801741:	74 17                	je     80175a <strncmp+0x2b>
  801743:	8b 45 08             	mov    0x8(%ebp),%eax
  801746:	8a 00                	mov    (%eax),%al
  801748:	84 c0                	test   %al,%al
  80174a:	74 0e                	je     80175a <strncmp+0x2b>
  80174c:	8b 45 08             	mov    0x8(%ebp),%eax
  80174f:	8a 10                	mov    (%eax),%dl
  801751:	8b 45 0c             	mov    0xc(%ebp),%eax
  801754:	8a 00                	mov    (%eax),%al
  801756:	38 c2                	cmp    %al,%dl
  801758:	74 da                	je     801734 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  80175a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80175e:	75 07                	jne    801767 <strncmp+0x38>
		return 0;
  801760:	b8 00 00 00 00       	mov    $0x0,%eax
  801765:	eb 14                	jmp    80177b <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  801767:	8b 45 08             	mov    0x8(%ebp),%eax
  80176a:	8a 00                	mov    (%eax),%al
  80176c:	0f b6 d0             	movzbl %al,%edx
  80176f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801772:	8a 00                	mov    (%eax),%al
  801774:	0f b6 c0             	movzbl %al,%eax
  801777:	29 c2                	sub    %eax,%edx
  801779:	89 d0                	mov    %edx,%eax
}
  80177b:	5d                   	pop    %ebp
  80177c:	c3                   	ret    

0080177d <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  80177d:	55                   	push   %ebp
  80177e:	89 e5                	mov    %esp,%ebp
  801780:	83 ec 04             	sub    $0x4,%esp
  801783:	8b 45 0c             	mov    0xc(%ebp),%eax
  801786:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801789:	eb 12                	jmp    80179d <strchr+0x20>
		if (*s == c)
  80178b:	8b 45 08             	mov    0x8(%ebp),%eax
  80178e:	8a 00                	mov    (%eax),%al
  801790:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801793:	75 05                	jne    80179a <strchr+0x1d>
			return (char *) s;
  801795:	8b 45 08             	mov    0x8(%ebp),%eax
  801798:	eb 11                	jmp    8017ab <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80179a:	ff 45 08             	incl   0x8(%ebp)
  80179d:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a0:	8a 00                	mov    (%eax),%al
  8017a2:	84 c0                	test   %al,%al
  8017a4:	75 e5                	jne    80178b <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8017a6:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8017ab:	c9                   	leave  
  8017ac:	c3                   	ret    

008017ad <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8017ad:	55                   	push   %ebp
  8017ae:	89 e5                	mov    %esp,%ebp
  8017b0:	83 ec 04             	sub    $0x4,%esp
  8017b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017b6:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8017b9:	eb 0d                	jmp    8017c8 <strfind+0x1b>
		if (*s == c)
  8017bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8017be:	8a 00                	mov    (%eax),%al
  8017c0:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8017c3:	74 0e                	je     8017d3 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8017c5:	ff 45 08             	incl   0x8(%ebp)
  8017c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8017cb:	8a 00                	mov    (%eax),%al
  8017cd:	84 c0                	test   %al,%al
  8017cf:	75 ea                	jne    8017bb <strfind+0xe>
  8017d1:	eb 01                	jmp    8017d4 <strfind+0x27>
		if (*s == c)
			break;
  8017d3:	90                   	nop
	return (char *) s;
  8017d4:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8017d7:	c9                   	leave  
  8017d8:	c3                   	ret    

008017d9 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8017d9:	55                   	push   %ebp
  8017da:	89 e5                	mov    %esp,%ebp
  8017dc:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8017df:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8017e5:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8017e9:	76 63                	jbe    80184e <memset+0x75>
		uint64 data_block = c;
  8017eb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017ee:	99                   	cltd   
  8017ef:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8017f2:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8017f5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017f8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8017fb:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8017ff:	c1 e0 08             	shl    $0x8,%eax
  801802:	09 45 f0             	or     %eax,-0x10(%ebp)
  801805:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801808:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80180b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80180e:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801812:	c1 e0 10             	shl    $0x10,%eax
  801815:	09 45 f0             	or     %eax,-0x10(%ebp)
  801818:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80181b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80181e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801821:	89 c2                	mov    %eax,%edx
  801823:	b8 00 00 00 00       	mov    $0x0,%eax
  801828:	09 45 f0             	or     %eax,-0x10(%ebp)
  80182b:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  80182e:	eb 18                	jmp    801848 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801830:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801833:	8d 41 08             	lea    0x8(%ecx),%eax
  801836:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801839:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80183c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80183f:	89 01                	mov    %eax,(%ecx)
  801841:	89 51 04             	mov    %edx,0x4(%ecx)
  801844:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801848:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80184c:	77 e2                	ja     801830 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  80184e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801852:	74 23                	je     801877 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801854:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801857:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80185a:	eb 0e                	jmp    80186a <memset+0x91>
			*p8++ = (uint8)c;
  80185c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80185f:	8d 50 01             	lea    0x1(%eax),%edx
  801862:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801865:	8b 55 0c             	mov    0xc(%ebp),%edx
  801868:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80186a:	8b 45 10             	mov    0x10(%ebp),%eax
  80186d:	8d 50 ff             	lea    -0x1(%eax),%edx
  801870:	89 55 10             	mov    %edx,0x10(%ebp)
  801873:	85 c0                	test   %eax,%eax
  801875:	75 e5                	jne    80185c <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801877:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80187a:	c9                   	leave  
  80187b:	c3                   	ret    

0080187c <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80187c:	55                   	push   %ebp
  80187d:	89 e5                	mov    %esp,%ebp
  80187f:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801882:	8b 45 0c             	mov    0xc(%ebp),%eax
  801885:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801888:	8b 45 08             	mov    0x8(%ebp),%eax
  80188b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  80188e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801892:	76 24                	jbe    8018b8 <memcpy+0x3c>
		while(n >= 8){
  801894:	eb 1c                	jmp    8018b2 <memcpy+0x36>
			*d64 = *s64;
  801896:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801899:	8b 50 04             	mov    0x4(%eax),%edx
  80189c:	8b 00                	mov    (%eax),%eax
  80189e:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8018a1:	89 01                	mov    %eax,(%ecx)
  8018a3:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8018a6:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8018aa:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8018ae:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8018b2:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8018b6:	77 de                	ja     801896 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8018b8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018bc:	74 31                	je     8018ef <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8018be:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8018c1:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8018c4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018c7:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8018ca:	eb 16                	jmp    8018e2 <memcpy+0x66>
			*d8++ = *s8++;
  8018cc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018cf:	8d 50 01             	lea    0x1(%eax),%edx
  8018d2:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8018d5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8018d8:	8d 4a 01             	lea    0x1(%edx),%ecx
  8018db:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8018de:	8a 12                	mov    (%edx),%dl
  8018e0:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8018e2:	8b 45 10             	mov    0x10(%ebp),%eax
  8018e5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8018e8:	89 55 10             	mov    %edx,0x10(%ebp)
  8018eb:	85 c0                	test   %eax,%eax
  8018ed:	75 dd                	jne    8018cc <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8018ef:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8018f2:	c9                   	leave  
  8018f3:	c3                   	ret    

008018f4 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8018f4:	55                   	push   %ebp
  8018f5:	89 e5                	mov    %esp,%ebp
  8018f7:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8018fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018fd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801900:	8b 45 08             	mov    0x8(%ebp),%eax
  801903:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801906:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801909:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80190c:	73 50                	jae    80195e <memmove+0x6a>
  80190e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801911:	8b 45 10             	mov    0x10(%ebp),%eax
  801914:	01 d0                	add    %edx,%eax
  801916:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801919:	76 43                	jbe    80195e <memmove+0x6a>
		s += n;
  80191b:	8b 45 10             	mov    0x10(%ebp),%eax
  80191e:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801921:	8b 45 10             	mov    0x10(%ebp),%eax
  801924:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801927:	eb 10                	jmp    801939 <memmove+0x45>
			*--d = *--s;
  801929:	ff 4d f8             	decl   -0x8(%ebp)
  80192c:	ff 4d fc             	decl   -0x4(%ebp)
  80192f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801932:	8a 10                	mov    (%eax),%dl
  801934:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801937:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801939:	8b 45 10             	mov    0x10(%ebp),%eax
  80193c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80193f:	89 55 10             	mov    %edx,0x10(%ebp)
  801942:	85 c0                	test   %eax,%eax
  801944:	75 e3                	jne    801929 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801946:	eb 23                	jmp    80196b <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801948:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80194b:	8d 50 01             	lea    0x1(%eax),%edx
  80194e:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801951:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801954:	8d 4a 01             	lea    0x1(%edx),%ecx
  801957:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80195a:	8a 12                	mov    (%edx),%dl
  80195c:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80195e:	8b 45 10             	mov    0x10(%ebp),%eax
  801961:	8d 50 ff             	lea    -0x1(%eax),%edx
  801964:	89 55 10             	mov    %edx,0x10(%ebp)
  801967:	85 c0                	test   %eax,%eax
  801969:	75 dd                	jne    801948 <memmove+0x54>
			*d++ = *s++;

	return dst;
  80196b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80196e:	c9                   	leave  
  80196f:	c3                   	ret    

00801970 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801970:	55                   	push   %ebp
  801971:	89 e5                	mov    %esp,%ebp
  801973:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801976:	8b 45 08             	mov    0x8(%ebp),%eax
  801979:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80197c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80197f:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801982:	eb 2a                	jmp    8019ae <memcmp+0x3e>
		if (*s1 != *s2)
  801984:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801987:	8a 10                	mov    (%eax),%dl
  801989:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80198c:	8a 00                	mov    (%eax),%al
  80198e:	38 c2                	cmp    %al,%dl
  801990:	74 16                	je     8019a8 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801992:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801995:	8a 00                	mov    (%eax),%al
  801997:	0f b6 d0             	movzbl %al,%edx
  80199a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80199d:	8a 00                	mov    (%eax),%al
  80199f:	0f b6 c0             	movzbl %al,%eax
  8019a2:	29 c2                	sub    %eax,%edx
  8019a4:	89 d0                	mov    %edx,%eax
  8019a6:	eb 18                	jmp    8019c0 <memcmp+0x50>
		s1++, s2++;
  8019a8:	ff 45 fc             	incl   -0x4(%ebp)
  8019ab:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8019ae:	8b 45 10             	mov    0x10(%ebp),%eax
  8019b1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8019b4:	89 55 10             	mov    %edx,0x10(%ebp)
  8019b7:	85 c0                	test   %eax,%eax
  8019b9:	75 c9                	jne    801984 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8019bb:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8019c0:	c9                   	leave  
  8019c1:	c3                   	ret    

008019c2 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8019c2:	55                   	push   %ebp
  8019c3:	89 e5                	mov    %esp,%ebp
  8019c5:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8019c8:	8b 55 08             	mov    0x8(%ebp),%edx
  8019cb:	8b 45 10             	mov    0x10(%ebp),%eax
  8019ce:	01 d0                	add    %edx,%eax
  8019d0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8019d3:	eb 15                	jmp    8019ea <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8019d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8019d8:	8a 00                	mov    (%eax),%al
  8019da:	0f b6 d0             	movzbl %al,%edx
  8019dd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019e0:	0f b6 c0             	movzbl %al,%eax
  8019e3:	39 c2                	cmp    %eax,%edx
  8019e5:	74 0d                	je     8019f4 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8019e7:	ff 45 08             	incl   0x8(%ebp)
  8019ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8019ed:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8019f0:	72 e3                	jb     8019d5 <memfind+0x13>
  8019f2:	eb 01                	jmp    8019f5 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8019f4:	90                   	nop
	return (void *) s;
  8019f5:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8019f8:	c9                   	leave  
  8019f9:	c3                   	ret    

008019fa <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8019fa:	55                   	push   %ebp
  8019fb:	89 e5                	mov    %esp,%ebp
  8019fd:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801a00:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801a07:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801a0e:	eb 03                	jmp    801a13 <strtol+0x19>
		s++;
  801a10:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801a13:	8b 45 08             	mov    0x8(%ebp),%eax
  801a16:	8a 00                	mov    (%eax),%al
  801a18:	3c 20                	cmp    $0x20,%al
  801a1a:	74 f4                	je     801a10 <strtol+0x16>
  801a1c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a1f:	8a 00                	mov    (%eax),%al
  801a21:	3c 09                	cmp    $0x9,%al
  801a23:	74 eb                	je     801a10 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801a25:	8b 45 08             	mov    0x8(%ebp),%eax
  801a28:	8a 00                	mov    (%eax),%al
  801a2a:	3c 2b                	cmp    $0x2b,%al
  801a2c:	75 05                	jne    801a33 <strtol+0x39>
		s++;
  801a2e:	ff 45 08             	incl   0x8(%ebp)
  801a31:	eb 13                	jmp    801a46 <strtol+0x4c>
	else if (*s == '-')
  801a33:	8b 45 08             	mov    0x8(%ebp),%eax
  801a36:	8a 00                	mov    (%eax),%al
  801a38:	3c 2d                	cmp    $0x2d,%al
  801a3a:	75 0a                	jne    801a46 <strtol+0x4c>
		s++, neg = 1;
  801a3c:	ff 45 08             	incl   0x8(%ebp)
  801a3f:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801a46:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801a4a:	74 06                	je     801a52 <strtol+0x58>
  801a4c:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801a50:	75 20                	jne    801a72 <strtol+0x78>
  801a52:	8b 45 08             	mov    0x8(%ebp),%eax
  801a55:	8a 00                	mov    (%eax),%al
  801a57:	3c 30                	cmp    $0x30,%al
  801a59:	75 17                	jne    801a72 <strtol+0x78>
  801a5b:	8b 45 08             	mov    0x8(%ebp),%eax
  801a5e:	40                   	inc    %eax
  801a5f:	8a 00                	mov    (%eax),%al
  801a61:	3c 78                	cmp    $0x78,%al
  801a63:	75 0d                	jne    801a72 <strtol+0x78>
		s += 2, base = 16;
  801a65:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801a69:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801a70:	eb 28                	jmp    801a9a <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801a72:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801a76:	75 15                	jne    801a8d <strtol+0x93>
  801a78:	8b 45 08             	mov    0x8(%ebp),%eax
  801a7b:	8a 00                	mov    (%eax),%al
  801a7d:	3c 30                	cmp    $0x30,%al
  801a7f:	75 0c                	jne    801a8d <strtol+0x93>
		s++, base = 8;
  801a81:	ff 45 08             	incl   0x8(%ebp)
  801a84:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801a8b:	eb 0d                	jmp    801a9a <strtol+0xa0>
	else if (base == 0)
  801a8d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801a91:	75 07                	jne    801a9a <strtol+0xa0>
		base = 10;
  801a93:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801a9a:	8b 45 08             	mov    0x8(%ebp),%eax
  801a9d:	8a 00                	mov    (%eax),%al
  801a9f:	3c 2f                	cmp    $0x2f,%al
  801aa1:	7e 19                	jle    801abc <strtol+0xc2>
  801aa3:	8b 45 08             	mov    0x8(%ebp),%eax
  801aa6:	8a 00                	mov    (%eax),%al
  801aa8:	3c 39                	cmp    $0x39,%al
  801aaa:	7f 10                	jg     801abc <strtol+0xc2>
			dig = *s - '0';
  801aac:	8b 45 08             	mov    0x8(%ebp),%eax
  801aaf:	8a 00                	mov    (%eax),%al
  801ab1:	0f be c0             	movsbl %al,%eax
  801ab4:	83 e8 30             	sub    $0x30,%eax
  801ab7:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801aba:	eb 42                	jmp    801afe <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801abc:	8b 45 08             	mov    0x8(%ebp),%eax
  801abf:	8a 00                	mov    (%eax),%al
  801ac1:	3c 60                	cmp    $0x60,%al
  801ac3:	7e 19                	jle    801ade <strtol+0xe4>
  801ac5:	8b 45 08             	mov    0x8(%ebp),%eax
  801ac8:	8a 00                	mov    (%eax),%al
  801aca:	3c 7a                	cmp    $0x7a,%al
  801acc:	7f 10                	jg     801ade <strtol+0xe4>
			dig = *s - 'a' + 10;
  801ace:	8b 45 08             	mov    0x8(%ebp),%eax
  801ad1:	8a 00                	mov    (%eax),%al
  801ad3:	0f be c0             	movsbl %al,%eax
  801ad6:	83 e8 57             	sub    $0x57,%eax
  801ad9:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801adc:	eb 20                	jmp    801afe <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801ade:	8b 45 08             	mov    0x8(%ebp),%eax
  801ae1:	8a 00                	mov    (%eax),%al
  801ae3:	3c 40                	cmp    $0x40,%al
  801ae5:	7e 39                	jle    801b20 <strtol+0x126>
  801ae7:	8b 45 08             	mov    0x8(%ebp),%eax
  801aea:	8a 00                	mov    (%eax),%al
  801aec:	3c 5a                	cmp    $0x5a,%al
  801aee:	7f 30                	jg     801b20 <strtol+0x126>
			dig = *s - 'A' + 10;
  801af0:	8b 45 08             	mov    0x8(%ebp),%eax
  801af3:	8a 00                	mov    (%eax),%al
  801af5:	0f be c0             	movsbl %al,%eax
  801af8:	83 e8 37             	sub    $0x37,%eax
  801afb:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801afe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b01:	3b 45 10             	cmp    0x10(%ebp),%eax
  801b04:	7d 19                	jge    801b1f <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801b06:	ff 45 08             	incl   0x8(%ebp)
  801b09:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b0c:	0f af 45 10          	imul   0x10(%ebp),%eax
  801b10:	89 c2                	mov    %eax,%edx
  801b12:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b15:	01 d0                	add    %edx,%eax
  801b17:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801b1a:	e9 7b ff ff ff       	jmp    801a9a <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801b1f:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801b20:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801b24:	74 08                	je     801b2e <strtol+0x134>
		*endptr = (char *) s;
  801b26:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b29:	8b 55 08             	mov    0x8(%ebp),%edx
  801b2c:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801b2e:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801b32:	74 07                	je     801b3b <strtol+0x141>
  801b34:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b37:	f7 d8                	neg    %eax
  801b39:	eb 03                	jmp    801b3e <strtol+0x144>
  801b3b:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801b3e:	c9                   	leave  
  801b3f:	c3                   	ret    

00801b40 <ltostr>:

void
ltostr(long value, char *str)
{
  801b40:	55                   	push   %ebp
  801b41:	89 e5                	mov    %esp,%ebp
  801b43:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801b46:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801b4d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801b54:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801b58:	79 13                	jns    801b6d <ltostr+0x2d>
	{
		neg = 1;
  801b5a:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801b61:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b64:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801b67:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801b6a:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801b6d:	8b 45 08             	mov    0x8(%ebp),%eax
  801b70:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801b75:	99                   	cltd   
  801b76:	f7 f9                	idiv   %ecx
  801b78:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801b7b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b7e:	8d 50 01             	lea    0x1(%eax),%edx
  801b81:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801b84:	89 c2                	mov    %eax,%edx
  801b86:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b89:	01 d0                	add    %edx,%eax
  801b8b:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801b8e:	83 c2 30             	add    $0x30,%edx
  801b91:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801b93:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801b96:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801b9b:	f7 e9                	imul   %ecx
  801b9d:	c1 fa 02             	sar    $0x2,%edx
  801ba0:	89 c8                	mov    %ecx,%eax
  801ba2:	c1 f8 1f             	sar    $0x1f,%eax
  801ba5:	29 c2                	sub    %eax,%edx
  801ba7:	89 d0                	mov    %edx,%eax
  801ba9:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801bac:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801bb0:	75 bb                	jne    801b6d <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801bb2:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801bb9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801bbc:	48                   	dec    %eax
  801bbd:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801bc0:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801bc4:	74 3d                	je     801c03 <ltostr+0xc3>
		start = 1 ;
  801bc6:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801bcd:	eb 34                	jmp    801c03 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801bcf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801bd2:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bd5:	01 d0                	add    %edx,%eax
  801bd7:	8a 00                	mov    (%eax),%al
  801bd9:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801bdc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801bdf:	8b 45 0c             	mov    0xc(%ebp),%eax
  801be2:	01 c2                	add    %eax,%edx
  801be4:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801be7:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bea:	01 c8                	add    %ecx,%eax
  801bec:	8a 00                	mov    (%eax),%al
  801bee:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801bf0:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801bf3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bf6:	01 c2                	add    %eax,%edx
  801bf8:	8a 45 eb             	mov    -0x15(%ebp),%al
  801bfb:	88 02                	mov    %al,(%edx)
		start++ ;
  801bfd:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801c00:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801c03:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c06:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801c09:	7c c4                	jl     801bcf <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801c0b:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801c0e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c11:	01 d0                	add    %edx,%eax
  801c13:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801c16:	90                   	nop
  801c17:	c9                   	leave  
  801c18:	c3                   	ret    

00801c19 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801c19:	55                   	push   %ebp
  801c1a:	89 e5                	mov    %esp,%ebp
  801c1c:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801c1f:	ff 75 08             	pushl  0x8(%ebp)
  801c22:	e8 c4 f9 ff ff       	call   8015eb <strlen>
  801c27:	83 c4 04             	add    $0x4,%esp
  801c2a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801c2d:	ff 75 0c             	pushl  0xc(%ebp)
  801c30:	e8 b6 f9 ff ff       	call   8015eb <strlen>
  801c35:	83 c4 04             	add    $0x4,%esp
  801c38:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801c3b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801c42:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801c49:	eb 17                	jmp    801c62 <strcconcat+0x49>
		final[s] = str1[s] ;
  801c4b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c4e:	8b 45 10             	mov    0x10(%ebp),%eax
  801c51:	01 c2                	add    %eax,%edx
  801c53:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801c56:	8b 45 08             	mov    0x8(%ebp),%eax
  801c59:	01 c8                	add    %ecx,%eax
  801c5b:	8a 00                	mov    (%eax),%al
  801c5d:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801c5f:	ff 45 fc             	incl   -0x4(%ebp)
  801c62:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c65:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801c68:	7c e1                	jl     801c4b <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801c6a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801c71:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801c78:	eb 1f                	jmp    801c99 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801c7a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c7d:	8d 50 01             	lea    0x1(%eax),%edx
  801c80:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801c83:	89 c2                	mov    %eax,%edx
  801c85:	8b 45 10             	mov    0x10(%ebp),%eax
  801c88:	01 c2                	add    %eax,%edx
  801c8a:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801c8d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c90:	01 c8                	add    %ecx,%eax
  801c92:	8a 00                	mov    (%eax),%al
  801c94:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801c96:	ff 45 f8             	incl   -0x8(%ebp)
  801c99:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801c9c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801c9f:	7c d9                	jl     801c7a <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801ca1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801ca4:	8b 45 10             	mov    0x10(%ebp),%eax
  801ca7:	01 d0                	add    %edx,%eax
  801ca9:	c6 00 00             	movb   $0x0,(%eax)
}
  801cac:	90                   	nop
  801cad:	c9                   	leave  
  801cae:	c3                   	ret    

00801caf <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801caf:	55                   	push   %ebp
  801cb0:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801cb2:	8b 45 14             	mov    0x14(%ebp),%eax
  801cb5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801cbb:	8b 45 14             	mov    0x14(%ebp),%eax
  801cbe:	8b 00                	mov    (%eax),%eax
  801cc0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801cc7:	8b 45 10             	mov    0x10(%ebp),%eax
  801cca:	01 d0                	add    %edx,%eax
  801ccc:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801cd2:	eb 0c                	jmp    801ce0 <strsplit+0x31>
			*string++ = 0;
  801cd4:	8b 45 08             	mov    0x8(%ebp),%eax
  801cd7:	8d 50 01             	lea    0x1(%eax),%edx
  801cda:	89 55 08             	mov    %edx,0x8(%ebp)
  801cdd:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801ce0:	8b 45 08             	mov    0x8(%ebp),%eax
  801ce3:	8a 00                	mov    (%eax),%al
  801ce5:	84 c0                	test   %al,%al
  801ce7:	74 18                	je     801d01 <strsplit+0x52>
  801ce9:	8b 45 08             	mov    0x8(%ebp),%eax
  801cec:	8a 00                	mov    (%eax),%al
  801cee:	0f be c0             	movsbl %al,%eax
  801cf1:	50                   	push   %eax
  801cf2:	ff 75 0c             	pushl  0xc(%ebp)
  801cf5:	e8 83 fa ff ff       	call   80177d <strchr>
  801cfa:	83 c4 08             	add    $0x8,%esp
  801cfd:	85 c0                	test   %eax,%eax
  801cff:	75 d3                	jne    801cd4 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801d01:	8b 45 08             	mov    0x8(%ebp),%eax
  801d04:	8a 00                	mov    (%eax),%al
  801d06:	84 c0                	test   %al,%al
  801d08:	74 5a                	je     801d64 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801d0a:	8b 45 14             	mov    0x14(%ebp),%eax
  801d0d:	8b 00                	mov    (%eax),%eax
  801d0f:	83 f8 0f             	cmp    $0xf,%eax
  801d12:	75 07                	jne    801d1b <strsplit+0x6c>
		{
			return 0;
  801d14:	b8 00 00 00 00       	mov    $0x0,%eax
  801d19:	eb 66                	jmp    801d81 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801d1b:	8b 45 14             	mov    0x14(%ebp),%eax
  801d1e:	8b 00                	mov    (%eax),%eax
  801d20:	8d 48 01             	lea    0x1(%eax),%ecx
  801d23:	8b 55 14             	mov    0x14(%ebp),%edx
  801d26:	89 0a                	mov    %ecx,(%edx)
  801d28:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801d2f:	8b 45 10             	mov    0x10(%ebp),%eax
  801d32:	01 c2                	add    %eax,%edx
  801d34:	8b 45 08             	mov    0x8(%ebp),%eax
  801d37:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801d39:	eb 03                	jmp    801d3e <strsplit+0x8f>
			string++;
  801d3b:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801d3e:	8b 45 08             	mov    0x8(%ebp),%eax
  801d41:	8a 00                	mov    (%eax),%al
  801d43:	84 c0                	test   %al,%al
  801d45:	74 8b                	je     801cd2 <strsplit+0x23>
  801d47:	8b 45 08             	mov    0x8(%ebp),%eax
  801d4a:	8a 00                	mov    (%eax),%al
  801d4c:	0f be c0             	movsbl %al,%eax
  801d4f:	50                   	push   %eax
  801d50:	ff 75 0c             	pushl  0xc(%ebp)
  801d53:	e8 25 fa ff ff       	call   80177d <strchr>
  801d58:	83 c4 08             	add    $0x8,%esp
  801d5b:	85 c0                	test   %eax,%eax
  801d5d:	74 dc                	je     801d3b <strsplit+0x8c>
			string++;
	}
  801d5f:	e9 6e ff ff ff       	jmp    801cd2 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801d64:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801d65:	8b 45 14             	mov    0x14(%ebp),%eax
  801d68:	8b 00                	mov    (%eax),%eax
  801d6a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801d71:	8b 45 10             	mov    0x10(%ebp),%eax
  801d74:	01 d0                	add    %edx,%eax
  801d76:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801d7c:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801d81:	c9                   	leave  
  801d82:	c3                   	ret    

00801d83 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801d83:	55                   	push   %ebp
  801d84:	89 e5                	mov    %esp,%ebp
  801d86:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801d89:	8b 45 08             	mov    0x8(%ebp),%eax
  801d8c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801d8f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801d96:	eb 4a                	jmp    801de2 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801d98:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801d9b:	8b 45 08             	mov    0x8(%ebp),%eax
  801d9e:	01 c2                	add    %eax,%edx
  801da0:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801da3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801da6:	01 c8                	add    %ecx,%eax
  801da8:	8a 00                	mov    (%eax),%al
  801daa:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801dac:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801daf:	8b 45 0c             	mov    0xc(%ebp),%eax
  801db2:	01 d0                	add    %edx,%eax
  801db4:	8a 00                	mov    (%eax),%al
  801db6:	3c 40                	cmp    $0x40,%al
  801db8:	7e 25                	jle    801ddf <str2lower+0x5c>
  801dba:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801dbd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dc0:	01 d0                	add    %edx,%eax
  801dc2:	8a 00                	mov    (%eax),%al
  801dc4:	3c 5a                	cmp    $0x5a,%al
  801dc6:	7f 17                	jg     801ddf <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801dc8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801dcb:	8b 45 08             	mov    0x8(%ebp),%eax
  801dce:	01 d0                	add    %edx,%eax
  801dd0:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801dd3:	8b 55 08             	mov    0x8(%ebp),%edx
  801dd6:	01 ca                	add    %ecx,%edx
  801dd8:	8a 12                	mov    (%edx),%dl
  801dda:	83 c2 20             	add    $0x20,%edx
  801ddd:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801ddf:	ff 45 fc             	incl   -0x4(%ebp)
  801de2:	ff 75 0c             	pushl  0xc(%ebp)
  801de5:	e8 01 f8 ff ff       	call   8015eb <strlen>
  801dea:	83 c4 04             	add    $0x4,%esp
  801ded:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801df0:	7f a6                	jg     801d98 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801df2:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801df5:	c9                   	leave  
  801df6:	c3                   	ret    

00801df7 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801df7:	55                   	push   %ebp
  801df8:	89 e5                	mov    %esp,%ebp
  801dfa:	57                   	push   %edi
  801dfb:	56                   	push   %esi
  801dfc:	53                   	push   %ebx
  801dfd:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801e00:	8b 45 08             	mov    0x8(%ebp),%eax
  801e03:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e06:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e09:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e0c:	8b 7d 18             	mov    0x18(%ebp),%edi
  801e0f:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801e12:	cd 30                	int    $0x30
  801e14:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801e17:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801e1a:	83 c4 10             	add    $0x10,%esp
  801e1d:	5b                   	pop    %ebx
  801e1e:	5e                   	pop    %esi
  801e1f:	5f                   	pop    %edi
  801e20:	5d                   	pop    %ebp
  801e21:	c3                   	ret    

00801e22 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801e22:	55                   	push   %ebp
  801e23:	89 e5                	mov    %esp,%ebp
  801e25:	83 ec 04             	sub    $0x4,%esp
  801e28:	8b 45 10             	mov    0x10(%ebp),%eax
  801e2b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801e2e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801e31:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801e35:	8b 45 08             	mov    0x8(%ebp),%eax
  801e38:	6a 00                	push   $0x0
  801e3a:	51                   	push   %ecx
  801e3b:	52                   	push   %edx
  801e3c:	ff 75 0c             	pushl  0xc(%ebp)
  801e3f:	50                   	push   %eax
  801e40:	6a 00                	push   $0x0
  801e42:	e8 b0 ff ff ff       	call   801df7 <syscall>
  801e47:	83 c4 18             	add    $0x18,%esp
}
  801e4a:	90                   	nop
  801e4b:	c9                   	leave  
  801e4c:	c3                   	ret    

00801e4d <sys_cgetc>:

int
sys_cgetc(void)
{
  801e4d:	55                   	push   %ebp
  801e4e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801e50:	6a 00                	push   $0x0
  801e52:	6a 00                	push   $0x0
  801e54:	6a 00                	push   $0x0
  801e56:	6a 00                	push   $0x0
  801e58:	6a 00                	push   $0x0
  801e5a:	6a 02                	push   $0x2
  801e5c:	e8 96 ff ff ff       	call   801df7 <syscall>
  801e61:	83 c4 18             	add    $0x18,%esp
}
  801e64:	c9                   	leave  
  801e65:	c3                   	ret    

00801e66 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801e66:	55                   	push   %ebp
  801e67:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801e69:	6a 00                	push   $0x0
  801e6b:	6a 00                	push   $0x0
  801e6d:	6a 00                	push   $0x0
  801e6f:	6a 00                	push   $0x0
  801e71:	6a 00                	push   $0x0
  801e73:	6a 03                	push   $0x3
  801e75:	e8 7d ff ff ff       	call   801df7 <syscall>
  801e7a:	83 c4 18             	add    $0x18,%esp
}
  801e7d:	90                   	nop
  801e7e:	c9                   	leave  
  801e7f:	c3                   	ret    

00801e80 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801e80:	55                   	push   %ebp
  801e81:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801e83:	6a 00                	push   $0x0
  801e85:	6a 00                	push   $0x0
  801e87:	6a 00                	push   $0x0
  801e89:	6a 00                	push   $0x0
  801e8b:	6a 00                	push   $0x0
  801e8d:	6a 04                	push   $0x4
  801e8f:	e8 63 ff ff ff       	call   801df7 <syscall>
  801e94:	83 c4 18             	add    $0x18,%esp
}
  801e97:	90                   	nop
  801e98:	c9                   	leave  
  801e99:	c3                   	ret    

00801e9a <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801e9a:	55                   	push   %ebp
  801e9b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801e9d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ea0:	8b 45 08             	mov    0x8(%ebp),%eax
  801ea3:	6a 00                	push   $0x0
  801ea5:	6a 00                	push   $0x0
  801ea7:	6a 00                	push   $0x0
  801ea9:	52                   	push   %edx
  801eaa:	50                   	push   %eax
  801eab:	6a 08                	push   $0x8
  801ead:	e8 45 ff ff ff       	call   801df7 <syscall>
  801eb2:	83 c4 18             	add    $0x18,%esp
}
  801eb5:	c9                   	leave  
  801eb6:	c3                   	ret    

00801eb7 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801eb7:	55                   	push   %ebp
  801eb8:	89 e5                	mov    %esp,%ebp
  801eba:	56                   	push   %esi
  801ebb:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801ebc:	8b 75 18             	mov    0x18(%ebp),%esi
  801ebf:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801ec2:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801ec5:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ec8:	8b 45 08             	mov    0x8(%ebp),%eax
  801ecb:	56                   	push   %esi
  801ecc:	53                   	push   %ebx
  801ecd:	51                   	push   %ecx
  801ece:	52                   	push   %edx
  801ecf:	50                   	push   %eax
  801ed0:	6a 09                	push   $0x9
  801ed2:	e8 20 ff ff ff       	call   801df7 <syscall>
  801ed7:	83 c4 18             	add    $0x18,%esp
}
  801eda:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801edd:	5b                   	pop    %ebx
  801ede:	5e                   	pop    %esi
  801edf:	5d                   	pop    %ebp
  801ee0:	c3                   	ret    

00801ee1 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801ee1:	55                   	push   %ebp
  801ee2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801ee4:	6a 00                	push   $0x0
  801ee6:	6a 00                	push   $0x0
  801ee8:	6a 00                	push   $0x0
  801eea:	6a 00                	push   $0x0
  801eec:	ff 75 08             	pushl  0x8(%ebp)
  801eef:	6a 0a                	push   $0xa
  801ef1:	e8 01 ff ff ff       	call   801df7 <syscall>
  801ef6:	83 c4 18             	add    $0x18,%esp
}
  801ef9:	c9                   	leave  
  801efa:	c3                   	ret    

00801efb <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801efb:	55                   	push   %ebp
  801efc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801efe:	6a 00                	push   $0x0
  801f00:	6a 00                	push   $0x0
  801f02:	6a 00                	push   $0x0
  801f04:	ff 75 0c             	pushl  0xc(%ebp)
  801f07:	ff 75 08             	pushl  0x8(%ebp)
  801f0a:	6a 0b                	push   $0xb
  801f0c:	e8 e6 fe ff ff       	call   801df7 <syscall>
  801f11:	83 c4 18             	add    $0x18,%esp
}
  801f14:	c9                   	leave  
  801f15:	c3                   	ret    

00801f16 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801f16:	55                   	push   %ebp
  801f17:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801f19:	6a 00                	push   $0x0
  801f1b:	6a 00                	push   $0x0
  801f1d:	6a 00                	push   $0x0
  801f1f:	6a 00                	push   $0x0
  801f21:	6a 00                	push   $0x0
  801f23:	6a 0c                	push   $0xc
  801f25:	e8 cd fe ff ff       	call   801df7 <syscall>
  801f2a:	83 c4 18             	add    $0x18,%esp
}
  801f2d:	c9                   	leave  
  801f2e:	c3                   	ret    

00801f2f <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801f2f:	55                   	push   %ebp
  801f30:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801f32:	6a 00                	push   $0x0
  801f34:	6a 00                	push   $0x0
  801f36:	6a 00                	push   $0x0
  801f38:	6a 00                	push   $0x0
  801f3a:	6a 00                	push   $0x0
  801f3c:	6a 0d                	push   $0xd
  801f3e:	e8 b4 fe ff ff       	call   801df7 <syscall>
  801f43:	83 c4 18             	add    $0x18,%esp
}
  801f46:	c9                   	leave  
  801f47:	c3                   	ret    

00801f48 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801f48:	55                   	push   %ebp
  801f49:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801f4b:	6a 00                	push   $0x0
  801f4d:	6a 00                	push   $0x0
  801f4f:	6a 00                	push   $0x0
  801f51:	6a 00                	push   $0x0
  801f53:	6a 00                	push   $0x0
  801f55:	6a 0e                	push   $0xe
  801f57:	e8 9b fe ff ff       	call   801df7 <syscall>
  801f5c:	83 c4 18             	add    $0x18,%esp
}
  801f5f:	c9                   	leave  
  801f60:	c3                   	ret    

00801f61 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801f61:	55                   	push   %ebp
  801f62:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801f64:	6a 00                	push   $0x0
  801f66:	6a 00                	push   $0x0
  801f68:	6a 00                	push   $0x0
  801f6a:	6a 00                	push   $0x0
  801f6c:	6a 00                	push   $0x0
  801f6e:	6a 0f                	push   $0xf
  801f70:	e8 82 fe ff ff       	call   801df7 <syscall>
  801f75:	83 c4 18             	add    $0x18,%esp
}
  801f78:	c9                   	leave  
  801f79:	c3                   	ret    

00801f7a <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801f7a:	55                   	push   %ebp
  801f7b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801f7d:	6a 00                	push   $0x0
  801f7f:	6a 00                	push   $0x0
  801f81:	6a 00                	push   $0x0
  801f83:	6a 00                	push   $0x0
  801f85:	ff 75 08             	pushl  0x8(%ebp)
  801f88:	6a 10                	push   $0x10
  801f8a:	e8 68 fe ff ff       	call   801df7 <syscall>
  801f8f:	83 c4 18             	add    $0x18,%esp
}
  801f92:	c9                   	leave  
  801f93:	c3                   	ret    

00801f94 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801f94:	55                   	push   %ebp
  801f95:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801f97:	6a 00                	push   $0x0
  801f99:	6a 00                	push   $0x0
  801f9b:	6a 00                	push   $0x0
  801f9d:	6a 00                	push   $0x0
  801f9f:	6a 00                	push   $0x0
  801fa1:	6a 11                	push   $0x11
  801fa3:	e8 4f fe ff ff       	call   801df7 <syscall>
  801fa8:	83 c4 18             	add    $0x18,%esp
}
  801fab:	90                   	nop
  801fac:	c9                   	leave  
  801fad:	c3                   	ret    

00801fae <sys_cputc>:

void
sys_cputc(const char c)
{
  801fae:	55                   	push   %ebp
  801faf:	89 e5                	mov    %esp,%ebp
  801fb1:	83 ec 04             	sub    $0x4,%esp
  801fb4:	8b 45 08             	mov    0x8(%ebp),%eax
  801fb7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801fba:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801fbe:	6a 00                	push   $0x0
  801fc0:	6a 00                	push   $0x0
  801fc2:	6a 00                	push   $0x0
  801fc4:	6a 00                	push   $0x0
  801fc6:	50                   	push   %eax
  801fc7:	6a 01                	push   $0x1
  801fc9:	e8 29 fe ff ff       	call   801df7 <syscall>
  801fce:	83 c4 18             	add    $0x18,%esp
}
  801fd1:	90                   	nop
  801fd2:	c9                   	leave  
  801fd3:	c3                   	ret    

00801fd4 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801fd4:	55                   	push   %ebp
  801fd5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801fd7:	6a 00                	push   $0x0
  801fd9:	6a 00                	push   $0x0
  801fdb:	6a 00                	push   $0x0
  801fdd:	6a 00                	push   $0x0
  801fdf:	6a 00                	push   $0x0
  801fe1:	6a 14                	push   $0x14
  801fe3:	e8 0f fe ff ff       	call   801df7 <syscall>
  801fe8:	83 c4 18             	add    $0x18,%esp
}
  801feb:	90                   	nop
  801fec:	c9                   	leave  
  801fed:	c3                   	ret    

00801fee <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801fee:	55                   	push   %ebp
  801fef:	89 e5                	mov    %esp,%ebp
  801ff1:	83 ec 04             	sub    $0x4,%esp
  801ff4:	8b 45 10             	mov    0x10(%ebp),%eax
  801ff7:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801ffa:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801ffd:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802001:	8b 45 08             	mov    0x8(%ebp),%eax
  802004:	6a 00                	push   $0x0
  802006:	51                   	push   %ecx
  802007:	52                   	push   %edx
  802008:	ff 75 0c             	pushl  0xc(%ebp)
  80200b:	50                   	push   %eax
  80200c:	6a 15                	push   $0x15
  80200e:	e8 e4 fd ff ff       	call   801df7 <syscall>
  802013:	83 c4 18             	add    $0x18,%esp
}
  802016:	c9                   	leave  
  802017:	c3                   	ret    

00802018 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802018:	55                   	push   %ebp
  802019:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80201b:	8b 55 10             	mov    0x10(%ebp),%edx
  80201e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802021:	6a 00                	push   $0x0
  802023:	6a 00                	push   $0x0
  802025:	52                   	push   %edx
  802026:	50                   	push   %eax
  802027:	ff 75 08             	pushl  0x8(%ebp)
  80202a:	6a 16                	push   $0x16
  80202c:	e8 c6 fd ff ff       	call   801df7 <syscall>
  802031:	83 c4 18             	add    $0x18,%esp
}
  802034:	c9                   	leave  
  802035:	c3                   	ret    

00802036 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802036:	55                   	push   %ebp
  802037:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802039:	8b 55 0c             	mov    0xc(%ebp),%edx
  80203c:	8b 45 08             	mov    0x8(%ebp),%eax
  80203f:	6a 00                	push   $0x0
  802041:	6a 00                	push   $0x0
  802043:	6a 00                	push   $0x0
  802045:	52                   	push   %edx
  802046:	50                   	push   %eax
  802047:	6a 17                	push   $0x17
  802049:	e8 a9 fd ff ff       	call   801df7 <syscall>
  80204e:	83 c4 18             	add    $0x18,%esp
}
  802051:	c9                   	leave  
  802052:	c3                   	ret    

00802053 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802053:	55                   	push   %ebp
  802054:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802056:	8b 55 0c             	mov    0xc(%ebp),%edx
  802059:	8b 45 08             	mov    0x8(%ebp),%eax
  80205c:	6a 00                	push   $0x0
  80205e:	6a 00                	push   $0x0
  802060:	6a 00                	push   $0x0
  802062:	52                   	push   %edx
  802063:	50                   	push   %eax
  802064:	6a 18                	push   $0x18
  802066:	e8 8c fd ff ff       	call   801df7 <syscall>
  80206b:	83 c4 18             	add    $0x18,%esp
}
  80206e:	c9                   	leave  
  80206f:	c3                   	ret    

00802070 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802070:	55                   	push   %ebp
  802071:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802073:	8b 45 08             	mov    0x8(%ebp),%eax
  802076:	6a 00                	push   $0x0
  802078:	ff 75 14             	pushl  0x14(%ebp)
  80207b:	ff 75 10             	pushl  0x10(%ebp)
  80207e:	ff 75 0c             	pushl  0xc(%ebp)
  802081:	50                   	push   %eax
  802082:	6a 19                	push   $0x19
  802084:	e8 6e fd ff ff       	call   801df7 <syscall>
  802089:	83 c4 18             	add    $0x18,%esp
}
  80208c:	c9                   	leave  
  80208d:	c3                   	ret    

0080208e <sys_run_env>:

void sys_run_env(int32 envId)
{
  80208e:	55                   	push   %ebp
  80208f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802091:	8b 45 08             	mov    0x8(%ebp),%eax
  802094:	6a 00                	push   $0x0
  802096:	6a 00                	push   $0x0
  802098:	6a 00                	push   $0x0
  80209a:	6a 00                	push   $0x0
  80209c:	50                   	push   %eax
  80209d:	6a 1a                	push   $0x1a
  80209f:	e8 53 fd ff ff       	call   801df7 <syscall>
  8020a4:	83 c4 18             	add    $0x18,%esp
}
  8020a7:	90                   	nop
  8020a8:	c9                   	leave  
  8020a9:	c3                   	ret    

008020aa <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8020aa:	55                   	push   %ebp
  8020ab:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8020ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8020b0:	6a 00                	push   $0x0
  8020b2:	6a 00                	push   $0x0
  8020b4:	6a 00                	push   $0x0
  8020b6:	6a 00                	push   $0x0
  8020b8:	50                   	push   %eax
  8020b9:	6a 1b                	push   $0x1b
  8020bb:	e8 37 fd ff ff       	call   801df7 <syscall>
  8020c0:	83 c4 18             	add    $0x18,%esp
}
  8020c3:	c9                   	leave  
  8020c4:	c3                   	ret    

008020c5 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8020c5:	55                   	push   %ebp
  8020c6:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8020c8:	6a 00                	push   $0x0
  8020ca:	6a 00                	push   $0x0
  8020cc:	6a 00                	push   $0x0
  8020ce:	6a 00                	push   $0x0
  8020d0:	6a 00                	push   $0x0
  8020d2:	6a 05                	push   $0x5
  8020d4:	e8 1e fd ff ff       	call   801df7 <syscall>
  8020d9:	83 c4 18             	add    $0x18,%esp
}
  8020dc:	c9                   	leave  
  8020dd:	c3                   	ret    

008020de <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8020de:	55                   	push   %ebp
  8020df:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8020e1:	6a 00                	push   $0x0
  8020e3:	6a 00                	push   $0x0
  8020e5:	6a 00                	push   $0x0
  8020e7:	6a 00                	push   $0x0
  8020e9:	6a 00                	push   $0x0
  8020eb:	6a 06                	push   $0x6
  8020ed:	e8 05 fd ff ff       	call   801df7 <syscall>
  8020f2:	83 c4 18             	add    $0x18,%esp
}
  8020f5:	c9                   	leave  
  8020f6:	c3                   	ret    

008020f7 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8020f7:	55                   	push   %ebp
  8020f8:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8020fa:	6a 00                	push   $0x0
  8020fc:	6a 00                	push   $0x0
  8020fe:	6a 00                	push   $0x0
  802100:	6a 00                	push   $0x0
  802102:	6a 00                	push   $0x0
  802104:	6a 07                	push   $0x7
  802106:	e8 ec fc ff ff       	call   801df7 <syscall>
  80210b:	83 c4 18             	add    $0x18,%esp
}
  80210e:	c9                   	leave  
  80210f:	c3                   	ret    

00802110 <sys_exit_env>:


void sys_exit_env(void)
{
  802110:	55                   	push   %ebp
  802111:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802113:	6a 00                	push   $0x0
  802115:	6a 00                	push   $0x0
  802117:	6a 00                	push   $0x0
  802119:	6a 00                	push   $0x0
  80211b:	6a 00                	push   $0x0
  80211d:	6a 1c                	push   $0x1c
  80211f:	e8 d3 fc ff ff       	call   801df7 <syscall>
  802124:	83 c4 18             	add    $0x18,%esp
}
  802127:	90                   	nop
  802128:	c9                   	leave  
  802129:	c3                   	ret    

0080212a <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80212a:	55                   	push   %ebp
  80212b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80212d:	6a 00                	push   $0x0
  80212f:	6a 00                	push   $0x0
  802131:	ff 75 10             	pushl  0x10(%ebp)
  802134:	ff 75 0c             	pushl  0xc(%ebp)
  802137:	ff 75 08             	pushl  0x8(%ebp)
  80213a:	6a 13                	push   $0x13
  80213c:	e8 b6 fc ff ff       	call   801df7 <syscall>
  802141:	83 c4 18             	add    $0x18,%esp
	return ;
  802144:	90                   	nop
}
  802145:	c9                   	leave  
  802146:	c3                   	ret    

00802147 <sys_rcr2>:
uint32 sys_rcr2()
{
  802147:	55                   	push   %ebp
  802148:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80214a:	6a 00                	push   $0x0
  80214c:	6a 00                	push   $0x0
  80214e:	6a 00                	push   $0x0
  802150:	6a 00                	push   $0x0
  802152:	6a 00                	push   $0x0
  802154:	6a 1e                	push   $0x1e
  802156:	e8 9c fc ff ff       	call   801df7 <syscall>
  80215b:	83 c4 18             	add    $0x18,%esp
}
  80215e:	c9                   	leave  
  80215f:	c3                   	ret    

00802160 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802160:	55                   	push   %ebp
  802161:	89 e5                	mov    %esp,%ebp
  802163:	83 ec 04             	sub    $0x4,%esp
  802166:	8b 45 08             	mov    0x8(%ebp),%eax
  802169:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80216c:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802170:	6a 00                	push   $0x0
  802172:	6a 00                	push   $0x0
  802174:	6a 00                	push   $0x0
  802176:	6a 00                	push   $0x0
  802178:	50                   	push   %eax
  802179:	6a 1f                	push   $0x1f
  80217b:	e8 77 fc ff ff       	call   801df7 <syscall>
  802180:	83 c4 18             	add    $0x18,%esp
	return ;
  802183:	90                   	nop
}
  802184:	c9                   	leave  
  802185:	c3                   	ret    

00802186 <rsttst>:
void rsttst()
{
  802186:	55                   	push   %ebp
  802187:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802189:	6a 00                	push   $0x0
  80218b:	6a 00                	push   $0x0
  80218d:	6a 00                	push   $0x0
  80218f:	6a 00                	push   $0x0
  802191:	6a 00                	push   $0x0
  802193:	6a 21                	push   $0x21
  802195:	e8 5d fc ff ff       	call   801df7 <syscall>
  80219a:	83 c4 18             	add    $0x18,%esp
	return ;
  80219d:	90                   	nop
}
  80219e:	c9                   	leave  
  80219f:	c3                   	ret    

008021a0 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8021a0:	55                   	push   %ebp
  8021a1:	89 e5                	mov    %esp,%ebp
  8021a3:	83 ec 04             	sub    $0x4,%esp
  8021a6:	8b 45 14             	mov    0x14(%ebp),%eax
  8021a9:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8021ac:	8b 55 18             	mov    0x18(%ebp),%edx
  8021af:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8021b3:	52                   	push   %edx
  8021b4:	50                   	push   %eax
  8021b5:	ff 75 10             	pushl  0x10(%ebp)
  8021b8:	ff 75 0c             	pushl  0xc(%ebp)
  8021bb:	ff 75 08             	pushl  0x8(%ebp)
  8021be:	6a 20                	push   $0x20
  8021c0:	e8 32 fc ff ff       	call   801df7 <syscall>
  8021c5:	83 c4 18             	add    $0x18,%esp
	return ;
  8021c8:	90                   	nop
}
  8021c9:	c9                   	leave  
  8021ca:	c3                   	ret    

008021cb <chktst>:
void chktst(uint32 n)
{
  8021cb:	55                   	push   %ebp
  8021cc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8021ce:	6a 00                	push   $0x0
  8021d0:	6a 00                	push   $0x0
  8021d2:	6a 00                	push   $0x0
  8021d4:	6a 00                	push   $0x0
  8021d6:	ff 75 08             	pushl  0x8(%ebp)
  8021d9:	6a 22                	push   $0x22
  8021db:	e8 17 fc ff ff       	call   801df7 <syscall>
  8021e0:	83 c4 18             	add    $0x18,%esp
	return ;
  8021e3:	90                   	nop
}
  8021e4:	c9                   	leave  
  8021e5:	c3                   	ret    

008021e6 <inctst>:

void inctst()
{
  8021e6:	55                   	push   %ebp
  8021e7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8021e9:	6a 00                	push   $0x0
  8021eb:	6a 00                	push   $0x0
  8021ed:	6a 00                	push   $0x0
  8021ef:	6a 00                	push   $0x0
  8021f1:	6a 00                	push   $0x0
  8021f3:	6a 23                	push   $0x23
  8021f5:	e8 fd fb ff ff       	call   801df7 <syscall>
  8021fa:	83 c4 18             	add    $0x18,%esp
	return ;
  8021fd:	90                   	nop
}
  8021fe:	c9                   	leave  
  8021ff:	c3                   	ret    

00802200 <gettst>:
uint32 gettst()
{
  802200:	55                   	push   %ebp
  802201:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802203:	6a 00                	push   $0x0
  802205:	6a 00                	push   $0x0
  802207:	6a 00                	push   $0x0
  802209:	6a 00                	push   $0x0
  80220b:	6a 00                	push   $0x0
  80220d:	6a 24                	push   $0x24
  80220f:	e8 e3 fb ff ff       	call   801df7 <syscall>
  802214:	83 c4 18             	add    $0x18,%esp
}
  802217:	c9                   	leave  
  802218:	c3                   	ret    

00802219 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802219:	55                   	push   %ebp
  80221a:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80221c:	6a 00                	push   $0x0
  80221e:	6a 00                	push   $0x0
  802220:	6a 00                	push   $0x0
  802222:	6a 00                	push   $0x0
  802224:	6a 00                	push   $0x0
  802226:	6a 25                	push   $0x25
  802228:	e8 ca fb ff ff       	call   801df7 <syscall>
  80222d:	83 c4 18             	add    $0x18,%esp
  802230:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  802235:	a1 48 40 80 00       	mov    0x804048,%eax
}
  80223a:	c9                   	leave  
  80223b:	c3                   	ret    

0080223c <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80223c:	55                   	push   %ebp
  80223d:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80223f:	8b 45 08             	mov    0x8(%ebp),%eax
  802242:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802247:	6a 00                	push   $0x0
  802249:	6a 00                	push   $0x0
  80224b:	6a 00                	push   $0x0
  80224d:	6a 00                	push   $0x0
  80224f:	ff 75 08             	pushl  0x8(%ebp)
  802252:	6a 26                	push   $0x26
  802254:	e8 9e fb ff ff       	call   801df7 <syscall>
  802259:	83 c4 18             	add    $0x18,%esp
	return ;
  80225c:	90                   	nop
}
  80225d:	c9                   	leave  
  80225e:	c3                   	ret    

0080225f <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80225f:	55                   	push   %ebp
  802260:	89 e5                	mov    %esp,%ebp
  802262:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802263:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802266:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802269:	8b 55 0c             	mov    0xc(%ebp),%edx
  80226c:	8b 45 08             	mov    0x8(%ebp),%eax
  80226f:	6a 00                	push   $0x0
  802271:	53                   	push   %ebx
  802272:	51                   	push   %ecx
  802273:	52                   	push   %edx
  802274:	50                   	push   %eax
  802275:	6a 27                	push   $0x27
  802277:	e8 7b fb ff ff       	call   801df7 <syscall>
  80227c:	83 c4 18             	add    $0x18,%esp
}
  80227f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802282:	c9                   	leave  
  802283:	c3                   	ret    

00802284 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802284:	55                   	push   %ebp
  802285:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802287:	8b 55 0c             	mov    0xc(%ebp),%edx
  80228a:	8b 45 08             	mov    0x8(%ebp),%eax
  80228d:	6a 00                	push   $0x0
  80228f:	6a 00                	push   $0x0
  802291:	6a 00                	push   $0x0
  802293:	52                   	push   %edx
  802294:	50                   	push   %eax
  802295:	6a 28                	push   $0x28
  802297:	e8 5b fb ff ff       	call   801df7 <syscall>
  80229c:	83 c4 18             	add    $0x18,%esp
}
  80229f:	c9                   	leave  
  8022a0:	c3                   	ret    

008022a1 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8022a1:	55                   	push   %ebp
  8022a2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8022a4:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8022a7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8022ad:	6a 00                	push   $0x0
  8022af:	51                   	push   %ecx
  8022b0:	ff 75 10             	pushl  0x10(%ebp)
  8022b3:	52                   	push   %edx
  8022b4:	50                   	push   %eax
  8022b5:	6a 29                	push   $0x29
  8022b7:	e8 3b fb ff ff       	call   801df7 <syscall>
  8022bc:	83 c4 18             	add    $0x18,%esp
}
  8022bf:	c9                   	leave  
  8022c0:	c3                   	ret    

008022c1 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8022c1:	55                   	push   %ebp
  8022c2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8022c4:	6a 00                	push   $0x0
  8022c6:	6a 00                	push   $0x0
  8022c8:	ff 75 10             	pushl  0x10(%ebp)
  8022cb:	ff 75 0c             	pushl  0xc(%ebp)
  8022ce:	ff 75 08             	pushl  0x8(%ebp)
  8022d1:	6a 12                	push   $0x12
  8022d3:	e8 1f fb ff ff       	call   801df7 <syscall>
  8022d8:	83 c4 18             	add    $0x18,%esp
	return ;
  8022db:	90                   	nop
}
  8022dc:	c9                   	leave  
  8022dd:	c3                   	ret    

008022de <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8022de:	55                   	push   %ebp
  8022df:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8022e1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8022e7:	6a 00                	push   $0x0
  8022e9:	6a 00                	push   $0x0
  8022eb:	6a 00                	push   $0x0
  8022ed:	52                   	push   %edx
  8022ee:	50                   	push   %eax
  8022ef:	6a 2a                	push   $0x2a
  8022f1:	e8 01 fb ff ff       	call   801df7 <syscall>
  8022f6:	83 c4 18             	add    $0x18,%esp
	return;
  8022f9:	90                   	nop
}
  8022fa:	c9                   	leave  
  8022fb:	c3                   	ret    

008022fc <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8022fc:	55                   	push   %ebp
  8022fd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8022ff:	6a 00                	push   $0x0
  802301:	6a 00                	push   $0x0
  802303:	6a 00                	push   $0x0
  802305:	6a 00                	push   $0x0
  802307:	6a 00                	push   $0x0
  802309:	6a 2b                	push   $0x2b
  80230b:	e8 e7 fa ff ff       	call   801df7 <syscall>
  802310:	83 c4 18             	add    $0x18,%esp
}
  802313:	c9                   	leave  
  802314:	c3                   	ret    

00802315 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802315:	55                   	push   %ebp
  802316:	89 e5                	mov    %esp,%ebp
  802318:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80231b:	83 ec 04             	sub    $0x4,%esp
  80231e:	68 48 35 80 00       	push   $0x803548
  802323:	68 0a 01 00 00       	push   $0x10a
  802328:	68 58 35 80 00       	push   $0x803558
  80232d:	e8 12 e9 ff ff       	call   800c44 <_panic>

00802332 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802332:	55                   	push   %ebp
  802333:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802335:	6a 00                	push   $0x0
  802337:	6a 00                	push   $0x0
  802339:	6a 00                	push   $0x0
  80233b:	ff 75 0c             	pushl  0xc(%ebp)
  80233e:	ff 75 08             	pushl  0x8(%ebp)
  802341:	6a 33                	push   $0x33
  802343:	e8 af fa ff ff       	call   801df7 <syscall>
  802348:	83 c4 18             	add    $0x18,%esp
	return;
  80234b:	90                   	nop
}
  80234c:	c9                   	leave  
  80234d:	c3                   	ret    

0080234e <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80234e:	55                   	push   %ebp
  80234f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802351:	6a 00                	push   $0x0
  802353:	6a 00                	push   $0x0
  802355:	6a 00                	push   $0x0
  802357:	ff 75 0c             	pushl  0xc(%ebp)
  80235a:	ff 75 08             	pushl  0x8(%ebp)
  80235d:	6a 34                	push   $0x34
  80235f:	e8 93 fa ff ff       	call   801df7 <syscall>
  802364:	83 c4 18             	add    $0x18,%esp
	return ;
  802367:	90                   	nop
}
  802368:	c9                   	leave  
  802369:	c3                   	ret    

0080236a <ipc_create_data_message>:
#include<inc/error.h>

/********************/
/*User IPC Functions*/
/********************/
int ipc_create_data_message(uint8 *data, uint16 length, struct Message *msg) {
  80236a:	55                   	push   %ebp
  80236b:	89 e5                	mov    %esp,%ebp
  80236d:	83 ec 14             	sub    $0x14,%esp
  802370:	8b 45 0c             	mov    0xc(%ebp),%eax
  802373:	66 89 45 ec          	mov    %ax,-0x14(%ebp)
	//TODO: [PROJECT'26.IM#4] IPC#1 - [1] ipc_create_data_message
	//Your code is here
	//Comment the following line
	//panic("ipc_create_data_message() is not implemented yet...!!");
	//Note: msg is a return param (passed by reference)
	if(msg== NULL)return E_MB_OPER_FAILED;
  802377:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80237b:	75 07                	jne    802384 <ipc_create_data_message+0x1a>
  80237d:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  802382:	eb 68                	jmp    8023ec <ipc_create_data_message+0x82>
	if(length > MSG_MAX_SIZE) return E_MB_INV_MSG;
  802384:	66 81 7d ec 80 00    	cmpw   $0x80,-0x14(%ebp)
  80238a:	76 07                	jbe    802393 <ipc_create_data_message+0x29>
  80238c:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  802391:	eb 59                	jmp    8023ec <ipc_create_data_message+0x82>
	if(length>0 && data==NULL) return E_MB_INV_MSG;
  802393:	66 83 7d ec 00       	cmpw   $0x0,-0x14(%ebp)
  802398:	74 0d                	je     8023a7 <ipc_create_data_message+0x3d>
  80239a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80239e:	75 07                	jne    8023a7 <ipc_create_data_message+0x3d>
  8023a0:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  8023a5:	eb 45                	jmp    8023ec <ipc_create_data_message+0x82>
	msg->type =MSG_DATA;
  8023a7:	8b 45 10             	mov    0x10(%ebp),%eax
  8023aa:	c6 40 08 01          	movb   $0x1,0x8(%eax)
	msg->length = length;
  8023ae:	8b 55 10             	mov    0x10(%ebp),%edx
  8023b1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023b4:	66 89 82 89 00 00 00 	mov    %ax,0x89(%edx)
	for(int i =0; i<length;i++)msg->data[i]=data[i];
  8023bb:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8023c2:	eb 1a                	jmp    8023de <ipc_create_data_message+0x74>
  8023c4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8023c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8023ca:	01 d0                	add    %edx,%eax
  8023cc:	8a 00                	mov    (%eax),%al
  8023ce:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8023d1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8023d4:	01 ca                	add    %ecx,%edx
  8023d6:	83 c2 09             	add    $0x9,%edx
  8023d9:	88 02                	mov    %al,(%edx)
  8023db:	ff 45 fc             	incl   -0x4(%ebp)
  8023de:	0f b7 45 ec          	movzwl -0x14(%ebp),%eax
  8023e2:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8023e5:	7f dd                	jg     8023c4 <ipc_create_data_message+0x5a>
	return 0;
  8023e7:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8023ec:	c9                   	leave  
  8023ed:	c3                   	ret    

008023ee <ipc_send>:


int ipc_send(uint32 destMailboxHandle, struct Message *msg) {
  8023ee:	55                   	push   %ebp
  8023ef:	89 e5                	mov    %esp,%ebp
  8023f1:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [4] ipc_send
	//Your code is here
	//Comment the following line
	//panic("ipc_send() is not implemented yet...!!");
	if(msg==NULL)return E_MB_OPER_FAILED;
  8023f4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8023f8:	75 07                	jne    802401 <ipc_send+0x13>
  8023fa:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8023ff:	eb 6b                	jmp    80246c <ipc_send+0x7e>
	if(msg->type==MSG_DATA && msg->length>MSG_MAX_SIZE) return E_MB_OPER_FAILED;
  802401:	8b 45 0c             	mov    0xc(%ebp),%eax
  802404:	8a 40 08             	mov    0x8(%eax),%al
  802407:	3c 01                	cmp    $0x1,%al
  802409:	75 17                	jne    802422 <ipc_send+0x34>
  80240b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80240e:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  802415:	66 3d 80 00          	cmp    $0x80,%ax
  802419:	76 07                	jbe    802422 <ipc_send+0x34>
  80241b:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  802420:	eb 4a                	jmp    80246c <ipc_send+0x7e>
	if(msg->senderID!=myEnv->env_id) return E_MB_OPER_FAILED;
  802422:	8b 45 0c             	mov    0xc(%ebp),%eax
  802425:	8b 10                	mov    (%eax),%edx
  802427:	a1 20 40 80 00       	mov    0x804020,%eax
  80242c:	8b 00                	mov    (%eax),%eax
  80242e:	39 c2                	cmp    %eax,%edx
  802430:	74 07                	je     802439 <ipc_send+0x4b>
  802432:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  802437:	eb 33                	jmp    80246c <ipc_send+0x7e>
	int Elro;
	Elro=sys_ipc_send(destMailboxHandle,msg);
  802439:	83 ec 08             	sub    $0x8,%esp
  80243c:	ff 75 0c             	pushl  0xc(%ebp)
  80243f:	ff 75 08             	pushl  0x8(%ebp)
  802442:	e8 f6 02 00 00       	call   80273d <sys_ipc_send>
  802447:	83 c4 10             	add    $0x10,%esp
  80244a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(Elro<0) panic("ipcSend failed");
  80244d:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802451:	79 14                	jns    802467 <ipc_send+0x79>
  802453:	83 ec 04             	sub    $0x4,%esp
  802456:	68 68 35 80 00       	push   $0x803568
  80245b:	6a 29                	push   $0x29
  80245d:	68 77 35 80 00       	push   $0x803577
  802462:	e8 dd e7 ff ff       	call   800c44 <_panic>
	return 0;
  802467:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80246c:	c9                   	leave  
  80246d:	c3                   	ret    

0080246e <ipc_receive>:


int ipc_receive(uint32 srcMailboxHandle, struct Message *msg) {
  80246e:	55                   	push   %ebp
  80246f:	89 e5                	mov    %esp,%ebp
  802471:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [6] ipc_receive
	//Your code is here
	//Comment the following line
	//panic("ipc_receive() is not implemented yet...!!");
	if(msg == NULL)return E_MB_OPER_FAILED;
  802474:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802478:	75 07                	jne    802481 <ipc_receive+0x13>
  80247a:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80247f:	eb 6d                	jmp    8024ee <ipc_receive+0x80>
	if(msg->length>MSG_MAX_SIZE) return E_MB_OPER_FAILED;
  802481:	8b 45 0c             	mov    0xc(%ebp),%eax
  802484:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  80248b:	66 3d 80 00          	cmp    $0x80,%ax
  80248f:	76 07                	jbe    802498 <ipc_receive+0x2a>
  802491:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  802496:	eb 56                	jmp    8024ee <ipc_receive+0x80>
	if((msg->receiverID!= myEnv->env_id)&&(msg->receiverID!=UINT_MAX)) return E_MB_OPER_FAILED;
  802498:	8b 45 0c             	mov    0xc(%ebp),%eax
  80249b:	8b 50 04             	mov    0x4(%eax),%edx
  80249e:	a1 20 40 80 00       	mov    0x804020,%eax
  8024a3:	8b 00                	mov    (%eax),%eax
  8024a5:	39 c2                	cmp    %eax,%edx
  8024a7:	74 12                	je     8024bb <ipc_receive+0x4d>
  8024a9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024ac:	8b 40 04             	mov    0x4(%eax),%eax
  8024af:	83 f8 ff             	cmp    $0xffffffff,%eax
  8024b2:	74 07                	je     8024bb <ipc_receive+0x4d>
  8024b4:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8024b9:	eb 33                	jmp    8024ee <ipc_receive+0x80>
	int Elroo;
	Elroo=sys_ipc_receive(srcMailboxHandle,msg);
  8024bb:	83 ec 08             	sub    $0x8,%esp
  8024be:	ff 75 0c             	pushl  0xc(%ebp)
  8024c1:	ff 75 08             	pushl  0x8(%ebp)
  8024c4:	e8 96 02 00 00       	call   80275f <sys_ipc_receive>
  8024c9:	83 c4 10             	add    $0x10,%esp
  8024cc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(Elroo < 0) panic("ipcReceive failed");
  8024cf:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8024d3:	79 14                	jns    8024e9 <ipc_receive+0x7b>
  8024d5:	83 ec 04             	sub    $0x4,%esp
  8024d8:	68 81 35 80 00       	push   $0x803581
  8024dd:	6a 38                	push   $0x38
  8024df:	68 77 35 80 00       	push   $0x803577
  8024e4:	e8 5b e7 ff ff       	call   800c44 <_panic>
	return 0;
  8024e9:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8024ee:	c9                   	leave  
  8024ef:	c3                   	ret    

008024f0 <ipc_broadcast>:

int ipc_broadcast(uint32 destMailboxHandle, struct Message *msg) {
  8024f0:	55                   	push   %ebp
  8024f1:	89 e5                	mov    %esp,%ebp
  8024f3:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#5] IPC#2 - [6] ipc_broadcast
	//Your code is here
	//Comment the following line
	//panic("ipc_broadcast() is not implemented yet...!!");
    if(msg==NULL || (msg->type==MSG_DATA && msg->length>MSG_MAX_SIZE)) return E_MB_OPER_FAILED;
  8024f6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8024fa:	74 1a                	je     802516 <ipc_broadcast+0x26>
  8024fc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024ff:	8a 40 08             	mov    0x8(%eax),%al
  802502:	3c 01                	cmp    $0x1,%al
  802504:	75 17                	jne    80251d <ipc_broadcast+0x2d>
  802506:	8b 45 0c             	mov    0xc(%ebp),%eax
  802509:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  802510:	66 3d 80 00          	cmp    $0x80,%ax
  802514:	76 07                	jbe    80251d <ipc_broadcast+0x2d>
  802516:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80251b:	eb 53                	jmp    802570 <ipc_broadcast+0x80>
    if(msg->senderID!=myEnv->env_id || msg->receiverID!=UINT_MAX) return E_MB_OPER_FAILED;
  80251d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802520:	8b 10                	mov    (%eax),%edx
  802522:	a1 20 40 80 00       	mov    0x804020,%eax
  802527:	8b 00                	mov    (%eax),%eax
  802529:	39 c2                	cmp    %eax,%edx
  80252b:	75 0b                	jne    802538 <ipc_broadcast+0x48>
  80252d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802530:	8b 40 04             	mov    0x4(%eax),%eax
  802533:	83 f8 ff             	cmp    $0xffffffff,%eax
  802536:	74 07                	je     80253f <ipc_broadcast+0x4f>
  802538:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80253d:	eb 31                	jmp    802570 <ipc_broadcast+0x80>
    int x=sys_ipc_broadcast(destMailboxHandle,msg);
  80253f:	83 ec 08             	sub    $0x8,%esp
  802542:	ff 75 0c             	pushl  0xc(%ebp)
  802545:	ff 75 08             	pushl  0x8(%ebp)
  802548:	e8 34 02 00 00       	call   802781 <sys_ipc_broadcast>
  80254d:	83 c4 10             	add    $0x10,%esp
  802550:	89 45 f4             	mov    %eax,-0xc(%ebp)
    if(x<0) panic("error in broadcast");
  802553:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802557:	79 14                	jns    80256d <ipc_broadcast+0x7d>
  802559:	83 ec 04             	sub    $0x4,%esp
  80255c:	68 93 35 80 00       	push   $0x803593
  802561:	6a 44                	push   $0x44
  802563:	68 77 35 80 00       	push   $0x803577
  802568:	e8 d7 e6 ff ff       	call   800c44 <_panic>
    return x;
  80256d:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802570:	c9                   	leave  
  802571:	c3                   	ret    

00802572 <ipc_create_mailbox>:
/******************************************************************************/
//TODO: [PROJECT'26.IM#5] IPC#2 - [0] GIVEN FUNCTIONS
int ipc_create_mailbox(char *mailboxName)
{
  802572:	55                   	push   %ebp
  802573:	89 e5                	mov    %esp,%ebp
  802575:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  802578:	a1 20 40 80 00       	mov    0x804020,%eax
  80257d:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  802583:	83 f8 20             	cmp    $0x20,%eax
  802586:	75 21                	jne    8025a9 <ipc_create_mailbox+0x37>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't create more\n", myEnv->env_id);
  802588:	a1 20 40 80 00       	mov    0x804020,%eax
  80258d:	8b 00                	mov    (%eax),%eax
  80258f:	83 ec 04             	sub    $0x4,%esp
  802592:	50                   	push   %eax
  802593:	68 a8 35 80 00       	push   $0x8035a8
  802598:	6a 7c                	push   $0x7c
  80259a:	e8 a0 e9 ff ff       	call   800f3f <cprintf_colored>
  80259f:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  8025a2:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8025a7:	eb 21                	jmp    8025ca <ipc_create_mailbox+0x58>
	}
	//2. Call sys_ipc_create_mailbox()
	int ret = sys_ipc_create_mailbox(mailboxName);
  8025a9:	83 ec 0c             	sub    $0xc,%esp
  8025ac:	ff 75 08             	pushl  0x8(%ebp)
  8025af:	e8 48 01 00 00       	call   8026fc <sys_ipc_create_mailbox>
  8025b4:	83 c4 10             	add    $0x10,%esp
  8025b7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//3. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  8025ba:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8025be:	79 07                	jns    8025c7 <ipc_create_mailbox+0x55>
  8025c0:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8025c5:	eb 03                	jmp    8025ca <ipc_create_mailbox+0x58>
	return ret;
  8025c7:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8025ca:	c9                   	leave  
  8025cb:	c3                   	ret    

008025cc <ipc_delete_mailbox>:
int ipc_delete_mailbox(uint32 mailboxHandle)
{
  8025cc:	55                   	push   %ebp
  8025cd:	89 e5                	mov    %esp,%ebp
  8025cf:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_delete_mailbox()
	int ret = sys_ipc_delete_mailbox(mailboxHandle);
  8025d2:	83 ec 0c             	sub    $0xc,%esp
  8025d5:	ff 75 08             	pushl  0x8(%ebp)
  8025d8:	e8 40 01 00 00       	call   80271d <sys_ipc_delete_mailbox>
  8025dd:	83 c4 10             	add    $0x10,%esp
  8025e0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  8025e3:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8025e7:	79 07                	jns    8025f0 <ipc_delete_mailbox+0x24>
  8025e9:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8025ee:	eb 05                	jmp    8025f5 <ipc_delete_mailbox+0x29>
	return 0;
  8025f0:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8025f5:	c9                   	leave  
  8025f6:	c3                   	ret    

008025f7 <ipc_connect>:
int ipc_connect(uint32 ownerID, char *mailboxName, uint8 connectType)
{
  8025f7:	55                   	push   %ebp
  8025f8:	89 e5                	mov    %esp,%ebp
  8025fa:	83 ec 28             	sub    $0x28,%esp
  8025fd:	8b 45 10             	mov    0x10(%ebp),%eax
  802600:	88 45 e4             	mov    %al,-0x1c(%ebp)
	//panic("not implemented yet!");
	//1. If type = MB_OWNER, print error message and return E_MB_OPER_FAILED
	if (connectType == MB_OWNER)
  802603:	80 7d e4 01          	cmpb   $0x1,-0x1c(%ebp)
  802607:	75 21                	jne    80262a <ipc_connect+0x33>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] is already the owner of %x mailbox! can't connect to it\n", myEnv->env_id, mailboxName);
  802609:	a1 20 40 80 00       	mov    0x804020,%eax
  80260e:	8b 00                	mov    (%eax),%eax
  802610:	ff 75 0c             	pushl  0xc(%ebp)
  802613:	50                   	push   %eax
  802614:	68 dc 35 80 00       	push   $0x8035dc
  802619:	6a 7c                	push   $0x7c
  80261b:	e8 1f e9 ff ff       	call   800f3f <cprintf_colored>
  802620:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  802623:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  802628:	eb 5a                	jmp    802684 <ipc_connect+0x8d>
	}
	//2. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  80262a:	a1 20 40 80 00       	mov    0x804020,%eax
  80262f:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  802635:	83 f8 20             	cmp    $0x20,%eax
  802638:	75 21                	jne    80265b <ipc_connect+0x64>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't connect more\n", myEnv->env_id);
  80263a:	a1 20 40 80 00       	mov    0x804020,%eax
  80263f:	8b 00                	mov    (%eax),%eax
  802641:	83 ec 04             	sub    $0x4,%esp
  802644:	50                   	push   %eax
  802645:	68 1c 36 80 00       	push   $0x80361c
  80264a:	6a 7c                	push   $0x7c
  80264c:	e8 ee e8 ff ff       	call   800f3f <cprintf_colored>
  802651:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  802654:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  802659:	eb 29                	jmp    802684 <ipc_connect+0x8d>
	}
	//3. Call sys_ipc_connect()
	int ret = sys_ipc_connect(ownerID, mailboxName, connectType);
  80265b:	0f b6 45 e4          	movzbl -0x1c(%ebp),%eax
  80265f:	83 ec 04             	sub    $0x4,%esp
  802662:	50                   	push   %eax
  802663:	ff 75 0c             	pushl  0xc(%ebp)
  802666:	ff 75 08             	pushl  0x8(%ebp)
  802669:	e8 43 00 00 00       	call   8026b1 <sys_ipc_connect>
  80266e:	83 c4 10             	add    $0x10,%esp
  802671:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//4. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  802674:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802678:	79 07                	jns    802681 <ipc_connect+0x8a>
  80267a:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80267f:	eb 03                	jmp    802684 <ipc_connect+0x8d>
		return ret;
  802681:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802684:	c9                   	leave  
  802685:	c3                   	ret    

00802686 <ipc_disconnect>:

int ipc_disconnect(uint32 mailboxHandle)
{
  802686:	55                   	push   %ebp
  802687:	89 e5                	mov    %esp,%ebp
  802689:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_disconnect()
	int ret = sys_ipc_disconnect(mailboxHandle);
  80268c:	83 ec 0c             	sub    $0xc,%esp
  80268f:	ff 75 08             	pushl  0x8(%ebp)
  802692:	e8 45 00 00 00       	call   8026dc <sys_ipc_disconnect>
  802697:	83 c4 10             	add    $0x10,%esp
  80269a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  80269d:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8026a1:	79 07                	jns    8026aa <ipc_disconnect+0x24>
  8026a3:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8026a8:	eb 05                	jmp    8026af <ipc_disconnect+0x29>
	return 0;
  8026aa:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8026af:	c9                   	leave  
  8026b0:	c3                   	ret    

008026b1 <sys_ipc_connect>:

/***********************/
/*User IPC System Calls*/
/***********************/
int sys_ipc_connect(uint32 ownerID, char *mailboxName, uint8 type)
{
  8026b1:	55                   	push   %ebp
  8026b2:	89 e5                	mov    %esp,%ebp
  8026b4:	83 ec 18             	sub    $0x18,%esp
  8026b7:	8b 45 10             	mov    0x10(%ebp),%eax
  8026ba:	88 45 f4             	mov    %al,-0xc(%ebp)
	return syscall(SYS_ipc_connect, ownerID, (uint32)mailboxName, (uint32)type, 0, 0);
  8026bd:	0f b6 55 f4          	movzbl -0xc(%ebp),%edx
  8026c1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8026c4:	83 ec 08             	sub    $0x8,%esp
  8026c7:	6a 00                	push   $0x0
  8026c9:	6a 00                	push   $0x0
  8026cb:	52                   	push   %edx
  8026cc:	50                   	push   %eax
  8026cd:	ff 75 08             	pushl  0x8(%ebp)
  8026d0:	6a 2c                	push   $0x2c
  8026d2:	e8 20 f7 ff ff       	call   801df7 <syscall>
  8026d7:	83 c4 20             	add    $0x20,%esp
}
  8026da:	c9                   	leave  
  8026db:	c3                   	ret    

008026dc <sys_ipc_disconnect>:
int sys_ipc_disconnect(uint32 mailboxHandle)
{
  8026dc:	55                   	push   %ebp
  8026dd:	89 e5                	mov    %esp,%ebp
  8026df:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_disconnect, mailboxHandle, 0, 0, 0, 0);
  8026e2:	83 ec 08             	sub    $0x8,%esp
  8026e5:	6a 00                	push   $0x0
  8026e7:	6a 00                	push   $0x0
  8026e9:	6a 00                	push   $0x0
  8026eb:	6a 00                	push   $0x0
  8026ed:	ff 75 08             	pushl  0x8(%ebp)
  8026f0:	6a 2d                	push   $0x2d
  8026f2:	e8 00 f7 ff ff       	call   801df7 <syscall>
  8026f7:	83 c4 20             	add    $0x20,%esp
}
  8026fa:	c9                   	leave  
  8026fb:	c3                   	ret    

008026fc <sys_ipc_create_mailbox>:
int sys_ipc_create_mailbox(char *mailboxName)
{
  8026fc:	55                   	push   %ebp
  8026fd:	89 e5                	mov    %esp,%ebp
  8026ff:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_create_mailbox, (uint32)mailboxName, 0, 0, 0, 0);
  802702:	8b 45 08             	mov    0x8(%ebp),%eax
  802705:	83 ec 08             	sub    $0x8,%esp
  802708:	6a 00                	push   $0x0
  80270a:	6a 00                	push   $0x0
  80270c:	6a 00                	push   $0x0
  80270e:	6a 00                	push   $0x0
  802710:	50                   	push   %eax
  802711:	6a 2e                	push   $0x2e
  802713:	e8 df f6 ff ff       	call   801df7 <syscall>
  802718:	83 c4 20             	add    $0x20,%esp
}
  80271b:	c9                   	leave  
  80271c:	c3                   	ret    

0080271d <sys_ipc_delete_mailbox>:
int sys_ipc_delete_mailbox(uint32 mailboxHandle)
{
  80271d:	55                   	push   %ebp
  80271e:	89 e5                	mov    %esp,%ebp
  802720:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_delete_mailbox, mailboxHandle, 0, 0, 0, 0);
  802723:	83 ec 08             	sub    $0x8,%esp
  802726:	6a 00                	push   $0x0
  802728:	6a 00                	push   $0x0
  80272a:	6a 00                	push   $0x0
  80272c:	6a 00                	push   $0x0
  80272e:	ff 75 08             	pushl  0x8(%ebp)
  802731:	6a 2f                	push   $0x2f
  802733:	e8 bf f6 ff ff       	call   801df7 <syscall>
  802738:	83 c4 20             	add    $0x20,%esp
}
  80273b:	c9                   	leave  
  80273c:	c3                   	ret    

0080273d <sys_ipc_send>:
int sys_ipc_send(uint32 destMailboxHandle, struct Message *msg)
{
  80273d:	55                   	push   %ebp
  80273e:	89 e5                	mov    %esp,%ebp
  802740:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_send, destMailboxHandle, (uint32)msg, 0, 0, 0);
  802743:	8b 45 0c             	mov    0xc(%ebp),%eax
  802746:	83 ec 08             	sub    $0x8,%esp
  802749:	6a 00                	push   $0x0
  80274b:	6a 00                	push   $0x0
  80274d:	6a 00                	push   $0x0
  80274f:	50                   	push   %eax
  802750:	ff 75 08             	pushl  0x8(%ebp)
  802753:	6a 30                	push   $0x30
  802755:	e8 9d f6 ff ff       	call   801df7 <syscall>
  80275a:	83 c4 20             	add    $0x20,%esp
}
  80275d:	c9                   	leave  
  80275e:	c3                   	ret    

0080275f <sys_ipc_receive>:
int sys_ipc_receive(uint32 srcMailboxHandle, struct Message *msg)
{
  80275f:	55                   	push   %ebp
  802760:	89 e5                	mov    %esp,%ebp
  802762:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_receive, srcMailboxHandle, (uint32)msg, 0, 0, 0);
  802765:	8b 45 0c             	mov    0xc(%ebp),%eax
  802768:	83 ec 08             	sub    $0x8,%esp
  80276b:	6a 00                	push   $0x0
  80276d:	6a 00                	push   $0x0
  80276f:	6a 00                	push   $0x0
  802771:	50                   	push   %eax
  802772:	ff 75 08             	pushl  0x8(%ebp)
  802775:	6a 31                	push   $0x31
  802777:	e8 7b f6 ff ff       	call   801df7 <syscall>
  80277c:	83 c4 20             	add    $0x20,%esp
}
  80277f:	c9                   	leave  
  802780:	c3                   	ret    

00802781 <sys_ipc_broadcast>:
int sys_ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  802781:	55                   	push   %ebp
  802782:	89 e5                	mov    %esp,%ebp
  802784:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_broadcast, destMailboxHandle, (uint32)msg, 0, 0, 0);
  802787:	8b 45 0c             	mov    0xc(%ebp),%eax
  80278a:	83 ec 08             	sub    $0x8,%esp
  80278d:	6a 00                	push   $0x0
  80278f:	6a 00                	push   $0x0
  802791:	6a 00                	push   $0x0
  802793:	50                   	push   %eax
  802794:	ff 75 08             	pushl  0x8(%ebp)
  802797:	6a 32                	push   $0x32
  802799:	e8 59 f6 ff ff       	call   801df7 <syscall>
  80279e:	83 c4 20             	add    $0x20,%esp
}
  8027a1:	c9                   	leave  
  8027a2:	c3                   	ret    
  8027a3:	90                   	nop

008027a4 <__udivdi3>:
  8027a4:	55                   	push   %ebp
  8027a5:	57                   	push   %edi
  8027a6:	56                   	push   %esi
  8027a7:	53                   	push   %ebx
  8027a8:	83 ec 1c             	sub    $0x1c,%esp
  8027ab:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8027af:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8027b3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8027b7:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8027bb:	89 ca                	mov    %ecx,%edx
  8027bd:	89 f8                	mov    %edi,%eax
  8027bf:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8027c3:	85 f6                	test   %esi,%esi
  8027c5:	75 2d                	jne    8027f4 <__udivdi3+0x50>
  8027c7:	39 cf                	cmp    %ecx,%edi
  8027c9:	77 65                	ja     802830 <__udivdi3+0x8c>
  8027cb:	89 fd                	mov    %edi,%ebp
  8027cd:	85 ff                	test   %edi,%edi
  8027cf:	75 0b                	jne    8027dc <__udivdi3+0x38>
  8027d1:	b8 01 00 00 00       	mov    $0x1,%eax
  8027d6:	31 d2                	xor    %edx,%edx
  8027d8:	f7 f7                	div    %edi
  8027da:	89 c5                	mov    %eax,%ebp
  8027dc:	31 d2                	xor    %edx,%edx
  8027de:	89 c8                	mov    %ecx,%eax
  8027e0:	f7 f5                	div    %ebp
  8027e2:	89 c1                	mov    %eax,%ecx
  8027e4:	89 d8                	mov    %ebx,%eax
  8027e6:	f7 f5                	div    %ebp
  8027e8:	89 cf                	mov    %ecx,%edi
  8027ea:	89 fa                	mov    %edi,%edx
  8027ec:	83 c4 1c             	add    $0x1c,%esp
  8027ef:	5b                   	pop    %ebx
  8027f0:	5e                   	pop    %esi
  8027f1:	5f                   	pop    %edi
  8027f2:	5d                   	pop    %ebp
  8027f3:	c3                   	ret    
  8027f4:	39 ce                	cmp    %ecx,%esi
  8027f6:	77 28                	ja     802820 <__udivdi3+0x7c>
  8027f8:	0f bd fe             	bsr    %esi,%edi
  8027fb:	83 f7 1f             	xor    $0x1f,%edi
  8027fe:	75 40                	jne    802840 <__udivdi3+0x9c>
  802800:	39 ce                	cmp    %ecx,%esi
  802802:	72 0a                	jb     80280e <__udivdi3+0x6a>
  802804:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802808:	0f 87 9e 00 00 00    	ja     8028ac <__udivdi3+0x108>
  80280e:	b8 01 00 00 00       	mov    $0x1,%eax
  802813:	89 fa                	mov    %edi,%edx
  802815:	83 c4 1c             	add    $0x1c,%esp
  802818:	5b                   	pop    %ebx
  802819:	5e                   	pop    %esi
  80281a:	5f                   	pop    %edi
  80281b:	5d                   	pop    %ebp
  80281c:	c3                   	ret    
  80281d:	8d 76 00             	lea    0x0(%esi),%esi
  802820:	31 ff                	xor    %edi,%edi
  802822:	31 c0                	xor    %eax,%eax
  802824:	89 fa                	mov    %edi,%edx
  802826:	83 c4 1c             	add    $0x1c,%esp
  802829:	5b                   	pop    %ebx
  80282a:	5e                   	pop    %esi
  80282b:	5f                   	pop    %edi
  80282c:	5d                   	pop    %ebp
  80282d:	c3                   	ret    
  80282e:	66 90                	xchg   %ax,%ax
  802830:	89 d8                	mov    %ebx,%eax
  802832:	f7 f7                	div    %edi
  802834:	31 ff                	xor    %edi,%edi
  802836:	89 fa                	mov    %edi,%edx
  802838:	83 c4 1c             	add    $0x1c,%esp
  80283b:	5b                   	pop    %ebx
  80283c:	5e                   	pop    %esi
  80283d:	5f                   	pop    %edi
  80283e:	5d                   	pop    %ebp
  80283f:	c3                   	ret    
  802840:	bd 20 00 00 00       	mov    $0x20,%ebp
  802845:	89 eb                	mov    %ebp,%ebx
  802847:	29 fb                	sub    %edi,%ebx
  802849:	89 f9                	mov    %edi,%ecx
  80284b:	d3 e6                	shl    %cl,%esi
  80284d:	89 c5                	mov    %eax,%ebp
  80284f:	88 d9                	mov    %bl,%cl
  802851:	d3 ed                	shr    %cl,%ebp
  802853:	89 e9                	mov    %ebp,%ecx
  802855:	09 f1                	or     %esi,%ecx
  802857:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80285b:	89 f9                	mov    %edi,%ecx
  80285d:	d3 e0                	shl    %cl,%eax
  80285f:	89 c5                	mov    %eax,%ebp
  802861:	89 d6                	mov    %edx,%esi
  802863:	88 d9                	mov    %bl,%cl
  802865:	d3 ee                	shr    %cl,%esi
  802867:	89 f9                	mov    %edi,%ecx
  802869:	d3 e2                	shl    %cl,%edx
  80286b:	8b 44 24 08          	mov    0x8(%esp),%eax
  80286f:	88 d9                	mov    %bl,%cl
  802871:	d3 e8                	shr    %cl,%eax
  802873:	09 c2                	or     %eax,%edx
  802875:	89 d0                	mov    %edx,%eax
  802877:	89 f2                	mov    %esi,%edx
  802879:	f7 74 24 0c          	divl   0xc(%esp)
  80287d:	89 d6                	mov    %edx,%esi
  80287f:	89 c3                	mov    %eax,%ebx
  802881:	f7 e5                	mul    %ebp
  802883:	39 d6                	cmp    %edx,%esi
  802885:	72 19                	jb     8028a0 <__udivdi3+0xfc>
  802887:	74 0b                	je     802894 <__udivdi3+0xf0>
  802889:	89 d8                	mov    %ebx,%eax
  80288b:	31 ff                	xor    %edi,%edi
  80288d:	e9 58 ff ff ff       	jmp    8027ea <__udivdi3+0x46>
  802892:	66 90                	xchg   %ax,%ax
  802894:	8b 54 24 08          	mov    0x8(%esp),%edx
  802898:	89 f9                	mov    %edi,%ecx
  80289a:	d3 e2                	shl    %cl,%edx
  80289c:	39 c2                	cmp    %eax,%edx
  80289e:	73 e9                	jae    802889 <__udivdi3+0xe5>
  8028a0:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8028a3:	31 ff                	xor    %edi,%edi
  8028a5:	e9 40 ff ff ff       	jmp    8027ea <__udivdi3+0x46>
  8028aa:	66 90                	xchg   %ax,%ax
  8028ac:	31 c0                	xor    %eax,%eax
  8028ae:	e9 37 ff ff ff       	jmp    8027ea <__udivdi3+0x46>
  8028b3:	90                   	nop

008028b4 <__umoddi3>:
  8028b4:	55                   	push   %ebp
  8028b5:	57                   	push   %edi
  8028b6:	56                   	push   %esi
  8028b7:	53                   	push   %ebx
  8028b8:	83 ec 1c             	sub    $0x1c,%esp
  8028bb:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8028bf:	8b 74 24 34          	mov    0x34(%esp),%esi
  8028c3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8028c7:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8028cb:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8028cf:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8028d3:	89 f3                	mov    %esi,%ebx
  8028d5:	89 fa                	mov    %edi,%edx
  8028d7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8028db:	89 34 24             	mov    %esi,(%esp)
  8028de:	85 c0                	test   %eax,%eax
  8028e0:	75 1a                	jne    8028fc <__umoddi3+0x48>
  8028e2:	39 f7                	cmp    %esi,%edi
  8028e4:	0f 86 a2 00 00 00    	jbe    80298c <__umoddi3+0xd8>
  8028ea:	89 c8                	mov    %ecx,%eax
  8028ec:	89 f2                	mov    %esi,%edx
  8028ee:	f7 f7                	div    %edi
  8028f0:	89 d0                	mov    %edx,%eax
  8028f2:	31 d2                	xor    %edx,%edx
  8028f4:	83 c4 1c             	add    $0x1c,%esp
  8028f7:	5b                   	pop    %ebx
  8028f8:	5e                   	pop    %esi
  8028f9:	5f                   	pop    %edi
  8028fa:	5d                   	pop    %ebp
  8028fb:	c3                   	ret    
  8028fc:	39 f0                	cmp    %esi,%eax
  8028fe:	0f 87 ac 00 00 00    	ja     8029b0 <__umoddi3+0xfc>
  802904:	0f bd e8             	bsr    %eax,%ebp
  802907:	83 f5 1f             	xor    $0x1f,%ebp
  80290a:	0f 84 ac 00 00 00    	je     8029bc <__umoddi3+0x108>
  802910:	bf 20 00 00 00       	mov    $0x20,%edi
  802915:	29 ef                	sub    %ebp,%edi
  802917:	89 fe                	mov    %edi,%esi
  802919:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  80291d:	89 e9                	mov    %ebp,%ecx
  80291f:	d3 e0                	shl    %cl,%eax
  802921:	89 d7                	mov    %edx,%edi
  802923:	89 f1                	mov    %esi,%ecx
  802925:	d3 ef                	shr    %cl,%edi
  802927:	09 c7                	or     %eax,%edi
  802929:	89 e9                	mov    %ebp,%ecx
  80292b:	d3 e2                	shl    %cl,%edx
  80292d:	89 14 24             	mov    %edx,(%esp)
  802930:	89 d8                	mov    %ebx,%eax
  802932:	d3 e0                	shl    %cl,%eax
  802934:	89 c2                	mov    %eax,%edx
  802936:	8b 44 24 08          	mov    0x8(%esp),%eax
  80293a:	d3 e0                	shl    %cl,%eax
  80293c:	89 44 24 04          	mov    %eax,0x4(%esp)
  802940:	8b 44 24 08          	mov    0x8(%esp),%eax
  802944:	89 f1                	mov    %esi,%ecx
  802946:	d3 e8                	shr    %cl,%eax
  802948:	09 d0                	or     %edx,%eax
  80294a:	d3 eb                	shr    %cl,%ebx
  80294c:	89 da                	mov    %ebx,%edx
  80294e:	f7 f7                	div    %edi
  802950:	89 d3                	mov    %edx,%ebx
  802952:	f7 24 24             	mull   (%esp)
  802955:	89 c6                	mov    %eax,%esi
  802957:	89 d1                	mov    %edx,%ecx
  802959:	39 d3                	cmp    %edx,%ebx
  80295b:	0f 82 87 00 00 00    	jb     8029e8 <__umoddi3+0x134>
  802961:	0f 84 91 00 00 00    	je     8029f8 <__umoddi3+0x144>
  802967:	8b 54 24 04          	mov    0x4(%esp),%edx
  80296b:	29 f2                	sub    %esi,%edx
  80296d:	19 cb                	sbb    %ecx,%ebx
  80296f:	89 d8                	mov    %ebx,%eax
  802971:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802975:	d3 e0                	shl    %cl,%eax
  802977:	89 e9                	mov    %ebp,%ecx
  802979:	d3 ea                	shr    %cl,%edx
  80297b:	09 d0                	or     %edx,%eax
  80297d:	89 e9                	mov    %ebp,%ecx
  80297f:	d3 eb                	shr    %cl,%ebx
  802981:	89 da                	mov    %ebx,%edx
  802983:	83 c4 1c             	add    $0x1c,%esp
  802986:	5b                   	pop    %ebx
  802987:	5e                   	pop    %esi
  802988:	5f                   	pop    %edi
  802989:	5d                   	pop    %ebp
  80298a:	c3                   	ret    
  80298b:	90                   	nop
  80298c:	89 fd                	mov    %edi,%ebp
  80298e:	85 ff                	test   %edi,%edi
  802990:	75 0b                	jne    80299d <__umoddi3+0xe9>
  802992:	b8 01 00 00 00       	mov    $0x1,%eax
  802997:	31 d2                	xor    %edx,%edx
  802999:	f7 f7                	div    %edi
  80299b:	89 c5                	mov    %eax,%ebp
  80299d:	89 f0                	mov    %esi,%eax
  80299f:	31 d2                	xor    %edx,%edx
  8029a1:	f7 f5                	div    %ebp
  8029a3:	89 c8                	mov    %ecx,%eax
  8029a5:	f7 f5                	div    %ebp
  8029a7:	89 d0                	mov    %edx,%eax
  8029a9:	e9 44 ff ff ff       	jmp    8028f2 <__umoddi3+0x3e>
  8029ae:	66 90                	xchg   %ax,%ax
  8029b0:	89 c8                	mov    %ecx,%eax
  8029b2:	89 f2                	mov    %esi,%edx
  8029b4:	83 c4 1c             	add    $0x1c,%esp
  8029b7:	5b                   	pop    %ebx
  8029b8:	5e                   	pop    %esi
  8029b9:	5f                   	pop    %edi
  8029ba:	5d                   	pop    %ebp
  8029bb:	c3                   	ret    
  8029bc:	3b 04 24             	cmp    (%esp),%eax
  8029bf:	72 06                	jb     8029c7 <__umoddi3+0x113>
  8029c1:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8029c5:	77 0f                	ja     8029d6 <__umoddi3+0x122>
  8029c7:	89 f2                	mov    %esi,%edx
  8029c9:	29 f9                	sub    %edi,%ecx
  8029cb:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8029cf:	89 14 24             	mov    %edx,(%esp)
  8029d2:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8029d6:	8b 44 24 04          	mov    0x4(%esp),%eax
  8029da:	8b 14 24             	mov    (%esp),%edx
  8029dd:	83 c4 1c             	add    $0x1c,%esp
  8029e0:	5b                   	pop    %ebx
  8029e1:	5e                   	pop    %esi
  8029e2:	5f                   	pop    %edi
  8029e3:	5d                   	pop    %ebp
  8029e4:	c3                   	ret    
  8029e5:	8d 76 00             	lea    0x0(%esi),%esi
  8029e8:	2b 04 24             	sub    (%esp),%eax
  8029eb:	19 fa                	sbb    %edi,%edx
  8029ed:	89 d1                	mov    %edx,%ecx
  8029ef:	89 c6                	mov    %eax,%esi
  8029f1:	e9 71 ff ff ff       	jmp    802967 <__umoddi3+0xb3>
  8029f6:	66 90                	xchg   %ax,%ax
  8029f8:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8029fc:	72 ea                	jb     8029e8 <__umoddi3+0x134>
  8029fe:	89 d9                	mov    %ebx,%ecx
  802a00:	e9 62 ff ff ff       	jmp    802967 <__umoddi3+0xb3>
