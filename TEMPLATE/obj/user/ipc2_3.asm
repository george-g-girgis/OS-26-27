
obj/user/ipc2_3:     file format elf32-i386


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
  800031:	e8 46 05 00 00       	call   80057c <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#define NUM_OF_RECEIVERS 15

extern volatile bool printStats;

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	57                   	push   %edi
  80003c:	56                   	push   %esi
  80003d:	53                   	push   %ebx
  80003e:	81 ec 2c 03 00 00    	sub    $0x32c,%esp
	printStats = 0;
  800044:	c7 05 00 40 80 00 00 	movl   $0x0,0x804000
  80004b:	00 00 00 
	rsttst();
  80004e:	e8 e7 1c 00 00       	call   801d3a <rsttst>
	int ret;

	//Env ID
	int envID = myEnv->env_id;
  800053:	a1 20 40 80 00       	mov    0x804020,%eax
  800058:	8b 00                	mov    (%eax),%eax
  80005a:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	char myID[NAMELEN];
	ltostr(envID, myID);
  80005d:	83 ec 08             	sub    $0x8,%esp
  800060:	8d 45 80             	lea    -0x80(%ebp),%eax
  800063:	50                   	push   %eax
  800064:	ff 75 d4             	pushl  -0x2c(%ebp)
  800067:	e8 88 16 00 00       	call   8016f4 <ltostr>
  80006c:	83 c4 10             	add    $0x10,%esp

	//Create Mailboxes
	cprintf_colored(TEXT_cyan, "%~\n1. Create Mailboxes\n") ;
  80006f:	83 ec 08             	sub    $0x8,%esp
  800072:	68 c0 25 80 00       	push   $0x8025c0
  800077:	6a 03                	push   $0x3
  800079:	e8 75 0a 00 00       	call   800af3 <cprintf_colored>
  80007e:	83 c4 10             	add    $0x10,%esp

	char MBforAck[NAMELEN] = "MBforAck" ;
  800081:	8d 85 40 ff ff ff    	lea    -0xc0(%ebp),%eax
  800087:	bb 7c 27 80 00       	mov    $0x80277c,%ebx
  80008c:	ba 09 00 00 00       	mov    $0x9,%edx
  800091:	89 c7                	mov    %eax,%edi
  800093:	89 de                	mov    %ebx,%esi
  800095:	89 d1                	mov    %edx,%ecx
  800097:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800099:	8d 95 49 ff ff ff    	lea    -0xb7(%ebp),%edx
  80009f:	b9 37 00 00 00       	mov    $0x37,%ecx
  8000a4:	b0 00                	mov    $0x0,%al
  8000a6:	89 d7                	mov    %edx,%edi
  8000a8:	f3 aa                	rep stos %al,%es:(%edi)
	char MB1[NAMELEN] = "MB1" ;
  8000aa:	c7 85 00 ff ff ff 4d 	movl   $0x31424d,-0x100(%ebp)
  8000b1:	42 31 00 
  8000b4:	8d 95 04 ff ff ff    	lea    -0xfc(%ebp),%edx
  8000ba:	b9 0f 00 00 00       	mov    $0xf,%ecx
  8000bf:	b8 00 00 00 00       	mov    $0x0,%eax
  8000c4:	89 d7                	mov    %edx,%edi
  8000c6:	f3 ab                	rep stos %eax,%es:(%edi)
	char MB2[NAMELEN] = "MB2" ;
  8000c8:	c7 85 c0 fe ff ff 4d 	movl   $0x32424d,-0x140(%ebp)
  8000cf:	42 32 00 
  8000d2:	8d 95 c4 fe ff ff    	lea    -0x13c(%ebp),%edx
  8000d8:	b9 0f 00 00 00       	mov    $0xf,%ecx
  8000dd:	b8 00 00 00 00       	mov    $0x0,%eax
  8000e2:	89 d7                	mov    %edx,%edi
  8000e4:	f3 ab                	rep stos %eax,%es:(%edi)

	int handleMBforAck = sys_ipc_create_mailbox(MBforAck);
  8000e6:	83 ec 0c             	sub    $0xc,%esp
  8000e9:	8d 85 40 ff ff ff    	lea    -0xc0(%ebp),%eax
  8000ef:	50                   	push   %eax
  8000f0:	e8 bb 21 00 00       	call   8022b0 <sys_ipc_create_mailbox>
  8000f5:	83 c4 10             	add    $0x10,%esp
  8000f8:	89 45 d0             	mov    %eax,-0x30(%ebp)
	if (handleMBforAck < 0) {panic("%~Failed to create MBforAck\n"); }
  8000fb:	83 7d d0 00          	cmpl   $0x0,-0x30(%ebp)
  8000ff:	79 14                	jns    800115 <_main+0xdd>
  800101:	83 ec 04             	sub    $0x4,%esp
  800104:	68 d8 25 80 00       	push   $0x8025d8
  800109:	6a 20                	push   $0x20
  80010b:	68 f5 25 80 00       	push   $0x8025f5
  800110:	e8 e3 06 00 00       	call   8007f8 <_panic>
	int handleMB1 = sys_ipc_create_mailbox(MB1);
  800115:	83 ec 0c             	sub    $0xc,%esp
  800118:	8d 85 00 ff ff ff    	lea    -0x100(%ebp),%eax
  80011e:	50                   	push   %eax
  80011f:	e8 8c 21 00 00       	call   8022b0 <sys_ipc_create_mailbox>
  800124:	83 c4 10             	add    $0x10,%esp
  800127:	89 45 cc             	mov    %eax,-0x34(%ebp)
	if (handleMB1 < 0) {panic("%~Failed to create MB1\n"); }
  80012a:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  80012e:	79 14                	jns    800144 <_main+0x10c>
  800130:	83 ec 04             	sub    $0x4,%esp
  800133:	68 03 26 80 00       	push   $0x802603
  800138:	6a 22                	push   $0x22
  80013a:	68 f5 25 80 00       	push   $0x8025f5
  80013f:	e8 b4 06 00 00       	call   8007f8 <_panic>
	int handleMB2 = sys_ipc_create_mailbox(MB2);
  800144:	83 ec 0c             	sub    $0xc,%esp
  800147:	8d 85 c0 fe ff ff    	lea    -0x140(%ebp),%eax
  80014d:	50                   	push   %eax
  80014e:	e8 5d 21 00 00       	call   8022b0 <sys_ipc_create_mailbox>
  800153:	83 c4 10             	add    $0x10,%esp
  800156:	89 45 c8             	mov    %eax,-0x38(%ebp)
	if (handleMB2 < 0) {panic("%~Failed to create MB2\n"); }
  800159:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  80015d:	79 14                	jns    800173 <_main+0x13b>
  80015f:	83 ec 04             	sub    $0x4,%esp
  800162:	68 1b 26 80 00       	push   $0x80261b
  800167:	6a 24                	push   $0x24
  800169:	68 f5 25 80 00       	push   $0x8025f5
  80016e:	e8 85 06 00 00       	call   8007f8 <_panic>

	//Load & Run Senders & Receivers
	cprintf_colored(TEXT_cyan, "%~\n2. Load & Run Senders & Receivers\n") ;
  800173:	83 ec 08             	sub    $0x8,%esp
  800176:	68 34 26 80 00       	push   $0x802634
  80017b:	6a 03                	push   $0x3
  80017d:	e8 71 09 00 00       	call   800af3 <cprintf_colored>
  800182:	83 c4 10             	add    $0x10,%esp

	int32 envIdSenders[NUM_OF_SENDERS];
	for (int i = 0; i < NUM_OF_SENDERS; ++i)
  800185:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80018c:	eb 79                	jmp    800207 <_main+0x1cf>
	{
		envIdSenders[i] = sys_create_env("ipc2_sender2", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size) ,(myEnv->percentage_of_WS_pages_to_be_removed));
  80018e:	a1 20 40 80 00       	mov    0x804020,%eax
  800193:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  800199:	a1 20 40 80 00       	mov    0x804020,%eax
  80019e:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  8001a4:	a1 20 40 80 00       	mov    0x804020,%eax
  8001a9:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  8001af:	51                   	push   %ecx
  8001b0:	52                   	push   %edx
  8001b1:	50                   	push   %eax
  8001b2:	68 5a 26 80 00       	push   $0x80265a
  8001b7:	e8 68 1a 00 00       	call   801c24 <sys_create_env>
  8001bc:	83 c4 10             	add    $0x10,%esp
  8001bf:	89 c2                	mov    %eax,%edx
  8001c1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001c4:	89 94 85 ac fe ff ff 	mov    %edx,-0x154(%ebp,%eax,4)
		if (envIdSenders[i] == E_ENV_CREATION_ERROR)
  8001cb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001ce:	8b 84 85 ac fe ff ff 	mov    -0x154(%ebp,%eax,4),%eax
  8001d5:	83 f8 ee             	cmp    $0xffffffee,%eax
  8001d8:	75 14                	jne    8001ee <_main+0x1b6>
			panic("NO AVAILABLE ENVs...");
  8001da:	83 ec 04             	sub    $0x4,%esp
  8001dd:	68 67 26 80 00       	push   $0x802667
  8001e2:	6a 2e                	push   $0x2e
  8001e4:	68 f5 25 80 00       	push   $0x8025f5
  8001e9:	e8 0a 06 00 00       	call   8007f8 <_panic>
		sys_run_env(envIdSenders[i]);
  8001ee:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001f1:	8b 84 85 ac fe ff ff 	mov    -0x154(%ebp,%eax,4),%eax
  8001f8:	83 ec 0c             	sub    $0xc,%esp
  8001fb:	50                   	push   %eax
  8001fc:	e8 41 1a 00 00       	call   801c42 <sys_run_env>
  800201:	83 c4 10             	add    $0x10,%esp

	//Load & Run Senders & Receivers
	cprintf_colored(TEXT_cyan, "%~\n2. Load & Run Senders & Receivers\n") ;

	int32 envIdSenders[NUM_OF_SENDERS];
	for (int i = 0; i < NUM_OF_SENDERS; ++i)
  800204:	ff 45 e4             	incl   -0x1c(%ebp)
  800207:	83 7d e4 04          	cmpl   $0x4,-0x1c(%ebp)
  80020b:	7e 81                	jle    80018e <_main+0x156>
		if (envIdSenders[i] == E_ENV_CREATION_ERROR)
			panic("NO AVAILABLE ENVs...");
		sys_run_env(envIdSenders[i]);
	}
	int32 envIdReceivers[NUM_OF_RECEIVERS];
	for (int i = 0; i < NUM_OF_RECEIVERS; ++i)
  80020d:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800214:	eb 79                	jmp    80028f <_main+0x257>
	{
		envIdReceivers[i] = sys_create_env("ipc2_receiver2", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size) ,(myEnv->percentage_of_WS_pages_to_be_removed));
  800216:	a1 20 40 80 00       	mov    0x804020,%eax
  80021b:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  800221:	a1 20 40 80 00       	mov    0x804020,%eax
  800226:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  80022c:	a1 20 40 80 00       	mov    0x804020,%eax
  800231:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  800237:	51                   	push   %ecx
  800238:	52                   	push   %edx
  800239:	50                   	push   %eax
  80023a:	68 7c 26 80 00       	push   $0x80267c
  80023f:	e8 e0 19 00 00       	call   801c24 <sys_create_env>
  800244:	83 c4 10             	add    $0x10,%esp
  800247:	89 c2                	mov    %eax,%edx
  800249:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80024c:	89 94 85 70 fe ff ff 	mov    %edx,-0x190(%ebp,%eax,4)
		if (envIdReceivers[i] == E_ENV_CREATION_ERROR)
  800253:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800256:	8b 84 85 70 fe ff ff 	mov    -0x190(%ebp,%eax,4),%eax
  80025d:	83 f8 ee             	cmp    $0xffffffee,%eax
  800260:	75 14                	jne    800276 <_main+0x23e>
			panic("NO AVAILABLE ENVs...");
  800262:	83 ec 04             	sub    $0x4,%esp
  800265:	68 67 26 80 00       	push   $0x802667
  80026a:	6a 36                	push   $0x36
  80026c:	68 f5 25 80 00       	push   $0x8025f5
  800271:	e8 82 05 00 00       	call   8007f8 <_panic>
		sys_run_env(envIdReceivers[i]);
  800276:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800279:	8b 84 85 70 fe ff ff 	mov    -0x190(%ebp,%eax,4),%eax
  800280:	83 ec 0c             	sub    $0xc,%esp
  800283:	50                   	push   %eax
  800284:	e8 b9 19 00 00       	call   801c42 <sys_run_env>
  800289:	83 c4 10             	add    $0x10,%esp
		if (envIdSenders[i] == E_ENV_CREATION_ERROR)
			panic("NO AVAILABLE ENVs...");
		sys_run_env(envIdSenders[i]);
	}
	int32 envIdReceivers[NUM_OF_RECEIVERS];
	for (int i = 0; i < NUM_OF_RECEIVERS; ++i)
  80028c:	ff 45 e0             	incl   -0x20(%ebp)
  80028f:	83 7d e0 0e          	cmpl   $0xe,-0x20(%ebp)
  800293:	7e 81                	jle    800216 <_main+0x1de>
			panic("NO AVAILABLE ENVs...");
		sys_run_env(envIdReceivers[i]);
	}

	//Wait until ALL senders & receivers connected to the mailboxes
	while (gettst() != NUM_OF_SENDERS + NUM_OF_RECEIVERS);
  800295:	90                   	nop
  800296:	e8 19 1b 00 00       	call   801db4 <gettst>
  80029b:	83 f8 14             	cmp    $0x14,%eax
  80029e:	75 f6                	jne    800296 <_main+0x25e>

	//Acknowledge the Senders to continue their work
	cprintf_colored(TEXT_cyan, "%~\n3. Acknowledge the Senders to continue their work\n") ;
  8002a0:	83 ec 08             	sub    $0x8,%esp
  8002a3:	68 8c 26 80 00       	push   $0x80268c
  8002a8:	6a 03                	push   $0x3
  8002aa:	e8 44 08 00 00       	call   800af3 <cprintf_colored>
  8002af:	83 c4 10             	add    $0x10,%esp
	char ackCmd[NAMELEN] = "__StopOtherProcesses__";
  8002b2:	8d 85 30 fe ff ff    	lea    -0x1d0(%ebp),%eax
  8002b8:	bb bc 27 80 00       	mov    $0x8027bc,%ebx
  8002bd:	ba 17 00 00 00       	mov    $0x17,%edx
  8002c2:	89 c7                	mov    %eax,%edi
  8002c4:	89 de                	mov    %ebx,%esi
  8002c6:	89 d1                	mov    %edx,%ecx
  8002c8:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8002ca:	8d 95 47 fe ff ff    	lea    -0x1b9(%ebp),%edx
  8002d0:	b9 29 00 00 00       	mov    $0x29,%ecx
  8002d5:	b0 00                	mov    $0x0,%al
  8002d7:	89 d7                	mov    %edx,%edi
  8002d9:	f3 aa                	rep stos %al,%es:(%edi)
	sys_utilities(ackCmd, 0);
  8002db:	83 ec 08             	sub    $0x8,%esp
  8002de:	6a 00                	push   $0x0
  8002e0:	8d 85 30 fe ff ff    	lea    -0x1d0(%ebp),%eax
  8002e6:	50                   	push   %eax
  8002e7:	e8 a6 1b 00 00       	call   801e92 <sys_utilities>
  8002ec:	83 c4 10             	add    $0x10,%esp
//	{
//		ipc_broadcast(handleMBforAck, &msg);
//	}

	//Wait until ALL senders broadcast their messages
	while (gettst() != 2*NUM_OF_SENDERS + NUM_OF_RECEIVERS);
  8002ef:	90                   	nop
  8002f0:	e8 bf 1a 00 00       	call   801db4 <gettst>
  8002f5:	83 f8 19             	cmp    $0x19,%eax
  8002f8:	75 f6                	jne    8002f0 <_main+0x2b8>

	//Check the local mailbox of all receivers
	cprintf_colored(TEXT_cyan, "%~\n4. Check the local mailbox of all receivers\n") ;
  8002fa:	83 ec 08             	sub    $0x8,%esp
  8002fd:	68 c4 26 80 00       	push   $0x8026c4
  800302:	6a 03                	push   $0x3
  800304:	e8 ea 07 00 00       	call   800af3 <cprintf_colored>
  800309:	83 c4 10             	add    $0x10,%esp
	{
		char cmd1[NAMELEN*2]  ;
		char finalCmd[NAMELEN*2]  ;
		char separator[2] = "@";
  80030c:	66 c7 85 2e fe ff ff 	movw   $0x40,-0x1d2(%ebp)
  800313:	40 00 
		char checkMBCmd[NAMELEN] = "__CheckLocalMBMsgs@";
  800315:	8d 85 d4 fc ff ff    	lea    -0x32c(%ebp),%eax
  80031b:	bb fc 27 80 00       	mov    $0x8027fc,%ebx
  800320:	ba 05 00 00 00       	mov    $0x5,%edx
  800325:	89 c7                	mov    %eax,%edi
  800327:	89 de                	mov    %ebx,%esi
  800329:	89 d1                	mov    %edx,%ecx
  80032b:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  80032d:	8d 95 e8 fc ff ff    	lea    -0x318(%ebp),%edx
  800333:	b9 0b 00 00 00       	mov    $0xb,%ecx
  800338:	b8 00 00 00 00       	mov    $0x0,%eax
  80033d:	89 d7                	mov    %edx,%edi
  80033f:	f3 ab                	rep stos %eax,%es:(%edi)
		char token[20] ;
		ltostr(NUM_OF_SENDERS, token);strcconcat(checkMBCmd, token, cmd1);strcconcat(cmd1, separator, cmd1);
  800341:	83 ec 08             	sub    $0x8,%esp
  800344:	8d 85 1a fe ff ff    	lea    -0x1e6(%ebp),%eax
  80034a:	50                   	push   %eax
  80034b:	6a 05                	push   $0x5
  80034d:	e8 a2 13 00 00       	call   8016f4 <ltostr>
  800352:	83 c4 10             	add    $0x10,%esp
  800355:	83 ec 04             	sub    $0x4,%esp
  800358:	8d 85 14 fd ff ff    	lea    -0x2ec(%ebp),%eax
  80035e:	50                   	push   %eax
  80035f:	8d 85 1a fe ff ff    	lea    -0x1e6(%ebp),%eax
  800365:	50                   	push   %eax
  800366:	8d 85 d4 fc ff ff    	lea    -0x32c(%ebp),%eax
  80036c:	50                   	push   %eax
  80036d:	e8 5b 14 00 00       	call   8017cd <strcconcat>
  800372:	83 c4 10             	add    $0x10,%esp
  800375:	83 ec 04             	sub    $0x4,%esp
  800378:	8d 85 14 fd ff ff    	lea    -0x2ec(%ebp),%eax
  80037e:	50                   	push   %eax
  80037f:	8d 85 2e fe ff ff    	lea    -0x1d2(%ebp),%eax
  800385:	50                   	push   %eax
  800386:	8d 85 14 fd ff ff    	lea    -0x2ec(%ebp),%eax
  80038c:	50                   	push   %eax
  80038d:	e8 3b 14 00 00       	call   8017cd <strcconcat>
  800392:	83 c4 10             	add    $0x10,%esp
		int expectedCopyPerMsg = 2;
  800395:	c7 45 c4 02 00 00 00 	movl   $0x2,-0x3c(%ebp)
		ltostr(expectedCopyPerMsg, token);strcconcat(cmd1, token, cmd1);strcconcat(cmd1, separator, cmd1);
  80039c:	83 ec 08             	sub    $0x8,%esp
  80039f:	8d 85 1a fe ff ff    	lea    -0x1e6(%ebp),%eax
  8003a5:	50                   	push   %eax
  8003a6:	ff 75 c4             	pushl  -0x3c(%ebp)
  8003a9:	e8 46 13 00 00       	call   8016f4 <ltostr>
  8003ae:	83 c4 10             	add    $0x10,%esp
  8003b1:	83 ec 04             	sub    $0x4,%esp
  8003b4:	8d 85 14 fd ff ff    	lea    -0x2ec(%ebp),%eax
  8003ba:	50                   	push   %eax
  8003bb:	8d 85 1a fe ff ff    	lea    -0x1e6(%ebp),%eax
  8003c1:	50                   	push   %eax
  8003c2:	8d 85 14 fd ff ff    	lea    -0x2ec(%ebp),%eax
  8003c8:	50                   	push   %eax
  8003c9:	e8 ff 13 00 00       	call   8017cd <strcconcat>
  8003ce:	83 c4 10             	add    $0x10,%esp
  8003d1:	83 ec 04             	sub    $0x4,%esp
  8003d4:	8d 85 14 fd ff ff    	lea    -0x2ec(%ebp),%eax
  8003da:	50                   	push   %eax
  8003db:	8d 85 2e fe ff ff    	lea    -0x1d2(%ebp),%eax
  8003e1:	50                   	push   %eax
  8003e2:	8d 85 14 fd ff ff    	lea    -0x2ec(%ebp),%eax
  8003e8:	50                   	push   %eax
  8003e9:	e8 df 13 00 00       	call   8017cd <strcconcat>
  8003ee:	83 c4 10             	add    $0x10,%esp
		int expectedMsgType = MSG_DATA;
  8003f1:	c7 45 c0 01 00 00 00 	movl   $0x1,-0x40(%ebp)
		ltostr(expectedMsgType, token);strcconcat(cmd1, token, cmd1);strcconcat(cmd1, separator, cmd1);
  8003f8:	83 ec 08             	sub    $0x8,%esp
  8003fb:	8d 85 1a fe ff ff    	lea    -0x1e6(%ebp),%eax
  800401:	50                   	push   %eax
  800402:	ff 75 c0             	pushl  -0x40(%ebp)
  800405:	e8 ea 12 00 00       	call   8016f4 <ltostr>
  80040a:	83 c4 10             	add    $0x10,%esp
  80040d:	83 ec 04             	sub    $0x4,%esp
  800410:	8d 85 14 fd ff ff    	lea    -0x2ec(%ebp),%eax
  800416:	50                   	push   %eax
  800417:	8d 85 1a fe ff ff    	lea    -0x1e6(%ebp),%eax
  80041d:	50                   	push   %eax
  80041e:	8d 85 14 fd ff ff    	lea    -0x2ec(%ebp),%eax
  800424:	50                   	push   %eax
  800425:	e8 a3 13 00 00       	call   8017cd <strcconcat>
  80042a:	83 c4 10             	add    $0x10,%esp
  80042d:	83 ec 04             	sub    $0x4,%esp
  800430:	8d 85 14 fd ff ff    	lea    -0x2ec(%ebp),%eax
  800436:	50                   	push   %eax
  800437:	8d 85 2e fe ff ff    	lea    -0x1d2(%ebp),%eax
  80043d:	50                   	push   %eax
  80043e:	8d 85 14 fd ff ff    	lea    -0x2ec(%ebp),%eax
  800444:	50                   	push   %eax
  800445:	e8 83 13 00 00       	call   8017cd <strcconcat>
  80044a:	83 c4 10             	add    $0x10,%esp
		//Concatenate expected messages (IDs of all senders)
		for (int i = 0; i < NUM_OF_SENDERS; ++i)
  80044d:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
  800454:	eb 60                	jmp    8004b6 <_main+0x47e>
		{
			ltostr(envIdSenders[i], token);
  800456:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800459:	8b 84 85 ac fe ff ff 	mov    -0x154(%ebp,%eax,4),%eax
  800460:	83 ec 08             	sub    $0x8,%esp
  800463:	8d 95 1a fe ff ff    	lea    -0x1e6(%ebp),%edx
  800469:	52                   	push   %edx
  80046a:	50                   	push   %eax
  80046b:	e8 84 12 00 00       	call   8016f4 <ltostr>
  800470:	83 c4 10             	add    $0x10,%esp
			strcconcat(cmd1, token, cmd1);
  800473:	83 ec 04             	sub    $0x4,%esp
  800476:	8d 85 14 fd ff ff    	lea    -0x2ec(%ebp),%eax
  80047c:	50                   	push   %eax
  80047d:	8d 85 1a fe ff ff    	lea    -0x1e6(%ebp),%eax
  800483:	50                   	push   %eax
  800484:	8d 85 14 fd ff ff    	lea    -0x2ec(%ebp),%eax
  80048a:	50                   	push   %eax
  80048b:	e8 3d 13 00 00       	call   8017cd <strcconcat>
  800490:	83 c4 10             	add    $0x10,%esp
			strcconcat(cmd1, separator, cmd1);
  800493:	83 ec 04             	sub    $0x4,%esp
  800496:	8d 85 14 fd ff ff    	lea    -0x2ec(%ebp),%eax
  80049c:	50                   	push   %eax
  80049d:	8d 85 2e fe ff ff    	lea    -0x1d2(%ebp),%eax
  8004a3:	50                   	push   %eax
  8004a4:	8d 85 14 fd ff ff    	lea    -0x2ec(%ebp),%eax
  8004aa:	50                   	push   %eax
  8004ab:	e8 1d 13 00 00       	call   8017cd <strcconcat>
  8004b0:	83 c4 10             	add    $0x10,%esp
		int expectedCopyPerMsg = 2;
		ltostr(expectedCopyPerMsg, token);strcconcat(cmd1, token, cmd1);strcconcat(cmd1, separator, cmd1);
		int expectedMsgType = MSG_DATA;
		ltostr(expectedMsgType, token);strcconcat(cmd1, token, cmd1);strcconcat(cmd1, separator, cmd1);
		//Concatenate expected messages (IDs of all senders)
		for (int i = 0; i < NUM_OF_SENDERS; ++i)
  8004b3:	ff 45 dc             	incl   -0x24(%ebp)
  8004b6:	83 7d dc 04          	cmpl   $0x4,-0x24(%ebp)
  8004ba:	7e 9a                	jle    800456 <_main+0x41e>
			ltostr(envIdSenders[i], token);
			strcconcat(cmd1, token, cmd1);
			strcconcat(cmd1, separator, cmd1);
		}
		//Check local mailbox of each receiver
		for (int i = 0; i < NUM_OF_RECEIVERS; ++i)
  8004bc:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  8004c3:	e9 8a 00 00 00       	jmp    800552 <_main+0x51a>
		{
			bool found = 0;
  8004c8:	c7 85 14 fe ff ff 00 	movl   $0x0,-0x1ec(%ebp)
  8004cf:	00 00 00 
			ltostr(envIdReceivers[i], token);
  8004d2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8004d5:	8b 84 85 70 fe ff ff 	mov    -0x190(%ebp,%eax,4),%eax
  8004dc:	83 ec 08             	sub    $0x8,%esp
  8004df:	8d 95 1a fe ff ff    	lea    -0x1e6(%ebp),%edx
  8004e5:	52                   	push   %edx
  8004e6:	50                   	push   %eax
  8004e7:	e8 08 12 00 00       	call   8016f4 <ltostr>
  8004ec:	83 c4 10             	add    $0x10,%esp
			strcconcat(cmd1, token, finalCmd);
  8004ef:	83 ec 04             	sub    $0x4,%esp
  8004f2:	8d 85 94 fd ff ff    	lea    -0x26c(%ebp),%eax
  8004f8:	50                   	push   %eax
  8004f9:	8d 85 1a fe ff ff    	lea    -0x1e6(%ebp),%eax
  8004ff:	50                   	push   %eax
  800500:	8d 85 14 fd ff ff    	lea    -0x2ec(%ebp),%eax
  800506:	50                   	push   %eax
  800507:	e8 c1 12 00 00       	call   8017cd <strcconcat>
  80050c:	83 c4 10             	add    $0x10,%esp
			//cprintf("finalCmd is: %s\n", finalCmd);
			sys_utilities(finalCmd, (uint32)&found);
  80050f:	8d 85 14 fe ff ff    	lea    -0x1ec(%ebp),%eax
  800515:	83 ec 08             	sub    $0x8,%esp
  800518:	50                   	push   %eax
  800519:	8d 85 94 fd ff ff    	lea    -0x26c(%ebp),%eax
  80051f:	50                   	push   %eax
  800520:	e8 6d 19 00 00       	call   801e92 <sys_utilities>
  800525:	83 c4 10             	add    $0x10,%esp
			if (found != 1) panic("Broadcast failed! receiver %d doesn't get all messages", envIdReceivers[i]);
  800528:	8b 85 14 fe ff ff    	mov    -0x1ec(%ebp),%eax
  80052e:	83 f8 01             	cmp    $0x1,%eax
  800531:	74 1c                	je     80054f <_main+0x517>
  800533:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800536:	8b 84 85 70 fe ff ff 	mov    -0x190(%ebp,%eax,4),%eax
  80053d:	50                   	push   %eax
  80053e:	68 f4 26 80 00       	push   $0x8026f4
  800543:	6a 69                	push   $0x69
  800545:	68 f5 25 80 00       	push   $0x8025f5
  80054a:	e8 a9 02 00 00       	call   8007f8 <_panic>
			ltostr(envIdSenders[i], token);
			strcconcat(cmd1, token, cmd1);
			strcconcat(cmd1, separator, cmd1);
		}
		//Check local mailbox of each receiver
		for (int i = 0; i < NUM_OF_RECEIVERS; ++i)
  80054f:	ff 45 d8             	incl   -0x28(%ebp)
  800552:	83 7d d8 0e          	cmpl   $0xe,-0x28(%ebp)
  800556:	0f 8e 6c ff ff ff    	jle    8004c8 <_main+0x490>
			if (found != 1) panic("Broadcast failed! receiver %d doesn't get all messages", envIdReceivers[i]);
		}
	}

	//Acknowledge all receivers to finish
	rsttst();
  80055c:	e8 d9 17 00 00       	call   801d3a <rsttst>

	cprintf_colored(TEXT_light_green, "Congratulations!! IPC#2 test M-N broadcast messages completed successfully!!\n\n\n");
  800561:	83 ec 08             	sub    $0x8,%esp
  800564:	68 2c 27 80 00       	push   $0x80272c
  800569:	6a 0a                	push   $0xa
  80056b:	e8 83 05 00 00       	call   800af3 <cprintf_colored>
  800570:	83 c4 10             	add    $0x10,%esp

}
  800573:	90                   	nop
  800574:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800577:	5b                   	pop    %ebx
  800578:	5e                   	pop    %esi
  800579:	5f                   	pop    %edi
  80057a:	5d                   	pop    %ebp
  80057b:	c3                   	ret    

0080057c <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80057c:	55                   	push   %ebp
  80057d:	89 e5                	mov    %esp,%ebp
  80057f:	57                   	push   %edi
  800580:	56                   	push   %esi
  800581:	53                   	push   %ebx
  800582:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800588:	e8 05 17 00 00       	call   801c92 <sys_getenvindex>
  80058d:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800590:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800593:	89 d0                	mov    %edx,%eax
  800595:	c1 e0 03             	shl    $0x3,%eax
  800598:	01 d0                	add    %edx,%eax
  80059a:	c1 e0 05             	shl    $0x5,%eax
  80059d:	01 d0                	add    %edx,%eax
  80059f:	c1 e0 04             	shl    $0x4,%eax
  8005a2:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8005a7:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8005ac:	a1 20 40 80 00       	mov    0x804020,%eax
  8005b1:	8a 40 10             	mov    0x10(%eax),%al
  8005b4:	84 c0                	test   %al,%al
  8005b6:	74 0d                	je     8005c5 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8005b8:	a1 20 40 80 00       	mov    0x804020,%eax
  8005bd:	83 c0 10             	add    $0x10,%eax
  8005c0:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8005c5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8005c9:	7e 0a                	jle    8005d5 <libmain+0x59>
		binaryname = argv[0];
  8005cb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005ce:	8b 00                	mov    (%eax),%eax
  8005d0:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  8005d5:	83 ec 08             	sub    $0x8,%esp
  8005d8:	ff 75 0c             	pushl  0xc(%ebp)
  8005db:	ff 75 08             	pushl  0x8(%ebp)
  8005de:	e8 55 fa ff ff       	call   800038 <_main>
  8005e3:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8005e6:	a1 00 40 80 00       	mov    0x804000,%eax
  8005eb:	85 c0                	test   %eax,%eax
  8005ed:	0f 84 d3 01 00 00    	je     8007c6 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8005f3:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8005f9:	bb b7 29 80 00       	mov    $0x8029b7,%ebx
  8005fe:	ba 0e 00 00 00       	mov    $0xe,%edx
  800603:	89 c7                	mov    %eax,%edi
  800605:	89 de                	mov    %ebx,%esi
  800607:	89 d1                	mov    %edx,%ecx
  800609:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80060b:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800611:	b9 56 00 00 00       	mov    $0x56,%ecx
  800616:	b0 00                	mov    $0x0,%al
  800618:	89 d7                	mov    %edx,%edi
  80061a:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80061c:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800623:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800626:	83 ec 08             	sub    $0x8,%esp
  800629:	50                   	push   %eax
  80062a:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800630:	50                   	push   %eax
  800631:	e8 5c 18 00 00       	call   801e92 <sys_utilities>
  800636:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800639:	e8 dc 13 00 00       	call   801a1a <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80063e:	83 ec 0c             	sub    $0xc,%esp
  800641:	68 54 28 80 00       	push   $0x802854
  800646:	e8 7b 04 00 00       	call   800ac6 <cprintf>
  80064b:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80064e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800651:	85 c0                	test   %eax,%eax
  800653:	74 58                	je     8006ad <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800655:	e8 56 18 00 00       	call   801eb0 <sys_get_optimal_num_faults>
  80065a:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80065d:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800663:	bb 1b 2a 80 00       	mov    $0x802a1b,%ebx
  800668:	ba 11 00 00 00       	mov    $0x11,%edx
  80066d:	89 c7                	mov    %eax,%edi
  80066f:	89 de                	mov    %ebx,%esi
  800671:	89 d1                	mov    %edx,%ecx
  800673:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800675:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800678:	b9 53 00 00 00       	mov    $0x53,%ecx
  80067d:	b0 00                	mov    $0x0,%al
  80067f:	89 d7                	mov    %edx,%edi
  800681:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800683:	83 ec 08             	sub    $0x8,%esp
  800686:	ff 75 dc             	pushl  -0x24(%ebp)
  800689:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80068f:	50                   	push   %eax
  800690:	e8 fd 17 00 00       	call   801e92 <sys_utilities>
  800695:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800698:	83 ec 08             	sub    $0x8,%esp
  80069b:	ff 75 dc             	pushl  -0x24(%ebp)
  80069e:	68 7c 28 80 00       	push   $0x80287c
  8006a3:	e8 1e 04 00 00       	call   800ac6 <cprintf>
  8006a8:	83 c4 10             	add    $0x10,%esp
  8006ab:	eb 59                	jmp    800706 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8006ad:	a1 20 40 80 00       	mov    0x804020,%eax
  8006b2:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8006b8:	a1 20 40 80 00       	mov    0x804020,%eax
  8006bd:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8006c3:	83 ec 04             	sub    $0x4,%esp
  8006c6:	52                   	push   %edx
  8006c7:	50                   	push   %eax
  8006c8:	68 a0 28 80 00       	push   $0x8028a0
  8006cd:	e8 f4 03 00 00       	call   800ac6 <cprintf>
  8006d2:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8006d5:	a1 20 40 80 00       	mov    0x804020,%eax
  8006da:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8006e0:	a1 20 40 80 00       	mov    0x804020,%eax
  8006e5:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8006eb:	a1 20 40 80 00       	mov    0x804020,%eax
  8006f0:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8006f6:	51                   	push   %ecx
  8006f7:	52                   	push   %edx
  8006f8:	50                   	push   %eax
  8006f9:	68 cc 28 80 00       	push   $0x8028cc
  8006fe:	e8 c3 03 00 00       	call   800ac6 <cprintf>
  800703:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800706:	a1 20 40 80 00       	mov    0x804020,%eax
  80070b:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800711:	83 ec 08             	sub    $0x8,%esp
  800714:	50                   	push   %eax
  800715:	68 29 29 80 00       	push   $0x802929
  80071a:	e8 a7 03 00 00       	call   800ac6 <cprintf>
  80071f:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800722:	83 ec 0c             	sub    $0xc,%esp
  800725:	68 42 29 80 00       	push   $0x802942
  80072a:	e8 97 03 00 00       	call   800ac6 <cprintf>
  80072f:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800732:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800739:	eb 28                	jmp    800763 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80073b:	a1 20 40 80 00       	mov    0x804020,%eax
  800740:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800743:	81 c2 74 04 00 00    	add    $0x474,%edx
  800749:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80074c:	83 ec 04             	sub    $0x4,%esp
  80074f:	50                   	push   %eax
  800750:	ff 75 e4             	pushl  -0x1c(%ebp)
  800753:	68 5e 29 80 00       	push   $0x80295e
  800758:	e8 69 03 00 00       	call   800ac6 <cprintf>
  80075d:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800760:	ff 45 e4             	incl   -0x1c(%ebp)
  800763:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800767:	7e d2                	jle    80073b <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800769:	83 ec 0c             	sub    $0xc,%esp
  80076c:	68 6d 29 80 00       	push   $0x80296d
  800771:	e8 50 03 00 00       	call   800ac6 <cprintf>
  800776:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800779:	a1 20 40 80 00       	mov    0x804020,%eax
  80077e:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800784:	83 ec 08             	sub    $0x8,%esp
  800787:	50                   	push   %eax
  800788:	68 74 29 80 00       	push   $0x802974
  80078d:	e8 34 03 00 00       	call   800ac6 <cprintf>
  800792:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800795:	a1 20 40 80 00       	mov    0x804020,%eax
  80079a:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8007a0:	83 ec 08             	sub    $0x8,%esp
  8007a3:	50                   	push   %eax
  8007a4:	68 94 29 80 00       	push   $0x802994
  8007a9:	e8 18 03 00 00       	call   800ac6 <cprintf>
  8007ae:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8007b1:	83 ec 0c             	sub    $0xc,%esp
  8007b4:	68 54 28 80 00       	push   $0x802854
  8007b9:	e8 08 03 00 00       	call   800ac6 <cprintf>
  8007be:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8007c1:	e8 6e 12 00 00       	call   801a34 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8007c6:	e8 1f 00 00 00       	call   8007ea <exit>
}
  8007cb:	90                   	nop
  8007cc:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8007cf:	5b                   	pop    %ebx
  8007d0:	5e                   	pop    %esi
  8007d1:	5f                   	pop    %edi
  8007d2:	5d                   	pop    %ebp
  8007d3:	c3                   	ret    

008007d4 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8007d4:	55                   	push   %ebp
  8007d5:	89 e5                	mov    %esp,%ebp
  8007d7:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8007da:	83 ec 0c             	sub    $0xc,%esp
  8007dd:	6a 00                	push   $0x0
  8007df:	e8 7a 14 00 00       	call   801c5e <sys_destroy_env>
  8007e4:	83 c4 10             	add    $0x10,%esp
}
  8007e7:	90                   	nop
  8007e8:	c9                   	leave  
  8007e9:	c3                   	ret    

008007ea <exit>:

void
exit(void)
{
  8007ea:	55                   	push   %ebp
  8007eb:	89 e5                	mov    %esp,%ebp
  8007ed:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8007f0:	e8 cf 14 00 00       	call   801cc4 <sys_exit_env>
}
  8007f5:	90                   	nop
  8007f6:	c9                   	leave  
  8007f7:	c3                   	ret    

008007f8 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8007f8:	55                   	push   %ebp
  8007f9:	89 e5                	mov    %esp,%ebp
  8007fb:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8007fe:	8d 45 10             	lea    0x10(%ebp),%eax
  800801:	83 c0 04             	add    $0x4,%eax
  800804:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800807:	a1 28 41 80 00       	mov    0x804128,%eax
  80080c:	85 c0                	test   %eax,%eax
  80080e:	74 16                	je     800826 <_panic+0x2e>
		cprintf("%s: ", argv0);
  800810:	a1 28 41 80 00       	mov    0x804128,%eax
  800815:	83 ec 08             	sub    $0x8,%esp
  800818:	50                   	push   %eax
  800819:	68 80 2a 80 00       	push   $0x802a80
  80081e:	e8 a3 02 00 00       	call   800ac6 <cprintf>
  800823:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800826:	a1 04 40 80 00       	mov    0x804004,%eax
  80082b:	83 ec 0c             	sub    $0xc,%esp
  80082e:	ff 75 0c             	pushl  0xc(%ebp)
  800831:	ff 75 08             	pushl  0x8(%ebp)
  800834:	50                   	push   %eax
  800835:	68 88 2a 80 00       	push   $0x802a88
  80083a:	6a 74                	push   $0x74
  80083c:	e8 b2 02 00 00       	call   800af3 <cprintf_colored>
  800841:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800844:	8b 45 10             	mov    0x10(%ebp),%eax
  800847:	83 ec 08             	sub    $0x8,%esp
  80084a:	ff 75 f4             	pushl  -0xc(%ebp)
  80084d:	50                   	push   %eax
  80084e:	e8 04 02 00 00       	call   800a57 <vcprintf>
  800853:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800856:	83 ec 08             	sub    $0x8,%esp
  800859:	6a 00                	push   $0x0
  80085b:	68 b0 2a 80 00       	push   $0x802ab0
  800860:	e8 f2 01 00 00       	call   800a57 <vcprintf>
  800865:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800868:	e8 7d ff ff ff       	call   8007ea <exit>

	// should not return here
	while (1) ;
  80086d:	eb fe                	jmp    80086d <_panic+0x75>

0080086f <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80086f:	55                   	push   %ebp
  800870:	89 e5                	mov    %esp,%ebp
  800872:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800875:	a1 20 40 80 00       	mov    0x804020,%eax
  80087a:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800880:	8b 45 0c             	mov    0xc(%ebp),%eax
  800883:	39 c2                	cmp    %eax,%edx
  800885:	74 14                	je     80089b <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800887:	83 ec 04             	sub    $0x4,%esp
  80088a:	68 b4 2a 80 00       	push   $0x802ab4
  80088f:	6a 26                	push   $0x26
  800891:	68 00 2b 80 00       	push   $0x802b00
  800896:	e8 5d ff ff ff       	call   8007f8 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  80089b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8008a2:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8008a9:	e9 c5 00 00 00       	jmp    800973 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8008ae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008b1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8008b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8008bb:	01 d0                	add    %edx,%eax
  8008bd:	8b 00                	mov    (%eax),%eax
  8008bf:	85 c0                	test   %eax,%eax
  8008c1:	75 08                	jne    8008cb <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8008c3:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8008c6:	e9 a5 00 00 00       	jmp    800970 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8008cb:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8008d2:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8008d9:	eb 69                	jmp    800944 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8008db:	a1 20 40 80 00       	mov    0x804020,%eax
  8008e0:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8008e6:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8008e9:	89 d0                	mov    %edx,%eax
  8008eb:	01 c0                	add    %eax,%eax
  8008ed:	01 d0                	add    %edx,%eax
  8008ef:	c1 e0 03             	shl    $0x3,%eax
  8008f2:	01 c8                	add    %ecx,%eax
  8008f4:	8a 40 04             	mov    0x4(%eax),%al
  8008f7:	84 c0                	test   %al,%al
  8008f9:	75 46                	jne    800941 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8008fb:	a1 20 40 80 00       	mov    0x804020,%eax
  800900:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800906:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800909:	89 d0                	mov    %edx,%eax
  80090b:	01 c0                	add    %eax,%eax
  80090d:	01 d0                	add    %edx,%eax
  80090f:	c1 e0 03             	shl    $0x3,%eax
  800912:	01 c8                	add    %ecx,%eax
  800914:	8b 00                	mov    (%eax),%eax
  800916:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800919:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80091c:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800921:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800923:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800926:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80092d:	8b 45 08             	mov    0x8(%ebp),%eax
  800930:	01 c8                	add    %ecx,%eax
  800932:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800934:	39 c2                	cmp    %eax,%edx
  800936:	75 09                	jne    800941 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800938:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80093f:	eb 15                	jmp    800956 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800941:	ff 45 e8             	incl   -0x18(%ebp)
  800944:	a1 20 40 80 00       	mov    0x804020,%eax
  800949:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80094f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800952:	39 c2                	cmp    %eax,%edx
  800954:	77 85                	ja     8008db <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800956:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80095a:	75 14                	jne    800970 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80095c:	83 ec 04             	sub    $0x4,%esp
  80095f:	68 0c 2b 80 00       	push   $0x802b0c
  800964:	6a 3a                	push   $0x3a
  800966:	68 00 2b 80 00       	push   $0x802b00
  80096b:	e8 88 fe ff ff       	call   8007f8 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800970:	ff 45 f0             	incl   -0x10(%ebp)
  800973:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800976:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800979:	0f 8c 2f ff ff ff    	jl     8008ae <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80097f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800986:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80098d:	eb 26                	jmp    8009b5 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80098f:	a1 20 40 80 00       	mov    0x804020,%eax
  800994:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80099a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80099d:	89 d0                	mov    %edx,%eax
  80099f:	01 c0                	add    %eax,%eax
  8009a1:	01 d0                	add    %edx,%eax
  8009a3:	c1 e0 03             	shl    $0x3,%eax
  8009a6:	01 c8                	add    %ecx,%eax
  8009a8:	8a 40 04             	mov    0x4(%eax),%al
  8009ab:	3c 01                	cmp    $0x1,%al
  8009ad:	75 03                	jne    8009b2 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8009af:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8009b2:	ff 45 e0             	incl   -0x20(%ebp)
  8009b5:	a1 20 40 80 00       	mov    0x804020,%eax
  8009ba:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8009c0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8009c3:	39 c2                	cmp    %eax,%edx
  8009c5:	77 c8                	ja     80098f <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8009c7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8009ca:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8009cd:	74 14                	je     8009e3 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8009cf:	83 ec 04             	sub    $0x4,%esp
  8009d2:	68 60 2b 80 00       	push   $0x802b60
  8009d7:	6a 44                	push   $0x44
  8009d9:	68 00 2b 80 00       	push   $0x802b00
  8009de:	e8 15 fe ff ff       	call   8007f8 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8009e3:	90                   	nop
  8009e4:	c9                   	leave  
  8009e5:	c3                   	ret    

008009e6 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8009e6:	55                   	push   %ebp
  8009e7:	89 e5                	mov    %esp,%ebp
  8009e9:	53                   	push   %ebx
  8009ea:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8009ed:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009f0:	8b 00                	mov    (%eax),%eax
  8009f2:	8d 48 01             	lea    0x1(%eax),%ecx
  8009f5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8009f8:	89 0a                	mov    %ecx,(%edx)
  8009fa:	8b 55 08             	mov    0x8(%ebp),%edx
  8009fd:	88 d1                	mov    %dl,%cl
  8009ff:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a02:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800a06:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a09:	8b 00                	mov    (%eax),%eax
  800a0b:	3d ff 00 00 00       	cmp    $0xff,%eax
  800a10:	75 30                	jne    800a42 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800a12:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800a18:	a0 40 40 80 00       	mov    0x804040,%al
  800a1d:	0f b6 c0             	movzbl %al,%eax
  800a20:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800a23:	8b 09                	mov    (%ecx),%ecx
  800a25:	89 cb                	mov    %ecx,%ebx
  800a27:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800a2a:	83 c1 08             	add    $0x8,%ecx
  800a2d:	52                   	push   %edx
  800a2e:	50                   	push   %eax
  800a2f:	53                   	push   %ebx
  800a30:	51                   	push   %ecx
  800a31:	e8 a0 0f 00 00       	call   8019d6 <sys_cputs>
  800a36:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800a39:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a3c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800a42:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a45:	8b 40 04             	mov    0x4(%eax),%eax
  800a48:	8d 50 01             	lea    0x1(%eax),%edx
  800a4b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a4e:	89 50 04             	mov    %edx,0x4(%eax)
}
  800a51:	90                   	nop
  800a52:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800a55:	c9                   	leave  
  800a56:	c3                   	ret    

00800a57 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800a57:	55                   	push   %ebp
  800a58:	89 e5                	mov    %esp,%ebp
  800a5a:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800a60:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800a67:	00 00 00 
	b.cnt = 0;
  800a6a:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800a71:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800a74:	ff 75 0c             	pushl  0xc(%ebp)
  800a77:	ff 75 08             	pushl  0x8(%ebp)
  800a7a:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800a80:	50                   	push   %eax
  800a81:	68 e6 09 80 00       	push   $0x8009e6
  800a86:	e8 5a 02 00 00       	call   800ce5 <vprintfmt>
  800a8b:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800a8e:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800a94:	a0 40 40 80 00       	mov    0x804040,%al
  800a99:	0f b6 c0             	movzbl %al,%eax
  800a9c:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800aa2:	52                   	push   %edx
  800aa3:	50                   	push   %eax
  800aa4:	51                   	push   %ecx
  800aa5:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800aab:	83 c0 08             	add    $0x8,%eax
  800aae:	50                   	push   %eax
  800aaf:	e8 22 0f 00 00       	call   8019d6 <sys_cputs>
  800ab4:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800ab7:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800abe:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800ac4:	c9                   	leave  
  800ac5:	c3                   	ret    

00800ac6 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800ac6:	55                   	push   %ebp
  800ac7:	89 e5                	mov    %esp,%ebp
  800ac9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800acc:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800ad3:	8d 45 0c             	lea    0xc(%ebp),%eax
  800ad6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800ad9:	8b 45 08             	mov    0x8(%ebp),%eax
  800adc:	83 ec 08             	sub    $0x8,%esp
  800adf:	ff 75 f4             	pushl  -0xc(%ebp)
  800ae2:	50                   	push   %eax
  800ae3:	e8 6f ff ff ff       	call   800a57 <vcprintf>
  800ae8:	83 c4 10             	add    $0x10,%esp
  800aeb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800aee:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800af1:	c9                   	leave  
  800af2:	c3                   	ret    

00800af3 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800af3:	55                   	push   %ebp
  800af4:	89 e5                	mov    %esp,%ebp
  800af6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800af9:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800b00:	8b 45 08             	mov    0x8(%ebp),%eax
  800b03:	c1 e0 08             	shl    $0x8,%eax
  800b06:	a3 2c 41 80 00       	mov    %eax,0x80412c
	va_start(ap, fmt);
  800b0b:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b0e:	83 c0 04             	add    $0x4,%eax
  800b11:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b14:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b17:	83 ec 08             	sub    $0x8,%esp
  800b1a:	ff 75 f4             	pushl  -0xc(%ebp)
  800b1d:	50                   	push   %eax
  800b1e:	e8 34 ff ff ff       	call   800a57 <vcprintf>
  800b23:	83 c4 10             	add    $0x10,%esp
  800b26:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800b29:	c7 05 2c 41 80 00 00 	movl   $0x700,0x80412c
  800b30:	07 00 00 

	return cnt;
  800b33:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b36:	c9                   	leave  
  800b37:	c3                   	ret    

00800b38 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800b38:	55                   	push   %ebp
  800b39:	89 e5                	mov    %esp,%ebp
  800b3b:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800b3e:	e8 d7 0e 00 00       	call   801a1a <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800b43:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b46:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800b49:	8b 45 08             	mov    0x8(%ebp),%eax
  800b4c:	83 ec 08             	sub    $0x8,%esp
  800b4f:	ff 75 f4             	pushl  -0xc(%ebp)
  800b52:	50                   	push   %eax
  800b53:	e8 ff fe ff ff       	call   800a57 <vcprintf>
  800b58:	83 c4 10             	add    $0x10,%esp
  800b5b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800b5e:	e8 d1 0e 00 00       	call   801a34 <sys_unlock_cons>
	return cnt;
  800b63:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b66:	c9                   	leave  
  800b67:	c3                   	ret    

00800b68 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800b68:	55                   	push   %ebp
  800b69:	89 e5                	mov    %esp,%ebp
  800b6b:	53                   	push   %ebx
  800b6c:	83 ec 14             	sub    $0x14,%esp
  800b6f:	8b 45 10             	mov    0x10(%ebp),%eax
  800b72:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b75:	8b 45 14             	mov    0x14(%ebp),%eax
  800b78:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800b7b:	8b 45 18             	mov    0x18(%ebp),%eax
  800b7e:	ba 00 00 00 00       	mov    $0x0,%edx
  800b83:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800b86:	77 55                	ja     800bdd <printnum+0x75>
  800b88:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800b8b:	72 05                	jb     800b92 <printnum+0x2a>
  800b8d:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800b90:	77 4b                	ja     800bdd <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800b92:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800b95:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800b98:	8b 45 18             	mov    0x18(%ebp),%eax
  800b9b:	ba 00 00 00 00       	mov    $0x0,%edx
  800ba0:	52                   	push   %edx
  800ba1:	50                   	push   %eax
  800ba2:	ff 75 f4             	pushl  -0xc(%ebp)
  800ba5:	ff 75 f0             	pushl  -0x10(%ebp)
  800ba8:	e8 ab 17 00 00       	call   802358 <__udivdi3>
  800bad:	83 c4 10             	add    $0x10,%esp
  800bb0:	83 ec 04             	sub    $0x4,%esp
  800bb3:	ff 75 20             	pushl  0x20(%ebp)
  800bb6:	53                   	push   %ebx
  800bb7:	ff 75 18             	pushl  0x18(%ebp)
  800bba:	52                   	push   %edx
  800bbb:	50                   	push   %eax
  800bbc:	ff 75 0c             	pushl  0xc(%ebp)
  800bbf:	ff 75 08             	pushl  0x8(%ebp)
  800bc2:	e8 a1 ff ff ff       	call   800b68 <printnum>
  800bc7:	83 c4 20             	add    $0x20,%esp
  800bca:	eb 1a                	jmp    800be6 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800bcc:	83 ec 08             	sub    $0x8,%esp
  800bcf:	ff 75 0c             	pushl  0xc(%ebp)
  800bd2:	ff 75 20             	pushl  0x20(%ebp)
  800bd5:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd8:	ff d0                	call   *%eax
  800bda:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800bdd:	ff 4d 1c             	decl   0x1c(%ebp)
  800be0:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800be4:	7f e6                	jg     800bcc <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800be6:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800be9:	bb 00 00 00 00       	mov    $0x0,%ebx
  800bee:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800bf1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800bf4:	53                   	push   %ebx
  800bf5:	51                   	push   %ecx
  800bf6:	52                   	push   %edx
  800bf7:	50                   	push   %eax
  800bf8:	e8 6b 18 00 00       	call   802468 <__umoddi3>
  800bfd:	83 c4 10             	add    $0x10,%esp
  800c00:	05 d4 2d 80 00       	add    $0x802dd4,%eax
  800c05:	8a 00                	mov    (%eax),%al
  800c07:	0f be c0             	movsbl %al,%eax
  800c0a:	83 ec 08             	sub    $0x8,%esp
  800c0d:	ff 75 0c             	pushl  0xc(%ebp)
  800c10:	50                   	push   %eax
  800c11:	8b 45 08             	mov    0x8(%ebp),%eax
  800c14:	ff d0                	call   *%eax
  800c16:	83 c4 10             	add    $0x10,%esp
}
  800c19:	90                   	nop
  800c1a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c1d:	c9                   	leave  
  800c1e:	c3                   	ret    

00800c1f <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800c1f:	55                   	push   %ebp
  800c20:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800c22:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800c26:	7e 1c                	jle    800c44 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800c28:	8b 45 08             	mov    0x8(%ebp),%eax
  800c2b:	8b 00                	mov    (%eax),%eax
  800c2d:	8d 50 08             	lea    0x8(%eax),%edx
  800c30:	8b 45 08             	mov    0x8(%ebp),%eax
  800c33:	89 10                	mov    %edx,(%eax)
  800c35:	8b 45 08             	mov    0x8(%ebp),%eax
  800c38:	8b 00                	mov    (%eax),%eax
  800c3a:	83 e8 08             	sub    $0x8,%eax
  800c3d:	8b 50 04             	mov    0x4(%eax),%edx
  800c40:	8b 00                	mov    (%eax),%eax
  800c42:	eb 40                	jmp    800c84 <getuint+0x65>
	else if (lflag)
  800c44:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c48:	74 1e                	je     800c68 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800c4a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c4d:	8b 00                	mov    (%eax),%eax
  800c4f:	8d 50 04             	lea    0x4(%eax),%edx
  800c52:	8b 45 08             	mov    0x8(%ebp),%eax
  800c55:	89 10                	mov    %edx,(%eax)
  800c57:	8b 45 08             	mov    0x8(%ebp),%eax
  800c5a:	8b 00                	mov    (%eax),%eax
  800c5c:	83 e8 04             	sub    $0x4,%eax
  800c5f:	8b 00                	mov    (%eax),%eax
  800c61:	ba 00 00 00 00       	mov    $0x0,%edx
  800c66:	eb 1c                	jmp    800c84 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800c68:	8b 45 08             	mov    0x8(%ebp),%eax
  800c6b:	8b 00                	mov    (%eax),%eax
  800c6d:	8d 50 04             	lea    0x4(%eax),%edx
  800c70:	8b 45 08             	mov    0x8(%ebp),%eax
  800c73:	89 10                	mov    %edx,(%eax)
  800c75:	8b 45 08             	mov    0x8(%ebp),%eax
  800c78:	8b 00                	mov    (%eax),%eax
  800c7a:	83 e8 04             	sub    $0x4,%eax
  800c7d:	8b 00                	mov    (%eax),%eax
  800c7f:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800c84:	5d                   	pop    %ebp
  800c85:	c3                   	ret    

00800c86 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800c86:	55                   	push   %ebp
  800c87:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800c89:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800c8d:	7e 1c                	jle    800cab <getint+0x25>
		return va_arg(*ap, long long);
  800c8f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c92:	8b 00                	mov    (%eax),%eax
  800c94:	8d 50 08             	lea    0x8(%eax),%edx
  800c97:	8b 45 08             	mov    0x8(%ebp),%eax
  800c9a:	89 10                	mov    %edx,(%eax)
  800c9c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c9f:	8b 00                	mov    (%eax),%eax
  800ca1:	83 e8 08             	sub    $0x8,%eax
  800ca4:	8b 50 04             	mov    0x4(%eax),%edx
  800ca7:	8b 00                	mov    (%eax),%eax
  800ca9:	eb 38                	jmp    800ce3 <getint+0x5d>
	else if (lflag)
  800cab:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800caf:	74 1a                	je     800ccb <getint+0x45>
		return va_arg(*ap, long);
  800cb1:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb4:	8b 00                	mov    (%eax),%eax
  800cb6:	8d 50 04             	lea    0x4(%eax),%edx
  800cb9:	8b 45 08             	mov    0x8(%ebp),%eax
  800cbc:	89 10                	mov    %edx,(%eax)
  800cbe:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc1:	8b 00                	mov    (%eax),%eax
  800cc3:	83 e8 04             	sub    $0x4,%eax
  800cc6:	8b 00                	mov    (%eax),%eax
  800cc8:	99                   	cltd   
  800cc9:	eb 18                	jmp    800ce3 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800ccb:	8b 45 08             	mov    0x8(%ebp),%eax
  800cce:	8b 00                	mov    (%eax),%eax
  800cd0:	8d 50 04             	lea    0x4(%eax),%edx
  800cd3:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd6:	89 10                	mov    %edx,(%eax)
  800cd8:	8b 45 08             	mov    0x8(%ebp),%eax
  800cdb:	8b 00                	mov    (%eax),%eax
  800cdd:	83 e8 04             	sub    $0x4,%eax
  800ce0:	8b 00                	mov    (%eax),%eax
  800ce2:	99                   	cltd   
}
  800ce3:	5d                   	pop    %ebp
  800ce4:	c3                   	ret    

00800ce5 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800ce5:	55                   	push   %ebp
  800ce6:	89 e5                	mov    %esp,%ebp
  800ce8:	56                   	push   %esi
  800ce9:	53                   	push   %ebx
  800cea:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800ced:	eb 17                	jmp    800d06 <vprintfmt+0x21>
			if (ch == '\0')
  800cef:	85 db                	test   %ebx,%ebx
  800cf1:	0f 84 c1 03 00 00    	je     8010b8 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800cf7:	83 ec 08             	sub    $0x8,%esp
  800cfa:	ff 75 0c             	pushl  0xc(%ebp)
  800cfd:	53                   	push   %ebx
  800cfe:	8b 45 08             	mov    0x8(%ebp),%eax
  800d01:	ff d0                	call   *%eax
  800d03:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d06:	8b 45 10             	mov    0x10(%ebp),%eax
  800d09:	8d 50 01             	lea    0x1(%eax),%edx
  800d0c:	89 55 10             	mov    %edx,0x10(%ebp)
  800d0f:	8a 00                	mov    (%eax),%al
  800d11:	0f b6 d8             	movzbl %al,%ebx
  800d14:	83 fb 25             	cmp    $0x25,%ebx
  800d17:	75 d6                	jne    800cef <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800d19:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800d1d:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800d24:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800d2b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800d32:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800d39:	8b 45 10             	mov    0x10(%ebp),%eax
  800d3c:	8d 50 01             	lea    0x1(%eax),%edx
  800d3f:	89 55 10             	mov    %edx,0x10(%ebp)
  800d42:	8a 00                	mov    (%eax),%al
  800d44:	0f b6 d8             	movzbl %al,%ebx
  800d47:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800d4a:	83 f8 5b             	cmp    $0x5b,%eax
  800d4d:	0f 87 3d 03 00 00    	ja     801090 <vprintfmt+0x3ab>
  800d53:	8b 04 85 f8 2d 80 00 	mov    0x802df8(,%eax,4),%eax
  800d5a:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800d5c:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800d60:	eb d7                	jmp    800d39 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800d62:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800d66:	eb d1                	jmp    800d39 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800d68:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800d6f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800d72:	89 d0                	mov    %edx,%eax
  800d74:	c1 e0 02             	shl    $0x2,%eax
  800d77:	01 d0                	add    %edx,%eax
  800d79:	01 c0                	add    %eax,%eax
  800d7b:	01 d8                	add    %ebx,%eax
  800d7d:	83 e8 30             	sub    $0x30,%eax
  800d80:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800d83:	8b 45 10             	mov    0x10(%ebp),%eax
  800d86:	8a 00                	mov    (%eax),%al
  800d88:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800d8b:	83 fb 2f             	cmp    $0x2f,%ebx
  800d8e:	7e 3e                	jle    800dce <vprintfmt+0xe9>
  800d90:	83 fb 39             	cmp    $0x39,%ebx
  800d93:	7f 39                	jg     800dce <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800d95:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800d98:	eb d5                	jmp    800d6f <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800d9a:	8b 45 14             	mov    0x14(%ebp),%eax
  800d9d:	83 c0 04             	add    $0x4,%eax
  800da0:	89 45 14             	mov    %eax,0x14(%ebp)
  800da3:	8b 45 14             	mov    0x14(%ebp),%eax
  800da6:	83 e8 04             	sub    $0x4,%eax
  800da9:	8b 00                	mov    (%eax),%eax
  800dab:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800dae:	eb 1f                	jmp    800dcf <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800db0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800db4:	79 83                	jns    800d39 <vprintfmt+0x54>
				width = 0;
  800db6:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800dbd:	e9 77 ff ff ff       	jmp    800d39 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800dc2:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800dc9:	e9 6b ff ff ff       	jmp    800d39 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800dce:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800dcf:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800dd3:	0f 89 60 ff ff ff    	jns    800d39 <vprintfmt+0x54>
				width = precision, precision = -1;
  800dd9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800ddc:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800ddf:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800de6:	e9 4e ff ff ff       	jmp    800d39 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800deb:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800dee:	e9 46 ff ff ff       	jmp    800d39 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800df3:	8b 45 14             	mov    0x14(%ebp),%eax
  800df6:	83 c0 04             	add    $0x4,%eax
  800df9:	89 45 14             	mov    %eax,0x14(%ebp)
  800dfc:	8b 45 14             	mov    0x14(%ebp),%eax
  800dff:	83 e8 04             	sub    $0x4,%eax
  800e02:	8b 00                	mov    (%eax),%eax
  800e04:	83 ec 08             	sub    $0x8,%esp
  800e07:	ff 75 0c             	pushl  0xc(%ebp)
  800e0a:	50                   	push   %eax
  800e0b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0e:	ff d0                	call   *%eax
  800e10:	83 c4 10             	add    $0x10,%esp
			break;
  800e13:	e9 9b 02 00 00       	jmp    8010b3 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800e18:	8b 45 14             	mov    0x14(%ebp),%eax
  800e1b:	83 c0 04             	add    $0x4,%eax
  800e1e:	89 45 14             	mov    %eax,0x14(%ebp)
  800e21:	8b 45 14             	mov    0x14(%ebp),%eax
  800e24:	83 e8 04             	sub    $0x4,%eax
  800e27:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800e29:	85 db                	test   %ebx,%ebx
  800e2b:	79 02                	jns    800e2f <vprintfmt+0x14a>
				err = -err;
  800e2d:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800e2f:	83 fb 64             	cmp    $0x64,%ebx
  800e32:	7f 0b                	jg     800e3f <vprintfmt+0x15a>
  800e34:	8b 34 9d 40 2c 80 00 	mov    0x802c40(,%ebx,4),%esi
  800e3b:	85 f6                	test   %esi,%esi
  800e3d:	75 19                	jne    800e58 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800e3f:	53                   	push   %ebx
  800e40:	68 e5 2d 80 00       	push   $0x802de5
  800e45:	ff 75 0c             	pushl  0xc(%ebp)
  800e48:	ff 75 08             	pushl  0x8(%ebp)
  800e4b:	e8 70 02 00 00       	call   8010c0 <printfmt>
  800e50:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800e53:	e9 5b 02 00 00       	jmp    8010b3 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800e58:	56                   	push   %esi
  800e59:	68 ee 2d 80 00       	push   $0x802dee
  800e5e:	ff 75 0c             	pushl  0xc(%ebp)
  800e61:	ff 75 08             	pushl  0x8(%ebp)
  800e64:	e8 57 02 00 00       	call   8010c0 <printfmt>
  800e69:	83 c4 10             	add    $0x10,%esp
			break;
  800e6c:	e9 42 02 00 00       	jmp    8010b3 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800e71:	8b 45 14             	mov    0x14(%ebp),%eax
  800e74:	83 c0 04             	add    $0x4,%eax
  800e77:	89 45 14             	mov    %eax,0x14(%ebp)
  800e7a:	8b 45 14             	mov    0x14(%ebp),%eax
  800e7d:	83 e8 04             	sub    $0x4,%eax
  800e80:	8b 30                	mov    (%eax),%esi
  800e82:	85 f6                	test   %esi,%esi
  800e84:	75 05                	jne    800e8b <vprintfmt+0x1a6>
				p = "(null)";
  800e86:	be f1 2d 80 00       	mov    $0x802df1,%esi
			if (width > 0 && padc != '-')
  800e8b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e8f:	7e 6d                	jle    800efe <vprintfmt+0x219>
  800e91:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800e95:	74 67                	je     800efe <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800e97:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e9a:	83 ec 08             	sub    $0x8,%esp
  800e9d:	50                   	push   %eax
  800e9e:	56                   	push   %esi
  800e9f:	e8 1e 03 00 00       	call   8011c2 <strnlen>
  800ea4:	83 c4 10             	add    $0x10,%esp
  800ea7:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800eaa:	eb 16                	jmp    800ec2 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800eac:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800eb0:	83 ec 08             	sub    $0x8,%esp
  800eb3:	ff 75 0c             	pushl  0xc(%ebp)
  800eb6:	50                   	push   %eax
  800eb7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eba:	ff d0                	call   *%eax
  800ebc:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800ebf:	ff 4d e4             	decl   -0x1c(%ebp)
  800ec2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ec6:	7f e4                	jg     800eac <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800ec8:	eb 34                	jmp    800efe <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800eca:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800ece:	74 1c                	je     800eec <vprintfmt+0x207>
  800ed0:	83 fb 1f             	cmp    $0x1f,%ebx
  800ed3:	7e 05                	jle    800eda <vprintfmt+0x1f5>
  800ed5:	83 fb 7e             	cmp    $0x7e,%ebx
  800ed8:	7e 12                	jle    800eec <vprintfmt+0x207>
					putch('?', putdat);
  800eda:	83 ec 08             	sub    $0x8,%esp
  800edd:	ff 75 0c             	pushl  0xc(%ebp)
  800ee0:	6a 3f                	push   $0x3f
  800ee2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee5:	ff d0                	call   *%eax
  800ee7:	83 c4 10             	add    $0x10,%esp
  800eea:	eb 0f                	jmp    800efb <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800eec:	83 ec 08             	sub    $0x8,%esp
  800eef:	ff 75 0c             	pushl  0xc(%ebp)
  800ef2:	53                   	push   %ebx
  800ef3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef6:	ff d0                	call   *%eax
  800ef8:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800efb:	ff 4d e4             	decl   -0x1c(%ebp)
  800efe:	89 f0                	mov    %esi,%eax
  800f00:	8d 70 01             	lea    0x1(%eax),%esi
  800f03:	8a 00                	mov    (%eax),%al
  800f05:	0f be d8             	movsbl %al,%ebx
  800f08:	85 db                	test   %ebx,%ebx
  800f0a:	74 24                	je     800f30 <vprintfmt+0x24b>
  800f0c:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800f10:	78 b8                	js     800eca <vprintfmt+0x1e5>
  800f12:	ff 4d e0             	decl   -0x20(%ebp)
  800f15:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800f19:	79 af                	jns    800eca <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800f1b:	eb 13                	jmp    800f30 <vprintfmt+0x24b>
				putch(' ', putdat);
  800f1d:	83 ec 08             	sub    $0x8,%esp
  800f20:	ff 75 0c             	pushl  0xc(%ebp)
  800f23:	6a 20                	push   $0x20
  800f25:	8b 45 08             	mov    0x8(%ebp),%eax
  800f28:	ff d0                	call   *%eax
  800f2a:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800f2d:	ff 4d e4             	decl   -0x1c(%ebp)
  800f30:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f34:	7f e7                	jg     800f1d <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800f36:	e9 78 01 00 00       	jmp    8010b3 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800f3b:	83 ec 08             	sub    $0x8,%esp
  800f3e:	ff 75 e8             	pushl  -0x18(%ebp)
  800f41:	8d 45 14             	lea    0x14(%ebp),%eax
  800f44:	50                   	push   %eax
  800f45:	e8 3c fd ff ff       	call   800c86 <getint>
  800f4a:	83 c4 10             	add    $0x10,%esp
  800f4d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f50:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800f53:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f56:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f59:	85 d2                	test   %edx,%edx
  800f5b:	79 23                	jns    800f80 <vprintfmt+0x29b>
				putch('-', putdat);
  800f5d:	83 ec 08             	sub    $0x8,%esp
  800f60:	ff 75 0c             	pushl  0xc(%ebp)
  800f63:	6a 2d                	push   $0x2d
  800f65:	8b 45 08             	mov    0x8(%ebp),%eax
  800f68:	ff d0                	call   *%eax
  800f6a:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800f6d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f70:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f73:	f7 d8                	neg    %eax
  800f75:	83 d2 00             	adc    $0x0,%edx
  800f78:	f7 da                	neg    %edx
  800f7a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f7d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800f80:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800f87:	e9 bc 00 00 00       	jmp    801048 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800f8c:	83 ec 08             	sub    $0x8,%esp
  800f8f:	ff 75 e8             	pushl  -0x18(%ebp)
  800f92:	8d 45 14             	lea    0x14(%ebp),%eax
  800f95:	50                   	push   %eax
  800f96:	e8 84 fc ff ff       	call   800c1f <getuint>
  800f9b:	83 c4 10             	add    $0x10,%esp
  800f9e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fa1:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800fa4:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800fab:	e9 98 00 00 00       	jmp    801048 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800fb0:	83 ec 08             	sub    $0x8,%esp
  800fb3:	ff 75 0c             	pushl  0xc(%ebp)
  800fb6:	6a 58                	push   $0x58
  800fb8:	8b 45 08             	mov    0x8(%ebp),%eax
  800fbb:	ff d0                	call   *%eax
  800fbd:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800fc0:	83 ec 08             	sub    $0x8,%esp
  800fc3:	ff 75 0c             	pushl  0xc(%ebp)
  800fc6:	6a 58                	push   $0x58
  800fc8:	8b 45 08             	mov    0x8(%ebp),%eax
  800fcb:	ff d0                	call   *%eax
  800fcd:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800fd0:	83 ec 08             	sub    $0x8,%esp
  800fd3:	ff 75 0c             	pushl  0xc(%ebp)
  800fd6:	6a 58                	push   $0x58
  800fd8:	8b 45 08             	mov    0x8(%ebp),%eax
  800fdb:	ff d0                	call   *%eax
  800fdd:	83 c4 10             	add    $0x10,%esp
			break;
  800fe0:	e9 ce 00 00 00       	jmp    8010b3 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800fe5:	83 ec 08             	sub    $0x8,%esp
  800fe8:	ff 75 0c             	pushl  0xc(%ebp)
  800feb:	6a 30                	push   $0x30
  800fed:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff0:	ff d0                	call   *%eax
  800ff2:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800ff5:	83 ec 08             	sub    $0x8,%esp
  800ff8:	ff 75 0c             	pushl  0xc(%ebp)
  800ffb:	6a 78                	push   $0x78
  800ffd:	8b 45 08             	mov    0x8(%ebp),%eax
  801000:	ff d0                	call   *%eax
  801002:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  801005:	8b 45 14             	mov    0x14(%ebp),%eax
  801008:	83 c0 04             	add    $0x4,%eax
  80100b:	89 45 14             	mov    %eax,0x14(%ebp)
  80100e:	8b 45 14             	mov    0x14(%ebp),%eax
  801011:	83 e8 04             	sub    $0x4,%eax
  801014:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  801016:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801019:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  801020:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  801027:	eb 1f                	jmp    801048 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  801029:	83 ec 08             	sub    $0x8,%esp
  80102c:	ff 75 e8             	pushl  -0x18(%ebp)
  80102f:	8d 45 14             	lea    0x14(%ebp),%eax
  801032:	50                   	push   %eax
  801033:	e8 e7 fb ff ff       	call   800c1f <getuint>
  801038:	83 c4 10             	add    $0x10,%esp
  80103b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80103e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  801041:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  801048:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80104c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80104f:	83 ec 04             	sub    $0x4,%esp
  801052:	52                   	push   %edx
  801053:	ff 75 e4             	pushl  -0x1c(%ebp)
  801056:	50                   	push   %eax
  801057:	ff 75 f4             	pushl  -0xc(%ebp)
  80105a:	ff 75 f0             	pushl  -0x10(%ebp)
  80105d:	ff 75 0c             	pushl  0xc(%ebp)
  801060:	ff 75 08             	pushl  0x8(%ebp)
  801063:	e8 00 fb ff ff       	call   800b68 <printnum>
  801068:	83 c4 20             	add    $0x20,%esp
			break;
  80106b:	eb 46                	jmp    8010b3 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80106d:	83 ec 08             	sub    $0x8,%esp
  801070:	ff 75 0c             	pushl  0xc(%ebp)
  801073:	53                   	push   %ebx
  801074:	8b 45 08             	mov    0x8(%ebp),%eax
  801077:	ff d0                	call   *%eax
  801079:	83 c4 10             	add    $0x10,%esp
			break;
  80107c:	eb 35                	jmp    8010b3 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80107e:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  801085:	eb 2c                	jmp    8010b3 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  801087:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  80108e:	eb 23                	jmp    8010b3 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801090:	83 ec 08             	sub    $0x8,%esp
  801093:	ff 75 0c             	pushl  0xc(%ebp)
  801096:	6a 25                	push   $0x25
  801098:	8b 45 08             	mov    0x8(%ebp),%eax
  80109b:	ff d0                	call   *%eax
  80109d:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8010a0:	ff 4d 10             	decl   0x10(%ebp)
  8010a3:	eb 03                	jmp    8010a8 <vprintfmt+0x3c3>
  8010a5:	ff 4d 10             	decl   0x10(%ebp)
  8010a8:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ab:	48                   	dec    %eax
  8010ac:	8a 00                	mov    (%eax),%al
  8010ae:	3c 25                	cmp    $0x25,%al
  8010b0:	75 f3                	jne    8010a5 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8010b2:	90                   	nop
		}
	}
  8010b3:	e9 35 fc ff ff       	jmp    800ced <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8010b8:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8010b9:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8010bc:	5b                   	pop    %ebx
  8010bd:	5e                   	pop    %esi
  8010be:	5d                   	pop    %ebp
  8010bf:	c3                   	ret    

008010c0 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8010c0:	55                   	push   %ebp
  8010c1:	89 e5                	mov    %esp,%ebp
  8010c3:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8010c6:	8d 45 10             	lea    0x10(%ebp),%eax
  8010c9:	83 c0 04             	add    $0x4,%eax
  8010cc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8010cf:	8b 45 10             	mov    0x10(%ebp),%eax
  8010d2:	ff 75 f4             	pushl  -0xc(%ebp)
  8010d5:	50                   	push   %eax
  8010d6:	ff 75 0c             	pushl  0xc(%ebp)
  8010d9:	ff 75 08             	pushl  0x8(%ebp)
  8010dc:	e8 04 fc ff ff       	call   800ce5 <vprintfmt>
  8010e1:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8010e4:	90                   	nop
  8010e5:	c9                   	leave  
  8010e6:	c3                   	ret    

008010e7 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8010e7:	55                   	push   %ebp
  8010e8:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8010ea:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ed:	8b 40 08             	mov    0x8(%eax),%eax
  8010f0:	8d 50 01             	lea    0x1(%eax),%edx
  8010f3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010f6:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8010f9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010fc:	8b 10                	mov    (%eax),%edx
  8010fe:	8b 45 0c             	mov    0xc(%ebp),%eax
  801101:	8b 40 04             	mov    0x4(%eax),%eax
  801104:	39 c2                	cmp    %eax,%edx
  801106:	73 12                	jae    80111a <sprintputch+0x33>
		*b->buf++ = ch;
  801108:	8b 45 0c             	mov    0xc(%ebp),%eax
  80110b:	8b 00                	mov    (%eax),%eax
  80110d:	8d 48 01             	lea    0x1(%eax),%ecx
  801110:	8b 55 0c             	mov    0xc(%ebp),%edx
  801113:	89 0a                	mov    %ecx,(%edx)
  801115:	8b 55 08             	mov    0x8(%ebp),%edx
  801118:	88 10                	mov    %dl,(%eax)
}
  80111a:	90                   	nop
  80111b:	5d                   	pop    %ebp
  80111c:	c3                   	ret    

0080111d <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  80111d:	55                   	push   %ebp
  80111e:	89 e5                	mov    %esp,%ebp
  801120:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  801123:	8b 45 08             	mov    0x8(%ebp),%eax
  801126:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801129:	8b 45 0c             	mov    0xc(%ebp),%eax
  80112c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80112f:	8b 45 08             	mov    0x8(%ebp),%eax
  801132:	01 d0                	add    %edx,%eax
  801134:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801137:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  80113e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801142:	74 06                	je     80114a <vsnprintf+0x2d>
  801144:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801148:	7f 07                	jg     801151 <vsnprintf+0x34>
		return -E_INVAL;
  80114a:	b8 03 00 00 00       	mov    $0x3,%eax
  80114f:	eb 20                	jmp    801171 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  801151:	ff 75 14             	pushl  0x14(%ebp)
  801154:	ff 75 10             	pushl  0x10(%ebp)
  801157:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80115a:	50                   	push   %eax
  80115b:	68 e7 10 80 00       	push   $0x8010e7
  801160:	e8 80 fb ff ff       	call   800ce5 <vprintfmt>
  801165:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  801168:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80116b:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  80116e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801171:	c9                   	leave  
  801172:	c3                   	ret    

00801173 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801173:	55                   	push   %ebp
  801174:	89 e5                	mov    %esp,%ebp
  801176:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  801179:	8d 45 10             	lea    0x10(%ebp),%eax
  80117c:	83 c0 04             	add    $0x4,%eax
  80117f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801182:	8b 45 10             	mov    0x10(%ebp),%eax
  801185:	ff 75 f4             	pushl  -0xc(%ebp)
  801188:	50                   	push   %eax
  801189:	ff 75 0c             	pushl  0xc(%ebp)
  80118c:	ff 75 08             	pushl  0x8(%ebp)
  80118f:	e8 89 ff ff ff       	call   80111d <vsnprintf>
  801194:	83 c4 10             	add    $0x10,%esp
  801197:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  80119a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80119d:	c9                   	leave  
  80119e:	c3                   	ret    

0080119f <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80119f:	55                   	push   %ebp
  8011a0:	89 e5                	mov    %esp,%ebp
  8011a2:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  8011a5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8011ac:	eb 06                	jmp    8011b4 <strlen+0x15>
		n++;
  8011ae:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  8011b1:	ff 45 08             	incl   0x8(%ebp)
  8011b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b7:	8a 00                	mov    (%eax),%al
  8011b9:	84 c0                	test   %al,%al
  8011bb:	75 f1                	jne    8011ae <strlen+0xf>
		n++;
	return n;
  8011bd:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8011c0:	c9                   	leave  
  8011c1:	c3                   	ret    

008011c2 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8011c2:	55                   	push   %ebp
  8011c3:	89 e5                	mov    %esp,%ebp
  8011c5:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8011c8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8011cf:	eb 09                	jmp    8011da <strnlen+0x18>
		n++;
  8011d1:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8011d4:	ff 45 08             	incl   0x8(%ebp)
  8011d7:	ff 4d 0c             	decl   0xc(%ebp)
  8011da:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8011de:	74 09                	je     8011e9 <strnlen+0x27>
  8011e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e3:	8a 00                	mov    (%eax),%al
  8011e5:	84 c0                	test   %al,%al
  8011e7:	75 e8                	jne    8011d1 <strnlen+0xf>
		n++;
	return n;
  8011e9:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8011ec:	c9                   	leave  
  8011ed:	c3                   	ret    

008011ee <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8011ee:	55                   	push   %ebp
  8011ef:	89 e5                	mov    %esp,%ebp
  8011f1:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8011f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8011fa:	90                   	nop
  8011fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8011fe:	8d 50 01             	lea    0x1(%eax),%edx
  801201:	89 55 08             	mov    %edx,0x8(%ebp)
  801204:	8b 55 0c             	mov    0xc(%ebp),%edx
  801207:	8d 4a 01             	lea    0x1(%edx),%ecx
  80120a:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80120d:	8a 12                	mov    (%edx),%dl
  80120f:	88 10                	mov    %dl,(%eax)
  801211:	8a 00                	mov    (%eax),%al
  801213:	84 c0                	test   %al,%al
  801215:	75 e4                	jne    8011fb <strcpy+0xd>
		/* do nothing */;
	return ret;
  801217:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80121a:	c9                   	leave  
  80121b:	c3                   	ret    

0080121c <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  80121c:	55                   	push   %ebp
  80121d:	89 e5                	mov    %esp,%ebp
  80121f:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  801222:	8b 45 08             	mov    0x8(%ebp),%eax
  801225:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  801228:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80122f:	eb 1f                	jmp    801250 <strncpy+0x34>
		*dst++ = *src;
  801231:	8b 45 08             	mov    0x8(%ebp),%eax
  801234:	8d 50 01             	lea    0x1(%eax),%edx
  801237:	89 55 08             	mov    %edx,0x8(%ebp)
  80123a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80123d:	8a 12                	mov    (%edx),%dl
  80123f:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  801241:	8b 45 0c             	mov    0xc(%ebp),%eax
  801244:	8a 00                	mov    (%eax),%al
  801246:	84 c0                	test   %al,%al
  801248:	74 03                	je     80124d <strncpy+0x31>
			src++;
  80124a:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  80124d:	ff 45 fc             	incl   -0x4(%ebp)
  801250:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801253:	3b 45 10             	cmp    0x10(%ebp),%eax
  801256:	72 d9                	jb     801231 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  801258:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80125b:	c9                   	leave  
  80125c:	c3                   	ret    

0080125d <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  80125d:	55                   	push   %ebp
  80125e:	89 e5                	mov    %esp,%ebp
  801260:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801263:	8b 45 08             	mov    0x8(%ebp),%eax
  801266:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801269:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80126d:	74 30                	je     80129f <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  80126f:	eb 16                	jmp    801287 <strlcpy+0x2a>
			*dst++ = *src++;
  801271:	8b 45 08             	mov    0x8(%ebp),%eax
  801274:	8d 50 01             	lea    0x1(%eax),%edx
  801277:	89 55 08             	mov    %edx,0x8(%ebp)
  80127a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80127d:	8d 4a 01             	lea    0x1(%edx),%ecx
  801280:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801283:	8a 12                	mov    (%edx),%dl
  801285:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801287:	ff 4d 10             	decl   0x10(%ebp)
  80128a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80128e:	74 09                	je     801299 <strlcpy+0x3c>
  801290:	8b 45 0c             	mov    0xc(%ebp),%eax
  801293:	8a 00                	mov    (%eax),%al
  801295:	84 c0                	test   %al,%al
  801297:	75 d8                	jne    801271 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801299:	8b 45 08             	mov    0x8(%ebp),%eax
  80129c:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  80129f:	8b 55 08             	mov    0x8(%ebp),%edx
  8012a2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012a5:	29 c2                	sub    %eax,%edx
  8012a7:	89 d0                	mov    %edx,%eax
}
  8012a9:	c9                   	leave  
  8012aa:	c3                   	ret    

008012ab <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8012ab:	55                   	push   %ebp
  8012ac:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8012ae:	eb 06                	jmp    8012b6 <strcmp+0xb>
		p++, q++;
  8012b0:	ff 45 08             	incl   0x8(%ebp)
  8012b3:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8012b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b9:	8a 00                	mov    (%eax),%al
  8012bb:	84 c0                	test   %al,%al
  8012bd:	74 0e                	je     8012cd <strcmp+0x22>
  8012bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c2:	8a 10                	mov    (%eax),%dl
  8012c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c7:	8a 00                	mov    (%eax),%al
  8012c9:	38 c2                	cmp    %al,%dl
  8012cb:	74 e3                	je     8012b0 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8012cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d0:	8a 00                	mov    (%eax),%al
  8012d2:	0f b6 d0             	movzbl %al,%edx
  8012d5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d8:	8a 00                	mov    (%eax),%al
  8012da:	0f b6 c0             	movzbl %al,%eax
  8012dd:	29 c2                	sub    %eax,%edx
  8012df:	89 d0                	mov    %edx,%eax
}
  8012e1:	5d                   	pop    %ebp
  8012e2:	c3                   	ret    

008012e3 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8012e3:	55                   	push   %ebp
  8012e4:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8012e6:	eb 09                	jmp    8012f1 <strncmp+0xe>
		n--, p++, q++;
  8012e8:	ff 4d 10             	decl   0x10(%ebp)
  8012eb:	ff 45 08             	incl   0x8(%ebp)
  8012ee:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8012f1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012f5:	74 17                	je     80130e <strncmp+0x2b>
  8012f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8012fa:	8a 00                	mov    (%eax),%al
  8012fc:	84 c0                	test   %al,%al
  8012fe:	74 0e                	je     80130e <strncmp+0x2b>
  801300:	8b 45 08             	mov    0x8(%ebp),%eax
  801303:	8a 10                	mov    (%eax),%dl
  801305:	8b 45 0c             	mov    0xc(%ebp),%eax
  801308:	8a 00                	mov    (%eax),%al
  80130a:	38 c2                	cmp    %al,%dl
  80130c:	74 da                	je     8012e8 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  80130e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801312:	75 07                	jne    80131b <strncmp+0x38>
		return 0;
  801314:	b8 00 00 00 00       	mov    $0x0,%eax
  801319:	eb 14                	jmp    80132f <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  80131b:	8b 45 08             	mov    0x8(%ebp),%eax
  80131e:	8a 00                	mov    (%eax),%al
  801320:	0f b6 d0             	movzbl %al,%edx
  801323:	8b 45 0c             	mov    0xc(%ebp),%eax
  801326:	8a 00                	mov    (%eax),%al
  801328:	0f b6 c0             	movzbl %al,%eax
  80132b:	29 c2                	sub    %eax,%edx
  80132d:	89 d0                	mov    %edx,%eax
}
  80132f:	5d                   	pop    %ebp
  801330:	c3                   	ret    

00801331 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801331:	55                   	push   %ebp
  801332:	89 e5                	mov    %esp,%ebp
  801334:	83 ec 04             	sub    $0x4,%esp
  801337:	8b 45 0c             	mov    0xc(%ebp),%eax
  80133a:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80133d:	eb 12                	jmp    801351 <strchr+0x20>
		if (*s == c)
  80133f:	8b 45 08             	mov    0x8(%ebp),%eax
  801342:	8a 00                	mov    (%eax),%al
  801344:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801347:	75 05                	jne    80134e <strchr+0x1d>
			return (char *) s;
  801349:	8b 45 08             	mov    0x8(%ebp),%eax
  80134c:	eb 11                	jmp    80135f <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80134e:	ff 45 08             	incl   0x8(%ebp)
  801351:	8b 45 08             	mov    0x8(%ebp),%eax
  801354:	8a 00                	mov    (%eax),%al
  801356:	84 c0                	test   %al,%al
  801358:	75 e5                	jne    80133f <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  80135a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80135f:	c9                   	leave  
  801360:	c3                   	ret    

00801361 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801361:	55                   	push   %ebp
  801362:	89 e5                	mov    %esp,%ebp
  801364:	83 ec 04             	sub    $0x4,%esp
  801367:	8b 45 0c             	mov    0xc(%ebp),%eax
  80136a:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80136d:	eb 0d                	jmp    80137c <strfind+0x1b>
		if (*s == c)
  80136f:	8b 45 08             	mov    0x8(%ebp),%eax
  801372:	8a 00                	mov    (%eax),%al
  801374:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801377:	74 0e                	je     801387 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801379:	ff 45 08             	incl   0x8(%ebp)
  80137c:	8b 45 08             	mov    0x8(%ebp),%eax
  80137f:	8a 00                	mov    (%eax),%al
  801381:	84 c0                	test   %al,%al
  801383:	75 ea                	jne    80136f <strfind+0xe>
  801385:	eb 01                	jmp    801388 <strfind+0x27>
		if (*s == c)
			break;
  801387:	90                   	nop
	return (char *) s;
  801388:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80138b:	c9                   	leave  
  80138c:	c3                   	ret    

0080138d <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  80138d:	55                   	push   %ebp
  80138e:	89 e5                	mov    %esp,%ebp
  801390:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801393:	8b 45 08             	mov    0x8(%ebp),%eax
  801396:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801399:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80139d:	76 63                	jbe    801402 <memset+0x75>
		uint64 data_block = c;
  80139f:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013a2:	99                   	cltd   
  8013a3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8013a6:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8013a9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8013ac:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013af:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8013b3:	c1 e0 08             	shl    $0x8,%eax
  8013b6:	09 45 f0             	or     %eax,-0x10(%ebp)
  8013b9:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8013bc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8013bf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013c2:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8013c6:	c1 e0 10             	shl    $0x10,%eax
  8013c9:	09 45 f0             	or     %eax,-0x10(%ebp)
  8013cc:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8013cf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8013d2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013d5:	89 c2                	mov    %eax,%edx
  8013d7:	b8 00 00 00 00       	mov    $0x0,%eax
  8013dc:	09 45 f0             	or     %eax,-0x10(%ebp)
  8013df:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8013e2:	eb 18                	jmp    8013fc <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8013e4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8013e7:	8d 41 08             	lea    0x8(%ecx),%eax
  8013ea:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8013ed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8013f0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013f3:	89 01                	mov    %eax,(%ecx)
  8013f5:	89 51 04             	mov    %edx,0x4(%ecx)
  8013f8:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8013fc:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801400:	77 e2                	ja     8013e4 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801402:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801406:	74 23                	je     80142b <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801408:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80140b:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80140e:	eb 0e                	jmp    80141e <memset+0x91>
			*p8++ = (uint8)c;
  801410:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801413:	8d 50 01             	lea    0x1(%eax),%edx
  801416:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801419:	8b 55 0c             	mov    0xc(%ebp),%edx
  80141c:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80141e:	8b 45 10             	mov    0x10(%ebp),%eax
  801421:	8d 50 ff             	lea    -0x1(%eax),%edx
  801424:	89 55 10             	mov    %edx,0x10(%ebp)
  801427:	85 c0                	test   %eax,%eax
  801429:	75 e5                	jne    801410 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80142b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80142e:	c9                   	leave  
  80142f:	c3                   	ret    

00801430 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801430:	55                   	push   %ebp
  801431:	89 e5                	mov    %esp,%ebp
  801433:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801436:	8b 45 0c             	mov    0xc(%ebp),%eax
  801439:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80143c:	8b 45 08             	mov    0x8(%ebp),%eax
  80143f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801442:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801446:	76 24                	jbe    80146c <memcpy+0x3c>
		while(n >= 8){
  801448:	eb 1c                	jmp    801466 <memcpy+0x36>
			*d64 = *s64;
  80144a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80144d:	8b 50 04             	mov    0x4(%eax),%edx
  801450:	8b 00                	mov    (%eax),%eax
  801452:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801455:	89 01                	mov    %eax,(%ecx)
  801457:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80145a:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80145e:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801462:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801466:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80146a:	77 de                	ja     80144a <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80146c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801470:	74 31                	je     8014a3 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801472:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801475:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801478:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80147b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80147e:	eb 16                	jmp    801496 <memcpy+0x66>
			*d8++ = *s8++;
  801480:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801483:	8d 50 01             	lea    0x1(%eax),%edx
  801486:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801489:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80148c:	8d 4a 01             	lea    0x1(%edx),%ecx
  80148f:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801492:	8a 12                	mov    (%edx),%dl
  801494:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801496:	8b 45 10             	mov    0x10(%ebp),%eax
  801499:	8d 50 ff             	lea    -0x1(%eax),%edx
  80149c:	89 55 10             	mov    %edx,0x10(%ebp)
  80149f:	85 c0                	test   %eax,%eax
  8014a1:	75 dd                	jne    801480 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8014a3:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8014a6:	c9                   	leave  
  8014a7:	c3                   	ret    

008014a8 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8014a8:	55                   	push   %ebp
  8014a9:	89 e5                	mov    %esp,%ebp
  8014ab:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8014ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014b1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8014b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b7:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8014ba:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014bd:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8014c0:	73 50                	jae    801512 <memmove+0x6a>
  8014c2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014c5:	8b 45 10             	mov    0x10(%ebp),%eax
  8014c8:	01 d0                	add    %edx,%eax
  8014ca:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8014cd:	76 43                	jbe    801512 <memmove+0x6a>
		s += n;
  8014cf:	8b 45 10             	mov    0x10(%ebp),%eax
  8014d2:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8014d5:	8b 45 10             	mov    0x10(%ebp),%eax
  8014d8:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8014db:	eb 10                	jmp    8014ed <memmove+0x45>
			*--d = *--s;
  8014dd:	ff 4d f8             	decl   -0x8(%ebp)
  8014e0:	ff 4d fc             	decl   -0x4(%ebp)
  8014e3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014e6:	8a 10                	mov    (%eax),%dl
  8014e8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014eb:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8014ed:	8b 45 10             	mov    0x10(%ebp),%eax
  8014f0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8014f3:	89 55 10             	mov    %edx,0x10(%ebp)
  8014f6:	85 c0                	test   %eax,%eax
  8014f8:	75 e3                	jne    8014dd <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8014fa:	eb 23                	jmp    80151f <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8014fc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014ff:	8d 50 01             	lea    0x1(%eax),%edx
  801502:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801505:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801508:	8d 4a 01             	lea    0x1(%edx),%ecx
  80150b:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80150e:	8a 12                	mov    (%edx),%dl
  801510:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801512:	8b 45 10             	mov    0x10(%ebp),%eax
  801515:	8d 50 ff             	lea    -0x1(%eax),%edx
  801518:	89 55 10             	mov    %edx,0x10(%ebp)
  80151b:	85 c0                	test   %eax,%eax
  80151d:	75 dd                	jne    8014fc <memmove+0x54>
			*d++ = *s++;

	return dst;
  80151f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801522:	c9                   	leave  
  801523:	c3                   	ret    

00801524 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801524:	55                   	push   %ebp
  801525:	89 e5                	mov    %esp,%ebp
  801527:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80152a:	8b 45 08             	mov    0x8(%ebp),%eax
  80152d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801530:	8b 45 0c             	mov    0xc(%ebp),%eax
  801533:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801536:	eb 2a                	jmp    801562 <memcmp+0x3e>
		if (*s1 != *s2)
  801538:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80153b:	8a 10                	mov    (%eax),%dl
  80153d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801540:	8a 00                	mov    (%eax),%al
  801542:	38 c2                	cmp    %al,%dl
  801544:	74 16                	je     80155c <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801546:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801549:	8a 00                	mov    (%eax),%al
  80154b:	0f b6 d0             	movzbl %al,%edx
  80154e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801551:	8a 00                	mov    (%eax),%al
  801553:	0f b6 c0             	movzbl %al,%eax
  801556:	29 c2                	sub    %eax,%edx
  801558:	89 d0                	mov    %edx,%eax
  80155a:	eb 18                	jmp    801574 <memcmp+0x50>
		s1++, s2++;
  80155c:	ff 45 fc             	incl   -0x4(%ebp)
  80155f:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801562:	8b 45 10             	mov    0x10(%ebp),%eax
  801565:	8d 50 ff             	lea    -0x1(%eax),%edx
  801568:	89 55 10             	mov    %edx,0x10(%ebp)
  80156b:	85 c0                	test   %eax,%eax
  80156d:	75 c9                	jne    801538 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80156f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801574:	c9                   	leave  
  801575:	c3                   	ret    

00801576 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801576:	55                   	push   %ebp
  801577:	89 e5                	mov    %esp,%ebp
  801579:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80157c:	8b 55 08             	mov    0x8(%ebp),%edx
  80157f:	8b 45 10             	mov    0x10(%ebp),%eax
  801582:	01 d0                	add    %edx,%eax
  801584:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801587:	eb 15                	jmp    80159e <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801589:	8b 45 08             	mov    0x8(%ebp),%eax
  80158c:	8a 00                	mov    (%eax),%al
  80158e:	0f b6 d0             	movzbl %al,%edx
  801591:	8b 45 0c             	mov    0xc(%ebp),%eax
  801594:	0f b6 c0             	movzbl %al,%eax
  801597:	39 c2                	cmp    %eax,%edx
  801599:	74 0d                	je     8015a8 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80159b:	ff 45 08             	incl   0x8(%ebp)
  80159e:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a1:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8015a4:	72 e3                	jb     801589 <memfind+0x13>
  8015a6:	eb 01                	jmp    8015a9 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8015a8:	90                   	nop
	return (void *) s;
  8015a9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8015ac:	c9                   	leave  
  8015ad:	c3                   	ret    

008015ae <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8015ae:	55                   	push   %ebp
  8015af:	89 e5                	mov    %esp,%ebp
  8015b1:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8015b4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8015bb:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8015c2:	eb 03                	jmp    8015c7 <strtol+0x19>
		s++;
  8015c4:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8015c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ca:	8a 00                	mov    (%eax),%al
  8015cc:	3c 20                	cmp    $0x20,%al
  8015ce:	74 f4                	je     8015c4 <strtol+0x16>
  8015d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d3:	8a 00                	mov    (%eax),%al
  8015d5:	3c 09                	cmp    $0x9,%al
  8015d7:	74 eb                	je     8015c4 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8015d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8015dc:	8a 00                	mov    (%eax),%al
  8015de:	3c 2b                	cmp    $0x2b,%al
  8015e0:	75 05                	jne    8015e7 <strtol+0x39>
		s++;
  8015e2:	ff 45 08             	incl   0x8(%ebp)
  8015e5:	eb 13                	jmp    8015fa <strtol+0x4c>
	else if (*s == '-')
  8015e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ea:	8a 00                	mov    (%eax),%al
  8015ec:	3c 2d                	cmp    $0x2d,%al
  8015ee:	75 0a                	jne    8015fa <strtol+0x4c>
		s++, neg = 1;
  8015f0:	ff 45 08             	incl   0x8(%ebp)
  8015f3:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8015fa:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015fe:	74 06                	je     801606 <strtol+0x58>
  801600:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801604:	75 20                	jne    801626 <strtol+0x78>
  801606:	8b 45 08             	mov    0x8(%ebp),%eax
  801609:	8a 00                	mov    (%eax),%al
  80160b:	3c 30                	cmp    $0x30,%al
  80160d:	75 17                	jne    801626 <strtol+0x78>
  80160f:	8b 45 08             	mov    0x8(%ebp),%eax
  801612:	40                   	inc    %eax
  801613:	8a 00                	mov    (%eax),%al
  801615:	3c 78                	cmp    $0x78,%al
  801617:	75 0d                	jne    801626 <strtol+0x78>
		s += 2, base = 16;
  801619:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80161d:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801624:	eb 28                	jmp    80164e <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801626:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80162a:	75 15                	jne    801641 <strtol+0x93>
  80162c:	8b 45 08             	mov    0x8(%ebp),%eax
  80162f:	8a 00                	mov    (%eax),%al
  801631:	3c 30                	cmp    $0x30,%al
  801633:	75 0c                	jne    801641 <strtol+0x93>
		s++, base = 8;
  801635:	ff 45 08             	incl   0x8(%ebp)
  801638:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80163f:	eb 0d                	jmp    80164e <strtol+0xa0>
	else if (base == 0)
  801641:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801645:	75 07                	jne    80164e <strtol+0xa0>
		base = 10;
  801647:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80164e:	8b 45 08             	mov    0x8(%ebp),%eax
  801651:	8a 00                	mov    (%eax),%al
  801653:	3c 2f                	cmp    $0x2f,%al
  801655:	7e 19                	jle    801670 <strtol+0xc2>
  801657:	8b 45 08             	mov    0x8(%ebp),%eax
  80165a:	8a 00                	mov    (%eax),%al
  80165c:	3c 39                	cmp    $0x39,%al
  80165e:	7f 10                	jg     801670 <strtol+0xc2>
			dig = *s - '0';
  801660:	8b 45 08             	mov    0x8(%ebp),%eax
  801663:	8a 00                	mov    (%eax),%al
  801665:	0f be c0             	movsbl %al,%eax
  801668:	83 e8 30             	sub    $0x30,%eax
  80166b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80166e:	eb 42                	jmp    8016b2 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801670:	8b 45 08             	mov    0x8(%ebp),%eax
  801673:	8a 00                	mov    (%eax),%al
  801675:	3c 60                	cmp    $0x60,%al
  801677:	7e 19                	jle    801692 <strtol+0xe4>
  801679:	8b 45 08             	mov    0x8(%ebp),%eax
  80167c:	8a 00                	mov    (%eax),%al
  80167e:	3c 7a                	cmp    $0x7a,%al
  801680:	7f 10                	jg     801692 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801682:	8b 45 08             	mov    0x8(%ebp),%eax
  801685:	8a 00                	mov    (%eax),%al
  801687:	0f be c0             	movsbl %al,%eax
  80168a:	83 e8 57             	sub    $0x57,%eax
  80168d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801690:	eb 20                	jmp    8016b2 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801692:	8b 45 08             	mov    0x8(%ebp),%eax
  801695:	8a 00                	mov    (%eax),%al
  801697:	3c 40                	cmp    $0x40,%al
  801699:	7e 39                	jle    8016d4 <strtol+0x126>
  80169b:	8b 45 08             	mov    0x8(%ebp),%eax
  80169e:	8a 00                	mov    (%eax),%al
  8016a0:	3c 5a                	cmp    $0x5a,%al
  8016a2:	7f 30                	jg     8016d4 <strtol+0x126>
			dig = *s - 'A' + 10;
  8016a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a7:	8a 00                	mov    (%eax),%al
  8016a9:	0f be c0             	movsbl %al,%eax
  8016ac:	83 e8 37             	sub    $0x37,%eax
  8016af:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8016b2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8016b5:	3b 45 10             	cmp    0x10(%ebp),%eax
  8016b8:	7d 19                	jge    8016d3 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8016ba:	ff 45 08             	incl   0x8(%ebp)
  8016bd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016c0:	0f af 45 10          	imul   0x10(%ebp),%eax
  8016c4:	89 c2                	mov    %eax,%edx
  8016c6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8016c9:	01 d0                	add    %edx,%eax
  8016cb:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8016ce:	e9 7b ff ff ff       	jmp    80164e <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8016d3:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8016d4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8016d8:	74 08                	je     8016e2 <strtol+0x134>
		*endptr = (char *) s;
  8016da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016dd:	8b 55 08             	mov    0x8(%ebp),%edx
  8016e0:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8016e2:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8016e6:	74 07                	je     8016ef <strtol+0x141>
  8016e8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016eb:	f7 d8                	neg    %eax
  8016ed:	eb 03                	jmp    8016f2 <strtol+0x144>
  8016ef:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8016f2:	c9                   	leave  
  8016f3:	c3                   	ret    

008016f4 <ltostr>:

void
ltostr(long value, char *str)
{
  8016f4:	55                   	push   %ebp
  8016f5:	89 e5                	mov    %esp,%ebp
  8016f7:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8016fa:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801701:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801708:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80170c:	79 13                	jns    801721 <ltostr+0x2d>
	{
		neg = 1;
  80170e:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801715:	8b 45 0c             	mov    0xc(%ebp),%eax
  801718:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80171b:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80171e:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801721:	8b 45 08             	mov    0x8(%ebp),%eax
  801724:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801729:	99                   	cltd   
  80172a:	f7 f9                	idiv   %ecx
  80172c:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80172f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801732:	8d 50 01             	lea    0x1(%eax),%edx
  801735:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801738:	89 c2                	mov    %eax,%edx
  80173a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80173d:	01 d0                	add    %edx,%eax
  80173f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801742:	83 c2 30             	add    $0x30,%edx
  801745:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801747:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80174a:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80174f:	f7 e9                	imul   %ecx
  801751:	c1 fa 02             	sar    $0x2,%edx
  801754:	89 c8                	mov    %ecx,%eax
  801756:	c1 f8 1f             	sar    $0x1f,%eax
  801759:	29 c2                	sub    %eax,%edx
  80175b:	89 d0                	mov    %edx,%eax
  80175d:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801760:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801764:	75 bb                	jne    801721 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801766:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80176d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801770:	48                   	dec    %eax
  801771:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801774:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801778:	74 3d                	je     8017b7 <ltostr+0xc3>
		start = 1 ;
  80177a:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801781:	eb 34                	jmp    8017b7 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801783:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801786:	8b 45 0c             	mov    0xc(%ebp),%eax
  801789:	01 d0                	add    %edx,%eax
  80178b:	8a 00                	mov    (%eax),%al
  80178d:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801790:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801793:	8b 45 0c             	mov    0xc(%ebp),%eax
  801796:	01 c2                	add    %eax,%edx
  801798:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80179b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80179e:	01 c8                	add    %ecx,%eax
  8017a0:	8a 00                	mov    (%eax),%al
  8017a2:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8017a4:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8017a7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017aa:	01 c2                	add    %eax,%edx
  8017ac:	8a 45 eb             	mov    -0x15(%ebp),%al
  8017af:	88 02                	mov    %al,(%edx)
		start++ ;
  8017b1:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8017b4:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8017b7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017ba:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8017bd:	7c c4                	jl     801783 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8017bf:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8017c2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017c5:	01 d0                	add    %edx,%eax
  8017c7:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8017ca:	90                   	nop
  8017cb:	c9                   	leave  
  8017cc:	c3                   	ret    

008017cd <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8017cd:	55                   	push   %ebp
  8017ce:	89 e5                	mov    %esp,%ebp
  8017d0:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8017d3:	ff 75 08             	pushl  0x8(%ebp)
  8017d6:	e8 c4 f9 ff ff       	call   80119f <strlen>
  8017db:	83 c4 04             	add    $0x4,%esp
  8017de:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8017e1:	ff 75 0c             	pushl  0xc(%ebp)
  8017e4:	e8 b6 f9 ff ff       	call   80119f <strlen>
  8017e9:	83 c4 04             	add    $0x4,%esp
  8017ec:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8017ef:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8017f6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8017fd:	eb 17                	jmp    801816 <strcconcat+0x49>
		final[s] = str1[s] ;
  8017ff:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801802:	8b 45 10             	mov    0x10(%ebp),%eax
  801805:	01 c2                	add    %eax,%edx
  801807:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80180a:	8b 45 08             	mov    0x8(%ebp),%eax
  80180d:	01 c8                	add    %ecx,%eax
  80180f:	8a 00                	mov    (%eax),%al
  801811:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801813:	ff 45 fc             	incl   -0x4(%ebp)
  801816:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801819:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80181c:	7c e1                	jl     8017ff <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80181e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801825:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80182c:	eb 1f                	jmp    80184d <strcconcat+0x80>
		final[s++] = str2[i] ;
  80182e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801831:	8d 50 01             	lea    0x1(%eax),%edx
  801834:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801837:	89 c2                	mov    %eax,%edx
  801839:	8b 45 10             	mov    0x10(%ebp),%eax
  80183c:	01 c2                	add    %eax,%edx
  80183e:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801841:	8b 45 0c             	mov    0xc(%ebp),%eax
  801844:	01 c8                	add    %ecx,%eax
  801846:	8a 00                	mov    (%eax),%al
  801848:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80184a:	ff 45 f8             	incl   -0x8(%ebp)
  80184d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801850:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801853:	7c d9                	jl     80182e <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801855:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801858:	8b 45 10             	mov    0x10(%ebp),%eax
  80185b:	01 d0                	add    %edx,%eax
  80185d:	c6 00 00             	movb   $0x0,(%eax)
}
  801860:	90                   	nop
  801861:	c9                   	leave  
  801862:	c3                   	ret    

00801863 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801863:	55                   	push   %ebp
  801864:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801866:	8b 45 14             	mov    0x14(%ebp),%eax
  801869:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80186f:	8b 45 14             	mov    0x14(%ebp),%eax
  801872:	8b 00                	mov    (%eax),%eax
  801874:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80187b:	8b 45 10             	mov    0x10(%ebp),%eax
  80187e:	01 d0                	add    %edx,%eax
  801880:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801886:	eb 0c                	jmp    801894 <strsplit+0x31>
			*string++ = 0;
  801888:	8b 45 08             	mov    0x8(%ebp),%eax
  80188b:	8d 50 01             	lea    0x1(%eax),%edx
  80188e:	89 55 08             	mov    %edx,0x8(%ebp)
  801891:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801894:	8b 45 08             	mov    0x8(%ebp),%eax
  801897:	8a 00                	mov    (%eax),%al
  801899:	84 c0                	test   %al,%al
  80189b:	74 18                	je     8018b5 <strsplit+0x52>
  80189d:	8b 45 08             	mov    0x8(%ebp),%eax
  8018a0:	8a 00                	mov    (%eax),%al
  8018a2:	0f be c0             	movsbl %al,%eax
  8018a5:	50                   	push   %eax
  8018a6:	ff 75 0c             	pushl  0xc(%ebp)
  8018a9:	e8 83 fa ff ff       	call   801331 <strchr>
  8018ae:	83 c4 08             	add    $0x8,%esp
  8018b1:	85 c0                	test   %eax,%eax
  8018b3:	75 d3                	jne    801888 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8018b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8018b8:	8a 00                	mov    (%eax),%al
  8018ba:	84 c0                	test   %al,%al
  8018bc:	74 5a                	je     801918 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8018be:	8b 45 14             	mov    0x14(%ebp),%eax
  8018c1:	8b 00                	mov    (%eax),%eax
  8018c3:	83 f8 0f             	cmp    $0xf,%eax
  8018c6:	75 07                	jne    8018cf <strsplit+0x6c>
		{
			return 0;
  8018c8:	b8 00 00 00 00       	mov    $0x0,%eax
  8018cd:	eb 66                	jmp    801935 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8018cf:	8b 45 14             	mov    0x14(%ebp),%eax
  8018d2:	8b 00                	mov    (%eax),%eax
  8018d4:	8d 48 01             	lea    0x1(%eax),%ecx
  8018d7:	8b 55 14             	mov    0x14(%ebp),%edx
  8018da:	89 0a                	mov    %ecx,(%edx)
  8018dc:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8018e3:	8b 45 10             	mov    0x10(%ebp),%eax
  8018e6:	01 c2                	add    %eax,%edx
  8018e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8018eb:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8018ed:	eb 03                	jmp    8018f2 <strsplit+0x8f>
			string++;
  8018ef:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8018f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8018f5:	8a 00                	mov    (%eax),%al
  8018f7:	84 c0                	test   %al,%al
  8018f9:	74 8b                	je     801886 <strsplit+0x23>
  8018fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8018fe:	8a 00                	mov    (%eax),%al
  801900:	0f be c0             	movsbl %al,%eax
  801903:	50                   	push   %eax
  801904:	ff 75 0c             	pushl  0xc(%ebp)
  801907:	e8 25 fa ff ff       	call   801331 <strchr>
  80190c:	83 c4 08             	add    $0x8,%esp
  80190f:	85 c0                	test   %eax,%eax
  801911:	74 dc                	je     8018ef <strsplit+0x8c>
			string++;
	}
  801913:	e9 6e ff ff ff       	jmp    801886 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801918:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801919:	8b 45 14             	mov    0x14(%ebp),%eax
  80191c:	8b 00                	mov    (%eax),%eax
  80191e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801925:	8b 45 10             	mov    0x10(%ebp),%eax
  801928:	01 d0                	add    %edx,%eax
  80192a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801930:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801935:	c9                   	leave  
  801936:	c3                   	ret    

00801937 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801937:	55                   	push   %ebp
  801938:	89 e5                	mov    %esp,%ebp
  80193a:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80193d:	8b 45 08             	mov    0x8(%ebp),%eax
  801940:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801943:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80194a:	eb 4a                	jmp    801996 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80194c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80194f:	8b 45 08             	mov    0x8(%ebp),%eax
  801952:	01 c2                	add    %eax,%edx
  801954:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801957:	8b 45 0c             	mov    0xc(%ebp),%eax
  80195a:	01 c8                	add    %ecx,%eax
  80195c:	8a 00                	mov    (%eax),%al
  80195e:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801960:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801963:	8b 45 0c             	mov    0xc(%ebp),%eax
  801966:	01 d0                	add    %edx,%eax
  801968:	8a 00                	mov    (%eax),%al
  80196a:	3c 40                	cmp    $0x40,%al
  80196c:	7e 25                	jle    801993 <str2lower+0x5c>
  80196e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801971:	8b 45 0c             	mov    0xc(%ebp),%eax
  801974:	01 d0                	add    %edx,%eax
  801976:	8a 00                	mov    (%eax),%al
  801978:	3c 5a                	cmp    $0x5a,%al
  80197a:	7f 17                	jg     801993 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80197c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80197f:	8b 45 08             	mov    0x8(%ebp),%eax
  801982:	01 d0                	add    %edx,%eax
  801984:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801987:	8b 55 08             	mov    0x8(%ebp),%edx
  80198a:	01 ca                	add    %ecx,%edx
  80198c:	8a 12                	mov    (%edx),%dl
  80198e:	83 c2 20             	add    $0x20,%edx
  801991:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801993:	ff 45 fc             	incl   -0x4(%ebp)
  801996:	ff 75 0c             	pushl  0xc(%ebp)
  801999:	e8 01 f8 ff ff       	call   80119f <strlen>
  80199e:	83 c4 04             	add    $0x4,%esp
  8019a1:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8019a4:	7f a6                	jg     80194c <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8019a6:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8019a9:	c9                   	leave  
  8019aa:	c3                   	ret    

008019ab <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8019ab:	55                   	push   %ebp
  8019ac:	89 e5                	mov    %esp,%ebp
  8019ae:	57                   	push   %edi
  8019af:	56                   	push   %esi
  8019b0:	53                   	push   %ebx
  8019b1:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8019b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8019b7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019ba:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8019bd:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8019c0:	8b 7d 18             	mov    0x18(%ebp),%edi
  8019c3:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8019c6:	cd 30                	int    $0x30
  8019c8:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8019cb:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8019ce:	83 c4 10             	add    $0x10,%esp
  8019d1:	5b                   	pop    %ebx
  8019d2:	5e                   	pop    %esi
  8019d3:	5f                   	pop    %edi
  8019d4:	5d                   	pop    %ebp
  8019d5:	c3                   	ret    

008019d6 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8019d6:	55                   	push   %ebp
  8019d7:	89 e5                	mov    %esp,%ebp
  8019d9:	83 ec 04             	sub    $0x4,%esp
  8019dc:	8b 45 10             	mov    0x10(%ebp),%eax
  8019df:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8019e2:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8019e5:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8019e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8019ec:	6a 00                	push   $0x0
  8019ee:	51                   	push   %ecx
  8019ef:	52                   	push   %edx
  8019f0:	ff 75 0c             	pushl  0xc(%ebp)
  8019f3:	50                   	push   %eax
  8019f4:	6a 00                	push   $0x0
  8019f6:	e8 b0 ff ff ff       	call   8019ab <syscall>
  8019fb:	83 c4 18             	add    $0x18,%esp
}
  8019fe:	90                   	nop
  8019ff:	c9                   	leave  
  801a00:	c3                   	ret    

00801a01 <sys_cgetc>:

int
sys_cgetc(void)
{
  801a01:	55                   	push   %ebp
  801a02:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801a04:	6a 00                	push   $0x0
  801a06:	6a 00                	push   $0x0
  801a08:	6a 00                	push   $0x0
  801a0a:	6a 00                	push   $0x0
  801a0c:	6a 00                	push   $0x0
  801a0e:	6a 02                	push   $0x2
  801a10:	e8 96 ff ff ff       	call   8019ab <syscall>
  801a15:	83 c4 18             	add    $0x18,%esp
}
  801a18:	c9                   	leave  
  801a19:	c3                   	ret    

00801a1a <sys_lock_cons>:

void sys_lock_cons(void)
{
  801a1a:	55                   	push   %ebp
  801a1b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801a1d:	6a 00                	push   $0x0
  801a1f:	6a 00                	push   $0x0
  801a21:	6a 00                	push   $0x0
  801a23:	6a 00                	push   $0x0
  801a25:	6a 00                	push   $0x0
  801a27:	6a 03                	push   $0x3
  801a29:	e8 7d ff ff ff       	call   8019ab <syscall>
  801a2e:	83 c4 18             	add    $0x18,%esp
}
  801a31:	90                   	nop
  801a32:	c9                   	leave  
  801a33:	c3                   	ret    

00801a34 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801a34:	55                   	push   %ebp
  801a35:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801a37:	6a 00                	push   $0x0
  801a39:	6a 00                	push   $0x0
  801a3b:	6a 00                	push   $0x0
  801a3d:	6a 00                	push   $0x0
  801a3f:	6a 00                	push   $0x0
  801a41:	6a 04                	push   $0x4
  801a43:	e8 63 ff ff ff       	call   8019ab <syscall>
  801a48:	83 c4 18             	add    $0x18,%esp
}
  801a4b:	90                   	nop
  801a4c:	c9                   	leave  
  801a4d:	c3                   	ret    

00801a4e <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801a4e:	55                   	push   %ebp
  801a4f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801a51:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a54:	8b 45 08             	mov    0x8(%ebp),%eax
  801a57:	6a 00                	push   $0x0
  801a59:	6a 00                	push   $0x0
  801a5b:	6a 00                	push   $0x0
  801a5d:	52                   	push   %edx
  801a5e:	50                   	push   %eax
  801a5f:	6a 08                	push   $0x8
  801a61:	e8 45 ff ff ff       	call   8019ab <syscall>
  801a66:	83 c4 18             	add    $0x18,%esp
}
  801a69:	c9                   	leave  
  801a6a:	c3                   	ret    

00801a6b <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801a6b:	55                   	push   %ebp
  801a6c:	89 e5                	mov    %esp,%ebp
  801a6e:	56                   	push   %esi
  801a6f:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801a70:	8b 75 18             	mov    0x18(%ebp),%esi
  801a73:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801a76:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801a79:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a7c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a7f:	56                   	push   %esi
  801a80:	53                   	push   %ebx
  801a81:	51                   	push   %ecx
  801a82:	52                   	push   %edx
  801a83:	50                   	push   %eax
  801a84:	6a 09                	push   $0x9
  801a86:	e8 20 ff ff ff       	call   8019ab <syscall>
  801a8b:	83 c4 18             	add    $0x18,%esp
}
  801a8e:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801a91:	5b                   	pop    %ebx
  801a92:	5e                   	pop    %esi
  801a93:	5d                   	pop    %ebp
  801a94:	c3                   	ret    

00801a95 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801a95:	55                   	push   %ebp
  801a96:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801a98:	6a 00                	push   $0x0
  801a9a:	6a 00                	push   $0x0
  801a9c:	6a 00                	push   $0x0
  801a9e:	6a 00                	push   $0x0
  801aa0:	ff 75 08             	pushl  0x8(%ebp)
  801aa3:	6a 0a                	push   $0xa
  801aa5:	e8 01 ff ff ff       	call   8019ab <syscall>
  801aaa:	83 c4 18             	add    $0x18,%esp
}
  801aad:	c9                   	leave  
  801aae:	c3                   	ret    

00801aaf <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801aaf:	55                   	push   %ebp
  801ab0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801ab2:	6a 00                	push   $0x0
  801ab4:	6a 00                	push   $0x0
  801ab6:	6a 00                	push   $0x0
  801ab8:	ff 75 0c             	pushl  0xc(%ebp)
  801abb:	ff 75 08             	pushl  0x8(%ebp)
  801abe:	6a 0b                	push   $0xb
  801ac0:	e8 e6 fe ff ff       	call   8019ab <syscall>
  801ac5:	83 c4 18             	add    $0x18,%esp
}
  801ac8:	c9                   	leave  
  801ac9:	c3                   	ret    

00801aca <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801aca:	55                   	push   %ebp
  801acb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801acd:	6a 00                	push   $0x0
  801acf:	6a 00                	push   $0x0
  801ad1:	6a 00                	push   $0x0
  801ad3:	6a 00                	push   $0x0
  801ad5:	6a 00                	push   $0x0
  801ad7:	6a 0c                	push   $0xc
  801ad9:	e8 cd fe ff ff       	call   8019ab <syscall>
  801ade:	83 c4 18             	add    $0x18,%esp
}
  801ae1:	c9                   	leave  
  801ae2:	c3                   	ret    

00801ae3 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801ae3:	55                   	push   %ebp
  801ae4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801ae6:	6a 00                	push   $0x0
  801ae8:	6a 00                	push   $0x0
  801aea:	6a 00                	push   $0x0
  801aec:	6a 00                	push   $0x0
  801aee:	6a 00                	push   $0x0
  801af0:	6a 0d                	push   $0xd
  801af2:	e8 b4 fe ff ff       	call   8019ab <syscall>
  801af7:	83 c4 18             	add    $0x18,%esp
}
  801afa:	c9                   	leave  
  801afb:	c3                   	ret    

00801afc <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801afc:	55                   	push   %ebp
  801afd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801aff:	6a 00                	push   $0x0
  801b01:	6a 00                	push   $0x0
  801b03:	6a 00                	push   $0x0
  801b05:	6a 00                	push   $0x0
  801b07:	6a 00                	push   $0x0
  801b09:	6a 0e                	push   $0xe
  801b0b:	e8 9b fe ff ff       	call   8019ab <syscall>
  801b10:	83 c4 18             	add    $0x18,%esp
}
  801b13:	c9                   	leave  
  801b14:	c3                   	ret    

00801b15 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801b15:	55                   	push   %ebp
  801b16:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801b18:	6a 00                	push   $0x0
  801b1a:	6a 00                	push   $0x0
  801b1c:	6a 00                	push   $0x0
  801b1e:	6a 00                	push   $0x0
  801b20:	6a 00                	push   $0x0
  801b22:	6a 0f                	push   $0xf
  801b24:	e8 82 fe ff ff       	call   8019ab <syscall>
  801b29:	83 c4 18             	add    $0x18,%esp
}
  801b2c:	c9                   	leave  
  801b2d:	c3                   	ret    

00801b2e <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801b2e:	55                   	push   %ebp
  801b2f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801b31:	6a 00                	push   $0x0
  801b33:	6a 00                	push   $0x0
  801b35:	6a 00                	push   $0x0
  801b37:	6a 00                	push   $0x0
  801b39:	ff 75 08             	pushl  0x8(%ebp)
  801b3c:	6a 10                	push   $0x10
  801b3e:	e8 68 fe ff ff       	call   8019ab <syscall>
  801b43:	83 c4 18             	add    $0x18,%esp
}
  801b46:	c9                   	leave  
  801b47:	c3                   	ret    

00801b48 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801b48:	55                   	push   %ebp
  801b49:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801b4b:	6a 00                	push   $0x0
  801b4d:	6a 00                	push   $0x0
  801b4f:	6a 00                	push   $0x0
  801b51:	6a 00                	push   $0x0
  801b53:	6a 00                	push   $0x0
  801b55:	6a 11                	push   $0x11
  801b57:	e8 4f fe ff ff       	call   8019ab <syscall>
  801b5c:	83 c4 18             	add    $0x18,%esp
}
  801b5f:	90                   	nop
  801b60:	c9                   	leave  
  801b61:	c3                   	ret    

00801b62 <sys_cputc>:

void
sys_cputc(const char c)
{
  801b62:	55                   	push   %ebp
  801b63:	89 e5                	mov    %esp,%ebp
  801b65:	83 ec 04             	sub    $0x4,%esp
  801b68:	8b 45 08             	mov    0x8(%ebp),%eax
  801b6b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801b6e:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801b72:	6a 00                	push   $0x0
  801b74:	6a 00                	push   $0x0
  801b76:	6a 00                	push   $0x0
  801b78:	6a 00                	push   $0x0
  801b7a:	50                   	push   %eax
  801b7b:	6a 01                	push   $0x1
  801b7d:	e8 29 fe ff ff       	call   8019ab <syscall>
  801b82:	83 c4 18             	add    $0x18,%esp
}
  801b85:	90                   	nop
  801b86:	c9                   	leave  
  801b87:	c3                   	ret    

00801b88 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801b88:	55                   	push   %ebp
  801b89:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801b8b:	6a 00                	push   $0x0
  801b8d:	6a 00                	push   $0x0
  801b8f:	6a 00                	push   $0x0
  801b91:	6a 00                	push   $0x0
  801b93:	6a 00                	push   $0x0
  801b95:	6a 14                	push   $0x14
  801b97:	e8 0f fe ff ff       	call   8019ab <syscall>
  801b9c:	83 c4 18             	add    $0x18,%esp
}
  801b9f:	90                   	nop
  801ba0:	c9                   	leave  
  801ba1:	c3                   	ret    

00801ba2 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801ba2:	55                   	push   %ebp
  801ba3:	89 e5                	mov    %esp,%ebp
  801ba5:	83 ec 04             	sub    $0x4,%esp
  801ba8:	8b 45 10             	mov    0x10(%ebp),%eax
  801bab:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801bae:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801bb1:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801bb5:	8b 45 08             	mov    0x8(%ebp),%eax
  801bb8:	6a 00                	push   $0x0
  801bba:	51                   	push   %ecx
  801bbb:	52                   	push   %edx
  801bbc:	ff 75 0c             	pushl  0xc(%ebp)
  801bbf:	50                   	push   %eax
  801bc0:	6a 15                	push   $0x15
  801bc2:	e8 e4 fd ff ff       	call   8019ab <syscall>
  801bc7:	83 c4 18             	add    $0x18,%esp
}
  801bca:	c9                   	leave  
  801bcb:	c3                   	ret    

00801bcc <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801bcc:	55                   	push   %ebp
  801bcd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801bcf:	8b 55 10             	mov    0x10(%ebp),%edx
  801bd2:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bd5:	6a 00                	push   $0x0
  801bd7:	6a 00                	push   $0x0
  801bd9:	52                   	push   %edx
  801bda:	50                   	push   %eax
  801bdb:	ff 75 08             	pushl  0x8(%ebp)
  801bde:	6a 16                	push   $0x16
  801be0:	e8 c6 fd ff ff       	call   8019ab <syscall>
  801be5:	83 c4 18             	add    $0x18,%esp
}
  801be8:	c9                   	leave  
  801be9:	c3                   	ret    

00801bea <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801bea:	55                   	push   %ebp
  801beb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801bed:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bf0:	8b 45 08             	mov    0x8(%ebp),%eax
  801bf3:	6a 00                	push   $0x0
  801bf5:	6a 00                	push   $0x0
  801bf7:	6a 00                	push   $0x0
  801bf9:	52                   	push   %edx
  801bfa:	50                   	push   %eax
  801bfb:	6a 17                	push   $0x17
  801bfd:	e8 a9 fd ff ff       	call   8019ab <syscall>
  801c02:	83 c4 18             	add    $0x18,%esp
}
  801c05:	c9                   	leave  
  801c06:	c3                   	ret    

00801c07 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801c07:	55                   	push   %ebp
  801c08:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801c0a:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c0d:	8b 45 08             	mov    0x8(%ebp),%eax
  801c10:	6a 00                	push   $0x0
  801c12:	6a 00                	push   $0x0
  801c14:	6a 00                	push   $0x0
  801c16:	52                   	push   %edx
  801c17:	50                   	push   %eax
  801c18:	6a 18                	push   $0x18
  801c1a:	e8 8c fd ff ff       	call   8019ab <syscall>
  801c1f:	83 c4 18             	add    $0x18,%esp
}
  801c22:	c9                   	leave  
  801c23:	c3                   	ret    

00801c24 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801c24:	55                   	push   %ebp
  801c25:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801c27:	8b 45 08             	mov    0x8(%ebp),%eax
  801c2a:	6a 00                	push   $0x0
  801c2c:	ff 75 14             	pushl  0x14(%ebp)
  801c2f:	ff 75 10             	pushl  0x10(%ebp)
  801c32:	ff 75 0c             	pushl  0xc(%ebp)
  801c35:	50                   	push   %eax
  801c36:	6a 19                	push   $0x19
  801c38:	e8 6e fd ff ff       	call   8019ab <syscall>
  801c3d:	83 c4 18             	add    $0x18,%esp
}
  801c40:	c9                   	leave  
  801c41:	c3                   	ret    

00801c42 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801c42:	55                   	push   %ebp
  801c43:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801c45:	8b 45 08             	mov    0x8(%ebp),%eax
  801c48:	6a 00                	push   $0x0
  801c4a:	6a 00                	push   $0x0
  801c4c:	6a 00                	push   $0x0
  801c4e:	6a 00                	push   $0x0
  801c50:	50                   	push   %eax
  801c51:	6a 1a                	push   $0x1a
  801c53:	e8 53 fd ff ff       	call   8019ab <syscall>
  801c58:	83 c4 18             	add    $0x18,%esp
}
  801c5b:	90                   	nop
  801c5c:	c9                   	leave  
  801c5d:	c3                   	ret    

00801c5e <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801c5e:	55                   	push   %ebp
  801c5f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801c61:	8b 45 08             	mov    0x8(%ebp),%eax
  801c64:	6a 00                	push   $0x0
  801c66:	6a 00                	push   $0x0
  801c68:	6a 00                	push   $0x0
  801c6a:	6a 00                	push   $0x0
  801c6c:	50                   	push   %eax
  801c6d:	6a 1b                	push   $0x1b
  801c6f:	e8 37 fd ff ff       	call   8019ab <syscall>
  801c74:	83 c4 18             	add    $0x18,%esp
}
  801c77:	c9                   	leave  
  801c78:	c3                   	ret    

00801c79 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801c79:	55                   	push   %ebp
  801c7a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801c7c:	6a 00                	push   $0x0
  801c7e:	6a 00                	push   $0x0
  801c80:	6a 00                	push   $0x0
  801c82:	6a 00                	push   $0x0
  801c84:	6a 00                	push   $0x0
  801c86:	6a 05                	push   $0x5
  801c88:	e8 1e fd ff ff       	call   8019ab <syscall>
  801c8d:	83 c4 18             	add    $0x18,%esp
}
  801c90:	c9                   	leave  
  801c91:	c3                   	ret    

00801c92 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801c92:	55                   	push   %ebp
  801c93:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801c95:	6a 00                	push   $0x0
  801c97:	6a 00                	push   $0x0
  801c99:	6a 00                	push   $0x0
  801c9b:	6a 00                	push   $0x0
  801c9d:	6a 00                	push   $0x0
  801c9f:	6a 06                	push   $0x6
  801ca1:	e8 05 fd ff ff       	call   8019ab <syscall>
  801ca6:	83 c4 18             	add    $0x18,%esp
}
  801ca9:	c9                   	leave  
  801caa:	c3                   	ret    

00801cab <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801cab:	55                   	push   %ebp
  801cac:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801cae:	6a 00                	push   $0x0
  801cb0:	6a 00                	push   $0x0
  801cb2:	6a 00                	push   $0x0
  801cb4:	6a 00                	push   $0x0
  801cb6:	6a 00                	push   $0x0
  801cb8:	6a 07                	push   $0x7
  801cba:	e8 ec fc ff ff       	call   8019ab <syscall>
  801cbf:	83 c4 18             	add    $0x18,%esp
}
  801cc2:	c9                   	leave  
  801cc3:	c3                   	ret    

00801cc4 <sys_exit_env>:


void sys_exit_env(void)
{
  801cc4:	55                   	push   %ebp
  801cc5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801cc7:	6a 00                	push   $0x0
  801cc9:	6a 00                	push   $0x0
  801ccb:	6a 00                	push   $0x0
  801ccd:	6a 00                	push   $0x0
  801ccf:	6a 00                	push   $0x0
  801cd1:	6a 1c                	push   $0x1c
  801cd3:	e8 d3 fc ff ff       	call   8019ab <syscall>
  801cd8:	83 c4 18             	add    $0x18,%esp
}
  801cdb:	90                   	nop
  801cdc:	c9                   	leave  
  801cdd:	c3                   	ret    

00801cde <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801cde:	55                   	push   %ebp
  801cdf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801ce1:	6a 00                	push   $0x0
  801ce3:	6a 00                	push   $0x0
  801ce5:	ff 75 10             	pushl  0x10(%ebp)
  801ce8:	ff 75 0c             	pushl  0xc(%ebp)
  801ceb:	ff 75 08             	pushl  0x8(%ebp)
  801cee:	6a 13                	push   $0x13
  801cf0:	e8 b6 fc ff ff       	call   8019ab <syscall>
  801cf5:	83 c4 18             	add    $0x18,%esp
	return ;
  801cf8:	90                   	nop
}
  801cf9:	c9                   	leave  
  801cfa:	c3                   	ret    

00801cfb <sys_rcr2>:
uint32 sys_rcr2()
{
  801cfb:	55                   	push   %ebp
  801cfc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801cfe:	6a 00                	push   $0x0
  801d00:	6a 00                	push   $0x0
  801d02:	6a 00                	push   $0x0
  801d04:	6a 00                	push   $0x0
  801d06:	6a 00                	push   $0x0
  801d08:	6a 1e                	push   $0x1e
  801d0a:	e8 9c fc ff ff       	call   8019ab <syscall>
  801d0f:	83 c4 18             	add    $0x18,%esp
}
  801d12:	c9                   	leave  
  801d13:	c3                   	ret    

00801d14 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801d14:	55                   	push   %ebp
  801d15:	89 e5                	mov    %esp,%ebp
  801d17:	83 ec 04             	sub    $0x4,%esp
  801d1a:	8b 45 08             	mov    0x8(%ebp),%eax
  801d1d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801d20:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801d24:	6a 00                	push   $0x0
  801d26:	6a 00                	push   $0x0
  801d28:	6a 00                	push   $0x0
  801d2a:	6a 00                	push   $0x0
  801d2c:	50                   	push   %eax
  801d2d:	6a 1f                	push   $0x1f
  801d2f:	e8 77 fc ff ff       	call   8019ab <syscall>
  801d34:	83 c4 18             	add    $0x18,%esp
	return ;
  801d37:	90                   	nop
}
  801d38:	c9                   	leave  
  801d39:	c3                   	ret    

00801d3a <rsttst>:
void rsttst()
{
  801d3a:	55                   	push   %ebp
  801d3b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801d3d:	6a 00                	push   $0x0
  801d3f:	6a 00                	push   $0x0
  801d41:	6a 00                	push   $0x0
  801d43:	6a 00                	push   $0x0
  801d45:	6a 00                	push   $0x0
  801d47:	6a 21                	push   $0x21
  801d49:	e8 5d fc ff ff       	call   8019ab <syscall>
  801d4e:	83 c4 18             	add    $0x18,%esp
	return ;
  801d51:	90                   	nop
}
  801d52:	c9                   	leave  
  801d53:	c3                   	ret    

00801d54 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801d54:	55                   	push   %ebp
  801d55:	89 e5                	mov    %esp,%ebp
  801d57:	83 ec 04             	sub    $0x4,%esp
  801d5a:	8b 45 14             	mov    0x14(%ebp),%eax
  801d5d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801d60:	8b 55 18             	mov    0x18(%ebp),%edx
  801d63:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801d67:	52                   	push   %edx
  801d68:	50                   	push   %eax
  801d69:	ff 75 10             	pushl  0x10(%ebp)
  801d6c:	ff 75 0c             	pushl  0xc(%ebp)
  801d6f:	ff 75 08             	pushl  0x8(%ebp)
  801d72:	6a 20                	push   $0x20
  801d74:	e8 32 fc ff ff       	call   8019ab <syscall>
  801d79:	83 c4 18             	add    $0x18,%esp
	return ;
  801d7c:	90                   	nop
}
  801d7d:	c9                   	leave  
  801d7e:	c3                   	ret    

00801d7f <chktst>:
void chktst(uint32 n)
{
  801d7f:	55                   	push   %ebp
  801d80:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801d82:	6a 00                	push   $0x0
  801d84:	6a 00                	push   $0x0
  801d86:	6a 00                	push   $0x0
  801d88:	6a 00                	push   $0x0
  801d8a:	ff 75 08             	pushl  0x8(%ebp)
  801d8d:	6a 22                	push   $0x22
  801d8f:	e8 17 fc ff ff       	call   8019ab <syscall>
  801d94:	83 c4 18             	add    $0x18,%esp
	return ;
  801d97:	90                   	nop
}
  801d98:	c9                   	leave  
  801d99:	c3                   	ret    

00801d9a <inctst>:

void inctst()
{
  801d9a:	55                   	push   %ebp
  801d9b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801d9d:	6a 00                	push   $0x0
  801d9f:	6a 00                	push   $0x0
  801da1:	6a 00                	push   $0x0
  801da3:	6a 00                	push   $0x0
  801da5:	6a 00                	push   $0x0
  801da7:	6a 23                	push   $0x23
  801da9:	e8 fd fb ff ff       	call   8019ab <syscall>
  801dae:	83 c4 18             	add    $0x18,%esp
	return ;
  801db1:	90                   	nop
}
  801db2:	c9                   	leave  
  801db3:	c3                   	ret    

00801db4 <gettst>:
uint32 gettst()
{
  801db4:	55                   	push   %ebp
  801db5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801db7:	6a 00                	push   $0x0
  801db9:	6a 00                	push   $0x0
  801dbb:	6a 00                	push   $0x0
  801dbd:	6a 00                	push   $0x0
  801dbf:	6a 00                	push   $0x0
  801dc1:	6a 24                	push   $0x24
  801dc3:	e8 e3 fb ff ff       	call   8019ab <syscall>
  801dc8:	83 c4 18             	add    $0x18,%esp
}
  801dcb:	c9                   	leave  
  801dcc:	c3                   	ret    

00801dcd <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801dcd:	55                   	push   %ebp
  801dce:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801dd0:	6a 00                	push   $0x0
  801dd2:	6a 00                	push   $0x0
  801dd4:	6a 00                	push   $0x0
  801dd6:	6a 00                	push   $0x0
  801dd8:	6a 00                	push   $0x0
  801dda:	6a 25                	push   $0x25
  801ddc:	e8 ca fb ff ff       	call   8019ab <syscall>
  801de1:	83 c4 18             	add    $0x18,%esp
  801de4:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  801de9:	a1 48 40 80 00       	mov    0x804048,%eax
}
  801dee:	c9                   	leave  
  801def:	c3                   	ret    

00801df0 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801df0:	55                   	push   %ebp
  801df1:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801df3:	8b 45 08             	mov    0x8(%ebp),%eax
  801df6:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801dfb:	6a 00                	push   $0x0
  801dfd:	6a 00                	push   $0x0
  801dff:	6a 00                	push   $0x0
  801e01:	6a 00                	push   $0x0
  801e03:	ff 75 08             	pushl  0x8(%ebp)
  801e06:	6a 26                	push   $0x26
  801e08:	e8 9e fb ff ff       	call   8019ab <syscall>
  801e0d:	83 c4 18             	add    $0x18,%esp
	return ;
  801e10:	90                   	nop
}
  801e11:	c9                   	leave  
  801e12:	c3                   	ret    

00801e13 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801e13:	55                   	push   %ebp
  801e14:	89 e5                	mov    %esp,%ebp
  801e16:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801e17:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e1a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e1d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e20:	8b 45 08             	mov    0x8(%ebp),%eax
  801e23:	6a 00                	push   $0x0
  801e25:	53                   	push   %ebx
  801e26:	51                   	push   %ecx
  801e27:	52                   	push   %edx
  801e28:	50                   	push   %eax
  801e29:	6a 27                	push   $0x27
  801e2b:	e8 7b fb ff ff       	call   8019ab <syscall>
  801e30:	83 c4 18             	add    $0x18,%esp
}
  801e33:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801e36:	c9                   	leave  
  801e37:	c3                   	ret    

00801e38 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801e38:	55                   	push   %ebp
  801e39:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801e3b:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e3e:	8b 45 08             	mov    0x8(%ebp),%eax
  801e41:	6a 00                	push   $0x0
  801e43:	6a 00                	push   $0x0
  801e45:	6a 00                	push   $0x0
  801e47:	52                   	push   %edx
  801e48:	50                   	push   %eax
  801e49:	6a 28                	push   $0x28
  801e4b:	e8 5b fb ff ff       	call   8019ab <syscall>
  801e50:	83 c4 18             	add    $0x18,%esp
}
  801e53:	c9                   	leave  
  801e54:	c3                   	ret    

00801e55 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801e55:	55                   	push   %ebp
  801e56:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801e58:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801e5b:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e5e:	8b 45 08             	mov    0x8(%ebp),%eax
  801e61:	6a 00                	push   $0x0
  801e63:	51                   	push   %ecx
  801e64:	ff 75 10             	pushl  0x10(%ebp)
  801e67:	52                   	push   %edx
  801e68:	50                   	push   %eax
  801e69:	6a 29                	push   $0x29
  801e6b:	e8 3b fb ff ff       	call   8019ab <syscall>
  801e70:	83 c4 18             	add    $0x18,%esp
}
  801e73:	c9                   	leave  
  801e74:	c3                   	ret    

00801e75 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801e75:	55                   	push   %ebp
  801e76:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801e78:	6a 00                	push   $0x0
  801e7a:	6a 00                	push   $0x0
  801e7c:	ff 75 10             	pushl  0x10(%ebp)
  801e7f:	ff 75 0c             	pushl  0xc(%ebp)
  801e82:	ff 75 08             	pushl  0x8(%ebp)
  801e85:	6a 12                	push   $0x12
  801e87:	e8 1f fb ff ff       	call   8019ab <syscall>
  801e8c:	83 c4 18             	add    $0x18,%esp
	return ;
  801e8f:	90                   	nop
}
  801e90:	c9                   	leave  
  801e91:	c3                   	ret    

00801e92 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801e92:	55                   	push   %ebp
  801e93:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801e95:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e98:	8b 45 08             	mov    0x8(%ebp),%eax
  801e9b:	6a 00                	push   $0x0
  801e9d:	6a 00                	push   $0x0
  801e9f:	6a 00                	push   $0x0
  801ea1:	52                   	push   %edx
  801ea2:	50                   	push   %eax
  801ea3:	6a 2a                	push   $0x2a
  801ea5:	e8 01 fb ff ff       	call   8019ab <syscall>
  801eaa:	83 c4 18             	add    $0x18,%esp
	return;
  801ead:	90                   	nop
}
  801eae:	c9                   	leave  
  801eaf:	c3                   	ret    

00801eb0 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801eb0:	55                   	push   %ebp
  801eb1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801eb3:	6a 00                	push   $0x0
  801eb5:	6a 00                	push   $0x0
  801eb7:	6a 00                	push   $0x0
  801eb9:	6a 00                	push   $0x0
  801ebb:	6a 00                	push   $0x0
  801ebd:	6a 2b                	push   $0x2b
  801ebf:	e8 e7 fa ff ff       	call   8019ab <syscall>
  801ec4:	83 c4 18             	add    $0x18,%esp
}
  801ec7:	c9                   	leave  
  801ec8:	c3                   	ret    

00801ec9 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801ec9:	55                   	push   %ebp
  801eca:	89 e5                	mov    %esp,%ebp
  801ecc:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801ecf:	83 ec 04             	sub    $0x4,%esp
  801ed2:	68 68 2f 80 00       	push   $0x802f68
  801ed7:	68 0a 01 00 00       	push   $0x10a
  801edc:	68 78 2f 80 00       	push   $0x802f78
  801ee1:	e8 12 e9 ff ff       	call   8007f8 <_panic>

00801ee6 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801ee6:	55                   	push   %ebp
  801ee7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801ee9:	6a 00                	push   $0x0
  801eeb:	6a 00                	push   $0x0
  801eed:	6a 00                	push   $0x0
  801eef:	ff 75 0c             	pushl  0xc(%ebp)
  801ef2:	ff 75 08             	pushl  0x8(%ebp)
  801ef5:	6a 33                	push   $0x33
  801ef7:	e8 af fa ff ff       	call   8019ab <syscall>
  801efc:	83 c4 18             	add    $0x18,%esp
	return;
  801eff:	90                   	nop
}
  801f00:	c9                   	leave  
  801f01:	c3                   	ret    

00801f02 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801f02:	55                   	push   %ebp
  801f03:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801f05:	6a 00                	push   $0x0
  801f07:	6a 00                	push   $0x0
  801f09:	6a 00                	push   $0x0
  801f0b:	ff 75 0c             	pushl  0xc(%ebp)
  801f0e:	ff 75 08             	pushl  0x8(%ebp)
  801f11:	6a 34                	push   $0x34
  801f13:	e8 93 fa ff ff       	call   8019ab <syscall>
  801f18:	83 c4 18             	add    $0x18,%esp
	return ;
  801f1b:	90                   	nop
}
  801f1c:	c9                   	leave  
  801f1d:	c3                   	ret    

00801f1e <ipc_create_data_message>:
#include<inc/error.h>

/********************/
/*User IPC Functions*/
/********************/
int ipc_create_data_message(uint8 *data, uint16 length, struct Message *msg) {
  801f1e:	55                   	push   %ebp
  801f1f:	89 e5                	mov    %esp,%ebp
  801f21:	83 ec 14             	sub    $0x14,%esp
  801f24:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f27:	66 89 45 ec          	mov    %ax,-0x14(%ebp)
	//TODO: [PROJECT'26.IM#4] IPC#1 - [1] ipc_create_data_message
	//Your code is here
	//Comment the following line
	//panic("ipc_create_data_message() is not implemented yet...!!");
	//Note: msg is a return param (passed by reference)
	if(msg== NULL)return E_MB_OPER_FAILED;
  801f2b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801f2f:	75 07                	jne    801f38 <ipc_create_data_message+0x1a>
  801f31:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801f36:	eb 68                	jmp    801fa0 <ipc_create_data_message+0x82>
	if(length > MSG_MAX_SIZE) return E_MB_INV_MSG;
  801f38:	66 81 7d ec 80 00    	cmpw   $0x80,-0x14(%ebp)
  801f3e:	76 07                	jbe    801f47 <ipc_create_data_message+0x29>
  801f40:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  801f45:	eb 59                	jmp    801fa0 <ipc_create_data_message+0x82>
	if(length>0 && data==NULL) return E_MB_INV_MSG;
  801f47:	66 83 7d ec 00       	cmpw   $0x0,-0x14(%ebp)
  801f4c:	74 0d                	je     801f5b <ipc_create_data_message+0x3d>
  801f4e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801f52:	75 07                	jne    801f5b <ipc_create_data_message+0x3d>
  801f54:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  801f59:	eb 45                	jmp    801fa0 <ipc_create_data_message+0x82>
	msg->type =MSG_DATA;
  801f5b:	8b 45 10             	mov    0x10(%ebp),%eax
  801f5e:	c6 40 08 01          	movb   $0x1,0x8(%eax)
	msg->length = length;
  801f62:	8b 55 10             	mov    0x10(%ebp),%edx
  801f65:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f68:	66 89 82 89 00 00 00 	mov    %ax,0x89(%edx)
	for(int i =0; i<length;i++)msg->data[i]=data[i];
  801f6f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801f76:	eb 1a                	jmp    801f92 <ipc_create_data_message+0x74>
  801f78:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801f7b:	8b 45 08             	mov    0x8(%ebp),%eax
  801f7e:	01 d0                	add    %edx,%eax
  801f80:	8a 00                	mov    (%eax),%al
  801f82:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801f85:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801f88:	01 ca                	add    %ecx,%edx
  801f8a:	83 c2 09             	add    $0x9,%edx
  801f8d:	88 02                	mov    %al,(%edx)
  801f8f:	ff 45 fc             	incl   -0x4(%ebp)
  801f92:	0f b7 45 ec          	movzwl -0x14(%ebp),%eax
  801f96:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801f99:	7f dd                	jg     801f78 <ipc_create_data_message+0x5a>
	return 0;
  801f9b:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801fa0:	c9                   	leave  
  801fa1:	c3                   	ret    

00801fa2 <ipc_send>:


int ipc_send(uint32 destMailboxHandle, struct Message *msg) {
  801fa2:	55                   	push   %ebp
  801fa3:	89 e5                	mov    %esp,%ebp
  801fa5:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [4] ipc_send
	//Your code is here
	//Comment the following line
	//panic("ipc_send() is not implemented yet...!!");
	if(msg==NULL)return E_MB_OPER_FAILED;
  801fa8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801fac:	75 07                	jne    801fb5 <ipc_send+0x13>
  801fae:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801fb3:	eb 6b                	jmp    802020 <ipc_send+0x7e>
	if(msg->type==MSG_DATA && msg->length>MSG_MAX_SIZE) return E_MB_OPER_FAILED;
  801fb5:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fb8:	8a 40 08             	mov    0x8(%eax),%al
  801fbb:	3c 01                	cmp    $0x1,%al
  801fbd:	75 17                	jne    801fd6 <ipc_send+0x34>
  801fbf:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fc2:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801fc9:	66 3d 80 00          	cmp    $0x80,%ax
  801fcd:	76 07                	jbe    801fd6 <ipc_send+0x34>
  801fcf:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801fd4:	eb 4a                	jmp    802020 <ipc_send+0x7e>
	if(msg->senderID!=myEnv->env_id) return E_MB_OPER_FAILED;
  801fd6:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fd9:	8b 10                	mov    (%eax),%edx
  801fdb:	a1 20 40 80 00       	mov    0x804020,%eax
  801fe0:	8b 00                	mov    (%eax),%eax
  801fe2:	39 c2                	cmp    %eax,%edx
  801fe4:	74 07                	je     801fed <ipc_send+0x4b>
  801fe6:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801feb:	eb 33                	jmp    802020 <ipc_send+0x7e>
	int Elro;
	Elro=sys_ipc_send(destMailboxHandle,msg);
  801fed:	83 ec 08             	sub    $0x8,%esp
  801ff0:	ff 75 0c             	pushl  0xc(%ebp)
  801ff3:	ff 75 08             	pushl  0x8(%ebp)
  801ff6:	e8 f6 02 00 00       	call   8022f1 <sys_ipc_send>
  801ffb:	83 c4 10             	add    $0x10,%esp
  801ffe:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(Elro<0) panic("ipcSend failed");
  802001:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802005:	79 14                	jns    80201b <ipc_send+0x79>
  802007:	83 ec 04             	sub    $0x4,%esp
  80200a:	68 88 2f 80 00       	push   $0x802f88
  80200f:	6a 29                	push   $0x29
  802011:	68 97 2f 80 00       	push   $0x802f97
  802016:	e8 dd e7 ff ff       	call   8007f8 <_panic>
	return 0;
  80201b:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802020:	c9                   	leave  
  802021:	c3                   	ret    

00802022 <ipc_receive>:


int ipc_receive(uint32 srcMailboxHandle, struct Message *msg) {
  802022:	55                   	push   %ebp
  802023:	89 e5                	mov    %esp,%ebp
  802025:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [6] ipc_receive
	//Your code is here
	//Comment the following line
	//panic("ipc_receive() is not implemented yet...!!");
	if(msg == NULL)return E_MB_OPER_FAILED;
  802028:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80202c:	75 07                	jne    802035 <ipc_receive+0x13>
  80202e:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  802033:	eb 6d                	jmp    8020a2 <ipc_receive+0x80>
	if(msg->length>MSG_MAX_SIZE) return E_MB_OPER_FAILED;
  802035:	8b 45 0c             	mov    0xc(%ebp),%eax
  802038:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  80203f:	66 3d 80 00          	cmp    $0x80,%ax
  802043:	76 07                	jbe    80204c <ipc_receive+0x2a>
  802045:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80204a:	eb 56                	jmp    8020a2 <ipc_receive+0x80>
	if((msg->receiverID!= myEnv->env_id)&&(msg->receiverID!=UINT_MAX)) return E_MB_OPER_FAILED;
  80204c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80204f:	8b 50 04             	mov    0x4(%eax),%edx
  802052:	a1 20 40 80 00       	mov    0x804020,%eax
  802057:	8b 00                	mov    (%eax),%eax
  802059:	39 c2                	cmp    %eax,%edx
  80205b:	74 12                	je     80206f <ipc_receive+0x4d>
  80205d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802060:	8b 40 04             	mov    0x4(%eax),%eax
  802063:	83 f8 ff             	cmp    $0xffffffff,%eax
  802066:	74 07                	je     80206f <ipc_receive+0x4d>
  802068:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80206d:	eb 33                	jmp    8020a2 <ipc_receive+0x80>
	int Elroo;
	Elroo=sys_ipc_receive(srcMailboxHandle,msg);
  80206f:	83 ec 08             	sub    $0x8,%esp
  802072:	ff 75 0c             	pushl  0xc(%ebp)
  802075:	ff 75 08             	pushl  0x8(%ebp)
  802078:	e8 96 02 00 00       	call   802313 <sys_ipc_receive>
  80207d:	83 c4 10             	add    $0x10,%esp
  802080:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(Elroo < 0) panic("ipcReceive failed");
  802083:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802087:	79 14                	jns    80209d <ipc_receive+0x7b>
  802089:	83 ec 04             	sub    $0x4,%esp
  80208c:	68 a1 2f 80 00       	push   $0x802fa1
  802091:	6a 38                	push   $0x38
  802093:	68 97 2f 80 00       	push   $0x802f97
  802098:	e8 5b e7 ff ff       	call   8007f8 <_panic>
	return 0;
  80209d:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8020a2:	c9                   	leave  
  8020a3:	c3                   	ret    

008020a4 <ipc_broadcast>:

int ipc_broadcast(uint32 destMailboxHandle, struct Message *msg) {
  8020a4:	55                   	push   %ebp
  8020a5:	89 e5                	mov    %esp,%ebp
  8020a7:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#5] IPC#2 - [6] ipc_broadcast
	//Your code is here
	//Comment the following line
	//panic("ipc_broadcast() is not implemented yet...!!");
    if(msg==NULL || (msg->type==MSG_DATA && msg->length>MSG_MAX_SIZE)) return E_MB_OPER_FAILED;
  8020aa:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8020ae:	74 1a                	je     8020ca <ipc_broadcast+0x26>
  8020b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8020b3:	8a 40 08             	mov    0x8(%eax),%al
  8020b6:	3c 01                	cmp    $0x1,%al
  8020b8:	75 17                	jne    8020d1 <ipc_broadcast+0x2d>
  8020ba:	8b 45 0c             	mov    0xc(%ebp),%eax
  8020bd:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  8020c4:	66 3d 80 00          	cmp    $0x80,%ax
  8020c8:	76 07                	jbe    8020d1 <ipc_broadcast+0x2d>
  8020ca:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8020cf:	eb 53                	jmp    802124 <ipc_broadcast+0x80>
    if(msg->senderID!=myEnv->env_id || msg->receiverID!=UINT_MAX) return E_MB_OPER_FAILED;
  8020d1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8020d4:	8b 10                	mov    (%eax),%edx
  8020d6:	a1 20 40 80 00       	mov    0x804020,%eax
  8020db:	8b 00                	mov    (%eax),%eax
  8020dd:	39 c2                	cmp    %eax,%edx
  8020df:	75 0b                	jne    8020ec <ipc_broadcast+0x48>
  8020e1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8020e4:	8b 40 04             	mov    0x4(%eax),%eax
  8020e7:	83 f8 ff             	cmp    $0xffffffff,%eax
  8020ea:	74 07                	je     8020f3 <ipc_broadcast+0x4f>
  8020ec:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8020f1:	eb 31                	jmp    802124 <ipc_broadcast+0x80>
    int x=sys_ipc_broadcast(destMailboxHandle,msg);
  8020f3:	83 ec 08             	sub    $0x8,%esp
  8020f6:	ff 75 0c             	pushl  0xc(%ebp)
  8020f9:	ff 75 08             	pushl  0x8(%ebp)
  8020fc:	e8 34 02 00 00       	call   802335 <sys_ipc_broadcast>
  802101:	83 c4 10             	add    $0x10,%esp
  802104:	89 45 f4             	mov    %eax,-0xc(%ebp)
    if(x<0) panic("error in broadcast");
  802107:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80210b:	79 14                	jns    802121 <ipc_broadcast+0x7d>
  80210d:	83 ec 04             	sub    $0x4,%esp
  802110:	68 b3 2f 80 00       	push   $0x802fb3
  802115:	6a 44                	push   $0x44
  802117:	68 97 2f 80 00       	push   $0x802f97
  80211c:	e8 d7 e6 ff ff       	call   8007f8 <_panic>
    return x;
  802121:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802124:	c9                   	leave  
  802125:	c3                   	ret    

00802126 <ipc_create_mailbox>:
/******************************************************************************/
//TODO: [PROJECT'26.IM#5] IPC#2 - [0] GIVEN FUNCTIONS
int ipc_create_mailbox(char *mailboxName)
{
  802126:	55                   	push   %ebp
  802127:	89 e5                	mov    %esp,%ebp
  802129:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  80212c:	a1 20 40 80 00       	mov    0x804020,%eax
  802131:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  802137:	83 f8 20             	cmp    $0x20,%eax
  80213a:	75 21                	jne    80215d <ipc_create_mailbox+0x37>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't create more\n", myEnv->env_id);
  80213c:	a1 20 40 80 00       	mov    0x804020,%eax
  802141:	8b 00                	mov    (%eax),%eax
  802143:	83 ec 04             	sub    $0x4,%esp
  802146:	50                   	push   %eax
  802147:	68 c8 2f 80 00       	push   $0x802fc8
  80214c:	6a 7c                	push   $0x7c
  80214e:	e8 a0 e9 ff ff       	call   800af3 <cprintf_colored>
  802153:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  802156:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80215b:	eb 21                	jmp    80217e <ipc_create_mailbox+0x58>
	}
	//2. Call sys_ipc_create_mailbox()
	int ret = sys_ipc_create_mailbox(mailboxName);
  80215d:	83 ec 0c             	sub    $0xc,%esp
  802160:	ff 75 08             	pushl  0x8(%ebp)
  802163:	e8 48 01 00 00       	call   8022b0 <sys_ipc_create_mailbox>
  802168:	83 c4 10             	add    $0x10,%esp
  80216b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//3. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  80216e:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802172:	79 07                	jns    80217b <ipc_create_mailbox+0x55>
  802174:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  802179:	eb 03                	jmp    80217e <ipc_create_mailbox+0x58>
	return ret;
  80217b:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80217e:	c9                   	leave  
  80217f:	c3                   	ret    

00802180 <ipc_delete_mailbox>:
int ipc_delete_mailbox(uint32 mailboxHandle)
{
  802180:	55                   	push   %ebp
  802181:	89 e5                	mov    %esp,%ebp
  802183:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_delete_mailbox()
	int ret = sys_ipc_delete_mailbox(mailboxHandle);
  802186:	83 ec 0c             	sub    $0xc,%esp
  802189:	ff 75 08             	pushl  0x8(%ebp)
  80218c:	e8 40 01 00 00       	call   8022d1 <sys_ipc_delete_mailbox>
  802191:	83 c4 10             	add    $0x10,%esp
  802194:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  802197:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80219b:	79 07                	jns    8021a4 <ipc_delete_mailbox+0x24>
  80219d:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8021a2:	eb 05                	jmp    8021a9 <ipc_delete_mailbox+0x29>
	return 0;
  8021a4:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8021a9:	c9                   	leave  
  8021aa:	c3                   	ret    

008021ab <ipc_connect>:
int ipc_connect(uint32 ownerID, char *mailboxName, uint8 connectType)
{
  8021ab:	55                   	push   %ebp
  8021ac:	89 e5                	mov    %esp,%ebp
  8021ae:	83 ec 28             	sub    $0x28,%esp
  8021b1:	8b 45 10             	mov    0x10(%ebp),%eax
  8021b4:	88 45 e4             	mov    %al,-0x1c(%ebp)
	//panic("not implemented yet!");
	//1. If type = MB_OWNER, print error message and return E_MB_OPER_FAILED
	if (connectType == MB_OWNER)
  8021b7:	80 7d e4 01          	cmpb   $0x1,-0x1c(%ebp)
  8021bb:	75 21                	jne    8021de <ipc_connect+0x33>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] is already the owner of %x mailbox! can't connect to it\n", myEnv->env_id, mailboxName);
  8021bd:	a1 20 40 80 00       	mov    0x804020,%eax
  8021c2:	8b 00                	mov    (%eax),%eax
  8021c4:	ff 75 0c             	pushl  0xc(%ebp)
  8021c7:	50                   	push   %eax
  8021c8:	68 fc 2f 80 00       	push   $0x802ffc
  8021cd:	6a 7c                	push   $0x7c
  8021cf:	e8 1f e9 ff ff       	call   800af3 <cprintf_colored>
  8021d4:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  8021d7:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8021dc:	eb 5a                	jmp    802238 <ipc_connect+0x8d>
	}
	//2. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  8021de:	a1 20 40 80 00       	mov    0x804020,%eax
  8021e3:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  8021e9:	83 f8 20             	cmp    $0x20,%eax
  8021ec:	75 21                	jne    80220f <ipc_connect+0x64>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't connect more\n", myEnv->env_id);
  8021ee:	a1 20 40 80 00       	mov    0x804020,%eax
  8021f3:	8b 00                	mov    (%eax),%eax
  8021f5:	83 ec 04             	sub    $0x4,%esp
  8021f8:	50                   	push   %eax
  8021f9:	68 3c 30 80 00       	push   $0x80303c
  8021fe:	6a 7c                	push   $0x7c
  802200:	e8 ee e8 ff ff       	call   800af3 <cprintf_colored>
  802205:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  802208:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80220d:	eb 29                	jmp    802238 <ipc_connect+0x8d>
	}
	//3. Call sys_ipc_connect()
	int ret = sys_ipc_connect(ownerID, mailboxName, connectType);
  80220f:	0f b6 45 e4          	movzbl -0x1c(%ebp),%eax
  802213:	83 ec 04             	sub    $0x4,%esp
  802216:	50                   	push   %eax
  802217:	ff 75 0c             	pushl  0xc(%ebp)
  80221a:	ff 75 08             	pushl  0x8(%ebp)
  80221d:	e8 43 00 00 00       	call   802265 <sys_ipc_connect>
  802222:	83 c4 10             	add    $0x10,%esp
  802225:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//4. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  802228:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80222c:	79 07                	jns    802235 <ipc_connect+0x8a>
  80222e:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  802233:	eb 03                	jmp    802238 <ipc_connect+0x8d>
		return ret;
  802235:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802238:	c9                   	leave  
  802239:	c3                   	ret    

0080223a <ipc_disconnect>:

int ipc_disconnect(uint32 mailboxHandle)
{
  80223a:	55                   	push   %ebp
  80223b:	89 e5                	mov    %esp,%ebp
  80223d:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_disconnect()
	int ret = sys_ipc_disconnect(mailboxHandle);
  802240:	83 ec 0c             	sub    $0xc,%esp
  802243:	ff 75 08             	pushl  0x8(%ebp)
  802246:	e8 45 00 00 00       	call   802290 <sys_ipc_disconnect>
  80224b:	83 c4 10             	add    $0x10,%esp
  80224e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  802251:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802255:	79 07                	jns    80225e <ipc_disconnect+0x24>
  802257:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80225c:	eb 05                	jmp    802263 <ipc_disconnect+0x29>
	return 0;
  80225e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802263:	c9                   	leave  
  802264:	c3                   	ret    

00802265 <sys_ipc_connect>:

/***********************/
/*User IPC System Calls*/
/***********************/
int sys_ipc_connect(uint32 ownerID, char *mailboxName, uint8 type)
{
  802265:	55                   	push   %ebp
  802266:	89 e5                	mov    %esp,%ebp
  802268:	83 ec 18             	sub    $0x18,%esp
  80226b:	8b 45 10             	mov    0x10(%ebp),%eax
  80226e:	88 45 f4             	mov    %al,-0xc(%ebp)
	return syscall(SYS_ipc_connect, ownerID, (uint32)mailboxName, (uint32)type, 0, 0);
  802271:	0f b6 55 f4          	movzbl -0xc(%ebp),%edx
  802275:	8b 45 0c             	mov    0xc(%ebp),%eax
  802278:	83 ec 08             	sub    $0x8,%esp
  80227b:	6a 00                	push   $0x0
  80227d:	6a 00                	push   $0x0
  80227f:	52                   	push   %edx
  802280:	50                   	push   %eax
  802281:	ff 75 08             	pushl  0x8(%ebp)
  802284:	6a 2c                	push   $0x2c
  802286:	e8 20 f7 ff ff       	call   8019ab <syscall>
  80228b:	83 c4 20             	add    $0x20,%esp
}
  80228e:	c9                   	leave  
  80228f:	c3                   	ret    

00802290 <sys_ipc_disconnect>:
int sys_ipc_disconnect(uint32 mailboxHandle)
{
  802290:	55                   	push   %ebp
  802291:	89 e5                	mov    %esp,%ebp
  802293:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_disconnect, mailboxHandle, 0, 0, 0, 0);
  802296:	83 ec 08             	sub    $0x8,%esp
  802299:	6a 00                	push   $0x0
  80229b:	6a 00                	push   $0x0
  80229d:	6a 00                	push   $0x0
  80229f:	6a 00                	push   $0x0
  8022a1:	ff 75 08             	pushl  0x8(%ebp)
  8022a4:	6a 2d                	push   $0x2d
  8022a6:	e8 00 f7 ff ff       	call   8019ab <syscall>
  8022ab:	83 c4 20             	add    $0x20,%esp
}
  8022ae:	c9                   	leave  
  8022af:	c3                   	ret    

008022b0 <sys_ipc_create_mailbox>:
int sys_ipc_create_mailbox(char *mailboxName)
{
  8022b0:	55                   	push   %ebp
  8022b1:	89 e5                	mov    %esp,%ebp
  8022b3:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_create_mailbox, (uint32)mailboxName, 0, 0, 0, 0);
  8022b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8022b9:	83 ec 08             	sub    $0x8,%esp
  8022bc:	6a 00                	push   $0x0
  8022be:	6a 00                	push   $0x0
  8022c0:	6a 00                	push   $0x0
  8022c2:	6a 00                	push   $0x0
  8022c4:	50                   	push   %eax
  8022c5:	6a 2e                	push   $0x2e
  8022c7:	e8 df f6 ff ff       	call   8019ab <syscall>
  8022cc:	83 c4 20             	add    $0x20,%esp
}
  8022cf:	c9                   	leave  
  8022d0:	c3                   	ret    

008022d1 <sys_ipc_delete_mailbox>:
int sys_ipc_delete_mailbox(uint32 mailboxHandle)
{
  8022d1:	55                   	push   %ebp
  8022d2:	89 e5                	mov    %esp,%ebp
  8022d4:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_delete_mailbox, mailboxHandle, 0, 0, 0, 0);
  8022d7:	83 ec 08             	sub    $0x8,%esp
  8022da:	6a 00                	push   $0x0
  8022dc:	6a 00                	push   $0x0
  8022de:	6a 00                	push   $0x0
  8022e0:	6a 00                	push   $0x0
  8022e2:	ff 75 08             	pushl  0x8(%ebp)
  8022e5:	6a 2f                	push   $0x2f
  8022e7:	e8 bf f6 ff ff       	call   8019ab <syscall>
  8022ec:	83 c4 20             	add    $0x20,%esp
}
  8022ef:	c9                   	leave  
  8022f0:	c3                   	ret    

008022f1 <sys_ipc_send>:
int sys_ipc_send(uint32 destMailboxHandle, struct Message *msg)
{
  8022f1:	55                   	push   %ebp
  8022f2:	89 e5                	mov    %esp,%ebp
  8022f4:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_send, destMailboxHandle, (uint32)msg, 0, 0, 0);
  8022f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8022fa:	83 ec 08             	sub    $0x8,%esp
  8022fd:	6a 00                	push   $0x0
  8022ff:	6a 00                	push   $0x0
  802301:	6a 00                	push   $0x0
  802303:	50                   	push   %eax
  802304:	ff 75 08             	pushl  0x8(%ebp)
  802307:	6a 30                	push   $0x30
  802309:	e8 9d f6 ff ff       	call   8019ab <syscall>
  80230e:	83 c4 20             	add    $0x20,%esp
}
  802311:	c9                   	leave  
  802312:	c3                   	ret    

00802313 <sys_ipc_receive>:
int sys_ipc_receive(uint32 srcMailboxHandle, struct Message *msg)
{
  802313:	55                   	push   %ebp
  802314:	89 e5                	mov    %esp,%ebp
  802316:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_receive, srcMailboxHandle, (uint32)msg, 0, 0, 0);
  802319:	8b 45 0c             	mov    0xc(%ebp),%eax
  80231c:	83 ec 08             	sub    $0x8,%esp
  80231f:	6a 00                	push   $0x0
  802321:	6a 00                	push   $0x0
  802323:	6a 00                	push   $0x0
  802325:	50                   	push   %eax
  802326:	ff 75 08             	pushl  0x8(%ebp)
  802329:	6a 31                	push   $0x31
  80232b:	e8 7b f6 ff ff       	call   8019ab <syscall>
  802330:	83 c4 20             	add    $0x20,%esp
}
  802333:	c9                   	leave  
  802334:	c3                   	ret    

00802335 <sys_ipc_broadcast>:
int sys_ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  802335:	55                   	push   %ebp
  802336:	89 e5                	mov    %esp,%ebp
  802338:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_broadcast, destMailboxHandle, (uint32)msg, 0, 0, 0);
  80233b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80233e:	83 ec 08             	sub    $0x8,%esp
  802341:	6a 00                	push   $0x0
  802343:	6a 00                	push   $0x0
  802345:	6a 00                	push   $0x0
  802347:	50                   	push   %eax
  802348:	ff 75 08             	pushl  0x8(%ebp)
  80234b:	6a 32                	push   $0x32
  80234d:	e8 59 f6 ff ff       	call   8019ab <syscall>
  802352:	83 c4 20             	add    $0x20,%esp
}
  802355:	c9                   	leave  
  802356:	c3                   	ret    
  802357:	90                   	nop

00802358 <__udivdi3>:
  802358:	55                   	push   %ebp
  802359:	57                   	push   %edi
  80235a:	56                   	push   %esi
  80235b:	53                   	push   %ebx
  80235c:	83 ec 1c             	sub    $0x1c,%esp
  80235f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802363:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802367:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80236b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80236f:	89 ca                	mov    %ecx,%edx
  802371:	89 f8                	mov    %edi,%eax
  802373:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802377:	85 f6                	test   %esi,%esi
  802379:	75 2d                	jne    8023a8 <__udivdi3+0x50>
  80237b:	39 cf                	cmp    %ecx,%edi
  80237d:	77 65                	ja     8023e4 <__udivdi3+0x8c>
  80237f:	89 fd                	mov    %edi,%ebp
  802381:	85 ff                	test   %edi,%edi
  802383:	75 0b                	jne    802390 <__udivdi3+0x38>
  802385:	b8 01 00 00 00       	mov    $0x1,%eax
  80238a:	31 d2                	xor    %edx,%edx
  80238c:	f7 f7                	div    %edi
  80238e:	89 c5                	mov    %eax,%ebp
  802390:	31 d2                	xor    %edx,%edx
  802392:	89 c8                	mov    %ecx,%eax
  802394:	f7 f5                	div    %ebp
  802396:	89 c1                	mov    %eax,%ecx
  802398:	89 d8                	mov    %ebx,%eax
  80239a:	f7 f5                	div    %ebp
  80239c:	89 cf                	mov    %ecx,%edi
  80239e:	89 fa                	mov    %edi,%edx
  8023a0:	83 c4 1c             	add    $0x1c,%esp
  8023a3:	5b                   	pop    %ebx
  8023a4:	5e                   	pop    %esi
  8023a5:	5f                   	pop    %edi
  8023a6:	5d                   	pop    %ebp
  8023a7:	c3                   	ret    
  8023a8:	39 ce                	cmp    %ecx,%esi
  8023aa:	77 28                	ja     8023d4 <__udivdi3+0x7c>
  8023ac:	0f bd fe             	bsr    %esi,%edi
  8023af:	83 f7 1f             	xor    $0x1f,%edi
  8023b2:	75 40                	jne    8023f4 <__udivdi3+0x9c>
  8023b4:	39 ce                	cmp    %ecx,%esi
  8023b6:	72 0a                	jb     8023c2 <__udivdi3+0x6a>
  8023b8:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8023bc:	0f 87 9e 00 00 00    	ja     802460 <__udivdi3+0x108>
  8023c2:	b8 01 00 00 00       	mov    $0x1,%eax
  8023c7:	89 fa                	mov    %edi,%edx
  8023c9:	83 c4 1c             	add    $0x1c,%esp
  8023cc:	5b                   	pop    %ebx
  8023cd:	5e                   	pop    %esi
  8023ce:	5f                   	pop    %edi
  8023cf:	5d                   	pop    %ebp
  8023d0:	c3                   	ret    
  8023d1:	8d 76 00             	lea    0x0(%esi),%esi
  8023d4:	31 ff                	xor    %edi,%edi
  8023d6:	31 c0                	xor    %eax,%eax
  8023d8:	89 fa                	mov    %edi,%edx
  8023da:	83 c4 1c             	add    $0x1c,%esp
  8023dd:	5b                   	pop    %ebx
  8023de:	5e                   	pop    %esi
  8023df:	5f                   	pop    %edi
  8023e0:	5d                   	pop    %ebp
  8023e1:	c3                   	ret    
  8023e2:	66 90                	xchg   %ax,%ax
  8023e4:	89 d8                	mov    %ebx,%eax
  8023e6:	f7 f7                	div    %edi
  8023e8:	31 ff                	xor    %edi,%edi
  8023ea:	89 fa                	mov    %edi,%edx
  8023ec:	83 c4 1c             	add    $0x1c,%esp
  8023ef:	5b                   	pop    %ebx
  8023f0:	5e                   	pop    %esi
  8023f1:	5f                   	pop    %edi
  8023f2:	5d                   	pop    %ebp
  8023f3:	c3                   	ret    
  8023f4:	bd 20 00 00 00       	mov    $0x20,%ebp
  8023f9:	89 eb                	mov    %ebp,%ebx
  8023fb:	29 fb                	sub    %edi,%ebx
  8023fd:	89 f9                	mov    %edi,%ecx
  8023ff:	d3 e6                	shl    %cl,%esi
  802401:	89 c5                	mov    %eax,%ebp
  802403:	88 d9                	mov    %bl,%cl
  802405:	d3 ed                	shr    %cl,%ebp
  802407:	89 e9                	mov    %ebp,%ecx
  802409:	09 f1                	or     %esi,%ecx
  80240b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80240f:	89 f9                	mov    %edi,%ecx
  802411:	d3 e0                	shl    %cl,%eax
  802413:	89 c5                	mov    %eax,%ebp
  802415:	89 d6                	mov    %edx,%esi
  802417:	88 d9                	mov    %bl,%cl
  802419:	d3 ee                	shr    %cl,%esi
  80241b:	89 f9                	mov    %edi,%ecx
  80241d:	d3 e2                	shl    %cl,%edx
  80241f:	8b 44 24 08          	mov    0x8(%esp),%eax
  802423:	88 d9                	mov    %bl,%cl
  802425:	d3 e8                	shr    %cl,%eax
  802427:	09 c2                	or     %eax,%edx
  802429:	89 d0                	mov    %edx,%eax
  80242b:	89 f2                	mov    %esi,%edx
  80242d:	f7 74 24 0c          	divl   0xc(%esp)
  802431:	89 d6                	mov    %edx,%esi
  802433:	89 c3                	mov    %eax,%ebx
  802435:	f7 e5                	mul    %ebp
  802437:	39 d6                	cmp    %edx,%esi
  802439:	72 19                	jb     802454 <__udivdi3+0xfc>
  80243b:	74 0b                	je     802448 <__udivdi3+0xf0>
  80243d:	89 d8                	mov    %ebx,%eax
  80243f:	31 ff                	xor    %edi,%edi
  802441:	e9 58 ff ff ff       	jmp    80239e <__udivdi3+0x46>
  802446:	66 90                	xchg   %ax,%ax
  802448:	8b 54 24 08          	mov    0x8(%esp),%edx
  80244c:	89 f9                	mov    %edi,%ecx
  80244e:	d3 e2                	shl    %cl,%edx
  802450:	39 c2                	cmp    %eax,%edx
  802452:	73 e9                	jae    80243d <__udivdi3+0xe5>
  802454:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802457:	31 ff                	xor    %edi,%edi
  802459:	e9 40 ff ff ff       	jmp    80239e <__udivdi3+0x46>
  80245e:	66 90                	xchg   %ax,%ax
  802460:	31 c0                	xor    %eax,%eax
  802462:	e9 37 ff ff ff       	jmp    80239e <__udivdi3+0x46>
  802467:	90                   	nop

00802468 <__umoddi3>:
  802468:	55                   	push   %ebp
  802469:	57                   	push   %edi
  80246a:	56                   	push   %esi
  80246b:	53                   	push   %ebx
  80246c:	83 ec 1c             	sub    $0x1c,%esp
  80246f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802473:	8b 74 24 34          	mov    0x34(%esp),%esi
  802477:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80247b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80247f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802483:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802487:	89 f3                	mov    %esi,%ebx
  802489:	89 fa                	mov    %edi,%edx
  80248b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80248f:	89 34 24             	mov    %esi,(%esp)
  802492:	85 c0                	test   %eax,%eax
  802494:	75 1a                	jne    8024b0 <__umoddi3+0x48>
  802496:	39 f7                	cmp    %esi,%edi
  802498:	0f 86 a2 00 00 00    	jbe    802540 <__umoddi3+0xd8>
  80249e:	89 c8                	mov    %ecx,%eax
  8024a0:	89 f2                	mov    %esi,%edx
  8024a2:	f7 f7                	div    %edi
  8024a4:	89 d0                	mov    %edx,%eax
  8024a6:	31 d2                	xor    %edx,%edx
  8024a8:	83 c4 1c             	add    $0x1c,%esp
  8024ab:	5b                   	pop    %ebx
  8024ac:	5e                   	pop    %esi
  8024ad:	5f                   	pop    %edi
  8024ae:	5d                   	pop    %ebp
  8024af:	c3                   	ret    
  8024b0:	39 f0                	cmp    %esi,%eax
  8024b2:	0f 87 ac 00 00 00    	ja     802564 <__umoddi3+0xfc>
  8024b8:	0f bd e8             	bsr    %eax,%ebp
  8024bb:	83 f5 1f             	xor    $0x1f,%ebp
  8024be:	0f 84 ac 00 00 00    	je     802570 <__umoddi3+0x108>
  8024c4:	bf 20 00 00 00       	mov    $0x20,%edi
  8024c9:	29 ef                	sub    %ebp,%edi
  8024cb:	89 fe                	mov    %edi,%esi
  8024cd:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8024d1:	89 e9                	mov    %ebp,%ecx
  8024d3:	d3 e0                	shl    %cl,%eax
  8024d5:	89 d7                	mov    %edx,%edi
  8024d7:	89 f1                	mov    %esi,%ecx
  8024d9:	d3 ef                	shr    %cl,%edi
  8024db:	09 c7                	or     %eax,%edi
  8024dd:	89 e9                	mov    %ebp,%ecx
  8024df:	d3 e2                	shl    %cl,%edx
  8024e1:	89 14 24             	mov    %edx,(%esp)
  8024e4:	89 d8                	mov    %ebx,%eax
  8024e6:	d3 e0                	shl    %cl,%eax
  8024e8:	89 c2                	mov    %eax,%edx
  8024ea:	8b 44 24 08          	mov    0x8(%esp),%eax
  8024ee:	d3 e0                	shl    %cl,%eax
  8024f0:	89 44 24 04          	mov    %eax,0x4(%esp)
  8024f4:	8b 44 24 08          	mov    0x8(%esp),%eax
  8024f8:	89 f1                	mov    %esi,%ecx
  8024fa:	d3 e8                	shr    %cl,%eax
  8024fc:	09 d0                	or     %edx,%eax
  8024fe:	d3 eb                	shr    %cl,%ebx
  802500:	89 da                	mov    %ebx,%edx
  802502:	f7 f7                	div    %edi
  802504:	89 d3                	mov    %edx,%ebx
  802506:	f7 24 24             	mull   (%esp)
  802509:	89 c6                	mov    %eax,%esi
  80250b:	89 d1                	mov    %edx,%ecx
  80250d:	39 d3                	cmp    %edx,%ebx
  80250f:	0f 82 87 00 00 00    	jb     80259c <__umoddi3+0x134>
  802515:	0f 84 91 00 00 00    	je     8025ac <__umoddi3+0x144>
  80251b:	8b 54 24 04          	mov    0x4(%esp),%edx
  80251f:	29 f2                	sub    %esi,%edx
  802521:	19 cb                	sbb    %ecx,%ebx
  802523:	89 d8                	mov    %ebx,%eax
  802525:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802529:	d3 e0                	shl    %cl,%eax
  80252b:	89 e9                	mov    %ebp,%ecx
  80252d:	d3 ea                	shr    %cl,%edx
  80252f:	09 d0                	or     %edx,%eax
  802531:	89 e9                	mov    %ebp,%ecx
  802533:	d3 eb                	shr    %cl,%ebx
  802535:	89 da                	mov    %ebx,%edx
  802537:	83 c4 1c             	add    $0x1c,%esp
  80253a:	5b                   	pop    %ebx
  80253b:	5e                   	pop    %esi
  80253c:	5f                   	pop    %edi
  80253d:	5d                   	pop    %ebp
  80253e:	c3                   	ret    
  80253f:	90                   	nop
  802540:	89 fd                	mov    %edi,%ebp
  802542:	85 ff                	test   %edi,%edi
  802544:	75 0b                	jne    802551 <__umoddi3+0xe9>
  802546:	b8 01 00 00 00       	mov    $0x1,%eax
  80254b:	31 d2                	xor    %edx,%edx
  80254d:	f7 f7                	div    %edi
  80254f:	89 c5                	mov    %eax,%ebp
  802551:	89 f0                	mov    %esi,%eax
  802553:	31 d2                	xor    %edx,%edx
  802555:	f7 f5                	div    %ebp
  802557:	89 c8                	mov    %ecx,%eax
  802559:	f7 f5                	div    %ebp
  80255b:	89 d0                	mov    %edx,%eax
  80255d:	e9 44 ff ff ff       	jmp    8024a6 <__umoddi3+0x3e>
  802562:	66 90                	xchg   %ax,%ax
  802564:	89 c8                	mov    %ecx,%eax
  802566:	89 f2                	mov    %esi,%edx
  802568:	83 c4 1c             	add    $0x1c,%esp
  80256b:	5b                   	pop    %ebx
  80256c:	5e                   	pop    %esi
  80256d:	5f                   	pop    %edi
  80256e:	5d                   	pop    %ebp
  80256f:	c3                   	ret    
  802570:	3b 04 24             	cmp    (%esp),%eax
  802573:	72 06                	jb     80257b <__umoddi3+0x113>
  802575:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802579:	77 0f                	ja     80258a <__umoddi3+0x122>
  80257b:	89 f2                	mov    %esi,%edx
  80257d:	29 f9                	sub    %edi,%ecx
  80257f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802583:	89 14 24             	mov    %edx,(%esp)
  802586:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80258a:	8b 44 24 04          	mov    0x4(%esp),%eax
  80258e:	8b 14 24             	mov    (%esp),%edx
  802591:	83 c4 1c             	add    $0x1c,%esp
  802594:	5b                   	pop    %ebx
  802595:	5e                   	pop    %esi
  802596:	5f                   	pop    %edi
  802597:	5d                   	pop    %ebp
  802598:	c3                   	ret    
  802599:	8d 76 00             	lea    0x0(%esi),%esi
  80259c:	2b 04 24             	sub    (%esp),%eax
  80259f:	19 fa                	sbb    %edi,%edx
  8025a1:	89 d1                	mov    %edx,%ecx
  8025a3:	89 c6                	mov    %eax,%esi
  8025a5:	e9 71 ff ff ff       	jmp    80251b <__umoddi3+0xb3>
  8025aa:	66 90                	xchg   %ax,%ax
  8025ac:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8025b0:	72 ea                	jb     80259c <__umoddi3+0x134>
  8025b2:	89 d9                	mov    %ebx,%ecx
  8025b4:	e9 62 ff ff ff       	jmp    80251b <__umoddi3+0xb3>
