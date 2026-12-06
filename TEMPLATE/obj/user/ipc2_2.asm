
obj/user/ipc2_2:     file format elf32-i386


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
  800031:	e8 1a 0b 00 00       	call   800b50 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#define NUM_OF_RECEIVERS 20

extern volatile bool printStats;

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	57                   	push   %edi
  80003c:	56                   	push   %esi
  80003d:	53                   	push   %ebx
  80003e:	81 ec 2c 05 00 00    	sub    $0x52c,%esp
	printStats = 0;
  800044:	c7 05 00 40 80 00 00 	movl   $0x0,0x804000
  80004b:	00 00 00 

	rsttst();
  80004e:	e8 bb 22 00 00       	call   80230e <rsttst>
	int ret;

	//Env ID
	int envID = myEnv->env_id;
  800053:	a1 20 40 80 00       	mov    0x804020,%eax
  800058:	8b 00                	mov    (%eax),%eax
  80005a:	89 45 bc             	mov    %eax,-0x44(%ebp)
	char myID[NAMELEN];
	ltostr(envID, myID);
  80005d:	83 ec 08             	sub    $0x8,%esp
  800060:	8d 85 6c ff ff ff    	lea    -0x94(%ebp),%eax
  800066:	50                   	push   %eax
  800067:	ff 75 bc             	pushl  -0x44(%ebp)
  80006a:	e8 59 1c 00 00       	call   801cc8 <ltostr>
  80006f:	83 c4 10             	add    $0x10,%esp

	//Create Mailboxes
	cprintf_colored(TEXT_cyan, "%~\n1. Create Mailboxes\n") ;
  800072:	83 ec 08             	sub    $0x8,%esp
  800075:	68 a0 2b 80 00       	push   $0x802ba0
  80007a:	6a 03                	push   $0x3
  80007c:	e8 46 10 00 00       	call   8010c7 <cprintf_colored>
  800081:	83 c4 10             	add    $0x10,%esp

	char MBforAck[NAMELEN] = "MBforAck" ;
  800084:	8d 85 2c ff ff ff    	lea    -0xd4(%ebp),%eax
  80008a:	bb 36 2e 80 00       	mov    $0x802e36,%ebx
  80008f:	ba 09 00 00 00       	mov    $0x9,%edx
  800094:	89 c7                	mov    %eax,%edi
  800096:	89 de                	mov    %ebx,%esi
  800098:	89 d1                	mov    %edx,%ecx
  80009a:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80009c:	8d 95 35 ff ff ff    	lea    -0xcb(%ebp),%edx
  8000a2:	b9 37 00 00 00       	mov    $0x37,%ecx
  8000a7:	b0 00                	mov    $0x0,%al
  8000a9:	89 d7                	mov    %edx,%edi
  8000ab:	f3 aa                	rep stos %al,%es:(%edi)
	char MBforAll[NAMELEN] = "MBforAll" ;
  8000ad:	8d 85 ec fe ff ff    	lea    -0x114(%ebp),%eax
  8000b3:	bb 76 2e 80 00       	mov    $0x802e76,%ebx
  8000b8:	ba 09 00 00 00       	mov    $0x9,%edx
  8000bd:	89 c7                	mov    %eax,%edi
  8000bf:	89 de                	mov    %ebx,%esi
  8000c1:	89 d1                	mov    %edx,%ecx
  8000c3:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8000c5:	8d 95 f5 fe ff ff    	lea    -0x10b(%ebp),%edx
  8000cb:	b9 37 00 00 00       	mov    $0x37,%ecx
  8000d0:	b0 00                	mov    $0x0,%al
  8000d2:	89 d7                	mov    %edx,%edi
  8000d4:	f3 aa                	rep stos %al,%es:(%edi)
	char MBforEven[NAMELEN] = "MBforEven" ;
  8000d6:	8d 85 ac fe ff ff    	lea    -0x154(%ebp),%eax
  8000dc:	bb b6 2e 80 00       	mov    $0x802eb6,%ebx
  8000e1:	ba 0a 00 00 00       	mov    $0xa,%edx
  8000e6:	89 c7                	mov    %eax,%edi
  8000e8:	89 de                	mov    %ebx,%esi
  8000ea:	89 d1                	mov    %edx,%ecx
  8000ec:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8000ee:	8d 95 b6 fe ff ff    	lea    -0x14a(%ebp),%edx
  8000f4:	b9 36 00 00 00       	mov    $0x36,%ecx
  8000f9:	b0 00                	mov    $0x0,%al
  8000fb:	89 d7                	mov    %edx,%edi
  8000fd:	f3 aa                	rep stos %al,%es:(%edi)
	char MBforOdd[NAMELEN] = "MBforOdd" ;
  8000ff:	8d 85 6c fe ff ff    	lea    -0x194(%ebp),%eax
  800105:	bb f6 2e 80 00       	mov    $0x802ef6,%ebx
  80010a:	ba 09 00 00 00       	mov    $0x9,%edx
  80010f:	89 c7                	mov    %eax,%edi
  800111:	89 de                	mov    %ebx,%esi
  800113:	89 d1                	mov    %edx,%ecx
  800115:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800117:	8d 95 75 fe ff ff    	lea    -0x18b(%ebp),%edx
  80011d:	b9 37 00 00 00       	mov    $0x37,%ecx
  800122:	b0 00                	mov    $0x0,%al
  800124:	89 d7                	mov    %edx,%edi
  800126:	f3 aa                	rep stos %al,%es:(%edi)

	int handleMBforAck = sys_ipc_create_mailbox(MBforAck);
  800128:	83 ec 0c             	sub    $0xc,%esp
  80012b:	8d 85 2c ff ff ff    	lea    -0xd4(%ebp),%eax
  800131:	50                   	push   %eax
  800132:	e8 4d 27 00 00       	call   802884 <sys_ipc_create_mailbox>
  800137:	83 c4 10             	add    $0x10,%esp
  80013a:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if (handleMBforAck < 0) {panic("%~Failed to create MBforAck\n"); }
  80013d:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  800141:	79 14                	jns    800157 <_main+0x11f>
  800143:	83 ec 04             	sub    $0x4,%esp
  800146:	68 b8 2b 80 00       	push   $0x802bb8
  80014b:	6a 22                	push   $0x22
  80014d:	68 d5 2b 80 00       	push   $0x802bd5
  800152:	e8 75 0c 00 00       	call   800dcc <_panic>
	int handleMBforAll = sys_ipc_create_mailbox(MBforAll);
  800157:	83 ec 0c             	sub    $0xc,%esp
  80015a:	8d 85 ec fe ff ff    	lea    -0x114(%ebp),%eax
  800160:	50                   	push   %eax
  800161:	e8 1e 27 00 00       	call   802884 <sys_ipc_create_mailbox>
  800166:	83 c4 10             	add    $0x10,%esp
  800169:	89 45 b4             	mov    %eax,-0x4c(%ebp)
	if (handleMBforAll < 0) {panic("%~Failed to create MBforAll\n"); }
  80016c:	83 7d b4 00          	cmpl   $0x0,-0x4c(%ebp)
  800170:	79 14                	jns    800186 <_main+0x14e>
  800172:	83 ec 04             	sub    $0x4,%esp
  800175:	68 e3 2b 80 00       	push   $0x802be3
  80017a:	6a 24                	push   $0x24
  80017c:	68 d5 2b 80 00       	push   $0x802bd5
  800181:	e8 46 0c 00 00       	call   800dcc <_panic>
	int handleMBforEven = sys_ipc_create_mailbox(MBforEven);
  800186:	83 ec 0c             	sub    $0xc,%esp
  800189:	8d 85 ac fe ff ff    	lea    -0x154(%ebp),%eax
  80018f:	50                   	push   %eax
  800190:	e8 ef 26 00 00       	call   802884 <sys_ipc_create_mailbox>
  800195:	83 c4 10             	add    $0x10,%esp
  800198:	89 45 b0             	mov    %eax,-0x50(%ebp)
	if (handleMBforEven < 0) {panic("%~Failed to create MBforEven\n"); }
  80019b:	83 7d b0 00          	cmpl   $0x0,-0x50(%ebp)
  80019f:	79 14                	jns    8001b5 <_main+0x17d>
  8001a1:	83 ec 04             	sub    $0x4,%esp
  8001a4:	68 00 2c 80 00       	push   $0x802c00
  8001a9:	6a 26                	push   $0x26
  8001ab:	68 d5 2b 80 00       	push   $0x802bd5
  8001b0:	e8 17 0c 00 00       	call   800dcc <_panic>
	int handleMBforOdd = sys_ipc_create_mailbox(MBforOdd);
  8001b5:	83 ec 0c             	sub    $0xc,%esp
  8001b8:	8d 85 6c fe ff ff    	lea    -0x194(%ebp),%eax
  8001be:	50                   	push   %eax
  8001bf:	e8 c0 26 00 00       	call   802884 <sys_ipc_create_mailbox>
  8001c4:	83 c4 10             	add    $0x10,%esp
  8001c7:	89 45 ac             	mov    %eax,-0x54(%ebp)
	if (handleMBforOdd < 0) {panic("%~Failed to create MBforOdd\n"); }
  8001ca:	83 7d ac 00          	cmpl   $0x0,-0x54(%ebp)
  8001ce:	79 14                	jns    8001e4 <_main+0x1ac>
  8001d0:	83 ec 04             	sub    $0x4,%esp
  8001d3:	68 1e 2c 80 00       	push   $0x802c1e
  8001d8:	6a 28                	push   $0x28
  8001da:	68 d5 2b 80 00       	push   $0x802bd5
  8001df:	e8 e8 0b 00 00       	call   800dcc <_panic>

	//Load & Run Senders & Receivers
	cprintf_colored(TEXT_cyan, "%~\n2. Load & Run Senders & Receivers\n") ;
  8001e4:	83 ec 08             	sub    $0x8,%esp
  8001e7:	68 3c 2c 80 00       	push   $0x802c3c
  8001ec:	6a 03                	push   $0x3
  8001ee:	e8 d4 0e 00 00       	call   8010c7 <cprintf_colored>
  8001f3:	83 c4 10             	add    $0x10,%esp

	int32 envIdSenders[NUM_OF_SENDERS];
	for (int i = 0; i < NUM_OF_SENDERS; ++i)
  8001f6:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8001fd:	eb 79                	jmp    800278 <_main+0x240>
	{
		envIdSenders[i] = sys_create_env("ipc2_sender1", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size) ,(myEnv->percentage_of_WS_pages_to_be_removed));
  8001ff:	a1 20 40 80 00       	mov    0x804020,%eax
  800204:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  80020a:	a1 20 40 80 00       	mov    0x804020,%eax
  80020f:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  800215:	a1 20 40 80 00       	mov    0x804020,%eax
  80021a:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  800220:	51                   	push   %ecx
  800221:	52                   	push   %edx
  800222:	50                   	push   %eax
  800223:	68 62 2c 80 00       	push   $0x802c62
  800228:	e8 cb 1f 00 00       	call   8021f8 <sys_create_env>
  80022d:	83 c4 10             	add    $0x10,%esp
  800230:	89 c2                	mov    %eax,%edx
  800232:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800235:	89 94 85 44 fe ff ff 	mov    %edx,-0x1bc(%ebp,%eax,4)
		if (envIdSenders[i] == E_ENV_CREATION_ERROR)
  80023c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80023f:	8b 84 85 44 fe ff ff 	mov    -0x1bc(%ebp,%eax,4),%eax
  800246:	83 f8 ee             	cmp    $0xffffffee,%eax
  800249:	75 14                	jne    80025f <_main+0x227>
			panic("NO AVAILABLE ENVs...");
  80024b:	83 ec 04             	sub    $0x4,%esp
  80024e:	68 6f 2c 80 00       	push   $0x802c6f
  800253:	6a 32                	push   $0x32
  800255:	68 d5 2b 80 00       	push   $0x802bd5
  80025a:	e8 6d 0b 00 00       	call   800dcc <_panic>
		sys_run_env(envIdSenders[i]);
  80025f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800262:	8b 84 85 44 fe ff ff 	mov    -0x1bc(%ebp,%eax,4),%eax
  800269:	83 ec 0c             	sub    $0xc,%esp
  80026c:	50                   	push   %eax
  80026d:	e8 a4 1f 00 00       	call   802216 <sys_run_env>
  800272:	83 c4 10             	add    $0x10,%esp

	//Load & Run Senders & Receivers
	cprintf_colored(TEXT_cyan, "%~\n2. Load & Run Senders & Receivers\n") ;

	int32 envIdSenders[NUM_OF_SENDERS];
	for (int i = 0; i < NUM_OF_SENDERS; ++i)
  800275:	ff 45 e4             	incl   -0x1c(%ebp)
  800278:	83 7d e4 09          	cmpl   $0x9,-0x1c(%ebp)
  80027c:	7e 81                	jle    8001ff <_main+0x1c7>
		if (envIdSenders[i] == E_ENV_CREATION_ERROR)
			panic("NO AVAILABLE ENVs...");
		sys_run_env(envIdSenders[i]);
	}
	int32 envIdReceivers[NUM_OF_RECEIVERS];
	for (int i = 0; i < NUM_OF_RECEIVERS; ++i)
  80027e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800285:	eb 79                	jmp    800300 <_main+0x2c8>
	{
		envIdReceivers[i] = sys_create_env("ipc2_receiver1", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size) ,(myEnv->percentage_of_WS_pages_to_be_removed));
  800287:	a1 20 40 80 00       	mov    0x804020,%eax
  80028c:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  800292:	a1 20 40 80 00       	mov    0x804020,%eax
  800297:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  80029d:	a1 20 40 80 00       	mov    0x804020,%eax
  8002a2:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  8002a8:	51                   	push   %ecx
  8002a9:	52                   	push   %edx
  8002aa:	50                   	push   %eax
  8002ab:	68 84 2c 80 00       	push   $0x802c84
  8002b0:	e8 43 1f 00 00       	call   8021f8 <sys_create_env>
  8002b5:	83 c4 10             	add    $0x10,%esp
  8002b8:	89 c2                	mov    %eax,%edx
  8002ba:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8002bd:	89 94 85 f4 fd ff ff 	mov    %edx,-0x20c(%ebp,%eax,4)
		if (envIdReceivers[i] == E_ENV_CREATION_ERROR)
  8002c4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8002c7:	8b 84 85 f4 fd ff ff 	mov    -0x20c(%ebp,%eax,4),%eax
  8002ce:	83 f8 ee             	cmp    $0xffffffee,%eax
  8002d1:	75 14                	jne    8002e7 <_main+0x2af>
			panic("NO AVAILABLE ENVs...");
  8002d3:	83 ec 04             	sub    $0x4,%esp
  8002d6:	68 6f 2c 80 00       	push   $0x802c6f
  8002db:	6a 3a                	push   $0x3a
  8002dd:	68 d5 2b 80 00       	push   $0x802bd5
  8002e2:	e8 e5 0a 00 00       	call   800dcc <_panic>
		sys_run_env(envIdReceivers[i]);
  8002e7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8002ea:	8b 84 85 f4 fd ff ff 	mov    -0x20c(%ebp,%eax,4),%eax
  8002f1:	83 ec 0c             	sub    $0xc,%esp
  8002f4:	50                   	push   %eax
  8002f5:	e8 1c 1f 00 00       	call   802216 <sys_run_env>
  8002fa:	83 c4 10             	add    $0x10,%esp
		if (envIdSenders[i] == E_ENV_CREATION_ERROR)
			panic("NO AVAILABLE ENVs...");
		sys_run_env(envIdSenders[i]);
	}
	int32 envIdReceivers[NUM_OF_RECEIVERS];
	for (int i = 0; i < NUM_OF_RECEIVERS; ++i)
  8002fd:	ff 45 e0             	incl   -0x20(%ebp)
  800300:	83 7d e0 13          	cmpl   $0x13,-0x20(%ebp)
  800304:	7e 81                	jle    800287 <_main+0x24f>
			panic("NO AVAILABLE ENVs...");
		sys_run_env(envIdReceivers[i]);
	}

	//Wait until ALL senders & receivers connected to the mailboxes
	while (gettst() != NUM_OF_SENDERS + NUM_OF_RECEIVERS);
  800306:	90                   	nop
  800307:	e8 7c 20 00 00       	call   802388 <gettst>
  80030c:	83 f8 1e             	cmp    $0x1e,%eax
  80030f:	75 f6                	jne    800307 <_main+0x2cf>

	//Check the senders/receivers array inside the three mailboxes
	cprintf_colored(TEXT_cyan, "%~\n3. Check the senders/receivers array inside the three mailboxes\n") ;
  800311:	83 ec 08             	sub    $0x8,%esp
  800314:	68 94 2c 80 00       	push   $0x802c94
  800319:	6a 03                	push   $0x3
  80031b:	e8 a7 0d 00 00       	call   8010c7 <cprintf_colored>
  800320:	83 c4 10             	add    $0x10,%esp

	int found ;
	int expectedSenders[NUM_OF_SENDERS] ;
	for (int i = 0; i < NUM_OF_SENDERS; ++i)
  800323:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
  80032a:	eb 17                	jmp    800343 <_main+0x30b>
	{
		expectedSenders[i] = envIdSenders[i];
  80032c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80032f:	8b 94 85 44 fe ff ff 	mov    -0x1bc(%ebp,%eax,4),%edx
  800336:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800339:	89 94 85 c8 fd ff ff 	mov    %edx,-0x238(%ebp,%eax,4)
	//Check the senders/receivers array inside the three mailboxes
	cprintf_colored(TEXT_cyan, "%~\n3. Check the senders/receivers array inside the three mailboxes\n") ;

	int found ;
	int expectedSenders[NUM_OF_SENDERS] ;
	for (int i = 0; i < NUM_OF_SENDERS; ++i)
  800340:	ff 45 dc             	incl   -0x24(%ebp)
  800343:	83 7d dc 09          	cmpl   $0x9,-0x24(%ebp)
  800347:	7e e3                	jle    80032c <_main+0x2f4>
	{
		expectedSenders[i] = envIdSenders[i];
	}
	int expectedReceivers[NUM_OF_RECEIVERS] ;
	for (int i = 0; i < NUM_OF_RECEIVERS; ++i)
  800349:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  800350:	eb 17                	jmp    800369 <_main+0x331>
	{
		expectedReceivers[i] = envIdReceivers[i];
  800352:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800355:	8b 94 85 f4 fd ff ff 	mov    -0x20c(%ebp,%eax,4),%edx
  80035c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80035f:	89 94 85 78 fd ff ff 	mov    %edx,-0x288(%ebp,%eax,4)
	for (int i = 0; i < NUM_OF_SENDERS; ++i)
	{
		expectedSenders[i] = envIdSenders[i];
	}
	int expectedReceivers[NUM_OF_RECEIVERS] ;
	for (int i = 0; i < NUM_OF_RECEIVERS; ++i)
  800366:	ff 45 d8             	incl   -0x28(%ebp)
  800369:	83 7d d8 13          	cmpl   $0x13,-0x28(%ebp)
  80036d:	7e e3                	jle    800352 <_main+0x31a>
	{
		expectedReceivers[i] = envIdReceivers[i];
	}
	char cmd1[NAMELEN*2]  ;
	char finalCmd[NAMELEN*2]  ;
	char separator[2] = "@";
  80036f:	66 c7 85 76 fc ff ff 	movw   $0x40,-0x38a(%ebp)
  800376:	40 00 
	char checkMBCmd[100] = "__CheckMBConnections@";
  800378:	8d 85 12 fc ff ff    	lea    -0x3ee(%ebp),%eax
  80037e:	bb 36 2f 80 00       	mov    $0x802f36,%ebx
  800383:	ba 16 00 00 00       	mov    $0x16,%edx
  800388:	89 c7                	mov    %eax,%edi
  80038a:	89 de                	mov    %ebx,%esi
  80038c:	89 d1                	mov    %edx,%ecx
  80038e:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800390:	8d 95 28 fc ff ff    	lea    -0x3d8(%ebp),%edx
  800396:	b9 4e 00 00 00       	mov    $0x4e,%ecx
  80039b:	b0 00                	mov    $0x0,%al
  80039d:	89 d7                	mov    %edx,%edi
  80039f:	f3 aa                	rep stos %al,%es:(%edi)
	char token[20] ;
	ltostr(NUM_OF_SENDERS, token); strcconcat(checkMBCmd, token, cmd1); strcconcat(cmd1, separator, cmd1);
  8003a1:	83 ec 08             	sub    $0x8,%esp
  8003a4:	8d 85 fe fb ff ff    	lea    -0x402(%ebp),%eax
  8003aa:	50                   	push   %eax
  8003ab:	6a 0a                	push   $0xa
  8003ad:	e8 16 19 00 00       	call   801cc8 <ltostr>
  8003b2:	83 c4 10             	add    $0x10,%esp
  8003b5:	83 ec 04             	sub    $0x4,%esp
  8003b8:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  8003be:	50                   	push   %eax
  8003bf:	8d 85 fe fb ff ff    	lea    -0x402(%ebp),%eax
  8003c5:	50                   	push   %eax
  8003c6:	8d 85 12 fc ff ff    	lea    -0x3ee(%ebp),%eax
  8003cc:	50                   	push   %eax
  8003cd:	e8 cf 19 00 00       	call   801da1 <strcconcat>
  8003d2:	83 c4 10             	add    $0x10,%esp
  8003d5:	83 ec 04             	sub    $0x4,%esp
  8003d8:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  8003de:	50                   	push   %eax
  8003df:	8d 85 76 fc ff ff    	lea    -0x38a(%ebp),%eax
  8003e5:	50                   	push   %eax
  8003e6:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  8003ec:	50                   	push   %eax
  8003ed:	e8 af 19 00 00       	call   801da1 <strcconcat>
  8003f2:	83 c4 10             	add    $0x10,%esp
	ltostr(NUM_OF_RECEIVERS, token); strcconcat(cmd1, token, cmd1); strcconcat(cmd1, separator, cmd1);
  8003f5:	83 ec 08             	sub    $0x8,%esp
  8003f8:	8d 85 fe fb ff ff    	lea    -0x402(%ebp),%eax
  8003fe:	50                   	push   %eax
  8003ff:	6a 14                	push   $0x14
  800401:	e8 c2 18 00 00       	call   801cc8 <ltostr>
  800406:	83 c4 10             	add    $0x10,%esp
  800409:	83 ec 04             	sub    $0x4,%esp
  80040c:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  800412:	50                   	push   %eax
  800413:	8d 85 fe fb ff ff    	lea    -0x402(%ebp),%eax
  800419:	50                   	push   %eax
  80041a:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  800420:	50                   	push   %eax
  800421:	e8 7b 19 00 00       	call   801da1 <strcconcat>
  800426:	83 c4 10             	add    $0x10,%esp
  800429:	83 ec 04             	sub    $0x4,%esp
  80042c:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  800432:	50                   	push   %eax
  800433:	8d 85 76 fc ff ff    	lea    -0x38a(%ebp),%eax
  800439:	50                   	push   %eax
  80043a:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  800440:	50                   	push   %eax
  800441:	e8 5b 19 00 00       	call   801da1 <strcconcat>
  800446:	83 c4 10             	add    $0x10,%esp
	ltostr((uint32)&expectedSenders, token); strcconcat(cmd1, token, cmd1); strcconcat(cmd1, separator, cmd1);
  800449:	8d 85 c8 fd ff ff    	lea    -0x238(%ebp),%eax
  80044f:	83 ec 08             	sub    $0x8,%esp
  800452:	8d 95 fe fb ff ff    	lea    -0x402(%ebp),%edx
  800458:	52                   	push   %edx
  800459:	50                   	push   %eax
  80045a:	e8 69 18 00 00       	call   801cc8 <ltostr>
  80045f:	83 c4 10             	add    $0x10,%esp
  800462:	83 ec 04             	sub    $0x4,%esp
  800465:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  80046b:	50                   	push   %eax
  80046c:	8d 85 fe fb ff ff    	lea    -0x402(%ebp),%eax
  800472:	50                   	push   %eax
  800473:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  800479:	50                   	push   %eax
  80047a:	e8 22 19 00 00       	call   801da1 <strcconcat>
  80047f:	83 c4 10             	add    $0x10,%esp
  800482:	83 ec 04             	sub    $0x4,%esp
  800485:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  80048b:	50                   	push   %eax
  80048c:	8d 85 76 fc ff ff    	lea    -0x38a(%ebp),%eax
  800492:	50                   	push   %eax
  800493:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  800499:	50                   	push   %eax
  80049a:	e8 02 19 00 00       	call   801da1 <strcconcat>
  80049f:	83 c4 10             	add    $0x10,%esp
	ltostr((uint32)&expectedReceivers, token); strcconcat(cmd1, token, cmd1); strcconcat(cmd1, separator, cmd1);
  8004a2:	8d 85 78 fd ff ff    	lea    -0x288(%ebp),%eax
  8004a8:	83 ec 08             	sub    $0x8,%esp
  8004ab:	8d 95 fe fb ff ff    	lea    -0x402(%ebp),%edx
  8004b1:	52                   	push   %edx
  8004b2:	50                   	push   %eax
  8004b3:	e8 10 18 00 00       	call   801cc8 <ltostr>
  8004b8:	83 c4 10             	add    $0x10,%esp
  8004bb:	83 ec 04             	sub    $0x4,%esp
  8004be:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  8004c4:	50                   	push   %eax
  8004c5:	8d 85 fe fb ff ff    	lea    -0x402(%ebp),%eax
  8004cb:	50                   	push   %eax
  8004cc:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  8004d2:	50                   	push   %eax
  8004d3:	e8 c9 18 00 00       	call   801da1 <strcconcat>
  8004d8:	83 c4 10             	add    $0x10,%esp
  8004db:	83 ec 04             	sub    $0x4,%esp
  8004de:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  8004e4:	50                   	push   %eax
  8004e5:	8d 85 76 fc ff ff    	lea    -0x38a(%ebp),%eax
  8004eb:	50                   	push   %eax
  8004ec:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  8004f2:	50                   	push   %eax
  8004f3:	e8 a9 18 00 00       	call   801da1 <strcconcat>
  8004f8:	83 c4 10             	add    $0x10,%esp
	{
		strcconcat(cmd1, MBforAll, finalCmd);
  8004fb:	83 ec 04             	sub    $0x4,%esp
  8004fe:	8d 85 78 fc ff ff    	lea    -0x388(%ebp),%eax
  800504:	50                   	push   %eax
  800505:	8d 85 ec fe ff ff    	lea    -0x114(%ebp),%eax
  80050b:	50                   	push   %eax
  80050c:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  800512:	50                   	push   %eax
  800513:	e8 89 18 00 00       	call   801da1 <strcconcat>
  800518:	83 c4 10             	add    $0x10,%esp
		//atomic_cprintf("%~Ref Command = %s\n", finalCmd);
		sys_utilities(finalCmd, (uint32)&found);
  80051b:	8d 85 f0 fd ff ff    	lea    -0x210(%ebp),%eax
  800521:	83 ec 08             	sub    $0x8,%esp
  800524:	50                   	push   %eax
  800525:	8d 85 78 fc ff ff    	lea    -0x388(%ebp),%eax
  80052b:	50                   	push   %eax
  80052c:	e8 35 1f 00 00       	call   802466 <sys_utilities>
  800531:	83 c4 10             	add    $0x10,%esp
		if (found != 1) panic("Connection failed! senders/receivers array of %s MB is not set correctly", MBforAll);
  800534:	8b 85 f0 fd ff ff    	mov    -0x210(%ebp),%eax
  80053a:	83 f8 01             	cmp    $0x1,%eax
  80053d:	74 18                	je     800557 <_main+0x51f>
  80053f:	8d 85 ec fe ff ff    	lea    -0x114(%ebp),%eax
  800545:	50                   	push   %eax
  800546:	68 d8 2c 80 00       	push   $0x802cd8
  80054b:	6a 5c                	push   $0x5c
  80054d:	68 d5 2b 80 00       	push   $0x802bd5
  800552:	e8 75 08 00 00       	call   800dcc <_panic>
	}
	{
		strcconcat(cmd1, MBforEven, finalCmd);
  800557:	83 ec 04             	sub    $0x4,%esp
  80055a:	8d 85 78 fc ff ff    	lea    -0x388(%ebp),%eax
  800560:	50                   	push   %eax
  800561:	8d 85 ac fe ff ff    	lea    -0x154(%ebp),%eax
  800567:	50                   	push   %eax
  800568:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  80056e:	50                   	push   %eax
  80056f:	e8 2d 18 00 00       	call   801da1 <strcconcat>
  800574:	83 c4 10             	add    $0x10,%esp
		sys_utilities(finalCmd, (uint32)&found);
  800577:	8d 85 f0 fd ff ff    	lea    -0x210(%ebp),%eax
  80057d:	83 ec 08             	sub    $0x8,%esp
  800580:	50                   	push   %eax
  800581:	8d 85 78 fc ff ff    	lea    -0x388(%ebp),%eax
  800587:	50                   	push   %eax
  800588:	e8 d9 1e 00 00       	call   802466 <sys_utilities>
  80058d:	83 c4 10             	add    $0x10,%esp
		if (found != 1) panic("Connection failed! senders/receivers array of %s MB is not set correctly", MBforEven);
  800590:	8b 85 f0 fd ff ff    	mov    -0x210(%ebp),%eax
  800596:	83 f8 01             	cmp    $0x1,%eax
  800599:	74 18                	je     8005b3 <_main+0x57b>
  80059b:	8d 85 ac fe ff ff    	lea    -0x154(%ebp),%eax
  8005a1:	50                   	push   %eax
  8005a2:	68 d8 2c 80 00       	push   $0x802cd8
  8005a7:	6a 61                	push   $0x61
  8005a9:	68 d5 2b 80 00       	push   $0x802bd5
  8005ae:	e8 19 08 00 00       	call   800dcc <_panic>
	}
	{
		strcconcat(cmd1, MBforOdd, finalCmd);
  8005b3:	83 ec 04             	sub    $0x4,%esp
  8005b6:	8d 85 78 fc ff ff    	lea    -0x388(%ebp),%eax
  8005bc:	50                   	push   %eax
  8005bd:	8d 85 6c fe ff ff    	lea    -0x194(%ebp),%eax
  8005c3:	50                   	push   %eax
  8005c4:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  8005ca:	50                   	push   %eax
  8005cb:	e8 d1 17 00 00       	call   801da1 <strcconcat>
  8005d0:	83 c4 10             	add    $0x10,%esp
		sys_utilities(finalCmd, (uint32)&found);
  8005d3:	8d 85 f0 fd ff ff    	lea    -0x210(%ebp),%eax
  8005d9:	83 ec 08             	sub    $0x8,%esp
  8005dc:	50                   	push   %eax
  8005dd:	8d 85 78 fc ff ff    	lea    -0x388(%ebp),%eax
  8005e3:	50                   	push   %eax
  8005e4:	e8 7d 1e 00 00       	call   802466 <sys_utilities>
  8005e9:	83 c4 10             	add    $0x10,%esp
		if (found != 1) panic("Connection failed! senders/receivers array of %s MB is not set correctly", MBforOdd);
  8005ec:	8b 85 f0 fd ff ff    	mov    -0x210(%ebp),%eax
  8005f2:	83 f8 01             	cmp    $0x1,%eax
  8005f5:	74 18                	je     80060f <_main+0x5d7>
  8005f7:	8d 85 6c fe ff ff    	lea    -0x194(%ebp),%eax
  8005fd:	50                   	push   %eax
  8005fe:	68 d8 2c 80 00       	push   $0x802cd8
  800603:	6a 66                	push   $0x66
  800605:	68 d5 2b 80 00       	push   $0x802bd5
  80060a:	e8 bd 07 00 00       	call   800dcc <_panic>
	}

	//Acknowledge the Senders & Receivers to continue their work
	cprintf_colored(TEXT_cyan, "%~\n4. Acknowledge the Senders & Receivers to continue their work\n") ;
  80060f:	83 ec 08             	sub    $0x8,%esp
  800612:	68 24 2d 80 00       	push   $0x802d24
  800617:	6a 03                	push   $0x3
  800619:	e8 a9 0a 00 00       	call   8010c7 <cprintf_colored>
  80061e:	83 c4 10             	add    $0x10,%esp
	{
		rsttst();
  800621:	e8 e8 1c 00 00       	call   80230e <rsttst>
		cprintf_colored(TEXT_cyan, "%~\n5. Acknowledge the Senders to continue their work\n") ;
  800626:	83 ec 08             	sub    $0x8,%esp
  800629:	68 68 2d 80 00       	push   $0x802d68
  80062e:	6a 03                	push   $0x3
  800630:	e8 92 0a 00 00       	call   8010c7 <cprintf_colored>
  800635:	83 c4 10             	add    $0x10,%esp
		char ackCmd[NAMELEN] = "__StopOtherProcesses__";
  800638:	8d 85 cc fa ff ff    	lea    -0x534(%ebp),%eax
  80063e:	bb 9a 2f 80 00       	mov    $0x802f9a,%ebx
  800643:	ba 17 00 00 00       	mov    $0x17,%edx
  800648:	89 c7                	mov    %eax,%edi
  80064a:	89 de                	mov    %ebx,%esi
  80064c:	89 d1                	mov    %edx,%ecx
  80064e:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800650:	8d 95 e3 fa ff ff    	lea    -0x51d(%ebp),%edx
  800656:	b9 29 00 00 00       	mov    $0x29,%ecx
  80065b:	b0 00                	mov    $0x0,%al
  80065d:	89 d7                	mov    %edx,%edi
  80065f:	f3 aa                	rep stos %al,%es:(%edi)
		sys_utilities(ackCmd, 0);
  800661:	83 ec 08             	sub    $0x8,%esp
  800664:	6a 00                	push   $0x0
  800666:	8d 85 cc fa ff ff    	lea    -0x534(%ebp),%eax
  80066c:	50                   	push   %eax
  80066d:	e8 f4 1d 00 00       	call   802466 <sys_utilities>
  800672:	83 c4 10             	add    $0x10,%esp
		//		ipc_broadcast(handleMBforAck, &msg);
		//	}
	}

	//Wait until ALL senders & receivers disconnected from the even/odd mailboxes
	while (gettst() != NUM_OF_SENDERS + NUM_OF_RECEIVERS);
  800675:	90                   	nop
  800676:	e8 0d 1d 00 00       	call   802388 <gettst>
  80067b:	83 f8 1e             	cmp    $0x1e,%eax
  80067e:	75 f6                	jne    800676 <_main+0x63e>

	//Check the senders/receivers array inside the three mailboxes
	cprintf_colored(TEXT_cyan, "%~\n6. Check the senders/receivers array inside the three mailboxes\n") ;
  800680:	83 ec 08             	sub    $0x8,%esp
  800683:	68 a0 2d 80 00       	push   $0x802da0
  800688:	6a 03                	push   $0x3
  80068a:	e8 38 0a 00 00       	call   8010c7 <cprintf_colored>
  80068f:	83 c4 10             	add    $0x10,%esp
	{
		strcconcat(cmd1, MBforAll, finalCmd);
  800692:	83 ec 04             	sub    $0x4,%esp
  800695:	8d 85 78 fc ff ff    	lea    -0x388(%ebp),%eax
  80069b:	50                   	push   %eax
  80069c:	8d 85 ec fe ff ff    	lea    -0x114(%ebp),%eax
  8006a2:	50                   	push   %eax
  8006a3:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  8006a9:	50                   	push   %eax
  8006aa:	e8 f2 16 00 00       	call   801da1 <strcconcat>
  8006af:	83 c4 10             	add    $0x10,%esp
		sys_utilities(finalCmd, (uint32)&found);
  8006b2:	8d 85 f0 fd ff ff    	lea    -0x210(%ebp),%eax
  8006b8:	83 ec 08             	sub    $0x8,%esp
  8006bb:	50                   	push   %eax
  8006bc:	8d 85 78 fc ff ff    	lea    -0x388(%ebp),%eax
  8006c2:	50                   	push   %eax
  8006c3:	e8 9e 1d 00 00       	call   802466 <sys_utilities>
  8006c8:	83 c4 10             	add    $0x10,%esp
		if (found != 1) panic("Connection failed! senders/receivers array of %s MB is not set correctly", MBforAll);
  8006cb:	8b 85 f0 fd ff ff    	mov    -0x210(%ebp),%eax
  8006d1:	83 f8 01             	cmp    $0x1,%eax
  8006d4:	74 1b                	je     8006f1 <_main+0x6b9>
  8006d6:	8d 85 ec fe ff ff    	lea    -0x114(%ebp),%eax
  8006dc:	50                   	push   %eax
  8006dd:	68 d8 2c 80 00       	push   $0x802cd8
  8006e2:	68 81 00 00 00       	push   $0x81
  8006e7:	68 d5 2b 80 00       	push   $0x802bd5
  8006ec:	e8 db 06 00 00       	call   800dcc <_panic>
	}
	int expectedEvenSenders[NUM_OF_SENDERS] ; int numOfEvenSenders = 0;
  8006f1:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%ebp)
	int expectedOddSenders[NUM_OF_SENDERS] ; int numOfOddSenders = 0;
  8006f8:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
	int expectedEvenReceivers[NUM_OF_RECEIVERS] ; int numOfEvenReceivers = 0;
  8006ff:	c7 45 cc 00 00 00 00 	movl   $0x0,-0x34(%ebp)
	int expectedOddReceivers[NUM_OF_RECEIVERS] ; int numOfOddReceivers = 0;
  800706:	c7 45 c8 00 00 00 00 	movl   $0x0,-0x38(%ebp)
	for (int i = 0; i < NUM_OF_SENDERS; ++i)
  80070d:	c7 45 c4 00 00 00 00 	movl   $0x0,-0x3c(%ebp)
  800714:	eb 4a                	jmp    800760 <_main+0x728>
	{
		if (envIdSenders[i] % 2 == 0)
  800716:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  800719:	8b 84 85 44 fe ff ff 	mov    -0x1bc(%ebp,%eax,4),%eax
  800720:	83 e0 01             	and    $0x1,%eax
  800723:	85 c0                	test   %eax,%eax
  800725:	75 1c                	jne    800743 <_main+0x70b>
			expectedEvenSenders[numOfEvenSenders++] = envIdSenders[i];
  800727:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80072a:	8d 50 01             	lea    0x1(%eax),%edx
  80072d:	89 55 d4             	mov    %edx,-0x2c(%ebp)
  800730:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  800733:	8b 94 95 44 fe ff ff 	mov    -0x1bc(%ebp,%edx,4),%edx
  80073a:	89 94 85 d4 fb ff ff 	mov    %edx,-0x42c(%ebp,%eax,4)
  800741:	eb 1a                	jmp    80075d <_main+0x725>
		else
			expectedOddSenders[numOfOddSenders++] = envIdSenders[i];
  800743:	8b 45 d0             	mov    -0x30(%ebp),%eax
  800746:	8d 50 01             	lea    0x1(%eax),%edx
  800749:	89 55 d0             	mov    %edx,-0x30(%ebp)
  80074c:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80074f:	8b 94 95 44 fe ff ff 	mov    -0x1bc(%ebp,%edx,4),%edx
  800756:	89 94 85 ac fb ff ff 	mov    %edx,-0x454(%ebp,%eax,4)
	}
	int expectedEvenSenders[NUM_OF_SENDERS] ; int numOfEvenSenders = 0;
	int expectedOddSenders[NUM_OF_SENDERS] ; int numOfOddSenders = 0;
	int expectedEvenReceivers[NUM_OF_RECEIVERS] ; int numOfEvenReceivers = 0;
	int expectedOddReceivers[NUM_OF_RECEIVERS] ; int numOfOddReceivers = 0;
	for (int i = 0; i < NUM_OF_SENDERS; ++i)
  80075d:	ff 45 c4             	incl   -0x3c(%ebp)
  800760:	83 7d c4 09          	cmpl   $0x9,-0x3c(%ebp)
  800764:	7e b0                	jle    800716 <_main+0x6de>
		if (envIdSenders[i] % 2 == 0)
			expectedEvenSenders[numOfEvenSenders++] = envIdSenders[i];
		else
			expectedOddSenders[numOfOddSenders++] = envIdSenders[i];
	}
	for (int i = 0; i < NUM_OF_RECEIVERS; ++i)
  800766:	c7 45 c0 00 00 00 00 	movl   $0x0,-0x40(%ebp)
  80076d:	eb 4a                	jmp    8007b9 <_main+0x781>
	{
		if (envIdReceivers[i] % 2 == 0)
  80076f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  800772:	8b 84 85 f4 fd ff ff 	mov    -0x20c(%ebp,%eax,4),%eax
  800779:	83 e0 01             	and    $0x1,%eax
  80077c:	85 c0                	test   %eax,%eax
  80077e:	75 1c                	jne    80079c <_main+0x764>
			expectedEvenReceivers[numOfEvenReceivers++] = envIdReceivers[i];
  800780:	8b 45 cc             	mov    -0x34(%ebp),%eax
  800783:	8d 50 01             	lea    0x1(%eax),%edx
  800786:	89 55 cc             	mov    %edx,-0x34(%ebp)
  800789:	8b 55 c0             	mov    -0x40(%ebp),%edx
  80078c:	8b 94 95 f4 fd ff ff 	mov    -0x20c(%ebp,%edx,4),%edx
  800793:	89 94 85 5c fb ff ff 	mov    %edx,-0x4a4(%ebp,%eax,4)
  80079a:	eb 1a                	jmp    8007b6 <_main+0x77e>
		else
			expectedOddReceivers[numOfOddReceivers++] = envIdReceivers[i];
  80079c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80079f:	8d 50 01             	lea    0x1(%eax),%edx
  8007a2:	89 55 c8             	mov    %edx,-0x38(%ebp)
  8007a5:	8b 55 c0             	mov    -0x40(%ebp),%edx
  8007a8:	8b 94 95 f4 fd ff ff 	mov    -0x20c(%ebp,%edx,4),%edx
  8007af:	89 94 85 0c fb ff ff 	mov    %edx,-0x4f4(%ebp,%eax,4)
		if (envIdSenders[i] % 2 == 0)
			expectedEvenSenders[numOfEvenSenders++] = envIdSenders[i];
		else
			expectedOddSenders[numOfOddSenders++] = envIdSenders[i];
	}
	for (int i = 0; i < NUM_OF_RECEIVERS; ++i)
  8007b6:	ff 45 c0             	incl   -0x40(%ebp)
  8007b9:	83 7d c0 13          	cmpl   $0x13,-0x40(%ebp)
  8007bd:	7e b0                	jle    80076f <_main+0x737>
		if (envIdReceivers[i] % 2 == 0)
			expectedEvenReceivers[numOfEvenReceivers++] = envIdReceivers[i];
		else
			expectedOddReceivers[numOfOddReceivers++] = envIdReceivers[i];
	}
	ltostr(numOfEvenSenders, token); strcconcat(checkMBCmd, token, cmd1); strcconcat(cmd1, separator, cmd1);
  8007bf:	83 ec 08             	sub    $0x8,%esp
  8007c2:	8d 85 fe fb ff ff    	lea    -0x402(%ebp),%eax
  8007c8:	50                   	push   %eax
  8007c9:	ff 75 d4             	pushl  -0x2c(%ebp)
  8007cc:	e8 f7 14 00 00       	call   801cc8 <ltostr>
  8007d1:	83 c4 10             	add    $0x10,%esp
  8007d4:	83 ec 04             	sub    $0x4,%esp
  8007d7:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  8007dd:	50                   	push   %eax
  8007de:	8d 85 fe fb ff ff    	lea    -0x402(%ebp),%eax
  8007e4:	50                   	push   %eax
  8007e5:	8d 85 12 fc ff ff    	lea    -0x3ee(%ebp),%eax
  8007eb:	50                   	push   %eax
  8007ec:	e8 b0 15 00 00       	call   801da1 <strcconcat>
  8007f1:	83 c4 10             	add    $0x10,%esp
  8007f4:	83 ec 04             	sub    $0x4,%esp
  8007f7:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  8007fd:	50                   	push   %eax
  8007fe:	8d 85 76 fc ff ff    	lea    -0x38a(%ebp),%eax
  800804:	50                   	push   %eax
  800805:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  80080b:	50                   	push   %eax
  80080c:	e8 90 15 00 00       	call   801da1 <strcconcat>
  800811:	83 c4 10             	add    $0x10,%esp
	ltostr(numOfEvenReceivers, token); strcconcat(cmd1, token, cmd1); strcconcat(cmd1, separator, cmd1);
  800814:	83 ec 08             	sub    $0x8,%esp
  800817:	8d 85 fe fb ff ff    	lea    -0x402(%ebp),%eax
  80081d:	50                   	push   %eax
  80081e:	ff 75 cc             	pushl  -0x34(%ebp)
  800821:	e8 a2 14 00 00       	call   801cc8 <ltostr>
  800826:	83 c4 10             	add    $0x10,%esp
  800829:	83 ec 04             	sub    $0x4,%esp
  80082c:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  800832:	50                   	push   %eax
  800833:	8d 85 fe fb ff ff    	lea    -0x402(%ebp),%eax
  800839:	50                   	push   %eax
  80083a:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  800840:	50                   	push   %eax
  800841:	e8 5b 15 00 00       	call   801da1 <strcconcat>
  800846:	83 c4 10             	add    $0x10,%esp
  800849:	83 ec 04             	sub    $0x4,%esp
  80084c:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  800852:	50                   	push   %eax
  800853:	8d 85 76 fc ff ff    	lea    -0x38a(%ebp),%eax
  800859:	50                   	push   %eax
  80085a:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  800860:	50                   	push   %eax
  800861:	e8 3b 15 00 00       	call   801da1 <strcconcat>
  800866:	83 c4 10             	add    $0x10,%esp
	ltostr((uint32)&expectedEvenSenders, token); strcconcat(cmd1, token, cmd1); strcconcat(cmd1, separator, cmd1);
  800869:	8d 85 d4 fb ff ff    	lea    -0x42c(%ebp),%eax
  80086f:	83 ec 08             	sub    $0x8,%esp
  800872:	8d 95 fe fb ff ff    	lea    -0x402(%ebp),%edx
  800878:	52                   	push   %edx
  800879:	50                   	push   %eax
  80087a:	e8 49 14 00 00       	call   801cc8 <ltostr>
  80087f:	83 c4 10             	add    $0x10,%esp
  800882:	83 ec 04             	sub    $0x4,%esp
  800885:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  80088b:	50                   	push   %eax
  80088c:	8d 85 fe fb ff ff    	lea    -0x402(%ebp),%eax
  800892:	50                   	push   %eax
  800893:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  800899:	50                   	push   %eax
  80089a:	e8 02 15 00 00       	call   801da1 <strcconcat>
  80089f:	83 c4 10             	add    $0x10,%esp
  8008a2:	83 ec 04             	sub    $0x4,%esp
  8008a5:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  8008ab:	50                   	push   %eax
  8008ac:	8d 85 76 fc ff ff    	lea    -0x38a(%ebp),%eax
  8008b2:	50                   	push   %eax
  8008b3:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  8008b9:	50                   	push   %eax
  8008ba:	e8 e2 14 00 00       	call   801da1 <strcconcat>
  8008bf:	83 c4 10             	add    $0x10,%esp
	ltostr((uint32)&expectedEvenReceivers, token); strcconcat(cmd1, token, cmd1); strcconcat(cmd1, separator, cmd1);
  8008c2:	8d 85 5c fb ff ff    	lea    -0x4a4(%ebp),%eax
  8008c8:	83 ec 08             	sub    $0x8,%esp
  8008cb:	8d 95 fe fb ff ff    	lea    -0x402(%ebp),%edx
  8008d1:	52                   	push   %edx
  8008d2:	50                   	push   %eax
  8008d3:	e8 f0 13 00 00       	call   801cc8 <ltostr>
  8008d8:	83 c4 10             	add    $0x10,%esp
  8008db:	83 ec 04             	sub    $0x4,%esp
  8008de:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  8008e4:	50                   	push   %eax
  8008e5:	8d 85 fe fb ff ff    	lea    -0x402(%ebp),%eax
  8008eb:	50                   	push   %eax
  8008ec:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  8008f2:	50                   	push   %eax
  8008f3:	e8 a9 14 00 00       	call   801da1 <strcconcat>
  8008f8:	83 c4 10             	add    $0x10,%esp
  8008fb:	83 ec 04             	sub    $0x4,%esp
  8008fe:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  800904:	50                   	push   %eax
  800905:	8d 85 76 fc ff ff    	lea    -0x38a(%ebp),%eax
  80090b:	50                   	push   %eax
  80090c:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  800912:	50                   	push   %eax
  800913:	e8 89 14 00 00       	call   801da1 <strcconcat>
  800918:	83 c4 10             	add    $0x10,%esp
	{
		strcconcat(cmd1, MBforEven, finalCmd);
  80091b:	83 ec 04             	sub    $0x4,%esp
  80091e:	8d 85 78 fc ff ff    	lea    -0x388(%ebp),%eax
  800924:	50                   	push   %eax
  800925:	8d 85 ac fe ff ff    	lea    -0x154(%ebp),%eax
  80092b:	50                   	push   %eax
  80092c:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  800932:	50                   	push   %eax
  800933:	e8 69 14 00 00       	call   801da1 <strcconcat>
  800938:	83 c4 10             	add    $0x10,%esp
		sys_utilities(finalCmd, (uint32)&found);
  80093b:	8d 85 f0 fd ff ff    	lea    -0x210(%ebp),%eax
  800941:	83 ec 08             	sub    $0x8,%esp
  800944:	50                   	push   %eax
  800945:	8d 85 78 fc ff ff    	lea    -0x388(%ebp),%eax
  80094b:	50                   	push   %eax
  80094c:	e8 15 1b 00 00       	call   802466 <sys_utilities>
  800951:	83 c4 10             	add    $0x10,%esp
		if (found != 1) panic("Connection failed! senders/receivers array of %s MB is not set correctly", MBforEven);
  800954:	8b 85 f0 fd ff ff    	mov    -0x210(%ebp),%eax
  80095a:	83 f8 01             	cmp    $0x1,%eax
  80095d:	74 1b                	je     80097a <_main+0x942>
  80095f:	8d 85 ac fe ff ff    	lea    -0x154(%ebp),%eax
  800965:	50                   	push   %eax
  800966:	68 d8 2c 80 00       	push   $0x802cd8
  80096b:	68 9c 00 00 00       	push   $0x9c
  800970:	68 d5 2b 80 00       	push   $0x802bd5
  800975:	e8 52 04 00 00       	call   800dcc <_panic>
	}
	ltostr(numOfOddSenders, token); strcconcat(checkMBCmd, token, cmd1); strcconcat(cmd1, separator, cmd1);
  80097a:	83 ec 08             	sub    $0x8,%esp
  80097d:	8d 85 fe fb ff ff    	lea    -0x402(%ebp),%eax
  800983:	50                   	push   %eax
  800984:	ff 75 d0             	pushl  -0x30(%ebp)
  800987:	e8 3c 13 00 00       	call   801cc8 <ltostr>
  80098c:	83 c4 10             	add    $0x10,%esp
  80098f:	83 ec 04             	sub    $0x4,%esp
  800992:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  800998:	50                   	push   %eax
  800999:	8d 85 fe fb ff ff    	lea    -0x402(%ebp),%eax
  80099f:	50                   	push   %eax
  8009a0:	8d 85 12 fc ff ff    	lea    -0x3ee(%ebp),%eax
  8009a6:	50                   	push   %eax
  8009a7:	e8 f5 13 00 00       	call   801da1 <strcconcat>
  8009ac:	83 c4 10             	add    $0x10,%esp
  8009af:	83 ec 04             	sub    $0x4,%esp
  8009b2:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  8009b8:	50                   	push   %eax
  8009b9:	8d 85 76 fc ff ff    	lea    -0x38a(%ebp),%eax
  8009bf:	50                   	push   %eax
  8009c0:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  8009c6:	50                   	push   %eax
  8009c7:	e8 d5 13 00 00       	call   801da1 <strcconcat>
  8009cc:	83 c4 10             	add    $0x10,%esp
	ltostr(numOfOddReceivers, token); strcconcat(cmd1, token, cmd1); strcconcat(cmd1, separator, cmd1);
  8009cf:	83 ec 08             	sub    $0x8,%esp
  8009d2:	8d 85 fe fb ff ff    	lea    -0x402(%ebp),%eax
  8009d8:	50                   	push   %eax
  8009d9:	ff 75 c8             	pushl  -0x38(%ebp)
  8009dc:	e8 e7 12 00 00       	call   801cc8 <ltostr>
  8009e1:	83 c4 10             	add    $0x10,%esp
  8009e4:	83 ec 04             	sub    $0x4,%esp
  8009e7:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  8009ed:	50                   	push   %eax
  8009ee:	8d 85 fe fb ff ff    	lea    -0x402(%ebp),%eax
  8009f4:	50                   	push   %eax
  8009f5:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  8009fb:	50                   	push   %eax
  8009fc:	e8 a0 13 00 00       	call   801da1 <strcconcat>
  800a01:	83 c4 10             	add    $0x10,%esp
  800a04:	83 ec 04             	sub    $0x4,%esp
  800a07:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  800a0d:	50                   	push   %eax
  800a0e:	8d 85 76 fc ff ff    	lea    -0x38a(%ebp),%eax
  800a14:	50                   	push   %eax
  800a15:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  800a1b:	50                   	push   %eax
  800a1c:	e8 80 13 00 00       	call   801da1 <strcconcat>
  800a21:	83 c4 10             	add    $0x10,%esp
	ltostr((uint32)&expectedOddSenders, token); strcconcat(cmd1, token, cmd1); strcconcat(cmd1, separator, cmd1);
  800a24:	8d 85 ac fb ff ff    	lea    -0x454(%ebp),%eax
  800a2a:	83 ec 08             	sub    $0x8,%esp
  800a2d:	8d 95 fe fb ff ff    	lea    -0x402(%ebp),%edx
  800a33:	52                   	push   %edx
  800a34:	50                   	push   %eax
  800a35:	e8 8e 12 00 00       	call   801cc8 <ltostr>
  800a3a:	83 c4 10             	add    $0x10,%esp
  800a3d:	83 ec 04             	sub    $0x4,%esp
  800a40:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  800a46:	50                   	push   %eax
  800a47:	8d 85 fe fb ff ff    	lea    -0x402(%ebp),%eax
  800a4d:	50                   	push   %eax
  800a4e:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  800a54:	50                   	push   %eax
  800a55:	e8 47 13 00 00       	call   801da1 <strcconcat>
  800a5a:	83 c4 10             	add    $0x10,%esp
  800a5d:	83 ec 04             	sub    $0x4,%esp
  800a60:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  800a66:	50                   	push   %eax
  800a67:	8d 85 76 fc ff ff    	lea    -0x38a(%ebp),%eax
  800a6d:	50                   	push   %eax
  800a6e:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  800a74:	50                   	push   %eax
  800a75:	e8 27 13 00 00       	call   801da1 <strcconcat>
  800a7a:	83 c4 10             	add    $0x10,%esp
	ltostr((uint32)&expectedOddReceivers, token); strcconcat(cmd1, token, cmd1); strcconcat(cmd1, separator, cmd1);
  800a7d:	8d 85 0c fb ff ff    	lea    -0x4f4(%ebp),%eax
  800a83:	83 ec 08             	sub    $0x8,%esp
  800a86:	8d 95 fe fb ff ff    	lea    -0x402(%ebp),%edx
  800a8c:	52                   	push   %edx
  800a8d:	50                   	push   %eax
  800a8e:	e8 35 12 00 00       	call   801cc8 <ltostr>
  800a93:	83 c4 10             	add    $0x10,%esp
  800a96:	83 ec 04             	sub    $0x4,%esp
  800a99:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  800a9f:	50                   	push   %eax
  800aa0:	8d 85 fe fb ff ff    	lea    -0x402(%ebp),%eax
  800aa6:	50                   	push   %eax
  800aa7:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  800aad:	50                   	push   %eax
  800aae:	e8 ee 12 00 00       	call   801da1 <strcconcat>
  800ab3:	83 c4 10             	add    $0x10,%esp
  800ab6:	83 ec 04             	sub    $0x4,%esp
  800ab9:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  800abf:	50                   	push   %eax
  800ac0:	8d 85 76 fc ff ff    	lea    -0x38a(%ebp),%eax
  800ac6:	50                   	push   %eax
  800ac7:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  800acd:	50                   	push   %eax
  800ace:	e8 ce 12 00 00       	call   801da1 <strcconcat>
  800ad3:	83 c4 10             	add    $0x10,%esp
	{
		strcconcat(cmd1, MBforOdd, finalCmd);
  800ad6:	83 ec 04             	sub    $0x4,%esp
  800ad9:	8d 85 78 fc ff ff    	lea    -0x388(%ebp),%eax
  800adf:	50                   	push   %eax
  800ae0:	8d 85 6c fe ff ff    	lea    -0x194(%ebp),%eax
  800ae6:	50                   	push   %eax
  800ae7:	8d 85 f8 fc ff ff    	lea    -0x308(%ebp),%eax
  800aed:	50                   	push   %eax
  800aee:	e8 ae 12 00 00       	call   801da1 <strcconcat>
  800af3:	83 c4 10             	add    $0x10,%esp
		sys_utilities(finalCmd, (uint32)&found);
  800af6:	8d 85 f0 fd ff ff    	lea    -0x210(%ebp),%eax
  800afc:	83 ec 08             	sub    $0x8,%esp
  800aff:	50                   	push   %eax
  800b00:	8d 85 78 fc ff ff    	lea    -0x388(%ebp),%eax
  800b06:	50                   	push   %eax
  800b07:	e8 5a 19 00 00       	call   802466 <sys_utilities>
  800b0c:	83 c4 10             	add    $0x10,%esp
		if (found != 1) panic("Connection failed! senders/receivers array of %s MB is not set correctly", MBforOdd);
  800b0f:	8b 85 f0 fd ff ff    	mov    -0x210(%ebp),%eax
  800b15:	83 f8 01             	cmp    $0x1,%eax
  800b18:	74 1b                	je     800b35 <_main+0xafd>
  800b1a:	8d 85 6c fe ff ff    	lea    -0x194(%ebp),%eax
  800b20:	50                   	push   %eax
  800b21:	68 d8 2c 80 00       	push   $0x802cd8
  800b26:	68 a5 00 00 00       	push   $0xa5
  800b2b:	68 d5 2b 80 00       	push   $0x802bd5
  800b30:	e8 97 02 00 00       	call   800dcc <_panic>
	}

	cprintf_colored(TEXT_light_green, "Congratulations!! IPC#2 test connection/disconnection completed successfully!!\n\n\n");
  800b35:	83 ec 08             	sub    $0x8,%esp
  800b38:	68 e4 2d 80 00       	push   $0x802de4
  800b3d:	6a 0a                	push   $0xa
  800b3f:	e8 83 05 00 00       	call   8010c7 <cprintf_colored>
  800b44:	83 c4 10             	add    $0x10,%esp

}
  800b47:	90                   	nop
  800b48:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800b4b:	5b                   	pop    %ebx
  800b4c:	5e                   	pop    %esi
  800b4d:	5f                   	pop    %edi
  800b4e:	5d                   	pop    %ebp
  800b4f:	c3                   	ret    

00800b50 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800b50:	55                   	push   %ebp
  800b51:	89 e5                	mov    %esp,%ebp
  800b53:	57                   	push   %edi
  800b54:	56                   	push   %esi
  800b55:	53                   	push   %ebx
  800b56:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800b5c:	e8 05 17 00 00       	call   802266 <sys_getenvindex>
  800b61:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800b64:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800b67:	89 d0                	mov    %edx,%eax
  800b69:	c1 e0 03             	shl    $0x3,%eax
  800b6c:	01 d0                	add    %edx,%eax
  800b6e:	c1 e0 05             	shl    $0x5,%eax
  800b71:	01 d0                	add    %edx,%eax
  800b73:	c1 e0 04             	shl    $0x4,%eax
  800b76:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800b7b:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800b80:	a1 20 40 80 00       	mov    0x804020,%eax
  800b85:	8a 40 10             	mov    0x10(%eax),%al
  800b88:	84 c0                	test   %al,%al
  800b8a:	74 0d                	je     800b99 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800b8c:	a1 20 40 80 00       	mov    0x804020,%eax
  800b91:	83 c0 10             	add    $0x10,%eax
  800b94:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800b99:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800b9d:	7e 0a                	jle    800ba9 <libmain+0x59>
		binaryname = argv[0];
  800b9f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ba2:	8b 00                	mov    (%eax),%eax
  800ba4:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  800ba9:	83 ec 08             	sub    $0x8,%esp
  800bac:	ff 75 0c             	pushl  0xc(%ebp)
  800baf:	ff 75 08             	pushl  0x8(%ebp)
  800bb2:	e8 81 f4 ff ff       	call   800038 <_main>
  800bb7:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800bba:	a1 00 40 80 00       	mov    0x804000,%eax
  800bbf:	85 c0                	test   %eax,%eax
  800bc1:	0f 84 d3 01 00 00    	je     800d9a <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800bc7:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800bcd:	bb 57 31 80 00       	mov    $0x803157,%ebx
  800bd2:	ba 0e 00 00 00       	mov    $0xe,%edx
  800bd7:	89 c7                	mov    %eax,%edi
  800bd9:	89 de                	mov    %ebx,%esi
  800bdb:	89 d1                	mov    %edx,%ecx
  800bdd:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800bdf:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800be5:	b9 56 00 00 00       	mov    $0x56,%ecx
  800bea:	b0 00                	mov    $0x0,%al
  800bec:	89 d7                	mov    %edx,%edi
  800bee:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800bf0:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800bf7:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800bfa:	83 ec 08             	sub    $0x8,%esp
  800bfd:	50                   	push   %eax
  800bfe:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800c04:	50                   	push   %eax
  800c05:	e8 5c 18 00 00       	call   802466 <sys_utilities>
  800c0a:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800c0d:	e8 dc 13 00 00       	call   801fee <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800c12:	83 ec 0c             	sub    $0xc,%esp
  800c15:	68 f4 2f 80 00       	push   $0x802ff4
  800c1a:	e8 7b 04 00 00       	call   80109a <cprintf>
  800c1f:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800c22:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800c25:	85 c0                	test   %eax,%eax
  800c27:	74 58                	je     800c81 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800c29:	e8 56 18 00 00       	call   802484 <sys_get_optimal_num_faults>
  800c2e:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800c31:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800c37:	bb bb 31 80 00       	mov    $0x8031bb,%ebx
  800c3c:	ba 11 00 00 00       	mov    $0x11,%edx
  800c41:	89 c7                	mov    %eax,%edi
  800c43:	89 de                	mov    %ebx,%esi
  800c45:	89 d1                	mov    %edx,%ecx
  800c47:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800c49:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800c4c:	b9 53 00 00 00       	mov    $0x53,%ecx
  800c51:	b0 00                	mov    $0x0,%al
  800c53:	89 d7                	mov    %edx,%edi
  800c55:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800c57:	83 ec 08             	sub    $0x8,%esp
  800c5a:	ff 75 dc             	pushl  -0x24(%ebp)
  800c5d:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800c63:	50                   	push   %eax
  800c64:	e8 fd 17 00 00       	call   802466 <sys_utilities>
  800c69:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800c6c:	83 ec 08             	sub    $0x8,%esp
  800c6f:	ff 75 dc             	pushl  -0x24(%ebp)
  800c72:	68 1c 30 80 00       	push   $0x80301c
  800c77:	e8 1e 04 00 00       	call   80109a <cprintf>
  800c7c:	83 c4 10             	add    $0x10,%esp
  800c7f:	eb 59                	jmp    800cda <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800c81:	a1 20 40 80 00       	mov    0x804020,%eax
  800c86:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800c8c:	a1 20 40 80 00       	mov    0x804020,%eax
  800c91:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800c97:	83 ec 04             	sub    $0x4,%esp
  800c9a:	52                   	push   %edx
  800c9b:	50                   	push   %eax
  800c9c:	68 40 30 80 00       	push   $0x803040
  800ca1:	e8 f4 03 00 00       	call   80109a <cprintf>
  800ca6:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800ca9:	a1 20 40 80 00       	mov    0x804020,%eax
  800cae:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800cb4:	a1 20 40 80 00       	mov    0x804020,%eax
  800cb9:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800cbf:	a1 20 40 80 00       	mov    0x804020,%eax
  800cc4:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800cca:	51                   	push   %ecx
  800ccb:	52                   	push   %edx
  800ccc:	50                   	push   %eax
  800ccd:	68 6c 30 80 00       	push   $0x80306c
  800cd2:	e8 c3 03 00 00       	call   80109a <cprintf>
  800cd7:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800cda:	a1 20 40 80 00       	mov    0x804020,%eax
  800cdf:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800ce5:	83 ec 08             	sub    $0x8,%esp
  800ce8:	50                   	push   %eax
  800ce9:	68 c9 30 80 00       	push   $0x8030c9
  800cee:	e8 a7 03 00 00       	call   80109a <cprintf>
  800cf3:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800cf6:	83 ec 0c             	sub    $0xc,%esp
  800cf9:	68 e2 30 80 00       	push   $0x8030e2
  800cfe:	e8 97 03 00 00       	call   80109a <cprintf>
  800d03:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800d06:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800d0d:	eb 28                	jmp    800d37 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800d0f:	a1 20 40 80 00       	mov    0x804020,%eax
  800d14:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800d17:	81 c2 74 04 00 00    	add    $0x474,%edx
  800d1d:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800d20:	83 ec 04             	sub    $0x4,%esp
  800d23:	50                   	push   %eax
  800d24:	ff 75 e4             	pushl  -0x1c(%ebp)
  800d27:	68 fe 30 80 00       	push   $0x8030fe
  800d2c:	e8 69 03 00 00       	call   80109a <cprintf>
  800d31:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800d34:	ff 45 e4             	incl   -0x1c(%ebp)
  800d37:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800d3b:	7e d2                	jle    800d0f <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800d3d:	83 ec 0c             	sub    $0xc,%esp
  800d40:	68 0d 31 80 00       	push   $0x80310d
  800d45:	e8 50 03 00 00       	call   80109a <cprintf>
  800d4a:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800d4d:	a1 20 40 80 00       	mov    0x804020,%eax
  800d52:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800d58:	83 ec 08             	sub    $0x8,%esp
  800d5b:	50                   	push   %eax
  800d5c:	68 14 31 80 00       	push   $0x803114
  800d61:	e8 34 03 00 00       	call   80109a <cprintf>
  800d66:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800d69:	a1 20 40 80 00       	mov    0x804020,%eax
  800d6e:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800d74:	83 ec 08             	sub    $0x8,%esp
  800d77:	50                   	push   %eax
  800d78:	68 34 31 80 00       	push   $0x803134
  800d7d:	e8 18 03 00 00       	call   80109a <cprintf>
  800d82:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800d85:	83 ec 0c             	sub    $0xc,%esp
  800d88:	68 f4 2f 80 00       	push   $0x802ff4
  800d8d:	e8 08 03 00 00       	call   80109a <cprintf>
  800d92:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800d95:	e8 6e 12 00 00       	call   802008 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800d9a:	e8 1f 00 00 00       	call   800dbe <exit>
}
  800d9f:	90                   	nop
  800da0:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800da3:	5b                   	pop    %ebx
  800da4:	5e                   	pop    %esi
  800da5:	5f                   	pop    %edi
  800da6:	5d                   	pop    %ebp
  800da7:	c3                   	ret    

00800da8 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800da8:	55                   	push   %ebp
  800da9:	89 e5                	mov    %esp,%ebp
  800dab:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800dae:	83 ec 0c             	sub    $0xc,%esp
  800db1:	6a 00                	push   $0x0
  800db3:	e8 7a 14 00 00       	call   802232 <sys_destroy_env>
  800db8:	83 c4 10             	add    $0x10,%esp
}
  800dbb:	90                   	nop
  800dbc:	c9                   	leave  
  800dbd:	c3                   	ret    

00800dbe <exit>:

void
exit(void)
{
  800dbe:	55                   	push   %ebp
  800dbf:	89 e5                	mov    %esp,%ebp
  800dc1:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800dc4:	e8 cf 14 00 00       	call   802298 <sys_exit_env>
}
  800dc9:	90                   	nop
  800dca:	c9                   	leave  
  800dcb:	c3                   	ret    

00800dcc <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800dcc:	55                   	push   %ebp
  800dcd:	89 e5                	mov    %esp,%ebp
  800dcf:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800dd2:	8d 45 10             	lea    0x10(%ebp),%eax
  800dd5:	83 c0 04             	add    $0x4,%eax
  800dd8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800ddb:	a1 28 41 80 00       	mov    0x804128,%eax
  800de0:	85 c0                	test   %eax,%eax
  800de2:	74 16                	je     800dfa <_panic+0x2e>
		cprintf("%s: ", argv0);
  800de4:	a1 28 41 80 00       	mov    0x804128,%eax
  800de9:	83 ec 08             	sub    $0x8,%esp
  800dec:	50                   	push   %eax
  800ded:	68 20 32 80 00       	push   $0x803220
  800df2:	e8 a3 02 00 00       	call   80109a <cprintf>
  800df7:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800dfa:	a1 04 40 80 00       	mov    0x804004,%eax
  800dff:	83 ec 0c             	sub    $0xc,%esp
  800e02:	ff 75 0c             	pushl  0xc(%ebp)
  800e05:	ff 75 08             	pushl  0x8(%ebp)
  800e08:	50                   	push   %eax
  800e09:	68 28 32 80 00       	push   $0x803228
  800e0e:	6a 74                	push   $0x74
  800e10:	e8 b2 02 00 00       	call   8010c7 <cprintf_colored>
  800e15:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800e18:	8b 45 10             	mov    0x10(%ebp),%eax
  800e1b:	83 ec 08             	sub    $0x8,%esp
  800e1e:	ff 75 f4             	pushl  -0xc(%ebp)
  800e21:	50                   	push   %eax
  800e22:	e8 04 02 00 00       	call   80102b <vcprintf>
  800e27:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800e2a:	83 ec 08             	sub    $0x8,%esp
  800e2d:	6a 00                	push   $0x0
  800e2f:	68 50 32 80 00       	push   $0x803250
  800e34:	e8 f2 01 00 00       	call   80102b <vcprintf>
  800e39:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800e3c:	e8 7d ff ff ff       	call   800dbe <exit>

	// should not return here
	while (1) ;
  800e41:	eb fe                	jmp    800e41 <_panic+0x75>

00800e43 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800e43:	55                   	push   %ebp
  800e44:	89 e5                	mov    %esp,%ebp
  800e46:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800e49:	a1 20 40 80 00       	mov    0x804020,%eax
  800e4e:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800e54:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e57:	39 c2                	cmp    %eax,%edx
  800e59:	74 14                	je     800e6f <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800e5b:	83 ec 04             	sub    $0x4,%esp
  800e5e:	68 54 32 80 00       	push   $0x803254
  800e63:	6a 26                	push   $0x26
  800e65:	68 a0 32 80 00       	push   $0x8032a0
  800e6a:	e8 5d ff ff ff       	call   800dcc <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800e6f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800e76:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800e7d:	e9 c5 00 00 00       	jmp    800f47 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800e82:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800e85:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800e8c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8f:	01 d0                	add    %edx,%eax
  800e91:	8b 00                	mov    (%eax),%eax
  800e93:	85 c0                	test   %eax,%eax
  800e95:	75 08                	jne    800e9f <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800e97:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800e9a:	e9 a5 00 00 00       	jmp    800f44 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800e9f:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800ea6:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800ead:	eb 69                	jmp    800f18 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800eaf:	a1 20 40 80 00       	mov    0x804020,%eax
  800eb4:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800eba:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800ebd:	89 d0                	mov    %edx,%eax
  800ebf:	01 c0                	add    %eax,%eax
  800ec1:	01 d0                	add    %edx,%eax
  800ec3:	c1 e0 03             	shl    $0x3,%eax
  800ec6:	01 c8                	add    %ecx,%eax
  800ec8:	8a 40 04             	mov    0x4(%eax),%al
  800ecb:	84 c0                	test   %al,%al
  800ecd:	75 46                	jne    800f15 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800ecf:	a1 20 40 80 00       	mov    0x804020,%eax
  800ed4:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800eda:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800edd:	89 d0                	mov    %edx,%eax
  800edf:	01 c0                	add    %eax,%eax
  800ee1:	01 d0                	add    %edx,%eax
  800ee3:	c1 e0 03             	shl    $0x3,%eax
  800ee6:	01 c8                	add    %ecx,%eax
  800ee8:	8b 00                	mov    (%eax),%eax
  800eea:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800eed:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800ef0:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800ef5:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800ef7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800efa:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800f01:	8b 45 08             	mov    0x8(%ebp),%eax
  800f04:	01 c8                	add    %ecx,%eax
  800f06:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800f08:	39 c2                	cmp    %eax,%edx
  800f0a:	75 09                	jne    800f15 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800f0c:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800f13:	eb 15                	jmp    800f2a <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800f15:	ff 45 e8             	incl   -0x18(%ebp)
  800f18:	a1 20 40 80 00       	mov    0x804020,%eax
  800f1d:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800f23:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800f26:	39 c2                	cmp    %eax,%edx
  800f28:	77 85                	ja     800eaf <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800f2a:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800f2e:	75 14                	jne    800f44 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800f30:	83 ec 04             	sub    $0x4,%esp
  800f33:	68 ac 32 80 00       	push   $0x8032ac
  800f38:	6a 3a                	push   $0x3a
  800f3a:	68 a0 32 80 00       	push   $0x8032a0
  800f3f:	e8 88 fe ff ff       	call   800dcc <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800f44:	ff 45 f0             	incl   -0x10(%ebp)
  800f47:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f4a:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800f4d:	0f 8c 2f ff ff ff    	jl     800e82 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800f53:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800f5a:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800f61:	eb 26                	jmp    800f89 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800f63:	a1 20 40 80 00       	mov    0x804020,%eax
  800f68:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800f6e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800f71:	89 d0                	mov    %edx,%eax
  800f73:	01 c0                	add    %eax,%eax
  800f75:	01 d0                	add    %edx,%eax
  800f77:	c1 e0 03             	shl    $0x3,%eax
  800f7a:	01 c8                	add    %ecx,%eax
  800f7c:	8a 40 04             	mov    0x4(%eax),%al
  800f7f:	3c 01                	cmp    $0x1,%al
  800f81:	75 03                	jne    800f86 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800f83:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800f86:	ff 45 e0             	incl   -0x20(%ebp)
  800f89:	a1 20 40 80 00       	mov    0x804020,%eax
  800f8e:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800f94:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800f97:	39 c2                	cmp    %eax,%edx
  800f99:	77 c8                	ja     800f63 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800f9b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800f9e:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800fa1:	74 14                	je     800fb7 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800fa3:	83 ec 04             	sub    $0x4,%esp
  800fa6:	68 00 33 80 00       	push   $0x803300
  800fab:	6a 44                	push   $0x44
  800fad:	68 a0 32 80 00       	push   $0x8032a0
  800fb2:	e8 15 fe ff ff       	call   800dcc <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800fb7:	90                   	nop
  800fb8:	c9                   	leave  
  800fb9:	c3                   	ret    

00800fba <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800fba:	55                   	push   %ebp
  800fbb:	89 e5                	mov    %esp,%ebp
  800fbd:	53                   	push   %ebx
  800fbe:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800fc1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fc4:	8b 00                	mov    (%eax),%eax
  800fc6:	8d 48 01             	lea    0x1(%eax),%ecx
  800fc9:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fcc:	89 0a                	mov    %ecx,(%edx)
  800fce:	8b 55 08             	mov    0x8(%ebp),%edx
  800fd1:	88 d1                	mov    %dl,%cl
  800fd3:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fd6:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800fda:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fdd:	8b 00                	mov    (%eax),%eax
  800fdf:	3d ff 00 00 00       	cmp    $0xff,%eax
  800fe4:	75 30                	jne    801016 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800fe6:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800fec:	a0 40 40 80 00       	mov    0x804040,%al
  800ff1:	0f b6 c0             	movzbl %al,%eax
  800ff4:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800ff7:	8b 09                	mov    (%ecx),%ecx
  800ff9:	89 cb                	mov    %ecx,%ebx
  800ffb:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800ffe:	83 c1 08             	add    $0x8,%ecx
  801001:	52                   	push   %edx
  801002:	50                   	push   %eax
  801003:	53                   	push   %ebx
  801004:	51                   	push   %ecx
  801005:	e8 a0 0f 00 00       	call   801faa <sys_cputs>
  80100a:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80100d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801010:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  801016:	8b 45 0c             	mov    0xc(%ebp),%eax
  801019:	8b 40 04             	mov    0x4(%eax),%eax
  80101c:	8d 50 01             	lea    0x1(%eax),%edx
  80101f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801022:	89 50 04             	mov    %edx,0x4(%eax)
}
  801025:	90                   	nop
  801026:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801029:	c9                   	leave  
  80102a:	c3                   	ret    

0080102b <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80102b:	55                   	push   %ebp
  80102c:	89 e5                	mov    %esp,%ebp
  80102e:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  801034:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80103b:	00 00 00 
	b.cnt = 0;
  80103e:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  801045:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  801048:	ff 75 0c             	pushl  0xc(%ebp)
  80104b:	ff 75 08             	pushl  0x8(%ebp)
  80104e:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801054:	50                   	push   %eax
  801055:	68 ba 0f 80 00       	push   $0x800fba
  80105a:	e8 5a 02 00 00       	call   8012b9 <vprintfmt>
  80105f:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  801062:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  801068:	a0 40 40 80 00       	mov    0x804040,%al
  80106d:	0f b6 c0             	movzbl %al,%eax
  801070:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  801076:	52                   	push   %edx
  801077:	50                   	push   %eax
  801078:	51                   	push   %ecx
  801079:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80107f:	83 c0 08             	add    $0x8,%eax
  801082:	50                   	push   %eax
  801083:	e8 22 0f 00 00       	call   801faa <sys_cputs>
  801088:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  80108b:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  801092:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  801098:	c9                   	leave  
  801099:	c3                   	ret    

0080109a <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  80109a:	55                   	push   %ebp
  80109b:	89 e5                	mov    %esp,%ebp
  80109d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8010a0:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  8010a7:	8d 45 0c             	lea    0xc(%ebp),%eax
  8010aa:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8010ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b0:	83 ec 08             	sub    $0x8,%esp
  8010b3:	ff 75 f4             	pushl  -0xc(%ebp)
  8010b6:	50                   	push   %eax
  8010b7:	e8 6f ff ff ff       	call   80102b <vcprintf>
  8010bc:	83 c4 10             	add    $0x10,%esp
  8010bf:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8010c2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8010c5:	c9                   	leave  
  8010c6:	c3                   	ret    

008010c7 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8010c7:	55                   	push   %ebp
  8010c8:	89 e5                	mov    %esp,%ebp
  8010ca:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8010cd:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8010d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8010d7:	c1 e0 08             	shl    $0x8,%eax
  8010da:	a3 2c 41 80 00       	mov    %eax,0x80412c
	va_start(ap, fmt);
  8010df:	8d 45 0c             	lea    0xc(%ebp),%eax
  8010e2:	83 c0 04             	add    $0x4,%eax
  8010e5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8010e8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010eb:	83 ec 08             	sub    $0x8,%esp
  8010ee:	ff 75 f4             	pushl  -0xc(%ebp)
  8010f1:	50                   	push   %eax
  8010f2:	e8 34 ff ff ff       	call   80102b <vcprintf>
  8010f7:	83 c4 10             	add    $0x10,%esp
  8010fa:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8010fd:	c7 05 2c 41 80 00 00 	movl   $0x700,0x80412c
  801104:	07 00 00 

	return cnt;
  801107:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80110a:	c9                   	leave  
  80110b:	c3                   	ret    

0080110c <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80110c:	55                   	push   %ebp
  80110d:	89 e5                	mov    %esp,%ebp
  80110f:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  801112:	e8 d7 0e 00 00       	call   801fee <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  801117:	8d 45 0c             	lea    0xc(%ebp),%eax
  80111a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80111d:	8b 45 08             	mov    0x8(%ebp),%eax
  801120:	83 ec 08             	sub    $0x8,%esp
  801123:	ff 75 f4             	pushl  -0xc(%ebp)
  801126:	50                   	push   %eax
  801127:	e8 ff fe ff ff       	call   80102b <vcprintf>
  80112c:	83 c4 10             	add    $0x10,%esp
  80112f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  801132:	e8 d1 0e 00 00       	call   802008 <sys_unlock_cons>
	return cnt;
  801137:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80113a:	c9                   	leave  
  80113b:	c3                   	ret    

0080113c <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80113c:	55                   	push   %ebp
  80113d:	89 e5                	mov    %esp,%ebp
  80113f:	53                   	push   %ebx
  801140:	83 ec 14             	sub    $0x14,%esp
  801143:	8b 45 10             	mov    0x10(%ebp),%eax
  801146:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801149:	8b 45 14             	mov    0x14(%ebp),%eax
  80114c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80114f:	8b 45 18             	mov    0x18(%ebp),%eax
  801152:	ba 00 00 00 00       	mov    $0x0,%edx
  801157:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80115a:	77 55                	ja     8011b1 <printnum+0x75>
  80115c:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80115f:	72 05                	jb     801166 <printnum+0x2a>
  801161:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801164:	77 4b                	ja     8011b1 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  801166:	8b 45 1c             	mov    0x1c(%ebp),%eax
  801169:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80116c:	8b 45 18             	mov    0x18(%ebp),%eax
  80116f:	ba 00 00 00 00       	mov    $0x0,%edx
  801174:	52                   	push   %edx
  801175:	50                   	push   %eax
  801176:	ff 75 f4             	pushl  -0xc(%ebp)
  801179:	ff 75 f0             	pushl  -0x10(%ebp)
  80117c:	e8 ab 17 00 00       	call   80292c <__udivdi3>
  801181:	83 c4 10             	add    $0x10,%esp
  801184:	83 ec 04             	sub    $0x4,%esp
  801187:	ff 75 20             	pushl  0x20(%ebp)
  80118a:	53                   	push   %ebx
  80118b:	ff 75 18             	pushl  0x18(%ebp)
  80118e:	52                   	push   %edx
  80118f:	50                   	push   %eax
  801190:	ff 75 0c             	pushl  0xc(%ebp)
  801193:	ff 75 08             	pushl  0x8(%ebp)
  801196:	e8 a1 ff ff ff       	call   80113c <printnum>
  80119b:	83 c4 20             	add    $0x20,%esp
  80119e:	eb 1a                	jmp    8011ba <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8011a0:	83 ec 08             	sub    $0x8,%esp
  8011a3:	ff 75 0c             	pushl  0xc(%ebp)
  8011a6:	ff 75 20             	pushl  0x20(%ebp)
  8011a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ac:	ff d0                	call   *%eax
  8011ae:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8011b1:	ff 4d 1c             	decl   0x1c(%ebp)
  8011b4:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8011b8:	7f e6                	jg     8011a0 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8011ba:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8011bd:	bb 00 00 00 00       	mov    $0x0,%ebx
  8011c2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011c5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011c8:	53                   	push   %ebx
  8011c9:	51                   	push   %ecx
  8011ca:	52                   	push   %edx
  8011cb:	50                   	push   %eax
  8011cc:	e8 6b 18 00 00       	call   802a3c <__umoddi3>
  8011d1:	83 c4 10             	add    $0x10,%esp
  8011d4:	05 74 35 80 00       	add    $0x803574,%eax
  8011d9:	8a 00                	mov    (%eax),%al
  8011db:	0f be c0             	movsbl %al,%eax
  8011de:	83 ec 08             	sub    $0x8,%esp
  8011e1:	ff 75 0c             	pushl  0xc(%ebp)
  8011e4:	50                   	push   %eax
  8011e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e8:	ff d0                	call   *%eax
  8011ea:	83 c4 10             	add    $0x10,%esp
}
  8011ed:	90                   	nop
  8011ee:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8011f1:	c9                   	leave  
  8011f2:	c3                   	ret    

008011f3 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8011f3:	55                   	push   %ebp
  8011f4:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8011f6:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8011fa:	7e 1c                	jle    801218 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8011fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ff:	8b 00                	mov    (%eax),%eax
  801201:	8d 50 08             	lea    0x8(%eax),%edx
  801204:	8b 45 08             	mov    0x8(%ebp),%eax
  801207:	89 10                	mov    %edx,(%eax)
  801209:	8b 45 08             	mov    0x8(%ebp),%eax
  80120c:	8b 00                	mov    (%eax),%eax
  80120e:	83 e8 08             	sub    $0x8,%eax
  801211:	8b 50 04             	mov    0x4(%eax),%edx
  801214:	8b 00                	mov    (%eax),%eax
  801216:	eb 40                	jmp    801258 <getuint+0x65>
	else if (lflag)
  801218:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80121c:	74 1e                	je     80123c <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80121e:	8b 45 08             	mov    0x8(%ebp),%eax
  801221:	8b 00                	mov    (%eax),%eax
  801223:	8d 50 04             	lea    0x4(%eax),%edx
  801226:	8b 45 08             	mov    0x8(%ebp),%eax
  801229:	89 10                	mov    %edx,(%eax)
  80122b:	8b 45 08             	mov    0x8(%ebp),%eax
  80122e:	8b 00                	mov    (%eax),%eax
  801230:	83 e8 04             	sub    $0x4,%eax
  801233:	8b 00                	mov    (%eax),%eax
  801235:	ba 00 00 00 00       	mov    $0x0,%edx
  80123a:	eb 1c                	jmp    801258 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80123c:	8b 45 08             	mov    0x8(%ebp),%eax
  80123f:	8b 00                	mov    (%eax),%eax
  801241:	8d 50 04             	lea    0x4(%eax),%edx
  801244:	8b 45 08             	mov    0x8(%ebp),%eax
  801247:	89 10                	mov    %edx,(%eax)
  801249:	8b 45 08             	mov    0x8(%ebp),%eax
  80124c:	8b 00                	mov    (%eax),%eax
  80124e:	83 e8 04             	sub    $0x4,%eax
  801251:	8b 00                	mov    (%eax),%eax
  801253:	ba 00 00 00 00       	mov    $0x0,%edx
}
  801258:	5d                   	pop    %ebp
  801259:	c3                   	ret    

0080125a <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80125a:	55                   	push   %ebp
  80125b:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80125d:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  801261:	7e 1c                	jle    80127f <getint+0x25>
		return va_arg(*ap, long long);
  801263:	8b 45 08             	mov    0x8(%ebp),%eax
  801266:	8b 00                	mov    (%eax),%eax
  801268:	8d 50 08             	lea    0x8(%eax),%edx
  80126b:	8b 45 08             	mov    0x8(%ebp),%eax
  80126e:	89 10                	mov    %edx,(%eax)
  801270:	8b 45 08             	mov    0x8(%ebp),%eax
  801273:	8b 00                	mov    (%eax),%eax
  801275:	83 e8 08             	sub    $0x8,%eax
  801278:	8b 50 04             	mov    0x4(%eax),%edx
  80127b:	8b 00                	mov    (%eax),%eax
  80127d:	eb 38                	jmp    8012b7 <getint+0x5d>
	else if (lflag)
  80127f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801283:	74 1a                	je     80129f <getint+0x45>
		return va_arg(*ap, long);
  801285:	8b 45 08             	mov    0x8(%ebp),%eax
  801288:	8b 00                	mov    (%eax),%eax
  80128a:	8d 50 04             	lea    0x4(%eax),%edx
  80128d:	8b 45 08             	mov    0x8(%ebp),%eax
  801290:	89 10                	mov    %edx,(%eax)
  801292:	8b 45 08             	mov    0x8(%ebp),%eax
  801295:	8b 00                	mov    (%eax),%eax
  801297:	83 e8 04             	sub    $0x4,%eax
  80129a:	8b 00                	mov    (%eax),%eax
  80129c:	99                   	cltd   
  80129d:	eb 18                	jmp    8012b7 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80129f:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a2:	8b 00                	mov    (%eax),%eax
  8012a4:	8d 50 04             	lea    0x4(%eax),%edx
  8012a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8012aa:	89 10                	mov    %edx,(%eax)
  8012ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8012af:	8b 00                	mov    (%eax),%eax
  8012b1:	83 e8 04             	sub    $0x4,%eax
  8012b4:	8b 00                	mov    (%eax),%eax
  8012b6:	99                   	cltd   
}
  8012b7:	5d                   	pop    %ebp
  8012b8:	c3                   	ret    

008012b9 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8012b9:	55                   	push   %ebp
  8012ba:	89 e5                	mov    %esp,%ebp
  8012bc:	56                   	push   %esi
  8012bd:	53                   	push   %ebx
  8012be:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8012c1:	eb 17                	jmp    8012da <vprintfmt+0x21>
			if (ch == '\0')
  8012c3:	85 db                	test   %ebx,%ebx
  8012c5:	0f 84 c1 03 00 00    	je     80168c <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8012cb:	83 ec 08             	sub    $0x8,%esp
  8012ce:	ff 75 0c             	pushl  0xc(%ebp)
  8012d1:	53                   	push   %ebx
  8012d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d5:	ff d0                	call   *%eax
  8012d7:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8012da:	8b 45 10             	mov    0x10(%ebp),%eax
  8012dd:	8d 50 01             	lea    0x1(%eax),%edx
  8012e0:	89 55 10             	mov    %edx,0x10(%ebp)
  8012e3:	8a 00                	mov    (%eax),%al
  8012e5:	0f b6 d8             	movzbl %al,%ebx
  8012e8:	83 fb 25             	cmp    $0x25,%ebx
  8012eb:	75 d6                	jne    8012c3 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8012ed:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8012f1:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8012f8:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8012ff:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  801306:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80130d:	8b 45 10             	mov    0x10(%ebp),%eax
  801310:	8d 50 01             	lea    0x1(%eax),%edx
  801313:	89 55 10             	mov    %edx,0x10(%ebp)
  801316:	8a 00                	mov    (%eax),%al
  801318:	0f b6 d8             	movzbl %al,%ebx
  80131b:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80131e:	83 f8 5b             	cmp    $0x5b,%eax
  801321:	0f 87 3d 03 00 00    	ja     801664 <vprintfmt+0x3ab>
  801327:	8b 04 85 98 35 80 00 	mov    0x803598(,%eax,4),%eax
  80132e:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  801330:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  801334:	eb d7                	jmp    80130d <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  801336:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80133a:	eb d1                	jmp    80130d <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80133c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  801343:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801346:	89 d0                	mov    %edx,%eax
  801348:	c1 e0 02             	shl    $0x2,%eax
  80134b:	01 d0                	add    %edx,%eax
  80134d:	01 c0                	add    %eax,%eax
  80134f:	01 d8                	add    %ebx,%eax
  801351:	83 e8 30             	sub    $0x30,%eax
  801354:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  801357:	8b 45 10             	mov    0x10(%ebp),%eax
  80135a:	8a 00                	mov    (%eax),%al
  80135c:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80135f:	83 fb 2f             	cmp    $0x2f,%ebx
  801362:	7e 3e                	jle    8013a2 <vprintfmt+0xe9>
  801364:	83 fb 39             	cmp    $0x39,%ebx
  801367:	7f 39                	jg     8013a2 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  801369:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80136c:	eb d5                	jmp    801343 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80136e:	8b 45 14             	mov    0x14(%ebp),%eax
  801371:	83 c0 04             	add    $0x4,%eax
  801374:	89 45 14             	mov    %eax,0x14(%ebp)
  801377:	8b 45 14             	mov    0x14(%ebp),%eax
  80137a:	83 e8 04             	sub    $0x4,%eax
  80137d:	8b 00                	mov    (%eax),%eax
  80137f:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  801382:	eb 1f                	jmp    8013a3 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  801384:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801388:	79 83                	jns    80130d <vprintfmt+0x54>
				width = 0;
  80138a:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  801391:	e9 77 ff ff ff       	jmp    80130d <vprintfmt+0x54>

		case '#':
			altflag = 1;
  801396:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80139d:	e9 6b ff ff ff       	jmp    80130d <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8013a2:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8013a3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8013a7:	0f 89 60 ff ff ff    	jns    80130d <vprintfmt+0x54>
				width = precision, precision = -1;
  8013ad:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8013b0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8013b3:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8013ba:	e9 4e ff ff ff       	jmp    80130d <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8013bf:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8013c2:	e9 46 ff ff ff       	jmp    80130d <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8013c7:	8b 45 14             	mov    0x14(%ebp),%eax
  8013ca:	83 c0 04             	add    $0x4,%eax
  8013cd:	89 45 14             	mov    %eax,0x14(%ebp)
  8013d0:	8b 45 14             	mov    0x14(%ebp),%eax
  8013d3:	83 e8 04             	sub    $0x4,%eax
  8013d6:	8b 00                	mov    (%eax),%eax
  8013d8:	83 ec 08             	sub    $0x8,%esp
  8013db:	ff 75 0c             	pushl  0xc(%ebp)
  8013de:	50                   	push   %eax
  8013df:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e2:	ff d0                	call   *%eax
  8013e4:	83 c4 10             	add    $0x10,%esp
			break;
  8013e7:	e9 9b 02 00 00       	jmp    801687 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8013ec:	8b 45 14             	mov    0x14(%ebp),%eax
  8013ef:	83 c0 04             	add    $0x4,%eax
  8013f2:	89 45 14             	mov    %eax,0x14(%ebp)
  8013f5:	8b 45 14             	mov    0x14(%ebp),%eax
  8013f8:	83 e8 04             	sub    $0x4,%eax
  8013fb:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8013fd:	85 db                	test   %ebx,%ebx
  8013ff:	79 02                	jns    801403 <vprintfmt+0x14a>
				err = -err;
  801401:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  801403:	83 fb 64             	cmp    $0x64,%ebx
  801406:	7f 0b                	jg     801413 <vprintfmt+0x15a>
  801408:	8b 34 9d e0 33 80 00 	mov    0x8033e0(,%ebx,4),%esi
  80140f:	85 f6                	test   %esi,%esi
  801411:	75 19                	jne    80142c <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  801413:	53                   	push   %ebx
  801414:	68 85 35 80 00       	push   $0x803585
  801419:	ff 75 0c             	pushl  0xc(%ebp)
  80141c:	ff 75 08             	pushl  0x8(%ebp)
  80141f:	e8 70 02 00 00       	call   801694 <printfmt>
  801424:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  801427:	e9 5b 02 00 00       	jmp    801687 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80142c:	56                   	push   %esi
  80142d:	68 8e 35 80 00       	push   $0x80358e
  801432:	ff 75 0c             	pushl  0xc(%ebp)
  801435:	ff 75 08             	pushl  0x8(%ebp)
  801438:	e8 57 02 00 00       	call   801694 <printfmt>
  80143d:	83 c4 10             	add    $0x10,%esp
			break;
  801440:	e9 42 02 00 00       	jmp    801687 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801445:	8b 45 14             	mov    0x14(%ebp),%eax
  801448:	83 c0 04             	add    $0x4,%eax
  80144b:	89 45 14             	mov    %eax,0x14(%ebp)
  80144e:	8b 45 14             	mov    0x14(%ebp),%eax
  801451:	83 e8 04             	sub    $0x4,%eax
  801454:	8b 30                	mov    (%eax),%esi
  801456:	85 f6                	test   %esi,%esi
  801458:	75 05                	jne    80145f <vprintfmt+0x1a6>
				p = "(null)";
  80145a:	be 91 35 80 00       	mov    $0x803591,%esi
			if (width > 0 && padc != '-')
  80145f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801463:	7e 6d                	jle    8014d2 <vprintfmt+0x219>
  801465:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  801469:	74 67                	je     8014d2 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80146b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80146e:	83 ec 08             	sub    $0x8,%esp
  801471:	50                   	push   %eax
  801472:	56                   	push   %esi
  801473:	e8 1e 03 00 00       	call   801796 <strnlen>
  801478:	83 c4 10             	add    $0x10,%esp
  80147b:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80147e:	eb 16                	jmp    801496 <vprintfmt+0x1dd>
					putch(padc, putdat);
  801480:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  801484:	83 ec 08             	sub    $0x8,%esp
  801487:	ff 75 0c             	pushl  0xc(%ebp)
  80148a:	50                   	push   %eax
  80148b:	8b 45 08             	mov    0x8(%ebp),%eax
  80148e:	ff d0                	call   *%eax
  801490:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  801493:	ff 4d e4             	decl   -0x1c(%ebp)
  801496:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80149a:	7f e4                	jg     801480 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80149c:	eb 34                	jmp    8014d2 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80149e:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8014a2:	74 1c                	je     8014c0 <vprintfmt+0x207>
  8014a4:	83 fb 1f             	cmp    $0x1f,%ebx
  8014a7:	7e 05                	jle    8014ae <vprintfmt+0x1f5>
  8014a9:	83 fb 7e             	cmp    $0x7e,%ebx
  8014ac:	7e 12                	jle    8014c0 <vprintfmt+0x207>
					putch('?', putdat);
  8014ae:	83 ec 08             	sub    $0x8,%esp
  8014b1:	ff 75 0c             	pushl  0xc(%ebp)
  8014b4:	6a 3f                	push   $0x3f
  8014b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b9:	ff d0                	call   *%eax
  8014bb:	83 c4 10             	add    $0x10,%esp
  8014be:	eb 0f                	jmp    8014cf <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8014c0:	83 ec 08             	sub    $0x8,%esp
  8014c3:	ff 75 0c             	pushl  0xc(%ebp)
  8014c6:	53                   	push   %ebx
  8014c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ca:	ff d0                	call   *%eax
  8014cc:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8014cf:	ff 4d e4             	decl   -0x1c(%ebp)
  8014d2:	89 f0                	mov    %esi,%eax
  8014d4:	8d 70 01             	lea    0x1(%eax),%esi
  8014d7:	8a 00                	mov    (%eax),%al
  8014d9:	0f be d8             	movsbl %al,%ebx
  8014dc:	85 db                	test   %ebx,%ebx
  8014de:	74 24                	je     801504 <vprintfmt+0x24b>
  8014e0:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8014e4:	78 b8                	js     80149e <vprintfmt+0x1e5>
  8014e6:	ff 4d e0             	decl   -0x20(%ebp)
  8014e9:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8014ed:	79 af                	jns    80149e <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8014ef:	eb 13                	jmp    801504 <vprintfmt+0x24b>
				putch(' ', putdat);
  8014f1:	83 ec 08             	sub    $0x8,%esp
  8014f4:	ff 75 0c             	pushl  0xc(%ebp)
  8014f7:	6a 20                	push   $0x20
  8014f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8014fc:	ff d0                	call   *%eax
  8014fe:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  801501:	ff 4d e4             	decl   -0x1c(%ebp)
  801504:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801508:	7f e7                	jg     8014f1 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  80150a:	e9 78 01 00 00       	jmp    801687 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80150f:	83 ec 08             	sub    $0x8,%esp
  801512:	ff 75 e8             	pushl  -0x18(%ebp)
  801515:	8d 45 14             	lea    0x14(%ebp),%eax
  801518:	50                   	push   %eax
  801519:	e8 3c fd ff ff       	call   80125a <getint>
  80151e:	83 c4 10             	add    $0x10,%esp
  801521:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801524:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  801527:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80152a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80152d:	85 d2                	test   %edx,%edx
  80152f:	79 23                	jns    801554 <vprintfmt+0x29b>
				putch('-', putdat);
  801531:	83 ec 08             	sub    $0x8,%esp
  801534:	ff 75 0c             	pushl  0xc(%ebp)
  801537:	6a 2d                	push   $0x2d
  801539:	8b 45 08             	mov    0x8(%ebp),%eax
  80153c:	ff d0                	call   *%eax
  80153e:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  801541:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801544:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801547:	f7 d8                	neg    %eax
  801549:	83 d2 00             	adc    $0x0,%edx
  80154c:	f7 da                	neg    %edx
  80154e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801551:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801554:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80155b:	e9 bc 00 00 00       	jmp    80161c <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  801560:	83 ec 08             	sub    $0x8,%esp
  801563:	ff 75 e8             	pushl  -0x18(%ebp)
  801566:	8d 45 14             	lea    0x14(%ebp),%eax
  801569:	50                   	push   %eax
  80156a:	e8 84 fc ff ff       	call   8011f3 <getuint>
  80156f:	83 c4 10             	add    $0x10,%esp
  801572:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801575:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801578:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80157f:	e9 98 00 00 00       	jmp    80161c <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801584:	83 ec 08             	sub    $0x8,%esp
  801587:	ff 75 0c             	pushl  0xc(%ebp)
  80158a:	6a 58                	push   $0x58
  80158c:	8b 45 08             	mov    0x8(%ebp),%eax
  80158f:	ff d0                	call   *%eax
  801591:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801594:	83 ec 08             	sub    $0x8,%esp
  801597:	ff 75 0c             	pushl  0xc(%ebp)
  80159a:	6a 58                	push   $0x58
  80159c:	8b 45 08             	mov    0x8(%ebp),%eax
  80159f:	ff d0                	call   *%eax
  8015a1:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8015a4:	83 ec 08             	sub    $0x8,%esp
  8015a7:	ff 75 0c             	pushl  0xc(%ebp)
  8015aa:	6a 58                	push   $0x58
  8015ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8015af:	ff d0                	call   *%eax
  8015b1:	83 c4 10             	add    $0x10,%esp
			break;
  8015b4:	e9 ce 00 00 00       	jmp    801687 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8015b9:	83 ec 08             	sub    $0x8,%esp
  8015bc:	ff 75 0c             	pushl  0xc(%ebp)
  8015bf:	6a 30                	push   $0x30
  8015c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c4:	ff d0                	call   *%eax
  8015c6:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8015c9:	83 ec 08             	sub    $0x8,%esp
  8015cc:	ff 75 0c             	pushl  0xc(%ebp)
  8015cf:	6a 78                	push   $0x78
  8015d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d4:	ff d0                	call   *%eax
  8015d6:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8015d9:	8b 45 14             	mov    0x14(%ebp),%eax
  8015dc:	83 c0 04             	add    $0x4,%eax
  8015df:	89 45 14             	mov    %eax,0x14(%ebp)
  8015e2:	8b 45 14             	mov    0x14(%ebp),%eax
  8015e5:	83 e8 04             	sub    $0x4,%eax
  8015e8:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8015ea:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8015ed:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8015f4:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8015fb:	eb 1f                	jmp    80161c <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8015fd:	83 ec 08             	sub    $0x8,%esp
  801600:	ff 75 e8             	pushl  -0x18(%ebp)
  801603:	8d 45 14             	lea    0x14(%ebp),%eax
  801606:	50                   	push   %eax
  801607:	e8 e7 fb ff ff       	call   8011f3 <getuint>
  80160c:	83 c4 10             	add    $0x10,%esp
  80160f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801612:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  801615:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  80161c:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  801620:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801623:	83 ec 04             	sub    $0x4,%esp
  801626:	52                   	push   %edx
  801627:	ff 75 e4             	pushl  -0x1c(%ebp)
  80162a:	50                   	push   %eax
  80162b:	ff 75 f4             	pushl  -0xc(%ebp)
  80162e:	ff 75 f0             	pushl  -0x10(%ebp)
  801631:	ff 75 0c             	pushl  0xc(%ebp)
  801634:	ff 75 08             	pushl  0x8(%ebp)
  801637:	e8 00 fb ff ff       	call   80113c <printnum>
  80163c:	83 c4 20             	add    $0x20,%esp
			break;
  80163f:	eb 46                	jmp    801687 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  801641:	83 ec 08             	sub    $0x8,%esp
  801644:	ff 75 0c             	pushl  0xc(%ebp)
  801647:	53                   	push   %ebx
  801648:	8b 45 08             	mov    0x8(%ebp),%eax
  80164b:	ff d0                	call   *%eax
  80164d:	83 c4 10             	add    $0x10,%esp
			break;
  801650:	eb 35                	jmp    801687 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  801652:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  801659:	eb 2c                	jmp    801687 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80165b:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  801662:	eb 23                	jmp    801687 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801664:	83 ec 08             	sub    $0x8,%esp
  801667:	ff 75 0c             	pushl  0xc(%ebp)
  80166a:	6a 25                	push   $0x25
  80166c:	8b 45 08             	mov    0x8(%ebp),%eax
  80166f:	ff d0                	call   *%eax
  801671:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801674:	ff 4d 10             	decl   0x10(%ebp)
  801677:	eb 03                	jmp    80167c <vprintfmt+0x3c3>
  801679:	ff 4d 10             	decl   0x10(%ebp)
  80167c:	8b 45 10             	mov    0x10(%ebp),%eax
  80167f:	48                   	dec    %eax
  801680:	8a 00                	mov    (%eax),%al
  801682:	3c 25                	cmp    $0x25,%al
  801684:	75 f3                	jne    801679 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801686:	90                   	nop
		}
	}
  801687:	e9 35 fc ff ff       	jmp    8012c1 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  80168c:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  80168d:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801690:	5b                   	pop    %ebx
  801691:	5e                   	pop    %esi
  801692:	5d                   	pop    %ebp
  801693:	c3                   	ret    

00801694 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801694:	55                   	push   %ebp
  801695:	89 e5                	mov    %esp,%ebp
  801697:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  80169a:	8d 45 10             	lea    0x10(%ebp),%eax
  80169d:	83 c0 04             	add    $0x4,%eax
  8016a0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8016a3:	8b 45 10             	mov    0x10(%ebp),%eax
  8016a6:	ff 75 f4             	pushl  -0xc(%ebp)
  8016a9:	50                   	push   %eax
  8016aa:	ff 75 0c             	pushl  0xc(%ebp)
  8016ad:	ff 75 08             	pushl  0x8(%ebp)
  8016b0:	e8 04 fc ff ff       	call   8012b9 <vprintfmt>
  8016b5:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8016b8:	90                   	nop
  8016b9:	c9                   	leave  
  8016ba:	c3                   	ret    

008016bb <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8016bb:	55                   	push   %ebp
  8016bc:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8016be:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016c1:	8b 40 08             	mov    0x8(%eax),%eax
  8016c4:	8d 50 01             	lea    0x1(%eax),%edx
  8016c7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016ca:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8016cd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016d0:	8b 10                	mov    (%eax),%edx
  8016d2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016d5:	8b 40 04             	mov    0x4(%eax),%eax
  8016d8:	39 c2                	cmp    %eax,%edx
  8016da:	73 12                	jae    8016ee <sprintputch+0x33>
		*b->buf++ = ch;
  8016dc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016df:	8b 00                	mov    (%eax),%eax
  8016e1:	8d 48 01             	lea    0x1(%eax),%ecx
  8016e4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016e7:	89 0a                	mov    %ecx,(%edx)
  8016e9:	8b 55 08             	mov    0x8(%ebp),%edx
  8016ec:	88 10                	mov    %dl,(%eax)
}
  8016ee:	90                   	nop
  8016ef:	5d                   	pop    %ebp
  8016f0:	c3                   	ret    

008016f1 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8016f1:	55                   	push   %ebp
  8016f2:	89 e5                	mov    %esp,%ebp
  8016f4:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8016f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8016fa:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8016fd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801700:	8d 50 ff             	lea    -0x1(%eax),%edx
  801703:	8b 45 08             	mov    0x8(%ebp),%eax
  801706:	01 d0                	add    %edx,%eax
  801708:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80170b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  801712:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801716:	74 06                	je     80171e <vsnprintf+0x2d>
  801718:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80171c:	7f 07                	jg     801725 <vsnprintf+0x34>
		return -E_INVAL;
  80171e:	b8 03 00 00 00       	mov    $0x3,%eax
  801723:	eb 20                	jmp    801745 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  801725:	ff 75 14             	pushl  0x14(%ebp)
  801728:	ff 75 10             	pushl  0x10(%ebp)
  80172b:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80172e:	50                   	push   %eax
  80172f:	68 bb 16 80 00       	push   $0x8016bb
  801734:	e8 80 fb ff ff       	call   8012b9 <vprintfmt>
  801739:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  80173c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80173f:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  801742:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801745:	c9                   	leave  
  801746:	c3                   	ret    

00801747 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801747:	55                   	push   %ebp
  801748:	89 e5                	mov    %esp,%ebp
  80174a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  80174d:	8d 45 10             	lea    0x10(%ebp),%eax
  801750:	83 c0 04             	add    $0x4,%eax
  801753:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801756:	8b 45 10             	mov    0x10(%ebp),%eax
  801759:	ff 75 f4             	pushl  -0xc(%ebp)
  80175c:	50                   	push   %eax
  80175d:	ff 75 0c             	pushl  0xc(%ebp)
  801760:	ff 75 08             	pushl  0x8(%ebp)
  801763:	e8 89 ff ff ff       	call   8016f1 <vsnprintf>
  801768:	83 c4 10             	add    $0x10,%esp
  80176b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  80176e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801771:	c9                   	leave  
  801772:	c3                   	ret    

00801773 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  801773:	55                   	push   %ebp
  801774:	89 e5                	mov    %esp,%ebp
  801776:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801779:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801780:	eb 06                	jmp    801788 <strlen+0x15>
		n++;
  801782:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801785:	ff 45 08             	incl   0x8(%ebp)
  801788:	8b 45 08             	mov    0x8(%ebp),%eax
  80178b:	8a 00                	mov    (%eax),%al
  80178d:	84 c0                	test   %al,%al
  80178f:	75 f1                	jne    801782 <strlen+0xf>
		n++;
	return n;
  801791:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801794:	c9                   	leave  
  801795:	c3                   	ret    

00801796 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801796:	55                   	push   %ebp
  801797:	89 e5                	mov    %esp,%ebp
  801799:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80179c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8017a3:	eb 09                	jmp    8017ae <strnlen+0x18>
		n++;
  8017a5:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8017a8:	ff 45 08             	incl   0x8(%ebp)
  8017ab:	ff 4d 0c             	decl   0xc(%ebp)
  8017ae:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8017b2:	74 09                	je     8017bd <strnlen+0x27>
  8017b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b7:	8a 00                	mov    (%eax),%al
  8017b9:	84 c0                	test   %al,%al
  8017bb:	75 e8                	jne    8017a5 <strnlen+0xf>
		n++;
	return n;
  8017bd:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8017c0:	c9                   	leave  
  8017c1:	c3                   	ret    

008017c2 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8017c2:	55                   	push   %ebp
  8017c3:	89 e5                	mov    %esp,%ebp
  8017c5:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8017c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8017cb:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8017ce:	90                   	nop
  8017cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d2:	8d 50 01             	lea    0x1(%eax),%edx
  8017d5:	89 55 08             	mov    %edx,0x8(%ebp)
  8017d8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017db:	8d 4a 01             	lea    0x1(%edx),%ecx
  8017de:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8017e1:	8a 12                	mov    (%edx),%dl
  8017e3:	88 10                	mov    %dl,(%eax)
  8017e5:	8a 00                	mov    (%eax),%al
  8017e7:	84 c0                	test   %al,%al
  8017e9:	75 e4                	jne    8017cf <strcpy+0xd>
		/* do nothing */;
	return ret;
  8017eb:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8017ee:	c9                   	leave  
  8017ef:	c3                   	ret    

008017f0 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8017f0:	55                   	push   %ebp
  8017f1:	89 e5                	mov    %esp,%ebp
  8017f3:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8017f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8017fc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801803:	eb 1f                	jmp    801824 <strncpy+0x34>
		*dst++ = *src;
  801805:	8b 45 08             	mov    0x8(%ebp),%eax
  801808:	8d 50 01             	lea    0x1(%eax),%edx
  80180b:	89 55 08             	mov    %edx,0x8(%ebp)
  80180e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801811:	8a 12                	mov    (%edx),%dl
  801813:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  801815:	8b 45 0c             	mov    0xc(%ebp),%eax
  801818:	8a 00                	mov    (%eax),%al
  80181a:	84 c0                	test   %al,%al
  80181c:	74 03                	je     801821 <strncpy+0x31>
			src++;
  80181e:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  801821:	ff 45 fc             	incl   -0x4(%ebp)
  801824:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801827:	3b 45 10             	cmp    0x10(%ebp),%eax
  80182a:	72 d9                	jb     801805 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  80182c:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80182f:	c9                   	leave  
  801830:	c3                   	ret    

00801831 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  801831:	55                   	push   %ebp
  801832:	89 e5                	mov    %esp,%ebp
  801834:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801837:	8b 45 08             	mov    0x8(%ebp),%eax
  80183a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  80183d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801841:	74 30                	je     801873 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  801843:	eb 16                	jmp    80185b <strlcpy+0x2a>
			*dst++ = *src++;
  801845:	8b 45 08             	mov    0x8(%ebp),%eax
  801848:	8d 50 01             	lea    0x1(%eax),%edx
  80184b:	89 55 08             	mov    %edx,0x8(%ebp)
  80184e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801851:	8d 4a 01             	lea    0x1(%edx),%ecx
  801854:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801857:	8a 12                	mov    (%edx),%dl
  801859:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  80185b:	ff 4d 10             	decl   0x10(%ebp)
  80185e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801862:	74 09                	je     80186d <strlcpy+0x3c>
  801864:	8b 45 0c             	mov    0xc(%ebp),%eax
  801867:	8a 00                	mov    (%eax),%al
  801869:	84 c0                	test   %al,%al
  80186b:	75 d8                	jne    801845 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  80186d:	8b 45 08             	mov    0x8(%ebp),%eax
  801870:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801873:	8b 55 08             	mov    0x8(%ebp),%edx
  801876:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801879:	29 c2                	sub    %eax,%edx
  80187b:	89 d0                	mov    %edx,%eax
}
  80187d:	c9                   	leave  
  80187e:	c3                   	ret    

0080187f <strcmp>:

int
strcmp(const char *p, const char *q)
{
  80187f:	55                   	push   %ebp
  801880:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801882:	eb 06                	jmp    80188a <strcmp+0xb>
		p++, q++;
  801884:	ff 45 08             	incl   0x8(%ebp)
  801887:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  80188a:	8b 45 08             	mov    0x8(%ebp),%eax
  80188d:	8a 00                	mov    (%eax),%al
  80188f:	84 c0                	test   %al,%al
  801891:	74 0e                	je     8018a1 <strcmp+0x22>
  801893:	8b 45 08             	mov    0x8(%ebp),%eax
  801896:	8a 10                	mov    (%eax),%dl
  801898:	8b 45 0c             	mov    0xc(%ebp),%eax
  80189b:	8a 00                	mov    (%eax),%al
  80189d:	38 c2                	cmp    %al,%dl
  80189f:	74 e3                	je     801884 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8018a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8018a4:	8a 00                	mov    (%eax),%al
  8018a6:	0f b6 d0             	movzbl %al,%edx
  8018a9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018ac:	8a 00                	mov    (%eax),%al
  8018ae:	0f b6 c0             	movzbl %al,%eax
  8018b1:	29 c2                	sub    %eax,%edx
  8018b3:	89 d0                	mov    %edx,%eax
}
  8018b5:	5d                   	pop    %ebp
  8018b6:	c3                   	ret    

008018b7 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8018b7:	55                   	push   %ebp
  8018b8:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8018ba:	eb 09                	jmp    8018c5 <strncmp+0xe>
		n--, p++, q++;
  8018bc:	ff 4d 10             	decl   0x10(%ebp)
  8018bf:	ff 45 08             	incl   0x8(%ebp)
  8018c2:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8018c5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018c9:	74 17                	je     8018e2 <strncmp+0x2b>
  8018cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8018ce:	8a 00                	mov    (%eax),%al
  8018d0:	84 c0                	test   %al,%al
  8018d2:	74 0e                	je     8018e2 <strncmp+0x2b>
  8018d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8018d7:	8a 10                	mov    (%eax),%dl
  8018d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018dc:	8a 00                	mov    (%eax),%al
  8018de:	38 c2                	cmp    %al,%dl
  8018e0:	74 da                	je     8018bc <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8018e2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018e6:	75 07                	jne    8018ef <strncmp+0x38>
		return 0;
  8018e8:	b8 00 00 00 00       	mov    $0x0,%eax
  8018ed:	eb 14                	jmp    801903 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8018ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8018f2:	8a 00                	mov    (%eax),%al
  8018f4:	0f b6 d0             	movzbl %al,%edx
  8018f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018fa:	8a 00                	mov    (%eax),%al
  8018fc:	0f b6 c0             	movzbl %al,%eax
  8018ff:	29 c2                	sub    %eax,%edx
  801901:	89 d0                	mov    %edx,%eax
}
  801903:	5d                   	pop    %ebp
  801904:	c3                   	ret    

00801905 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801905:	55                   	push   %ebp
  801906:	89 e5                	mov    %esp,%ebp
  801908:	83 ec 04             	sub    $0x4,%esp
  80190b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80190e:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801911:	eb 12                	jmp    801925 <strchr+0x20>
		if (*s == c)
  801913:	8b 45 08             	mov    0x8(%ebp),%eax
  801916:	8a 00                	mov    (%eax),%al
  801918:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80191b:	75 05                	jne    801922 <strchr+0x1d>
			return (char *) s;
  80191d:	8b 45 08             	mov    0x8(%ebp),%eax
  801920:	eb 11                	jmp    801933 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801922:	ff 45 08             	incl   0x8(%ebp)
  801925:	8b 45 08             	mov    0x8(%ebp),%eax
  801928:	8a 00                	mov    (%eax),%al
  80192a:	84 c0                	test   %al,%al
  80192c:	75 e5                	jne    801913 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  80192e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801933:	c9                   	leave  
  801934:	c3                   	ret    

00801935 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801935:	55                   	push   %ebp
  801936:	89 e5                	mov    %esp,%ebp
  801938:	83 ec 04             	sub    $0x4,%esp
  80193b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80193e:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801941:	eb 0d                	jmp    801950 <strfind+0x1b>
		if (*s == c)
  801943:	8b 45 08             	mov    0x8(%ebp),%eax
  801946:	8a 00                	mov    (%eax),%al
  801948:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80194b:	74 0e                	je     80195b <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  80194d:	ff 45 08             	incl   0x8(%ebp)
  801950:	8b 45 08             	mov    0x8(%ebp),%eax
  801953:	8a 00                	mov    (%eax),%al
  801955:	84 c0                	test   %al,%al
  801957:	75 ea                	jne    801943 <strfind+0xe>
  801959:	eb 01                	jmp    80195c <strfind+0x27>
		if (*s == c)
			break;
  80195b:	90                   	nop
	return (char *) s;
  80195c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80195f:	c9                   	leave  
  801960:	c3                   	ret    

00801961 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801961:	55                   	push   %ebp
  801962:	89 e5                	mov    %esp,%ebp
  801964:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801967:	8b 45 08             	mov    0x8(%ebp),%eax
  80196a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  80196d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801971:	76 63                	jbe    8019d6 <memset+0x75>
		uint64 data_block = c;
  801973:	8b 45 0c             	mov    0xc(%ebp),%eax
  801976:	99                   	cltd   
  801977:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80197a:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  80197d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801980:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801983:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801987:	c1 e0 08             	shl    $0x8,%eax
  80198a:	09 45 f0             	or     %eax,-0x10(%ebp)
  80198d:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801990:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801993:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801996:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  80199a:	c1 e0 10             	shl    $0x10,%eax
  80199d:	09 45 f0             	or     %eax,-0x10(%ebp)
  8019a0:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8019a3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019a6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8019a9:	89 c2                	mov    %eax,%edx
  8019ab:	b8 00 00 00 00       	mov    $0x0,%eax
  8019b0:	09 45 f0             	or     %eax,-0x10(%ebp)
  8019b3:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8019b6:	eb 18                	jmp    8019d0 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8019b8:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019bb:	8d 41 08             	lea    0x8(%ecx),%eax
  8019be:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8019c1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019c4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8019c7:	89 01                	mov    %eax,(%ecx)
  8019c9:	89 51 04             	mov    %edx,0x4(%ecx)
  8019cc:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8019d0:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8019d4:	77 e2                	ja     8019b8 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8019d6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8019da:	74 23                	je     8019ff <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8019dc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019df:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8019e2:	eb 0e                	jmp    8019f2 <memset+0x91>
			*p8++ = (uint8)c;
  8019e4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019e7:	8d 50 01             	lea    0x1(%eax),%edx
  8019ea:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8019ed:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019f0:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8019f2:	8b 45 10             	mov    0x10(%ebp),%eax
  8019f5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8019f8:	89 55 10             	mov    %edx,0x10(%ebp)
  8019fb:	85 c0                	test   %eax,%eax
  8019fd:	75 e5                	jne    8019e4 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8019ff:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801a02:	c9                   	leave  
  801a03:	c3                   	ret    

00801a04 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801a04:	55                   	push   %ebp
  801a05:	89 e5                	mov    %esp,%ebp
  801a07:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801a0a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a0d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801a10:	8b 45 08             	mov    0x8(%ebp),%eax
  801a13:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801a16:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801a1a:	76 24                	jbe    801a40 <memcpy+0x3c>
		while(n >= 8){
  801a1c:	eb 1c                	jmp    801a3a <memcpy+0x36>
			*d64 = *s64;
  801a1e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a21:	8b 50 04             	mov    0x4(%eax),%edx
  801a24:	8b 00                	mov    (%eax),%eax
  801a26:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801a29:	89 01                	mov    %eax,(%ecx)
  801a2b:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801a2e:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801a32:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801a36:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801a3a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801a3e:	77 de                	ja     801a1e <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801a40:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801a44:	74 31                	je     801a77 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801a46:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a49:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801a4c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a4f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801a52:	eb 16                	jmp    801a6a <memcpy+0x66>
			*d8++ = *s8++;
  801a54:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a57:	8d 50 01             	lea    0x1(%eax),%edx
  801a5a:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801a5d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801a60:	8d 4a 01             	lea    0x1(%edx),%ecx
  801a63:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801a66:	8a 12                	mov    (%edx),%dl
  801a68:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801a6a:	8b 45 10             	mov    0x10(%ebp),%eax
  801a6d:	8d 50 ff             	lea    -0x1(%eax),%edx
  801a70:	89 55 10             	mov    %edx,0x10(%ebp)
  801a73:	85 c0                	test   %eax,%eax
  801a75:	75 dd                	jne    801a54 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801a77:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801a7a:	c9                   	leave  
  801a7b:	c3                   	ret    

00801a7c <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801a7c:	55                   	push   %ebp
  801a7d:	89 e5                	mov    %esp,%ebp
  801a7f:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801a82:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a85:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801a88:	8b 45 08             	mov    0x8(%ebp),%eax
  801a8b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801a8e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a91:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801a94:	73 50                	jae    801ae6 <memmove+0x6a>
  801a96:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a99:	8b 45 10             	mov    0x10(%ebp),%eax
  801a9c:	01 d0                	add    %edx,%eax
  801a9e:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801aa1:	76 43                	jbe    801ae6 <memmove+0x6a>
		s += n;
  801aa3:	8b 45 10             	mov    0x10(%ebp),%eax
  801aa6:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801aa9:	8b 45 10             	mov    0x10(%ebp),%eax
  801aac:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801aaf:	eb 10                	jmp    801ac1 <memmove+0x45>
			*--d = *--s;
  801ab1:	ff 4d f8             	decl   -0x8(%ebp)
  801ab4:	ff 4d fc             	decl   -0x4(%ebp)
  801ab7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801aba:	8a 10                	mov    (%eax),%dl
  801abc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801abf:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801ac1:	8b 45 10             	mov    0x10(%ebp),%eax
  801ac4:	8d 50 ff             	lea    -0x1(%eax),%edx
  801ac7:	89 55 10             	mov    %edx,0x10(%ebp)
  801aca:	85 c0                	test   %eax,%eax
  801acc:	75 e3                	jne    801ab1 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801ace:	eb 23                	jmp    801af3 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801ad0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801ad3:	8d 50 01             	lea    0x1(%eax),%edx
  801ad6:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801ad9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801adc:	8d 4a 01             	lea    0x1(%edx),%ecx
  801adf:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801ae2:	8a 12                	mov    (%edx),%dl
  801ae4:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801ae6:	8b 45 10             	mov    0x10(%ebp),%eax
  801ae9:	8d 50 ff             	lea    -0x1(%eax),%edx
  801aec:	89 55 10             	mov    %edx,0x10(%ebp)
  801aef:	85 c0                	test   %eax,%eax
  801af1:	75 dd                	jne    801ad0 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801af3:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801af6:	c9                   	leave  
  801af7:	c3                   	ret    

00801af8 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801af8:	55                   	push   %ebp
  801af9:	89 e5                	mov    %esp,%ebp
  801afb:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801afe:	8b 45 08             	mov    0x8(%ebp),%eax
  801b01:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801b04:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b07:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801b0a:	eb 2a                	jmp    801b36 <memcmp+0x3e>
		if (*s1 != *s2)
  801b0c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801b0f:	8a 10                	mov    (%eax),%dl
  801b11:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b14:	8a 00                	mov    (%eax),%al
  801b16:	38 c2                	cmp    %al,%dl
  801b18:	74 16                	je     801b30 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801b1a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801b1d:	8a 00                	mov    (%eax),%al
  801b1f:	0f b6 d0             	movzbl %al,%edx
  801b22:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b25:	8a 00                	mov    (%eax),%al
  801b27:	0f b6 c0             	movzbl %al,%eax
  801b2a:	29 c2                	sub    %eax,%edx
  801b2c:	89 d0                	mov    %edx,%eax
  801b2e:	eb 18                	jmp    801b48 <memcmp+0x50>
		s1++, s2++;
  801b30:	ff 45 fc             	incl   -0x4(%ebp)
  801b33:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801b36:	8b 45 10             	mov    0x10(%ebp),%eax
  801b39:	8d 50 ff             	lea    -0x1(%eax),%edx
  801b3c:	89 55 10             	mov    %edx,0x10(%ebp)
  801b3f:	85 c0                	test   %eax,%eax
  801b41:	75 c9                	jne    801b0c <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801b43:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801b48:	c9                   	leave  
  801b49:	c3                   	ret    

00801b4a <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801b4a:	55                   	push   %ebp
  801b4b:	89 e5                	mov    %esp,%ebp
  801b4d:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801b50:	8b 55 08             	mov    0x8(%ebp),%edx
  801b53:	8b 45 10             	mov    0x10(%ebp),%eax
  801b56:	01 d0                	add    %edx,%eax
  801b58:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801b5b:	eb 15                	jmp    801b72 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801b5d:	8b 45 08             	mov    0x8(%ebp),%eax
  801b60:	8a 00                	mov    (%eax),%al
  801b62:	0f b6 d0             	movzbl %al,%edx
  801b65:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b68:	0f b6 c0             	movzbl %al,%eax
  801b6b:	39 c2                	cmp    %eax,%edx
  801b6d:	74 0d                	je     801b7c <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801b6f:	ff 45 08             	incl   0x8(%ebp)
  801b72:	8b 45 08             	mov    0x8(%ebp),%eax
  801b75:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801b78:	72 e3                	jb     801b5d <memfind+0x13>
  801b7a:	eb 01                	jmp    801b7d <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801b7c:	90                   	nop
	return (void *) s;
  801b7d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801b80:	c9                   	leave  
  801b81:	c3                   	ret    

00801b82 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801b82:	55                   	push   %ebp
  801b83:	89 e5                	mov    %esp,%ebp
  801b85:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801b88:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801b8f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801b96:	eb 03                	jmp    801b9b <strtol+0x19>
		s++;
  801b98:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801b9b:	8b 45 08             	mov    0x8(%ebp),%eax
  801b9e:	8a 00                	mov    (%eax),%al
  801ba0:	3c 20                	cmp    $0x20,%al
  801ba2:	74 f4                	je     801b98 <strtol+0x16>
  801ba4:	8b 45 08             	mov    0x8(%ebp),%eax
  801ba7:	8a 00                	mov    (%eax),%al
  801ba9:	3c 09                	cmp    $0x9,%al
  801bab:	74 eb                	je     801b98 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801bad:	8b 45 08             	mov    0x8(%ebp),%eax
  801bb0:	8a 00                	mov    (%eax),%al
  801bb2:	3c 2b                	cmp    $0x2b,%al
  801bb4:	75 05                	jne    801bbb <strtol+0x39>
		s++;
  801bb6:	ff 45 08             	incl   0x8(%ebp)
  801bb9:	eb 13                	jmp    801bce <strtol+0x4c>
	else if (*s == '-')
  801bbb:	8b 45 08             	mov    0x8(%ebp),%eax
  801bbe:	8a 00                	mov    (%eax),%al
  801bc0:	3c 2d                	cmp    $0x2d,%al
  801bc2:	75 0a                	jne    801bce <strtol+0x4c>
		s++, neg = 1;
  801bc4:	ff 45 08             	incl   0x8(%ebp)
  801bc7:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801bce:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801bd2:	74 06                	je     801bda <strtol+0x58>
  801bd4:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801bd8:	75 20                	jne    801bfa <strtol+0x78>
  801bda:	8b 45 08             	mov    0x8(%ebp),%eax
  801bdd:	8a 00                	mov    (%eax),%al
  801bdf:	3c 30                	cmp    $0x30,%al
  801be1:	75 17                	jne    801bfa <strtol+0x78>
  801be3:	8b 45 08             	mov    0x8(%ebp),%eax
  801be6:	40                   	inc    %eax
  801be7:	8a 00                	mov    (%eax),%al
  801be9:	3c 78                	cmp    $0x78,%al
  801beb:	75 0d                	jne    801bfa <strtol+0x78>
		s += 2, base = 16;
  801bed:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801bf1:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801bf8:	eb 28                	jmp    801c22 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801bfa:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801bfe:	75 15                	jne    801c15 <strtol+0x93>
  801c00:	8b 45 08             	mov    0x8(%ebp),%eax
  801c03:	8a 00                	mov    (%eax),%al
  801c05:	3c 30                	cmp    $0x30,%al
  801c07:	75 0c                	jne    801c15 <strtol+0x93>
		s++, base = 8;
  801c09:	ff 45 08             	incl   0x8(%ebp)
  801c0c:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801c13:	eb 0d                	jmp    801c22 <strtol+0xa0>
	else if (base == 0)
  801c15:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801c19:	75 07                	jne    801c22 <strtol+0xa0>
		base = 10;
  801c1b:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801c22:	8b 45 08             	mov    0x8(%ebp),%eax
  801c25:	8a 00                	mov    (%eax),%al
  801c27:	3c 2f                	cmp    $0x2f,%al
  801c29:	7e 19                	jle    801c44 <strtol+0xc2>
  801c2b:	8b 45 08             	mov    0x8(%ebp),%eax
  801c2e:	8a 00                	mov    (%eax),%al
  801c30:	3c 39                	cmp    $0x39,%al
  801c32:	7f 10                	jg     801c44 <strtol+0xc2>
			dig = *s - '0';
  801c34:	8b 45 08             	mov    0x8(%ebp),%eax
  801c37:	8a 00                	mov    (%eax),%al
  801c39:	0f be c0             	movsbl %al,%eax
  801c3c:	83 e8 30             	sub    $0x30,%eax
  801c3f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801c42:	eb 42                	jmp    801c86 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801c44:	8b 45 08             	mov    0x8(%ebp),%eax
  801c47:	8a 00                	mov    (%eax),%al
  801c49:	3c 60                	cmp    $0x60,%al
  801c4b:	7e 19                	jle    801c66 <strtol+0xe4>
  801c4d:	8b 45 08             	mov    0x8(%ebp),%eax
  801c50:	8a 00                	mov    (%eax),%al
  801c52:	3c 7a                	cmp    $0x7a,%al
  801c54:	7f 10                	jg     801c66 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801c56:	8b 45 08             	mov    0x8(%ebp),%eax
  801c59:	8a 00                	mov    (%eax),%al
  801c5b:	0f be c0             	movsbl %al,%eax
  801c5e:	83 e8 57             	sub    $0x57,%eax
  801c61:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801c64:	eb 20                	jmp    801c86 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801c66:	8b 45 08             	mov    0x8(%ebp),%eax
  801c69:	8a 00                	mov    (%eax),%al
  801c6b:	3c 40                	cmp    $0x40,%al
  801c6d:	7e 39                	jle    801ca8 <strtol+0x126>
  801c6f:	8b 45 08             	mov    0x8(%ebp),%eax
  801c72:	8a 00                	mov    (%eax),%al
  801c74:	3c 5a                	cmp    $0x5a,%al
  801c76:	7f 30                	jg     801ca8 <strtol+0x126>
			dig = *s - 'A' + 10;
  801c78:	8b 45 08             	mov    0x8(%ebp),%eax
  801c7b:	8a 00                	mov    (%eax),%al
  801c7d:	0f be c0             	movsbl %al,%eax
  801c80:	83 e8 37             	sub    $0x37,%eax
  801c83:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801c86:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c89:	3b 45 10             	cmp    0x10(%ebp),%eax
  801c8c:	7d 19                	jge    801ca7 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801c8e:	ff 45 08             	incl   0x8(%ebp)
  801c91:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801c94:	0f af 45 10          	imul   0x10(%ebp),%eax
  801c98:	89 c2                	mov    %eax,%edx
  801c9a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c9d:	01 d0                	add    %edx,%eax
  801c9f:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801ca2:	e9 7b ff ff ff       	jmp    801c22 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801ca7:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801ca8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801cac:	74 08                	je     801cb6 <strtol+0x134>
		*endptr = (char *) s;
  801cae:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cb1:	8b 55 08             	mov    0x8(%ebp),%edx
  801cb4:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801cb6:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801cba:	74 07                	je     801cc3 <strtol+0x141>
  801cbc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801cbf:	f7 d8                	neg    %eax
  801cc1:	eb 03                	jmp    801cc6 <strtol+0x144>
  801cc3:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801cc6:	c9                   	leave  
  801cc7:	c3                   	ret    

00801cc8 <ltostr>:

void
ltostr(long value, char *str)
{
  801cc8:	55                   	push   %ebp
  801cc9:	89 e5                	mov    %esp,%ebp
  801ccb:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801cce:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801cd5:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801cdc:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801ce0:	79 13                	jns    801cf5 <ltostr+0x2d>
	{
		neg = 1;
  801ce2:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801ce9:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cec:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801cef:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801cf2:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801cf5:	8b 45 08             	mov    0x8(%ebp),%eax
  801cf8:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801cfd:	99                   	cltd   
  801cfe:	f7 f9                	idiv   %ecx
  801d00:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801d03:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801d06:	8d 50 01             	lea    0x1(%eax),%edx
  801d09:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801d0c:	89 c2                	mov    %eax,%edx
  801d0e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d11:	01 d0                	add    %edx,%eax
  801d13:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801d16:	83 c2 30             	add    $0x30,%edx
  801d19:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801d1b:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801d1e:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801d23:	f7 e9                	imul   %ecx
  801d25:	c1 fa 02             	sar    $0x2,%edx
  801d28:	89 c8                	mov    %ecx,%eax
  801d2a:	c1 f8 1f             	sar    $0x1f,%eax
  801d2d:	29 c2                	sub    %eax,%edx
  801d2f:	89 d0                	mov    %edx,%eax
  801d31:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801d34:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801d38:	75 bb                	jne    801cf5 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801d3a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801d41:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801d44:	48                   	dec    %eax
  801d45:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801d48:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801d4c:	74 3d                	je     801d8b <ltostr+0xc3>
		start = 1 ;
  801d4e:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801d55:	eb 34                	jmp    801d8b <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801d57:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801d5a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d5d:	01 d0                	add    %edx,%eax
  801d5f:	8a 00                	mov    (%eax),%al
  801d61:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801d64:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801d67:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d6a:	01 c2                	add    %eax,%edx
  801d6c:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801d6f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d72:	01 c8                	add    %ecx,%eax
  801d74:	8a 00                	mov    (%eax),%al
  801d76:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801d78:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801d7b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d7e:	01 c2                	add    %eax,%edx
  801d80:	8a 45 eb             	mov    -0x15(%ebp),%al
  801d83:	88 02                	mov    %al,(%edx)
		start++ ;
  801d85:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801d88:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801d8b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d8e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801d91:	7c c4                	jl     801d57 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801d93:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801d96:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d99:	01 d0                	add    %edx,%eax
  801d9b:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801d9e:	90                   	nop
  801d9f:	c9                   	leave  
  801da0:	c3                   	ret    

00801da1 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801da1:	55                   	push   %ebp
  801da2:	89 e5                	mov    %esp,%ebp
  801da4:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801da7:	ff 75 08             	pushl  0x8(%ebp)
  801daa:	e8 c4 f9 ff ff       	call   801773 <strlen>
  801daf:	83 c4 04             	add    $0x4,%esp
  801db2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801db5:	ff 75 0c             	pushl  0xc(%ebp)
  801db8:	e8 b6 f9 ff ff       	call   801773 <strlen>
  801dbd:	83 c4 04             	add    $0x4,%esp
  801dc0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801dc3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801dca:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801dd1:	eb 17                	jmp    801dea <strcconcat+0x49>
		final[s] = str1[s] ;
  801dd3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801dd6:	8b 45 10             	mov    0x10(%ebp),%eax
  801dd9:	01 c2                	add    %eax,%edx
  801ddb:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801dde:	8b 45 08             	mov    0x8(%ebp),%eax
  801de1:	01 c8                	add    %ecx,%eax
  801de3:	8a 00                	mov    (%eax),%al
  801de5:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801de7:	ff 45 fc             	incl   -0x4(%ebp)
  801dea:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801ded:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801df0:	7c e1                	jl     801dd3 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801df2:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801df9:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801e00:	eb 1f                	jmp    801e21 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801e02:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801e05:	8d 50 01             	lea    0x1(%eax),%edx
  801e08:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801e0b:	89 c2                	mov    %eax,%edx
  801e0d:	8b 45 10             	mov    0x10(%ebp),%eax
  801e10:	01 c2                	add    %eax,%edx
  801e12:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801e15:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e18:	01 c8                	add    %ecx,%eax
  801e1a:	8a 00                	mov    (%eax),%al
  801e1c:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801e1e:	ff 45 f8             	incl   -0x8(%ebp)
  801e21:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801e24:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801e27:	7c d9                	jl     801e02 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801e29:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e2c:	8b 45 10             	mov    0x10(%ebp),%eax
  801e2f:	01 d0                	add    %edx,%eax
  801e31:	c6 00 00             	movb   $0x0,(%eax)
}
  801e34:	90                   	nop
  801e35:	c9                   	leave  
  801e36:	c3                   	ret    

00801e37 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801e37:	55                   	push   %ebp
  801e38:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801e3a:	8b 45 14             	mov    0x14(%ebp),%eax
  801e3d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801e43:	8b 45 14             	mov    0x14(%ebp),%eax
  801e46:	8b 00                	mov    (%eax),%eax
  801e48:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801e4f:	8b 45 10             	mov    0x10(%ebp),%eax
  801e52:	01 d0                	add    %edx,%eax
  801e54:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801e5a:	eb 0c                	jmp    801e68 <strsplit+0x31>
			*string++ = 0;
  801e5c:	8b 45 08             	mov    0x8(%ebp),%eax
  801e5f:	8d 50 01             	lea    0x1(%eax),%edx
  801e62:	89 55 08             	mov    %edx,0x8(%ebp)
  801e65:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801e68:	8b 45 08             	mov    0x8(%ebp),%eax
  801e6b:	8a 00                	mov    (%eax),%al
  801e6d:	84 c0                	test   %al,%al
  801e6f:	74 18                	je     801e89 <strsplit+0x52>
  801e71:	8b 45 08             	mov    0x8(%ebp),%eax
  801e74:	8a 00                	mov    (%eax),%al
  801e76:	0f be c0             	movsbl %al,%eax
  801e79:	50                   	push   %eax
  801e7a:	ff 75 0c             	pushl  0xc(%ebp)
  801e7d:	e8 83 fa ff ff       	call   801905 <strchr>
  801e82:	83 c4 08             	add    $0x8,%esp
  801e85:	85 c0                	test   %eax,%eax
  801e87:	75 d3                	jne    801e5c <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801e89:	8b 45 08             	mov    0x8(%ebp),%eax
  801e8c:	8a 00                	mov    (%eax),%al
  801e8e:	84 c0                	test   %al,%al
  801e90:	74 5a                	je     801eec <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801e92:	8b 45 14             	mov    0x14(%ebp),%eax
  801e95:	8b 00                	mov    (%eax),%eax
  801e97:	83 f8 0f             	cmp    $0xf,%eax
  801e9a:	75 07                	jne    801ea3 <strsplit+0x6c>
		{
			return 0;
  801e9c:	b8 00 00 00 00       	mov    $0x0,%eax
  801ea1:	eb 66                	jmp    801f09 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801ea3:	8b 45 14             	mov    0x14(%ebp),%eax
  801ea6:	8b 00                	mov    (%eax),%eax
  801ea8:	8d 48 01             	lea    0x1(%eax),%ecx
  801eab:	8b 55 14             	mov    0x14(%ebp),%edx
  801eae:	89 0a                	mov    %ecx,(%edx)
  801eb0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801eb7:	8b 45 10             	mov    0x10(%ebp),%eax
  801eba:	01 c2                	add    %eax,%edx
  801ebc:	8b 45 08             	mov    0x8(%ebp),%eax
  801ebf:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801ec1:	eb 03                	jmp    801ec6 <strsplit+0x8f>
			string++;
  801ec3:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801ec6:	8b 45 08             	mov    0x8(%ebp),%eax
  801ec9:	8a 00                	mov    (%eax),%al
  801ecb:	84 c0                	test   %al,%al
  801ecd:	74 8b                	je     801e5a <strsplit+0x23>
  801ecf:	8b 45 08             	mov    0x8(%ebp),%eax
  801ed2:	8a 00                	mov    (%eax),%al
  801ed4:	0f be c0             	movsbl %al,%eax
  801ed7:	50                   	push   %eax
  801ed8:	ff 75 0c             	pushl  0xc(%ebp)
  801edb:	e8 25 fa ff ff       	call   801905 <strchr>
  801ee0:	83 c4 08             	add    $0x8,%esp
  801ee3:	85 c0                	test   %eax,%eax
  801ee5:	74 dc                	je     801ec3 <strsplit+0x8c>
			string++;
	}
  801ee7:	e9 6e ff ff ff       	jmp    801e5a <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801eec:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801eed:	8b 45 14             	mov    0x14(%ebp),%eax
  801ef0:	8b 00                	mov    (%eax),%eax
  801ef2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ef9:	8b 45 10             	mov    0x10(%ebp),%eax
  801efc:	01 d0                	add    %edx,%eax
  801efe:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801f04:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801f09:	c9                   	leave  
  801f0a:	c3                   	ret    

00801f0b <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801f0b:	55                   	push   %ebp
  801f0c:	89 e5                	mov    %esp,%ebp
  801f0e:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801f11:	8b 45 08             	mov    0x8(%ebp),%eax
  801f14:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801f17:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801f1e:	eb 4a                	jmp    801f6a <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801f20:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801f23:	8b 45 08             	mov    0x8(%ebp),%eax
  801f26:	01 c2                	add    %eax,%edx
  801f28:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801f2b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f2e:	01 c8                	add    %ecx,%eax
  801f30:	8a 00                	mov    (%eax),%al
  801f32:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801f34:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801f37:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f3a:	01 d0                	add    %edx,%eax
  801f3c:	8a 00                	mov    (%eax),%al
  801f3e:	3c 40                	cmp    $0x40,%al
  801f40:	7e 25                	jle    801f67 <str2lower+0x5c>
  801f42:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801f45:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f48:	01 d0                	add    %edx,%eax
  801f4a:	8a 00                	mov    (%eax),%al
  801f4c:	3c 5a                	cmp    $0x5a,%al
  801f4e:	7f 17                	jg     801f67 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801f50:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801f53:	8b 45 08             	mov    0x8(%ebp),%eax
  801f56:	01 d0                	add    %edx,%eax
  801f58:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801f5b:	8b 55 08             	mov    0x8(%ebp),%edx
  801f5e:	01 ca                	add    %ecx,%edx
  801f60:	8a 12                	mov    (%edx),%dl
  801f62:	83 c2 20             	add    $0x20,%edx
  801f65:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801f67:	ff 45 fc             	incl   -0x4(%ebp)
  801f6a:	ff 75 0c             	pushl  0xc(%ebp)
  801f6d:	e8 01 f8 ff ff       	call   801773 <strlen>
  801f72:	83 c4 04             	add    $0x4,%esp
  801f75:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801f78:	7f a6                	jg     801f20 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801f7a:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801f7d:	c9                   	leave  
  801f7e:	c3                   	ret    

00801f7f <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801f7f:	55                   	push   %ebp
  801f80:	89 e5                	mov    %esp,%ebp
  801f82:	57                   	push   %edi
  801f83:	56                   	push   %esi
  801f84:	53                   	push   %ebx
  801f85:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801f88:	8b 45 08             	mov    0x8(%ebp),%eax
  801f8b:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f8e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801f91:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801f94:	8b 7d 18             	mov    0x18(%ebp),%edi
  801f97:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801f9a:	cd 30                	int    $0x30
  801f9c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801f9f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801fa2:	83 c4 10             	add    $0x10,%esp
  801fa5:	5b                   	pop    %ebx
  801fa6:	5e                   	pop    %esi
  801fa7:	5f                   	pop    %edi
  801fa8:	5d                   	pop    %ebp
  801fa9:	c3                   	ret    

00801faa <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801faa:	55                   	push   %ebp
  801fab:	89 e5                	mov    %esp,%ebp
  801fad:	83 ec 04             	sub    $0x4,%esp
  801fb0:	8b 45 10             	mov    0x10(%ebp),%eax
  801fb3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801fb6:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801fb9:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801fbd:	8b 45 08             	mov    0x8(%ebp),%eax
  801fc0:	6a 00                	push   $0x0
  801fc2:	51                   	push   %ecx
  801fc3:	52                   	push   %edx
  801fc4:	ff 75 0c             	pushl  0xc(%ebp)
  801fc7:	50                   	push   %eax
  801fc8:	6a 00                	push   $0x0
  801fca:	e8 b0 ff ff ff       	call   801f7f <syscall>
  801fcf:	83 c4 18             	add    $0x18,%esp
}
  801fd2:	90                   	nop
  801fd3:	c9                   	leave  
  801fd4:	c3                   	ret    

00801fd5 <sys_cgetc>:

int
sys_cgetc(void)
{
  801fd5:	55                   	push   %ebp
  801fd6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801fd8:	6a 00                	push   $0x0
  801fda:	6a 00                	push   $0x0
  801fdc:	6a 00                	push   $0x0
  801fde:	6a 00                	push   $0x0
  801fe0:	6a 00                	push   $0x0
  801fe2:	6a 02                	push   $0x2
  801fe4:	e8 96 ff ff ff       	call   801f7f <syscall>
  801fe9:	83 c4 18             	add    $0x18,%esp
}
  801fec:	c9                   	leave  
  801fed:	c3                   	ret    

00801fee <sys_lock_cons>:

void sys_lock_cons(void)
{
  801fee:	55                   	push   %ebp
  801fef:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801ff1:	6a 00                	push   $0x0
  801ff3:	6a 00                	push   $0x0
  801ff5:	6a 00                	push   $0x0
  801ff7:	6a 00                	push   $0x0
  801ff9:	6a 00                	push   $0x0
  801ffb:	6a 03                	push   $0x3
  801ffd:	e8 7d ff ff ff       	call   801f7f <syscall>
  802002:	83 c4 18             	add    $0x18,%esp
}
  802005:	90                   	nop
  802006:	c9                   	leave  
  802007:	c3                   	ret    

00802008 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  802008:	55                   	push   %ebp
  802009:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80200b:	6a 00                	push   $0x0
  80200d:	6a 00                	push   $0x0
  80200f:	6a 00                	push   $0x0
  802011:	6a 00                	push   $0x0
  802013:	6a 00                	push   $0x0
  802015:	6a 04                	push   $0x4
  802017:	e8 63 ff ff ff       	call   801f7f <syscall>
  80201c:	83 c4 18             	add    $0x18,%esp
}
  80201f:	90                   	nop
  802020:	c9                   	leave  
  802021:	c3                   	ret    

00802022 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802022:	55                   	push   %ebp
  802023:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  802025:	8b 55 0c             	mov    0xc(%ebp),%edx
  802028:	8b 45 08             	mov    0x8(%ebp),%eax
  80202b:	6a 00                	push   $0x0
  80202d:	6a 00                	push   $0x0
  80202f:	6a 00                	push   $0x0
  802031:	52                   	push   %edx
  802032:	50                   	push   %eax
  802033:	6a 08                	push   $0x8
  802035:	e8 45 ff ff ff       	call   801f7f <syscall>
  80203a:	83 c4 18             	add    $0x18,%esp
}
  80203d:	c9                   	leave  
  80203e:	c3                   	ret    

0080203f <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80203f:	55                   	push   %ebp
  802040:	89 e5                	mov    %esp,%ebp
  802042:	56                   	push   %esi
  802043:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  802044:	8b 75 18             	mov    0x18(%ebp),%esi
  802047:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80204a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80204d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802050:	8b 45 08             	mov    0x8(%ebp),%eax
  802053:	56                   	push   %esi
  802054:	53                   	push   %ebx
  802055:	51                   	push   %ecx
  802056:	52                   	push   %edx
  802057:	50                   	push   %eax
  802058:	6a 09                	push   $0x9
  80205a:	e8 20 ff ff ff       	call   801f7f <syscall>
  80205f:	83 c4 18             	add    $0x18,%esp
}
  802062:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802065:	5b                   	pop    %ebx
  802066:	5e                   	pop    %esi
  802067:	5d                   	pop    %ebp
  802068:	c3                   	ret    

00802069 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  802069:	55                   	push   %ebp
  80206a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80206c:	6a 00                	push   $0x0
  80206e:	6a 00                	push   $0x0
  802070:	6a 00                	push   $0x0
  802072:	6a 00                	push   $0x0
  802074:	ff 75 08             	pushl  0x8(%ebp)
  802077:	6a 0a                	push   $0xa
  802079:	e8 01 ff ff ff       	call   801f7f <syscall>
  80207e:	83 c4 18             	add    $0x18,%esp
}
  802081:	c9                   	leave  
  802082:	c3                   	ret    

00802083 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802083:	55                   	push   %ebp
  802084:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802086:	6a 00                	push   $0x0
  802088:	6a 00                	push   $0x0
  80208a:	6a 00                	push   $0x0
  80208c:	ff 75 0c             	pushl  0xc(%ebp)
  80208f:	ff 75 08             	pushl  0x8(%ebp)
  802092:	6a 0b                	push   $0xb
  802094:	e8 e6 fe ff ff       	call   801f7f <syscall>
  802099:	83 c4 18             	add    $0x18,%esp
}
  80209c:	c9                   	leave  
  80209d:	c3                   	ret    

0080209e <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80209e:	55                   	push   %ebp
  80209f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8020a1:	6a 00                	push   $0x0
  8020a3:	6a 00                	push   $0x0
  8020a5:	6a 00                	push   $0x0
  8020a7:	6a 00                	push   $0x0
  8020a9:	6a 00                	push   $0x0
  8020ab:	6a 0c                	push   $0xc
  8020ad:	e8 cd fe ff ff       	call   801f7f <syscall>
  8020b2:	83 c4 18             	add    $0x18,%esp
}
  8020b5:	c9                   	leave  
  8020b6:	c3                   	ret    

008020b7 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8020b7:	55                   	push   %ebp
  8020b8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8020ba:	6a 00                	push   $0x0
  8020bc:	6a 00                	push   $0x0
  8020be:	6a 00                	push   $0x0
  8020c0:	6a 00                	push   $0x0
  8020c2:	6a 00                	push   $0x0
  8020c4:	6a 0d                	push   $0xd
  8020c6:	e8 b4 fe ff ff       	call   801f7f <syscall>
  8020cb:	83 c4 18             	add    $0x18,%esp
}
  8020ce:	c9                   	leave  
  8020cf:	c3                   	ret    

008020d0 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8020d0:	55                   	push   %ebp
  8020d1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8020d3:	6a 00                	push   $0x0
  8020d5:	6a 00                	push   $0x0
  8020d7:	6a 00                	push   $0x0
  8020d9:	6a 00                	push   $0x0
  8020db:	6a 00                	push   $0x0
  8020dd:	6a 0e                	push   $0xe
  8020df:	e8 9b fe ff ff       	call   801f7f <syscall>
  8020e4:	83 c4 18             	add    $0x18,%esp
}
  8020e7:	c9                   	leave  
  8020e8:	c3                   	ret    

008020e9 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8020e9:	55                   	push   %ebp
  8020ea:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8020ec:	6a 00                	push   $0x0
  8020ee:	6a 00                	push   $0x0
  8020f0:	6a 00                	push   $0x0
  8020f2:	6a 00                	push   $0x0
  8020f4:	6a 00                	push   $0x0
  8020f6:	6a 0f                	push   $0xf
  8020f8:	e8 82 fe ff ff       	call   801f7f <syscall>
  8020fd:	83 c4 18             	add    $0x18,%esp
}
  802100:	c9                   	leave  
  802101:	c3                   	ret    

00802102 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802102:	55                   	push   %ebp
  802103:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802105:	6a 00                	push   $0x0
  802107:	6a 00                	push   $0x0
  802109:	6a 00                	push   $0x0
  80210b:	6a 00                	push   $0x0
  80210d:	ff 75 08             	pushl  0x8(%ebp)
  802110:	6a 10                	push   $0x10
  802112:	e8 68 fe ff ff       	call   801f7f <syscall>
  802117:	83 c4 18             	add    $0x18,%esp
}
  80211a:	c9                   	leave  
  80211b:	c3                   	ret    

0080211c <sys_scarce_memory>:

void sys_scarce_memory()
{
  80211c:	55                   	push   %ebp
  80211d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80211f:	6a 00                	push   $0x0
  802121:	6a 00                	push   $0x0
  802123:	6a 00                	push   $0x0
  802125:	6a 00                	push   $0x0
  802127:	6a 00                	push   $0x0
  802129:	6a 11                	push   $0x11
  80212b:	e8 4f fe ff ff       	call   801f7f <syscall>
  802130:	83 c4 18             	add    $0x18,%esp
}
  802133:	90                   	nop
  802134:	c9                   	leave  
  802135:	c3                   	ret    

00802136 <sys_cputc>:

void
sys_cputc(const char c)
{
  802136:	55                   	push   %ebp
  802137:	89 e5                	mov    %esp,%ebp
  802139:	83 ec 04             	sub    $0x4,%esp
  80213c:	8b 45 08             	mov    0x8(%ebp),%eax
  80213f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802142:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802146:	6a 00                	push   $0x0
  802148:	6a 00                	push   $0x0
  80214a:	6a 00                	push   $0x0
  80214c:	6a 00                	push   $0x0
  80214e:	50                   	push   %eax
  80214f:	6a 01                	push   $0x1
  802151:	e8 29 fe ff ff       	call   801f7f <syscall>
  802156:	83 c4 18             	add    $0x18,%esp
}
  802159:	90                   	nop
  80215a:	c9                   	leave  
  80215b:	c3                   	ret    

0080215c <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80215c:	55                   	push   %ebp
  80215d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80215f:	6a 00                	push   $0x0
  802161:	6a 00                	push   $0x0
  802163:	6a 00                	push   $0x0
  802165:	6a 00                	push   $0x0
  802167:	6a 00                	push   $0x0
  802169:	6a 14                	push   $0x14
  80216b:	e8 0f fe ff ff       	call   801f7f <syscall>
  802170:	83 c4 18             	add    $0x18,%esp
}
  802173:	90                   	nop
  802174:	c9                   	leave  
  802175:	c3                   	ret    

00802176 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802176:	55                   	push   %ebp
  802177:	89 e5                	mov    %esp,%ebp
  802179:	83 ec 04             	sub    $0x4,%esp
  80217c:	8b 45 10             	mov    0x10(%ebp),%eax
  80217f:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802182:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802185:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802189:	8b 45 08             	mov    0x8(%ebp),%eax
  80218c:	6a 00                	push   $0x0
  80218e:	51                   	push   %ecx
  80218f:	52                   	push   %edx
  802190:	ff 75 0c             	pushl  0xc(%ebp)
  802193:	50                   	push   %eax
  802194:	6a 15                	push   $0x15
  802196:	e8 e4 fd ff ff       	call   801f7f <syscall>
  80219b:	83 c4 18             	add    $0x18,%esp
}
  80219e:	c9                   	leave  
  80219f:	c3                   	ret    

008021a0 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8021a0:	55                   	push   %ebp
  8021a1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8021a3:	8b 55 10             	mov    0x10(%ebp),%edx
  8021a6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8021a9:	6a 00                	push   $0x0
  8021ab:	6a 00                	push   $0x0
  8021ad:	52                   	push   %edx
  8021ae:	50                   	push   %eax
  8021af:	ff 75 08             	pushl  0x8(%ebp)
  8021b2:	6a 16                	push   $0x16
  8021b4:	e8 c6 fd ff ff       	call   801f7f <syscall>
  8021b9:	83 c4 18             	add    $0x18,%esp
}
  8021bc:	c9                   	leave  
  8021bd:	c3                   	ret    

008021be <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8021be:	55                   	push   %ebp
  8021bf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8021c1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8021c7:	6a 00                	push   $0x0
  8021c9:	6a 00                	push   $0x0
  8021cb:	6a 00                	push   $0x0
  8021cd:	52                   	push   %edx
  8021ce:	50                   	push   %eax
  8021cf:	6a 17                	push   $0x17
  8021d1:	e8 a9 fd ff ff       	call   801f7f <syscall>
  8021d6:	83 c4 18             	add    $0x18,%esp
}
  8021d9:	c9                   	leave  
  8021da:	c3                   	ret    

008021db <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8021db:	55                   	push   %ebp
  8021dc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8021de:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8021e4:	6a 00                	push   $0x0
  8021e6:	6a 00                	push   $0x0
  8021e8:	6a 00                	push   $0x0
  8021ea:	52                   	push   %edx
  8021eb:	50                   	push   %eax
  8021ec:	6a 18                	push   $0x18
  8021ee:	e8 8c fd ff ff       	call   801f7f <syscall>
  8021f3:	83 c4 18             	add    $0x18,%esp
}
  8021f6:	c9                   	leave  
  8021f7:	c3                   	ret    

008021f8 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8021f8:	55                   	push   %ebp
  8021f9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8021fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8021fe:	6a 00                	push   $0x0
  802200:	ff 75 14             	pushl  0x14(%ebp)
  802203:	ff 75 10             	pushl  0x10(%ebp)
  802206:	ff 75 0c             	pushl  0xc(%ebp)
  802209:	50                   	push   %eax
  80220a:	6a 19                	push   $0x19
  80220c:	e8 6e fd ff ff       	call   801f7f <syscall>
  802211:	83 c4 18             	add    $0x18,%esp
}
  802214:	c9                   	leave  
  802215:	c3                   	ret    

00802216 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802216:	55                   	push   %ebp
  802217:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802219:	8b 45 08             	mov    0x8(%ebp),%eax
  80221c:	6a 00                	push   $0x0
  80221e:	6a 00                	push   $0x0
  802220:	6a 00                	push   $0x0
  802222:	6a 00                	push   $0x0
  802224:	50                   	push   %eax
  802225:	6a 1a                	push   $0x1a
  802227:	e8 53 fd ff ff       	call   801f7f <syscall>
  80222c:	83 c4 18             	add    $0x18,%esp
}
  80222f:	90                   	nop
  802230:	c9                   	leave  
  802231:	c3                   	ret    

00802232 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802232:	55                   	push   %ebp
  802233:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802235:	8b 45 08             	mov    0x8(%ebp),%eax
  802238:	6a 00                	push   $0x0
  80223a:	6a 00                	push   $0x0
  80223c:	6a 00                	push   $0x0
  80223e:	6a 00                	push   $0x0
  802240:	50                   	push   %eax
  802241:	6a 1b                	push   $0x1b
  802243:	e8 37 fd ff ff       	call   801f7f <syscall>
  802248:	83 c4 18             	add    $0x18,%esp
}
  80224b:	c9                   	leave  
  80224c:	c3                   	ret    

0080224d <sys_getenvid>:

int32 sys_getenvid(void)
{
  80224d:	55                   	push   %ebp
  80224e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802250:	6a 00                	push   $0x0
  802252:	6a 00                	push   $0x0
  802254:	6a 00                	push   $0x0
  802256:	6a 00                	push   $0x0
  802258:	6a 00                	push   $0x0
  80225a:	6a 05                	push   $0x5
  80225c:	e8 1e fd ff ff       	call   801f7f <syscall>
  802261:	83 c4 18             	add    $0x18,%esp
}
  802264:	c9                   	leave  
  802265:	c3                   	ret    

00802266 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802266:	55                   	push   %ebp
  802267:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802269:	6a 00                	push   $0x0
  80226b:	6a 00                	push   $0x0
  80226d:	6a 00                	push   $0x0
  80226f:	6a 00                	push   $0x0
  802271:	6a 00                	push   $0x0
  802273:	6a 06                	push   $0x6
  802275:	e8 05 fd ff ff       	call   801f7f <syscall>
  80227a:	83 c4 18             	add    $0x18,%esp
}
  80227d:	c9                   	leave  
  80227e:	c3                   	ret    

0080227f <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80227f:	55                   	push   %ebp
  802280:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802282:	6a 00                	push   $0x0
  802284:	6a 00                	push   $0x0
  802286:	6a 00                	push   $0x0
  802288:	6a 00                	push   $0x0
  80228a:	6a 00                	push   $0x0
  80228c:	6a 07                	push   $0x7
  80228e:	e8 ec fc ff ff       	call   801f7f <syscall>
  802293:	83 c4 18             	add    $0x18,%esp
}
  802296:	c9                   	leave  
  802297:	c3                   	ret    

00802298 <sys_exit_env>:


void sys_exit_env(void)
{
  802298:	55                   	push   %ebp
  802299:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80229b:	6a 00                	push   $0x0
  80229d:	6a 00                	push   $0x0
  80229f:	6a 00                	push   $0x0
  8022a1:	6a 00                	push   $0x0
  8022a3:	6a 00                	push   $0x0
  8022a5:	6a 1c                	push   $0x1c
  8022a7:	e8 d3 fc ff ff       	call   801f7f <syscall>
  8022ac:	83 c4 18             	add    $0x18,%esp
}
  8022af:	90                   	nop
  8022b0:	c9                   	leave  
  8022b1:	c3                   	ret    

008022b2 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8022b2:	55                   	push   %ebp
  8022b3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8022b5:	6a 00                	push   $0x0
  8022b7:	6a 00                	push   $0x0
  8022b9:	ff 75 10             	pushl  0x10(%ebp)
  8022bc:	ff 75 0c             	pushl  0xc(%ebp)
  8022bf:	ff 75 08             	pushl  0x8(%ebp)
  8022c2:	6a 13                	push   $0x13
  8022c4:	e8 b6 fc ff ff       	call   801f7f <syscall>
  8022c9:	83 c4 18             	add    $0x18,%esp
	return ;
  8022cc:	90                   	nop
}
  8022cd:	c9                   	leave  
  8022ce:	c3                   	ret    

008022cf <sys_rcr2>:
uint32 sys_rcr2()
{
  8022cf:	55                   	push   %ebp
  8022d0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8022d2:	6a 00                	push   $0x0
  8022d4:	6a 00                	push   $0x0
  8022d6:	6a 00                	push   $0x0
  8022d8:	6a 00                	push   $0x0
  8022da:	6a 00                	push   $0x0
  8022dc:	6a 1e                	push   $0x1e
  8022de:	e8 9c fc ff ff       	call   801f7f <syscall>
  8022e3:	83 c4 18             	add    $0x18,%esp
}
  8022e6:	c9                   	leave  
  8022e7:	c3                   	ret    

008022e8 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8022e8:	55                   	push   %ebp
  8022e9:	89 e5                	mov    %esp,%ebp
  8022eb:	83 ec 04             	sub    $0x4,%esp
  8022ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8022f1:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8022f4:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8022f8:	6a 00                	push   $0x0
  8022fa:	6a 00                	push   $0x0
  8022fc:	6a 00                	push   $0x0
  8022fe:	6a 00                	push   $0x0
  802300:	50                   	push   %eax
  802301:	6a 1f                	push   $0x1f
  802303:	e8 77 fc ff ff       	call   801f7f <syscall>
  802308:	83 c4 18             	add    $0x18,%esp
	return ;
  80230b:	90                   	nop
}
  80230c:	c9                   	leave  
  80230d:	c3                   	ret    

0080230e <rsttst>:
void rsttst()
{
  80230e:	55                   	push   %ebp
  80230f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802311:	6a 00                	push   $0x0
  802313:	6a 00                	push   $0x0
  802315:	6a 00                	push   $0x0
  802317:	6a 00                	push   $0x0
  802319:	6a 00                	push   $0x0
  80231b:	6a 21                	push   $0x21
  80231d:	e8 5d fc ff ff       	call   801f7f <syscall>
  802322:	83 c4 18             	add    $0x18,%esp
	return ;
  802325:	90                   	nop
}
  802326:	c9                   	leave  
  802327:	c3                   	ret    

00802328 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802328:	55                   	push   %ebp
  802329:	89 e5                	mov    %esp,%ebp
  80232b:	83 ec 04             	sub    $0x4,%esp
  80232e:	8b 45 14             	mov    0x14(%ebp),%eax
  802331:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802334:	8b 55 18             	mov    0x18(%ebp),%edx
  802337:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80233b:	52                   	push   %edx
  80233c:	50                   	push   %eax
  80233d:	ff 75 10             	pushl  0x10(%ebp)
  802340:	ff 75 0c             	pushl  0xc(%ebp)
  802343:	ff 75 08             	pushl  0x8(%ebp)
  802346:	6a 20                	push   $0x20
  802348:	e8 32 fc ff ff       	call   801f7f <syscall>
  80234d:	83 c4 18             	add    $0x18,%esp
	return ;
  802350:	90                   	nop
}
  802351:	c9                   	leave  
  802352:	c3                   	ret    

00802353 <chktst>:
void chktst(uint32 n)
{
  802353:	55                   	push   %ebp
  802354:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802356:	6a 00                	push   $0x0
  802358:	6a 00                	push   $0x0
  80235a:	6a 00                	push   $0x0
  80235c:	6a 00                	push   $0x0
  80235e:	ff 75 08             	pushl  0x8(%ebp)
  802361:	6a 22                	push   $0x22
  802363:	e8 17 fc ff ff       	call   801f7f <syscall>
  802368:	83 c4 18             	add    $0x18,%esp
	return ;
  80236b:	90                   	nop
}
  80236c:	c9                   	leave  
  80236d:	c3                   	ret    

0080236e <inctst>:

void inctst()
{
  80236e:	55                   	push   %ebp
  80236f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802371:	6a 00                	push   $0x0
  802373:	6a 00                	push   $0x0
  802375:	6a 00                	push   $0x0
  802377:	6a 00                	push   $0x0
  802379:	6a 00                	push   $0x0
  80237b:	6a 23                	push   $0x23
  80237d:	e8 fd fb ff ff       	call   801f7f <syscall>
  802382:	83 c4 18             	add    $0x18,%esp
	return ;
  802385:	90                   	nop
}
  802386:	c9                   	leave  
  802387:	c3                   	ret    

00802388 <gettst>:
uint32 gettst()
{
  802388:	55                   	push   %ebp
  802389:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80238b:	6a 00                	push   $0x0
  80238d:	6a 00                	push   $0x0
  80238f:	6a 00                	push   $0x0
  802391:	6a 00                	push   $0x0
  802393:	6a 00                	push   $0x0
  802395:	6a 24                	push   $0x24
  802397:	e8 e3 fb ff ff       	call   801f7f <syscall>
  80239c:	83 c4 18             	add    $0x18,%esp
}
  80239f:	c9                   	leave  
  8023a0:	c3                   	ret    

008023a1 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8023a1:	55                   	push   %ebp
  8023a2:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8023a4:	6a 00                	push   $0x0
  8023a6:	6a 00                	push   $0x0
  8023a8:	6a 00                	push   $0x0
  8023aa:	6a 00                	push   $0x0
  8023ac:	6a 00                	push   $0x0
  8023ae:	6a 25                	push   $0x25
  8023b0:	e8 ca fb ff ff       	call   801f7f <syscall>
  8023b5:	83 c4 18             	add    $0x18,%esp
  8023b8:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  8023bd:	a1 48 40 80 00       	mov    0x804048,%eax
}
  8023c2:	c9                   	leave  
  8023c3:	c3                   	ret    

008023c4 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8023c4:	55                   	push   %ebp
  8023c5:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8023c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8023ca:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8023cf:	6a 00                	push   $0x0
  8023d1:	6a 00                	push   $0x0
  8023d3:	6a 00                	push   $0x0
  8023d5:	6a 00                	push   $0x0
  8023d7:	ff 75 08             	pushl  0x8(%ebp)
  8023da:	6a 26                	push   $0x26
  8023dc:	e8 9e fb ff ff       	call   801f7f <syscall>
  8023e1:	83 c4 18             	add    $0x18,%esp
	return ;
  8023e4:	90                   	nop
}
  8023e5:	c9                   	leave  
  8023e6:	c3                   	ret    

008023e7 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8023e7:	55                   	push   %ebp
  8023e8:	89 e5                	mov    %esp,%ebp
  8023ea:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8023eb:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8023ee:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8023f1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8023f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8023f7:	6a 00                	push   $0x0
  8023f9:	53                   	push   %ebx
  8023fa:	51                   	push   %ecx
  8023fb:	52                   	push   %edx
  8023fc:	50                   	push   %eax
  8023fd:	6a 27                	push   $0x27
  8023ff:	e8 7b fb ff ff       	call   801f7f <syscall>
  802404:	83 c4 18             	add    $0x18,%esp
}
  802407:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80240a:	c9                   	leave  
  80240b:	c3                   	ret    

0080240c <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80240c:	55                   	push   %ebp
  80240d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80240f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802412:	8b 45 08             	mov    0x8(%ebp),%eax
  802415:	6a 00                	push   $0x0
  802417:	6a 00                	push   $0x0
  802419:	6a 00                	push   $0x0
  80241b:	52                   	push   %edx
  80241c:	50                   	push   %eax
  80241d:	6a 28                	push   $0x28
  80241f:	e8 5b fb ff ff       	call   801f7f <syscall>
  802424:	83 c4 18             	add    $0x18,%esp
}
  802427:	c9                   	leave  
  802428:	c3                   	ret    

00802429 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802429:	55                   	push   %ebp
  80242a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80242c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80242f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802432:	8b 45 08             	mov    0x8(%ebp),%eax
  802435:	6a 00                	push   $0x0
  802437:	51                   	push   %ecx
  802438:	ff 75 10             	pushl  0x10(%ebp)
  80243b:	52                   	push   %edx
  80243c:	50                   	push   %eax
  80243d:	6a 29                	push   $0x29
  80243f:	e8 3b fb ff ff       	call   801f7f <syscall>
  802444:	83 c4 18             	add    $0x18,%esp
}
  802447:	c9                   	leave  
  802448:	c3                   	ret    

00802449 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802449:	55                   	push   %ebp
  80244a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80244c:	6a 00                	push   $0x0
  80244e:	6a 00                	push   $0x0
  802450:	ff 75 10             	pushl  0x10(%ebp)
  802453:	ff 75 0c             	pushl  0xc(%ebp)
  802456:	ff 75 08             	pushl  0x8(%ebp)
  802459:	6a 12                	push   $0x12
  80245b:	e8 1f fb ff ff       	call   801f7f <syscall>
  802460:	83 c4 18             	add    $0x18,%esp
	return ;
  802463:	90                   	nop
}
  802464:	c9                   	leave  
  802465:	c3                   	ret    

00802466 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802466:	55                   	push   %ebp
  802467:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802469:	8b 55 0c             	mov    0xc(%ebp),%edx
  80246c:	8b 45 08             	mov    0x8(%ebp),%eax
  80246f:	6a 00                	push   $0x0
  802471:	6a 00                	push   $0x0
  802473:	6a 00                	push   $0x0
  802475:	52                   	push   %edx
  802476:	50                   	push   %eax
  802477:	6a 2a                	push   $0x2a
  802479:	e8 01 fb ff ff       	call   801f7f <syscall>
  80247e:	83 c4 18             	add    $0x18,%esp
	return;
  802481:	90                   	nop
}
  802482:	c9                   	leave  
  802483:	c3                   	ret    

00802484 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802484:	55                   	push   %ebp
  802485:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802487:	6a 00                	push   $0x0
  802489:	6a 00                	push   $0x0
  80248b:	6a 00                	push   $0x0
  80248d:	6a 00                	push   $0x0
  80248f:	6a 00                	push   $0x0
  802491:	6a 2b                	push   $0x2b
  802493:	e8 e7 fa ff ff       	call   801f7f <syscall>
  802498:	83 c4 18             	add    $0x18,%esp
}
  80249b:	c9                   	leave  
  80249c:	c3                   	ret    

0080249d <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  80249d:	55                   	push   %ebp
  80249e:	89 e5                	mov    %esp,%ebp
  8024a0:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8024a3:	83 ec 04             	sub    $0x4,%esp
  8024a6:	68 08 37 80 00       	push   $0x803708
  8024ab:	68 0a 01 00 00       	push   $0x10a
  8024b0:	68 18 37 80 00       	push   $0x803718
  8024b5:	e8 12 e9 ff ff       	call   800dcc <_panic>

008024ba <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8024ba:	55                   	push   %ebp
  8024bb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8024bd:	6a 00                	push   $0x0
  8024bf:	6a 00                	push   $0x0
  8024c1:	6a 00                	push   $0x0
  8024c3:	ff 75 0c             	pushl  0xc(%ebp)
  8024c6:	ff 75 08             	pushl  0x8(%ebp)
  8024c9:	6a 33                	push   $0x33
  8024cb:	e8 af fa ff ff       	call   801f7f <syscall>
  8024d0:	83 c4 18             	add    $0x18,%esp
	return;
  8024d3:	90                   	nop
}
  8024d4:	c9                   	leave  
  8024d5:	c3                   	ret    

008024d6 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8024d6:	55                   	push   %ebp
  8024d7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8024d9:	6a 00                	push   $0x0
  8024db:	6a 00                	push   $0x0
  8024dd:	6a 00                	push   $0x0
  8024df:	ff 75 0c             	pushl  0xc(%ebp)
  8024e2:	ff 75 08             	pushl  0x8(%ebp)
  8024e5:	6a 34                	push   $0x34
  8024e7:	e8 93 fa ff ff       	call   801f7f <syscall>
  8024ec:	83 c4 18             	add    $0x18,%esp
	return ;
  8024ef:	90                   	nop
}
  8024f0:	c9                   	leave  
  8024f1:	c3                   	ret    

008024f2 <ipc_create_data_message>:
#include<inc/error.h>

/********************/
/*User IPC Functions*/
/********************/
int ipc_create_data_message(uint8 *data, uint16 length, struct Message *msg) {
  8024f2:	55                   	push   %ebp
  8024f3:	89 e5                	mov    %esp,%ebp
  8024f5:	83 ec 14             	sub    $0x14,%esp
  8024f8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024fb:	66 89 45 ec          	mov    %ax,-0x14(%ebp)
	//TODO: [PROJECT'26.IM#4] IPC#1 - [1] ipc_create_data_message
	//Your code is here
	//Comment the following line
	//panic("ipc_create_data_message() is not implemented yet...!!");
	//Note: msg is a return param (passed by reference)
	if(msg== NULL)return E_MB_OPER_FAILED;
  8024ff:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802503:	75 07                	jne    80250c <ipc_create_data_message+0x1a>
  802505:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80250a:	eb 68                	jmp    802574 <ipc_create_data_message+0x82>
	if(length > MSG_MAX_SIZE) return E_MB_INV_MSG;
  80250c:	66 81 7d ec 80 00    	cmpw   $0x80,-0x14(%ebp)
  802512:	76 07                	jbe    80251b <ipc_create_data_message+0x29>
  802514:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  802519:	eb 59                	jmp    802574 <ipc_create_data_message+0x82>
	if(length>0 && data==NULL) return E_MB_INV_MSG;
  80251b:	66 83 7d ec 00       	cmpw   $0x0,-0x14(%ebp)
  802520:	74 0d                	je     80252f <ipc_create_data_message+0x3d>
  802522:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802526:	75 07                	jne    80252f <ipc_create_data_message+0x3d>
  802528:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  80252d:	eb 45                	jmp    802574 <ipc_create_data_message+0x82>
	msg->type =MSG_DATA;
  80252f:	8b 45 10             	mov    0x10(%ebp),%eax
  802532:	c6 40 08 01          	movb   $0x1,0x8(%eax)
	msg->length = length;
  802536:	8b 55 10             	mov    0x10(%ebp),%edx
  802539:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80253c:	66 89 82 89 00 00 00 	mov    %ax,0x89(%edx)
	for(int i =0; i<length;i++)msg->data[i]=data[i];
  802543:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80254a:	eb 1a                	jmp    802566 <ipc_create_data_message+0x74>
  80254c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80254f:	8b 45 08             	mov    0x8(%ebp),%eax
  802552:	01 d0                	add    %edx,%eax
  802554:	8a 00                	mov    (%eax),%al
  802556:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802559:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80255c:	01 ca                	add    %ecx,%edx
  80255e:	83 c2 09             	add    $0x9,%edx
  802561:	88 02                	mov    %al,(%edx)
  802563:	ff 45 fc             	incl   -0x4(%ebp)
  802566:	0f b7 45 ec          	movzwl -0x14(%ebp),%eax
  80256a:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80256d:	7f dd                	jg     80254c <ipc_create_data_message+0x5a>
	return 0;
  80256f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802574:	c9                   	leave  
  802575:	c3                   	ret    

00802576 <ipc_send>:


int ipc_send(uint32 destMailboxHandle, struct Message *msg) {
  802576:	55                   	push   %ebp
  802577:	89 e5                	mov    %esp,%ebp
  802579:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [4] ipc_send
	//Your code is here
	//Comment the following line
	//panic("ipc_send() is not implemented yet...!!");
	if(msg==NULL)return E_MB_OPER_FAILED;
  80257c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802580:	75 07                	jne    802589 <ipc_send+0x13>
  802582:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  802587:	eb 6b                	jmp    8025f4 <ipc_send+0x7e>
	if(msg->type==MSG_DATA && msg->length>MSG_MAX_SIZE) return E_MB_OPER_FAILED;
  802589:	8b 45 0c             	mov    0xc(%ebp),%eax
  80258c:	8a 40 08             	mov    0x8(%eax),%al
  80258f:	3c 01                	cmp    $0x1,%al
  802591:	75 17                	jne    8025aa <ipc_send+0x34>
  802593:	8b 45 0c             	mov    0xc(%ebp),%eax
  802596:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  80259d:	66 3d 80 00          	cmp    $0x80,%ax
  8025a1:	76 07                	jbe    8025aa <ipc_send+0x34>
  8025a3:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8025a8:	eb 4a                	jmp    8025f4 <ipc_send+0x7e>
	if(msg->senderID!=myEnv->env_id) return E_MB_OPER_FAILED;
  8025aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025ad:	8b 10                	mov    (%eax),%edx
  8025af:	a1 20 40 80 00       	mov    0x804020,%eax
  8025b4:	8b 00                	mov    (%eax),%eax
  8025b6:	39 c2                	cmp    %eax,%edx
  8025b8:	74 07                	je     8025c1 <ipc_send+0x4b>
  8025ba:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8025bf:	eb 33                	jmp    8025f4 <ipc_send+0x7e>
	int Elro;
	Elro=sys_ipc_send(destMailboxHandle,msg);
  8025c1:	83 ec 08             	sub    $0x8,%esp
  8025c4:	ff 75 0c             	pushl  0xc(%ebp)
  8025c7:	ff 75 08             	pushl  0x8(%ebp)
  8025ca:	e8 f6 02 00 00       	call   8028c5 <sys_ipc_send>
  8025cf:	83 c4 10             	add    $0x10,%esp
  8025d2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(Elro<0) panic("ipcSend failed");
  8025d5:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8025d9:	79 14                	jns    8025ef <ipc_send+0x79>
  8025db:	83 ec 04             	sub    $0x4,%esp
  8025de:	68 28 37 80 00       	push   $0x803728
  8025e3:	6a 29                	push   $0x29
  8025e5:	68 37 37 80 00       	push   $0x803737
  8025ea:	e8 dd e7 ff ff       	call   800dcc <_panic>
	return 0;
  8025ef:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8025f4:	c9                   	leave  
  8025f5:	c3                   	ret    

008025f6 <ipc_receive>:


int ipc_receive(uint32 srcMailboxHandle, struct Message *msg) {
  8025f6:	55                   	push   %ebp
  8025f7:	89 e5                	mov    %esp,%ebp
  8025f9:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [6] ipc_receive
	//Your code is here
	//Comment the following line
	//panic("ipc_receive() is not implemented yet...!!");
	if(msg == NULL)return E_MB_OPER_FAILED;
  8025fc:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802600:	75 07                	jne    802609 <ipc_receive+0x13>
  802602:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  802607:	eb 6d                	jmp    802676 <ipc_receive+0x80>
	if(msg->length>MSG_MAX_SIZE) return E_MB_OPER_FAILED;
  802609:	8b 45 0c             	mov    0xc(%ebp),%eax
  80260c:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  802613:	66 3d 80 00          	cmp    $0x80,%ax
  802617:	76 07                	jbe    802620 <ipc_receive+0x2a>
  802619:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80261e:	eb 56                	jmp    802676 <ipc_receive+0x80>
	if((msg->receiverID!= myEnv->env_id)&&(msg->receiverID!=UINT_MAX)) return E_MB_OPER_FAILED;
  802620:	8b 45 0c             	mov    0xc(%ebp),%eax
  802623:	8b 50 04             	mov    0x4(%eax),%edx
  802626:	a1 20 40 80 00       	mov    0x804020,%eax
  80262b:	8b 00                	mov    (%eax),%eax
  80262d:	39 c2                	cmp    %eax,%edx
  80262f:	74 12                	je     802643 <ipc_receive+0x4d>
  802631:	8b 45 0c             	mov    0xc(%ebp),%eax
  802634:	8b 40 04             	mov    0x4(%eax),%eax
  802637:	83 f8 ff             	cmp    $0xffffffff,%eax
  80263a:	74 07                	je     802643 <ipc_receive+0x4d>
  80263c:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  802641:	eb 33                	jmp    802676 <ipc_receive+0x80>
	int Elroo;
	Elroo=sys_ipc_receive(srcMailboxHandle,msg);
  802643:	83 ec 08             	sub    $0x8,%esp
  802646:	ff 75 0c             	pushl  0xc(%ebp)
  802649:	ff 75 08             	pushl  0x8(%ebp)
  80264c:	e8 96 02 00 00       	call   8028e7 <sys_ipc_receive>
  802651:	83 c4 10             	add    $0x10,%esp
  802654:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(Elroo < 0) panic("ipcReceive failed");
  802657:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80265b:	79 14                	jns    802671 <ipc_receive+0x7b>
  80265d:	83 ec 04             	sub    $0x4,%esp
  802660:	68 41 37 80 00       	push   $0x803741
  802665:	6a 38                	push   $0x38
  802667:	68 37 37 80 00       	push   $0x803737
  80266c:	e8 5b e7 ff ff       	call   800dcc <_panic>
	return 0;
  802671:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802676:	c9                   	leave  
  802677:	c3                   	ret    

00802678 <ipc_broadcast>:

int ipc_broadcast(uint32 destMailboxHandle, struct Message *msg) {
  802678:	55                   	push   %ebp
  802679:	89 e5                	mov    %esp,%ebp
  80267b:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#5] IPC#2 - [6] ipc_broadcast
	//Your code is here
	//Comment the following line
	//panic("ipc_broadcast() is not implemented yet...!!");
    if(msg==NULL || (msg->type==MSG_DATA && msg->length>MSG_MAX_SIZE)) return E_MB_OPER_FAILED;
  80267e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802682:	74 1a                	je     80269e <ipc_broadcast+0x26>
  802684:	8b 45 0c             	mov    0xc(%ebp),%eax
  802687:	8a 40 08             	mov    0x8(%eax),%al
  80268a:	3c 01                	cmp    $0x1,%al
  80268c:	75 17                	jne    8026a5 <ipc_broadcast+0x2d>
  80268e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802691:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  802698:	66 3d 80 00          	cmp    $0x80,%ax
  80269c:	76 07                	jbe    8026a5 <ipc_broadcast+0x2d>
  80269e:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8026a3:	eb 53                	jmp    8026f8 <ipc_broadcast+0x80>
    if(msg->senderID!=myEnv->env_id || msg->receiverID!=UINT_MAX) return E_MB_OPER_FAILED;
  8026a5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8026a8:	8b 10                	mov    (%eax),%edx
  8026aa:	a1 20 40 80 00       	mov    0x804020,%eax
  8026af:	8b 00                	mov    (%eax),%eax
  8026b1:	39 c2                	cmp    %eax,%edx
  8026b3:	75 0b                	jne    8026c0 <ipc_broadcast+0x48>
  8026b5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8026b8:	8b 40 04             	mov    0x4(%eax),%eax
  8026bb:	83 f8 ff             	cmp    $0xffffffff,%eax
  8026be:	74 07                	je     8026c7 <ipc_broadcast+0x4f>
  8026c0:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8026c5:	eb 31                	jmp    8026f8 <ipc_broadcast+0x80>
    int x=sys_ipc_broadcast(destMailboxHandle,msg);
  8026c7:	83 ec 08             	sub    $0x8,%esp
  8026ca:	ff 75 0c             	pushl  0xc(%ebp)
  8026cd:	ff 75 08             	pushl  0x8(%ebp)
  8026d0:	e8 34 02 00 00       	call   802909 <sys_ipc_broadcast>
  8026d5:	83 c4 10             	add    $0x10,%esp
  8026d8:	89 45 f4             	mov    %eax,-0xc(%ebp)
    if(x<0) panic("error in broadcast");
  8026db:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8026df:	79 14                	jns    8026f5 <ipc_broadcast+0x7d>
  8026e1:	83 ec 04             	sub    $0x4,%esp
  8026e4:	68 53 37 80 00       	push   $0x803753
  8026e9:	6a 44                	push   $0x44
  8026eb:	68 37 37 80 00       	push   $0x803737
  8026f0:	e8 d7 e6 ff ff       	call   800dcc <_panic>
    return x;
  8026f5:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8026f8:	c9                   	leave  
  8026f9:	c3                   	ret    

008026fa <ipc_create_mailbox>:
/******************************************************************************/
//TODO: [PROJECT'26.IM#5] IPC#2 - [0] GIVEN FUNCTIONS
int ipc_create_mailbox(char *mailboxName)
{
  8026fa:	55                   	push   %ebp
  8026fb:	89 e5                	mov    %esp,%ebp
  8026fd:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  802700:	a1 20 40 80 00       	mov    0x804020,%eax
  802705:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  80270b:	83 f8 20             	cmp    $0x20,%eax
  80270e:	75 21                	jne    802731 <ipc_create_mailbox+0x37>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't create more\n", myEnv->env_id);
  802710:	a1 20 40 80 00       	mov    0x804020,%eax
  802715:	8b 00                	mov    (%eax),%eax
  802717:	83 ec 04             	sub    $0x4,%esp
  80271a:	50                   	push   %eax
  80271b:	68 68 37 80 00       	push   $0x803768
  802720:	6a 7c                	push   $0x7c
  802722:	e8 a0 e9 ff ff       	call   8010c7 <cprintf_colored>
  802727:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  80272a:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80272f:	eb 21                	jmp    802752 <ipc_create_mailbox+0x58>
	}
	//2. Call sys_ipc_create_mailbox()
	int ret = sys_ipc_create_mailbox(mailboxName);
  802731:	83 ec 0c             	sub    $0xc,%esp
  802734:	ff 75 08             	pushl  0x8(%ebp)
  802737:	e8 48 01 00 00       	call   802884 <sys_ipc_create_mailbox>
  80273c:	83 c4 10             	add    $0x10,%esp
  80273f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//3. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  802742:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802746:	79 07                	jns    80274f <ipc_create_mailbox+0x55>
  802748:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80274d:	eb 03                	jmp    802752 <ipc_create_mailbox+0x58>
	return ret;
  80274f:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802752:	c9                   	leave  
  802753:	c3                   	ret    

00802754 <ipc_delete_mailbox>:
int ipc_delete_mailbox(uint32 mailboxHandle)
{
  802754:	55                   	push   %ebp
  802755:	89 e5                	mov    %esp,%ebp
  802757:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_delete_mailbox()
	int ret = sys_ipc_delete_mailbox(mailboxHandle);
  80275a:	83 ec 0c             	sub    $0xc,%esp
  80275d:	ff 75 08             	pushl  0x8(%ebp)
  802760:	e8 40 01 00 00       	call   8028a5 <sys_ipc_delete_mailbox>
  802765:	83 c4 10             	add    $0x10,%esp
  802768:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  80276b:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80276f:	79 07                	jns    802778 <ipc_delete_mailbox+0x24>
  802771:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  802776:	eb 05                	jmp    80277d <ipc_delete_mailbox+0x29>
	return 0;
  802778:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80277d:	c9                   	leave  
  80277e:	c3                   	ret    

0080277f <ipc_connect>:
int ipc_connect(uint32 ownerID, char *mailboxName, uint8 connectType)
{
  80277f:	55                   	push   %ebp
  802780:	89 e5                	mov    %esp,%ebp
  802782:	83 ec 28             	sub    $0x28,%esp
  802785:	8b 45 10             	mov    0x10(%ebp),%eax
  802788:	88 45 e4             	mov    %al,-0x1c(%ebp)
	//panic("not implemented yet!");
	//1. If type = MB_OWNER, print error message and return E_MB_OPER_FAILED
	if (connectType == MB_OWNER)
  80278b:	80 7d e4 01          	cmpb   $0x1,-0x1c(%ebp)
  80278f:	75 21                	jne    8027b2 <ipc_connect+0x33>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] is already the owner of %x mailbox! can't connect to it\n", myEnv->env_id, mailboxName);
  802791:	a1 20 40 80 00       	mov    0x804020,%eax
  802796:	8b 00                	mov    (%eax),%eax
  802798:	ff 75 0c             	pushl  0xc(%ebp)
  80279b:	50                   	push   %eax
  80279c:	68 9c 37 80 00       	push   $0x80379c
  8027a1:	6a 7c                	push   $0x7c
  8027a3:	e8 1f e9 ff ff       	call   8010c7 <cprintf_colored>
  8027a8:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  8027ab:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8027b0:	eb 5a                	jmp    80280c <ipc_connect+0x8d>
	}
	//2. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  8027b2:	a1 20 40 80 00       	mov    0x804020,%eax
  8027b7:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  8027bd:	83 f8 20             	cmp    $0x20,%eax
  8027c0:	75 21                	jne    8027e3 <ipc_connect+0x64>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't connect more\n", myEnv->env_id);
  8027c2:	a1 20 40 80 00       	mov    0x804020,%eax
  8027c7:	8b 00                	mov    (%eax),%eax
  8027c9:	83 ec 04             	sub    $0x4,%esp
  8027cc:	50                   	push   %eax
  8027cd:	68 dc 37 80 00       	push   $0x8037dc
  8027d2:	6a 7c                	push   $0x7c
  8027d4:	e8 ee e8 ff ff       	call   8010c7 <cprintf_colored>
  8027d9:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  8027dc:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8027e1:	eb 29                	jmp    80280c <ipc_connect+0x8d>
	}
	//3. Call sys_ipc_connect()
	int ret = sys_ipc_connect(ownerID, mailboxName, connectType);
  8027e3:	0f b6 45 e4          	movzbl -0x1c(%ebp),%eax
  8027e7:	83 ec 04             	sub    $0x4,%esp
  8027ea:	50                   	push   %eax
  8027eb:	ff 75 0c             	pushl  0xc(%ebp)
  8027ee:	ff 75 08             	pushl  0x8(%ebp)
  8027f1:	e8 43 00 00 00       	call   802839 <sys_ipc_connect>
  8027f6:	83 c4 10             	add    $0x10,%esp
  8027f9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//4. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  8027fc:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802800:	79 07                	jns    802809 <ipc_connect+0x8a>
  802802:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  802807:	eb 03                	jmp    80280c <ipc_connect+0x8d>
		return ret;
  802809:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80280c:	c9                   	leave  
  80280d:	c3                   	ret    

0080280e <ipc_disconnect>:

int ipc_disconnect(uint32 mailboxHandle)
{
  80280e:	55                   	push   %ebp
  80280f:	89 e5                	mov    %esp,%ebp
  802811:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_disconnect()
	int ret = sys_ipc_disconnect(mailboxHandle);
  802814:	83 ec 0c             	sub    $0xc,%esp
  802817:	ff 75 08             	pushl  0x8(%ebp)
  80281a:	e8 45 00 00 00       	call   802864 <sys_ipc_disconnect>
  80281f:	83 c4 10             	add    $0x10,%esp
  802822:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  802825:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802829:	79 07                	jns    802832 <ipc_disconnect+0x24>
  80282b:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  802830:	eb 05                	jmp    802837 <ipc_disconnect+0x29>
	return 0;
  802832:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802837:	c9                   	leave  
  802838:	c3                   	ret    

00802839 <sys_ipc_connect>:

/***********************/
/*User IPC System Calls*/
/***********************/
int sys_ipc_connect(uint32 ownerID, char *mailboxName, uint8 type)
{
  802839:	55                   	push   %ebp
  80283a:	89 e5                	mov    %esp,%ebp
  80283c:	83 ec 18             	sub    $0x18,%esp
  80283f:	8b 45 10             	mov    0x10(%ebp),%eax
  802842:	88 45 f4             	mov    %al,-0xc(%ebp)
	return syscall(SYS_ipc_connect, ownerID, (uint32)mailboxName, (uint32)type, 0, 0);
  802845:	0f b6 55 f4          	movzbl -0xc(%ebp),%edx
  802849:	8b 45 0c             	mov    0xc(%ebp),%eax
  80284c:	83 ec 08             	sub    $0x8,%esp
  80284f:	6a 00                	push   $0x0
  802851:	6a 00                	push   $0x0
  802853:	52                   	push   %edx
  802854:	50                   	push   %eax
  802855:	ff 75 08             	pushl  0x8(%ebp)
  802858:	6a 2c                	push   $0x2c
  80285a:	e8 20 f7 ff ff       	call   801f7f <syscall>
  80285f:	83 c4 20             	add    $0x20,%esp
}
  802862:	c9                   	leave  
  802863:	c3                   	ret    

00802864 <sys_ipc_disconnect>:
int sys_ipc_disconnect(uint32 mailboxHandle)
{
  802864:	55                   	push   %ebp
  802865:	89 e5                	mov    %esp,%ebp
  802867:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_disconnect, mailboxHandle, 0, 0, 0, 0);
  80286a:	83 ec 08             	sub    $0x8,%esp
  80286d:	6a 00                	push   $0x0
  80286f:	6a 00                	push   $0x0
  802871:	6a 00                	push   $0x0
  802873:	6a 00                	push   $0x0
  802875:	ff 75 08             	pushl  0x8(%ebp)
  802878:	6a 2d                	push   $0x2d
  80287a:	e8 00 f7 ff ff       	call   801f7f <syscall>
  80287f:	83 c4 20             	add    $0x20,%esp
}
  802882:	c9                   	leave  
  802883:	c3                   	ret    

00802884 <sys_ipc_create_mailbox>:
int sys_ipc_create_mailbox(char *mailboxName)
{
  802884:	55                   	push   %ebp
  802885:	89 e5                	mov    %esp,%ebp
  802887:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_create_mailbox, (uint32)mailboxName, 0, 0, 0, 0);
  80288a:	8b 45 08             	mov    0x8(%ebp),%eax
  80288d:	83 ec 08             	sub    $0x8,%esp
  802890:	6a 00                	push   $0x0
  802892:	6a 00                	push   $0x0
  802894:	6a 00                	push   $0x0
  802896:	6a 00                	push   $0x0
  802898:	50                   	push   %eax
  802899:	6a 2e                	push   $0x2e
  80289b:	e8 df f6 ff ff       	call   801f7f <syscall>
  8028a0:	83 c4 20             	add    $0x20,%esp
}
  8028a3:	c9                   	leave  
  8028a4:	c3                   	ret    

008028a5 <sys_ipc_delete_mailbox>:
int sys_ipc_delete_mailbox(uint32 mailboxHandle)
{
  8028a5:	55                   	push   %ebp
  8028a6:	89 e5                	mov    %esp,%ebp
  8028a8:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_delete_mailbox, mailboxHandle, 0, 0, 0, 0);
  8028ab:	83 ec 08             	sub    $0x8,%esp
  8028ae:	6a 00                	push   $0x0
  8028b0:	6a 00                	push   $0x0
  8028b2:	6a 00                	push   $0x0
  8028b4:	6a 00                	push   $0x0
  8028b6:	ff 75 08             	pushl  0x8(%ebp)
  8028b9:	6a 2f                	push   $0x2f
  8028bb:	e8 bf f6 ff ff       	call   801f7f <syscall>
  8028c0:	83 c4 20             	add    $0x20,%esp
}
  8028c3:	c9                   	leave  
  8028c4:	c3                   	ret    

008028c5 <sys_ipc_send>:
int sys_ipc_send(uint32 destMailboxHandle, struct Message *msg)
{
  8028c5:	55                   	push   %ebp
  8028c6:	89 e5                	mov    %esp,%ebp
  8028c8:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_send, destMailboxHandle, (uint32)msg, 0, 0, 0);
  8028cb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028ce:	83 ec 08             	sub    $0x8,%esp
  8028d1:	6a 00                	push   $0x0
  8028d3:	6a 00                	push   $0x0
  8028d5:	6a 00                	push   $0x0
  8028d7:	50                   	push   %eax
  8028d8:	ff 75 08             	pushl  0x8(%ebp)
  8028db:	6a 30                	push   $0x30
  8028dd:	e8 9d f6 ff ff       	call   801f7f <syscall>
  8028e2:	83 c4 20             	add    $0x20,%esp
}
  8028e5:	c9                   	leave  
  8028e6:	c3                   	ret    

008028e7 <sys_ipc_receive>:
int sys_ipc_receive(uint32 srcMailboxHandle, struct Message *msg)
{
  8028e7:	55                   	push   %ebp
  8028e8:	89 e5                	mov    %esp,%ebp
  8028ea:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_receive, srcMailboxHandle, (uint32)msg, 0, 0, 0);
  8028ed:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028f0:	83 ec 08             	sub    $0x8,%esp
  8028f3:	6a 00                	push   $0x0
  8028f5:	6a 00                	push   $0x0
  8028f7:	6a 00                	push   $0x0
  8028f9:	50                   	push   %eax
  8028fa:	ff 75 08             	pushl  0x8(%ebp)
  8028fd:	6a 31                	push   $0x31
  8028ff:	e8 7b f6 ff ff       	call   801f7f <syscall>
  802904:	83 c4 20             	add    $0x20,%esp
}
  802907:	c9                   	leave  
  802908:	c3                   	ret    

00802909 <sys_ipc_broadcast>:
int sys_ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  802909:	55                   	push   %ebp
  80290a:	89 e5                	mov    %esp,%ebp
  80290c:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_broadcast, destMailboxHandle, (uint32)msg, 0, 0, 0);
  80290f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802912:	83 ec 08             	sub    $0x8,%esp
  802915:	6a 00                	push   $0x0
  802917:	6a 00                	push   $0x0
  802919:	6a 00                	push   $0x0
  80291b:	50                   	push   %eax
  80291c:	ff 75 08             	pushl  0x8(%ebp)
  80291f:	6a 32                	push   $0x32
  802921:	e8 59 f6 ff ff       	call   801f7f <syscall>
  802926:	83 c4 20             	add    $0x20,%esp
}
  802929:	c9                   	leave  
  80292a:	c3                   	ret    
  80292b:	90                   	nop

0080292c <__udivdi3>:
  80292c:	55                   	push   %ebp
  80292d:	57                   	push   %edi
  80292e:	56                   	push   %esi
  80292f:	53                   	push   %ebx
  802930:	83 ec 1c             	sub    $0x1c,%esp
  802933:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802937:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80293b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80293f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802943:	89 ca                	mov    %ecx,%edx
  802945:	89 f8                	mov    %edi,%eax
  802947:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80294b:	85 f6                	test   %esi,%esi
  80294d:	75 2d                	jne    80297c <__udivdi3+0x50>
  80294f:	39 cf                	cmp    %ecx,%edi
  802951:	77 65                	ja     8029b8 <__udivdi3+0x8c>
  802953:	89 fd                	mov    %edi,%ebp
  802955:	85 ff                	test   %edi,%edi
  802957:	75 0b                	jne    802964 <__udivdi3+0x38>
  802959:	b8 01 00 00 00       	mov    $0x1,%eax
  80295e:	31 d2                	xor    %edx,%edx
  802960:	f7 f7                	div    %edi
  802962:	89 c5                	mov    %eax,%ebp
  802964:	31 d2                	xor    %edx,%edx
  802966:	89 c8                	mov    %ecx,%eax
  802968:	f7 f5                	div    %ebp
  80296a:	89 c1                	mov    %eax,%ecx
  80296c:	89 d8                	mov    %ebx,%eax
  80296e:	f7 f5                	div    %ebp
  802970:	89 cf                	mov    %ecx,%edi
  802972:	89 fa                	mov    %edi,%edx
  802974:	83 c4 1c             	add    $0x1c,%esp
  802977:	5b                   	pop    %ebx
  802978:	5e                   	pop    %esi
  802979:	5f                   	pop    %edi
  80297a:	5d                   	pop    %ebp
  80297b:	c3                   	ret    
  80297c:	39 ce                	cmp    %ecx,%esi
  80297e:	77 28                	ja     8029a8 <__udivdi3+0x7c>
  802980:	0f bd fe             	bsr    %esi,%edi
  802983:	83 f7 1f             	xor    $0x1f,%edi
  802986:	75 40                	jne    8029c8 <__udivdi3+0x9c>
  802988:	39 ce                	cmp    %ecx,%esi
  80298a:	72 0a                	jb     802996 <__udivdi3+0x6a>
  80298c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802990:	0f 87 9e 00 00 00    	ja     802a34 <__udivdi3+0x108>
  802996:	b8 01 00 00 00       	mov    $0x1,%eax
  80299b:	89 fa                	mov    %edi,%edx
  80299d:	83 c4 1c             	add    $0x1c,%esp
  8029a0:	5b                   	pop    %ebx
  8029a1:	5e                   	pop    %esi
  8029a2:	5f                   	pop    %edi
  8029a3:	5d                   	pop    %ebp
  8029a4:	c3                   	ret    
  8029a5:	8d 76 00             	lea    0x0(%esi),%esi
  8029a8:	31 ff                	xor    %edi,%edi
  8029aa:	31 c0                	xor    %eax,%eax
  8029ac:	89 fa                	mov    %edi,%edx
  8029ae:	83 c4 1c             	add    $0x1c,%esp
  8029b1:	5b                   	pop    %ebx
  8029b2:	5e                   	pop    %esi
  8029b3:	5f                   	pop    %edi
  8029b4:	5d                   	pop    %ebp
  8029b5:	c3                   	ret    
  8029b6:	66 90                	xchg   %ax,%ax
  8029b8:	89 d8                	mov    %ebx,%eax
  8029ba:	f7 f7                	div    %edi
  8029bc:	31 ff                	xor    %edi,%edi
  8029be:	89 fa                	mov    %edi,%edx
  8029c0:	83 c4 1c             	add    $0x1c,%esp
  8029c3:	5b                   	pop    %ebx
  8029c4:	5e                   	pop    %esi
  8029c5:	5f                   	pop    %edi
  8029c6:	5d                   	pop    %ebp
  8029c7:	c3                   	ret    
  8029c8:	bd 20 00 00 00       	mov    $0x20,%ebp
  8029cd:	89 eb                	mov    %ebp,%ebx
  8029cf:	29 fb                	sub    %edi,%ebx
  8029d1:	89 f9                	mov    %edi,%ecx
  8029d3:	d3 e6                	shl    %cl,%esi
  8029d5:	89 c5                	mov    %eax,%ebp
  8029d7:	88 d9                	mov    %bl,%cl
  8029d9:	d3 ed                	shr    %cl,%ebp
  8029db:	89 e9                	mov    %ebp,%ecx
  8029dd:	09 f1                	or     %esi,%ecx
  8029df:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8029e3:	89 f9                	mov    %edi,%ecx
  8029e5:	d3 e0                	shl    %cl,%eax
  8029e7:	89 c5                	mov    %eax,%ebp
  8029e9:	89 d6                	mov    %edx,%esi
  8029eb:	88 d9                	mov    %bl,%cl
  8029ed:	d3 ee                	shr    %cl,%esi
  8029ef:	89 f9                	mov    %edi,%ecx
  8029f1:	d3 e2                	shl    %cl,%edx
  8029f3:	8b 44 24 08          	mov    0x8(%esp),%eax
  8029f7:	88 d9                	mov    %bl,%cl
  8029f9:	d3 e8                	shr    %cl,%eax
  8029fb:	09 c2                	or     %eax,%edx
  8029fd:	89 d0                	mov    %edx,%eax
  8029ff:	89 f2                	mov    %esi,%edx
  802a01:	f7 74 24 0c          	divl   0xc(%esp)
  802a05:	89 d6                	mov    %edx,%esi
  802a07:	89 c3                	mov    %eax,%ebx
  802a09:	f7 e5                	mul    %ebp
  802a0b:	39 d6                	cmp    %edx,%esi
  802a0d:	72 19                	jb     802a28 <__udivdi3+0xfc>
  802a0f:	74 0b                	je     802a1c <__udivdi3+0xf0>
  802a11:	89 d8                	mov    %ebx,%eax
  802a13:	31 ff                	xor    %edi,%edi
  802a15:	e9 58 ff ff ff       	jmp    802972 <__udivdi3+0x46>
  802a1a:	66 90                	xchg   %ax,%ax
  802a1c:	8b 54 24 08          	mov    0x8(%esp),%edx
  802a20:	89 f9                	mov    %edi,%ecx
  802a22:	d3 e2                	shl    %cl,%edx
  802a24:	39 c2                	cmp    %eax,%edx
  802a26:	73 e9                	jae    802a11 <__udivdi3+0xe5>
  802a28:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802a2b:	31 ff                	xor    %edi,%edi
  802a2d:	e9 40 ff ff ff       	jmp    802972 <__udivdi3+0x46>
  802a32:	66 90                	xchg   %ax,%ax
  802a34:	31 c0                	xor    %eax,%eax
  802a36:	e9 37 ff ff ff       	jmp    802972 <__udivdi3+0x46>
  802a3b:	90                   	nop

00802a3c <__umoddi3>:
  802a3c:	55                   	push   %ebp
  802a3d:	57                   	push   %edi
  802a3e:	56                   	push   %esi
  802a3f:	53                   	push   %ebx
  802a40:	83 ec 1c             	sub    $0x1c,%esp
  802a43:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802a47:	8b 74 24 34          	mov    0x34(%esp),%esi
  802a4b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802a4f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802a53:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802a57:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802a5b:	89 f3                	mov    %esi,%ebx
  802a5d:	89 fa                	mov    %edi,%edx
  802a5f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802a63:	89 34 24             	mov    %esi,(%esp)
  802a66:	85 c0                	test   %eax,%eax
  802a68:	75 1a                	jne    802a84 <__umoddi3+0x48>
  802a6a:	39 f7                	cmp    %esi,%edi
  802a6c:	0f 86 a2 00 00 00    	jbe    802b14 <__umoddi3+0xd8>
  802a72:	89 c8                	mov    %ecx,%eax
  802a74:	89 f2                	mov    %esi,%edx
  802a76:	f7 f7                	div    %edi
  802a78:	89 d0                	mov    %edx,%eax
  802a7a:	31 d2                	xor    %edx,%edx
  802a7c:	83 c4 1c             	add    $0x1c,%esp
  802a7f:	5b                   	pop    %ebx
  802a80:	5e                   	pop    %esi
  802a81:	5f                   	pop    %edi
  802a82:	5d                   	pop    %ebp
  802a83:	c3                   	ret    
  802a84:	39 f0                	cmp    %esi,%eax
  802a86:	0f 87 ac 00 00 00    	ja     802b38 <__umoddi3+0xfc>
  802a8c:	0f bd e8             	bsr    %eax,%ebp
  802a8f:	83 f5 1f             	xor    $0x1f,%ebp
  802a92:	0f 84 ac 00 00 00    	je     802b44 <__umoddi3+0x108>
  802a98:	bf 20 00 00 00       	mov    $0x20,%edi
  802a9d:	29 ef                	sub    %ebp,%edi
  802a9f:	89 fe                	mov    %edi,%esi
  802aa1:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802aa5:	89 e9                	mov    %ebp,%ecx
  802aa7:	d3 e0                	shl    %cl,%eax
  802aa9:	89 d7                	mov    %edx,%edi
  802aab:	89 f1                	mov    %esi,%ecx
  802aad:	d3 ef                	shr    %cl,%edi
  802aaf:	09 c7                	or     %eax,%edi
  802ab1:	89 e9                	mov    %ebp,%ecx
  802ab3:	d3 e2                	shl    %cl,%edx
  802ab5:	89 14 24             	mov    %edx,(%esp)
  802ab8:	89 d8                	mov    %ebx,%eax
  802aba:	d3 e0                	shl    %cl,%eax
  802abc:	89 c2                	mov    %eax,%edx
  802abe:	8b 44 24 08          	mov    0x8(%esp),%eax
  802ac2:	d3 e0                	shl    %cl,%eax
  802ac4:	89 44 24 04          	mov    %eax,0x4(%esp)
  802ac8:	8b 44 24 08          	mov    0x8(%esp),%eax
  802acc:	89 f1                	mov    %esi,%ecx
  802ace:	d3 e8                	shr    %cl,%eax
  802ad0:	09 d0                	or     %edx,%eax
  802ad2:	d3 eb                	shr    %cl,%ebx
  802ad4:	89 da                	mov    %ebx,%edx
  802ad6:	f7 f7                	div    %edi
  802ad8:	89 d3                	mov    %edx,%ebx
  802ada:	f7 24 24             	mull   (%esp)
  802add:	89 c6                	mov    %eax,%esi
  802adf:	89 d1                	mov    %edx,%ecx
  802ae1:	39 d3                	cmp    %edx,%ebx
  802ae3:	0f 82 87 00 00 00    	jb     802b70 <__umoddi3+0x134>
  802ae9:	0f 84 91 00 00 00    	je     802b80 <__umoddi3+0x144>
  802aef:	8b 54 24 04          	mov    0x4(%esp),%edx
  802af3:	29 f2                	sub    %esi,%edx
  802af5:	19 cb                	sbb    %ecx,%ebx
  802af7:	89 d8                	mov    %ebx,%eax
  802af9:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802afd:	d3 e0                	shl    %cl,%eax
  802aff:	89 e9                	mov    %ebp,%ecx
  802b01:	d3 ea                	shr    %cl,%edx
  802b03:	09 d0                	or     %edx,%eax
  802b05:	89 e9                	mov    %ebp,%ecx
  802b07:	d3 eb                	shr    %cl,%ebx
  802b09:	89 da                	mov    %ebx,%edx
  802b0b:	83 c4 1c             	add    $0x1c,%esp
  802b0e:	5b                   	pop    %ebx
  802b0f:	5e                   	pop    %esi
  802b10:	5f                   	pop    %edi
  802b11:	5d                   	pop    %ebp
  802b12:	c3                   	ret    
  802b13:	90                   	nop
  802b14:	89 fd                	mov    %edi,%ebp
  802b16:	85 ff                	test   %edi,%edi
  802b18:	75 0b                	jne    802b25 <__umoddi3+0xe9>
  802b1a:	b8 01 00 00 00       	mov    $0x1,%eax
  802b1f:	31 d2                	xor    %edx,%edx
  802b21:	f7 f7                	div    %edi
  802b23:	89 c5                	mov    %eax,%ebp
  802b25:	89 f0                	mov    %esi,%eax
  802b27:	31 d2                	xor    %edx,%edx
  802b29:	f7 f5                	div    %ebp
  802b2b:	89 c8                	mov    %ecx,%eax
  802b2d:	f7 f5                	div    %ebp
  802b2f:	89 d0                	mov    %edx,%eax
  802b31:	e9 44 ff ff ff       	jmp    802a7a <__umoddi3+0x3e>
  802b36:	66 90                	xchg   %ax,%ax
  802b38:	89 c8                	mov    %ecx,%eax
  802b3a:	89 f2                	mov    %esi,%edx
  802b3c:	83 c4 1c             	add    $0x1c,%esp
  802b3f:	5b                   	pop    %ebx
  802b40:	5e                   	pop    %esi
  802b41:	5f                   	pop    %edi
  802b42:	5d                   	pop    %ebp
  802b43:	c3                   	ret    
  802b44:	3b 04 24             	cmp    (%esp),%eax
  802b47:	72 06                	jb     802b4f <__umoddi3+0x113>
  802b49:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802b4d:	77 0f                	ja     802b5e <__umoddi3+0x122>
  802b4f:	89 f2                	mov    %esi,%edx
  802b51:	29 f9                	sub    %edi,%ecx
  802b53:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802b57:	89 14 24             	mov    %edx,(%esp)
  802b5a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802b5e:	8b 44 24 04          	mov    0x4(%esp),%eax
  802b62:	8b 14 24             	mov    (%esp),%edx
  802b65:	83 c4 1c             	add    $0x1c,%esp
  802b68:	5b                   	pop    %ebx
  802b69:	5e                   	pop    %esi
  802b6a:	5f                   	pop    %edi
  802b6b:	5d                   	pop    %ebp
  802b6c:	c3                   	ret    
  802b6d:	8d 76 00             	lea    0x0(%esi),%esi
  802b70:	2b 04 24             	sub    (%esp),%eax
  802b73:	19 fa                	sbb    %edi,%edx
  802b75:	89 d1                	mov    %edx,%ecx
  802b77:	89 c6                	mov    %eax,%esi
  802b79:	e9 71 ff ff ff       	jmp    802aef <__umoddi3+0xb3>
  802b7e:	66 90                	xchg   %ax,%ax
  802b80:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802b84:	72 ea                	jb     802b70 <__umoddi3+0x134>
  802b86:	89 d9                	mov    %ebx,%ecx
  802b88:	e9 62 ff ff ff       	jmp    802aef <__umoddi3+0xb3>
