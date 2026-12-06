
obj/user/ipc2_4:     file format elf32-i386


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
  800031:	e8 27 08 00 00       	call   80085d <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#define NUM_OF_SKIPPED_RECEIVERS 5

extern volatile bool printStats;

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	57                   	push   %edi
  80003c:	56                   	push   %esi
  80003d:	53                   	push   %ebx
  80003e:	81 ec 1c 04 00 00    	sub    $0x41c,%esp
	printStats = 0;
  800044:	c7 05 00 40 80 00 00 	movl   $0x0,0x804000
  80004b:	00 00 00 
	rsttst();
  80004e:	e8 c8 1f 00 00       	call   80201b <rsttst>
	int ret;
	struct Message msg;

	//Env ID
	int envID = myEnv->env_id;
  800053:	a1 20 40 80 00       	mov    0x804020,%eax
  800058:	8b 00                	mov    (%eax),%eax
  80005a:	89 45 c8             	mov    %eax,-0x38(%ebp)
	char myID[NAMELEN];
	ltostr(envID, myID);
  80005d:	83 ec 08             	sub    $0x8,%esp
  800060:	8d 85 dd fe ff ff    	lea    -0x123(%ebp),%eax
  800066:	50                   	push   %eax
  800067:	ff 75 c8             	pushl  -0x38(%ebp)
  80006a:	e8 66 19 00 00       	call   8019d5 <ltostr>
  80006f:	83 c4 10             	add    $0x10,%esp

	//Create Mailboxes
	cprintf_colored(TEXT_cyan, "%~\n1. Create Mailboxes\n") ;
  800072:	83 ec 08             	sub    $0x8,%esp
  800075:	68 a0 28 80 00       	push   $0x8028a0
  80007a:	6a 03                	push   $0x3
  80007c:	e8 53 0d 00 00       	call   800dd4 <cprintf_colored>
  800081:	83 c4 10             	add    $0x10,%esp

	char MBforAck[NAMELEN] = "MBforAck" ;
  800084:	8d 85 9d fe ff ff    	lea    -0x163(%ebp),%eax
  80008a:	bb 0b 2b 80 00       	mov    $0x802b0b,%ebx
  80008f:	ba 09 00 00 00       	mov    $0x9,%edx
  800094:	89 c7                	mov    %eax,%edi
  800096:	89 de                	mov    %ebx,%esi
  800098:	89 d1                	mov    %edx,%ecx
  80009a:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80009c:	8d 95 a6 fe ff ff    	lea    -0x15a(%ebp),%edx
  8000a2:	b9 37 00 00 00       	mov    $0x37,%ecx
  8000a7:	b0 00                	mov    $0x0,%al
  8000a9:	89 d7                	mov    %edx,%edi
  8000ab:	f3 aa                	rep stos %al,%es:(%edi)
	char MB1[NAMELEN] = "MB1" ;
  8000ad:	c7 85 5d fe ff ff 4d 	movl   $0x31424d,-0x1a3(%ebp)
  8000b4:	42 31 00 
  8000b7:	8d 95 61 fe ff ff    	lea    -0x19f(%ebp),%edx
  8000bd:	b9 0f 00 00 00       	mov    $0xf,%ecx
  8000c2:	b8 00 00 00 00       	mov    $0x0,%eax
  8000c7:	89 d7                	mov    %edx,%edi
  8000c9:	f3 ab                	rep stos %eax,%es:(%edi)
	char MB2[NAMELEN] = "MB2" ;
  8000cb:	c7 85 1d fe ff ff 4d 	movl   $0x32424d,-0x1e3(%ebp)
  8000d2:	42 32 00 
  8000d5:	8d 95 21 fe ff ff    	lea    -0x1df(%ebp),%edx
  8000db:	b9 0f 00 00 00       	mov    $0xf,%ecx
  8000e0:	b8 00 00 00 00       	mov    $0x0,%eax
  8000e5:	89 d7                	mov    %edx,%edi
  8000e7:	f3 ab                	rep stos %eax,%es:(%edi)
	char MB3[NAMELEN] = "MB3" ;
  8000e9:	c7 85 dd fd ff ff 4d 	movl   $0x33424d,-0x223(%ebp)
  8000f0:	42 33 00 
  8000f3:	8d 95 e1 fd ff ff    	lea    -0x21f(%ebp),%edx
  8000f9:	b9 0f 00 00 00       	mov    $0xf,%ecx
  8000fe:	b8 00 00 00 00       	mov    $0x0,%eax
  800103:	89 d7                	mov    %edx,%edi
  800105:	f3 ab                	rep stos %eax,%es:(%edi)

	int handleMBforAck = sys_ipc_create_mailbox(MBforAck);
  800107:	83 ec 0c             	sub    $0xc,%esp
  80010a:	8d 85 9d fe ff ff    	lea    -0x163(%ebp),%eax
  800110:	50                   	push   %eax
  800111:	e8 7b 24 00 00       	call   802591 <sys_ipc_create_mailbox>
  800116:	83 c4 10             	add    $0x10,%esp
  800119:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	if (handleMBforAck < 0) {panic("%~Failed to create MBforAck\n"); }
  80011c:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  800120:	79 14                	jns    800136 <_main+0xfe>
  800122:	83 ec 04             	sub    $0x4,%esp
  800125:	68 b8 28 80 00       	push   $0x8028b8
  80012a:	6a 23                	push   $0x23
  80012c:	68 d5 28 80 00       	push   $0x8028d5
  800131:	e8 a3 09 00 00       	call   800ad9 <_panic>
	int handleMB1 = sys_ipc_create_mailbox(MB1);
  800136:	83 ec 0c             	sub    $0xc,%esp
  800139:	8d 85 5d fe ff ff    	lea    -0x1a3(%ebp),%eax
  80013f:	50                   	push   %eax
  800140:	e8 4c 24 00 00       	call   802591 <sys_ipc_create_mailbox>
  800145:	83 c4 10             	add    $0x10,%esp
  800148:	89 45 c0             	mov    %eax,-0x40(%ebp)
	if (handleMB1 < 0) {panic("%~Failed to create MB1\n"); }
  80014b:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  80014f:	79 14                	jns    800165 <_main+0x12d>
  800151:	83 ec 04             	sub    $0x4,%esp
  800154:	68 e3 28 80 00       	push   $0x8028e3
  800159:	6a 25                	push   $0x25
  80015b:	68 d5 28 80 00       	push   $0x8028d5
  800160:	e8 74 09 00 00       	call   800ad9 <_panic>
	int handleMB2 = sys_ipc_create_mailbox(MB2);
  800165:	83 ec 0c             	sub    $0xc,%esp
  800168:	8d 85 1d fe ff ff    	lea    -0x1e3(%ebp),%eax
  80016e:	50                   	push   %eax
  80016f:	e8 1d 24 00 00       	call   802591 <sys_ipc_create_mailbox>
  800174:	83 c4 10             	add    $0x10,%esp
  800177:	89 45 bc             	mov    %eax,-0x44(%ebp)
	if (handleMB2 < 0) {panic("%~Failed to create MB2\n"); }
  80017a:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  80017e:	79 14                	jns    800194 <_main+0x15c>
  800180:	83 ec 04             	sub    $0x4,%esp
  800183:	68 fb 28 80 00       	push   $0x8028fb
  800188:	6a 27                	push   $0x27
  80018a:	68 d5 28 80 00       	push   $0x8028d5
  80018f:	e8 45 09 00 00       	call   800ad9 <_panic>
	int handleMB3 = sys_ipc_create_mailbox(MB3);
  800194:	83 ec 0c             	sub    $0xc,%esp
  800197:	8d 85 dd fd ff ff    	lea    -0x223(%ebp),%eax
  80019d:	50                   	push   %eax
  80019e:	e8 ee 23 00 00       	call   802591 <sys_ipc_create_mailbox>
  8001a3:	83 c4 10             	add    $0x10,%esp
  8001a6:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if (handleMB3 < 0) {panic("%~Failed to create MB3\n"); }
  8001a9:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  8001ad:	79 14                	jns    8001c3 <_main+0x18b>
  8001af:	83 ec 04             	sub    $0x4,%esp
  8001b2:	68 13 29 80 00       	push   $0x802913
  8001b7:	6a 29                	push   $0x29
  8001b9:	68 d5 28 80 00       	push   $0x8028d5
  8001be:	e8 16 09 00 00       	call   800ad9 <_panic>

	//Load & Run Senders & Receivers
	cprintf_colored(TEXT_cyan, "%~\n2. Load & Run Senders & Receivers\n") ;
  8001c3:	83 ec 08             	sub    $0x8,%esp
  8001c6:	68 2c 29 80 00       	push   $0x80292c
  8001cb:	6a 03                	push   $0x3
  8001cd:	e8 02 0c 00 00       	call   800dd4 <cprintf_colored>
  8001d2:	83 c4 10             	add    $0x10,%esp

	int32 envIdSenders[NUM_OF_SENDERS];
	for (int i = 0; i < NUM_OF_SENDERS; ++i)
  8001d5:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8001dc:	eb 79                	jmp    800257 <_main+0x21f>
	{
		envIdSenders[i] = sys_create_env("ipc2_sender2", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size) ,(myEnv->percentage_of_WS_pages_to_be_removed));
  8001de:	a1 20 40 80 00       	mov    0x804020,%eax
  8001e3:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  8001e9:	a1 20 40 80 00       	mov    0x804020,%eax
  8001ee:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  8001f4:	a1 20 40 80 00       	mov    0x804020,%eax
  8001f9:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  8001ff:	51                   	push   %ecx
  800200:	52                   	push   %edx
  800201:	50                   	push   %eax
  800202:	68 52 29 80 00       	push   $0x802952
  800207:	e8 f9 1c 00 00       	call   801f05 <sys_create_env>
  80020c:	83 c4 10             	add    $0x10,%esp
  80020f:	89 c2                	mov    %eax,%edx
  800211:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800214:	89 94 85 c8 fd ff ff 	mov    %edx,-0x238(%ebp,%eax,4)
		if (envIdSenders[i] == E_ENV_CREATION_ERROR)
  80021b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80021e:	8b 84 85 c8 fd ff ff 	mov    -0x238(%ebp,%eax,4),%eax
  800225:	83 f8 ee             	cmp    $0xffffffee,%eax
  800228:	75 14                	jne    80023e <_main+0x206>
			panic("NO AVAILABLE ENVs...");
  80022a:	83 ec 04             	sub    $0x4,%esp
  80022d:	68 5f 29 80 00       	push   $0x80295f
  800232:	6a 33                	push   $0x33
  800234:	68 d5 28 80 00       	push   $0x8028d5
  800239:	e8 9b 08 00 00       	call   800ad9 <_panic>
		sys_run_env(envIdSenders[i]);
  80023e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800241:	8b 84 85 c8 fd ff ff 	mov    -0x238(%ebp,%eax,4),%eax
  800248:	83 ec 0c             	sub    $0xc,%esp
  80024b:	50                   	push   %eax
  80024c:	e8 d2 1c 00 00       	call   801f23 <sys_run_env>
  800251:	83 c4 10             	add    $0x10,%esp

	//Load & Run Senders & Receivers
	cprintf_colored(TEXT_cyan, "%~\n2. Load & Run Senders & Receivers\n") ;

	int32 envIdSenders[NUM_OF_SENDERS];
	for (int i = 0; i < NUM_OF_SENDERS; ++i)
  800254:	ff 45 e4             	incl   -0x1c(%ebp)
  800257:	83 7d e4 04          	cmpl   $0x4,-0x1c(%ebp)
  80025b:	7e 81                	jle    8001de <_main+0x1a6>
		if (envIdSenders[i] == E_ENV_CREATION_ERROR)
			panic("NO AVAILABLE ENVs...");
		sys_run_env(envIdSenders[i]);
	}
	int32 envIdSkippedReceivers[NUM_OF_SKIPPED_RECEIVERS];
	for (int i = 0; i < NUM_OF_SKIPPED_RECEIVERS; ++i)
  80025d:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800264:	eb 79                	jmp    8002df <_main+0x2a7>
	{
		envIdSkippedReceivers[i] = sys_create_env("ipc2_receiver3", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size) ,(myEnv->percentage_of_WS_pages_to_be_removed));
  800266:	a1 20 40 80 00       	mov    0x804020,%eax
  80026b:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  800271:	a1 20 40 80 00       	mov    0x804020,%eax
  800276:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  80027c:	a1 20 40 80 00       	mov    0x804020,%eax
  800281:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  800287:	51                   	push   %ecx
  800288:	52                   	push   %edx
  800289:	50                   	push   %eax
  80028a:	68 74 29 80 00       	push   $0x802974
  80028f:	e8 71 1c 00 00       	call   801f05 <sys_create_env>
  800294:	83 c4 10             	add    $0x10,%esp
  800297:	89 c2                	mov    %eax,%edx
  800299:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80029c:	89 94 85 b4 fd ff ff 	mov    %edx,-0x24c(%ebp,%eax,4)
		if (envIdSkippedReceivers[i] == E_ENV_CREATION_ERROR)
  8002a3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8002a6:	8b 84 85 b4 fd ff ff 	mov    -0x24c(%ebp,%eax,4),%eax
  8002ad:	83 f8 ee             	cmp    $0xffffffee,%eax
  8002b0:	75 14                	jne    8002c6 <_main+0x28e>
			panic("NO AVAILABLE ENVs...");
  8002b2:	83 ec 04             	sub    $0x4,%esp
  8002b5:	68 5f 29 80 00       	push   $0x80295f
  8002ba:	6a 3b                	push   $0x3b
  8002bc:	68 d5 28 80 00       	push   $0x8028d5
  8002c1:	e8 13 08 00 00       	call   800ad9 <_panic>
		sys_run_env(envIdSkippedReceivers[i]);
  8002c6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8002c9:	8b 84 85 b4 fd ff ff 	mov    -0x24c(%ebp,%eax,4),%eax
  8002d0:	83 ec 0c             	sub    $0xc,%esp
  8002d3:	50                   	push   %eax
  8002d4:	e8 4a 1c 00 00       	call   801f23 <sys_run_env>
  8002d9:	83 c4 10             	add    $0x10,%esp
		if (envIdSenders[i] == E_ENV_CREATION_ERROR)
			panic("NO AVAILABLE ENVs...");
		sys_run_env(envIdSenders[i]);
	}
	int32 envIdSkippedReceivers[NUM_OF_SKIPPED_RECEIVERS];
	for (int i = 0; i < NUM_OF_SKIPPED_RECEIVERS; ++i)
  8002dc:	ff 45 e0             	incl   -0x20(%ebp)
  8002df:	83 7d e0 04          	cmpl   $0x4,-0x20(%ebp)
  8002e3:	7e 81                	jle    800266 <_main+0x22e>
		if (envIdSkippedReceivers[i] == E_ENV_CREATION_ERROR)
			panic("NO AVAILABLE ENVs...");
		sys_run_env(envIdSkippedReceivers[i]);
	}
	int32 envIdReceivers[NUM_OF_RECEIVERS];
	for (int i = 0; i < NUM_OF_RECEIVERS; ++i)
  8002e5:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
  8002ec:	eb 79                	jmp    800367 <_main+0x32f>
	{
		envIdReceivers[i] = sys_create_env("ipc2_receiver2", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size) ,(myEnv->percentage_of_WS_pages_to_be_removed));
  8002ee:	a1 20 40 80 00       	mov    0x804020,%eax
  8002f3:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  8002f9:	a1 20 40 80 00       	mov    0x804020,%eax
  8002fe:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  800304:	a1 20 40 80 00       	mov    0x804020,%eax
  800309:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  80030f:	51                   	push   %ecx
  800310:	52                   	push   %edx
  800311:	50                   	push   %eax
  800312:	68 83 29 80 00       	push   $0x802983
  800317:	e8 e9 1b 00 00       	call   801f05 <sys_create_env>
  80031c:	83 c4 10             	add    $0x10,%esp
  80031f:	89 c2                	mov    %eax,%edx
  800321:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800324:	89 94 85 78 fd ff ff 	mov    %edx,-0x288(%ebp,%eax,4)
		if (envIdReceivers[i] == E_ENV_CREATION_ERROR)
  80032b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80032e:	8b 84 85 78 fd ff ff 	mov    -0x288(%ebp,%eax,4),%eax
  800335:	83 f8 ee             	cmp    $0xffffffee,%eax
  800338:	75 14                	jne    80034e <_main+0x316>
			panic("NO AVAILABLE ENVs...");
  80033a:	83 ec 04             	sub    $0x4,%esp
  80033d:	68 5f 29 80 00       	push   $0x80295f
  800342:	6a 43                	push   $0x43
  800344:	68 d5 28 80 00       	push   $0x8028d5
  800349:	e8 8b 07 00 00       	call   800ad9 <_panic>
		sys_run_env(envIdReceivers[i]);
  80034e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800351:	8b 84 85 78 fd ff ff 	mov    -0x288(%ebp,%eax,4),%eax
  800358:	83 ec 0c             	sub    $0xc,%esp
  80035b:	50                   	push   %eax
  80035c:	e8 c2 1b 00 00       	call   801f23 <sys_run_env>
  800361:	83 c4 10             	add    $0x10,%esp
		if (envIdSkippedReceivers[i] == E_ENV_CREATION_ERROR)
			panic("NO AVAILABLE ENVs...");
		sys_run_env(envIdSkippedReceivers[i]);
	}
	int32 envIdReceivers[NUM_OF_RECEIVERS];
	for (int i = 0; i < NUM_OF_RECEIVERS; ++i)
  800364:	ff 45 dc             	incl   -0x24(%ebp)
  800367:	83 7d dc 0e          	cmpl   $0xe,-0x24(%ebp)
  80036b:	7e 81                	jle    8002ee <_main+0x2b6>
		if (envIdReceivers[i] == E_ENV_CREATION_ERROR)
			panic("NO AVAILABLE ENVs...");
		sys_run_env(envIdReceivers[i]);
	}
	//Wait until ALL senders & receivers connected to the mailboxes
	while (gettst() != NUM_OF_SENDERS + NUM_OF_RECEIVERS + NUM_OF_SKIPPED_RECEIVERS);
  80036d:	90                   	nop
  80036e:	e8 22 1d 00 00       	call   802095 <gettst>
  800373:	83 f8 19             	cmp    $0x19,%eax
  800376:	75 f6                	jne    80036e <_main+0x336>

	//Fill-up the Local Mailbox of Some Receivers
	cprintf_colored(TEXT_cyan, "%~\n3. Fill-up the Local Mailbox of Some Receivers\n") ;
  800378:	83 ec 08             	sub    $0x8,%esp
  80037b:	68 94 29 80 00       	push   $0x802994
  800380:	6a 03                	push   $0x3
  800382:	e8 4d 0a 00 00       	call   800dd4 <cprintf_colored>
  800387:	83 c4 10             	add    $0x10,%esp
	{
		msg.type = MSG_NULL;
  80038a:	c6 85 25 ff ff ff 02 	movb   $0x2,-0xdb(%ebp)
		msg.senderID = envID;
  800391:	8b 45 c8             	mov    -0x38(%ebp),%eax
  800394:	89 85 1d ff ff ff    	mov    %eax,-0xe3(%ebp)
		msg.receiverID = UINT_MAX;
  80039a:	c7 85 21 ff ff ff ff 	movl   $0xffffffff,-0xdf(%ebp)
  8003a1:	ff ff ff 
		for (int i = 0; i < MB_MAX_MESSAGES; ++i)
  8003a4:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  8003ab:	eb 19                	jmp    8003c6 <_main+0x38e>
		{
			ipc_broadcast(handleMB3, &msg);
  8003ad:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8003b0:	83 ec 08             	sub    $0x8,%esp
  8003b3:	8d 95 1d ff ff ff    	lea    -0xe3(%ebp),%edx
  8003b9:	52                   	push   %edx
  8003ba:	50                   	push   %eax
  8003bb:	e8 c5 1f 00 00       	call   802385 <ipc_broadcast>
  8003c0:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_cyan, "%~\n3. Fill-up the Local Mailbox of Some Receivers\n") ;
	{
		msg.type = MSG_NULL;
		msg.senderID = envID;
		msg.receiverID = UINT_MAX;
		for (int i = 0; i < MB_MAX_MESSAGES; ++i)
  8003c3:	ff 45 d8             	incl   -0x28(%ebp)
  8003c6:	83 7d d8 7f          	cmpl   $0x7f,-0x28(%ebp)
  8003ca:	7e e1                	jle    8003ad <_main+0x375>
			ipc_broadcast(handleMB3, &msg);
		}
	}

	//Acknowledge the Senders to continue their work
	cprintf_colored(TEXT_cyan, "%~\n4. Acknowledge the Senders to continue their work\n") ;
  8003cc:	83 ec 08             	sub    $0x8,%esp
  8003cf:	68 c8 29 80 00       	push   $0x8029c8
  8003d4:	6a 03                	push   $0x3
  8003d6:	e8 f9 09 00 00       	call   800dd4 <cprintf_colored>
  8003db:	83 c4 10             	add    $0x10,%esp
	char ackCmd[NAMELEN] = "__StopOtherProcesses__";
  8003de:	8d 85 38 fd ff ff    	lea    -0x2c8(%ebp),%eax
  8003e4:	bb 4b 2b 80 00       	mov    $0x802b4b,%ebx
  8003e9:	ba 17 00 00 00       	mov    $0x17,%edx
  8003ee:	89 c7                	mov    %eax,%edi
  8003f0:	89 de                	mov    %ebx,%esi
  8003f2:	89 d1                	mov    %edx,%ecx
  8003f4:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8003f6:	8d 95 4f fd ff ff    	lea    -0x2b1(%ebp),%edx
  8003fc:	b9 29 00 00 00       	mov    $0x29,%ecx
  800401:	b0 00                	mov    $0x0,%al
  800403:	89 d7                	mov    %edx,%edi
  800405:	f3 aa                	rep stos %al,%es:(%edi)
	sys_utilities(ackCmd, 0);
  800407:	83 ec 08             	sub    $0x8,%esp
  80040a:	6a 00                	push   $0x0
  80040c:	8d 85 38 fd ff ff    	lea    -0x2c8(%ebp),%eax
  800412:	50                   	push   %eax
  800413:	e8 5b 1d 00 00       	call   802173 <sys_utilities>
  800418:	83 c4 10             	add    $0x10,%esp
//	{
//		ipc_broadcast(handleMBforAck, &msg);
//	}

	//Wait until ALL senders broadcast their messages
	while (gettst() != 2*NUM_OF_SENDERS + NUM_OF_RECEIVERS + NUM_OF_SKIPPED_RECEIVERS);
  80041b:	90                   	nop
  80041c:	e8 74 1c 00 00       	call   802095 <gettst>
  800421:	83 f8 1e             	cmp    $0x1e,%eax
  800424:	75 f6                	jne    80041c <_main+0x3e4>

	//Check the local mailbox of all receivers
	cprintf_colored(TEXT_cyan, "%~\n4. Check the local mailbox of all receivers\n") ;
  800426:	83 ec 08             	sub    $0x8,%esp
  800429:	68 00 2a 80 00       	push   $0x802a00
  80042e:	6a 03                	push   $0x3
  800430:	e8 9f 09 00 00       	call   800dd4 <cprintf_colored>
  800435:	83 c4 10             	add    $0x10,%esp
	{
		char cmd1[NAMELEN*2]  ;
		char finalCmd[NAMELEN*2]  ;
		char separator[2] = "@";
  800438:	66 c7 85 36 fd ff ff 	movw   $0x40,-0x2ca(%ebp)
  80043f:	40 00 
		char checkMBCmd[NAMELEN] = "__CheckLocalMBMsgs@";
  800441:	8d 85 d8 fb ff ff    	lea    -0x428(%ebp),%eax
  800447:	bb 8b 2b 80 00       	mov    $0x802b8b,%ebx
  80044c:	ba 05 00 00 00       	mov    $0x5,%edx
  800451:	89 c7                	mov    %eax,%edi
  800453:	89 de                	mov    %ebx,%esi
  800455:	89 d1                	mov    %edx,%ecx
  800457:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800459:	8d 95 ec fb ff ff    	lea    -0x414(%ebp),%edx
  80045f:	b9 0b 00 00 00       	mov    $0xb,%ecx
  800464:	b8 00 00 00 00       	mov    $0x0,%eax
  800469:	89 d7                	mov    %edx,%edi
  80046b:	f3 ab                	rep stos %eax,%es:(%edi)
		char token[20] ;
		ltostr(NUM_OF_SENDERS, token);strcconcat(checkMBCmd, token, cmd1);strcconcat(cmd1, separator, cmd1);
  80046d:	83 ec 08             	sub    $0x8,%esp
  800470:	8d 85 22 fd ff ff    	lea    -0x2de(%ebp),%eax
  800476:	50                   	push   %eax
  800477:	6a 05                	push   $0x5
  800479:	e8 57 15 00 00       	call   8019d5 <ltostr>
  80047e:	83 c4 10             	add    $0x10,%esp
  800481:	83 ec 04             	sub    $0x4,%esp
  800484:	8d 85 18 fc ff ff    	lea    -0x3e8(%ebp),%eax
  80048a:	50                   	push   %eax
  80048b:	8d 85 22 fd ff ff    	lea    -0x2de(%ebp),%eax
  800491:	50                   	push   %eax
  800492:	8d 85 d8 fb ff ff    	lea    -0x428(%ebp),%eax
  800498:	50                   	push   %eax
  800499:	e8 10 16 00 00       	call   801aae <strcconcat>
  80049e:	83 c4 10             	add    $0x10,%esp
  8004a1:	83 ec 04             	sub    $0x4,%esp
  8004a4:	8d 85 18 fc ff ff    	lea    -0x3e8(%ebp),%eax
  8004aa:	50                   	push   %eax
  8004ab:	8d 85 36 fd ff ff    	lea    -0x2ca(%ebp),%eax
  8004b1:	50                   	push   %eax
  8004b2:	8d 85 18 fc ff ff    	lea    -0x3e8(%ebp),%eax
  8004b8:	50                   	push   %eax
  8004b9:	e8 f0 15 00 00       	call   801aae <strcconcat>
  8004be:	83 c4 10             	add    $0x10,%esp
		int expectedCopyPerMsg = 2;
  8004c1:	c7 45 b4 02 00 00 00 	movl   $0x2,-0x4c(%ebp)
		ltostr(expectedCopyPerMsg, token);strcconcat(cmd1, token, cmd1);strcconcat(cmd1, separator, cmd1);
  8004c8:	83 ec 08             	sub    $0x8,%esp
  8004cb:	8d 85 22 fd ff ff    	lea    -0x2de(%ebp),%eax
  8004d1:	50                   	push   %eax
  8004d2:	ff 75 b4             	pushl  -0x4c(%ebp)
  8004d5:	e8 fb 14 00 00       	call   8019d5 <ltostr>
  8004da:	83 c4 10             	add    $0x10,%esp
  8004dd:	83 ec 04             	sub    $0x4,%esp
  8004e0:	8d 85 18 fc ff ff    	lea    -0x3e8(%ebp),%eax
  8004e6:	50                   	push   %eax
  8004e7:	8d 85 22 fd ff ff    	lea    -0x2de(%ebp),%eax
  8004ed:	50                   	push   %eax
  8004ee:	8d 85 18 fc ff ff    	lea    -0x3e8(%ebp),%eax
  8004f4:	50                   	push   %eax
  8004f5:	e8 b4 15 00 00       	call   801aae <strcconcat>
  8004fa:	83 c4 10             	add    $0x10,%esp
  8004fd:	83 ec 04             	sub    $0x4,%esp
  800500:	8d 85 18 fc ff ff    	lea    -0x3e8(%ebp),%eax
  800506:	50                   	push   %eax
  800507:	8d 85 36 fd ff ff    	lea    -0x2ca(%ebp),%eax
  80050d:	50                   	push   %eax
  80050e:	8d 85 18 fc ff ff    	lea    -0x3e8(%ebp),%eax
  800514:	50                   	push   %eax
  800515:	e8 94 15 00 00       	call   801aae <strcconcat>
  80051a:	83 c4 10             	add    $0x10,%esp
		int expectedMsgType = MSG_DATA;
  80051d:	c7 45 b0 01 00 00 00 	movl   $0x1,-0x50(%ebp)
		ltostr(expectedMsgType, token);strcconcat(cmd1, token, cmd1);strcconcat(cmd1, separator, cmd1);
  800524:	83 ec 08             	sub    $0x8,%esp
  800527:	8d 85 22 fd ff ff    	lea    -0x2de(%ebp),%eax
  80052d:	50                   	push   %eax
  80052e:	ff 75 b0             	pushl  -0x50(%ebp)
  800531:	e8 9f 14 00 00       	call   8019d5 <ltostr>
  800536:	83 c4 10             	add    $0x10,%esp
  800539:	83 ec 04             	sub    $0x4,%esp
  80053c:	8d 85 18 fc ff ff    	lea    -0x3e8(%ebp),%eax
  800542:	50                   	push   %eax
  800543:	8d 85 22 fd ff ff    	lea    -0x2de(%ebp),%eax
  800549:	50                   	push   %eax
  80054a:	8d 85 18 fc ff ff    	lea    -0x3e8(%ebp),%eax
  800550:	50                   	push   %eax
  800551:	e8 58 15 00 00       	call   801aae <strcconcat>
  800556:	83 c4 10             	add    $0x10,%esp
  800559:	83 ec 04             	sub    $0x4,%esp
  80055c:	8d 85 18 fc ff ff    	lea    -0x3e8(%ebp),%eax
  800562:	50                   	push   %eax
  800563:	8d 85 36 fd ff ff    	lea    -0x2ca(%ebp),%eax
  800569:	50                   	push   %eax
  80056a:	8d 85 18 fc ff ff    	lea    -0x3e8(%ebp),%eax
  800570:	50                   	push   %eax
  800571:	e8 38 15 00 00       	call   801aae <strcconcat>
  800576:	83 c4 10             	add    $0x10,%esp
		//Concatenate expected messages (IDs of all senders)
		for (int i = 0; i < NUM_OF_SENDERS; ++i)
  800579:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%ebp)
  800580:	eb 60                	jmp    8005e2 <_main+0x5aa>
		{
			ltostr(envIdSenders[i], token);
  800582:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800585:	8b 84 85 c8 fd ff ff 	mov    -0x238(%ebp,%eax,4),%eax
  80058c:	83 ec 08             	sub    $0x8,%esp
  80058f:	8d 95 22 fd ff ff    	lea    -0x2de(%ebp),%edx
  800595:	52                   	push   %edx
  800596:	50                   	push   %eax
  800597:	e8 39 14 00 00       	call   8019d5 <ltostr>
  80059c:	83 c4 10             	add    $0x10,%esp
			strcconcat(cmd1, token, cmd1);
  80059f:	83 ec 04             	sub    $0x4,%esp
  8005a2:	8d 85 18 fc ff ff    	lea    -0x3e8(%ebp),%eax
  8005a8:	50                   	push   %eax
  8005a9:	8d 85 22 fd ff ff    	lea    -0x2de(%ebp),%eax
  8005af:	50                   	push   %eax
  8005b0:	8d 85 18 fc ff ff    	lea    -0x3e8(%ebp),%eax
  8005b6:	50                   	push   %eax
  8005b7:	e8 f2 14 00 00       	call   801aae <strcconcat>
  8005bc:	83 c4 10             	add    $0x10,%esp
			strcconcat(cmd1, separator, cmd1);
  8005bf:	83 ec 04             	sub    $0x4,%esp
  8005c2:	8d 85 18 fc ff ff    	lea    -0x3e8(%ebp),%eax
  8005c8:	50                   	push   %eax
  8005c9:	8d 85 36 fd ff ff    	lea    -0x2ca(%ebp),%eax
  8005cf:	50                   	push   %eax
  8005d0:	8d 85 18 fc ff ff    	lea    -0x3e8(%ebp),%eax
  8005d6:	50                   	push   %eax
  8005d7:	e8 d2 14 00 00       	call   801aae <strcconcat>
  8005dc:	83 c4 10             	add    $0x10,%esp
		int expectedCopyPerMsg = 2;
		ltostr(expectedCopyPerMsg, token);strcconcat(cmd1, token, cmd1);strcconcat(cmd1, separator, cmd1);
		int expectedMsgType = MSG_DATA;
		ltostr(expectedMsgType, token);strcconcat(cmd1, token, cmd1);strcconcat(cmd1, separator, cmd1);
		//Concatenate expected messages (IDs of all senders)
		for (int i = 0; i < NUM_OF_SENDERS; ++i)
  8005df:	ff 45 d4             	incl   -0x2c(%ebp)
  8005e2:	83 7d d4 04          	cmpl   $0x4,-0x2c(%ebp)
  8005e6:	7e 9a                	jle    800582 <_main+0x54a>
			ltostr(envIdSenders[i], token);
			strcconcat(cmd1, token, cmd1);
			strcconcat(cmd1, separator, cmd1);
		}
		//Check local mailbox of each receiver
		for (int i = 0; i < NUM_OF_RECEIVERS; ++i)
  8005e8:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
  8005ef:	e9 8d 00 00 00       	jmp    800681 <_main+0x649>
		{
			bool found = 0;
  8005f4:	c7 85 1c fd ff ff 00 	movl   $0x0,-0x2e4(%ebp)
  8005fb:	00 00 00 
			ltostr(envIdReceivers[i], token);
  8005fe:	8b 45 d0             	mov    -0x30(%ebp),%eax
  800601:	8b 84 85 78 fd ff ff 	mov    -0x288(%ebp,%eax,4),%eax
  800608:	83 ec 08             	sub    $0x8,%esp
  80060b:	8d 95 22 fd ff ff    	lea    -0x2de(%ebp),%edx
  800611:	52                   	push   %edx
  800612:	50                   	push   %eax
  800613:	e8 bd 13 00 00       	call   8019d5 <ltostr>
  800618:	83 c4 10             	add    $0x10,%esp
			strcconcat(cmd1, token, finalCmd);
  80061b:	83 ec 04             	sub    $0x4,%esp
  80061e:	8d 85 98 fc ff ff    	lea    -0x368(%ebp),%eax
  800624:	50                   	push   %eax
  800625:	8d 85 22 fd ff ff    	lea    -0x2de(%ebp),%eax
  80062b:	50                   	push   %eax
  80062c:	8d 85 18 fc ff ff    	lea    -0x3e8(%ebp),%eax
  800632:	50                   	push   %eax
  800633:	e8 76 14 00 00       	call   801aae <strcconcat>
  800638:	83 c4 10             	add    $0x10,%esp
			//cprintf("finalCmd is: %s\n", finalCmd);
			sys_utilities(finalCmd, (uint32)&found);
  80063b:	8d 85 1c fd ff ff    	lea    -0x2e4(%ebp),%eax
  800641:	83 ec 08             	sub    $0x8,%esp
  800644:	50                   	push   %eax
  800645:	8d 85 98 fc ff ff    	lea    -0x368(%ebp),%eax
  80064b:	50                   	push   %eax
  80064c:	e8 22 1b 00 00       	call   802173 <sys_utilities>
  800651:	83 c4 10             	add    $0x10,%esp
			if (found != 1) panic("Broadcast failed! receiver %d doesn't get all messages", envIdReceivers[i]);
  800654:	8b 85 1c fd ff ff    	mov    -0x2e4(%ebp),%eax
  80065a:	83 f8 01             	cmp    $0x1,%eax
  80065d:	74 1f                	je     80067e <_main+0x646>
  80065f:	8b 45 d0             	mov    -0x30(%ebp),%eax
  800662:	8b 84 85 78 fd ff ff 	mov    -0x288(%ebp,%eax,4),%eax
  800669:	50                   	push   %eax
  80066a:	68 30 2a 80 00       	push   $0x802a30
  80066f:	68 81 00 00 00       	push   $0x81
  800674:	68 d5 28 80 00       	push   $0x8028d5
  800679:	e8 5b 04 00 00       	call   800ad9 <_panic>
			ltostr(envIdSenders[i], token);
			strcconcat(cmd1, token, cmd1);
			strcconcat(cmd1, separator, cmd1);
		}
		//Check local mailbox of each receiver
		for (int i = 0; i < NUM_OF_RECEIVERS; ++i)
  80067e:	ff 45 d0             	incl   -0x30(%ebp)
  800681:	83 7d d0 0e          	cmpl   $0xe,-0x30(%ebp)
  800685:	0f 8e 69 ff ff ff    	jle    8005f4 <_main+0x5bc>
			sys_utilities(finalCmd, (uint32)&found);
			if (found != 1) panic("Broadcast failed! receiver %d doesn't get all messages", envIdReceivers[i]);
		}
		//Check local mailbox of skipped receivers
		{
			ltostr(MB_MAX_MESSAGES, token);strcconcat(checkMBCmd, token, cmd1);strcconcat(cmd1, separator, cmd1);
  80068b:	83 ec 08             	sub    $0x8,%esp
  80068e:	8d 85 22 fd ff ff    	lea    -0x2de(%ebp),%eax
  800694:	50                   	push   %eax
  800695:	68 80 00 00 00       	push   $0x80
  80069a:	e8 36 13 00 00       	call   8019d5 <ltostr>
  80069f:	83 c4 10             	add    $0x10,%esp
  8006a2:	83 ec 04             	sub    $0x4,%esp
  8006a5:	8d 85 18 fc ff ff    	lea    -0x3e8(%ebp),%eax
  8006ab:	50                   	push   %eax
  8006ac:	8d 85 22 fd ff ff    	lea    -0x2de(%ebp),%eax
  8006b2:	50                   	push   %eax
  8006b3:	8d 85 d8 fb ff ff    	lea    -0x428(%ebp),%eax
  8006b9:	50                   	push   %eax
  8006ba:	e8 ef 13 00 00       	call   801aae <strcconcat>
  8006bf:	83 c4 10             	add    $0x10,%esp
  8006c2:	83 ec 04             	sub    $0x4,%esp
  8006c5:	8d 85 18 fc ff ff    	lea    -0x3e8(%ebp),%eax
  8006cb:	50                   	push   %eax
  8006cc:	8d 85 36 fd ff ff    	lea    -0x2ca(%ebp),%eax
  8006d2:	50                   	push   %eax
  8006d3:	8d 85 18 fc ff ff    	lea    -0x3e8(%ebp),%eax
  8006d9:	50                   	push   %eax
  8006da:	e8 cf 13 00 00       	call   801aae <strcconcat>
  8006df:	83 c4 10             	add    $0x10,%esp
			expectedCopyPerMsg = 1;
  8006e2:	c7 45 b4 01 00 00 00 	movl   $0x1,-0x4c(%ebp)
			ltostr(expectedCopyPerMsg, token);strcconcat(cmd1, token, cmd1);strcconcat(cmd1, separator, cmd1);
  8006e9:	83 ec 08             	sub    $0x8,%esp
  8006ec:	8d 85 22 fd ff ff    	lea    -0x2de(%ebp),%eax
  8006f2:	50                   	push   %eax
  8006f3:	ff 75 b4             	pushl  -0x4c(%ebp)
  8006f6:	e8 da 12 00 00       	call   8019d5 <ltostr>
  8006fb:	83 c4 10             	add    $0x10,%esp
  8006fe:	83 ec 04             	sub    $0x4,%esp
  800701:	8d 85 18 fc ff ff    	lea    -0x3e8(%ebp),%eax
  800707:	50                   	push   %eax
  800708:	8d 85 22 fd ff ff    	lea    -0x2de(%ebp),%eax
  80070e:	50                   	push   %eax
  80070f:	8d 85 18 fc ff ff    	lea    -0x3e8(%ebp),%eax
  800715:	50                   	push   %eax
  800716:	e8 93 13 00 00       	call   801aae <strcconcat>
  80071b:	83 c4 10             	add    $0x10,%esp
  80071e:	83 ec 04             	sub    $0x4,%esp
  800721:	8d 85 18 fc ff ff    	lea    -0x3e8(%ebp),%eax
  800727:	50                   	push   %eax
  800728:	8d 85 36 fd ff ff    	lea    -0x2ca(%ebp),%eax
  80072e:	50                   	push   %eax
  80072f:	8d 85 18 fc ff ff    	lea    -0x3e8(%ebp),%eax
  800735:	50                   	push   %eax
  800736:	e8 73 13 00 00       	call   801aae <strcconcat>
  80073b:	83 c4 10             	add    $0x10,%esp
			expectedMsgType = MSG_NULL;
  80073e:	c7 45 b0 02 00 00 00 	movl   $0x2,-0x50(%ebp)
			ltostr(expectedMsgType, token);strcconcat(cmd1, token, cmd1);strcconcat(cmd1, separator, cmd1);
  800745:	83 ec 08             	sub    $0x8,%esp
  800748:	8d 85 22 fd ff ff    	lea    -0x2de(%ebp),%eax
  80074e:	50                   	push   %eax
  80074f:	ff 75 b0             	pushl  -0x50(%ebp)
  800752:	e8 7e 12 00 00       	call   8019d5 <ltostr>
  800757:	83 c4 10             	add    $0x10,%esp
  80075a:	83 ec 04             	sub    $0x4,%esp
  80075d:	8d 85 18 fc ff ff    	lea    -0x3e8(%ebp),%eax
  800763:	50                   	push   %eax
  800764:	8d 85 22 fd ff ff    	lea    -0x2de(%ebp),%eax
  80076a:	50                   	push   %eax
  80076b:	8d 85 18 fc ff ff    	lea    -0x3e8(%ebp),%eax
  800771:	50                   	push   %eax
  800772:	e8 37 13 00 00       	call   801aae <strcconcat>
  800777:	83 c4 10             	add    $0x10,%esp
  80077a:	83 ec 04             	sub    $0x4,%esp
  80077d:	8d 85 18 fc ff ff    	lea    -0x3e8(%ebp),%eax
  800783:	50                   	push   %eax
  800784:	8d 85 36 fd ff ff    	lea    -0x2ca(%ebp),%eax
  80078a:	50                   	push   %eax
  80078b:	8d 85 18 fc ff ff    	lea    -0x3e8(%ebp),%eax
  800791:	50                   	push   %eax
  800792:	e8 17 13 00 00       	call   801aae <strcconcat>
  800797:	83 c4 10             	add    $0x10,%esp

			for (int i = 0; i < NUM_OF_SKIPPED_RECEIVERS; ++i)
  80079a:	c7 45 cc 00 00 00 00 	movl   $0x0,-0x34(%ebp)
  8007a1:	e9 8d 00 00 00       	jmp    800833 <_main+0x7fb>
			{
				bool found = 0;
  8007a6:	c7 85 18 fd ff ff 00 	movl   $0x0,-0x2e8(%ebp)
  8007ad:	00 00 00 
				ltostr(envIdSkippedReceivers[i], token);
  8007b0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8007b3:	8b 84 85 b4 fd ff ff 	mov    -0x24c(%ebp,%eax,4),%eax
  8007ba:	83 ec 08             	sub    $0x8,%esp
  8007bd:	8d 95 22 fd ff ff    	lea    -0x2de(%ebp),%edx
  8007c3:	52                   	push   %edx
  8007c4:	50                   	push   %eax
  8007c5:	e8 0b 12 00 00       	call   8019d5 <ltostr>
  8007ca:	83 c4 10             	add    $0x10,%esp
				strcconcat(cmd1, token, finalCmd);
  8007cd:	83 ec 04             	sub    $0x4,%esp
  8007d0:	8d 85 98 fc ff ff    	lea    -0x368(%ebp),%eax
  8007d6:	50                   	push   %eax
  8007d7:	8d 85 22 fd ff ff    	lea    -0x2de(%ebp),%eax
  8007dd:	50                   	push   %eax
  8007de:	8d 85 18 fc ff ff    	lea    -0x3e8(%ebp),%eax
  8007e4:	50                   	push   %eax
  8007e5:	e8 c4 12 00 00       	call   801aae <strcconcat>
  8007ea:	83 c4 10             	add    $0x10,%esp
				//cprintf("finalCmd is: %s\n", finalCmd);
				sys_utilities(finalCmd, (uint32)&found);
  8007ed:	8d 85 18 fd ff ff    	lea    -0x2e8(%ebp),%eax
  8007f3:	83 ec 08             	sub    $0x8,%esp
  8007f6:	50                   	push   %eax
  8007f7:	8d 85 98 fc ff ff    	lea    -0x368(%ebp),%eax
  8007fd:	50                   	push   %eax
  8007fe:	e8 70 19 00 00       	call   802173 <sys_utilities>
  800803:	83 c4 10             	add    $0x10,%esp
				if (found != 1) panic("Broadcast failed! receiver %d doesn't get all NULL messages", envIdReceivers[i]);
  800806:	8b 85 18 fd ff ff    	mov    -0x2e8(%ebp),%eax
  80080c:	83 f8 01             	cmp    $0x1,%eax
  80080f:	74 1f                	je     800830 <_main+0x7f8>
  800811:	8b 45 cc             	mov    -0x34(%ebp),%eax
  800814:	8b 84 85 78 fd ff ff 	mov    -0x288(%ebp,%eax,4),%eax
  80081b:	50                   	push   %eax
  80081c:	68 68 2a 80 00       	push   $0x802a68
  800821:	68 92 00 00 00       	push   $0x92
  800826:	68 d5 28 80 00       	push   $0x8028d5
  80082b:	e8 a9 02 00 00       	call   800ad9 <_panic>
			expectedCopyPerMsg = 1;
			ltostr(expectedCopyPerMsg, token);strcconcat(cmd1, token, cmd1);strcconcat(cmd1, separator, cmd1);
			expectedMsgType = MSG_NULL;
			ltostr(expectedMsgType, token);strcconcat(cmd1, token, cmd1);strcconcat(cmd1, separator, cmd1);

			for (int i = 0; i < NUM_OF_SKIPPED_RECEIVERS; ++i)
  800830:	ff 45 cc             	incl   -0x34(%ebp)
  800833:	83 7d cc 04          	cmpl   $0x4,-0x34(%ebp)
  800837:	0f 8e 69 ff ff ff    	jle    8007a6 <_main+0x76e>
			}
		}
	}

	//Acknowledge all receivers to finish
	rsttst();
  80083d:	e8 d9 17 00 00       	call   80201b <rsttst>

	cprintf_colored(TEXT_light_green, "Congratulations!! IPC#2 test M-N broadcast messages with skipped receivers completed successfully!!\n\n\n");
  800842:	83 ec 08             	sub    $0x8,%esp
  800845:	68 a4 2a 80 00       	push   $0x802aa4
  80084a:	6a 0a                	push   $0xa
  80084c:	e8 83 05 00 00       	call   800dd4 <cprintf_colored>
  800851:	83 c4 10             	add    $0x10,%esp

}
  800854:	90                   	nop
  800855:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800858:	5b                   	pop    %ebx
  800859:	5e                   	pop    %esi
  80085a:	5f                   	pop    %edi
  80085b:	5d                   	pop    %ebp
  80085c:	c3                   	ret    

0080085d <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80085d:	55                   	push   %ebp
  80085e:	89 e5                	mov    %esp,%ebp
  800860:	57                   	push   %edi
  800861:	56                   	push   %esi
  800862:	53                   	push   %ebx
  800863:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800869:	e8 05 17 00 00       	call   801f73 <sys_getenvindex>
  80086e:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800871:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800874:	89 d0                	mov    %edx,%eax
  800876:	c1 e0 03             	shl    $0x3,%eax
  800879:	01 d0                	add    %edx,%eax
  80087b:	c1 e0 05             	shl    $0x5,%eax
  80087e:	01 d0                	add    %edx,%eax
  800880:	c1 e0 04             	shl    $0x4,%eax
  800883:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800888:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80088d:	a1 20 40 80 00       	mov    0x804020,%eax
  800892:	8a 40 10             	mov    0x10(%eax),%al
  800895:	84 c0                	test   %al,%al
  800897:	74 0d                	je     8008a6 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800899:	a1 20 40 80 00       	mov    0x804020,%eax
  80089e:	83 c0 10             	add    $0x10,%eax
  8008a1:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8008a6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8008aa:	7e 0a                	jle    8008b6 <libmain+0x59>
		binaryname = argv[0];
  8008ac:	8b 45 0c             	mov    0xc(%ebp),%eax
  8008af:	8b 00                	mov    (%eax),%eax
  8008b1:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  8008b6:	83 ec 08             	sub    $0x8,%esp
  8008b9:	ff 75 0c             	pushl  0xc(%ebp)
  8008bc:	ff 75 08             	pushl  0x8(%ebp)
  8008bf:	e8 74 f7 ff ff       	call   800038 <_main>
  8008c4:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8008c7:	a1 00 40 80 00       	mov    0x804000,%eax
  8008cc:	85 c0                	test   %eax,%eax
  8008ce:	0f 84 d3 01 00 00    	je     800aa7 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8008d4:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8008da:	bb 47 2d 80 00       	mov    $0x802d47,%ebx
  8008df:	ba 0e 00 00 00       	mov    $0xe,%edx
  8008e4:	89 c7                	mov    %eax,%edi
  8008e6:	89 de                	mov    %ebx,%esi
  8008e8:	89 d1                	mov    %edx,%ecx
  8008ea:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8008ec:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8008f2:	b9 56 00 00 00       	mov    $0x56,%ecx
  8008f7:	b0 00                	mov    $0x0,%al
  8008f9:	89 d7                	mov    %edx,%edi
  8008fb:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8008fd:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800904:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800907:	83 ec 08             	sub    $0x8,%esp
  80090a:	50                   	push   %eax
  80090b:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800911:	50                   	push   %eax
  800912:	e8 5c 18 00 00       	call   802173 <sys_utilities>
  800917:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80091a:	e8 dc 13 00 00       	call   801cfb <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80091f:	83 ec 0c             	sub    $0xc,%esp
  800922:	68 e4 2b 80 00       	push   $0x802be4
  800927:	e8 7b 04 00 00       	call   800da7 <cprintf>
  80092c:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80092f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800932:	85 c0                	test   %eax,%eax
  800934:	74 58                	je     80098e <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800936:	e8 56 18 00 00       	call   802191 <sys_get_optimal_num_faults>
  80093b:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80093e:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800944:	bb ab 2d 80 00       	mov    $0x802dab,%ebx
  800949:	ba 11 00 00 00       	mov    $0x11,%edx
  80094e:	89 c7                	mov    %eax,%edi
  800950:	89 de                	mov    %ebx,%esi
  800952:	89 d1                	mov    %edx,%ecx
  800954:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800956:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800959:	b9 53 00 00 00       	mov    $0x53,%ecx
  80095e:	b0 00                	mov    $0x0,%al
  800960:	89 d7                	mov    %edx,%edi
  800962:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800964:	83 ec 08             	sub    $0x8,%esp
  800967:	ff 75 dc             	pushl  -0x24(%ebp)
  80096a:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800970:	50                   	push   %eax
  800971:	e8 fd 17 00 00       	call   802173 <sys_utilities>
  800976:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800979:	83 ec 08             	sub    $0x8,%esp
  80097c:	ff 75 dc             	pushl  -0x24(%ebp)
  80097f:	68 0c 2c 80 00       	push   $0x802c0c
  800984:	e8 1e 04 00 00       	call   800da7 <cprintf>
  800989:	83 c4 10             	add    $0x10,%esp
  80098c:	eb 59                	jmp    8009e7 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80098e:	a1 20 40 80 00       	mov    0x804020,%eax
  800993:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800999:	a1 20 40 80 00       	mov    0x804020,%eax
  80099e:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8009a4:	83 ec 04             	sub    $0x4,%esp
  8009a7:	52                   	push   %edx
  8009a8:	50                   	push   %eax
  8009a9:	68 30 2c 80 00       	push   $0x802c30
  8009ae:	e8 f4 03 00 00       	call   800da7 <cprintf>
  8009b3:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8009b6:	a1 20 40 80 00       	mov    0x804020,%eax
  8009bb:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8009c1:	a1 20 40 80 00       	mov    0x804020,%eax
  8009c6:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8009cc:	a1 20 40 80 00       	mov    0x804020,%eax
  8009d1:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8009d7:	51                   	push   %ecx
  8009d8:	52                   	push   %edx
  8009d9:	50                   	push   %eax
  8009da:	68 5c 2c 80 00       	push   $0x802c5c
  8009df:	e8 c3 03 00 00       	call   800da7 <cprintf>
  8009e4:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8009e7:	a1 20 40 80 00       	mov    0x804020,%eax
  8009ec:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8009f2:	83 ec 08             	sub    $0x8,%esp
  8009f5:	50                   	push   %eax
  8009f6:	68 b9 2c 80 00       	push   $0x802cb9
  8009fb:	e8 a7 03 00 00       	call   800da7 <cprintf>
  800a00:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800a03:	83 ec 0c             	sub    $0xc,%esp
  800a06:	68 d2 2c 80 00       	push   $0x802cd2
  800a0b:	e8 97 03 00 00       	call   800da7 <cprintf>
  800a10:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800a13:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800a1a:	eb 28                	jmp    800a44 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800a1c:	a1 20 40 80 00       	mov    0x804020,%eax
  800a21:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800a24:	81 c2 74 04 00 00    	add    $0x474,%edx
  800a2a:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800a2d:	83 ec 04             	sub    $0x4,%esp
  800a30:	50                   	push   %eax
  800a31:	ff 75 e4             	pushl  -0x1c(%ebp)
  800a34:	68 ee 2c 80 00       	push   $0x802cee
  800a39:	e8 69 03 00 00       	call   800da7 <cprintf>
  800a3e:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800a41:	ff 45 e4             	incl   -0x1c(%ebp)
  800a44:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800a48:	7e d2                	jle    800a1c <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800a4a:	83 ec 0c             	sub    $0xc,%esp
  800a4d:	68 fd 2c 80 00       	push   $0x802cfd
  800a52:	e8 50 03 00 00       	call   800da7 <cprintf>
  800a57:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800a5a:	a1 20 40 80 00       	mov    0x804020,%eax
  800a5f:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800a65:	83 ec 08             	sub    $0x8,%esp
  800a68:	50                   	push   %eax
  800a69:	68 04 2d 80 00       	push   $0x802d04
  800a6e:	e8 34 03 00 00       	call   800da7 <cprintf>
  800a73:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800a76:	a1 20 40 80 00       	mov    0x804020,%eax
  800a7b:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800a81:	83 ec 08             	sub    $0x8,%esp
  800a84:	50                   	push   %eax
  800a85:	68 24 2d 80 00       	push   $0x802d24
  800a8a:	e8 18 03 00 00       	call   800da7 <cprintf>
  800a8f:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800a92:	83 ec 0c             	sub    $0xc,%esp
  800a95:	68 e4 2b 80 00       	push   $0x802be4
  800a9a:	e8 08 03 00 00       	call   800da7 <cprintf>
  800a9f:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800aa2:	e8 6e 12 00 00       	call   801d15 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800aa7:	e8 1f 00 00 00       	call   800acb <exit>
}
  800aac:	90                   	nop
  800aad:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800ab0:	5b                   	pop    %ebx
  800ab1:	5e                   	pop    %esi
  800ab2:	5f                   	pop    %edi
  800ab3:	5d                   	pop    %ebp
  800ab4:	c3                   	ret    

00800ab5 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800ab5:	55                   	push   %ebp
  800ab6:	89 e5                	mov    %esp,%ebp
  800ab8:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800abb:	83 ec 0c             	sub    $0xc,%esp
  800abe:	6a 00                	push   $0x0
  800ac0:	e8 7a 14 00 00       	call   801f3f <sys_destroy_env>
  800ac5:	83 c4 10             	add    $0x10,%esp
}
  800ac8:	90                   	nop
  800ac9:	c9                   	leave  
  800aca:	c3                   	ret    

00800acb <exit>:

void
exit(void)
{
  800acb:	55                   	push   %ebp
  800acc:	89 e5                	mov    %esp,%ebp
  800ace:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800ad1:	e8 cf 14 00 00       	call   801fa5 <sys_exit_env>
}
  800ad6:	90                   	nop
  800ad7:	c9                   	leave  
  800ad8:	c3                   	ret    

00800ad9 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800ad9:	55                   	push   %ebp
  800ada:	89 e5                	mov    %esp,%ebp
  800adc:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800adf:	8d 45 10             	lea    0x10(%ebp),%eax
  800ae2:	83 c0 04             	add    $0x4,%eax
  800ae5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800ae8:	a1 28 41 80 00       	mov    0x804128,%eax
  800aed:	85 c0                	test   %eax,%eax
  800aef:	74 16                	je     800b07 <_panic+0x2e>
		cprintf("%s: ", argv0);
  800af1:	a1 28 41 80 00       	mov    0x804128,%eax
  800af6:	83 ec 08             	sub    $0x8,%esp
  800af9:	50                   	push   %eax
  800afa:	68 10 2e 80 00       	push   $0x802e10
  800aff:	e8 a3 02 00 00       	call   800da7 <cprintf>
  800b04:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800b07:	a1 04 40 80 00       	mov    0x804004,%eax
  800b0c:	83 ec 0c             	sub    $0xc,%esp
  800b0f:	ff 75 0c             	pushl  0xc(%ebp)
  800b12:	ff 75 08             	pushl  0x8(%ebp)
  800b15:	50                   	push   %eax
  800b16:	68 18 2e 80 00       	push   $0x802e18
  800b1b:	6a 74                	push   $0x74
  800b1d:	e8 b2 02 00 00       	call   800dd4 <cprintf_colored>
  800b22:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800b25:	8b 45 10             	mov    0x10(%ebp),%eax
  800b28:	83 ec 08             	sub    $0x8,%esp
  800b2b:	ff 75 f4             	pushl  -0xc(%ebp)
  800b2e:	50                   	push   %eax
  800b2f:	e8 04 02 00 00       	call   800d38 <vcprintf>
  800b34:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800b37:	83 ec 08             	sub    $0x8,%esp
  800b3a:	6a 00                	push   $0x0
  800b3c:	68 40 2e 80 00       	push   $0x802e40
  800b41:	e8 f2 01 00 00       	call   800d38 <vcprintf>
  800b46:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800b49:	e8 7d ff ff ff       	call   800acb <exit>

	// should not return here
	while (1) ;
  800b4e:	eb fe                	jmp    800b4e <_panic+0x75>

00800b50 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800b50:	55                   	push   %ebp
  800b51:	89 e5                	mov    %esp,%ebp
  800b53:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800b56:	a1 20 40 80 00       	mov    0x804020,%eax
  800b5b:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800b61:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b64:	39 c2                	cmp    %eax,%edx
  800b66:	74 14                	je     800b7c <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800b68:	83 ec 04             	sub    $0x4,%esp
  800b6b:	68 44 2e 80 00       	push   $0x802e44
  800b70:	6a 26                	push   $0x26
  800b72:	68 90 2e 80 00       	push   $0x802e90
  800b77:	e8 5d ff ff ff       	call   800ad9 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800b7c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800b83:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800b8a:	e9 c5 00 00 00       	jmp    800c54 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800b8f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b92:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800b99:	8b 45 08             	mov    0x8(%ebp),%eax
  800b9c:	01 d0                	add    %edx,%eax
  800b9e:	8b 00                	mov    (%eax),%eax
  800ba0:	85 c0                	test   %eax,%eax
  800ba2:	75 08                	jne    800bac <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800ba4:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800ba7:	e9 a5 00 00 00       	jmp    800c51 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800bac:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800bb3:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800bba:	eb 69                	jmp    800c25 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800bbc:	a1 20 40 80 00       	mov    0x804020,%eax
  800bc1:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800bc7:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800bca:	89 d0                	mov    %edx,%eax
  800bcc:	01 c0                	add    %eax,%eax
  800bce:	01 d0                	add    %edx,%eax
  800bd0:	c1 e0 03             	shl    $0x3,%eax
  800bd3:	01 c8                	add    %ecx,%eax
  800bd5:	8a 40 04             	mov    0x4(%eax),%al
  800bd8:	84 c0                	test   %al,%al
  800bda:	75 46                	jne    800c22 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800bdc:	a1 20 40 80 00       	mov    0x804020,%eax
  800be1:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800be7:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800bea:	89 d0                	mov    %edx,%eax
  800bec:	01 c0                	add    %eax,%eax
  800bee:	01 d0                	add    %edx,%eax
  800bf0:	c1 e0 03             	shl    $0x3,%eax
  800bf3:	01 c8                	add    %ecx,%eax
  800bf5:	8b 00                	mov    (%eax),%eax
  800bf7:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800bfa:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800bfd:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800c02:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800c04:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c07:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800c0e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c11:	01 c8                	add    %ecx,%eax
  800c13:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800c15:	39 c2                	cmp    %eax,%edx
  800c17:	75 09                	jne    800c22 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800c19:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800c20:	eb 15                	jmp    800c37 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800c22:	ff 45 e8             	incl   -0x18(%ebp)
  800c25:	a1 20 40 80 00       	mov    0x804020,%eax
  800c2a:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800c30:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800c33:	39 c2                	cmp    %eax,%edx
  800c35:	77 85                	ja     800bbc <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800c37:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800c3b:	75 14                	jne    800c51 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800c3d:	83 ec 04             	sub    $0x4,%esp
  800c40:	68 9c 2e 80 00       	push   $0x802e9c
  800c45:	6a 3a                	push   $0x3a
  800c47:	68 90 2e 80 00       	push   $0x802e90
  800c4c:	e8 88 fe ff ff       	call   800ad9 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800c51:	ff 45 f0             	incl   -0x10(%ebp)
  800c54:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c57:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800c5a:	0f 8c 2f ff ff ff    	jl     800b8f <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800c60:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800c67:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800c6e:	eb 26                	jmp    800c96 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800c70:	a1 20 40 80 00       	mov    0x804020,%eax
  800c75:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800c7b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800c7e:	89 d0                	mov    %edx,%eax
  800c80:	01 c0                	add    %eax,%eax
  800c82:	01 d0                	add    %edx,%eax
  800c84:	c1 e0 03             	shl    $0x3,%eax
  800c87:	01 c8                	add    %ecx,%eax
  800c89:	8a 40 04             	mov    0x4(%eax),%al
  800c8c:	3c 01                	cmp    $0x1,%al
  800c8e:	75 03                	jne    800c93 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800c90:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800c93:	ff 45 e0             	incl   -0x20(%ebp)
  800c96:	a1 20 40 80 00       	mov    0x804020,%eax
  800c9b:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800ca1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800ca4:	39 c2                	cmp    %eax,%edx
  800ca6:	77 c8                	ja     800c70 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800ca8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800cab:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800cae:	74 14                	je     800cc4 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800cb0:	83 ec 04             	sub    $0x4,%esp
  800cb3:	68 f0 2e 80 00       	push   $0x802ef0
  800cb8:	6a 44                	push   $0x44
  800cba:	68 90 2e 80 00       	push   $0x802e90
  800cbf:	e8 15 fe ff ff       	call   800ad9 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800cc4:	90                   	nop
  800cc5:	c9                   	leave  
  800cc6:	c3                   	ret    

00800cc7 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800cc7:	55                   	push   %ebp
  800cc8:	89 e5                	mov    %esp,%ebp
  800cca:	53                   	push   %ebx
  800ccb:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800cce:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cd1:	8b 00                	mov    (%eax),%eax
  800cd3:	8d 48 01             	lea    0x1(%eax),%ecx
  800cd6:	8b 55 0c             	mov    0xc(%ebp),%edx
  800cd9:	89 0a                	mov    %ecx,(%edx)
  800cdb:	8b 55 08             	mov    0x8(%ebp),%edx
  800cde:	88 d1                	mov    %dl,%cl
  800ce0:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ce3:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800ce7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cea:	8b 00                	mov    (%eax),%eax
  800cec:	3d ff 00 00 00       	cmp    $0xff,%eax
  800cf1:	75 30                	jne    800d23 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800cf3:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800cf9:	a0 40 40 80 00       	mov    0x804040,%al
  800cfe:	0f b6 c0             	movzbl %al,%eax
  800d01:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800d04:	8b 09                	mov    (%ecx),%ecx
  800d06:	89 cb                	mov    %ecx,%ebx
  800d08:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800d0b:	83 c1 08             	add    $0x8,%ecx
  800d0e:	52                   	push   %edx
  800d0f:	50                   	push   %eax
  800d10:	53                   	push   %ebx
  800d11:	51                   	push   %ecx
  800d12:	e8 a0 0f 00 00       	call   801cb7 <sys_cputs>
  800d17:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800d1a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d1d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800d23:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d26:	8b 40 04             	mov    0x4(%eax),%eax
  800d29:	8d 50 01             	lea    0x1(%eax),%edx
  800d2c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d2f:	89 50 04             	mov    %edx,0x4(%eax)
}
  800d32:	90                   	nop
  800d33:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800d36:	c9                   	leave  
  800d37:	c3                   	ret    

00800d38 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800d38:	55                   	push   %ebp
  800d39:	89 e5                	mov    %esp,%ebp
  800d3b:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800d41:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800d48:	00 00 00 
	b.cnt = 0;
  800d4b:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800d52:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800d55:	ff 75 0c             	pushl  0xc(%ebp)
  800d58:	ff 75 08             	pushl  0x8(%ebp)
  800d5b:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800d61:	50                   	push   %eax
  800d62:	68 c7 0c 80 00       	push   $0x800cc7
  800d67:	e8 5a 02 00 00       	call   800fc6 <vprintfmt>
  800d6c:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800d6f:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800d75:	a0 40 40 80 00       	mov    0x804040,%al
  800d7a:	0f b6 c0             	movzbl %al,%eax
  800d7d:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800d83:	52                   	push   %edx
  800d84:	50                   	push   %eax
  800d85:	51                   	push   %ecx
  800d86:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800d8c:	83 c0 08             	add    $0x8,%eax
  800d8f:	50                   	push   %eax
  800d90:	e8 22 0f 00 00       	call   801cb7 <sys_cputs>
  800d95:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800d98:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800d9f:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800da5:	c9                   	leave  
  800da6:	c3                   	ret    

00800da7 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800da7:	55                   	push   %ebp
  800da8:	89 e5                	mov    %esp,%ebp
  800daa:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800dad:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800db4:	8d 45 0c             	lea    0xc(%ebp),%eax
  800db7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800dba:	8b 45 08             	mov    0x8(%ebp),%eax
  800dbd:	83 ec 08             	sub    $0x8,%esp
  800dc0:	ff 75 f4             	pushl  -0xc(%ebp)
  800dc3:	50                   	push   %eax
  800dc4:	e8 6f ff ff ff       	call   800d38 <vcprintf>
  800dc9:	83 c4 10             	add    $0x10,%esp
  800dcc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800dcf:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800dd2:	c9                   	leave  
  800dd3:	c3                   	ret    

00800dd4 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800dd4:	55                   	push   %ebp
  800dd5:	89 e5                	mov    %esp,%ebp
  800dd7:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800dda:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800de1:	8b 45 08             	mov    0x8(%ebp),%eax
  800de4:	c1 e0 08             	shl    $0x8,%eax
  800de7:	a3 2c 41 80 00       	mov    %eax,0x80412c
	va_start(ap, fmt);
  800dec:	8d 45 0c             	lea    0xc(%ebp),%eax
  800def:	83 c0 04             	add    $0x4,%eax
  800df2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800df5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800df8:	83 ec 08             	sub    $0x8,%esp
  800dfb:	ff 75 f4             	pushl  -0xc(%ebp)
  800dfe:	50                   	push   %eax
  800dff:	e8 34 ff ff ff       	call   800d38 <vcprintf>
  800e04:	83 c4 10             	add    $0x10,%esp
  800e07:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800e0a:	c7 05 2c 41 80 00 00 	movl   $0x700,0x80412c
  800e11:	07 00 00 

	return cnt;
  800e14:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800e17:	c9                   	leave  
  800e18:	c3                   	ret    

00800e19 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800e19:	55                   	push   %ebp
  800e1a:	89 e5                	mov    %esp,%ebp
  800e1c:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800e1f:	e8 d7 0e 00 00       	call   801cfb <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800e24:	8d 45 0c             	lea    0xc(%ebp),%eax
  800e27:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800e2a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2d:	83 ec 08             	sub    $0x8,%esp
  800e30:	ff 75 f4             	pushl  -0xc(%ebp)
  800e33:	50                   	push   %eax
  800e34:	e8 ff fe ff ff       	call   800d38 <vcprintf>
  800e39:	83 c4 10             	add    $0x10,%esp
  800e3c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800e3f:	e8 d1 0e 00 00       	call   801d15 <sys_unlock_cons>
	return cnt;
  800e44:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800e47:	c9                   	leave  
  800e48:	c3                   	ret    

00800e49 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800e49:	55                   	push   %ebp
  800e4a:	89 e5                	mov    %esp,%ebp
  800e4c:	53                   	push   %ebx
  800e4d:	83 ec 14             	sub    $0x14,%esp
  800e50:	8b 45 10             	mov    0x10(%ebp),%eax
  800e53:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e56:	8b 45 14             	mov    0x14(%ebp),%eax
  800e59:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800e5c:	8b 45 18             	mov    0x18(%ebp),%eax
  800e5f:	ba 00 00 00 00       	mov    $0x0,%edx
  800e64:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800e67:	77 55                	ja     800ebe <printnum+0x75>
  800e69:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800e6c:	72 05                	jb     800e73 <printnum+0x2a>
  800e6e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800e71:	77 4b                	ja     800ebe <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800e73:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800e76:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800e79:	8b 45 18             	mov    0x18(%ebp),%eax
  800e7c:	ba 00 00 00 00       	mov    $0x0,%edx
  800e81:	52                   	push   %edx
  800e82:	50                   	push   %eax
  800e83:	ff 75 f4             	pushl  -0xc(%ebp)
  800e86:	ff 75 f0             	pushl  -0x10(%ebp)
  800e89:	e8 aa 17 00 00       	call   802638 <__udivdi3>
  800e8e:	83 c4 10             	add    $0x10,%esp
  800e91:	83 ec 04             	sub    $0x4,%esp
  800e94:	ff 75 20             	pushl  0x20(%ebp)
  800e97:	53                   	push   %ebx
  800e98:	ff 75 18             	pushl  0x18(%ebp)
  800e9b:	52                   	push   %edx
  800e9c:	50                   	push   %eax
  800e9d:	ff 75 0c             	pushl  0xc(%ebp)
  800ea0:	ff 75 08             	pushl  0x8(%ebp)
  800ea3:	e8 a1 ff ff ff       	call   800e49 <printnum>
  800ea8:	83 c4 20             	add    $0x20,%esp
  800eab:	eb 1a                	jmp    800ec7 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800ead:	83 ec 08             	sub    $0x8,%esp
  800eb0:	ff 75 0c             	pushl  0xc(%ebp)
  800eb3:	ff 75 20             	pushl  0x20(%ebp)
  800eb6:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb9:	ff d0                	call   *%eax
  800ebb:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800ebe:	ff 4d 1c             	decl   0x1c(%ebp)
  800ec1:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800ec5:	7f e6                	jg     800ead <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800ec7:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800eca:	bb 00 00 00 00       	mov    $0x0,%ebx
  800ecf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ed2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ed5:	53                   	push   %ebx
  800ed6:	51                   	push   %ecx
  800ed7:	52                   	push   %edx
  800ed8:	50                   	push   %eax
  800ed9:	e8 6a 18 00 00       	call   802748 <__umoddi3>
  800ede:	83 c4 10             	add    $0x10,%esp
  800ee1:	05 54 31 80 00       	add    $0x803154,%eax
  800ee6:	8a 00                	mov    (%eax),%al
  800ee8:	0f be c0             	movsbl %al,%eax
  800eeb:	83 ec 08             	sub    $0x8,%esp
  800eee:	ff 75 0c             	pushl  0xc(%ebp)
  800ef1:	50                   	push   %eax
  800ef2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef5:	ff d0                	call   *%eax
  800ef7:	83 c4 10             	add    $0x10,%esp
}
  800efa:	90                   	nop
  800efb:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800efe:	c9                   	leave  
  800eff:	c3                   	ret    

00800f00 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800f00:	55                   	push   %ebp
  800f01:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800f03:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800f07:	7e 1c                	jle    800f25 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800f09:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0c:	8b 00                	mov    (%eax),%eax
  800f0e:	8d 50 08             	lea    0x8(%eax),%edx
  800f11:	8b 45 08             	mov    0x8(%ebp),%eax
  800f14:	89 10                	mov    %edx,(%eax)
  800f16:	8b 45 08             	mov    0x8(%ebp),%eax
  800f19:	8b 00                	mov    (%eax),%eax
  800f1b:	83 e8 08             	sub    $0x8,%eax
  800f1e:	8b 50 04             	mov    0x4(%eax),%edx
  800f21:	8b 00                	mov    (%eax),%eax
  800f23:	eb 40                	jmp    800f65 <getuint+0x65>
	else if (lflag)
  800f25:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f29:	74 1e                	je     800f49 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800f2b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2e:	8b 00                	mov    (%eax),%eax
  800f30:	8d 50 04             	lea    0x4(%eax),%edx
  800f33:	8b 45 08             	mov    0x8(%ebp),%eax
  800f36:	89 10                	mov    %edx,(%eax)
  800f38:	8b 45 08             	mov    0x8(%ebp),%eax
  800f3b:	8b 00                	mov    (%eax),%eax
  800f3d:	83 e8 04             	sub    $0x4,%eax
  800f40:	8b 00                	mov    (%eax),%eax
  800f42:	ba 00 00 00 00       	mov    $0x0,%edx
  800f47:	eb 1c                	jmp    800f65 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800f49:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4c:	8b 00                	mov    (%eax),%eax
  800f4e:	8d 50 04             	lea    0x4(%eax),%edx
  800f51:	8b 45 08             	mov    0x8(%ebp),%eax
  800f54:	89 10                	mov    %edx,(%eax)
  800f56:	8b 45 08             	mov    0x8(%ebp),%eax
  800f59:	8b 00                	mov    (%eax),%eax
  800f5b:	83 e8 04             	sub    $0x4,%eax
  800f5e:	8b 00                	mov    (%eax),%eax
  800f60:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800f65:	5d                   	pop    %ebp
  800f66:	c3                   	ret    

00800f67 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800f67:	55                   	push   %ebp
  800f68:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800f6a:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800f6e:	7e 1c                	jle    800f8c <getint+0x25>
		return va_arg(*ap, long long);
  800f70:	8b 45 08             	mov    0x8(%ebp),%eax
  800f73:	8b 00                	mov    (%eax),%eax
  800f75:	8d 50 08             	lea    0x8(%eax),%edx
  800f78:	8b 45 08             	mov    0x8(%ebp),%eax
  800f7b:	89 10                	mov    %edx,(%eax)
  800f7d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f80:	8b 00                	mov    (%eax),%eax
  800f82:	83 e8 08             	sub    $0x8,%eax
  800f85:	8b 50 04             	mov    0x4(%eax),%edx
  800f88:	8b 00                	mov    (%eax),%eax
  800f8a:	eb 38                	jmp    800fc4 <getint+0x5d>
	else if (lflag)
  800f8c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f90:	74 1a                	je     800fac <getint+0x45>
		return va_arg(*ap, long);
  800f92:	8b 45 08             	mov    0x8(%ebp),%eax
  800f95:	8b 00                	mov    (%eax),%eax
  800f97:	8d 50 04             	lea    0x4(%eax),%edx
  800f9a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f9d:	89 10                	mov    %edx,(%eax)
  800f9f:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa2:	8b 00                	mov    (%eax),%eax
  800fa4:	83 e8 04             	sub    $0x4,%eax
  800fa7:	8b 00                	mov    (%eax),%eax
  800fa9:	99                   	cltd   
  800faa:	eb 18                	jmp    800fc4 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800fac:	8b 45 08             	mov    0x8(%ebp),%eax
  800faf:	8b 00                	mov    (%eax),%eax
  800fb1:	8d 50 04             	lea    0x4(%eax),%edx
  800fb4:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb7:	89 10                	mov    %edx,(%eax)
  800fb9:	8b 45 08             	mov    0x8(%ebp),%eax
  800fbc:	8b 00                	mov    (%eax),%eax
  800fbe:	83 e8 04             	sub    $0x4,%eax
  800fc1:	8b 00                	mov    (%eax),%eax
  800fc3:	99                   	cltd   
}
  800fc4:	5d                   	pop    %ebp
  800fc5:	c3                   	ret    

00800fc6 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800fc6:	55                   	push   %ebp
  800fc7:	89 e5                	mov    %esp,%ebp
  800fc9:	56                   	push   %esi
  800fca:	53                   	push   %ebx
  800fcb:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800fce:	eb 17                	jmp    800fe7 <vprintfmt+0x21>
			if (ch == '\0')
  800fd0:	85 db                	test   %ebx,%ebx
  800fd2:	0f 84 c1 03 00 00    	je     801399 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800fd8:	83 ec 08             	sub    $0x8,%esp
  800fdb:	ff 75 0c             	pushl  0xc(%ebp)
  800fde:	53                   	push   %ebx
  800fdf:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe2:	ff d0                	call   *%eax
  800fe4:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800fe7:	8b 45 10             	mov    0x10(%ebp),%eax
  800fea:	8d 50 01             	lea    0x1(%eax),%edx
  800fed:	89 55 10             	mov    %edx,0x10(%ebp)
  800ff0:	8a 00                	mov    (%eax),%al
  800ff2:	0f b6 d8             	movzbl %al,%ebx
  800ff5:	83 fb 25             	cmp    $0x25,%ebx
  800ff8:	75 d6                	jne    800fd0 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800ffa:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800ffe:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  801005:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80100c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  801013:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80101a:	8b 45 10             	mov    0x10(%ebp),%eax
  80101d:	8d 50 01             	lea    0x1(%eax),%edx
  801020:	89 55 10             	mov    %edx,0x10(%ebp)
  801023:	8a 00                	mov    (%eax),%al
  801025:	0f b6 d8             	movzbl %al,%ebx
  801028:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80102b:	83 f8 5b             	cmp    $0x5b,%eax
  80102e:	0f 87 3d 03 00 00    	ja     801371 <vprintfmt+0x3ab>
  801034:	8b 04 85 78 31 80 00 	mov    0x803178(,%eax,4),%eax
  80103b:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80103d:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  801041:	eb d7                	jmp    80101a <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  801043:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  801047:	eb d1                	jmp    80101a <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  801049:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  801050:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801053:	89 d0                	mov    %edx,%eax
  801055:	c1 e0 02             	shl    $0x2,%eax
  801058:	01 d0                	add    %edx,%eax
  80105a:	01 c0                	add    %eax,%eax
  80105c:	01 d8                	add    %ebx,%eax
  80105e:	83 e8 30             	sub    $0x30,%eax
  801061:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  801064:	8b 45 10             	mov    0x10(%ebp),%eax
  801067:	8a 00                	mov    (%eax),%al
  801069:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80106c:	83 fb 2f             	cmp    $0x2f,%ebx
  80106f:	7e 3e                	jle    8010af <vprintfmt+0xe9>
  801071:	83 fb 39             	cmp    $0x39,%ebx
  801074:	7f 39                	jg     8010af <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  801076:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  801079:	eb d5                	jmp    801050 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80107b:	8b 45 14             	mov    0x14(%ebp),%eax
  80107e:	83 c0 04             	add    $0x4,%eax
  801081:	89 45 14             	mov    %eax,0x14(%ebp)
  801084:	8b 45 14             	mov    0x14(%ebp),%eax
  801087:	83 e8 04             	sub    $0x4,%eax
  80108a:	8b 00                	mov    (%eax),%eax
  80108c:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80108f:	eb 1f                	jmp    8010b0 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  801091:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801095:	79 83                	jns    80101a <vprintfmt+0x54>
				width = 0;
  801097:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80109e:	e9 77 ff ff ff       	jmp    80101a <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8010a3:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8010aa:	e9 6b ff ff ff       	jmp    80101a <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8010af:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8010b0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8010b4:	0f 89 60 ff ff ff    	jns    80101a <vprintfmt+0x54>
				width = precision, precision = -1;
  8010ba:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8010bd:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8010c0:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8010c7:	e9 4e ff ff ff       	jmp    80101a <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8010cc:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8010cf:	e9 46 ff ff ff       	jmp    80101a <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8010d4:	8b 45 14             	mov    0x14(%ebp),%eax
  8010d7:	83 c0 04             	add    $0x4,%eax
  8010da:	89 45 14             	mov    %eax,0x14(%ebp)
  8010dd:	8b 45 14             	mov    0x14(%ebp),%eax
  8010e0:	83 e8 04             	sub    $0x4,%eax
  8010e3:	8b 00                	mov    (%eax),%eax
  8010e5:	83 ec 08             	sub    $0x8,%esp
  8010e8:	ff 75 0c             	pushl  0xc(%ebp)
  8010eb:	50                   	push   %eax
  8010ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ef:	ff d0                	call   *%eax
  8010f1:	83 c4 10             	add    $0x10,%esp
			break;
  8010f4:	e9 9b 02 00 00       	jmp    801394 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8010f9:	8b 45 14             	mov    0x14(%ebp),%eax
  8010fc:	83 c0 04             	add    $0x4,%eax
  8010ff:	89 45 14             	mov    %eax,0x14(%ebp)
  801102:	8b 45 14             	mov    0x14(%ebp),%eax
  801105:	83 e8 04             	sub    $0x4,%eax
  801108:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  80110a:	85 db                	test   %ebx,%ebx
  80110c:	79 02                	jns    801110 <vprintfmt+0x14a>
				err = -err;
  80110e:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  801110:	83 fb 64             	cmp    $0x64,%ebx
  801113:	7f 0b                	jg     801120 <vprintfmt+0x15a>
  801115:	8b 34 9d c0 2f 80 00 	mov    0x802fc0(,%ebx,4),%esi
  80111c:	85 f6                	test   %esi,%esi
  80111e:	75 19                	jne    801139 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  801120:	53                   	push   %ebx
  801121:	68 65 31 80 00       	push   $0x803165
  801126:	ff 75 0c             	pushl  0xc(%ebp)
  801129:	ff 75 08             	pushl  0x8(%ebp)
  80112c:	e8 70 02 00 00       	call   8013a1 <printfmt>
  801131:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  801134:	e9 5b 02 00 00       	jmp    801394 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  801139:	56                   	push   %esi
  80113a:	68 6e 31 80 00       	push   $0x80316e
  80113f:	ff 75 0c             	pushl  0xc(%ebp)
  801142:	ff 75 08             	pushl  0x8(%ebp)
  801145:	e8 57 02 00 00       	call   8013a1 <printfmt>
  80114a:	83 c4 10             	add    $0x10,%esp
			break;
  80114d:	e9 42 02 00 00       	jmp    801394 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801152:	8b 45 14             	mov    0x14(%ebp),%eax
  801155:	83 c0 04             	add    $0x4,%eax
  801158:	89 45 14             	mov    %eax,0x14(%ebp)
  80115b:	8b 45 14             	mov    0x14(%ebp),%eax
  80115e:	83 e8 04             	sub    $0x4,%eax
  801161:	8b 30                	mov    (%eax),%esi
  801163:	85 f6                	test   %esi,%esi
  801165:	75 05                	jne    80116c <vprintfmt+0x1a6>
				p = "(null)";
  801167:	be 71 31 80 00       	mov    $0x803171,%esi
			if (width > 0 && padc != '-')
  80116c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801170:	7e 6d                	jle    8011df <vprintfmt+0x219>
  801172:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  801176:	74 67                	je     8011df <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  801178:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80117b:	83 ec 08             	sub    $0x8,%esp
  80117e:	50                   	push   %eax
  80117f:	56                   	push   %esi
  801180:	e8 1e 03 00 00       	call   8014a3 <strnlen>
  801185:	83 c4 10             	add    $0x10,%esp
  801188:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80118b:	eb 16                	jmp    8011a3 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80118d:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  801191:	83 ec 08             	sub    $0x8,%esp
  801194:	ff 75 0c             	pushl  0xc(%ebp)
  801197:	50                   	push   %eax
  801198:	8b 45 08             	mov    0x8(%ebp),%eax
  80119b:	ff d0                	call   *%eax
  80119d:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8011a0:	ff 4d e4             	decl   -0x1c(%ebp)
  8011a3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8011a7:	7f e4                	jg     80118d <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8011a9:	eb 34                	jmp    8011df <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8011ab:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8011af:	74 1c                	je     8011cd <vprintfmt+0x207>
  8011b1:	83 fb 1f             	cmp    $0x1f,%ebx
  8011b4:	7e 05                	jle    8011bb <vprintfmt+0x1f5>
  8011b6:	83 fb 7e             	cmp    $0x7e,%ebx
  8011b9:	7e 12                	jle    8011cd <vprintfmt+0x207>
					putch('?', putdat);
  8011bb:	83 ec 08             	sub    $0x8,%esp
  8011be:	ff 75 0c             	pushl  0xc(%ebp)
  8011c1:	6a 3f                	push   $0x3f
  8011c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c6:	ff d0                	call   *%eax
  8011c8:	83 c4 10             	add    $0x10,%esp
  8011cb:	eb 0f                	jmp    8011dc <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8011cd:	83 ec 08             	sub    $0x8,%esp
  8011d0:	ff 75 0c             	pushl  0xc(%ebp)
  8011d3:	53                   	push   %ebx
  8011d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d7:	ff d0                	call   *%eax
  8011d9:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8011dc:	ff 4d e4             	decl   -0x1c(%ebp)
  8011df:	89 f0                	mov    %esi,%eax
  8011e1:	8d 70 01             	lea    0x1(%eax),%esi
  8011e4:	8a 00                	mov    (%eax),%al
  8011e6:	0f be d8             	movsbl %al,%ebx
  8011e9:	85 db                	test   %ebx,%ebx
  8011eb:	74 24                	je     801211 <vprintfmt+0x24b>
  8011ed:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8011f1:	78 b8                	js     8011ab <vprintfmt+0x1e5>
  8011f3:	ff 4d e0             	decl   -0x20(%ebp)
  8011f6:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8011fa:	79 af                	jns    8011ab <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8011fc:	eb 13                	jmp    801211 <vprintfmt+0x24b>
				putch(' ', putdat);
  8011fe:	83 ec 08             	sub    $0x8,%esp
  801201:	ff 75 0c             	pushl  0xc(%ebp)
  801204:	6a 20                	push   $0x20
  801206:	8b 45 08             	mov    0x8(%ebp),%eax
  801209:	ff d0                	call   *%eax
  80120b:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80120e:	ff 4d e4             	decl   -0x1c(%ebp)
  801211:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801215:	7f e7                	jg     8011fe <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  801217:	e9 78 01 00 00       	jmp    801394 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80121c:	83 ec 08             	sub    $0x8,%esp
  80121f:	ff 75 e8             	pushl  -0x18(%ebp)
  801222:	8d 45 14             	lea    0x14(%ebp),%eax
  801225:	50                   	push   %eax
  801226:	e8 3c fd ff ff       	call   800f67 <getint>
  80122b:	83 c4 10             	add    $0x10,%esp
  80122e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801231:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  801234:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801237:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80123a:	85 d2                	test   %edx,%edx
  80123c:	79 23                	jns    801261 <vprintfmt+0x29b>
				putch('-', putdat);
  80123e:	83 ec 08             	sub    $0x8,%esp
  801241:	ff 75 0c             	pushl  0xc(%ebp)
  801244:	6a 2d                	push   $0x2d
  801246:	8b 45 08             	mov    0x8(%ebp),%eax
  801249:	ff d0                	call   *%eax
  80124b:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80124e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801251:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801254:	f7 d8                	neg    %eax
  801256:	83 d2 00             	adc    $0x0,%edx
  801259:	f7 da                	neg    %edx
  80125b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80125e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801261:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801268:	e9 bc 00 00 00       	jmp    801329 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80126d:	83 ec 08             	sub    $0x8,%esp
  801270:	ff 75 e8             	pushl  -0x18(%ebp)
  801273:	8d 45 14             	lea    0x14(%ebp),%eax
  801276:	50                   	push   %eax
  801277:	e8 84 fc ff ff       	call   800f00 <getuint>
  80127c:	83 c4 10             	add    $0x10,%esp
  80127f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801282:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801285:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80128c:	e9 98 00 00 00       	jmp    801329 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801291:	83 ec 08             	sub    $0x8,%esp
  801294:	ff 75 0c             	pushl  0xc(%ebp)
  801297:	6a 58                	push   $0x58
  801299:	8b 45 08             	mov    0x8(%ebp),%eax
  80129c:	ff d0                	call   *%eax
  80129e:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8012a1:	83 ec 08             	sub    $0x8,%esp
  8012a4:	ff 75 0c             	pushl  0xc(%ebp)
  8012a7:	6a 58                	push   $0x58
  8012a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ac:	ff d0                	call   *%eax
  8012ae:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8012b1:	83 ec 08             	sub    $0x8,%esp
  8012b4:	ff 75 0c             	pushl  0xc(%ebp)
  8012b7:	6a 58                	push   $0x58
  8012b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012bc:	ff d0                	call   *%eax
  8012be:	83 c4 10             	add    $0x10,%esp
			break;
  8012c1:	e9 ce 00 00 00       	jmp    801394 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8012c6:	83 ec 08             	sub    $0x8,%esp
  8012c9:	ff 75 0c             	pushl  0xc(%ebp)
  8012cc:	6a 30                	push   $0x30
  8012ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d1:	ff d0                	call   *%eax
  8012d3:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8012d6:	83 ec 08             	sub    $0x8,%esp
  8012d9:	ff 75 0c             	pushl  0xc(%ebp)
  8012dc:	6a 78                	push   $0x78
  8012de:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e1:	ff d0                	call   *%eax
  8012e3:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8012e6:	8b 45 14             	mov    0x14(%ebp),%eax
  8012e9:	83 c0 04             	add    $0x4,%eax
  8012ec:	89 45 14             	mov    %eax,0x14(%ebp)
  8012ef:	8b 45 14             	mov    0x14(%ebp),%eax
  8012f2:	83 e8 04             	sub    $0x4,%eax
  8012f5:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8012f7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012fa:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  801301:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  801308:	eb 1f                	jmp    801329 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  80130a:	83 ec 08             	sub    $0x8,%esp
  80130d:	ff 75 e8             	pushl  -0x18(%ebp)
  801310:	8d 45 14             	lea    0x14(%ebp),%eax
  801313:	50                   	push   %eax
  801314:	e8 e7 fb ff ff       	call   800f00 <getuint>
  801319:	83 c4 10             	add    $0x10,%esp
  80131c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80131f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  801322:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  801329:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80132d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801330:	83 ec 04             	sub    $0x4,%esp
  801333:	52                   	push   %edx
  801334:	ff 75 e4             	pushl  -0x1c(%ebp)
  801337:	50                   	push   %eax
  801338:	ff 75 f4             	pushl  -0xc(%ebp)
  80133b:	ff 75 f0             	pushl  -0x10(%ebp)
  80133e:	ff 75 0c             	pushl  0xc(%ebp)
  801341:	ff 75 08             	pushl  0x8(%ebp)
  801344:	e8 00 fb ff ff       	call   800e49 <printnum>
  801349:	83 c4 20             	add    $0x20,%esp
			break;
  80134c:	eb 46                	jmp    801394 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80134e:	83 ec 08             	sub    $0x8,%esp
  801351:	ff 75 0c             	pushl  0xc(%ebp)
  801354:	53                   	push   %ebx
  801355:	8b 45 08             	mov    0x8(%ebp),%eax
  801358:	ff d0                	call   *%eax
  80135a:	83 c4 10             	add    $0x10,%esp
			break;
  80135d:	eb 35                	jmp    801394 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80135f:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  801366:	eb 2c                	jmp    801394 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  801368:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  80136f:	eb 23                	jmp    801394 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801371:	83 ec 08             	sub    $0x8,%esp
  801374:	ff 75 0c             	pushl  0xc(%ebp)
  801377:	6a 25                	push   $0x25
  801379:	8b 45 08             	mov    0x8(%ebp),%eax
  80137c:	ff d0                	call   *%eax
  80137e:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801381:	ff 4d 10             	decl   0x10(%ebp)
  801384:	eb 03                	jmp    801389 <vprintfmt+0x3c3>
  801386:	ff 4d 10             	decl   0x10(%ebp)
  801389:	8b 45 10             	mov    0x10(%ebp),%eax
  80138c:	48                   	dec    %eax
  80138d:	8a 00                	mov    (%eax),%al
  80138f:	3c 25                	cmp    $0x25,%al
  801391:	75 f3                	jne    801386 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801393:	90                   	nop
		}
	}
  801394:	e9 35 fc ff ff       	jmp    800fce <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801399:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  80139a:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80139d:	5b                   	pop    %ebx
  80139e:	5e                   	pop    %esi
  80139f:	5d                   	pop    %ebp
  8013a0:	c3                   	ret    

008013a1 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8013a1:	55                   	push   %ebp
  8013a2:	89 e5                	mov    %esp,%ebp
  8013a4:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8013a7:	8d 45 10             	lea    0x10(%ebp),%eax
  8013aa:	83 c0 04             	add    $0x4,%eax
  8013ad:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8013b0:	8b 45 10             	mov    0x10(%ebp),%eax
  8013b3:	ff 75 f4             	pushl  -0xc(%ebp)
  8013b6:	50                   	push   %eax
  8013b7:	ff 75 0c             	pushl  0xc(%ebp)
  8013ba:	ff 75 08             	pushl  0x8(%ebp)
  8013bd:	e8 04 fc ff ff       	call   800fc6 <vprintfmt>
  8013c2:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8013c5:	90                   	nop
  8013c6:	c9                   	leave  
  8013c7:	c3                   	ret    

008013c8 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8013c8:	55                   	push   %ebp
  8013c9:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8013cb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ce:	8b 40 08             	mov    0x8(%eax),%eax
  8013d1:	8d 50 01             	lea    0x1(%eax),%edx
  8013d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013d7:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8013da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013dd:	8b 10                	mov    (%eax),%edx
  8013df:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013e2:	8b 40 04             	mov    0x4(%eax),%eax
  8013e5:	39 c2                	cmp    %eax,%edx
  8013e7:	73 12                	jae    8013fb <sprintputch+0x33>
		*b->buf++ = ch;
  8013e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ec:	8b 00                	mov    (%eax),%eax
  8013ee:	8d 48 01             	lea    0x1(%eax),%ecx
  8013f1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013f4:	89 0a                	mov    %ecx,(%edx)
  8013f6:	8b 55 08             	mov    0x8(%ebp),%edx
  8013f9:	88 10                	mov    %dl,(%eax)
}
  8013fb:	90                   	nop
  8013fc:	5d                   	pop    %ebp
  8013fd:	c3                   	ret    

008013fe <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8013fe:	55                   	push   %ebp
  8013ff:	89 e5                	mov    %esp,%ebp
  801401:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  801404:	8b 45 08             	mov    0x8(%ebp),%eax
  801407:	89 45 ec             	mov    %eax,-0x14(%ebp)
  80140a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80140d:	8d 50 ff             	lea    -0x1(%eax),%edx
  801410:	8b 45 08             	mov    0x8(%ebp),%eax
  801413:	01 d0                	add    %edx,%eax
  801415:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801418:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  80141f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801423:	74 06                	je     80142b <vsnprintf+0x2d>
  801425:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801429:	7f 07                	jg     801432 <vsnprintf+0x34>
		return -E_INVAL;
  80142b:	b8 03 00 00 00       	mov    $0x3,%eax
  801430:	eb 20                	jmp    801452 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  801432:	ff 75 14             	pushl  0x14(%ebp)
  801435:	ff 75 10             	pushl  0x10(%ebp)
  801438:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80143b:	50                   	push   %eax
  80143c:	68 c8 13 80 00       	push   $0x8013c8
  801441:	e8 80 fb ff ff       	call   800fc6 <vprintfmt>
  801446:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  801449:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80144c:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  80144f:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801452:	c9                   	leave  
  801453:	c3                   	ret    

00801454 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801454:	55                   	push   %ebp
  801455:	89 e5                	mov    %esp,%ebp
  801457:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  80145a:	8d 45 10             	lea    0x10(%ebp),%eax
  80145d:	83 c0 04             	add    $0x4,%eax
  801460:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801463:	8b 45 10             	mov    0x10(%ebp),%eax
  801466:	ff 75 f4             	pushl  -0xc(%ebp)
  801469:	50                   	push   %eax
  80146a:	ff 75 0c             	pushl  0xc(%ebp)
  80146d:	ff 75 08             	pushl  0x8(%ebp)
  801470:	e8 89 ff ff ff       	call   8013fe <vsnprintf>
  801475:	83 c4 10             	add    $0x10,%esp
  801478:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  80147b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80147e:	c9                   	leave  
  80147f:	c3                   	ret    

00801480 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  801480:	55                   	push   %ebp
  801481:	89 e5                	mov    %esp,%ebp
  801483:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801486:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80148d:	eb 06                	jmp    801495 <strlen+0x15>
		n++;
  80148f:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801492:	ff 45 08             	incl   0x8(%ebp)
  801495:	8b 45 08             	mov    0x8(%ebp),%eax
  801498:	8a 00                	mov    (%eax),%al
  80149a:	84 c0                	test   %al,%al
  80149c:	75 f1                	jne    80148f <strlen+0xf>
		n++;
	return n;
  80149e:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8014a1:	c9                   	leave  
  8014a2:	c3                   	ret    

008014a3 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8014a3:	55                   	push   %ebp
  8014a4:	89 e5                	mov    %esp,%ebp
  8014a6:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8014a9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014b0:	eb 09                	jmp    8014bb <strnlen+0x18>
		n++;
  8014b2:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8014b5:	ff 45 08             	incl   0x8(%ebp)
  8014b8:	ff 4d 0c             	decl   0xc(%ebp)
  8014bb:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8014bf:	74 09                	je     8014ca <strnlen+0x27>
  8014c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c4:	8a 00                	mov    (%eax),%al
  8014c6:	84 c0                	test   %al,%al
  8014c8:	75 e8                	jne    8014b2 <strnlen+0xf>
		n++;
	return n;
  8014ca:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8014cd:	c9                   	leave  
  8014ce:	c3                   	ret    

008014cf <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8014cf:	55                   	push   %ebp
  8014d0:	89 e5                	mov    %esp,%ebp
  8014d2:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8014d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8014db:	90                   	nop
  8014dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8014df:	8d 50 01             	lea    0x1(%eax),%edx
  8014e2:	89 55 08             	mov    %edx,0x8(%ebp)
  8014e5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014e8:	8d 4a 01             	lea    0x1(%edx),%ecx
  8014eb:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8014ee:	8a 12                	mov    (%edx),%dl
  8014f0:	88 10                	mov    %dl,(%eax)
  8014f2:	8a 00                	mov    (%eax),%al
  8014f4:	84 c0                	test   %al,%al
  8014f6:	75 e4                	jne    8014dc <strcpy+0xd>
		/* do nothing */;
	return ret;
  8014f8:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8014fb:	c9                   	leave  
  8014fc:	c3                   	ret    

008014fd <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8014fd:	55                   	push   %ebp
  8014fe:	89 e5                	mov    %esp,%ebp
  801500:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  801503:	8b 45 08             	mov    0x8(%ebp),%eax
  801506:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  801509:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801510:	eb 1f                	jmp    801531 <strncpy+0x34>
		*dst++ = *src;
  801512:	8b 45 08             	mov    0x8(%ebp),%eax
  801515:	8d 50 01             	lea    0x1(%eax),%edx
  801518:	89 55 08             	mov    %edx,0x8(%ebp)
  80151b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80151e:	8a 12                	mov    (%edx),%dl
  801520:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  801522:	8b 45 0c             	mov    0xc(%ebp),%eax
  801525:	8a 00                	mov    (%eax),%al
  801527:	84 c0                	test   %al,%al
  801529:	74 03                	je     80152e <strncpy+0x31>
			src++;
  80152b:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  80152e:	ff 45 fc             	incl   -0x4(%ebp)
  801531:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801534:	3b 45 10             	cmp    0x10(%ebp),%eax
  801537:	72 d9                	jb     801512 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  801539:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80153c:	c9                   	leave  
  80153d:	c3                   	ret    

0080153e <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  80153e:	55                   	push   %ebp
  80153f:	89 e5                	mov    %esp,%ebp
  801541:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801544:	8b 45 08             	mov    0x8(%ebp),%eax
  801547:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  80154a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80154e:	74 30                	je     801580 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  801550:	eb 16                	jmp    801568 <strlcpy+0x2a>
			*dst++ = *src++;
  801552:	8b 45 08             	mov    0x8(%ebp),%eax
  801555:	8d 50 01             	lea    0x1(%eax),%edx
  801558:	89 55 08             	mov    %edx,0x8(%ebp)
  80155b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80155e:	8d 4a 01             	lea    0x1(%edx),%ecx
  801561:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801564:	8a 12                	mov    (%edx),%dl
  801566:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801568:	ff 4d 10             	decl   0x10(%ebp)
  80156b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80156f:	74 09                	je     80157a <strlcpy+0x3c>
  801571:	8b 45 0c             	mov    0xc(%ebp),%eax
  801574:	8a 00                	mov    (%eax),%al
  801576:	84 c0                	test   %al,%al
  801578:	75 d8                	jne    801552 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  80157a:	8b 45 08             	mov    0x8(%ebp),%eax
  80157d:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801580:	8b 55 08             	mov    0x8(%ebp),%edx
  801583:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801586:	29 c2                	sub    %eax,%edx
  801588:	89 d0                	mov    %edx,%eax
}
  80158a:	c9                   	leave  
  80158b:	c3                   	ret    

0080158c <strcmp>:

int
strcmp(const char *p, const char *q)
{
  80158c:	55                   	push   %ebp
  80158d:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80158f:	eb 06                	jmp    801597 <strcmp+0xb>
		p++, q++;
  801591:	ff 45 08             	incl   0x8(%ebp)
  801594:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801597:	8b 45 08             	mov    0x8(%ebp),%eax
  80159a:	8a 00                	mov    (%eax),%al
  80159c:	84 c0                	test   %al,%al
  80159e:	74 0e                	je     8015ae <strcmp+0x22>
  8015a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a3:	8a 10                	mov    (%eax),%dl
  8015a5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015a8:	8a 00                	mov    (%eax),%al
  8015aa:	38 c2                	cmp    %al,%dl
  8015ac:	74 e3                	je     801591 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8015ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b1:	8a 00                	mov    (%eax),%al
  8015b3:	0f b6 d0             	movzbl %al,%edx
  8015b6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015b9:	8a 00                	mov    (%eax),%al
  8015bb:	0f b6 c0             	movzbl %al,%eax
  8015be:	29 c2                	sub    %eax,%edx
  8015c0:	89 d0                	mov    %edx,%eax
}
  8015c2:	5d                   	pop    %ebp
  8015c3:	c3                   	ret    

008015c4 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8015c4:	55                   	push   %ebp
  8015c5:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8015c7:	eb 09                	jmp    8015d2 <strncmp+0xe>
		n--, p++, q++;
  8015c9:	ff 4d 10             	decl   0x10(%ebp)
  8015cc:	ff 45 08             	incl   0x8(%ebp)
  8015cf:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8015d2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015d6:	74 17                	je     8015ef <strncmp+0x2b>
  8015d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8015db:	8a 00                	mov    (%eax),%al
  8015dd:	84 c0                	test   %al,%al
  8015df:	74 0e                	je     8015ef <strncmp+0x2b>
  8015e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e4:	8a 10                	mov    (%eax),%dl
  8015e6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015e9:	8a 00                	mov    (%eax),%al
  8015eb:	38 c2                	cmp    %al,%dl
  8015ed:	74 da                	je     8015c9 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8015ef:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015f3:	75 07                	jne    8015fc <strncmp+0x38>
		return 0;
  8015f5:	b8 00 00 00 00       	mov    $0x0,%eax
  8015fa:	eb 14                	jmp    801610 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8015fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ff:	8a 00                	mov    (%eax),%al
  801601:	0f b6 d0             	movzbl %al,%edx
  801604:	8b 45 0c             	mov    0xc(%ebp),%eax
  801607:	8a 00                	mov    (%eax),%al
  801609:	0f b6 c0             	movzbl %al,%eax
  80160c:	29 c2                	sub    %eax,%edx
  80160e:	89 d0                	mov    %edx,%eax
}
  801610:	5d                   	pop    %ebp
  801611:	c3                   	ret    

00801612 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801612:	55                   	push   %ebp
  801613:	89 e5                	mov    %esp,%ebp
  801615:	83 ec 04             	sub    $0x4,%esp
  801618:	8b 45 0c             	mov    0xc(%ebp),%eax
  80161b:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80161e:	eb 12                	jmp    801632 <strchr+0x20>
		if (*s == c)
  801620:	8b 45 08             	mov    0x8(%ebp),%eax
  801623:	8a 00                	mov    (%eax),%al
  801625:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801628:	75 05                	jne    80162f <strchr+0x1d>
			return (char *) s;
  80162a:	8b 45 08             	mov    0x8(%ebp),%eax
  80162d:	eb 11                	jmp    801640 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80162f:	ff 45 08             	incl   0x8(%ebp)
  801632:	8b 45 08             	mov    0x8(%ebp),%eax
  801635:	8a 00                	mov    (%eax),%al
  801637:	84 c0                	test   %al,%al
  801639:	75 e5                	jne    801620 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  80163b:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801640:	c9                   	leave  
  801641:	c3                   	ret    

00801642 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801642:	55                   	push   %ebp
  801643:	89 e5                	mov    %esp,%ebp
  801645:	83 ec 04             	sub    $0x4,%esp
  801648:	8b 45 0c             	mov    0xc(%ebp),%eax
  80164b:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80164e:	eb 0d                	jmp    80165d <strfind+0x1b>
		if (*s == c)
  801650:	8b 45 08             	mov    0x8(%ebp),%eax
  801653:	8a 00                	mov    (%eax),%al
  801655:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801658:	74 0e                	je     801668 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  80165a:	ff 45 08             	incl   0x8(%ebp)
  80165d:	8b 45 08             	mov    0x8(%ebp),%eax
  801660:	8a 00                	mov    (%eax),%al
  801662:	84 c0                	test   %al,%al
  801664:	75 ea                	jne    801650 <strfind+0xe>
  801666:	eb 01                	jmp    801669 <strfind+0x27>
		if (*s == c)
			break;
  801668:	90                   	nop
	return (char *) s;
  801669:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80166c:	c9                   	leave  
  80166d:	c3                   	ret    

0080166e <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  80166e:	55                   	push   %ebp
  80166f:	89 e5                	mov    %esp,%ebp
  801671:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801674:	8b 45 08             	mov    0x8(%ebp),%eax
  801677:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  80167a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80167e:	76 63                	jbe    8016e3 <memset+0x75>
		uint64 data_block = c;
  801680:	8b 45 0c             	mov    0xc(%ebp),%eax
  801683:	99                   	cltd   
  801684:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801687:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  80168a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80168d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801690:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801694:	c1 e0 08             	shl    $0x8,%eax
  801697:	09 45 f0             	or     %eax,-0x10(%ebp)
  80169a:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80169d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8016a0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8016a3:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8016a7:	c1 e0 10             	shl    $0x10,%eax
  8016aa:	09 45 f0             	or     %eax,-0x10(%ebp)
  8016ad:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8016b0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8016b3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8016b6:	89 c2                	mov    %eax,%edx
  8016b8:	b8 00 00 00 00       	mov    $0x0,%eax
  8016bd:	09 45 f0             	or     %eax,-0x10(%ebp)
  8016c0:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8016c3:	eb 18                	jmp    8016dd <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8016c5:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8016c8:	8d 41 08             	lea    0x8(%ecx),%eax
  8016cb:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8016ce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8016d1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8016d4:	89 01                	mov    %eax,(%ecx)
  8016d6:	89 51 04             	mov    %edx,0x4(%ecx)
  8016d9:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8016dd:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8016e1:	77 e2                	ja     8016c5 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8016e3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016e7:	74 23                	je     80170c <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8016e9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016ec:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8016ef:	eb 0e                	jmp    8016ff <memset+0x91>
			*p8++ = (uint8)c;
  8016f1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016f4:	8d 50 01             	lea    0x1(%eax),%edx
  8016f7:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8016fa:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016fd:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8016ff:	8b 45 10             	mov    0x10(%ebp),%eax
  801702:	8d 50 ff             	lea    -0x1(%eax),%edx
  801705:	89 55 10             	mov    %edx,0x10(%ebp)
  801708:	85 c0                	test   %eax,%eax
  80170a:	75 e5                	jne    8016f1 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80170c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80170f:	c9                   	leave  
  801710:	c3                   	ret    

00801711 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801711:	55                   	push   %ebp
  801712:	89 e5                	mov    %esp,%ebp
  801714:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801717:	8b 45 0c             	mov    0xc(%ebp),%eax
  80171a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80171d:	8b 45 08             	mov    0x8(%ebp),%eax
  801720:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801723:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801727:	76 24                	jbe    80174d <memcpy+0x3c>
		while(n >= 8){
  801729:	eb 1c                	jmp    801747 <memcpy+0x36>
			*d64 = *s64;
  80172b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80172e:	8b 50 04             	mov    0x4(%eax),%edx
  801731:	8b 00                	mov    (%eax),%eax
  801733:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801736:	89 01                	mov    %eax,(%ecx)
  801738:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80173b:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80173f:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801743:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801747:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80174b:	77 de                	ja     80172b <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80174d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801751:	74 31                	je     801784 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801753:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801756:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801759:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80175c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80175f:	eb 16                	jmp    801777 <memcpy+0x66>
			*d8++ = *s8++;
  801761:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801764:	8d 50 01             	lea    0x1(%eax),%edx
  801767:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80176a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80176d:	8d 4a 01             	lea    0x1(%edx),%ecx
  801770:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801773:	8a 12                	mov    (%edx),%dl
  801775:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801777:	8b 45 10             	mov    0x10(%ebp),%eax
  80177a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80177d:	89 55 10             	mov    %edx,0x10(%ebp)
  801780:	85 c0                	test   %eax,%eax
  801782:	75 dd                	jne    801761 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801784:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801787:	c9                   	leave  
  801788:	c3                   	ret    

00801789 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801789:	55                   	push   %ebp
  80178a:	89 e5                	mov    %esp,%ebp
  80178c:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80178f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801792:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801795:	8b 45 08             	mov    0x8(%ebp),%eax
  801798:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80179b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80179e:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8017a1:	73 50                	jae    8017f3 <memmove+0x6a>
  8017a3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8017a6:	8b 45 10             	mov    0x10(%ebp),%eax
  8017a9:	01 d0                	add    %edx,%eax
  8017ab:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8017ae:	76 43                	jbe    8017f3 <memmove+0x6a>
		s += n;
  8017b0:	8b 45 10             	mov    0x10(%ebp),%eax
  8017b3:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8017b6:	8b 45 10             	mov    0x10(%ebp),%eax
  8017b9:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8017bc:	eb 10                	jmp    8017ce <memmove+0x45>
			*--d = *--s;
  8017be:	ff 4d f8             	decl   -0x8(%ebp)
  8017c1:	ff 4d fc             	decl   -0x4(%ebp)
  8017c4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8017c7:	8a 10                	mov    (%eax),%dl
  8017c9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017cc:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8017ce:	8b 45 10             	mov    0x10(%ebp),%eax
  8017d1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8017d4:	89 55 10             	mov    %edx,0x10(%ebp)
  8017d7:	85 c0                	test   %eax,%eax
  8017d9:	75 e3                	jne    8017be <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8017db:	eb 23                	jmp    801800 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8017dd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017e0:	8d 50 01             	lea    0x1(%eax),%edx
  8017e3:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8017e6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8017e9:	8d 4a 01             	lea    0x1(%edx),%ecx
  8017ec:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8017ef:	8a 12                	mov    (%edx),%dl
  8017f1:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8017f3:	8b 45 10             	mov    0x10(%ebp),%eax
  8017f6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8017f9:	89 55 10             	mov    %edx,0x10(%ebp)
  8017fc:	85 c0                	test   %eax,%eax
  8017fe:	75 dd                	jne    8017dd <memmove+0x54>
			*d++ = *s++;

	return dst;
  801800:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801803:	c9                   	leave  
  801804:	c3                   	ret    

00801805 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801805:	55                   	push   %ebp
  801806:	89 e5                	mov    %esp,%ebp
  801808:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80180b:	8b 45 08             	mov    0x8(%ebp),%eax
  80180e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801811:	8b 45 0c             	mov    0xc(%ebp),%eax
  801814:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801817:	eb 2a                	jmp    801843 <memcmp+0x3e>
		if (*s1 != *s2)
  801819:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80181c:	8a 10                	mov    (%eax),%dl
  80181e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801821:	8a 00                	mov    (%eax),%al
  801823:	38 c2                	cmp    %al,%dl
  801825:	74 16                	je     80183d <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801827:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80182a:	8a 00                	mov    (%eax),%al
  80182c:	0f b6 d0             	movzbl %al,%edx
  80182f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801832:	8a 00                	mov    (%eax),%al
  801834:	0f b6 c0             	movzbl %al,%eax
  801837:	29 c2                	sub    %eax,%edx
  801839:	89 d0                	mov    %edx,%eax
  80183b:	eb 18                	jmp    801855 <memcmp+0x50>
		s1++, s2++;
  80183d:	ff 45 fc             	incl   -0x4(%ebp)
  801840:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801843:	8b 45 10             	mov    0x10(%ebp),%eax
  801846:	8d 50 ff             	lea    -0x1(%eax),%edx
  801849:	89 55 10             	mov    %edx,0x10(%ebp)
  80184c:	85 c0                	test   %eax,%eax
  80184e:	75 c9                	jne    801819 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801850:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801855:	c9                   	leave  
  801856:	c3                   	ret    

00801857 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801857:	55                   	push   %ebp
  801858:	89 e5                	mov    %esp,%ebp
  80185a:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80185d:	8b 55 08             	mov    0x8(%ebp),%edx
  801860:	8b 45 10             	mov    0x10(%ebp),%eax
  801863:	01 d0                	add    %edx,%eax
  801865:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801868:	eb 15                	jmp    80187f <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80186a:	8b 45 08             	mov    0x8(%ebp),%eax
  80186d:	8a 00                	mov    (%eax),%al
  80186f:	0f b6 d0             	movzbl %al,%edx
  801872:	8b 45 0c             	mov    0xc(%ebp),%eax
  801875:	0f b6 c0             	movzbl %al,%eax
  801878:	39 c2                	cmp    %eax,%edx
  80187a:	74 0d                	je     801889 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80187c:	ff 45 08             	incl   0x8(%ebp)
  80187f:	8b 45 08             	mov    0x8(%ebp),%eax
  801882:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801885:	72 e3                	jb     80186a <memfind+0x13>
  801887:	eb 01                	jmp    80188a <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801889:	90                   	nop
	return (void *) s;
  80188a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80188d:	c9                   	leave  
  80188e:	c3                   	ret    

0080188f <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80188f:	55                   	push   %ebp
  801890:	89 e5                	mov    %esp,%ebp
  801892:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801895:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80189c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8018a3:	eb 03                	jmp    8018a8 <strtol+0x19>
		s++;
  8018a5:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8018a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8018ab:	8a 00                	mov    (%eax),%al
  8018ad:	3c 20                	cmp    $0x20,%al
  8018af:	74 f4                	je     8018a5 <strtol+0x16>
  8018b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8018b4:	8a 00                	mov    (%eax),%al
  8018b6:	3c 09                	cmp    $0x9,%al
  8018b8:	74 eb                	je     8018a5 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8018ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8018bd:	8a 00                	mov    (%eax),%al
  8018bf:	3c 2b                	cmp    $0x2b,%al
  8018c1:	75 05                	jne    8018c8 <strtol+0x39>
		s++;
  8018c3:	ff 45 08             	incl   0x8(%ebp)
  8018c6:	eb 13                	jmp    8018db <strtol+0x4c>
	else if (*s == '-')
  8018c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8018cb:	8a 00                	mov    (%eax),%al
  8018cd:	3c 2d                	cmp    $0x2d,%al
  8018cf:	75 0a                	jne    8018db <strtol+0x4c>
		s++, neg = 1;
  8018d1:	ff 45 08             	incl   0x8(%ebp)
  8018d4:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8018db:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018df:	74 06                	je     8018e7 <strtol+0x58>
  8018e1:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8018e5:	75 20                	jne    801907 <strtol+0x78>
  8018e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8018ea:	8a 00                	mov    (%eax),%al
  8018ec:	3c 30                	cmp    $0x30,%al
  8018ee:	75 17                	jne    801907 <strtol+0x78>
  8018f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8018f3:	40                   	inc    %eax
  8018f4:	8a 00                	mov    (%eax),%al
  8018f6:	3c 78                	cmp    $0x78,%al
  8018f8:	75 0d                	jne    801907 <strtol+0x78>
		s += 2, base = 16;
  8018fa:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8018fe:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801905:	eb 28                	jmp    80192f <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801907:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80190b:	75 15                	jne    801922 <strtol+0x93>
  80190d:	8b 45 08             	mov    0x8(%ebp),%eax
  801910:	8a 00                	mov    (%eax),%al
  801912:	3c 30                	cmp    $0x30,%al
  801914:	75 0c                	jne    801922 <strtol+0x93>
		s++, base = 8;
  801916:	ff 45 08             	incl   0x8(%ebp)
  801919:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801920:	eb 0d                	jmp    80192f <strtol+0xa0>
	else if (base == 0)
  801922:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801926:	75 07                	jne    80192f <strtol+0xa0>
		base = 10;
  801928:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80192f:	8b 45 08             	mov    0x8(%ebp),%eax
  801932:	8a 00                	mov    (%eax),%al
  801934:	3c 2f                	cmp    $0x2f,%al
  801936:	7e 19                	jle    801951 <strtol+0xc2>
  801938:	8b 45 08             	mov    0x8(%ebp),%eax
  80193b:	8a 00                	mov    (%eax),%al
  80193d:	3c 39                	cmp    $0x39,%al
  80193f:	7f 10                	jg     801951 <strtol+0xc2>
			dig = *s - '0';
  801941:	8b 45 08             	mov    0x8(%ebp),%eax
  801944:	8a 00                	mov    (%eax),%al
  801946:	0f be c0             	movsbl %al,%eax
  801949:	83 e8 30             	sub    $0x30,%eax
  80194c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80194f:	eb 42                	jmp    801993 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801951:	8b 45 08             	mov    0x8(%ebp),%eax
  801954:	8a 00                	mov    (%eax),%al
  801956:	3c 60                	cmp    $0x60,%al
  801958:	7e 19                	jle    801973 <strtol+0xe4>
  80195a:	8b 45 08             	mov    0x8(%ebp),%eax
  80195d:	8a 00                	mov    (%eax),%al
  80195f:	3c 7a                	cmp    $0x7a,%al
  801961:	7f 10                	jg     801973 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801963:	8b 45 08             	mov    0x8(%ebp),%eax
  801966:	8a 00                	mov    (%eax),%al
  801968:	0f be c0             	movsbl %al,%eax
  80196b:	83 e8 57             	sub    $0x57,%eax
  80196e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801971:	eb 20                	jmp    801993 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801973:	8b 45 08             	mov    0x8(%ebp),%eax
  801976:	8a 00                	mov    (%eax),%al
  801978:	3c 40                	cmp    $0x40,%al
  80197a:	7e 39                	jle    8019b5 <strtol+0x126>
  80197c:	8b 45 08             	mov    0x8(%ebp),%eax
  80197f:	8a 00                	mov    (%eax),%al
  801981:	3c 5a                	cmp    $0x5a,%al
  801983:	7f 30                	jg     8019b5 <strtol+0x126>
			dig = *s - 'A' + 10;
  801985:	8b 45 08             	mov    0x8(%ebp),%eax
  801988:	8a 00                	mov    (%eax),%al
  80198a:	0f be c0             	movsbl %al,%eax
  80198d:	83 e8 37             	sub    $0x37,%eax
  801990:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801993:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801996:	3b 45 10             	cmp    0x10(%ebp),%eax
  801999:	7d 19                	jge    8019b4 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80199b:	ff 45 08             	incl   0x8(%ebp)
  80199e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019a1:	0f af 45 10          	imul   0x10(%ebp),%eax
  8019a5:	89 c2                	mov    %eax,%edx
  8019a7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019aa:	01 d0                	add    %edx,%eax
  8019ac:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8019af:	e9 7b ff ff ff       	jmp    80192f <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8019b4:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8019b5:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8019b9:	74 08                	je     8019c3 <strtol+0x134>
		*endptr = (char *) s;
  8019bb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019be:	8b 55 08             	mov    0x8(%ebp),%edx
  8019c1:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8019c3:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8019c7:	74 07                	je     8019d0 <strtol+0x141>
  8019c9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019cc:	f7 d8                	neg    %eax
  8019ce:	eb 03                	jmp    8019d3 <strtol+0x144>
  8019d0:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8019d3:	c9                   	leave  
  8019d4:	c3                   	ret    

008019d5 <ltostr>:

void
ltostr(long value, char *str)
{
  8019d5:	55                   	push   %ebp
  8019d6:	89 e5                	mov    %esp,%ebp
  8019d8:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8019db:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8019e2:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8019e9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8019ed:	79 13                	jns    801a02 <ltostr+0x2d>
	{
		neg = 1;
  8019ef:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8019f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019f9:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8019fc:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8019ff:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801a02:	8b 45 08             	mov    0x8(%ebp),%eax
  801a05:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801a0a:	99                   	cltd   
  801a0b:	f7 f9                	idiv   %ecx
  801a0d:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801a10:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a13:	8d 50 01             	lea    0x1(%eax),%edx
  801a16:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801a19:	89 c2                	mov    %eax,%edx
  801a1b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a1e:	01 d0                	add    %edx,%eax
  801a20:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801a23:	83 c2 30             	add    $0x30,%edx
  801a26:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801a28:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801a2b:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801a30:	f7 e9                	imul   %ecx
  801a32:	c1 fa 02             	sar    $0x2,%edx
  801a35:	89 c8                	mov    %ecx,%eax
  801a37:	c1 f8 1f             	sar    $0x1f,%eax
  801a3a:	29 c2                	sub    %eax,%edx
  801a3c:	89 d0                	mov    %edx,%eax
  801a3e:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801a41:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801a45:	75 bb                	jne    801a02 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801a47:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801a4e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a51:	48                   	dec    %eax
  801a52:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801a55:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801a59:	74 3d                	je     801a98 <ltostr+0xc3>
		start = 1 ;
  801a5b:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801a62:	eb 34                	jmp    801a98 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801a64:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801a67:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a6a:	01 d0                	add    %edx,%eax
  801a6c:	8a 00                	mov    (%eax),%al
  801a6e:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801a71:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801a74:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a77:	01 c2                	add    %eax,%edx
  801a79:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801a7c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a7f:	01 c8                	add    %ecx,%eax
  801a81:	8a 00                	mov    (%eax),%al
  801a83:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801a85:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801a88:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a8b:	01 c2                	add    %eax,%edx
  801a8d:	8a 45 eb             	mov    -0x15(%ebp),%al
  801a90:	88 02                	mov    %al,(%edx)
		start++ ;
  801a92:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801a95:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801a98:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a9b:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801a9e:	7c c4                	jl     801a64 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801aa0:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801aa3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801aa6:	01 d0                	add    %edx,%eax
  801aa8:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801aab:	90                   	nop
  801aac:	c9                   	leave  
  801aad:	c3                   	ret    

00801aae <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801aae:	55                   	push   %ebp
  801aaf:	89 e5                	mov    %esp,%ebp
  801ab1:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801ab4:	ff 75 08             	pushl  0x8(%ebp)
  801ab7:	e8 c4 f9 ff ff       	call   801480 <strlen>
  801abc:	83 c4 04             	add    $0x4,%esp
  801abf:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801ac2:	ff 75 0c             	pushl  0xc(%ebp)
  801ac5:	e8 b6 f9 ff ff       	call   801480 <strlen>
  801aca:	83 c4 04             	add    $0x4,%esp
  801acd:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801ad0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801ad7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801ade:	eb 17                	jmp    801af7 <strcconcat+0x49>
		final[s] = str1[s] ;
  801ae0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801ae3:	8b 45 10             	mov    0x10(%ebp),%eax
  801ae6:	01 c2                	add    %eax,%edx
  801ae8:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801aeb:	8b 45 08             	mov    0x8(%ebp),%eax
  801aee:	01 c8                	add    %ecx,%eax
  801af0:	8a 00                	mov    (%eax),%al
  801af2:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801af4:	ff 45 fc             	incl   -0x4(%ebp)
  801af7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801afa:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801afd:	7c e1                	jl     801ae0 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801aff:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801b06:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801b0d:	eb 1f                	jmp    801b2e <strcconcat+0x80>
		final[s++] = str2[i] ;
  801b0f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801b12:	8d 50 01             	lea    0x1(%eax),%edx
  801b15:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801b18:	89 c2                	mov    %eax,%edx
  801b1a:	8b 45 10             	mov    0x10(%ebp),%eax
  801b1d:	01 c2                	add    %eax,%edx
  801b1f:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801b22:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b25:	01 c8                	add    %ecx,%eax
  801b27:	8a 00                	mov    (%eax),%al
  801b29:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801b2b:	ff 45 f8             	incl   -0x8(%ebp)
  801b2e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b31:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801b34:	7c d9                	jl     801b0f <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801b36:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b39:	8b 45 10             	mov    0x10(%ebp),%eax
  801b3c:	01 d0                	add    %edx,%eax
  801b3e:	c6 00 00             	movb   $0x0,(%eax)
}
  801b41:	90                   	nop
  801b42:	c9                   	leave  
  801b43:	c3                   	ret    

00801b44 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801b44:	55                   	push   %ebp
  801b45:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801b47:	8b 45 14             	mov    0x14(%ebp),%eax
  801b4a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801b50:	8b 45 14             	mov    0x14(%ebp),%eax
  801b53:	8b 00                	mov    (%eax),%eax
  801b55:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b5c:	8b 45 10             	mov    0x10(%ebp),%eax
  801b5f:	01 d0                	add    %edx,%eax
  801b61:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801b67:	eb 0c                	jmp    801b75 <strsplit+0x31>
			*string++ = 0;
  801b69:	8b 45 08             	mov    0x8(%ebp),%eax
  801b6c:	8d 50 01             	lea    0x1(%eax),%edx
  801b6f:	89 55 08             	mov    %edx,0x8(%ebp)
  801b72:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801b75:	8b 45 08             	mov    0x8(%ebp),%eax
  801b78:	8a 00                	mov    (%eax),%al
  801b7a:	84 c0                	test   %al,%al
  801b7c:	74 18                	je     801b96 <strsplit+0x52>
  801b7e:	8b 45 08             	mov    0x8(%ebp),%eax
  801b81:	8a 00                	mov    (%eax),%al
  801b83:	0f be c0             	movsbl %al,%eax
  801b86:	50                   	push   %eax
  801b87:	ff 75 0c             	pushl  0xc(%ebp)
  801b8a:	e8 83 fa ff ff       	call   801612 <strchr>
  801b8f:	83 c4 08             	add    $0x8,%esp
  801b92:	85 c0                	test   %eax,%eax
  801b94:	75 d3                	jne    801b69 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801b96:	8b 45 08             	mov    0x8(%ebp),%eax
  801b99:	8a 00                	mov    (%eax),%al
  801b9b:	84 c0                	test   %al,%al
  801b9d:	74 5a                	je     801bf9 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801b9f:	8b 45 14             	mov    0x14(%ebp),%eax
  801ba2:	8b 00                	mov    (%eax),%eax
  801ba4:	83 f8 0f             	cmp    $0xf,%eax
  801ba7:	75 07                	jne    801bb0 <strsplit+0x6c>
		{
			return 0;
  801ba9:	b8 00 00 00 00       	mov    $0x0,%eax
  801bae:	eb 66                	jmp    801c16 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801bb0:	8b 45 14             	mov    0x14(%ebp),%eax
  801bb3:	8b 00                	mov    (%eax),%eax
  801bb5:	8d 48 01             	lea    0x1(%eax),%ecx
  801bb8:	8b 55 14             	mov    0x14(%ebp),%edx
  801bbb:	89 0a                	mov    %ecx,(%edx)
  801bbd:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801bc4:	8b 45 10             	mov    0x10(%ebp),%eax
  801bc7:	01 c2                	add    %eax,%edx
  801bc9:	8b 45 08             	mov    0x8(%ebp),%eax
  801bcc:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801bce:	eb 03                	jmp    801bd3 <strsplit+0x8f>
			string++;
  801bd0:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801bd3:	8b 45 08             	mov    0x8(%ebp),%eax
  801bd6:	8a 00                	mov    (%eax),%al
  801bd8:	84 c0                	test   %al,%al
  801bda:	74 8b                	je     801b67 <strsplit+0x23>
  801bdc:	8b 45 08             	mov    0x8(%ebp),%eax
  801bdf:	8a 00                	mov    (%eax),%al
  801be1:	0f be c0             	movsbl %al,%eax
  801be4:	50                   	push   %eax
  801be5:	ff 75 0c             	pushl  0xc(%ebp)
  801be8:	e8 25 fa ff ff       	call   801612 <strchr>
  801bed:	83 c4 08             	add    $0x8,%esp
  801bf0:	85 c0                	test   %eax,%eax
  801bf2:	74 dc                	je     801bd0 <strsplit+0x8c>
			string++;
	}
  801bf4:	e9 6e ff ff ff       	jmp    801b67 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801bf9:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801bfa:	8b 45 14             	mov    0x14(%ebp),%eax
  801bfd:	8b 00                	mov    (%eax),%eax
  801bff:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c06:	8b 45 10             	mov    0x10(%ebp),%eax
  801c09:	01 d0                	add    %edx,%eax
  801c0b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801c11:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801c16:	c9                   	leave  
  801c17:	c3                   	ret    

00801c18 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801c18:	55                   	push   %ebp
  801c19:	89 e5                	mov    %esp,%ebp
  801c1b:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801c1e:	8b 45 08             	mov    0x8(%ebp),%eax
  801c21:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801c24:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801c2b:	eb 4a                	jmp    801c77 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801c2d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c30:	8b 45 08             	mov    0x8(%ebp),%eax
  801c33:	01 c2                	add    %eax,%edx
  801c35:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801c38:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c3b:	01 c8                	add    %ecx,%eax
  801c3d:	8a 00                	mov    (%eax),%al
  801c3f:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801c41:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c44:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c47:	01 d0                	add    %edx,%eax
  801c49:	8a 00                	mov    (%eax),%al
  801c4b:	3c 40                	cmp    $0x40,%al
  801c4d:	7e 25                	jle    801c74 <str2lower+0x5c>
  801c4f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c52:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c55:	01 d0                	add    %edx,%eax
  801c57:	8a 00                	mov    (%eax),%al
  801c59:	3c 5a                	cmp    $0x5a,%al
  801c5b:	7f 17                	jg     801c74 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801c5d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c60:	8b 45 08             	mov    0x8(%ebp),%eax
  801c63:	01 d0                	add    %edx,%eax
  801c65:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801c68:	8b 55 08             	mov    0x8(%ebp),%edx
  801c6b:	01 ca                	add    %ecx,%edx
  801c6d:	8a 12                	mov    (%edx),%dl
  801c6f:	83 c2 20             	add    $0x20,%edx
  801c72:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801c74:	ff 45 fc             	incl   -0x4(%ebp)
  801c77:	ff 75 0c             	pushl  0xc(%ebp)
  801c7a:	e8 01 f8 ff ff       	call   801480 <strlen>
  801c7f:	83 c4 04             	add    $0x4,%esp
  801c82:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801c85:	7f a6                	jg     801c2d <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801c87:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801c8a:	c9                   	leave  
  801c8b:	c3                   	ret    

00801c8c <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801c8c:	55                   	push   %ebp
  801c8d:	89 e5                	mov    %esp,%ebp
  801c8f:	57                   	push   %edi
  801c90:	56                   	push   %esi
  801c91:	53                   	push   %ebx
  801c92:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801c95:	8b 45 08             	mov    0x8(%ebp),%eax
  801c98:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c9b:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801c9e:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801ca1:	8b 7d 18             	mov    0x18(%ebp),%edi
  801ca4:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801ca7:	cd 30                	int    $0x30
  801ca9:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801cac:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801caf:	83 c4 10             	add    $0x10,%esp
  801cb2:	5b                   	pop    %ebx
  801cb3:	5e                   	pop    %esi
  801cb4:	5f                   	pop    %edi
  801cb5:	5d                   	pop    %ebp
  801cb6:	c3                   	ret    

00801cb7 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801cb7:	55                   	push   %ebp
  801cb8:	89 e5                	mov    %esp,%ebp
  801cba:	83 ec 04             	sub    $0x4,%esp
  801cbd:	8b 45 10             	mov    0x10(%ebp),%eax
  801cc0:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801cc3:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801cc6:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801cca:	8b 45 08             	mov    0x8(%ebp),%eax
  801ccd:	6a 00                	push   $0x0
  801ccf:	51                   	push   %ecx
  801cd0:	52                   	push   %edx
  801cd1:	ff 75 0c             	pushl  0xc(%ebp)
  801cd4:	50                   	push   %eax
  801cd5:	6a 00                	push   $0x0
  801cd7:	e8 b0 ff ff ff       	call   801c8c <syscall>
  801cdc:	83 c4 18             	add    $0x18,%esp
}
  801cdf:	90                   	nop
  801ce0:	c9                   	leave  
  801ce1:	c3                   	ret    

00801ce2 <sys_cgetc>:

int
sys_cgetc(void)
{
  801ce2:	55                   	push   %ebp
  801ce3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801ce5:	6a 00                	push   $0x0
  801ce7:	6a 00                	push   $0x0
  801ce9:	6a 00                	push   $0x0
  801ceb:	6a 00                	push   $0x0
  801ced:	6a 00                	push   $0x0
  801cef:	6a 02                	push   $0x2
  801cf1:	e8 96 ff ff ff       	call   801c8c <syscall>
  801cf6:	83 c4 18             	add    $0x18,%esp
}
  801cf9:	c9                   	leave  
  801cfa:	c3                   	ret    

00801cfb <sys_lock_cons>:

void sys_lock_cons(void)
{
  801cfb:	55                   	push   %ebp
  801cfc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801cfe:	6a 00                	push   $0x0
  801d00:	6a 00                	push   $0x0
  801d02:	6a 00                	push   $0x0
  801d04:	6a 00                	push   $0x0
  801d06:	6a 00                	push   $0x0
  801d08:	6a 03                	push   $0x3
  801d0a:	e8 7d ff ff ff       	call   801c8c <syscall>
  801d0f:	83 c4 18             	add    $0x18,%esp
}
  801d12:	90                   	nop
  801d13:	c9                   	leave  
  801d14:	c3                   	ret    

00801d15 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801d15:	55                   	push   %ebp
  801d16:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801d18:	6a 00                	push   $0x0
  801d1a:	6a 00                	push   $0x0
  801d1c:	6a 00                	push   $0x0
  801d1e:	6a 00                	push   $0x0
  801d20:	6a 00                	push   $0x0
  801d22:	6a 04                	push   $0x4
  801d24:	e8 63 ff ff ff       	call   801c8c <syscall>
  801d29:	83 c4 18             	add    $0x18,%esp
}
  801d2c:	90                   	nop
  801d2d:	c9                   	leave  
  801d2e:	c3                   	ret    

00801d2f <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801d2f:	55                   	push   %ebp
  801d30:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801d32:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d35:	8b 45 08             	mov    0x8(%ebp),%eax
  801d38:	6a 00                	push   $0x0
  801d3a:	6a 00                	push   $0x0
  801d3c:	6a 00                	push   $0x0
  801d3e:	52                   	push   %edx
  801d3f:	50                   	push   %eax
  801d40:	6a 08                	push   $0x8
  801d42:	e8 45 ff ff ff       	call   801c8c <syscall>
  801d47:	83 c4 18             	add    $0x18,%esp
}
  801d4a:	c9                   	leave  
  801d4b:	c3                   	ret    

00801d4c <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801d4c:	55                   	push   %ebp
  801d4d:	89 e5                	mov    %esp,%ebp
  801d4f:	56                   	push   %esi
  801d50:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801d51:	8b 75 18             	mov    0x18(%ebp),%esi
  801d54:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801d57:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801d5a:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d5d:	8b 45 08             	mov    0x8(%ebp),%eax
  801d60:	56                   	push   %esi
  801d61:	53                   	push   %ebx
  801d62:	51                   	push   %ecx
  801d63:	52                   	push   %edx
  801d64:	50                   	push   %eax
  801d65:	6a 09                	push   $0x9
  801d67:	e8 20 ff ff ff       	call   801c8c <syscall>
  801d6c:	83 c4 18             	add    $0x18,%esp
}
  801d6f:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801d72:	5b                   	pop    %ebx
  801d73:	5e                   	pop    %esi
  801d74:	5d                   	pop    %ebp
  801d75:	c3                   	ret    

00801d76 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801d76:	55                   	push   %ebp
  801d77:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801d79:	6a 00                	push   $0x0
  801d7b:	6a 00                	push   $0x0
  801d7d:	6a 00                	push   $0x0
  801d7f:	6a 00                	push   $0x0
  801d81:	ff 75 08             	pushl  0x8(%ebp)
  801d84:	6a 0a                	push   $0xa
  801d86:	e8 01 ff ff ff       	call   801c8c <syscall>
  801d8b:	83 c4 18             	add    $0x18,%esp
}
  801d8e:	c9                   	leave  
  801d8f:	c3                   	ret    

00801d90 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801d90:	55                   	push   %ebp
  801d91:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801d93:	6a 00                	push   $0x0
  801d95:	6a 00                	push   $0x0
  801d97:	6a 00                	push   $0x0
  801d99:	ff 75 0c             	pushl  0xc(%ebp)
  801d9c:	ff 75 08             	pushl  0x8(%ebp)
  801d9f:	6a 0b                	push   $0xb
  801da1:	e8 e6 fe ff ff       	call   801c8c <syscall>
  801da6:	83 c4 18             	add    $0x18,%esp
}
  801da9:	c9                   	leave  
  801daa:	c3                   	ret    

00801dab <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801dab:	55                   	push   %ebp
  801dac:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801dae:	6a 00                	push   $0x0
  801db0:	6a 00                	push   $0x0
  801db2:	6a 00                	push   $0x0
  801db4:	6a 00                	push   $0x0
  801db6:	6a 00                	push   $0x0
  801db8:	6a 0c                	push   $0xc
  801dba:	e8 cd fe ff ff       	call   801c8c <syscall>
  801dbf:	83 c4 18             	add    $0x18,%esp
}
  801dc2:	c9                   	leave  
  801dc3:	c3                   	ret    

00801dc4 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801dc4:	55                   	push   %ebp
  801dc5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801dc7:	6a 00                	push   $0x0
  801dc9:	6a 00                	push   $0x0
  801dcb:	6a 00                	push   $0x0
  801dcd:	6a 00                	push   $0x0
  801dcf:	6a 00                	push   $0x0
  801dd1:	6a 0d                	push   $0xd
  801dd3:	e8 b4 fe ff ff       	call   801c8c <syscall>
  801dd8:	83 c4 18             	add    $0x18,%esp
}
  801ddb:	c9                   	leave  
  801ddc:	c3                   	ret    

00801ddd <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801ddd:	55                   	push   %ebp
  801dde:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801de0:	6a 00                	push   $0x0
  801de2:	6a 00                	push   $0x0
  801de4:	6a 00                	push   $0x0
  801de6:	6a 00                	push   $0x0
  801de8:	6a 00                	push   $0x0
  801dea:	6a 0e                	push   $0xe
  801dec:	e8 9b fe ff ff       	call   801c8c <syscall>
  801df1:	83 c4 18             	add    $0x18,%esp
}
  801df4:	c9                   	leave  
  801df5:	c3                   	ret    

00801df6 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801df6:	55                   	push   %ebp
  801df7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801df9:	6a 00                	push   $0x0
  801dfb:	6a 00                	push   $0x0
  801dfd:	6a 00                	push   $0x0
  801dff:	6a 00                	push   $0x0
  801e01:	6a 00                	push   $0x0
  801e03:	6a 0f                	push   $0xf
  801e05:	e8 82 fe ff ff       	call   801c8c <syscall>
  801e0a:	83 c4 18             	add    $0x18,%esp
}
  801e0d:	c9                   	leave  
  801e0e:	c3                   	ret    

00801e0f <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801e0f:	55                   	push   %ebp
  801e10:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801e12:	6a 00                	push   $0x0
  801e14:	6a 00                	push   $0x0
  801e16:	6a 00                	push   $0x0
  801e18:	6a 00                	push   $0x0
  801e1a:	ff 75 08             	pushl  0x8(%ebp)
  801e1d:	6a 10                	push   $0x10
  801e1f:	e8 68 fe ff ff       	call   801c8c <syscall>
  801e24:	83 c4 18             	add    $0x18,%esp
}
  801e27:	c9                   	leave  
  801e28:	c3                   	ret    

00801e29 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801e29:	55                   	push   %ebp
  801e2a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801e2c:	6a 00                	push   $0x0
  801e2e:	6a 00                	push   $0x0
  801e30:	6a 00                	push   $0x0
  801e32:	6a 00                	push   $0x0
  801e34:	6a 00                	push   $0x0
  801e36:	6a 11                	push   $0x11
  801e38:	e8 4f fe ff ff       	call   801c8c <syscall>
  801e3d:	83 c4 18             	add    $0x18,%esp
}
  801e40:	90                   	nop
  801e41:	c9                   	leave  
  801e42:	c3                   	ret    

00801e43 <sys_cputc>:

void
sys_cputc(const char c)
{
  801e43:	55                   	push   %ebp
  801e44:	89 e5                	mov    %esp,%ebp
  801e46:	83 ec 04             	sub    $0x4,%esp
  801e49:	8b 45 08             	mov    0x8(%ebp),%eax
  801e4c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801e4f:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801e53:	6a 00                	push   $0x0
  801e55:	6a 00                	push   $0x0
  801e57:	6a 00                	push   $0x0
  801e59:	6a 00                	push   $0x0
  801e5b:	50                   	push   %eax
  801e5c:	6a 01                	push   $0x1
  801e5e:	e8 29 fe ff ff       	call   801c8c <syscall>
  801e63:	83 c4 18             	add    $0x18,%esp
}
  801e66:	90                   	nop
  801e67:	c9                   	leave  
  801e68:	c3                   	ret    

00801e69 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801e69:	55                   	push   %ebp
  801e6a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801e6c:	6a 00                	push   $0x0
  801e6e:	6a 00                	push   $0x0
  801e70:	6a 00                	push   $0x0
  801e72:	6a 00                	push   $0x0
  801e74:	6a 00                	push   $0x0
  801e76:	6a 14                	push   $0x14
  801e78:	e8 0f fe ff ff       	call   801c8c <syscall>
  801e7d:	83 c4 18             	add    $0x18,%esp
}
  801e80:	90                   	nop
  801e81:	c9                   	leave  
  801e82:	c3                   	ret    

00801e83 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801e83:	55                   	push   %ebp
  801e84:	89 e5                	mov    %esp,%ebp
  801e86:	83 ec 04             	sub    $0x4,%esp
  801e89:	8b 45 10             	mov    0x10(%ebp),%eax
  801e8c:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801e8f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801e92:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801e96:	8b 45 08             	mov    0x8(%ebp),%eax
  801e99:	6a 00                	push   $0x0
  801e9b:	51                   	push   %ecx
  801e9c:	52                   	push   %edx
  801e9d:	ff 75 0c             	pushl  0xc(%ebp)
  801ea0:	50                   	push   %eax
  801ea1:	6a 15                	push   $0x15
  801ea3:	e8 e4 fd ff ff       	call   801c8c <syscall>
  801ea8:	83 c4 18             	add    $0x18,%esp
}
  801eab:	c9                   	leave  
  801eac:	c3                   	ret    

00801ead <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801ead:	55                   	push   %ebp
  801eae:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801eb0:	8b 55 10             	mov    0x10(%ebp),%edx
  801eb3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801eb6:	6a 00                	push   $0x0
  801eb8:	6a 00                	push   $0x0
  801eba:	52                   	push   %edx
  801ebb:	50                   	push   %eax
  801ebc:	ff 75 08             	pushl  0x8(%ebp)
  801ebf:	6a 16                	push   $0x16
  801ec1:	e8 c6 fd ff ff       	call   801c8c <syscall>
  801ec6:	83 c4 18             	add    $0x18,%esp
}
  801ec9:	c9                   	leave  
  801eca:	c3                   	ret    

00801ecb <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801ecb:	55                   	push   %ebp
  801ecc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801ece:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ed1:	8b 45 08             	mov    0x8(%ebp),%eax
  801ed4:	6a 00                	push   $0x0
  801ed6:	6a 00                	push   $0x0
  801ed8:	6a 00                	push   $0x0
  801eda:	52                   	push   %edx
  801edb:	50                   	push   %eax
  801edc:	6a 17                	push   $0x17
  801ede:	e8 a9 fd ff ff       	call   801c8c <syscall>
  801ee3:	83 c4 18             	add    $0x18,%esp
}
  801ee6:	c9                   	leave  
  801ee7:	c3                   	ret    

00801ee8 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801ee8:	55                   	push   %ebp
  801ee9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801eeb:	8b 55 0c             	mov    0xc(%ebp),%edx
  801eee:	8b 45 08             	mov    0x8(%ebp),%eax
  801ef1:	6a 00                	push   $0x0
  801ef3:	6a 00                	push   $0x0
  801ef5:	6a 00                	push   $0x0
  801ef7:	52                   	push   %edx
  801ef8:	50                   	push   %eax
  801ef9:	6a 18                	push   $0x18
  801efb:	e8 8c fd ff ff       	call   801c8c <syscall>
  801f00:	83 c4 18             	add    $0x18,%esp
}
  801f03:	c9                   	leave  
  801f04:	c3                   	ret    

00801f05 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801f05:	55                   	push   %ebp
  801f06:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801f08:	8b 45 08             	mov    0x8(%ebp),%eax
  801f0b:	6a 00                	push   $0x0
  801f0d:	ff 75 14             	pushl  0x14(%ebp)
  801f10:	ff 75 10             	pushl  0x10(%ebp)
  801f13:	ff 75 0c             	pushl  0xc(%ebp)
  801f16:	50                   	push   %eax
  801f17:	6a 19                	push   $0x19
  801f19:	e8 6e fd ff ff       	call   801c8c <syscall>
  801f1e:	83 c4 18             	add    $0x18,%esp
}
  801f21:	c9                   	leave  
  801f22:	c3                   	ret    

00801f23 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801f23:	55                   	push   %ebp
  801f24:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801f26:	8b 45 08             	mov    0x8(%ebp),%eax
  801f29:	6a 00                	push   $0x0
  801f2b:	6a 00                	push   $0x0
  801f2d:	6a 00                	push   $0x0
  801f2f:	6a 00                	push   $0x0
  801f31:	50                   	push   %eax
  801f32:	6a 1a                	push   $0x1a
  801f34:	e8 53 fd ff ff       	call   801c8c <syscall>
  801f39:	83 c4 18             	add    $0x18,%esp
}
  801f3c:	90                   	nop
  801f3d:	c9                   	leave  
  801f3e:	c3                   	ret    

00801f3f <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801f3f:	55                   	push   %ebp
  801f40:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801f42:	8b 45 08             	mov    0x8(%ebp),%eax
  801f45:	6a 00                	push   $0x0
  801f47:	6a 00                	push   $0x0
  801f49:	6a 00                	push   $0x0
  801f4b:	6a 00                	push   $0x0
  801f4d:	50                   	push   %eax
  801f4e:	6a 1b                	push   $0x1b
  801f50:	e8 37 fd ff ff       	call   801c8c <syscall>
  801f55:	83 c4 18             	add    $0x18,%esp
}
  801f58:	c9                   	leave  
  801f59:	c3                   	ret    

00801f5a <sys_getenvid>:

int32 sys_getenvid(void)
{
  801f5a:	55                   	push   %ebp
  801f5b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801f5d:	6a 00                	push   $0x0
  801f5f:	6a 00                	push   $0x0
  801f61:	6a 00                	push   $0x0
  801f63:	6a 00                	push   $0x0
  801f65:	6a 00                	push   $0x0
  801f67:	6a 05                	push   $0x5
  801f69:	e8 1e fd ff ff       	call   801c8c <syscall>
  801f6e:	83 c4 18             	add    $0x18,%esp
}
  801f71:	c9                   	leave  
  801f72:	c3                   	ret    

00801f73 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801f73:	55                   	push   %ebp
  801f74:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801f76:	6a 00                	push   $0x0
  801f78:	6a 00                	push   $0x0
  801f7a:	6a 00                	push   $0x0
  801f7c:	6a 00                	push   $0x0
  801f7e:	6a 00                	push   $0x0
  801f80:	6a 06                	push   $0x6
  801f82:	e8 05 fd ff ff       	call   801c8c <syscall>
  801f87:	83 c4 18             	add    $0x18,%esp
}
  801f8a:	c9                   	leave  
  801f8b:	c3                   	ret    

00801f8c <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801f8c:	55                   	push   %ebp
  801f8d:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801f8f:	6a 00                	push   $0x0
  801f91:	6a 00                	push   $0x0
  801f93:	6a 00                	push   $0x0
  801f95:	6a 00                	push   $0x0
  801f97:	6a 00                	push   $0x0
  801f99:	6a 07                	push   $0x7
  801f9b:	e8 ec fc ff ff       	call   801c8c <syscall>
  801fa0:	83 c4 18             	add    $0x18,%esp
}
  801fa3:	c9                   	leave  
  801fa4:	c3                   	ret    

00801fa5 <sys_exit_env>:


void sys_exit_env(void)
{
  801fa5:	55                   	push   %ebp
  801fa6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801fa8:	6a 00                	push   $0x0
  801faa:	6a 00                	push   $0x0
  801fac:	6a 00                	push   $0x0
  801fae:	6a 00                	push   $0x0
  801fb0:	6a 00                	push   $0x0
  801fb2:	6a 1c                	push   $0x1c
  801fb4:	e8 d3 fc ff ff       	call   801c8c <syscall>
  801fb9:	83 c4 18             	add    $0x18,%esp
}
  801fbc:	90                   	nop
  801fbd:	c9                   	leave  
  801fbe:	c3                   	ret    

00801fbf <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801fbf:	55                   	push   %ebp
  801fc0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801fc2:	6a 00                	push   $0x0
  801fc4:	6a 00                	push   $0x0
  801fc6:	ff 75 10             	pushl  0x10(%ebp)
  801fc9:	ff 75 0c             	pushl  0xc(%ebp)
  801fcc:	ff 75 08             	pushl  0x8(%ebp)
  801fcf:	6a 13                	push   $0x13
  801fd1:	e8 b6 fc ff ff       	call   801c8c <syscall>
  801fd6:	83 c4 18             	add    $0x18,%esp
	return ;
  801fd9:	90                   	nop
}
  801fda:	c9                   	leave  
  801fdb:	c3                   	ret    

00801fdc <sys_rcr2>:
uint32 sys_rcr2()
{
  801fdc:	55                   	push   %ebp
  801fdd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801fdf:	6a 00                	push   $0x0
  801fe1:	6a 00                	push   $0x0
  801fe3:	6a 00                	push   $0x0
  801fe5:	6a 00                	push   $0x0
  801fe7:	6a 00                	push   $0x0
  801fe9:	6a 1e                	push   $0x1e
  801feb:	e8 9c fc ff ff       	call   801c8c <syscall>
  801ff0:	83 c4 18             	add    $0x18,%esp
}
  801ff3:	c9                   	leave  
  801ff4:	c3                   	ret    

00801ff5 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801ff5:	55                   	push   %ebp
  801ff6:	89 e5                	mov    %esp,%ebp
  801ff8:	83 ec 04             	sub    $0x4,%esp
  801ffb:	8b 45 08             	mov    0x8(%ebp),%eax
  801ffe:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802001:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802005:	6a 00                	push   $0x0
  802007:	6a 00                	push   $0x0
  802009:	6a 00                	push   $0x0
  80200b:	6a 00                	push   $0x0
  80200d:	50                   	push   %eax
  80200e:	6a 1f                	push   $0x1f
  802010:	e8 77 fc ff ff       	call   801c8c <syscall>
  802015:	83 c4 18             	add    $0x18,%esp
	return ;
  802018:	90                   	nop
}
  802019:	c9                   	leave  
  80201a:	c3                   	ret    

0080201b <rsttst>:
void rsttst()
{
  80201b:	55                   	push   %ebp
  80201c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80201e:	6a 00                	push   $0x0
  802020:	6a 00                	push   $0x0
  802022:	6a 00                	push   $0x0
  802024:	6a 00                	push   $0x0
  802026:	6a 00                	push   $0x0
  802028:	6a 21                	push   $0x21
  80202a:	e8 5d fc ff ff       	call   801c8c <syscall>
  80202f:	83 c4 18             	add    $0x18,%esp
	return ;
  802032:	90                   	nop
}
  802033:	c9                   	leave  
  802034:	c3                   	ret    

00802035 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802035:	55                   	push   %ebp
  802036:	89 e5                	mov    %esp,%ebp
  802038:	83 ec 04             	sub    $0x4,%esp
  80203b:	8b 45 14             	mov    0x14(%ebp),%eax
  80203e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802041:	8b 55 18             	mov    0x18(%ebp),%edx
  802044:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802048:	52                   	push   %edx
  802049:	50                   	push   %eax
  80204a:	ff 75 10             	pushl  0x10(%ebp)
  80204d:	ff 75 0c             	pushl  0xc(%ebp)
  802050:	ff 75 08             	pushl  0x8(%ebp)
  802053:	6a 20                	push   $0x20
  802055:	e8 32 fc ff ff       	call   801c8c <syscall>
  80205a:	83 c4 18             	add    $0x18,%esp
	return ;
  80205d:	90                   	nop
}
  80205e:	c9                   	leave  
  80205f:	c3                   	ret    

00802060 <chktst>:
void chktst(uint32 n)
{
  802060:	55                   	push   %ebp
  802061:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802063:	6a 00                	push   $0x0
  802065:	6a 00                	push   $0x0
  802067:	6a 00                	push   $0x0
  802069:	6a 00                	push   $0x0
  80206b:	ff 75 08             	pushl  0x8(%ebp)
  80206e:	6a 22                	push   $0x22
  802070:	e8 17 fc ff ff       	call   801c8c <syscall>
  802075:	83 c4 18             	add    $0x18,%esp
	return ;
  802078:	90                   	nop
}
  802079:	c9                   	leave  
  80207a:	c3                   	ret    

0080207b <inctst>:

void inctst()
{
  80207b:	55                   	push   %ebp
  80207c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80207e:	6a 00                	push   $0x0
  802080:	6a 00                	push   $0x0
  802082:	6a 00                	push   $0x0
  802084:	6a 00                	push   $0x0
  802086:	6a 00                	push   $0x0
  802088:	6a 23                	push   $0x23
  80208a:	e8 fd fb ff ff       	call   801c8c <syscall>
  80208f:	83 c4 18             	add    $0x18,%esp
	return ;
  802092:	90                   	nop
}
  802093:	c9                   	leave  
  802094:	c3                   	ret    

00802095 <gettst>:
uint32 gettst()
{
  802095:	55                   	push   %ebp
  802096:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802098:	6a 00                	push   $0x0
  80209a:	6a 00                	push   $0x0
  80209c:	6a 00                	push   $0x0
  80209e:	6a 00                	push   $0x0
  8020a0:	6a 00                	push   $0x0
  8020a2:	6a 24                	push   $0x24
  8020a4:	e8 e3 fb ff ff       	call   801c8c <syscall>
  8020a9:	83 c4 18             	add    $0x18,%esp
}
  8020ac:	c9                   	leave  
  8020ad:	c3                   	ret    

008020ae <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8020ae:	55                   	push   %ebp
  8020af:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8020b1:	6a 00                	push   $0x0
  8020b3:	6a 00                	push   $0x0
  8020b5:	6a 00                	push   $0x0
  8020b7:	6a 00                	push   $0x0
  8020b9:	6a 00                	push   $0x0
  8020bb:	6a 25                	push   $0x25
  8020bd:	e8 ca fb ff ff       	call   801c8c <syscall>
  8020c2:	83 c4 18             	add    $0x18,%esp
  8020c5:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  8020ca:	a1 48 40 80 00       	mov    0x804048,%eax
}
  8020cf:	c9                   	leave  
  8020d0:	c3                   	ret    

008020d1 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8020d1:	55                   	push   %ebp
  8020d2:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8020d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8020d7:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8020dc:	6a 00                	push   $0x0
  8020de:	6a 00                	push   $0x0
  8020e0:	6a 00                	push   $0x0
  8020e2:	6a 00                	push   $0x0
  8020e4:	ff 75 08             	pushl  0x8(%ebp)
  8020e7:	6a 26                	push   $0x26
  8020e9:	e8 9e fb ff ff       	call   801c8c <syscall>
  8020ee:	83 c4 18             	add    $0x18,%esp
	return ;
  8020f1:	90                   	nop
}
  8020f2:	c9                   	leave  
  8020f3:	c3                   	ret    

008020f4 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8020f4:	55                   	push   %ebp
  8020f5:	89 e5                	mov    %esp,%ebp
  8020f7:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8020f8:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8020fb:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8020fe:	8b 55 0c             	mov    0xc(%ebp),%edx
  802101:	8b 45 08             	mov    0x8(%ebp),%eax
  802104:	6a 00                	push   $0x0
  802106:	53                   	push   %ebx
  802107:	51                   	push   %ecx
  802108:	52                   	push   %edx
  802109:	50                   	push   %eax
  80210a:	6a 27                	push   $0x27
  80210c:	e8 7b fb ff ff       	call   801c8c <syscall>
  802111:	83 c4 18             	add    $0x18,%esp
}
  802114:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802117:	c9                   	leave  
  802118:	c3                   	ret    

00802119 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802119:	55                   	push   %ebp
  80211a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80211c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80211f:	8b 45 08             	mov    0x8(%ebp),%eax
  802122:	6a 00                	push   $0x0
  802124:	6a 00                	push   $0x0
  802126:	6a 00                	push   $0x0
  802128:	52                   	push   %edx
  802129:	50                   	push   %eax
  80212a:	6a 28                	push   $0x28
  80212c:	e8 5b fb ff ff       	call   801c8c <syscall>
  802131:	83 c4 18             	add    $0x18,%esp
}
  802134:	c9                   	leave  
  802135:	c3                   	ret    

00802136 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802136:	55                   	push   %ebp
  802137:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802139:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80213c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80213f:	8b 45 08             	mov    0x8(%ebp),%eax
  802142:	6a 00                	push   $0x0
  802144:	51                   	push   %ecx
  802145:	ff 75 10             	pushl  0x10(%ebp)
  802148:	52                   	push   %edx
  802149:	50                   	push   %eax
  80214a:	6a 29                	push   $0x29
  80214c:	e8 3b fb ff ff       	call   801c8c <syscall>
  802151:	83 c4 18             	add    $0x18,%esp
}
  802154:	c9                   	leave  
  802155:	c3                   	ret    

00802156 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802156:	55                   	push   %ebp
  802157:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802159:	6a 00                	push   $0x0
  80215b:	6a 00                	push   $0x0
  80215d:	ff 75 10             	pushl  0x10(%ebp)
  802160:	ff 75 0c             	pushl  0xc(%ebp)
  802163:	ff 75 08             	pushl  0x8(%ebp)
  802166:	6a 12                	push   $0x12
  802168:	e8 1f fb ff ff       	call   801c8c <syscall>
  80216d:	83 c4 18             	add    $0x18,%esp
	return ;
  802170:	90                   	nop
}
  802171:	c9                   	leave  
  802172:	c3                   	ret    

00802173 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802173:	55                   	push   %ebp
  802174:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802176:	8b 55 0c             	mov    0xc(%ebp),%edx
  802179:	8b 45 08             	mov    0x8(%ebp),%eax
  80217c:	6a 00                	push   $0x0
  80217e:	6a 00                	push   $0x0
  802180:	6a 00                	push   $0x0
  802182:	52                   	push   %edx
  802183:	50                   	push   %eax
  802184:	6a 2a                	push   $0x2a
  802186:	e8 01 fb ff ff       	call   801c8c <syscall>
  80218b:	83 c4 18             	add    $0x18,%esp
	return;
  80218e:	90                   	nop
}
  80218f:	c9                   	leave  
  802190:	c3                   	ret    

00802191 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802191:	55                   	push   %ebp
  802192:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802194:	6a 00                	push   $0x0
  802196:	6a 00                	push   $0x0
  802198:	6a 00                	push   $0x0
  80219a:	6a 00                	push   $0x0
  80219c:	6a 00                	push   $0x0
  80219e:	6a 2b                	push   $0x2b
  8021a0:	e8 e7 fa ff ff       	call   801c8c <syscall>
  8021a5:	83 c4 18             	add    $0x18,%esp
}
  8021a8:	c9                   	leave  
  8021a9:	c3                   	ret    

008021aa <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8021aa:	55                   	push   %ebp
  8021ab:	89 e5                	mov    %esp,%ebp
  8021ad:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8021b0:	83 ec 04             	sub    $0x4,%esp
  8021b3:	68 e8 32 80 00       	push   $0x8032e8
  8021b8:	68 0a 01 00 00       	push   $0x10a
  8021bd:	68 f8 32 80 00       	push   $0x8032f8
  8021c2:	e8 12 e9 ff ff       	call   800ad9 <_panic>

008021c7 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8021c7:	55                   	push   %ebp
  8021c8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8021ca:	6a 00                	push   $0x0
  8021cc:	6a 00                	push   $0x0
  8021ce:	6a 00                	push   $0x0
  8021d0:	ff 75 0c             	pushl  0xc(%ebp)
  8021d3:	ff 75 08             	pushl  0x8(%ebp)
  8021d6:	6a 33                	push   $0x33
  8021d8:	e8 af fa ff ff       	call   801c8c <syscall>
  8021dd:	83 c4 18             	add    $0x18,%esp
	return;
  8021e0:	90                   	nop
}
  8021e1:	c9                   	leave  
  8021e2:	c3                   	ret    

008021e3 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8021e3:	55                   	push   %ebp
  8021e4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8021e6:	6a 00                	push   $0x0
  8021e8:	6a 00                	push   $0x0
  8021ea:	6a 00                	push   $0x0
  8021ec:	ff 75 0c             	pushl  0xc(%ebp)
  8021ef:	ff 75 08             	pushl  0x8(%ebp)
  8021f2:	6a 34                	push   $0x34
  8021f4:	e8 93 fa ff ff       	call   801c8c <syscall>
  8021f9:	83 c4 18             	add    $0x18,%esp
	return ;
  8021fc:	90                   	nop
}
  8021fd:	c9                   	leave  
  8021fe:	c3                   	ret    

008021ff <ipc_create_data_message>:
#include<inc/error.h>

/********************/
/*User IPC Functions*/
/********************/
int ipc_create_data_message(uint8 *data, uint16 length, struct Message *msg) {
  8021ff:	55                   	push   %ebp
  802200:	89 e5                	mov    %esp,%ebp
  802202:	83 ec 14             	sub    $0x14,%esp
  802205:	8b 45 0c             	mov    0xc(%ebp),%eax
  802208:	66 89 45 ec          	mov    %ax,-0x14(%ebp)
	//TODO: [PROJECT'26.IM#4] IPC#1 - [1] ipc_create_data_message
	//Your code is here
	//Comment the following line
	//panic("ipc_create_data_message() is not implemented yet...!!");
	//Note: msg is a return param (passed by reference)
	if(msg== NULL)return E_MB_OPER_FAILED;
  80220c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802210:	75 07                	jne    802219 <ipc_create_data_message+0x1a>
  802212:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  802217:	eb 68                	jmp    802281 <ipc_create_data_message+0x82>
	if(length > MSG_MAX_SIZE) return E_MB_INV_MSG;
  802219:	66 81 7d ec 80 00    	cmpw   $0x80,-0x14(%ebp)
  80221f:	76 07                	jbe    802228 <ipc_create_data_message+0x29>
  802221:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  802226:	eb 59                	jmp    802281 <ipc_create_data_message+0x82>
	if(length>0 && data==NULL) return E_MB_INV_MSG;
  802228:	66 83 7d ec 00       	cmpw   $0x0,-0x14(%ebp)
  80222d:	74 0d                	je     80223c <ipc_create_data_message+0x3d>
  80222f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802233:	75 07                	jne    80223c <ipc_create_data_message+0x3d>
  802235:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  80223a:	eb 45                	jmp    802281 <ipc_create_data_message+0x82>
	msg->type =MSG_DATA;
  80223c:	8b 45 10             	mov    0x10(%ebp),%eax
  80223f:	c6 40 08 01          	movb   $0x1,0x8(%eax)
	msg->length = length;
  802243:	8b 55 10             	mov    0x10(%ebp),%edx
  802246:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802249:	66 89 82 89 00 00 00 	mov    %ax,0x89(%edx)
	for(int i =0; i<length;i++)msg->data[i]=data[i];
  802250:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802257:	eb 1a                	jmp    802273 <ipc_create_data_message+0x74>
  802259:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80225c:	8b 45 08             	mov    0x8(%ebp),%eax
  80225f:	01 d0                	add    %edx,%eax
  802261:	8a 00                	mov    (%eax),%al
  802263:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802266:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802269:	01 ca                	add    %ecx,%edx
  80226b:	83 c2 09             	add    $0x9,%edx
  80226e:	88 02                	mov    %al,(%edx)
  802270:	ff 45 fc             	incl   -0x4(%ebp)
  802273:	0f b7 45 ec          	movzwl -0x14(%ebp),%eax
  802277:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80227a:	7f dd                	jg     802259 <ipc_create_data_message+0x5a>
	return 0;
  80227c:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802281:	c9                   	leave  
  802282:	c3                   	ret    

00802283 <ipc_send>:


int ipc_send(uint32 destMailboxHandle, struct Message *msg) {
  802283:	55                   	push   %ebp
  802284:	89 e5                	mov    %esp,%ebp
  802286:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [4] ipc_send
	//Your code is here
	//Comment the following line
	//panic("ipc_send() is not implemented yet...!!");
	if(msg==NULL)return E_MB_OPER_FAILED;
  802289:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80228d:	75 07                	jne    802296 <ipc_send+0x13>
  80228f:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  802294:	eb 6b                	jmp    802301 <ipc_send+0x7e>
	if(msg->type==MSG_DATA && msg->length>MSG_MAX_SIZE) return E_MB_OPER_FAILED;
  802296:	8b 45 0c             	mov    0xc(%ebp),%eax
  802299:	8a 40 08             	mov    0x8(%eax),%al
  80229c:	3c 01                	cmp    $0x1,%al
  80229e:	75 17                	jne    8022b7 <ipc_send+0x34>
  8022a0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8022a3:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  8022aa:	66 3d 80 00          	cmp    $0x80,%ax
  8022ae:	76 07                	jbe    8022b7 <ipc_send+0x34>
  8022b0:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8022b5:	eb 4a                	jmp    802301 <ipc_send+0x7e>
	if(msg->senderID!=myEnv->env_id) return E_MB_OPER_FAILED;
  8022b7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8022ba:	8b 10                	mov    (%eax),%edx
  8022bc:	a1 20 40 80 00       	mov    0x804020,%eax
  8022c1:	8b 00                	mov    (%eax),%eax
  8022c3:	39 c2                	cmp    %eax,%edx
  8022c5:	74 07                	je     8022ce <ipc_send+0x4b>
  8022c7:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8022cc:	eb 33                	jmp    802301 <ipc_send+0x7e>
	int Elro;
	Elro=sys_ipc_send(destMailboxHandle,msg);
  8022ce:	83 ec 08             	sub    $0x8,%esp
  8022d1:	ff 75 0c             	pushl  0xc(%ebp)
  8022d4:	ff 75 08             	pushl  0x8(%ebp)
  8022d7:	e8 f6 02 00 00       	call   8025d2 <sys_ipc_send>
  8022dc:	83 c4 10             	add    $0x10,%esp
  8022df:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(Elro<0) panic("ipcSend failed");
  8022e2:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8022e6:	79 14                	jns    8022fc <ipc_send+0x79>
  8022e8:	83 ec 04             	sub    $0x4,%esp
  8022eb:	68 08 33 80 00       	push   $0x803308
  8022f0:	6a 29                	push   $0x29
  8022f2:	68 17 33 80 00       	push   $0x803317
  8022f7:	e8 dd e7 ff ff       	call   800ad9 <_panic>
	return 0;
  8022fc:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802301:	c9                   	leave  
  802302:	c3                   	ret    

00802303 <ipc_receive>:


int ipc_receive(uint32 srcMailboxHandle, struct Message *msg) {
  802303:	55                   	push   %ebp
  802304:	89 e5                	mov    %esp,%ebp
  802306:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [6] ipc_receive
	//Your code is here
	//Comment the following line
	//panic("ipc_receive() is not implemented yet...!!");
	if(msg == NULL)return E_MB_OPER_FAILED;
  802309:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80230d:	75 07                	jne    802316 <ipc_receive+0x13>
  80230f:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  802314:	eb 6d                	jmp    802383 <ipc_receive+0x80>
	if(msg->length>MSG_MAX_SIZE) return E_MB_OPER_FAILED;
  802316:	8b 45 0c             	mov    0xc(%ebp),%eax
  802319:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  802320:	66 3d 80 00          	cmp    $0x80,%ax
  802324:	76 07                	jbe    80232d <ipc_receive+0x2a>
  802326:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80232b:	eb 56                	jmp    802383 <ipc_receive+0x80>
	if((msg->receiverID!= myEnv->env_id)&&(msg->receiverID!=UINT_MAX)) return E_MB_OPER_FAILED;
  80232d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802330:	8b 50 04             	mov    0x4(%eax),%edx
  802333:	a1 20 40 80 00       	mov    0x804020,%eax
  802338:	8b 00                	mov    (%eax),%eax
  80233a:	39 c2                	cmp    %eax,%edx
  80233c:	74 12                	je     802350 <ipc_receive+0x4d>
  80233e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802341:	8b 40 04             	mov    0x4(%eax),%eax
  802344:	83 f8 ff             	cmp    $0xffffffff,%eax
  802347:	74 07                	je     802350 <ipc_receive+0x4d>
  802349:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80234e:	eb 33                	jmp    802383 <ipc_receive+0x80>
	int Elroo;
	Elroo=sys_ipc_receive(srcMailboxHandle,msg);
  802350:	83 ec 08             	sub    $0x8,%esp
  802353:	ff 75 0c             	pushl  0xc(%ebp)
  802356:	ff 75 08             	pushl  0x8(%ebp)
  802359:	e8 96 02 00 00       	call   8025f4 <sys_ipc_receive>
  80235e:	83 c4 10             	add    $0x10,%esp
  802361:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(Elroo < 0) panic("ipcReceive failed");
  802364:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802368:	79 14                	jns    80237e <ipc_receive+0x7b>
  80236a:	83 ec 04             	sub    $0x4,%esp
  80236d:	68 21 33 80 00       	push   $0x803321
  802372:	6a 38                	push   $0x38
  802374:	68 17 33 80 00       	push   $0x803317
  802379:	e8 5b e7 ff ff       	call   800ad9 <_panic>
	return 0;
  80237e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802383:	c9                   	leave  
  802384:	c3                   	ret    

00802385 <ipc_broadcast>:

int ipc_broadcast(uint32 destMailboxHandle, struct Message *msg) {
  802385:	55                   	push   %ebp
  802386:	89 e5                	mov    %esp,%ebp
  802388:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#5] IPC#2 - [6] ipc_broadcast
	//Your code is here
	//Comment the following line
	//panic("ipc_broadcast() is not implemented yet...!!");
    if(msg==NULL || (msg->type==MSG_DATA && msg->length>MSG_MAX_SIZE)) return E_MB_OPER_FAILED;
  80238b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80238f:	74 1a                	je     8023ab <ipc_broadcast+0x26>
  802391:	8b 45 0c             	mov    0xc(%ebp),%eax
  802394:	8a 40 08             	mov    0x8(%eax),%al
  802397:	3c 01                	cmp    $0x1,%al
  802399:	75 17                	jne    8023b2 <ipc_broadcast+0x2d>
  80239b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80239e:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  8023a5:	66 3d 80 00          	cmp    $0x80,%ax
  8023a9:	76 07                	jbe    8023b2 <ipc_broadcast+0x2d>
  8023ab:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8023b0:	eb 53                	jmp    802405 <ipc_broadcast+0x80>
    if(msg->senderID!=myEnv->env_id || msg->receiverID!=UINT_MAX) return E_MB_OPER_FAILED;
  8023b2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8023b5:	8b 10                	mov    (%eax),%edx
  8023b7:	a1 20 40 80 00       	mov    0x804020,%eax
  8023bc:	8b 00                	mov    (%eax),%eax
  8023be:	39 c2                	cmp    %eax,%edx
  8023c0:	75 0b                	jne    8023cd <ipc_broadcast+0x48>
  8023c2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8023c5:	8b 40 04             	mov    0x4(%eax),%eax
  8023c8:	83 f8 ff             	cmp    $0xffffffff,%eax
  8023cb:	74 07                	je     8023d4 <ipc_broadcast+0x4f>
  8023cd:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8023d2:	eb 31                	jmp    802405 <ipc_broadcast+0x80>
    int x=sys_ipc_broadcast(destMailboxHandle,msg);
  8023d4:	83 ec 08             	sub    $0x8,%esp
  8023d7:	ff 75 0c             	pushl  0xc(%ebp)
  8023da:	ff 75 08             	pushl  0x8(%ebp)
  8023dd:	e8 34 02 00 00       	call   802616 <sys_ipc_broadcast>
  8023e2:	83 c4 10             	add    $0x10,%esp
  8023e5:	89 45 f4             	mov    %eax,-0xc(%ebp)
    if(x<0) panic("error in broadcast");
  8023e8:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8023ec:	79 14                	jns    802402 <ipc_broadcast+0x7d>
  8023ee:	83 ec 04             	sub    $0x4,%esp
  8023f1:	68 33 33 80 00       	push   $0x803333
  8023f6:	6a 44                	push   $0x44
  8023f8:	68 17 33 80 00       	push   $0x803317
  8023fd:	e8 d7 e6 ff ff       	call   800ad9 <_panic>
    return x;
  802402:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802405:	c9                   	leave  
  802406:	c3                   	ret    

00802407 <ipc_create_mailbox>:
/******************************************************************************/
//TODO: [PROJECT'26.IM#5] IPC#2 - [0] GIVEN FUNCTIONS
int ipc_create_mailbox(char *mailboxName)
{
  802407:	55                   	push   %ebp
  802408:	89 e5                	mov    %esp,%ebp
  80240a:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  80240d:	a1 20 40 80 00       	mov    0x804020,%eax
  802412:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  802418:	83 f8 20             	cmp    $0x20,%eax
  80241b:	75 21                	jne    80243e <ipc_create_mailbox+0x37>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't create more\n", myEnv->env_id);
  80241d:	a1 20 40 80 00       	mov    0x804020,%eax
  802422:	8b 00                	mov    (%eax),%eax
  802424:	83 ec 04             	sub    $0x4,%esp
  802427:	50                   	push   %eax
  802428:	68 48 33 80 00       	push   $0x803348
  80242d:	6a 7c                	push   $0x7c
  80242f:	e8 a0 e9 ff ff       	call   800dd4 <cprintf_colored>
  802434:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  802437:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80243c:	eb 21                	jmp    80245f <ipc_create_mailbox+0x58>
	}
	//2. Call sys_ipc_create_mailbox()
	int ret = sys_ipc_create_mailbox(mailboxName);
  80243e:	83 ec 0c             	sub    $0xc,%esp
  802441:	ff 75 08             	pushl  0x8(%ebp)
  802444:	e8 48 01 00 00       	call   802591 <sys_ipc_create_mailbox>
  802449:	83 c4 10             	add    $0x10,%esp
  80244c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//3. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  80244f:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802453:	79 07                	jns    80245c <ipc_create_mailbox+0x55>
  802455:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80245a:	eb 03                	jmp    80245f <ipc_create_mailbox+0x58>
	return ret;
  80245c:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80245f:	c9                   	leave  
  802460:	c3                   	ret    

00802461 <ipc_delete_mailbox>:
int ipc_delete_mailbox(uint32 mailboxHandle)
{
  802461:	55                   	push   %ebp
  802462:	89 e5                	mov    %esp,%ebp
  802464:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_delete_mailbox()
	int ret = sys_ipc_delete_mailbox(mailboxHandle);
  802467:	83 ec 0c             	sub    $0xc,%esp
  80246a:	ff 75 08             	pushl  0x8(%ebp)
  80246d:	e8 40 01 00 00       	call   8025b2 <sys_ipc_delete_mailbox>
  802472:	83 c4 10             	add    $0x10,%esp
  802475:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  802478:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80247c:	79 07                	jns    802485 <ipc_delete_mailbox+0x24>
  80247e:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  802483:	eb 05                	jmp    80248a <ipc_delete_mailbox+0x29>
	return 0;
  802485:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80248a:	c9                   	leave  
  80248b:	c3                   	ret    

0080248c <ipc_connect>:
int ipc_connect(uint32 ownerID, char *mailboxName, uint8 connectType)
{
  80248c:	55                   	push   %ebp
  80248d:	89 e5                	mov    %esp,%ebp
  80248f:	83 ec 28             	sub    $0x28,%esp
  802492:	8b 45 10             	mov    0x10(%ebp),%eax
  802495:	88 45 e4             	mov    %al,-0x1c(%ebp)
	//panic("not implemented yet!");
	//1. If type = MB_OWNER, print error message and return E_MB_OPER_FAILED
	if (connectType == MB_OWNER)
  802498:	80 7d e4 01          	cmpb   $0x1,-0x1c(%ebp)
  80249c:	75 21                	jne    8024bf <ipc_connect+0x33>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] is already the owner of %x mailbox! can't connect to it\n", myEnv->env_id, mailboxName);
  80249e:	a1 20 40 80 00       	mov    0x804020,%eax
  8024a3:	8b 00                	mov    (%eax),%eax
  8024a5:	ff 75 0c             	pushl  0xc(%ebp)
  8024a8:	50                   	push   %eax
  8024a9:	68 7c 33 80 00       	push   $0x80337c
  8024ae:	6a 7c                	push   $0x7c
  8024b0:	e8 1f e9 ff ff       	call   800dd4 <cprintf_colored>
  8024b5:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  8024b8:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8024bd:	eb 5a                	jmp    802519 <ipc_connect+0x8d>
	}
	//2. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  8024bf:	a1 20 40 80 00       	mov    0x804020,%eax
  8024c4:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  8024ca:	83 f8 20             	cmp    $0x20,%eax
  8024cd:	75 21                	jne    8024f0 <ipc_connect+0x64>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't connect more\n", myEnv->env_id);
  8024cf:	a1 20 40 80 00       	mov    0x804020,%eax
  8024d4:	8b 00                	mov    (%eax),%eax
  8024d6:	83 ec 04             	sub    $0x4,%esp
  8024d9:	50                   	push   %eax
  8024da:	68 bc 33 80 00       	push   $0x8033bc
  8024df:	6a 7c                	push   $0x7c
  8024e1:	e8 ee e8 ff ff       	call   800dd4 <cprintf_colored>
  8024e6:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  8024e9:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8024ee:	eb 29                	jmp    802519 <ipc_connect+0x8d>
	}
	//3. Call sys_ipc_connect()
	int ret = sys_ipc_connect(ownerID, mailboxName, connectType);
  8024f0:	0f b6 45 e4          	movzbl -0x1c(%ebp),%eax
  8024f4:	83 ec 04             	sub    $0x4,%esp
  8024f7:	50                   	push   %eax
  8024f8:	ff 75 0c             	pushl  0xc(%ebp)
  8024fb:	ff 75 08             	pushl  0x8(%ebp)
  8024fe:	e8 43 00 00 00       	call   802546 <sys_ipc_connect>
  802503:	83 c4 10             	add    $0x10,%esp
  802506:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//4. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  802509:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80250d:	79 07                	jns    802516 <ipc_connect+0x8a>
  80250f:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  802514:	eb 03                	jmp    802519 <ipc_connect+0x8d>
		return ret;
  802516:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802519:	c9                   	leave  
  80251a:	c3                   	ret    

0080251b <ipc_disconnect>:

int ipc_disconnect(uint32 mailboxHandle)
{
  80251b:	55                   	push   %ebp
  80251c:	89 e5                	mov    %esp,%ebp
  80251e:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_disconnect()
	int ret = sys_ipc_disconnect(mailboxHandle);
  802521:	83 ec 0c             	sub    $0xc,%esp
  802524:	ff 75 08             	pushl  0x8(%ebp)
  802527:	e8 45 00 00 00       	call   802571 <sys_ipc_disconnect>
  80252c:	83 c4 10             	add    $0x10,%esp
  80252f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  802532:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802536:	79 07                	jns    80253f <ipc_disconnect+0x24>
  802538:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80253d:	eb 05                	jmp    802544 <ipc_disconnect+0x29>
	return 0;
  80253f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802544:	c9                   	leave  
  802545:	c3                   	ret    

00802546 <sys_ipc_connect>:

/***********************/
/*User IPC System Calls*/
/***********************/
int sys_ipc_connect(uint32 ownerID, char *mailboxName, uint8 type)
{
  802546:	55                   	push   %ebp
  802547:	89 e5                	mov    %esp,%ebp
  802549:	83 ec 18             	sub    $0x18,%esp
  80254c:	8b 45 10             	mov    0x10(%ebp),%eax
  80254f:	88 45 f4             	mov    %al,-0xc(%ebp)
	return syscall(SYS_ipc_connect, ownerID, (uint32)mailboxName, (uint32)type, 0, 0);
  802552:	0f b6 55 f4          	movzbl -0xc(%ebp),%edx
  802556:	8b 45 0c             	mov    0xc(%ebp),%eax
  802559:	83 ec 08             	sub    $0x8,%esp
  80255c:	6a 00                	push   $0x0
  80255e:	6a 00                	push   $0x0
  802560:	52                   	push   %edx
  802561:	50                   	push   %eax
  802562:	ff 75 08             	pushl  0x8(%ebp)
  802565:	6a 2c                	push   $0x2c
  802567:	e8 20 f7 ff ff       	call   801c8c <syscall>
  80256c:	83 c4 20             	add    $0x20,%esp
}
  80256f:	c9                   	leave  
  802570:	c3                   	ret    

00802571 <sys_ipc_disconnect>:
int sys_ipc_disconnect(uint32 mailboxHandle)
{
  802571:	55                   	push   %ebp
  802572:	89 e5                	mov    %esp,%ebp
  802574:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_disconnect, mailboxHandle, 0, 0, 0, 0);
  802577:	83 ec 08             	sub    $0x8,%esp
  80257a:	6a 00                	push   $0x0
  80257c:	6a 00                	push   $0x0
  80257e:	6a 00                	push   $0x0
  802580:	6a 00                	push   $0x0
  802582:	ff 75 08             	pushl  0x8(%ebp)
  802585:	6a 2d                	push   $0x2d
  802587:	e8 00 f7 ff ff       	call   801c8c <syscall>
  80258c:	83 c4 20             	add    $0x20,%esp
}
  80258f:	c9                   	leave  
  802590:	c3                   	ret    

00802591 <sys_ipc_create_mailbox>:
int sys_ipc_create_mailbox(char *mailboxName)
{
  802591:	55                   	push   %ebp
  802592:	89 e5                	mov    %esp,%ebp
  802594:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_create_mailbox, (uint32)mailboxName, 0, 0, 0, 0);
  802597:	8b 45 08             	mov    0x8(%ebp),%eax
  80259a:	83 ec 08             	sub    $0x8,%esp
  80259d:	6a 00                	push   $0x0
  80259f:	6a 00                	push   $0x0
  8025a1:	6a 00                	push   $0x0
  8025a3:	6a 00                	push   $0x0
  8025a5:	50                   	push   %eax
  8025a6:	6a 2e                	push   $0x2e
  8025a8:	e8 df f6 ff ff       	call   801c8c <syscall>
  8025ad:	83 c4 20             	add    $0x20,%esp
}
  8025b0:	c9                   	leave  
  8025b1:	c3                   	ret    

008025b2 <sys_ipc_delete_mailbox>:
int sys_ipc_delete_mailbox(uint32 mailboxHandle)
{
  8025b2:	55                   	push   %ebp
  8025b3:	89 e5                	mov    %esp,%ebp
  8025b5:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_delete_mailbox, mailboxHandle, 0, 0, 0, 0);
  8025b8:	83 ec 08             	sub    $0x8,%esp
  8025bb:	6a 00                	push   $0x0
  8025bd:	6a 00                	push   $0x0
  8025bf:	6a 00                	push   $0x0
  8025c1:	6a 00                	push   $0x0
  8025c3:	ff 75 08             	pushl  0x8(%ebp)
  8025c6:	6a 2f                	push   $0x2f
  8025c8:	e8 bf f6 ff ff       	call   801c8c <syscall>
  8025cd:	83 c4 20             	add    $0x20,%esp
}
  8025d0:	c9                   	leave  
  8025d1:	c3                   	ret    

008025d2 <sys_ipc_send>:
int sys_ipc_send(uint32 destMailboxHandle, struct Message *msg)
{
  8025d2:	55                   	push   %ebp
  8025d3:	89 e5                	mov    %esp,%ebp
  8025d5:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_send, destMailboxHandle, (uint32)msg, 0, 0, 0);
  8025d8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025db:	83 ec 08             	sub    $0x8,%esp
  8025de:	6a 00                	push   $0x0
  8025e0:	6a 00                	push   $0x0
  8025e2:	6a 00                	push   $0x0
  8025e4:	50                   	push   %eax
  8025e5:	ff 75 08             	pushl  0x8(%ebp)
  8025e8:	6a 30                	push   $0x30
  8025ea:	e8 9d f6 ff ff       	call   801c8c <syscall>
  8025ef:	83 c4 20             	add    $0x20,%esp
}
  8025f2:	c9                   	leave  
  8025f3:	c3                   	ret    

008025f4 <sys_ipc_receive>:
int sys_ipc_receive(uint32 srcMailboxHandle, struct Message *msg)
{
  8025f4:	55                   	push   %ebp
  8025f5:	89 e5                	mov    %esp,%ebp
  8025f7:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_receive, srcMailboxHandle, (uint32)msg, 0, 0, 0);
  8025fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025fd:	83 ec 08             	sub    $0x8,%esp
  802600:	6a 00                	push   $0x0
  802602:	6a 00                	push   $0x0
  802604:	6a 00                	push   $0x0
  802606:	50                   	push   %eax
  802607:	ff 75 08             	pushl  0x8(%ebp)
  80260a:	6a 31                	push   $0x31
  80260c:	e8 7b f6 ff ff       	call   801c8c <syscall>
  802611:	83 c4 20             	add    $0x20,%esp
}
  802614:	c9                   	leave  
  802615:	c3                   	ret    

00802616 <sys_ipc_broadcast>:
int sys_ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  802616:	55                   	push   %ebp
  802617:	89 e5                	mov    %esp,%ebp
  802619:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_broadcast, destMailboxHandle, (uint32)msg, 0, 0, 0);
  80261c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80261f:	83 ec 08             	sub    $0x8,%esp
  802622:	6a 00                	push   $0x0
  802624:	6a 00                	push   $0x0
  802626:	6a 00                	push   $0x0
  802628:	50                   	push   %eax
  802629:	ff 75 08             	pushl  0x8(%ebp)
  80262c:	6a 32                	push   $0x32
  80262e:	e8 59 f6 ff ff       	call   801c8c <syscall>
  802633:	83 c4 20             	add    $0x20,%esp
}
  802636:	c9                   	leave  
  802637:	c3                   	ret    

00802638 <__udivdi3>:
  802638:	55                   	push   %ebp
  802639:	57                   	push   %edi
  80263a:	56                   	push   %esi
  80263b:	53                   	push   %ebx
  80263c:	83 ec 1c             	sub    $0x1c,%esp
  80263f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802643:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802647:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80264b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80264f:	89 ca                	mov    %ecx,%edx
  802651:	89 f8                	mov    %edi,%eax
  802653:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802657:	85 f6                	test   %esi,%esi
  802659:	75 2d                	jne    802688 <__udivdi3+0x50>
  80265b:	39 cf                	cmp    %ecx,%edi
  80265d:	77 65                	ja     8026c4 <__udivdi3+0x8c>
  80265f:	89 fd                	mov    %edi,%ebp
  802661:	85 ff                	test   %edi,%edi
  802663:	75 0b                	jne    802670 <__udivdi3+0x38>
  802665:	b8 01 00 00 00       	mov    $0x1,%eax
  80266a:	31 d2                	xor    %edx,%edx
  80266c:	f7 f7                	div    %edi
  80266e:	89 c5                	mov    %eax,%ebp
  802670:	31 d2                	xor    %edx,%edx
  802672:	89 c8                	mov    %ecx,%eax
  802674:	f7 f5                	div    %ebp
  802676:	89 c1                	mov    %eax,%ecx
  802678:	89 d8                	mov    %ebx,%eax
  80267a:	f7 f5                	div    %ebp
  80267c:	89 cf                	mov    %ecx,%edi
  80267e:	89 fa                	mov    %edi,%edx
  802680:	83 c4 1c             	add    $0x1c,%esp
  802683:	5b                   	pop    %ebx
  802684:	5e                   	pop    %esi
  802685:	5f                   	pop    %edi
  802686:	5d                   	pop    %ebp
  802687:	c3                   	ret    
  802688:	39 ce                	cmp    %ecx,%esi
  80268a:	77 28                	ja     8026b4 <__udivdi3+0x7c>
  80268c:	0f bd fe             	bsr    %esi,%edi
  80268f:	83 f7 1f             	xor    $0x1f,%edi
  802692:	75 40                	jne    8026d4 <__udivdi3+0x9c>
  802694:	39 ce                	cmp    %ecx,%esi
  802696:	72 0a                	jb     8026a2 <__udivdi3+0x6a>
  802698:	3b 44 24 08          	cmp    0x8(%esp),%eax
  80269c:	0f 87 9e 00 00 00    	ja     802740 <__udivdi3+0x108>
  8026a2:	b8 01 00 00 00       	mov    $0x1,%eax
  8026a7:	89 fa                	mov    %edi,%edx
  8026a9:	83 c4 1c             	add    $0x1c,%esp
  8026ac:	5b                   	pop    %ebx
  8026ad:	5e                   	pop    %esi
  8026ae:	5f                   	pop    %edi
  8026af:	5d                   	pop    %ebp
  8026b0:	c3                   	ret    
  8026b1:	8d 76 00             	lea    0x0(%esi),%esi
  8026b4:	31 ff                	xor    %edi,%edi
  8026b6:	31 c0                	xor    %eax,%eax
  8026b8:	89 fa                	mov    %edi,%edx
  8026ba:	83 c4 1c             	add    $0x1c,%esp
  8026bd:	5b                   	pop    %ebx
  8026be:	5e                   	pop    %esi
  8026bf:	5f                   	pop    %edi
  8026c0:	5d                   	pop    %ebp
  8026c1:	c3                   	ret    
  8026c2:	66 90                	xchg   %ax,%ax
  8026c4:	89 d8                	mov    %ebx,%eax
  8026c6:	f7 f7                	div    %edi
  8026c8:	31 ff                	xor    %edi,%edi
  8026ca:	89 fa                	mov    %edi,%edx
  8026cc:	83 c4 1c             	add    $0x1c,%esp
  8026cf:	5b                   	pop    %ebx
  8026d0:	5e                   	pop    %esi
  8026d1:	5f                   	pop    %edi
  8026d2:	5d                   	pop    %ebp
  8026d3:	c3                   	ret    
  8026d4:	bd 20 00 00 00       	mov    $0x20,%ebp
  8026d9:	89 eb                	mov    %ebp,%ebx
  8026db:	29 fb                	sub    %edi,%ebx
  8026dd:	89 f9                	mov    %edi,%ecx
  8026df:	d3 e6                	shl    %cl,%esi
  8026e1:	89 c5                	mov    %eax,%ebp
  8026e3:	88 d9                	mov    %bl,%cl
  8026e5:	d3 ed                	shr    %cl,%ebp
  8026e7:	89 e9                	mov    %ebp,%ecx
  8026e9:	09 f1                	or     %esi,%ecx
  8026eb:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8026ef:	89 f9                	mov    %edi,%ecx
  8026f1:	d3 e0                	shl    %cl,%eax
  8026f3:	89 c5                	mov    %eax,%ebp
  8026f5:	89 d6                	mov    %edx,%esi
  8026f7:	88 d9                	mov    %bl,%cl
  8026f9:	d3 ee                	shr    %cl,%esi
  8026fb:	89 f9                	mov    %edi,%ecx
  8026fd:	d3 e2                	shl    %cl,%edx
  8026ff:	8b 44 24 08          	mov    0x8(%esp),%eax
  802703:	88 d9                	mov    %bl,%cl
  802705:	d3 e8                	shr    %cl,%eax
  802707:	09 c2                	or     %eax,%edx
  802709:	89 d0                	mov    %edx,%eax
  80270b:	89 f2                	mov    %esi,%edx
  80270d:	f7 74 24 0c          	divl   0xc(%esp)
  802711:	89 d6                	mov    %edx,%esi
  802713:	89 c3                	mov    %eax,%ebx
  802715:	f7 e5                	mul    %ebp
  802717:	39 d6                	cmp    %edx,%esi
  802719:	72 19                	jb     802734 <__udivdi3+0xfc>
  80271b:	74 0b                	je     802728 <__udivdi3+0xf0>
  80271d:	89 d8                	mov    %ebx,%eax
  80271f:	31 ff                	xor    %edi,%edi
  802721:	e9 58 ff ff ff       	jmp    80267e <__udivdi3+0x46>
  802726:	66 90                	xchg   %ax,%ax
  802728:	8b 54 24 08          	mov    0x8(%esp),%edx
  80272c:	89 f9                	mov    %edi,%ecx
  80272e:	d3 e2                	shl    %cl,%edx
  802730:	39 c2                	cmp    %eax,%edx
  802732:	73 e9                	jae    80271d <__udivdi3+0xe5>
  802734:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802737:	31 ff                	xor    %edi,%edi
  802739:	e9 40 ff ff ff       	jmp    80267e <__udivdi3+0x46>
  80273e:	66 90                	xchg   %ax,%ax
  802740:	31 c0                	xor    %eax,%eax
  802742:	e9 37 ff ff ff       	jmp    80267e <__udivdi3+0x46>
  802747:	90                   	nop

00802748 <__umoddi3>:
  802748:	55                   	push   %ebp
  802749:	57                   	push   %edi
  80274a:	56                   	push   %esi
  80274b:	53                   	push   %ebx
  80274c:	83 ec 1c             	sub    $0x1c,%esp
  80274f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802753:	8b 74 24 34          	mov    0x34(%esp),%esi
  802757:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80275b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80275f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802763:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802767:	89 f3                	mov    %esi,%ebx
  802769:	89 fa                	mov    %edi,%edx
  80276b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80276f:	89 34 24             	mov    %esi,(%esp)
  802772:	85 c0                	test   %eax,%eax
  802774:	75 1a                	jne    802790 <__umoddi3+0x48>
  802776:	39 f7                	cmp    %esi,%edi
  802778:	0f 86 a2 00 00 00    	jbe    802820 <__umoddi3+0xd8>
  80277e:	89 c8                	mov    %ecx,%eax
  802780:	89 f2                	mov    %esi,%edx
  802782:	f7 f7                	div    %edi
  802784:	89 d0                	mov    %edx,%eax
  802786:	31 d2                	xor    %edx,%edx
  802788:	83 c4 1c             	add    $0x1c,%esp
  80278b:	5b                   	pop    %ebx
  80278c:	5e                   	pop    %esi
  80278d:	5f                   	pop    %edi
  80278e:	5d                   	pop    %ebp
  80278f:	c3                   	ret    
  802790:	39 f0                	cmp    %esi,%eax
  802792:	0f 87 ac 00 00 00    	ja     802844 <__umoddi3+0xfc>
  802798:	0f bd e8             	bsr    %eax,%ebp
  80279b:	83 f5 1f             	xor    $0x1f,%ebp
  80279e:	0f 84 ac 00 00 00    	je     802850 <__umoddi3+0x108>
  8027a4:	bf 20 00 00 00       	mov    $0x20,%edi
  8027a9:	29 ef                	sub    %ebp,%edi
  8027ab:	89 fe                	mov    %edi,%esi
  8027ad:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8027b1:	89 e9                	mov    %ebp,%ecx
  8027b3:	d3 e0                	shl    %cl,%eax
  8027b5:	89 d7                	mov    %edx,%edi
  8027b7:	89 f1                	mov    %esi,%ecx
  8027b9:	d3 ef                	shr    %cl,%edi
  8027bb:	09 c7                	or     %eax,%edi
  8027bd:	89 e9                	mov    %ebp,%ecx
  8027bf:	d3 e2                	shl    %cl,%edx
  8027c1:	89 14 24             	mov    %edx,(%esp)
  8027c4:	89 d8                	mov    %ebx,%eax
  8027c6:	d3 e0                	shl    %cl,%eax
  8027c8:	89 c2                	mov    %eax,%edx
  8027ca:	8b 44 24 08          	mov    0x8(%esp),%eax
  8027ce:	d3 e0                	shl    %cl,%eax
  8027d0:	89 44 24 04          	mov    %eax,0x4(%esp)
  8027d4:	8b 44 24 08          	mov    0x8(%esp),%eax
  8027d8:	89 f1                	mov    %esi,%ecx
  8027da:	d3 e8                	shr    %cl,%eax
  8027dc:	09 d0                	or     %edx,%eax
  8027de:	d3 eb                	shr    %cl,%ebx
  8027e0:	89 da                	mov    %ebx,%edx
  8027e2:	f7 f7                	div    %edi
  8027e4:	89 d3                	mov    %edx,%ebx
  8027e6:	f7 24 24             	mull   (%esp)
  8027e9:	89 c6                	mov    %eax,%esi
  8027eb:	89 d1                	mov    %edx,%ecx
  8027ed:	39 d3                	cmp    %edx,%ebx
  8027ef:	0f 82 87 00 00 00    	jb     80287c <__umoddi3+0x134>
  8027f5:	0f 84 91 00 00 00    	je     80288c <__umoddi3+0x144>
  8027fb:	8b 54 24 04          	mov    0x4(%esp),%edx
  8027ff:	29 f2                	sub    %esi,%edx
  802801:	19 cb                	sbb    %ecx,%ebx
  802803:	89 d8                	mov    %ebx,%eax
  802805:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802809:	d3 e0                	shl    %cl,%eax
  80280b:	89 e9                	mov    %ebp,%ecx
  80280d:	d3 ea                	shr    %cl,%edx
  80280f:	09 d0                	or     %edx,%eax
  802811:	89 e9                	mov    %ebp,%ecx
  802813:	d3 eb                	shr    %cl,%ebx
  802815:	89 da                	mov    %ebx,%edx
  802817:	83 c4 1c             	add    $0x1c,%esp
  80281a:	5b                   	pop    %ebx
  80281b:	5e                   	pop    %esi
  80281c:	5f                   	pop    %edi
  80281d:	5d                   	pop    %ebp
  80281e:	c3                   	ret    
  80281f:	90                   	nop
  802820:	89 fd                	mov    %edi,%ebp
  802822:	85 ff                	test   %edi,%edi
  802824:	75 0b                	jne    802831 <__umoddi3+0xe9>
  802826:	b8 01 00 00 00       	mov    $0x1,%eax
  80282b:	31 d2                	xor    %edx,%edx
  80282d:	f7 f7                	div    %edi
  80282f:	89 c5                	mov    %eax,%ebp
  802831:	89 f0                	mov    %esi,%eax
  802833:	31 d2                	xor    %edx,%edx
  802835:	f7 f5                	div    %ebp
  802837:	89 c8                	mov    %ecx,%eax
  802839:	f7 f5                	div    %ebp
  80283b:	89 d0                	mov    %edx,%eax
  80283d:	e9 44 ff ff ff       	jmp    802786 <__umoddi3+0x3e>
  802842:	66 90                	xchg   %ax,%ax
  802844:	89 c8                	mov    %ecx,%eax
  802846:	89 f2                	mov    %esi,%edx
  802848:	83 c4 1c             	add    $0x1c,%esp
  80284b:	5b                   	pop    %ebx
  80284c:	5e                   	pop    %esi
  80284d:	5f                   	pop    %edi
  80284e:	5d                   	pop    %ebp
  80284f:	c3                   	ret    
  802850:	3b 04 24             	cmp    (%esp),%eax
  802853:	72 06                	jb     80285b <__umoddi3+0x113>
  802855:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802859:	77 0f                	ja     80286a <__umoddi3+0x122>
  80285b:	89 f2                	mov    %esi,%edx
  80285d:	29 f9                	sub    %edi,%ecx
  80285f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802863:	89 14 24             	mov    %edx,(%esp)
  802866:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80286a:	8b 44 24 04          	mov    0x4(%esp),%eax
  80286e:	8b 14 24             	mov    (%esp),%edx
  802871:	83 c4 1c             	add    $0x1c,%esp
  802874:	5b                   	pop    %ebx
  802875:	5e                   	pop    %esi
  802876:	5f                   	pop    %edi
  802877:	5d                   	pop    %ebp
  802878:	c3                   	ret    
  802879:	8d 76 00             	lea    0x0(%esi),%esi
  80287c:	2b 04 24             	sub    (%esp),%eax
  80287f:	19 fa                	sbb    %edi,%edx
  802881:	89 d1                	mov    %edx,%ecx
  802883:	89 c6                	mov    %eax,%esi
  802885:	e9 71 ff ff ff       	jmp    8027fb <__umoddi3+0xb3>
  80288a:	66 90                	xchg   %ax,%ax
  80288c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802890:	72 ea                	jb     80287c <__umoddi3+0x134>
  802892:	89 d9                	mov    %ebx,%ecx
  802894:	e9 62 ff ff ff       	jmp    8027fb <__umoddi3+0xb3>
