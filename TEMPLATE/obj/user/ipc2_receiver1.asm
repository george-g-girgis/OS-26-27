
obj/user/ipc2_receiver1:     file format elf32-i386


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
  800031:	e8 3a 03 00 00       	call   800370 <libmain>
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
  80003e:	81 ec bc 00 00 00    	sub    $0xbc,%esp
	printStats = 0;
  800044:	c7 05 00 30 80 00 00 	movl   $0x0,0x803000
  80004b:	00 00 00 

	int ret, expected;
	//Env ID
	int envID = myEnv->env_id;
  80004e:	a1 20 30 80 00       	mov    0x803020,%eax
  800053:	8b 00                	mov    (%eax),%eax
  800055:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	char myID[NAMELEN];
	ltostr(envID, myID);
  800058:	83 ec 08             	sub    $0x8,%esp
  80005b:	8d 85 7c ff ff ff    	lea    -0x84(%ebp),%eax
  800061:	50                   	push   %eax
  800062:	ff 75 d4             	pushl  -0x2c(%ebp)
  800065:	e8 7e 14 00 00       	call   8014e8 <ltostr>
  80006a:	83 c4 10             	add    $0x10,%esp

	//Connect to ALL four mailboxes from the parent
	int handleMBforAck = ipc_connect(myEnv->env_parent_id, "MBforAck", MB_RECEIVER);
  80006d:	a1 20 30 80 00       	mov    0x803020,%eax
  800072:	8b 40 04             	mov    0x4(%eax),%eax
  800075:	83 ec 04             	sub    $0x4,%esp
  800078:	6a 03                	push   $0x3
  80007a:	68 80 24 80 00       	push   $0x802480
  80007f:	50                   	push   %eax
  800080:	e8 d8 1f 00 00       	call   80205d <ipc_connect>
  800085:	83 c4 10             	add    $0x10,%esp
  800088:	89 45 d0             	mov    %eax,-0x30(%ebp)
	if (handleMBforAck < 0) panic ("Failed to connect to MBforAck") ;
  80008b:	83 7d d0 00          	cmpl   $0x0,-0x30(%ebp)
  80008f:	79 14                	jns    8000a5 <_main+0x6d>
  800091:	83 ec 04             	sub    $0x4,%esp
  800094:	68 89 24 80 00       	push   $0x802489
  800099:	6a 17                	push   $0x17
  80009b:	68 a7 24 80 00       	push   $0x8024a7
  8000a0:	e8 47 05 00 00       	call   8005ec <_panic>
	int handleMBforAll = ipc_connect(myEnv->env_parent_id, "MBforAll", MB_RECEIVER);
  8000a5:	a1 20 30 80 00       	mov    0x803020,%eax
  8000aa:	8b 40 04             	mov    0x4(%eax),%eax
  8000ad:	83 ec 04             	sub    $0x4,%esp
  8000b0:	6a 03                	push   $0x3
  8000b2:	68 bd 24 80 00       	push   $0x8024bd
  8000b7:	50                   	push   %eax
  8000b8:	e8 a0 1f 00 00       	call   80205d <ipc_connect>
  8000bd:	83 c4 10             	add    $0x10,%esp
  8000c0:	89 45 cc             	mov    %eax,-0x34(%ebp)
	if (handleMBforAll < 0) panic ("Failed to connect to MBforAll") ;
  8000c3:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  8000c7:	79 14                	jns    8000dd <_main+0xa5>
  8000c9:	83 ec 04             	sub    $0x4,%esp
  8000cc:	68 c6 24 80 00       	push   $0x8024c6
  8000d1:	6a 19                	push   $0x19
  8000d3:	68 a7 24 80 00       	push   $0x8024a7
  8000d8:	e8 0f 05 00 00       	call   8005ec <_panic>
	int handleMBforEven = ipc_connect(myEnv->env_parent_id, "MBforEven", MB_RECEIVER);
  8000dd:	a1 20 30 80 00       	mov    0x803020,%eax
  8000e2:	8b 40 04             	mov    0x4(%eax),%eax
  8000e5:	83 ec 04             	sub    $0x4,%esp
  8000e8:	6a 03                	push   $0x3
  8000ea:	68 e4 24 80 00       	push   $0x8024e4
  8000ef:	50                   	push   %eax
  8000f0:	e8 68 1f 00 00       	call   80205d <ipc_connect>
  8000f5:	83 c4 10             	add    $0x10,%esp
  8000f8:	89 45 c8             	mov    %eax,-0x38(%ebp)
	if (handleMBforEven < 0) panic ("Failed to connect to MBforEven") ;
  8000fb:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8000ff:	79 14                	jns    800115 <_main+0xdd>
  800101:	83 ec 04             	sub    $0x4,%esp
  800104:	68 f0 24 80 00       	push   $0x8024f0
  800109:	6a 1b                	push   $0x1b
  80010b:	68 a7 24 80 00       	push   $0x8024a7
  800110:	e8 d7 04 00 00       	call   8005ec <_panic>
	int handleMBforOdd = ipc_connect(myEnv->env_parent_id, "MBforOdd", MB_RECEIVER);
  800115:	a1 20 30 80 00       	mov    0x803020,%eax
  80011a:	8b 40 04             	mov    0x4(%eax),%eax
  80011d:	83 ec 04             	sub    $0x4,%esp
  800120:	6a 03                	push   $0x3
  800122:	68 0f 25 80 00       	push   $0x80250f
  800127:	50                   	push   %eax
  800128:	e8 30 1f 00 00       	call   80205d <ipc_connect>
  80012d:	83 c4 10             	add    $0x10,%esp
  800130:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	if (handleMBforOdd < 0) panic ("Failed to connect to MBforOdd") ;
  800133:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  800137:	79 14                	jns    80014d <_main+0x115>
  800139:	83 ec 04             	sub    $0x4,%esp
  80013c:	68 18 25 80 00       	push   $0x802518
  800141:	6a 1d                	push   $0x1d
  800143:	68 a7 24 80 00       	push   $0x8024a7
  800148:	e8 9f 04 00 00       	call   8005ec <_panic>

	//Check the number of handles inside the env
	int numOfHandles = LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) ;
  80014d:	a1 20 30 80 00       	mov    0x803020,%eax
  800152:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  800158:	89 45 c0             	mov    %eax,-0x40(%ebp)
	expected = 4;
  80015b:	c7 45 bc 04 00 00 00 	movl   $0x4,-0x44(%ebp)
	if (numOfHandles != expected)
  800162:	8b 45 c0             	mov    -0x40(%ebp),%eax
  800165:	3b 45 bc             	cmp    -0x44(%ebp),%eax
  800168:	74 1a                	je     800184 <_main+0x14c>
		panic("Invalid number of handles! Expected = %d, Actual = %d", expected, numOfHandles);
  80016a:	83 ec 0c             	sub    $0xc,%esp
  80016d:	ff 75 c0             	pushl  -0x40(%ebp)
  800170:	ff 75 bc             	pushl  -0x44(%ebp)
  800173:	68 38 25 80 00       	push   $0x802538
  800178:	6a 23                	push   $0x23
  80017a:	68 a7 24 80 00       	push   $0x8024a7
  80017f:	e8 68 04 00 00       	call   8005ec <_panic>

	int numOfSenders = 0;
  800184:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	int numOfReceivers = 0;
  80018b:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	for (int i = 0; i < MB_MAX_HANDLES; ++i)
  800192:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
  800199:	eb 4b                	jmp    8001e6 <_main+0x1ae>
	{
		if (myEnv->__mbhs__[i].connectionType == MB_SENDER) numOfSenders++;
  80019b:	8b 0d 20 30 80 00    	mov    0x803020,%ecx
  8001a1:	8b 55 dc             	mov    -0x24(%ebp),%edx
  8001a4:	89 d0                	mov    %edx,%eax
  8001a6:	01 c0                	add    %eax,%eax
  8001a8:	01 d0                	add    %edx,%eax
  8001aa:	c1 e0 02             	shl    $0x2,%eax
  8001ad:	01 d0                	add    %edx,%eax
  8001af:	01 c8                	add    %ecx,%eax
  8001b1:	05 a0 0f 00 00       	add    $0xfa0,%eax
  8001b6:	8a 00                	mov    (%eax),%al
  8001b8:	3c 02                	cmp    $0x2,%al
  8001ba:	75 03                	jne    8001bf <_main+0x187>
  8001bc:	ff 45 e4             	incl   -0x1c(%ebp)
		if (myEnv->__mbhs__[i].connectionType == MB_RECEIVER) numOfReceivers++;
  8001bf:	8b 0d 20 30 80 00    	mov    0x803020,%ecx
  8001c5:	8b 55 dc             	mov    -0x24(%ebp),%edx
  8001c8:	89 d0                	mov    %edx,%eax
  8001ca:	01 c0                	add    %eax,%eax
  8001cc:	01 d0                	add    %edx,%eax
  8001ce:	c1 e0 02             	shl    $0x2,%eax
  8001d1:	01 d0                	add    %edx,%eax
  8001d3:	01 c8                	add    %ecx,%eax
  8001d5:	05 a0 0f 00 00       	add    $0xfa0,%eax
  8001da:	8a 00                	mov    (%eax),%al
  8001dc:	3c 03                	cmp    $0x3,%al
  8001de:	75 03                	jne    8001e3 <_main+0x1ab>
  8001e0:	ff 45 e0             	incl   -0x20(%ebp)
	if (numOfHandles != expected)
		panic("Invalid number of handles! Expected = %d, Actual = %d", expected, numOfHandles);

	int numOfSenders = 0;
	int numOfReceivers = 0;
	for (int i = 0; i < MB_MAX_HANDLES; ++i)
  8001e3:	ff 45 dc             	incl   -0x24(%ebp)
  8001e6:	83 7d dc 1f          	cmpl   $0x1f,-0x24(%ebp)
  8001ea:	7e af                	jle    80019b <_main+0x163>
	{
		if (myEnv->__mbhs__[i].connectionType == MB_SENDER) numOfSenders++;
		if (myEnv->__mbhs__[i].connectionType == MB_RECEIVER) numOfReceivers++;
	}
	if (numOfSenders != 0 || numOfReceivers != 4)
  8001ec:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8001f0:	75 06                	jne    8001f8 <_main+0x1c0>
  8001f2:	83 7d e0 04          	cmpl   $0x4,-0x20(%ebp)
  8001f6:	74 14                	je     80020c <_main+0x1d4>
		panic("Unexpected number of senders/receivers handles");
  8001f8:	83 ec 04             	sub    $0x4,%esp
  8001fb:	68 70 25 80 00       	push   $0x802570
  800200:	6a 2d                	push   $0x2d
  800202:	68 a7 24 80 00       	push   $0x8024a7
  800207:	e8 e0 03 00 00       	call   8005ec <_panic>

	//Acknowledge the parent
	inctst();
  80020c:	e8 7d 19 00 00       	call   801b8e <inctst>

	//Wait for a ack signal from the master
	char ackCmd[NAMELEN] = "__IsProcStopped__";
  800211:	8d 85 3c ff ff ff    	lea    -0xc4(%ebp),%eax
  800217:	bb 9f 25 80 00       	mov    $0x80259f,%ebx
  80021c:	ba 12 00 00 00       	mov    $0x12,%edx
  800221:	89 c7                	mov    %eax,%edi
  800223:	89 de                	mov    %ebx,%esi
  800225:	89 d1                	mov    %edx,%ecx
  800227:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800229:	8d 95 4e ff ff ff    	lea    -0xb2(%ebp),%edx
  80022f:	b9 2e 00 00 00       	mov    $0x2e,%ecx
  800234:	b0 00                	mov    $0x0,%al
  800236:	89 d7                	mov    %edx,%edi
  800238:	f3 aa                	rep stos %al,%es:(%edi)
	int response = 0;
  80023a:	c7 85 38 ff ff ff 00 	movl   $0x0,-0xc8(%ebp)
  800241:	00 00 00 
	while (!response)
  800244:	eb 29                	jmp    80026f <_main+0x237>
	{
		sys_utilities(ackCmd, (uint32)&response);
  800246:	8d 85 38 ff ff ff    	lea    -0xc8(%ebp),%eax
  80024c:	83 ec 08             	sub    $0x8,%esp
  80024f:	50                   	push   %eax
  800250:	8d 85 3c ff ff ff    	lea    -0xc4(%ebp),%eax
  800256:	50                   	push   %eax
  800257:	e8 2a 1a 00 00       	call   801c86 <sys_utilities>
  80025c:	83 c4 10             	add    $0x10,%esp
		env_sleep(500);
  80025f:	83 ec 0c             	sub    $0xc,%esp
  800262:	68 f4 01 00 00       	push   $0x1f4
  800267:	e8 a6 1a 00 00       	call   801d12 <env_sleep>
  80026c:	83 c4 10             	add    $0x10,%esp
	inctst();

	//Wait for a ack signal from the master
	char ackCmd[NAMELEN] = "__IsProcStopped__";
	int response = 0;
	while (!response)
  80026f:	8b 85 38 ff ff ff    	mov    -0xc8(%ebp),%eax
  800275:	85 c0                	test   %eax,%eax
  800277:	74 cd                	je     800246 <_main+0x20e>
//		if (ret < 0) panic("Failed to receive a NULL message from the local mailbox");
//		if (msg.type != MSG_NULL) panic("Unexpected message! expected NULL msg from the parent");
//	}

	//Disconnect from the Even/Odd mailbox according to envID
	if (envID % 2 == 0)
  800279:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80027c:	83 e0 01             	and    $0x1,%eax
  80027f:	85 c0                	test   %eax,%eax
  800281:	75 11                	jne    800294 <_main+0x25c>
	{
		ipc_disconnect(handleMBforOdd);
  800283:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  800286:	83 ec 0c             	sub    $0xc,%esp
  800289:	50                   	push   %eax
  80028a:	e8 5d 1e 00 00       	call   8020ec <ipc_disconnect>
  80028f:	83 c4 10             	add    $0x10,%esp
  800292:	eb 0f                	jmp    8002a3 <_main+0x26b>
	}
	else
	{
		ipc_disconnect(handleMBforEven);
  800294:	8b 45 c8             	mov    -0x38(%ebp),%eax
  800297:	83 ec 0c             	sub    $0xc,%esp
  80029a:	50                   	push   %eax
  80029b:	e8 4c 1e 00 00       	call   8020ec <ipc_disconnect>
  8002a0:	83 c4 10             	add    $0x10,%esp
	}

	//Check the number of handles inside the env
	numOfHandles = LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) ;
  8002a3:	a1 20 30 80 00       	mov    0x803020,%eax
  8002a8:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  8002ae:	89 45 c0             	mov    %eax,-0x40(%ebp)
	expected = 3;
  8002b1:	c7 45 bc 03 00 00 00 	movl   $0x3,-0x44(%ebp)
	if (numOfHandles != expected)
  8002b8:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8002bb:	3b 45 bc             	cmp    -0x44(%ebp),%eax
  8002be:	74 1a                	je     8002da <_main+0x2a2>
		panic("Invalid number of handles! Expected = %d, Actual = %d", expected, numOfHandles);
  8002c0:	83 ec 0c             	sub    $0xc,%esp
  8002c3:	ff 75 c0             	pushl  -0x40(%ebp)
  8002c6:	ff 75 bc             	pushl  -0x44(%ebp)
  8002c9:	68 38 25 80 00       	push   $0x802538
  8002ce:	6a 52                	push   $0x52
  8002d0:	68 a7 24 80 00       	push   $0x8024a7
  8002d5:	e8 12 03 00 00       	call   8005ec <_panic>

	numOfSenders = 0;
  8002da:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	numOfReceivers = 0;
  8002e1:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	for (int i = 0; i < MB_MAX_HANDLES; ++i)
  8002e8:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  8002ef:	eb 4b                	jmp    80033c <_main+0x304>
	{
		if (myEnv->__mbhs__[i].connectionType == MB_SENDER) numOfSenders++;
  8002f1:	8b 0d 20 30 80 00    	mov    0x803020,%ecx
  8002f7:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8002fa:	89 d0                	mov    %edx,%eax
  8002fc:	01 c0                	add    %eax,%eax
  8002fe:	01 d0                	add    %edx,%eax
  800300:	c1 e0 02             	shl    $0x2,%eax
  800303:	01 d0                	add    %edx,%eax
  800305:	01 c8                	add    %ecx,%eax
  800307:	05 a0 0f 00 00       	add    $0xfa0,%eax
  80030c:	8a 00                	mov    (%eax),%al
  80030e:	3c 02                	cmp    $0x2,%al
  800310:	75 03                	jne    800315 <_main+0x2dd>
  800312:	ff 45 e4             	incl   -0x1c(%ebp)
		if (myEnv->__mbhs__[i].connectionType == MB_RECEIVER) numOfReceivers++;
  800315:	8b 0d 20 30 80 00    	mov    0x803020,%ecx
  80031b:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80031e:	89 d0                	mov    %edx,%eax
  800320:	01 c0                	add    %eax,%eax
  800322:	01 d0                	add    %edx,%eax
  800324:	c1 e0 02             	shl    $0x2,%eax
  800327:	01 d0                	add    %edx,%eax
  800329:	01 c8                	add    %ecx,%eax
  80032b:	05 a0 0f 00 00       	add    $0xfa0,%eax
  800330:	8a 00                	mov    (%eax),%al
  800332:	3c 03                	cmp    $0x3,%al
  800334:	75 03                	jne    800339 <_main+0x301>
  800336:	ff 45 e0             	incl   -0x20(%ebp)
	if (numOfHandles != expected)
		panic("Invalid number of handles! Expected = %d, Actual = %d", expected, numOfHandles);

	numOfSenders = 0;
	numOfReceivers = 0;
	for (int i = 0; i < MB_MAX_HANDLES; ++i)
  800339:	ff 45 d8             	incl   -0x28(%ebp)
  80033c:	83 7d d8 1f          	cmpl   $0x1f,-0x28(%ebp)
  800340:	7e af                	jle    8002f1 <_main+0x2b9>
	{
		if (myEnv->__mbhs__[i].connectionType == MB_SENDER) numOfSenders++;
		if (myEnv->__mbhs__[i].connectionType == MB_RECEIVER) numOfReceivers++;
	}
	if (numOfSenders != 0 || numOfReceivers != 3)
  800342:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800346:	75 06                	jne    80034e <_main+0x316>
  800348:	83 7d e0 03          	cmpl   $0x3,-0x20(%ebp)
  80034c:	74 14                	je     800362 <_main+0x32a>
		panic("Unexpected number of senders/receivers handles");
  80034e:	83 ec 04             	sub    $0x4,%esp
  800351:	68 70 25 80 00       	push   $0x802570
  800356:	6a 5c                	push   $0x5c
  800358:	68 a7 24 80 00       	push   $0x8024a7
  80035d:	e8 8a 02 00 00       	call   8005ec <_panic>

	//Acknowledge the parent
	inctst();
  800362:	e8 27 18 00 00       	call   801b8e <inctst>
}
  800367:	90                   	nop
  800368:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80036b:	5b                   	pop    %ebx
  80036c:	5e                   	pop    %esi
  80036d:	5f                   	pop    %edi
  80036e:	5d                   	pop    %ebp
  80036f:	c3                   	ret    

00800370 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800370:	55                   	push   %ebp
  800371:	89 e5                	mov    %esp,%ebp
  800373:	57                   	push   %edi
  800374:	56                   	push   %esi
  800375:	53                   	push   %ebx
  800376:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  80037c:	e8 05 17 00 00       	call   801a86 <sys_getenvindex>
  800381:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800384:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800387:	89 d0                	mov    %edx,%eax
  800389:	c1 e0 03             	shl    $0x3,%eax
  80038c:	01 d0                	add    %edx,%eax
  80038e:	c1 e0 05             	shl    $0x5,%eax
  800391:	01 d0                	add    %edx,%eax
  800393:	c1 e0 04             	shl    $0x4,%eax
  800396:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80039b:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8003a0:	a1 20 30 80 00       	mov    0x803020,%eax
  8003a5:	8a 40 10             	mov    0x10(%eax),%al
  8003a8:	84 c0                	test   %al,%al
  8003aa:	74 0d                	je     8003b9 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8003ac:	a1 20 30 80 00       	mov    0x803020,%eax
  8003b1:	83 c0 10             	add    $0x10,%eax
  8003b4:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8003b9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8003bd:	7e 0a                	jle    8003c9 <libmain+0x59>
		binaryname = argv[0];
  8003bf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003c2:	8b 00                	mov    (%eax),%eax
  8003c4:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  8003c9:	83 ec 08             	sub    $0x8,%esp
  8003cc:	ff 75 0c             	pushl  0xc(%ebp)
  8003cf:	ff 75 08             	pushl  0x8(%ebp)
  8003d2:	e8 61 fc ff ff       	call   800038 <_main>
  8003d7:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8003da:	a1 00 30 80 00       	mov    0x803000,%eax
  8003df:	85 c0                	test   %eax,%eax
  8003e1:	0f 84 d3 01 00 00    	je     8005ba <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8003e7:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8003ed:	bb 5b 27 80 00       	mov    $0x80275b,%ebx
  8003f2:	ba 0e 00 00 00       	mov    $0xe,%edx
  8003f7:	89 c7                	mov    %eax,%edi
  8003f9:	89 de                	mov    %ebx,%esi
  8003fb:	89 d1                	mov    %edx,%ecx
  8003fd:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8003ff:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800405:	b9 56 00 00 00       	mov    $0x56,%ecx
  80040a:	b0 00                	mov    $0x0,%al
  80040c:	89 d7                	mov    %edx,%edi
  80040e:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800410:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800417:	8d 45 d8             	lea    -0x28(%ebp),%eax
  80041a:	83 ec 08             	sub    $0x8,%esp
  80041d:	50                   	push   %eax
  80041e:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800424:	50                   	push   %eax
  800425:	e8 5c 18 00 00       	call   801c86 <sys_utilities>
  80042a:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80042d:	e8 dc 13 00 00       	call   80180e <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800432:	83 ec 0c             	sub    $0xc,%esp
  800435:	68 f8 25 80 00       	push   $0x8025f8
  80043a:	e8 7b 04 00 00       	call   8008ba <cprintf>
  80043f:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800442:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800445:	85 c0                	test   %eax,%eax
  800447:	74 58                	je     8004a1 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800449:	e8 56 18 00 00       	call   801ca4 <sys_get_optimal_num_faults>
  80044e:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800451:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800457:	bb bf 27 80 00       	mov    $0x8027bf,%ebx
  80045c:	ba 11 00 00 00       	mov    $0x11,%edx
  800461:	89 c7                	mov    %eax,%edi
  800463:	89 de                	mov    %ebx,%esi
  800465:	89 d1                	mov    %edx,%ecx
  800467:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800469:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80046c:	b9 53 00 00 00       	mov    $0x53,%ecx
  800471:	b0 00                	mov    $0x0,%al
  800473:	89 d7                	mov    %edx,%edi
  800475:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800477:	83 ec 08             	sub    $0x8,%esp
  80047a:	ff 75 dc             	pushl  -0x24(%ebp)
  80047d:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800483:	50                   	push   %eax
  800484:	e8 fd 17 00 00       	call   801c86 <sys_utilities>
  800489:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80048c:	83 ec 08             	sub    $0x8,%esp
  80048f:	ff 75 dc             	pushl  -0x24(%ebp)
  800492:	68 20 26 80 00       	push   $0x802620
  800497:	e8 1e 04 00 00       	call   8008ba <cprintf>
  80049c:	83 c4 10             	add    $0x10,%esp
  80049f:	eb 59                	jmp    8004fa <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8004a1:	a1 20 30 80 00       	mov    0x803020,%eax
  8004a6:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8004ac:	a1 20 30 80 00       	mov    0x803020,%eax
  8004b1:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8004b7:	83 ec 04             	sub    $0x4,%esp
  8004ba:	52                   	push   %edx
  8004bb:	50                   	push   %eax
  8004bc:	68 44 26 80 00       	push   $0x802644
  8004c1:	e8 f4 03 00 00       	call   8008ba <cprintf>
  8004c6:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8004c9:	a1 20 30 80 00       	mov    0x803020,%eax
  8004ce:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8004d4:	a1 20 30 80 00       	mov    0x803020,%eax
  8004d9:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8004df:	a1 20 30 80 00       	mov    0x803020,%eax
  8004e4:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8004ea:	51                   	push   %ecx
  8004eb:	52                   	push   %edx
  8004ec:	50                   	push   %eax
  8004ed:	68 70 26 80 00       	push   $0x802670
  8004f2:	e8 c3 03 00 00       	call   8008ba <cprintf>
  8004f7:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8004fa:	a1 20 30 80 00       	mov    0x803020,%eax
  8004ff:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800505:	83 ec 08             	sub    $0x8,%esp
  800508:	50                   	push   %eax
  800509:	68 cd 26 80 00       	push   $0x8026cd
  80050e:	e8 a7 03 00 00       	call   8008ba <cprintf>
  800513:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800516:	83 ec 0c             	sub    $0xc,%esp
  800519:	68 e6 26 80 00       	push   $0x8026e6
  80051e:	e8 97 03 00 00       	call   8008ba <cprintf>
  800523:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800526:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80052d:	eb 28                	jmp    800557 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80052f:	a1 20 30 80 00       	mov    0x803020,%eax
  800534:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800537:	81 c2 74 04 00 00    	add    $0x474,%edx
  80053d:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800540:	83 ec 04             	sub    $0x4,%esp
  800543:	50                   	push   %eax
  800544:	ff 75 e4             	pushl  -0x1c(%ebp)
  800547:	68 02 27 80 00       	push   $0x802702
  80054c:	e8 69 03 00 00       	call   8008ba <cprintf>
  800551:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800554:	ff 45 e4             	incl   -0x1c(%ebp)
  800557:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  80055b:	7e d2                	jle    80052f <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  80055d:	83 ec 0c             	sub    $0xc,%esp
  800560:	68 11 27 80 00       	push   $0x802711
  800565:	e8 50 03 00 00       	call   8008ba <cprintf>
  80056a:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  80056d:	a1 20 30 80 00       	mov    0x803020,%eax
  800572:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800578:	83 ec 08             	sub    $0x8,%esp
  80057b:	50                   	push   %eax
  80057c:	68 18 27 80 00       	push   $0x802718
  800581:	e8 34 03 00 00       	call   8008ba <cprintf>
  800586:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800589:	a1 20 30 80 00       	mov    0x803020,%eax
  80058e:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800594:	83 ec 08             	sub    $0x8,%esp
  800597:	50                   	push   %eax
  800598:	68 38 27 80 00       	push   $0x802738
  80059d:	e8 18 03 00 00       	call   8008ba <cprintf>
  8005a2:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8005a5:	83 ec 0c             	sub    $0xc,%esp
  8005a8:	68 f8 25 80 00       	push   $0x8025f8
  8005ad:	e8 08 03 00 00       	call   8008ba <cprintf>
  8005b2:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8005b5:	e8 6e 12 00 00       	call   801828 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8005ba:	e8 1f 00 00 00       	call   8005de <exit>
}
  8005bf:	90                   	nop
  8005c0:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8005c3:	5b                   	pop    %ebx
  8005c4:	5e                   	pop    %esi
  8005c5:	5f                   	pop    %edi
  8005c6:	5d                   	pop    %ebp
  8005c7:	c3                   	ret    

008005c8 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8005c8:	55                   	push   %ebp
  8005c9:	89 e5                	mov    %esp,%ebp
  8005cb:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8005ce:	83 ec 0c             	sub    $0xc,%esp
  8005d1:	6a 00                	push   $0x0
  8005d3:	e8 7a 14 00 00       	call   801a52 <sys_destroy_env>
  8005d8:	83 c4 10             	add    $0x10,%esp
}
  8005db:	90                   	nop
  8005dc:	c9                   	leave  
  8005dd:	c3                   	ret    

008005de <exit>:

void
exit(void)
{
  8005de:	55                   	push   %ebp
  8005df:	89 e5                	mov    %esp,%ebp
  8005e1:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8005e4:	e8 cf 14 00 00       	call   801ab8 <sys_exit_env>
}
  8005e9:	90                   	nop
  8005ea:	c9                   	leave  
  8005eb:	c3                   	ret    

008005ec <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8005ec:	55                   	push   %ebp
  8005ed:	89 e5                	mov    %esp,%ebp
  8005ef:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8005f2:	8d 45 10             	lea    0x10(%ebp),%eax
  8005f5:	83 c0 04             	add    $0x4,%eax
  8005f8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8005fb:	a1 28 31 80 00       	mov    0x803128,%eax
  800600:	85 c0                	test   %eax,%eax
  800602:	74 16                	je     80061a <_panic+0x2e>
		cprintf("%s: ", argv0);
  800604:	a1 28 31 80 00       	mov    0x803128,%eax
  800609:	83 ec 08             	sub    $0x8,%esp
  80060c:	50                   	push   %eax
  80060d:	68 24 28 80 00       	push   $0x802824
  800612:	e8 a3 02 00 00       	call   8008ba <cprintf>
  800617:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80061a:	a1 04 30 80 00       	mov    0x803004,%eax
  80061f:	83 ec 0c             	sub    $0xc,%esp
  800622:	ff 75 0c             	pushl  0xc(%ebp)
  800625:	ff 75 08             	pushl  0x8(%ebp)
  800628:	50                   	push   %eax
  800629:	68 2c 28 80 00       	push   $0x80282c
  80062e:	6a 74                	push   $0x74
  800630:	e8 b2 02 00 00       	call   8008e7 <cprintf_colored>
  800635:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800638:	8b 45 10             	mov    0x10(%ebp),%eax
  80063b:	83 ec 08             	sub    $0x8,%esp
  80063e:	ff 75 f4             	pushl  -0xc(%ebp)
  800641:	50                   	push   %eax
  800642:	e8 04 02 00 00       	call   80084b <vcprintf>
  800647:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80064a:	83 ec 08             	sub    $0x8,%esp
  80064d:	6a 00                	push   $0x0
  80064f:	68 54 28 80 00       	push   $0x802854
  800654:	e8 f2 01 00 00       	call   80084b <vcprintf>
  800659:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80065c:	e8 7d ff ff ff       	call   8005de <exit>

	// should not return here
	while (1) ;
  800661:	eb fe                	jmp    800661 <_panic+0x75>

00800663 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800663:	55                   	push   %ebp
  800664:	89 e5                	mov    %esp,%ebp
  800666:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800669:	a1 20 30 80 00       	mov    0x803020,%eax
  80066e:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800674:	8b 45 0c             	mov    0xc(%ebp),%eax
  800677:	39 c2                	cmp    %eax,%edx
  800679:	74 14                	je     80068f <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80067b:	83 ec 04             	sub    $0x4,%esp
  80067e:	68 58 28 80 00       	push   $0x802858
  800683:	6a 26                	push   $0x26
  800685:	68 a4 28 80 00       	push   $0x8028a4
  80068a:	e8 5d ff ff ff       	call   8005ec <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  80068f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800696:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80069d:	e9 c5 00 00 00       	jmp    800767 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8006a2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006a5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8006af:	01 d0                	add    %edx,%eax
  8006b1:	8b 00                	mov    (%eax),%eax
  8006b3:	85 c0                	test   %eax,%eax
  8006b5:	75 08                	jne    8006bf <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8006b7:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8006ba:	e9 a5 00 00 00       	jmp    800764 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8006bf:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006c6:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8006cd:	eb 69                	jmp    800738 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8006cf:	a1 20 30 80 00       	mov    0x803020,%eax
  8006d4:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8006da:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8006dd:	89 d0                	mov    %edx,%eax
  8006df:	01 c0                	add    %eax,%eax
  8006e1:	01 d0                	add    %edx,%eax
  8006e3:	c1 e0 03             	shl    $0x3,%eax
  8006e6:	01 c8                	add    %ecx,%eax
  8006e8:	8a 40 04             	mov    0x4(%eax),%al
  8006eb:	84 c0                	test   %al,%al
  8006ed:	75 46                	jne    800735 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8006ef:	a1 20 30 80 00       	mov    0x803020,%eax
  8006f4:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8006fa:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8006fd:	89 d0                	mov    %edx,%eax
  8006ff:	01 c0                	add    %eax,%eax
  800701:	01 d0                	add    %edx,%eax
  800703:	c1 e0 03             	shl    $0x3,%eax
  800706:	01 c8                	add    %ecx,%eax
  800708:	8b 00                	mov    (%eax),%eax
  80070a:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80070d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800710:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800715:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800717:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80071a:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800721:	8b 45 08             	mov    0x8(%ebp),%eax
  800724:	01 c8                	add    %ecx,%eax
  800726:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800728:	39 c2                	cmp    %eax,%edx
  80072a:	75 09                	jne    800735 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80072c:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800733:	eb 15                	jmp    80074a <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800735:	ff 45 e8             	incl   -0x18(%ebp)
  800738:	a1 20 30 80 00       	mov    0x803020,%eax
  80073d:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800743:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800746:	39 c2                	cmp    %eax,%edx
  800748:	77 85                	ja     8006cf <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80074a:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80074e:	75 14                	jne    800764 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800750:	83 ec 04             	sub    $0x4,%esp
  800753:	68 b0 28 80 00       	push   $0x8028b0
  800758:	6a 3a                	push   $0x3a
  80075a:	68 a4 28 80 00       	push   $0x8028a4
  80075f:	e8 88 fe ff ff       	call   8005ec <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800764:	ff 45 f0             	incl   -0x10(%ebp)
  800767:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80076a:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80076d:	0f 8c 2f ff ff ff    	jl     8006a2 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800773:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80077a:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800781:	eb 26                	jmp    8007a9 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800783:	a1 20 30 80 00       	mov    0x803020,%eax
  800788:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80078e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800791:	89 d0                	mov    %edx,%eax
  800793:	01 c0                	add    %eax,%eax
  800795:	01 d0                	add    %edx,%eax
  800797:	c1 e0 03             	shl    $0x3,%eax
  80079a:	01 c8                	add    %ecx,%eax
  80079c:	8a 40 04             	mov    0x4(%eax),%al
  80079f:	3c 01                	cmp    $0x1,%al
  8007a1:	75 03                	jne    8007a6 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8007a3:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8007a6:	ff 45 e0             	incl   -0x20(%ebp)
  8007a9:	a1 20 30 80 00       	mov    0x803020,%eax
  8007ae:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8007b4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8007b7:	39 c2                	cmp    %eax,%edx
  8007b9:	77 c8                	ja     800783 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8007bb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8007be:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8007c1:	74 14                	je     8007d7 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8007c3:	83 ec 04             	sub    $0x4,%esp
  8007c6:	68 04 29 80 00       	push   $0x802904
  8007cb:	6a 44                	push   $0x44
  8007cd:	68 a4 28 80 00       	push   $0x8028a4
  8007d2:	e8 15 fe ff ff       	call   8005ec <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8007d7:	90                   	nop
  8007d8:	c9                   	leave  
  8007d9:	c3                   	ret    

008007da <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8007da:	55                   	push   %ebp
  8007db:	89 e5                	mov    %esp,%ebp
  8007dd:	53                   	push   %ebx
  8007de:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8007e1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007e4:	8b 00                	mov    (%eax),%eax
  8007e6:	8d 48 01             	lea    0x1(%eax),%ecx
  8007e9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8007ec:	89 0a                	mov    %ecx,(%edx)
  8007ee:	8b 55 08             	mov    0x8(%ebp),%edx
  8007f1:	88 d1                	mov    %dl,%cl
  8007f3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8007f6:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8007fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007fd:	8b 00                	mov    (%eax),%eax
  8007ff:	3d ff 00 00 00       	cmp    $0xff,%eax
  800804:	75 30                	jne    800836 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800806:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  80080c:	a0 40 30 80 00       	mov    0x803040,%al
  800811:	0f b6 c0             	movzbl %al,%eax
  800814:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800817:	8b 09                	mov    (%ecx),%ecx
  800819:	89 cb                	mov    %ecx,%ebx
  80081b:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80081e:	83 c1 08             	add    $0x8,%ecx
  800821:	52                   	push   %edx
  800822:	50                   	push   %eax
  800823:	53                   	push   %ebx
  800824:	51                   	push   %ecx
  800825:	e8 a0 0f 00 00       	call   8017ca <sys_cputs>
  80082a:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80082d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800830:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800836:	8b 45 0c             	mov    0xc(%ebp),%eax
  800839:	8b 40 04             	mov    0x4(%eax),%eax
  80083c:	8d 50 01             	lea    0x1(%eax),%edx
  80083f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800842:	89 50 04             	mov    %edx,0x4(%eax)
}
  800845:	90                   	nop
  800846:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800849:	c9                   	leave  
  80084a:	c3                   	ret    

0080084b <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80084b:	55                   	push   %ebp
  80084c:	89 e5                	mov    %esp,%ebp
  80084e:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800854:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80085b:	00 00 00 
	b.cnt = 0;
  80085e:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800865:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800868:	ff 75 0c             	pushl  0xc(%ebp)
  80086b:	ff 75 08             	pushl  0x8(%ebp)
  80086e:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800874:	50                   	push   %eax
  800875:	68 da 07 80 00       	push   $0x8007da
  80087a:	e8 5a 02 00 00       	call   800ad9 <vprintfmt>
  80087f:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800882:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  800888:	a0 40 30 80 00       	mov    0x803040,%al
  80088d:	0f b6 c0             	movzbl %al,%eax
  800890:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800896:	52                   	push   %edx
  800897:	50                   	push   %eax
  800898:	51                   	push   %ecx
  800899:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80089f:	83 c0 08             	add    $0x8,%eax
  8008a2:	50                   	push   %eax
  8008a3:	e8 22 0f 00 00       	call   8017ca <sys_cputs>
  8008a8:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8008ab:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  8008b2:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8008b8:	c9                   	leave  
  8008b9:	c3                   	ret    

008008ba <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8008ba:	55                   	push   %ebp
  8008bb:	89 e5                	mov    %esp,%ebp
  8008bd:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8008c0:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  8008c7:	8d 45 0c             	lea    0xc(%ebp),%eax
  8008ca:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8008cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8008d0:	83 ec 08             	sub    $0x8,%esp
  8008d3:	ff 75 f4             	pushl  -0xc(%ebp)
  8008d6:	50                   	push   %eax
  8008d7:	e8 6f ff ff ff       	call   80084b <vcprintf>
  8008dc:	83 c4 10             	add    $0x10,%esp
  8008df:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8008e2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8008e5:	c9                   	leave  
  8008e6:	c3                   	ret    

008008e7 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8008e7:	55                   	push   %ebp
  8008e8:	89 e5                	mov    %esp,%ebp
  8008ea:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8008ed:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8008f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8008f7:	c1 e0 08             	shl    $0x8,%eax
  8008fa:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  8008ff:	8d 45 0c             	lea    0xc(%ebp),%eax
  800902:	83 c0 04             	add    $0x4,%eax
  800905:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800908:	8b 45 0c             	mov    0xc(%ebp),%eax
  80090b:	83 ec 08             	sub    $0x8,%esp
  80090e:	ff 75 f4             	pushl  -0xc(%ebp)
  800911:	50                   	push   %eax
  800912:	e8 34 ff ff ff       	call   80084b <vcprintf>
  800917:	83 c4 10             	add    $0x10,%esp
  80091a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80091d:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  800924:	07 00 00 

	return cnt;
  800927:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80092a:	c9                   	leave  
  80092b:	c3                   	ret    

0080092c <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80092c:	55                   	push   %ebp
  80092d:	89 e5                	mov    %esp,%ebp
  80092f:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800932:	e8 d7 0e 00 00       	call   80180e <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800937:	8d 45 0c             	lea    0xc(%ebp),%eax
  80093a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80093d:	8b 45 08             	mov    0x8(%ebp),%eax
  800940:	83 ec 08             	sub    $0x8,%esp
  800943:	ff 75 f4             	pushl  -0xc(%ebp)
  800946:	50                   	push   %eax
  800947:	e8 ff fe ff ff       	call   80084b <vcprintf>
  80094c:	83 c4 10             	add    $0x10,%esp
  80094f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800952:	e8 d1 0e 00 00       	call   801828 <sys_unlock_cons>
	return cnt;
  800957:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80095a:	c9                   	leave  
  80095b:	c3                   	ret    

0080095c <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80095c:	55                   	push   %ebp
  80095d:	89 e5                	mov    %esp,%ebp
  80095f:	53                   	push   %ebx
  800960:	83 ec 14             	sub    $0x14,%esp
  800963:	8b 45 10             	mov    0x10(%ebp),%eax
  800966:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800969:	8b 45 14             	mov    0x14(%ebp),%eax
  80096c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80096f:	8b 45 18             	mov    0x18(%ebp),%eax
  800972:	ba 00 00 00 00       	mov    $0x0,%edx
  800977:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80097a:	77 55                	ja     8009d1 <printnum+0x75>
  80097c:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80097f:	72 05                	jb     800986 <printnum+0x2a>
  800981:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800984:	77 4b                	ja     8009d1 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800986:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800989:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80098c:	8b 45 18             	mov    0x18(%ebp),%eax
  80098f:	ba 00 00 00 00       	mov    $0x0,%edx
  800994:	52                   	push   %edx
  800995:	50                   	push   %eax
  800996:	ff 75 f4             	pushl  -0xc(%ebp)
  800999:	ff 75 f0             	pushl  -0x10(%ebp)
  80099c:	e8 6b 18 00 00       	call   80220c <__udivdi3>
  8009a1:	83 c4 10             	add    $0x10,%esp
  8009a4:	83 ec 04             	sub    $0x4,%esp
  8009a7:	ff 75 20             	pushl  0x20(%ebp)
  8009aa:	53                   	push   %ebx
  8009ab:	ff 75 18             	pushl  0x18(%ebp)
  8009ae:	52                   	push   %edx
  8009af:	50                   	push   %eax
  8009b0:	ff 75 0c             	pushl  0xc(%ebp)
  8009b3:	ff 75 08             	pushl  0x8(%ebp)
  8009b6:	e8 a1 ff ff ff       	call   80095c <printnum>
  8009bb:	83 c4 20             	add    $0x20,%esp
  8009be:	eb 1a                	jmp    8009da <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8009c0:	83 ec 08             	sub    $0x8,%esp
  8009c3:	ff 75 0c             	pushl  0xc(%ebp)
  8009c6:	ff 75 20             	pushl  0x20(%ebp)
  8009c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8009cc:	ff d0                	call   *%eax
  8009ce:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8009d1:	ff 4d 1c             	decl   0x1c(%ebp)
  8009d4:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8009d8:	7f e6                	jg     8009c0 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8009da:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8009dd:	bb 00 00 00 00       	mov    $0x0,%ebx
  8009e2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009e5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8009e8:	53                   	push   %ebx
  8009e9:	51                   	push   %ecx
  8009ea:	52                   	push   %edx
  8009eb:	50                   	push   %eax
  8009ec:	e8 2b 19 00 00       	call   80231c <__umoddi3>
  8009f1:	83 c4 10             	add    $0x10,%esp
  8009f4:	05 74 2b 80 00       	add    $0x802b74,%eax
  8009f9:	8a 00                	mov    (%eax),%al
  8009fb:	0f be c0             	movsbl %al,%eax
  8009fe:	83 ec 08             	sub    $0x8,%esp
  800a01:	ff 75 0c             	pushl  0xc(%ebp)
  800a04:	50                   	push   %eax
  800a05:	8b 45 08             	mov    0x8(%ebp),%eax
  800a08:	ff d0                	call   *%eax
  800a0a:	83 c4 10             	add    $0x10,%esp
}
  800a0d:	90                   	nop
  800a0e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800a11:	c9                   	leave  
  800a12:	c3                   	ret    

00800a13 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800a13:	55                   	push   %ebp
  800a14:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800a16:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800a1a:	7e 1c                	jle    800a38 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800a1c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a1f:	8b 00                	mov    (%eax),%eax
  800a21:	8d 50 08             	lea    0x8(%eax),%edx
  800a24:	8b 45 08             	mov    0x8(%ebp),%eax
  800a27:	89 10                	mov    %edx,(%eax)
  800a29:	8b 45 08             	mov    0x8(%ebp),%eax
  800a2c:	8b 00                	mov    (%eax),%eax
  800a2e:	83 e8 08             	sub    $0x8,%eax
  800a31:	8b 50 04             	mov    0x4(%eax),%edx
  800a34:	8b 00                	mov    (%eax),%eax
  800a36:	eb 40                	jmp    800a78 <getuint+0x65>
	else if (lflag)
  800a38:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a3c:	74 1e                	je     800a5c <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800a3e:	8b 45 08             	mov    0x8(%ebp),%eax
  800a41:	8b 00                	mov    (%eax),%eax
  800a43:	8d 50 04             	lea    0x4(%eax),%edx
  800a46:	8b 45 08             	mov    0x8(%ebp),%eax
  800a49:	89 10                	mov    %edx,(%eax)
  800a4b:	8b 45 08             	mov    0x8(%ebp),%eax
  800a4e:	8b 00                	mov    (%eax),%eax
  800a50:	83 e8 04             	sub    $0x4,%eax
  800a53:	8b 00                	mov    (%eax),%eax
  800a55:	ba 00 00 00 00       	mov    $0x0,%edx
  800a5a:	eb 1c                	jmp    800a78 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800a5c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a5f:	8b 00                	mov    (%eax),%eax
  800a61:	8d 50 04             	lea    0x4(%eax),%edx
  800a64:	8b 45 08             	mov    0x8(%ebp),%eax
  800a67:	89 10                	mov    %edx,(%eax)
  800a69:	8b 45 08             	mov    0x8(%ebp),%eax
  800a6c:	8b 00                	mov    (%eax),%eax
  800a6e:	83 e8 04             	sub    $0x4,%eax
  800a71:	8b 00                	mov    (%eax),%eax
  800a73:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800a78:	5d                   	pop    %ebp
  800a79:	c3                   	ret    

00800a7a <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800a7a:	55                   	push   %ebp
  800a7b:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800a7d:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800a81:	7e 1c                	jle    800a9f <getint+0x25>
		return va_arg(*ap, long long);
  800a83:	8b 45 08             	mov    0x8(%ebp),%eax
  800a86:	8b 00                	mov    (%eax),%eax
  800a88:	8d 50 08             	lea    0x8(%eax),%edx
  800a8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800a8e:	89 10                	mov    %edx,(%eax)
  800a90:	8b 45 08             	mov    0x8(%ebp),%eax
  800a93:	8b 00                	mov    (%eax),%eax
  800a95:	83 e8 08             	sub    $0x8,%eax
  800a98:	8b 50 04             	mov    0x4(%eax),%edx
  800a9b:	8b 00                	mov    (%eax),%eax
  800a9d:	eb 38                	jmp    800ad7 <getint+0x5d>
	else if (lflag)
  800a9f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800aa3:	74 1a                	je     800abf <getint+0x45>
		return va_arg(*ap, long);
  800aa5:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa8:	8b 00                	mov    (%eax),%eax
  800aaa:	8d 50 04             	lea    0x4(%eax),%edx
  800aad:	8b 45 08             	mov    0x8(%ebp),%eax
  800ab0:	89 10                	mov    %edx,(%eax)
  800ab2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ab5:	8b 00                	mov    (%eax),%eax
  800ab7:	83 e8 04             	sub    $0x4,%eax
  800aba:	8b 00                	mov    (%eax),%eax
  800abc:	99                   	cltd   
  800abd:	eb 18                	jmp    800ad7 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800abf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ac2:	8b 00                	mov    (%eax),%eax
  800ac4:	8d 50 04             	lea    0x4(%eax),%edx
  800ac7:	8b 45 08             	mov    0x8(%ebp),%eax
  800aca:	89 10                	mov    %edx,(%eax)
  800acc:	8b 45 08             	mov    0x8(%ebp),%eax
  800acf:	8b 00                	mov    (%eax),%eax
  800ad1:	83 e8 04             	sub    $0x4,%eax
  800ad4:	8b 00                	mov    (%eax),%eax
  800ad6:	99                   	cltd   
}
  800ad7:	5d                   	pop    %ebp
  800ad8:	c3                   	ret    

00800ad9 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800ad9:	55                   	push   %ebp
  800ada:	89 e5                	mov    %esp,%ebp
  800adc:	56                   	push   %esi
  800add:	53                   	push   %ebx
  800ade:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800ae1:	eb 17                	jmp    800afa <vprintfmt+0x21>
			if (ch == '\0')
  800ae3:	85 db                	test   %ebx,%ebx
  800ae5:	0f 84 c1 03 00 00    	je     800eac <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800aeb:	83 ec 08             	sub    $0x8,%esp
  800aee:	ff 75 0c             	pushl  0xc(%ebp)
  800af1:	53                   	push   %ebx
  800af2:	8b 45 08             	mov    0x8(%ebp),%eax
  800af5:	ff d0                	call   *%eax
  800af7:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800afa:	8b 45 10             	mov    0x10(%ebp),%eax
  800afd:	8d 50 01             	lea    0x1(%eax),%edx
  800b00:	89 55 10             	mov    %edx,0x10(%ebp)
  800b03:	8a 00                	mov    (%eax),%al
  800b05:	0f b6 d8             	movzbl %al,%ebx
  800b08:	83 fb 25             	cmp    $0x25,%ebx
  800b0b:	75 d6                	jne    800ae3 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800b0d:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800b11:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800b18:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800b1f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800b26:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800b2d:	8b 45 10             	mov    0x10(%ebp),%eax
  800b30:	8d 50 01             	lea    0x1(%eax),%edx
  800b33:	89 55 10             	mov    %edx,0x10(%ebp)
  800b36:	8a 00                	mov    (%eax),%al
  800b38:	0f b6 d8             	movzbl %al,%ebx
  800b3b:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800b3e:	83 f8 5b             	cmp    $0x5b,%eax
  800b41:	0f 87 3d 03 00 00    	ja     800e84 <vprintfmt+0x3ab>
  800b47:	8b 04 85 98 2b 80 00 	mov    0x802b98(,%eax,4),%eax
  800b4e:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800b50:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800b54:	eb d7                	jmp    800b2d <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800b56:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800b5a:	eb d1                	jmp    800b2d <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800b5c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800b63:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800b66:	89 d0                	mov    %edx,%eax
  800b68:	c1 e0 02             	shl    $0x2,%eax
  800b6b:	01 d0                	add    %edx,%eax
  800b6d:	01 c0                	add    %eax,%eax
  800b6f:	01 d8                	add    %ebx,%eax
  800b71:	83 e8 30             	sub    $0x30,%eax
  800b74:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800b77:	8b 45 10             	mov    0x10(%ebp),%eax
  800b7a:	8a 00                	mov    (%eax),%al
  800b7c:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800b7f:	83 fb 2f             	cmp    $0x2f,%ebx
  800b82:	7e 3e                	jle    800bc2 <vprintfmt+0xe9>
  800b84:	83 fb 39             	cmp    $0x39,%ebx
  800b87:	7f 39                	jg     800bc2 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800b89:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800b8c:	eb d5                	jmp    800b63 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800b8e:	8b 45 14             	mov    0x14(%ebp),%eax
  800b91:	83 c0 04             	add    $0x4,%eax
  800b94:	89 45 14             	mov    %eax,0x14(%ebp)
  800b97:	8b 45 14             	mov    0x14(%ebp),%eax
  800b9a:	83 e8 04             	sub    $0x4,%eax
  800b9d:	8b 00                	mov    (%eax),%eax
  800b9f:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800ba2:	eb 1f                	jmp    800bc3 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800ba4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ba8:	79 83                	jns    800b2d <vprintfmt+0x54>
				width = 0;
  800baa:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800bb1:	e9 77 ff ff ff       	jmp    800b2d <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800bb6:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800bbd:	e9 6b ff ff ff       	jmp    800b2d <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800bc2:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800bc3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800bc7:	0f 89 60 ff ff ff    	jns    800b2d <vprintfmt+0x54>
				width = precision, precision = -1;
  800bcd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800bd0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800bd3:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800bda:	e9 4e ff ff ff       	jmp    800b2d <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800bdf:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800be2:	e9 46 ff ff ff       	jmp    800b2d <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800be7:	8b 45 14             	mov    0x14(%ebp),%eax
  800bea:	83 c0 04             	add    $0x4,%eax
  800bed:	89 45 14             	mov    %eax,0x14(%ebp)
  800bf0:	8b 45 14             	mov    0x14(%ebp),%eax
  800bf3:	83 e8 04             	sub    $0x4,%eax
  800bf6:	8b 00                	mov    (%eax),%eax
  800bf8:	83 ec 08             	sub    $0x8,%esp
  800bfb:	ff 75 0c             	pushl  0xc(%ebp)
  800bfe:	50                   	push   %eax
  800bff:	8b 45 08             	mov    0x8(%ebp),%eax
  800c02:	ff d0                	call   *%eax
  800c04:	83 c4 10             	add    $0x10,%esp
			break;
  800c07:	e9 9b 02 00 00       	jmp    800ea7 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800c0c:	8b 45 14             	mov    0x14(%ebp),%eax
  800c0f:	83 c0 04             	add    $0x4,%eax
  800c12:	89 45 14             	mov    %eax,0x14(%ebp)
  800c15:	8b 45 14             	mov    0x14(%ebp),%eax
  800c18:	83 e8 04             	sub    $0x4,%eax
  800c1b:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800c1d:	85 db                	test   %ebx,%ebx
  800c1f:	79 02                	jns    800c23 <vprintfmt+0x14a>
				err = -err;
  800c21:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800c23:	83 fb 64             	cmp    $0x64,%ebx
  800c26:	7f 0b                	jg     800c33 <vprintfmt+0x15a>
  800c28:	8b 34 9d e0 29 80 00 	mov    0x8029e0(,%ebx,4),%esi
  800c2f:	85 f6                	test   %esi,%esi
  800c31:	75 19                	jne    800c4c <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800c33:	53                   	push   %ebx
  800c34:	68 85 2b 80 00       	push   $0x802b85
  800c39:	ff 75 0c             	pushl  0xc(%ebp)
  800c3c:	ff 75 08             	pushl  0x8(%ebp)
  800c3f:	e8 70 02 00 00       	call   800eb4 <printfmt>
  800c44:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800c47:	e9 5b 02 00 00       	jmp    800ea7 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800c4c:	56                   	push   %esi
  800c4d:	68 8e 2b 80 00       	push   $0x802b8e
  800c52:	ff 75 0c             	pushl  0xc(%ebp)
  800c55:	ff 75 08             	pushl  0x8(%ebp)
  800c58:	e8 57 02 00 00       	call   800eb4 <printfmt>
  800c5d:	83 c4 10             	add    $0x10,%esp
			break;
  800c60:	e9 42 02 00 00       	jmp    800ea7 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800c65:	8b 45 14             	mov    0x14(%ebp),%eax
  800c68:	83 c0 04             	add    $0x4,%eax
  800c6b:	89 45 14             	mov    %eax,0x14(%ebp)
  800c6e:	8b 45 14             	mov    0x14(%ebp),%eax
  800c71:	83 e8 04             	sub    $0x4,%eax
  800c74:	8b 30                	mov    (%eax),%esi
  800c76:	85 f6                	test   %esi,%esi
  800c78:	75 05                	jne    800c7f <vprintfmt+0x1a6>
				p = "(null)";
  800c7a:	be 91 2b 80 00       	mov    $0x802b91,%esi
			if (width > 0 && padc != '-')
  800c7f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c83:	7e 6d                	jle    800cf2 <vprintfmt+0x219>
  800c85:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800c89:	74 67                	je     800cf2 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800c8b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800c8e:	83 ec 08             	sub    $0x8,%esp
  800c91:	50                   	push   %eax
  800c92:	56                   	push   %esi
  800c93:	e8 1e 03 00 00       	call   800fb6 <strnlen>
  800c98:	83 c4 10             	add    $0x10,%esp
  800c9b:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800c9e:	eb 16                	jmp    800cb6 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800ca0:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800ca4:	83 ec 08             	sub    $0x8,%esp
  800ca7:	ff 75 0c             	pushl  0xc(%ebp)
  800caa:	50                   	push   %eax
  800cab:	8b 45 08             	mov    0x8(%ebp),%eax
  800cae:	ff d0                	call   *%eax
  800cb0:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800cb3:	ff 4d e4             	decl   -0x1c(%ebp)
  800cb6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800cba:	7f e4                	jg     800ca0 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800cbc:	eb 34                	jmp    800cf2 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800cbe:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800cc2:	74 1c                	je     800ce0 <vprintfmt+0x207>
  800cc4:	83 fb 1f             	cmp    $0x1f,%ebx
  800cc7:	7e 05                	jle    800cce <vprintfmt+0x1f5>
  800cc9:	83 fb 7e             	cmp    $0x7e,%ebx
  800ccc:	7e 12                	jle    800ce0 <vprintfmt+0x207>
					putch('?', putdat);
  800cce:	83 ec 08             	sub    $0x8,%esp
  800cd1:	ff 75 0c             	pushl  0xc(%ebp)
  800cd4:	6a 3f                	push   $0x3f
  800cd6:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd9:	ff d0                	call   *%eax
  800cdb:	83 c4 10             	add    $0x10,%esp
  800cde:	eb 0f                	jmp    800cef <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800ce0:	83 ec 08             	sub    $0x8,%esp
  800ce3:	ff 75 0c             	pushl  0xc(%ebp)
  800ce6:	53                   	push   %ebx
  800ce7:	8b 45 08             	mov    0x8(%ebp),%eax
  800cea:	ff d0                	call   *%eax
  800cec:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800cef:	ff 4d e4             	decl   -0x1c(%ebp)
  800cf2:	89 f0                	mov    %esi,%eax
  800cf4:	8d 70 01             	lea    0x1(%eax),%esi
  800cf7:	8a 00                	mov    (%eax),%al
  800cf9:	0f be d8             	movsbl %al,%ebx
  800cfc:	85 db                	test   %ebx,%ebx
  800cfe:	74 24                	je     800d24 <vprintfmt+0x24b>
  800d00:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800d04:	78 b8                	js     800cbe <vprintfmt+0x1e5>
  800d06:	ff 4d e0             	decl   -0x20(%ebp)
  800d09:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800d0d:	79 af                	jns    800cbe <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800d0f:	eb 13                	jmp    800d24 <vprintfmt+0x24b>
				putch(' ', putdat);
  800d11:	83 ec 08             	sub    $0x8,%esp
  800d14:	ff 75 0c             	pushl  0xc(%ebp)
  800d17:	6a 20                	push   $0x20
  800d19:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1c:	ff d0                	call   *%eax
  800d1e:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800d21:	ff 4d e4             	decl   -0x1c(%ebp)
  800d24:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800d28:	7f e7                	jg     800d11 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800d2a:	e9 78 01 00 00       	jmp    800ea7 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800d2f:	83 ec 08             	sub    $0x8,%esp
  800d32:	ff 75 e8             	pushl  -0x18(%ebp)
  800d35:	8d 45 14             	lea    0x14(%ebp),%eax
  800d38:	50                   	push   %eax
  800d39:	e8 3c fd ff ff       	call   800a7a <getint>
  800d3e:	83 c4 10             	add    $0x10,%esp
  800d41:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d44:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800d47:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d4a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d4d:	85 d2                	test   %edx,%edx
  800d4f:	79 23                	jns    800d74 <vprintfmt+0x29b>
				putch('-', putdat);
  800d51:	83 ec 08             	sub    $0x8,%esp
  800d54:	ff 75 0c             	pushl  0xc(%ebp)
  800d57:	6a 2d                	push   $0x2d
  800d59:	8b 45 08             	mov    0x8(%ebp),%eax
  800d5c:	ff d0                	call   *%eax
  800d5e:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800d61:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d64:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d67:	f7 d8                	neg    %eax
  800d69:	83 d2 00             	adc    $0x0,%edx
  800d6c:	f7 da                	neg    %edx
  800d6e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d71:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800d74:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800d7b:	e9 bc 00 00 00       	jmp    800e3c <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800d80:	83 ec 08             	sub    $0x8,%esp
  800d83:	ff 75 e8             	pushl  -0x18(%ebp)
  800d86:	8d 45 14             	lea    0x14(%ebp),%eax
  800d89:	50                   	push   %eax
  800d8a:	e8 84 fc ff ff       	call   800a13 <getuint>
  800d8f:	83 c4 10             	add    $0x10,%esp
  800d92:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d95:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800d98:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800d9f:	e9 98 00 00 00       	jmp    800e3c <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800da4:	83 ec 08             	sub    $0x8,%esp
  800da7:	ff 75 0c             	pushl  0xc(%ebp)
  800daa:	6a 58                	push   $0x58
  800dac:	8b 45 08             	mov    0x8(%ebp),%eax
  800daf:	ff d0                	call   *%eax
  800db1:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800db4:	83 ec 08             	sub    $0x8,%esp
  800db7:	ff 75 0c             	pushl  0xc(%ebp)
  800dba:	6a 58                	push   $0x58
  800dbc:	8b 45 08             	mov    0x8(%ebp),%eax
  800dbf:	ff d0                	call   *%eax
  800dc1:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800dc4:	83 ec 08             	sub    $0x8,%esp
  800dc7:	ff 75 0c             	pushl  0xc(%ebp)
  800dca:	6a 58                	push   $0x58
  800dcc:	8b 45 08             	mov    0x8(%ebp),%eax
  800dcf:	ff d0                	call   *%eax
  800dd1:	83 c4 10             	add    $0x10,%esp
			break;
  800dd4:	e9 ce 00 00 00       	jmp    800ea7 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800dd9:	83 ec 08             	sub    $0x8,%esp
  800ddc:	ff 75 0c             	pushl  0xc(%ebp)
  800ddf:	6a 30                	push   $0x30
  800de1:	8b 45 08             	mov    0x8(%ebp),%eax
  800de4:	ff d0                	call   *%eax
  800de6:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800de9:	83 ec 08             	sub    $0x8,%esp
  800dec:	ff 75 0c             	pushl  0xc(%ebp)
  800def:	6a 78                	push   $0x78
  800df1:	8b 45 08             	mov    0x8(%ebp),%eax
  800df4:	ff d0                	call   *%eax
  800df6:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800df9:	8b 45 14             	mov    0x14(%ebp),%eax
  800dfc:	83 c0 04             	add    $0x4,%eax
  800dff:	89 45 14             	mov    %eax,0x14(%ebp)
  800e02:	8b 45 14             	mov    0x14(%ebp),%eax
  800e05:	83 e8 04             	sub    $0x4,%eax
  800e08:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800e0a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e0d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800e14:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800e1b:	eb 1f                	jmp    800e3c <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800e1d:	83 ec 08             	sub    $0x8,%esp
  800e20:	ff 75 e8             	pushl  -0x18(%ebp)
  800e23:	8d 45 14             	lea    0x14(%ebp),%eax
  800e26:	50                   	push   %eax
  800e27:	e8 e7 fb ff ff       	call   800a13 <getuint>
  800e2c:	83 c4 10             	add    $0x10,%esp
  800e2f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e32:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800e35:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800e3c:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800e40:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800e43:	83 ec 04             	sub    $0x4,%esp
  800e46:	52                   	push   %edx
  800e47:	ff 75 e4             	pushl  -0x1c(%ebp)
  800e4a:	50                   	push   %eax
  800e4b:	ff 75 f4             	pushl  -0xc(%ebp)
  800e4e:	ff 75 f0             	pushl  -0x10(%ebp)
  800e51:	ff 75 0c             	pushl  0xc(%ebp)
  800e54:	ff 75 08             	pushl  0x8(%ebp)
  800e57:	e8 00 fb ff ff       	call   80095c <printnum>
  800e5c:	83 c4 20             	add    $0x20,%esp
			break;
  800e5f:	eb 46                	jmp    800ea7 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800e61:	83 ec 08             	sub    $0x8,%esp
  800e64:	ff 75 0c             	pushl  0xc(%ebp)
  800e67:	53                   	push   %ebx
  800e68:	8b 45 08             	mov    0x8(%ebp),%eax
  800e6b:	ff d0                	call   *%eax
  800e6d:	83 c4 10             	add    $0x10,%esp
			break;
  800e70:	eb 35                	jmp    800ea7 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800e72:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800e79:	eb 2c                	jmp    800ea7 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800e7b:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800e82:	eb 23                	jmp    800ea7 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800e84:	83 ec 08             	sub    $0x8,%esp
  800e87:	ff 75 0c             	pushl  0xc(%ebp)
  800e8a:	6a 25                	push   $0x25
  800e8c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8f:	ff d0                	call   *%eax
  800e91:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800e94:	ff 4d 10             	decl   0x10(%ebp)
  800e97:	eb 03                	jmp    800e9c <vprintfmt+0x3c3>
  800e99:	ff 4d 10             	decl   0x10(%ebp)
  800e9c:	8b 45 10             	mov    0x10(%ebp),%eax
  800e9f:	48                   	dec    %eax
  800ea0:	8a 00                	mov    (%eax),%al
  800ea2:	3c 25                	cmp    $0x25,%al
  800ea4:	75 f3                	jne    800e99 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800ea6:	90                   	nop
		}
	}
  800ea7:	e9 35 fc ff ff       	jmp    800ae1 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800eac:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800ead:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800eb0:	5b                   	pop    %ebx
  800eb1:	5e                   	pop    %esi
  800eb2:	5d                   	pop    %ebp
  800eb3:	c3                   	ret    

00800eb4 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800eb4:	55                   	push   %ebp
  800eb5:	89 e5                	mov    %esp,%ebp
  800eb7:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800eba:	8d 45 10             	lea    0x10(%ebp),%eax
  800ebd:	83 c0 04             	add    $0x4,%eax
  800ec0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800ec3:	8b 45 10             	mov    0x10(%ebp),%eax
  800ec6:	ff 75 f4             	pushl  -0xc(%ebp)
  800ec9:	50                   	push   %eax
  800eca:	ff 75 0c             	pushl  0xc(%ebp)
  800ecd:	ff 75 08             	pushl  0x8(%ebp)
  800ed0:	e8 04 fc ff ff       	call   800ad9 <vprintfmt>
  800ed5:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800ed8:	90                   	nop
  800ed9:	c9                   	leave  
  800eda:	c3                   	ret    

00800edb <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800edb:	55                   	push   %ebp
  800edc:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800ede:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ee1:	8b 40 08             	mov    0x8(%eax),%eax
  800ee4:	8d 50 01             	lea    0x1(%eax),%edx
  800ee7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eea:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800eed:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ef0:	8b 10                	mov    (%eax),%edx
  800ef2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ef5:	8b 40 04             	mov    0x4(%eax),%eax
  800ef8:	39 c2                	cmp    %eax,%edx
  800efa:	73 12                	jae    800f0e <sprintputch+0x33>
		*b->buf++ = ch;
  800efc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eff:	8b 00                	mov    (%eax),%eax
  800f01:	8d 48 01             	lea    0x1(%eax),%ecx
  800f04:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f07:	89 0a                	mov    %ecx,(%edx)
  800f09:	8b 55 08             	mov    0x8(%ebp),%edx
  800f0c:	88 10                	mov    %dl,(%eax)
}
  800f0e:	90                   	nop
  800f0f:	5d                   	pop    %ebp
  800f10:	c3                   	ret    

00800f11 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800f11:	55                   	push   %ebp
  800f12:	89 e5                	mov    %esp,%ebp
  800f14:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800f17:	8b 45 08             	mov    0x8(%ebp),%eax
  800f1a:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800f1d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f20:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f23:	8b 45 08             	mov    0x8(%ebp),%eax
  800f26:	01 d0                	add    %edx,%eax
  800f28:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f2b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800f32:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800f36:	74 06                	je     800f3e <vsnprintf+0x2d>
  800f38:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f3c:	7f 07                	jg     800f45 <vsnprintf+0x34>
		return -E_INVAL;
  800f3e:	b8 03 00 00 00       	mov    $0x3,%eax
  800f43:	eb 20                	jmp    800f65 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800f45:	ff 75 14             	pushl  0x14(%ebp)
  800f48:	ff 75 10             	pushl  0x10(%ebp)
  800f4b:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800f4e:	50                   	push   %eax
  800f4f:	68 db 0e 80 00       	push   $0x800edb
  800f54:	e8 80 fb ff ff       	call   800ad9 <vprintfmt>
  800f59:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800f5c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800f5f:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800f62:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800f65:	c9                   	leave  
  800f66:	c3                   	ret    

00800f67 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800f67:	55                   	push   %ebp
  800f68:	89 e5                	mov    %esp,%ebp
  800f6a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800f6d:	8d 45 10             	lea    0x10(%ebp),%eax
  800f70:	83 c0 04             	add    $0x4,%eax
  800f73:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800f76:	8b 45 10             	mov    0x10(%ebp),%eax
  800f79:	ff 75 f4             	pushl  -0xc(%ebp)
  800f7c:	50                   	push   %eax
  800f7d:	ff 75 0c             	pushl  0xc(%ebp)
  800f80:	ff 75 08             	pushl  0x8(%ebp)
  800f83:	e8 89 ff ff ff       	call   800f11 <vsnprintf>
  800f88:	83 c4 10             	add    $0x10,%esp
  800f8b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800f8e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800f91:	c9                   	leave  
  800f92:	c3                   	ret    

00800f93 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800f93:	55                   	push   %ebp
  800f94:	89 e5                	mov    %esp,%ebp
  800f96:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800f99:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800fa0:	eb 06                	jmp    800fa8 <strlen+0x15>
		n++;
  800fa2:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800fa5:	ff 45 08             	incl   0x8(%ebp)
  800fa8:	8b 45 08             	mov    0x8(%ebp),%eax
  800fab:	8a 00                	mov    (%eax),%al
  800fad:	84 c0                	test   %al,%al
  800faf:	75 f1                	jne    800fa2 <strlen+0xf>
		n++;
	return n;
  800fb1:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800fb4:	c9                   	leave  
  800fb5:	c3                   	ret    

00800fb6 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800fb6:	55                   	push   %ebp
  800fb7:	89 e5                	mov    %esp,%ebp
  800fb9:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800fbc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800fc3:	eb 09                	jmp    800fce <strnlen+0x18>
		n++;
  800fc5:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800fc8:	ff 45 08             	incl   0x8(%ebp)
  800fcb:	ff 4d 0c             	decl   0xc(%ebp)
  800fce:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800fd2:	74 09                	je     800fdd <strnlen+0x27>
  800fd4:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd7:	8a 00                	mov    (%eax),%al
  800fd9:	84 c0                	test   %al,%al
  800fdb:	75 e8                	jne    800fc5 <strnlen+0xf>
		n++;
	return n;
  800fdd:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800fe0:	c9                   	leave  
  800fe1:	c3                   	ret    

00800fe2 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800fe2:	55                   	push   %ebp
  800fe3:	89 e5                	mov    %esp,%ebp
  800fe5:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800fe8:	8b 45 08             	mov    0x8(%ebp),%eax
  800feb:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800fee:	90                   	nop
  800fef:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff2:	8d 50 01             	lea    0x1(%eax),%edx
  800ff5:	89 55 08             	mov    %edx,0x8(%ebp)
  800ff8:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ffb:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ffe:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801001:	8a 12                	mov    (%edx),%dl
  801003:	88 10                	mov    %dl,(%eax)
  801005:	8a 00                	mov    (%eax),%al
  801007:	84 c0                	test   %al,%al
  801009:	75 e4                	jne    800fef <strcpy+0xd>
		/* do nothing */;
	return ret;
  80100b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80100e:	c9                   	leave  
  80100f:	c3                   	ret    

00801010 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  801010:	55                   	push   %ebp
  801011:	89 e5                	mov    %esp,%ebp
  801013:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  801016:	8b 45 08             	mov    0x8(%ebp),%eax
  801019:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  80101c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801023:	eb 1f                	jmp    801044 <strncpy+0x34>
		*dst++ = *src;
  801025:	8b 45 08             	mov    0x8(%ebp),%eax
  801028:	8d 50 01             	lea    0x1(%eax),%edx
  80102b:	89 55 08             	mov    %edx,0x8(%ebp)
  80102e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801031:	8a 12                	mov    (%edx),%dl
  801033:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  801035:	8b 45 0c             	mov    0xc(%ebp),%eax
  801038:	8a 00                	mov    (%eax),%al
  80103a:	84 c0                	test   %al,%al
  80103c:	74 03                	je     801041 <strncpy+0x31>
			src++;
  80103e:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  801041:	ff 45 fc             	incl   -0x4(%ebp)
  801044:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801047:	3b 45 10             	cmp    0x10(%ebp),%eax
  80104a:	72 d9                	jb     801025 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  80104c:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80104f:	c9                   	leave  
  801050:	c3                   	ret    

00801051 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  801051:	55                   	push   %ebp
  801052:	89 e5                	mov    %esp,%ebp
  801054:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801057:	8b 45 08             	mov    0x8(%ebp),%eax
  80105a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  80105d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801061:	74 30                	je     801093 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  801063:	eb 16                	jmp    80107b <strlcpy+0x2a>
			*dst++ = *src++;
  801065:	8b 45 08             	mov    0x8(%ebp),%eax
  801068:	8d 50 01             	lea    0x1(%eax),%edx
  80106b:	89 55 08             	mov    %edx,0x8(%ebp)
  80106e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801071:	8d 4a 01             	lea    0x1(%edx),%ecx
  801074:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801077:	8a 12                	mov    (%edx),%dl
  801079:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  80107b:	ff 4d 10             	decl   0x10(%ebp)
  80107e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801082:	74 09                	je     80108d <strlcpy+0x3c>
  801084:	8b 45 0c             	mov    0xc(%ebp),%eax
  801087:	8a 00                	mov    (%eax),%al
  801089:	84 c0                	test   %al,%al
  80108b:	75 d8                	jne    801065 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  80108d:	8b 45 08             	mov    0x8(%ebp),%eax
  801090:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801093:	8b 55 08             	mov    0x8(%ebp),%edx
  801096:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801099:	29 c2                	sub    %eax,%edx
  80109b:	89 d0                	mov    %edx,%eax
}
  80109d:	c9                   	leave  
  80109e:	c3                   	ret    

0080109f <strcmp>:

int
strcmp(const char *p, const char *q)
{
  80109f:	55                   	push   %ebp
  8010a0:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8010a2:	eb 06                	jmp    8010aa <strcmp+0xb>
		p++, q++;
  8010a4:	ff 45 08             	incl   0x8(%ebp)
  8010a7:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8010aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ad:	8a 00                	mov    (%eax),%al
  8010af:	84 c0                	test   %al,%al
  8010b1:	74 0e                	je     8010c1 <strcmp+0x22>
  8010b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b6:	8a 10                	mov    (%eax),%dl
  8010b8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010bb:	8a 00                	mov    (%eax),%al
  8010bd:	38 c2                	cmp    %al,%dl
  8010bf:	74 e3                	je     8010a4 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8010c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c4:	8a 00                	mov    (%eax),%al
  8010c6:	0f b6 d0             	movzbl %al,%edx
  8010c9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010cc:	8a 00                	mov    (%eax),%al
  8010ce:	0f b6 c0             	movzbl %al,%eax
  8010d1:	29 c2                	sub    %eax,%edx
  8010d3:	89 d0                	mov    %edx,%eax
}
  8010d5:	5d                   	pop    %ebp
  8010d6:	c3                   	ret    

008010d7 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8010d7:	55                   	push   %ebp
  8010d8:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8010da:	eb 09                	jmp    8010e5 <strncmp+0xe>
		n--, p++, q++;
  8010dc:	ff 4d 10             	decl   0x10(%ebp)
  8010df:	ff 45 08             	incl   0x8(%ebp)
  8010e2:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8010e5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010e9:	74 17                	je     801102 <strncmp+0x2b>
  8010eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ee:	8a 00                	mov    (%eax),%al
  8010f0:	84 c0                	test   %al,%al
  8010f2:	74 0e                	je     801102 <strncmp+0x2b>
  8010f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f7:	8a 10                	mov    (%eax),%dl
  8010f9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010fc:	8a 00                	mov    (%eax),%al
  8010fe:	38 c2                	cmp    %al,%dl
  801100:	74 da                	je     8010dc <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  801102:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801106:	75 07                	jne    80110f <strncmp+0x38>
		return 0;
  801108:	b8 00 00 00 00       	mov    $0x0,%eax
  80110d:	eb 14                	jmp    801123 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  80110f:	8b 45 08             	mov    0x8(%ebp),%eax
  801112:	8a 00                	mov    (%eax),%al
  801114:	0f b6 d0             	movzbl %al,%edx
  801117:	8b 45 0c             	mov    0xc(%ebp),%eax
  80111a:	8a 00                	mov    (%eax),%al
  80111c:	0f b6 c0             	movzbl %al,%eax
  80111f:	29 c2                	sub    %eax,%edx
  801121:	89 d0                	mov    %edx,%eax
}
  801123:	5d                   	pop    %ebp
  801124:	c3                   	ret    

00801125 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801125:	55                   	push   %ebp
  801126:	89 e5                	mov    %esp,%ebp
  801128:	83 ec 04             	sub    $0x4,%esp
  80112b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80112e:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801131:	eb 12                	jmp    801145 <strchr+0x20>
		if (*s == c)
  801133:	8b 45 08             	mov    0x8(%ebp),%eax
  801136:	8a 00                	mov    (%eax),%al
  801138:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80113b:	75 05                	jne    801142 <strchr+0x1d>
			return (char *) s;
  80113d:	8b 45 08             	mov    0x8(%ebp),%eax
  801140:	eb 11                	jmp    801153 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801142:	ff 45 08             	incl   0x8(%ebp)
  801145:	8b 45 08             	mov    0x8(%ebp),%eax
  801148:	8a 00                	mov    (%eax),%al
  80114a:	84 c0                	test   %al,%al
  80114c:	75 e5                	jne    801133 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  80114e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801153:	c9                   	leave  
  801154:	c3                   	ret    

00801155 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801155:	55                   	push   %ebp
  801156:	89 e5                	mov    %esp,%ebp
  801158:	83 ec 04             	sub    $0x4,%esp
  80115b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80115e:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801161:	eb 0d                	jmp    801170 <strfind+0x1b>
		if (*s == c)
  801163:	8b 45 08             	mov    0x8(%ebp),%eax
  801166:	8a 00                	mov    (%eax),%al
  801168:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80116b:	74 0e                	je     80117b <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  80116d:	ff 45 08             	incl   0x8(%ebp)
  801170:	8b 45 08             	mov    0x8(%ebp),%eax
  801173:	8a 00                	mov    (%eax),%al
  801175:	84 c0                	test   %al,%al
  801177:	75 ea                	jne    801163 <strfind+0xe>
  801179:	eb 01                	jmp    80117c <strfind+0x27>
		if (*s == c)
			break;
  80117b:	90                   	nop
	return (char *) s;
  80117c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80117f:	c9                   	leave  
  801180:	c3                   	ret    

00801181 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801181:	55                   	push   %ebp
  801182:	89 e5                	mov    %esp,%ebp
  801184:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801187:	8b 45 08             	mov    0x8(%ebp),%eax
  80118a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  80118d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801191:	76 63                	jbe    8011f6 <memset+0x75>
		uint64 data_block = c;
  801193:	8b 45 0c             	mov    0xc(%ebp),%eax
  801196:	99                   	cltd   
  801197:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80119a:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  80119d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011a0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011a3:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8011a7:	c1 e0 08             	shl    $0x8,%eax
  8011aa:	09 45 f0             	or     %eax,-0x10(%ebp)
  8011ad:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8011b0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011b3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011b6:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8011ba:	c1 e0 10             	shl    $0x10,%eax
  8011bd:	09 45 f0             	or     %eax,-0x10(%ebp)
  8011c0:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8011c3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011c6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011c9:	89 c2                	mov    %eax,%edx
  8011cb:	b8 00 00 00 00       	mov    $0x0,%eax
  8011d0:	09 45 f0             	or     %eax,-0x10(%ebp)
  8011d3:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8011d6:	eb 18                	jmp    8011f0 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8011d8:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8011db:	8d 41 08             	lea    0x8(%ecx),%eax
  8011de:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8011e1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011e4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011e7:	89 01                	mov    %eax,(%ecx)
  8011e9:	89 51 04             	mov    %edx,0x4(%ecx)
  8011ec:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8011f0:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8011f4:	77 e2                	ja     8011d8 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8011f6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011fa:	74 23                	je     80121f <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8011fc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011ff:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801202:	eb 0e                	jmp    801212 <memset+0x91>
			*p8++ = (uint8)c;
  801204:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801207:	8d 50 01             	lea    0x1(%eax),%edx
  80120a:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80120d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801210:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801212:	8b 45 10             	mov    0x10(%ebp),%eax
  801215:	8d 50 ff             	lea    -0x1(%eax),%edx
  801218:	89 55 10             	mov    %edx,0x10(%ebp)
  80121b:	85 c0                	test   %eax,%eax
  80121d:	75 e5                	jne    801204 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80121f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801222:	c9                   	leave  
  801223:	c3                   	ret    

00801224 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801224:	55                   	push   %ebp
  801225:	89 e5                	mov    %esp,%ebp
  801227:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80122a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80122d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801230:	8b 45 08             	mov    0x8(%ebp),%eax
  801233:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801236:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80123a:	76 24                	jbe    801260 <memcpy+0x3c>
		while(n >= 8){
  80123c:	eb 1c                	jmp    80125a <memcpy+0x36>
			*d64 = *s64;
  80123e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801241:	8b 50 04             	mov    0x4(%eax),%edx
  801244:	8b 00                	mov    (%eax),%eax
  801246:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801249:	89 01                	mov    %eax,(%ecx)
  80124b:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80124e:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801252:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801256:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80125a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80125e:	77 de                	ja     80123e <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801260:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801264:	74 31                	je     801297 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801266:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801269:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80126c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80126f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801272:	eb 16                	jmp    80128a <memcpy+0x66>
			*d8++ = *s8++;
  801274:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801277:	8d 50 01             	lea    0x1(%eax),%edx
  80127a:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80127d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801280:	8d 4a 01             	lea    0x1(%edx),%ecx
  801283:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801286:	8a 12                	mov    (%edx),%dl
  801288:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80128a:	8b 45 10             	mov    0x10(%ebp),%eax
  80128d:	8d 50 ff             	lea    -0x1(%eax),%edx
  801290:	89 55 10             	mov    %edx,0x10(%ebp)
  801293:	85 c0                	test   %eax,%eax
  801295:	75 dd                	jne    801274 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801297:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80129a:	c9                   	leave  
  80129b:	c3                   	ret    

0080129c <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80129c:	55                   	push   %ebp
  80129d:	89 e5                	mov    %esp,%ebp
  80129f:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8012a2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012a5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8012a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ab:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8012ae:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012b1:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8012b4:	73 50                	jae    801306 <memmove+0x6a>
  8012b6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012b9:	8b 45 10             	mov    0x10(%ebp),%eax
  8012bc:	01 d0                	add    %edx,%eax
  8012be:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8012c1:	76 43                	jbe    801306 <memmove+0x6a>
		s += n;
  8012c3:	8b 45 10             	mov    0x10(%ebp),%eax
  8012c6:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8012c9:	8b 45 10             	mov    0x10(%ebp),%eax
  8012cc:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8012cf:	eb 10                	jmp    8012e1 <memmove+0x45>
			*--d = *--s;
  8012d1:	ff 4d f8             	decl   -0x8(%ebp)
  8012d4:	ff 4d fc             	decl   -0x4(%ebp)
  8012d7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012da:	8a 10                	mov    (%eax),%dl
  8012dc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012df:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8012e1:	8b 45 10             	mov    0x10(%ebp),%eax
  8012e4:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012e7:	89 55 10             	mov    %edx,0x10(%ebp)
  8012ea:	85 c0                	test   %eax,%eax
  8012ec:	75 e3                	jne    8012d1 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8012ee:	eb 23                	jmp    801313 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8012f0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012f3:	8d 50 01             	lea    0x1(%eax),%edx
  8012f6:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8012f9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012fc:	8d 4a 01             	lea    0x1(%edx),%ecx
  8012ff:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801302:	8a 12                	mov    (%edx),%dl
  801304:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801306:	8b 45 10             	mov    0x10(%ebp),%eax
  801309:	8d 50 ff             	lea    -0x1(%eax),%edx
  80130c:	89 55 10             	mov    %edx,0x10(%ebp)
  80130f:	85 c0                	test   %eax,%eax
  801311:	75 dd                	jne    8012f0 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801313:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801316:	c9                   	leave  
  801317:	c3                   	ret    

00801318 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801318:	55                   	push   %ebp
  801319:	89 e5                	mov    %esp,%ebp
  80131b:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80131e:	8b 45 08             	mov    0x8(%ebp),%eax
  801321:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801324:	8b 45 0c             	mov    0xc(%ebp),%eax
  801327:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80132a:	eb 2a                	jmp    801356 <memcmp+0x3e>
		if (*s1 != *s2)
  80132c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80132f:	8a 10                	mov    (%eax),%dl
  801331:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801334:	8a 00                	mov    (%eax),%al
  801336:	38 c2                	cmp    %al,%dl
  801338:	74 16                	je     801350 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80133a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80133d:	8a 00                	mov    (%eax),%al
  80133f:	0f b6 d0             	movzbl %al,%edx
  801342:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801345:	8a 00                	mov    (%eax),%al
  801347:	0f b6 c0             	movzbl %al,%eax
  80134a:	29 c2                	sub    %eax,%edx
  80134c:	89 d0                	mov    %edx,%eax
  80134e:	eb 18                	jmp    801368 <memcmp+0x50>
		s1++, s2++;
  801350:	ff 45 fc             	incl   -0x4(%ebp)
  801353:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801356:	8b 45 10             	mov    0x10(%ebp),%eax
  801359:	8d 50 ff             	lea    -0x1(%eax),%edx
  80135c:	89 55 10             	mov    %edx,0x10(%ebp)
  80135f:	85 c0                	test   %eax,%eax
  801361:	75 c9                	jne    80132c <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801363:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801368:	c9                   	leave  
  801369:	c3                   	ret    

0080136a <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80136a:	55                   	push   %ebp
  80136b:	89 e5                	mov    %esp,%ebp
  80136d:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801370:	8b 55 08             	mov    0x8(%ebp),%edx
  801373:	8b 45 10             	mov    0x10(%ebp),%eax
  801376:	01 d0                	add    %edx,%eax
  801378:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80137b:	eb 15                	jmp    801392 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80137d:	8b 45 08             	mov    0x8(%ebp),%eax
  801380:	8a 00                	mov    (%eax),%al
  801382:	0f b6 d0             	movzbl %al,%edx
  801385:	8b 45 0c             	mov    0xc(%ebp),%eax
  801388:	0f b6 c0             	movzbl %al,%eax
  80138b:	39 c2                	cmp    %eax,%edx
  80138d:	74 0d                	je     80139c <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80138f:	ff 45 08             	incl   0x8(%ebp)
  801392:	8b 45 08             	mov    0x8(%ebp),%eax
  801395:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801398:	72 e3                	jb     80137d <memfind+0x13>
  80139a:	eb 01                	jmp    80139d <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80139c:	90                   	nop
	return (void *) s;
  80139d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8013a0:	c9                   	leave  
  8013a1:	c3                   	ret    

008013a2 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8013a2:	55                   	push   %ebp
  8013a3:	89 e5                	mov    %esp,%ebp
  8013a5:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8013a8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8013af:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8013b6:	eb 03                	jmp    8013bb <strtol+0x19>
		s++;
  8013b8:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8013bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8013be:	8a 00                	mov    (%eax),%al
  8013c0:	3c 20                	cmp    $0x20,%al
  8013c2:	74 f4                	je     8013b8 <strtol+0x16>
  8013c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c7:	8a 00                	mov    (%eax),%al
  8013c9:	3c 09                	cmp    $0x9,%al
  8013cb:	74 eb                	je     8013b8 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8013cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d0:	8a 00                	mov    (%eax),%al
  8013d2:	3c 2b                	cmp    $0x2b,%al
  8013d4:	75 05                	jne    8013db <strtol+0x39>
		s++;
  8013d6:	ff 45 08             	incl   0x8(%ebp)
  8013d9:	eb 13                	jmp    8013ee <strtol+0x4c>
	else if (*s == '-')
  8013db:	8b 45 08             	mov    0x8(%ebp),%eax
  8013de:	8a 00                	mov    (%eax),%al
  8013e0:	3c 2d                	cmp    $0x2d,%al
  8013e2:	75 0a                	jne    8013ee <strtol+0x4c>
		s++, neg = 1;
  8013e4:	ff 45 08             	incl   0x8(%ebp)
  8013e7:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8013ee:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8013f2:	74 06                	je     8013fa <strtol+0x58>
  8013f4:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8013f8:	75 20                	jne    80141a <strtol+0x78>
  8013fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8013fd:	8a 00                	mov    (%eax),%al
  8013ff:	3c 30                	cmp    $0x30,%al
  801401:	75 17                	jne    80141a <strtol+0x78>
  801403:	8b 45 08             	mov    0x8(%ebp),%eax
  801406:	40                   	inc    %eax
  801407:	8a 00                	mov    (%eax),%al
  801409:	3c 78                	cmp    $0x78,%al
  80140b:	75 0d                	jne    80141a <strtol+0x78>
		s += 2, base = 16;
  80140d:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801411:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801418:	eb 28                	jmp    801442 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80141a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80141e:	75 15                	jne    801435 <strtol+0x93>
  801420:	8b 45 08             	mov    0x8(%ebp),%eax
  801423:	8a 00                	mov    (%eax),%al
  801425:	3c 30                	cmp    $0x30,%al
  801427:	75 0c                	jne    801435 <strtol+0x93>
		s++, base = 8;
  801429:	ff 45 08             	incl   0x8(%ebp)
  80142c:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801433:	eb 0d                	jmp    801442 <strtol+0xa0>
	else if (base == 0)
  801435:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801439:	75 07                	jne    801442 <strtol+0xa0>
		base = 10;
  80143b:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801442:	8b 45 08             	mov    0x8(%ebp),%eax
  801445:	8a 00                	mov    (%eax),%al
  801447:	3c 2f                	cmp    $0x2f,%al
  801449:	7e 19                	jle    801464 <strtol+0xc2>
  80144b:	8b 45 08             	mov    0x8(%ebp),%eax
  80144e:	8a 00                	mov    (%eax),%al
  801450:	3c 39                	cmp    $0x39,%al
  801452:	7f 10                	jg     801464 <strtol+0xc2>
			dig = *s - '0';
  801454:	8b 45 08             	mov    0x8(%ebp),%eax
  801457:	8a 00                	mov    (%eax),%al
  801459:	0f be c0             	movsbl %al,%eax
  80145c:	83 e8 30             	sub    $0x30,%eax
  80145f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801462:	eb 42                	jmp    8014a6 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801464:	8b 45 08             	mov    0x8(%ebp),%eax
  801467:	8a 00                	mov    (%eax),%al
  801469:	3c 60                	cmp    $0x60,%al
  80146b:	7e 19                	jle    801486 <strtol+0xe4>
  80146d:	8b 45 08             	mov    0x8(%ebp),%eax
  801470:	8a 00                	mov    (%eax),%al
  801472:	3c 7a                	cmp    $0x7a,%al
  801474:	7f 10                	jg     801486 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801476:	8b 45 08             	mov    0x8(%ebp),%eax
  801479:	8a 00                	mov    (%eax),%al
  80147b:	0f be c0             	movsbl %al,%eax
  80147e:	83 e8 57             	sub    $0x57,%eax
  801481:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801484:	eb 20                	jmp    8014a6 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801486:	8b 45 08             	mov    0x8(%ebp),%eax
  801489:	8a 00                	mov    (%eax),%al
  80148b:	3c 40                	cmp    $0x40,%al
  80148d:	7e 39                	jle    8014c8 <strtol+0x126>
  80148f:	8b 45 08             	mov    0x8(%ebp),%eax
  801492:	8a 00                	mov    (%eax),%al
  801494:	3c 5a                	cmp    $0x5a,%al
  801496:	7f 30                	jg     8014c8 <strtol+0x126>
			dig = *s - 'A' + 10;
  801498:	8b 45 08             	mov    0x8(%ebp),%eax
  80149b:	8a 00                	mov    (%eax),%al
  80149d:	0f be c0             	movsbl %al,%eax
  8014a0:	83 e8 37             	sub    $0x37,%eax
  8014a3:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8014a6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8014a9:	3b 45 10             	cmp    0x10(%ebp),%eax
  8014ac:	7d 19                	jge    8014c7 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8014ae:	ff 45 08             	incl   0x8(%ebp)
  8014b1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014b4:	0f af 45 10          	imul   0x10(%ebp),%eax
  8014b8:	89 c2                	mov    %eax,%edx
  8014ba:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8014bd:	01 d0                	add    %edx,%eax
  8014bf:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8014c2:	e9 7b ff ff ff       	jmp    801442 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8014c7:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8014c8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8014cc:	74 08                	je     8014d6 <strtol+0x134>
		*endptr = (char *) s;
  8014ce:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d1:	8b 55 08             	mov    0x8(%ebp),%edx
  8014d4:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8014d6:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8014da:	74 07                	je     8014e3 <strtol+0x141>
  8014dc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014df:	f7 d8                	neg    %eax
  8014e1:	eb 03                	jmp    8014e6 <strtol+0x144>
  8014e3:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8014e6:	c9                   	leave  
  8014e7:	c3                   	ret    

008014e8 <ltostr>:

void
ltostr(long value, char *str)
{
  8014e8:	55                   	push   %ebp
  8014e9:	89 e5                	mov    %esp,%ebp
  8014eb:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8014ee:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8014f5:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8014fc:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801500:	79 13                	jns    801515 <ltostr+0x2d>
	{
		neg = 1;
  801502:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801509:	8b 45 0c             	mov    0xc(%ebp),%eax
  80150c:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80150f:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801512:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801515:	8b 45 08             	mov    0x8(%ebp),%eax
  801518:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80151d:	99                   	cltd   
  80151e:	f7 f9                	idiv   %ecx
  801520:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801523:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801526:	8d 50 01             	lea    0x1(%eax),%edx
  801529:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80152c:	89 c2                	mov    %eax,%edx
  80152e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801531:	01 d0                	add    %edx,%eax
  801533:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801536:	83 c2 30             	add    $0x30,%edx
  801539:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80153b:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80153e:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801543:	f7 e9                	imul   %ecx
  801545:	c1 fa 02             	sar    $0x2,%edx
  801548:	89 c8                	mov    %ecx,%eax
  80154a:	c1 f8 1f             	sar    $0x1f,%eax
  80154d:	29 c2                	sub    %eax,%edx
  80154f:	89 d0                	mov    %edx,%eax
  801551:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801554:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801558:	75 bb                	jne    801515 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80155a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801561:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801564:	48                   	dec    %eax
  801565:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801568:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80156c:	74 3d                	je     8015ab <ltostr+0xc3>
		start = 1 ;
  80156e:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801575:	eb 34                	jmp    8015ab <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801577:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80157a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80157d:	01 d0                	add    %edx,%eax
  80157f:	8a 00                	mov    (%eax),%al
  801581:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801584:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801587:	8b 45 0c             	mov    0xc(%ebp),%eax
  80158a:	01 c2                	add    %eax,%edx
  80158c:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80158f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801592:	01 c8                	add    %ecx,%eax
  801594:	8a 00                	mov    (%eax),%al
  801596:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801598:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80159b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80159e:	01 c2                	add    %eax,%edx
  8015a0:	8a 45 eb             	mov    -0x15(%ebp),%al
  8015a3:	88 02                	mov    %al,(%edx)
		start++ ;
  8015a5:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8015a8:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8015ab:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8015ae:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8015b1:	7c c4                	jl     801577 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8015b3:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8015b6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015b9:	01 d0                	add    %edx,%eax
  8015bb:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8015be:	90                   	nop
  8015bf:	c9                   	leave  
  8015c0:	c3                   	ret    

008015c1 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8015c1:	55                   	push   %ebp
  8015c2:	89 e5                	mov    %esp,%ebp
  8015c4:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8015c7:	ff 75 08             	pushl  0x8(%ebp)
  8015ca:	e8 c4 f9 ff ff       	call   800f93 <strlen>
  8015cf:	83 c4 04             	add    $0x4,%esp
  8015d2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8015d5:	ff 75 0c             	pushl  0xc(%ebp)
  8015d8:	e8 b6 f9 ff ff       	call   800f93 <strlen>
  8015dd:	83 c4 04             	add    $0x4,%esp
  8015e0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8015e3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8015ea:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8015f1:	eb 17                	jmp    80160a <strcconcat+0x49>
		final[s] = str1[s] ;
  8015f3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015f6:	8b 45 10             	mov    0x10(%ebp),%eax
  8015f9:	01 c2                	add    %eax,%edx
  8015fb:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801601:	01 c8                	add    %ecx,%eax
  801603:	8a 00                	mov    (%eax),%al
  801605:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801607:	ff 45 fc             	incl   -0x4(%ebp)
  80160a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80160d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801610:	7c e1                	jl     8015f3 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801612:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801619:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801620:	eb 1f                	jmp    801641 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801622:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801625:	8d 50 01             	lea    0x1(%eax),%edx
  801628:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80162b:	89 c2                	mov    %eax,%edx
  80162d:	8b 45 10             	mov    0x10(%ebp),%eax
  801630:	01 c2                	add    %eax,%edx
  801632:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801635:	8b 45 0c             	mov    0xc(%ebp),%eax
  801638:	01 c8                	add    %ecx,%eax
  80163a:	8a 00                	mov    (%eax),%al
  80163c:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80163e:	ff 45 f8             	incl   -0x8(%ebp)
  801641:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801644:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801647:	7c d9                	jl     801622 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801649:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80164c:	8b 45 10             	mov    0x10(%ebp),%eax
  80164f:	01 d0                	add    %edx,%eax
  801651:	c6 00 00             	movb   $0x0,(%eax)
}
  801654:	90                   	nop
  801655:	c9                   	leave  
  801656:	c3                   	ret    

00801657 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801657:	55                   	push   %ebp
  801658:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80165a:	8b 45 14             	mov    0x14(%ebp),%eax
  80165d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801663:	8b 45 14             	mov    0x14(%ebp),%eax
  801666:	8b 00                	mov    (%eax),%eax
  801668:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80166f:	8b 45 10             	mov    0x10(%ebp),%eax
  801672:	01 d0                	add    %edx,%eax
  801674:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80167a:	eb 0c                	jmp    801688 <strsplit+0x31>
			*string++ = 0;
  80167c:	8b 45 08             	mov    0x8(%ebp),%eax
  80167f:	8d 50 01             	lea    0x1(%eax),%edx
  801682:	89 55 08             	mov    %edx,0x8(%ebp)
  801685:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801688:	8b 45 08             	mov    0x8(%ebp),%eax
  80168b:	8a 00                	mov    (%eax),%al
  80168d:	84 c0                	test   %al,%al
  80168f:	74 18                	je     8016a9 <strsplit+0x52>
  801691:	8b 45 08             	mov    0x8(%ebp),%eax
  801694:	8a 00                	mov    (%eax),%al
  801696:	0f be c0             	movsbl %al,%eax
  801699:	50                   	push   %eax
  80169a:	ff 75 0c             	pushl  0xc(%ebp)
  80169d:	e8 83 fa ff ff       	call   801125 <strchr>
  8016a2:	83 c4 08             	add    $0x8,%esp
  8016a5:	85 c0                	test   %eax,%eax
  8016a7:	75 d3                	jne    80167c <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8016a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ac:	8a 00                	mov    (%eax),%al
  8016ae:	84 c0                	test   %al,%al
  8016b0:	74 5a                	je     80170c <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8016b2:	8b 45 14             	mov    0x14(%ebp),%eax
  8016b5:	8b 00                	mov    (%eax),%eax
  8016b7:	83 f8 0f             	cmp    $0xf,%eax
  8016ba:	75 07                	jne    8016c3 <strsplit+0x6c>
		{
			return 0;
  8016bc:	b8 00 00 00 00       	mov    $0x0,%eax
  8016c1:	eb 66                	jmp    801729 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8016c3:	8b 45 14             	mov    0x14(%ebp),%eax
  8016c6:	8b 00                	mov    (%eax),%eax
  8016c8:	8d 48 01             	lea    0x1(%eax),%ecx
  8016cb:	8b 55 14             	mov    0x14(%ebp),%edx
  8016ce:	89 0a                	mov    %ecx,(%edx)
  8016d0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8016d7:	8b 45 10             	mov    0x10(%ebp),%eax
  8016da:	01 c2                	add    %eax,%edx
  8016dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8016df:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8016e1:	eb 03                	jmp    8016e6 <strsplit+0x8f>
			string++;
  8016e3:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8016e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e9:	8a 00                	mov    (%eax),%al
  8016eb:	84 c0                	test   %al,%al
  8016ed:	74 8b                	je     80167a <strsplit+0x23>
  8016ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f2:	8a 00                	mov    (%eax),%al
  8016f4:	0f be c0             	movsbl %al,%eax
  8016f7:	50                   	push   %eax
  8016f8:	ff 75 0c             	pushl  0xc(%ebp)
  8016fb:	e8 25 fa ff ff       	call   801125 <strchr>
  801700:	83 c4 08             	add    $0x8,%esp
  801703:	85 c0                	test   %eax,%eax
  801705:	74 dc                	je     8016e3 <strsplit+0x8c>
			string++;
	}
  801707:	e9 6e ff ff ff       	jmp    80167a <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80170c:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80170d:	8b 45 14             	mov    0x14(%ebp),%eax
  801710:	8b 00                	mov    (%eax),%eax
  801712:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801719:	8b 45 10             	mov    0x10(%ebp),%eax
  80171c:	01 d0                	add    %edx,%eax
  80171e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801724:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801729:	c9                   	leave  
  80172a:	c3                   	ret    

0080172b <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80172b:	55                   	push   %ebp
  80172c:	89 e5                	mov    %esp,%ebp
  80172e:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801731:	8b 45 08             	mov    0x8(%ebp),%eax
  801734:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801737:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80173e:	eb 4a                	jmp    80178a <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801740:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801743:	8b 45 08             	mov    0x8(%ebp),%eax
  801746:	01 c2                	add    %eax,%edx
  801748:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80174b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80174e:	01 c8                	add    %ecx,%eax
  801750:	8a 00                	mov    (%eax),%al
  801752:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801754:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801757:	8b 45 0c             	mov    0xc(%ebp),%eax
  80175a:	01 d0                	add    %edx,%eax
  80175c:	8a 00                	mov    (%eax),%al
  80175e:	3c 40                	cmp    $0x40,%al
  801760:	7e 25                	jle    801787 <str2lower+0x5c>
  801762:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801765:	8b 45 0c             	mov    0xc(%ebp),%eax
  801768:	01 d0                	add    %edx,%eax
  80176a:	8a 00                	mov    (%eax),%al
  80176c:	3c 5a                	cmp    $0x5a,%al
  80176e:	7f 17                	jg     801787 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801770:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801773:	8b 45 08             	mov    0x8(%ebp),%eax
  801776:	01 d0                	add    %edx,%eax
  801778:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80177b:	8b 55 08             	mov    0x8(%ebp),%edx
  80177e:	01 ca                	add    %ecx,%edx
  801780:	8a 12                	mov    (%edx),%dl
  801782:	83 c2 20             	add    $0x20,%edx
  801785:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801787:	ff 45 fc             	incl   -0x4(%ebp)
  80178a:	ff 75 0c             	pushl  0xc(%ebp)
  80178d:	e8 01 f8 ff ff       	call   800f93 <strlen>
  801792:	83 c4 04             	add    $0x4,%esp
  801795:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801798:	7f a6                	jg     801740 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  80179a:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80179d:	c9                   	leave  
  80179e:	c3                   	ret    

0080179f <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80179f:	55                   	push   %ebp
  8017a0:	89 e5                	mov    %esp,%ebp
  8017a2:	57                   	push   %edi
  8017a3:	56                   	push   %esi
  8017a4:	53                   	push   %ebx
  8017a5:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8017a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ab:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017ae:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8017b1:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8017b4:	8b 7d 18             	mov    0x18(%ebp),%edi
  8017b7:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8017ba:	cd 30                	int    $0x30
  8017bc:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8017bf:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8017c2:	83 c4 10             	add    $0x10,%esp
  8017c5:	5b                   	pop    %ebx
  8017c6:	5e                   	pop    %esi
  8017c7:	5f                   	pop    %edi
  8017c8:	5d                   	pop    %ebp
  8017c9:	c3                   	ret    

008017ca <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8017ca:	55                   	push   %ebp
  8017cb:	89 e5                	mov    %esp,%ebp
  8017cd:	83 ec 04             	sub    $0x4,%esp
  8017d0:	8b 45 10             	mov    0x10(%ebp),%eax
  8017d3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8017d6:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8017d9:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8017dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e0:	6a 00                	push   $0x0
  8017e2:	51                   	push   %ecx
  8017e3:	52                   	push   %edx
  8017e4:	ff 75 0c             	pushl  0xc(%ebp)
  8017e7:	50                   	push   %eax
  8017e8:	6a 00                	push   $0x0
  8017ea:	e8 b0 ff ff ff       	call   80179f <syscall>
  8017ef:	83 c4 18             	add    $0x18,%esp
}
  8017f2:	90                   	nop
  8017f3:	c9                   	leave  
  8017f4:	c3                   	ret    

008017f5 <sys_cgetc>:

int
sys_cgetc(void)
{
  8017f5:	55                   	push   %ebp
  8017f6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8017f8:	6a 00                	push   $0x0
  8017fa:	6a 00                	push   $0x0
  8017fc:	6a 00                	push   $0x0
  8017fe:	6a 00                	push   $0x0
  801800:	6a 00                	push   $0x0
  801802:	6a 02                	push   $0x2
  801804:	e8 96 ff ff ff       	call   80179f <syscall>
  801809:	83 c4 18             	add    $0x18,%esp
}
  80180c:	c9                   	leave  
  80180d:	c3                   	ret    

0080180e <sys_lock_cons>:

void sys_lock_cons(void)
{
  80180e:	55                   	push   %ebp
  80180f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801811:	6a 00                	push   $0x0
  801813:	6a 00                	push   $0x0
  801815:	6a 00                	push   $0x0
  801817:	6a 00                	push   $0x0
  801819:	6a 00                	push   $0x0
  80181b:	6a 03                	push   $0x3
  80181d:	e8 7d ff ff ff       	call   80179f <syscall>
  801822:	83 c4 18             	add    $0x18,%esp
}
  801825:	90                   	nop
  801826:	c9                   	leave  
  801827:	c3                   	ret    

00801828 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801828:	55                   	push   %ebp
  801829:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80182b:	6a 00                	push   $0x0
  80182d:	6a 00                	push   $0x0
  80182f:	6a 00                	push   $0x0
  801831:	6a 00                	push   $0x0
  801833:	6a 00                	push   $0x0
  801835:	6a 04                	push   $0x4
  801837:	e8 63 ff ff ff       	call   80179f <syscall>
  80183c:	83 c4 18             	add    $0x18,%esp
}
  80183f:	90                   	nop
  801840:	c9                   	leave  
  801841:	c3                   	ret    

00801842 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801842:	55                   	push   %ebp
  801843:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801845:	8b 55 0c             	mov    0xc(%ebp),%edx
  801848:	8b 45 08             	mov    0x8(%ebp),%eax
  80184b:	6a 00                	push   $0x0
  80184d:	6a 00                	push   $0x0
  80184f:	6a 00                	push   $0x0
  801851:	52                   	push   %edx
  801852:	50                   	push   %eax
  801853:	6a 08                	push   $0x8
  801855:	e8 45 ff ff ff       	call   80179f <syscall>
  80185a:	83 c4 18             	add    $0x18,%esp
}
  80185d:	c9                   	leave  
  80185e:	c3                   	ret    

0080185f <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80185f:	55                   	push   %ebp
  801860:	89 e5                	mov    %esp,%ebp
  801862:	56                   	push   %esi
  801863:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801864:	8b 75 18             	mov    0x18(%ebp),%esi
  801867:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80186a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80186d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801870:	8b 45 08             	mov    0x8(%ebp),%eax
  801873:	56                   	push   %esi
  801874:	53                   	push   %ebx
  801875:	51                   	push   %ecx
  801876:	52                   	push   %edx
  801877:	50                   	push   %eax
  801878:	6a 09                	push   $0x9
  80187a:	e8 20 ff ff ff       	call   80179f <syscall>
  80187f:	83 c4 18             	add    $0x18,%esp
}
  801882:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801885:	5b                   	pop    %ebx
  801886:	5e                   	pop    %esi
  801887:	5d                   	pop    %ebp
  801888:	c3                   	ret    

00801889 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801889:	55                   	push   %ebp
  80188a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80188c:	6a 00                	push   $0x0
  80188e:	6a 00                	push   $0x0
  801890:	6a 00                	push   $0x0
  801892:	6a 00                	push   $0x0
  801894:	ff 75 08             	pushl  0x8(%ebp)
  801897:	6a 0a                	push   $0xa
  801899:	e8 01 ff ff ff       	call   80179f <syscall>
  80189e:	83 c4 18             	add    $0x18,%esp
}
  8018a1:	c9                   	leave  
  8018a2:	c3                   	ret    

008018a3 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8018a3:	55                   	push   %ebp
  8018a4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8018a6:	6a 00                	push   $0x0
  8018a8:	6a 00                	push   $0x0
  8018aa:	6a 00                	push   $0x0
  8018ac:	ff 75 0c             	pushl  0xc(%ebp)
  8018af:	ff 75 08             	pushl  0x8(%ebp)
  8018b2:	6a 0b                	push   $0xb
  8018b4:	e8 e6 fe ff ff       	call   80179f <syscall>
  8018b9:	83 c4 18             	add    $0x18,%esp
}
  8018bc:	c9                   	leave  
  8018bd:	c3                   	ret    

008018be <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8018be:	55                   	push   %ebp
  8018bf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8018c1:	6a 00                	push   $0x0
  8018c3:	6a 00                	push   $0x0
  8018c5:	6a 00                	push   $0x0
  8018c7:	6a 00                	push   $0x0
  8018c9:	6a 00                	push   $0x0
  8018cb:	6a 0c                	push   $0xc
  8018cd:	e8 cd fe ff ff       	call   80179f <syscall>
  8018d2:	83 c4 18             	add    $0x18,%esp
}
  8018d5:	c9                   	leave  
  8018d6:	c3                   	ret    

008018d7 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8018d7:	55                   	push   %ebp
  8018d8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8018da:	6a 00                	push   $0x0
  8018dc:	6a 00                	push   $0x0
  8018de:	6a 00                	push   $0x0
  8018e0:	6a 00                	push   $0x0
  8018e2:	6a 00                	push   $0x0
  8018e4:	6a 0d                	push   $0xd
  8018e6:	e8 b4 fe ff ff       	call   80179f <syscall>
  8018eb:	83 c4 18             	add    $0x18,%esp
}
  8018ee:	c9                   	leave  
  8018ef:	c3                   	ret    

008018f0 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8018f0:	55                   	push   %ebp
  8018f1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8018f3:	6a 00                	push   $0x0
  8018f5:	6a 00                	push   $0x0
  8018f7:	6a 00                	push   $0x0
  8018f9:	6a 00                	push   $0x0
  8018fb:	6a 00                	push   $0x0
  8018fd:	6a 0e                	push   $0xe
  8018ff:	e8 9b fe ff ff       	call   80179f <syscall>
  801904:	83 c4 18             	add    $0x18,%esp
}
  801907:	c9                   	leave  
  801908:	c3                   	ret    

00801909 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801909:	55                   	push   %ebp
  80190a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80190c:	6a 00                	push   $0x0
  80190e:	6a 00                	push   $0x0
  801910:	6a 00                	push   $0x0
  801912:	6a 00                	push   $0x0
  801914:	6a 00                	push   $0x0
  801916:	6a 0f                	push   $0xf
  801918:	e8 82 fe ff ff       	call   80179f <syscall>
  80191d:	83 c4 18             	add    $0x18,%esp
}
  801920:	c9                   	leave  
  801921:	c3                   	ret    

00801922 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801922:	55                   	push   %ebp
  801923:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801925:	6a 00                	push   $0x0
  801927:	6a 00                	push   $0x0
  801929:	6a 00                	push   $0x0
  80192b:	6a 00                	push   $0x0
  80192d:	ff 75 08             	pushl  0x8(%ebp)
  801930:	6a 10                	push   $0x10
  801932:	e8 68 fe ff ff       	call   80179f <syscall>
  801937:	83 c4 18             	add    $0x18,%esp
}
  80193a:	c9                   	leave  
  80193b:	c3                   	ret    

0080193c <sys_scarce_memory>:

void sys_scarce_memory()
{
  80193c:	55                   	push   %ebp
  80193d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80193f:	6a 00                	push   $0x0
  801941:	6a 00                	push   $0x0
  801943:	6a 00                	push   $0x0
  801945:	6a 00                	push   $0x0
  801947:	6a 00                	push   $0x0
  801949:	6a 11                	push   $0x11
  80194b:	e8 4f fe ff ff       	call   80179f <syscall>
  801950:	83 c4 18             	add    $0x18,%esp
}
  801953:	90                   	nop
  801954:	c9                   	leave  
  801955:	c3                   	ret    

00801956 <sys_cputc>:

void
sys_cputc(const char c)
{
  801956:	55                   	push   %ebp
  801957:	89 e5                	mov    %esp,%ebp
  801959:	83 ec 04             	sub    $0x4,%esp
  80195c:	8b 45 08             	mov    0x8(%ebp),%eax
  80195f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801962:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801966:	6a 00                	push   $0x0
  801968:	6a 00                	push   $0x0
  80196a:	6a 00                	push   $0x0
  80196c:	6a 00                	push   $0x0
  80196e:	50                   	push   %eax
  80196f:	6a 01                	push   $0x1
  801971:	e8 29 fe ff ff       	call   80179f <syscall>
  801976:	83 c4 18             	add    $0x18,%esp
}
  801979:	90                   	nop
  80197a:	c9                   	leave  
  80197b:	c3                   	ret    

0080197c <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80197c:	55                   	push   %ebp
  80197d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80197f:	6a 00                	push   $0x0
  801981:	6a 00                	push   $0x0
  801983:	6a 00                	push   $0x0
  801985:	6a 00                	push   $0x0
  801987:	6a 00                	push   $0x0
  801989:	6a 14                	push   $0x14
  80198b:	e8 0f fe ff ff       	call   80179f <syscall>
  801990:	83 c4 18             	add    $0x18,%esp
}
  801993:	90                   	nop
  801994:	c9                   	leave  
  801995:	c3                   	ret    

00801996 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801996:	55                   	push   %ebp
  801997:	89 e5                	mov    %esp,%ebp
  801999:	83 ec 04             	sub    $0x4,%esp
  80199c:	8b 45 10             	mov    0x10(%ebp),%eax
  80199f:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8019a2:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8019a5:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8019a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8019ac:	6a 00                	push   $0x0
  8019ae:	51                   	push   %ecx
  8019af:	52                   	push   %edx
  8019b0:	ff 75 0c             	pushl  0xc(%ebp)
  8019b3:	50                   	push   %eax
  8019b4:	6a 15                	push   $0x15
  8019b6:	e8 e4 fd ff ff       	call   80179f <syscall>
  8019bb:	83 c4 18             	add    $0x18,%esp
}
  8019be:	c9                   	leave  
  8019bf:	c3                   	ret    

008019c0 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8019c0:	55                   	push   %ebp
  8019c1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8019c3:	8b 55 10             	mov    0x10(%ebp),%edx
  8019c6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019c9:	6a 00                	push   $0x0
  8019cb:	6a 00                	push   $0x0
  8019cd:	52                   	push   %edx
  8019ce:	50                   	push   %eax
  8019cf:	ff 75 08             	pushl  0x8(%ebp)
  8019d2:	6a 16                	push   $0x16
  8019d4:	e8 c6 fd ff ff       	call   80179f <syscall>
  8019d9:	83 c4 18             	add    $0x18,%esp
}
  8019dc:	c9                   	leave  
  8019dd:	c3                   	ret    

008019de <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8019de:	55                   	push   %ebp
  8019df:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8019e1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8019e7:	6a 00                	push   $0x0
  8019e9:	6a 00                	push   $0x0
  8019eb:	6a 00                	push   $0x0
  8019ed:	52                   	push   %edx
  8019ee:	50                   	push   %eax
  8019ef:	6a 17                	push   $0x17
  8019f1:	e8 a9 fd ff ff       	call   80179f <syscall>
  8019f6:	83 c4 18             	add    $0x18,%esp
}
  8019f9:	c9                   	leave  
  8019fa:	c3                   	ret    

008019fb <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8019fb:	55                   	push   %ebp
  8019fc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8019fe:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a01:	8b 45 08             	mov    0x8(%ebp),%eax
  801a04:	6a 00                	push   $0x0
  801a06:	6a 00                	push   $0x0
  801a08:	6a 00                	push   $0x0
  801a0a:	52                   	push   %edx
  801a0b:	50                   	push   %eax
  801a0c:	6a 18                	push   $0x18
  801a0e:	e8 8c fd ff ff       	call   80179f <syscall>
  801a13:	83 c4 18             	add    $0x18,%esp
}
  801a16:	c9                   	leave  
  801a17:	c3                   	ret    

00801a18 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801a18:	55                   	push   %ebp
  801a19:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801a1b:	8b 45 08             	mov    0x8(%ebp),%eax
  801a1e:	6a 00                	push   $0x0
  801a20:	ff 75 14             	pushl  0x14(%ebp)
  801a23:	ff 75 10             	pushl  0x10(%ebp)
  801a26:	ff 75 0c             	pushl  0xc(%ebp)
  801a29:	50                   	push   %eax
  801a2a:	6a 19                	push   $0x19
  801a2c:	e8 6e fd ff ff       	call   80179f <syscall>
  801a31:	83 c4 18             	add    $0x18,%esp
}
  801a34:	c9                   	leave  
  801a35:	c3                   	ret    

00801a36 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801a36:	55                   	push   %ebp
  801a37:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801a39:	8b 45 08             	mov    0x8(%ebp),%eax
  801a3c:	6a 00                	push   $0x0
  801a3e:	6a 00                	push   $0x0
  801a40:	6a 00                	push   $0x0
  801a42:	6a 00                	push   $0x0
  801a44:	50                   	push   %eax
  801a45:	6a 1a                	push   $0x1a
  801a47:	e8 53 fd ff ff       	call   80179f <syscall>
  801a4c:	83 c4 18             	add    $0x18,%esp
}
  801a4f:	90                   	nop
  801a50:	c9                   	leave  
  801a51:	c3                   	ret    

00801a52 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801a52:	55                   	push   %ebp
  801a53:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801a55:	8b 45 08             	mov    0x8(%ebp),%eax
  801a58:	6a 00                	push   $0x0
  801a5a:	6a 00                	push   $0x0
  801a5c:	6a 00                	push   $0x0
  801a5e:	6a 00                	push   $0x0
  801a60:	50                   	push   %eax
  801a61:	6a 1b                	push   $0x1b
  801a63:	e8 37 fd ff ff       	call   80179f <syscall>
  801a68:	83 c4 18             	add    $0x18,%esp
}
  801a6b:	c9                   	leave  
  801a6c:	c3                   	ret    

00801a6d <sys_getenvid>:

int32 sys_getenvid(void)
{
  801a6d:	55                   	push   %ebp
  801a6e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801a70:	6a 00                	push   $0x0
  801a72:	6a 00                	push   $0x0
  801a74:	6a 00                	push   $0x0
  801a76:	6a 00                	push   $0x0
  801a78:	6a 00                	push   $0x0
  801a7a:	6a 05                	push   $0x5
  801a7c:	e8 1e fd ff ff       	call   80179f <syscall>
  801a81:	83 c4 18             	add    $0x18,%esp
}
  801a84:	c9                   	leave  
  801a85:	c3                   	ret    

00801a86 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801a86:	55                   	push   %ebp
  801a87:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801a89:	6a 00                	push   $0x0
  801a8b:	6a 00                	push   $0x0
  801a8d:	6a 00                	push   $0x0
  801a8f:	6a 00                	push   $0x0
  801a91:	6a 00                	push   $0x0
  801a93:	6a 06                	push   $0x6
  801a95:	e8 05 fd ff ff       	call   80179f <syscall>
  801a9a:	83 c4 18             	add    $0x18,%esp
}
  801a9d:	c9                   	leave  
  801a9e:	c3                   	ret    

00801a9f <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801a9f:	55                   	push   %ebp
  801aa0:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801aa2:	6a 00                	push   $0x0
  801aa4:	6a 00                	push   $0x0
  801aa6:	6a 00                	push   $0x0
  801aa8:	6a 00                	push   $0x0
  801aaa:	6a 00                	push   $0x0
  801aac:	6a 07                	push   $0x7
  801aae:	e8 ec fc ff ff       	call   80179f <syscall>
  801ab3:	83 c4 18             	add    $0x18,%esp
}
  801ab6:	c9                   	leave  
  801ab7:	c3                   	ret    

00801ab8 <sys_exit_env>:


void sys_exit_env(void)
{
  801ab8:	55                   	push   %ebp
  801ab9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801abb:	6a 00                	push   $0x0
  801abd:	6a 00                	push   $0x0
  801abf:	6a 00                	push   $0x0
  801ac1:	6a 00                	push   $0x0
  801ac3:	6a 00                	push   $0x0
  801ac5:	6a 1c                	push   $0x1c
  801ac7:	e8 d3 fc ff ff       	call   80179f <syscall>
  801acc:	83 c4 18             	add    $0x18,%esp
}
  801acf:	90                   	nop
  801ad0:	c9                   	leave  
  801ad1:	c3                   	ret    

00801ad2 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801ad2:	55                   	push   %ebp
  801ad3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801ad5:	6a 00                	push   $0x0
  801ad7:	6a 00                	push   $0x0
  801ad9:	ff 75 10             	pushl  0x10(%ebp)
  801adc:	ff 75 0c             	pushl  0xc(%ebp)
  801adf:	ff 75 08             	pushl  0x8(%ebp)
  801ae2:	6a 13                	push   $0x13
  801ae4:	e8 b6 fc ff ff       	call   80179f <syscall>
  801ae9:	83 c4 18             	add    $0x18,%esp
	return ;
  801aec:	90                   	nop
}
  801aed:	c9                   	leave  
  801aee:	c3                   	ret    

00801aef <sys_rcr2>:
uint32 sys_rcr2()
{
  801aef:	55                   	push   %ebp
  801af0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801af2:	6a 00                	push   $0x0
  801af4:	6a 00                	push   $0x0
  801af6:	6a 00                	push   $0x0
  801af8:	6a 00                	push   $0x0
  801afa:	6a 00                	push   $0x0
  801afc:	6a 1e                	push   $0x1e
  801afe:	e8 9c fc ff ff       	call   80179f <syscall>
  801b03:	83 c4 18             	add    $0x18,%esp
}
  801b06:	c9                   	leave  
  801b07:	c3                   	ret    

00801b08 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801b08:	55                   	push   %ebp
  801b09:	89 e5                	mov    %esp,%ebp
  801b0b:	83 ec 04             	sub    $0x4,%esp
  801b0e:	8b 45 08             	mov    0x8(%ebp),%eax
  801b11:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801b14:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801b18:	6a 00                	push   $0x0
  801b1a:	6a 00                	push   $0x0
  801b1c:	6a 00                	push   $0x0
  801b1e:	6a 00                	push   $0x0
  801b20:	50                   	push   %eax
  801b21:	6a 1f                	push   $0x1f
  801b23:	e8 77 fc ff ff       	call   80179f <syscall>
  801b28:	83 c4 18             	add    $0x18,%esp
	return ;
  801b2b:	90                   	nop
}
  801b2c:	c9                   	leave  
  801b2d:	c3                   	ret    

00801b2e <rsttst>:
void rsttst()
{
  801b2e:	55                   	push   %ebp
  801b2f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801b31:	6a 00                	push   $0x0
  801b33:	6a 00                	push   $0x0
  801b35:	6a 00                	push   $0x0
  801b37:	6a 00                	push   $0x0
  801b39:	6a 00                	push   $0x0
  801b3b:	6a 21                	push   $0x21
  801b3d:	e8 5d fc ff ff       	call   80179f <syscall>
  801b42:	83 c4 18             	add    $0x18,%esp
	return ;
  801b45:	90                   	nop
}
  801b46:	c9                   	leave  
  801b47:	c3                   	ret    

00801b48 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801b48:	55                   	push   %ebp
  801b49:	89 e5                	mov    %esp,%ebp
  801b4b:	83 ec 04             	sub    $0x4,%esp
  801b4e:	8b 45 14             	mov    0x14(%ebp),%eax
  801b51:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801b54:	8b 55 18             	mov    0x18(%ebp),%edx
  801b57:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801b5b:	52                   	push   %edx
  801b5c:	50                   	push   %eax
  801b5d:	ff 75 10             	pushl  0x10(%ebp)
  801b60:	ff 75 0c             	pushl  0xc(%ebp)
  801b63:	ff 75 08             	pushl  0x8(%ebp)
  801b66:	6a 20                	push   $0x20
  801b68:	e8 32 fc ff ff       	call   80179f <syscall>
  801b6d:	83 c4 18             	add    $0x18,%esp
	return ;
  801b70:	90                   	nop
}
  801b71:	c9                   	leave  
  801b72:	c3                   	ret    

00801b73 <chktst>:
void chktst(uint32 n)
{
  801b73:	55                   	push   %ebp
  801b74:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801b76:	6a 00                	push   $0x0
  801b78:	6a 00                	push   $0x0
  801b7a:	6a 00                	push   $0x0
  801b7c:	6a 00                	push   $0x0
  801b7e:	ff 75 08             	pushl  0x8(%ebp)
  801b81:	6a 22                	push   $0x22
  801b83:	e8 17 fc ff ff       	call   80179f <syscall>
  801b88:	83 c4 18             	add    $0x18,%esp
	return ;
  801b8b:	90                   	nop
}
  801b8c:	c9                   	leave  
  801b8d:	c3                   	ret    

00801b8e <inctst>:

void inctst()
{
  801b8e:	55                   	push   %ebp
  801b8f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801b91:	6a 00                	push   $0x0
  801b93:	6a 00                	push   $0x0
  801b95:	6a 00                	push   $0x0
  801b97:	6a 00                	push   $0x0
  801b99:	6a 00                	push   $0x0
  801b9b:	6a 23                	push   $0x23
  801b9d:	e8 fd fb ff ff       	call   80179f <syscall>
  801ba2:	83 c4 18             	add    $0x18,%esp
	return ;
  801ba5:	90                   	nop
}
  801ba6:	c9                   	leave  
  801ba7:	c3                   	ret    

00801ba8 <gettst>:
uint32 gettst()
{
  801ba8:	55                   	push   %ebp
  801ba9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801bab:	6a 00                	push   $0x0
  801bad:	6a 00                	push   $0x0
  801baf:	6a 00                	push   $0x0
  801bb1:	6a 00                	push   $0x0
  801bb3:	6a 00                	push   $0x0
  801bb5:	6a 24                	push   $0x24
  801bb7:	e8 e3 fb ff ff       	call   80179f <syscall>
  801bbc:	83 c4 18             	add    $0x18,%esp
}
  801bbf:	c9                   	leave  
  801bc0:	c3                   	ret    

00801bc1 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801bc1:	55                   	push   %ebp
  801bc2:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801bc4:	6a 00                	push   $0x0
  801bc6:	6a 00                	push   $0x0
  801bc8:	6a 00                	push   $0x0
  801bca:	6a 00                	push   $0x0
  801bcc:	6a 00                	push   $0x0
  801bce:	6a 25                	push   $0x25
  801bd0:	e8 ca fb ff ff       	call   80179f <syscall>
  801bd5:	83 c4 18             	add    $0x18,%esp
  801bd8:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801bdd:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801be2:	c9                   	leave  
  801be3:	c3                   	ret    

00801be4 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801be4:	55                   	push   %ebp
  801be5:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801be7:	8b 45 08             	mov    0x8(%ebp),%eax
  801bea:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801bef:	6a 00                	push   $0x0
  801bf1:	6a 00                	push   $0x0
  801bf3:	6a 00                	push   $0x0
  801bf5:	6a 00                	push   $0x0
  801bf7:	ff 75 08             	pushl  0x8(%ebp)
  801bfa:	6a 26                	push   $0x26
  801bfc:	e8 9e fb ff ff       	call   80179f <syscall>
  801c01:	83 c4 18             	add    $0x18,%esp
	return ;
  801c04:	90                   	nop
}
  801c05:	c9                   	leave  
  801c06:	c3                   	ret    

00801c07 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801c07:	55                   	push   %ebp
  801c08:	89 e5                	mov    %esp,%ebp
  801c0a:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801c0b:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801c0e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801c11:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c14:	8b 45 08             	mov    0x8(%ebp),%eax
  801c17:	6a 00                	push   $0x0
  801c19:	53                   	push   %ebx
  801c1a:	51                   	push   %ecx
  801c1b:	52                   	push   %edx
  801c1c:	50                   	push   %eax
  801c1d:	6a 27                	push   $0x27
  801c1f:	e8 7b fb ff ff       	call   80179f <syscall>
  801c24:	83 c4 18             	add    $0x18,%esp
}
  801c27:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801c2a:	c9                   	leave  
  801c2b:	c3                   	ret    

00801c2c <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801c2c:	55                   	push   %ebp
  801c2d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801c2f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c32:	8b 45 08             	mov    0x8(%ebp),%eax
  801c35:	6a 00                	push   $0x0
  801c37:	6a 00                	push   $0x0
  801c39:	6a 00                	push   $0x0
  801c3b:	52                   	push   %edx
  801c3c:	50                   	push   %eax
  801c3d:	6a 28                	push   $0x28
  801c3f:	e8 5b fb ff ff       	call   80179f <syscall>
  801c44:	83 c4 18             	add    $0x18,%esp
}
  801c47:	c9                   	leave  
  801c48:	c3                   	ret    

00801c49 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801c49:	55                   	push   %ebp
  801c4a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801c4c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801c4f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c52:	8b 45 08             	mov    0x8(%ebp),%eax
  801c55:	6a 00                	push   $0x0
  801c57:	51                   	push   %ecx
  801c58:	ff 75 10             	pushl  0x10(%ebp)
  801c5b:	52                   	push   %edx
  801c5c:	50                   	push   %eax
  801c5d:	6a 29                	push   $0x29
  801c5f:	e8 3b fb ff ff       	call   80179f <syscall>
  801c64:	83 c4 18             	add    $0x18,%esp
}
  801c67:	c9                   	leave  
  801c68:	c3                   	ret    

00801c69 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801c69:	55                   	push   %ebp
  801c6a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801c6c:	6a 00                	push   $0x0
  801c6e:	6a 00                	push   $0x0
  801c70:	ff 75 10             	pushl  0x10(%ebp)
  801c73:	ff 75 0c             	pushl  0xc(%ebp)
  801c76:	ff 75 08             	pushl  0x8(%ebp)
  801c79:	6a 12                	push   $0x12
  801c7b:	e8 1f fb ff ff       	call   80179f <syscall>
  801c80:	83 c4 18             	add    $0x18,%esp
	return ;
  801c83:	90                   	nop
}
  801c84:	c9                   	leave  
  801c85:	c3                   	ret    

00801c86 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801c86:	55                   	push   %ebp
  801c87:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801c89:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c8c:	8b 45 08             	mov    0x8(%ebp),%eax
  801c8f:	6a 00                	push   $0x0
  801c91:	6a 00                	push   $0x0
  801c93:	6a 00                	push   $0x0
  801c95:	52                   	push   %edx
  801c96:	50                   	push   %eax
  801c97:	6a 2a                	push   $0x2a
  801c99:	e8 01 fb ff ff       	call   80179f <syscall>
  801c9e:	83 c4 18             	add    $0x18,%esp
	return;
  801ca1:	90                   	nop
}
  801ca2:	c9                   	leave  
  801ca3:	c3                   	ret    

00801ca4 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801ca4:	55                   	push   %ebp
  801ca5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801ca7:	6a 00                	push   $0x0
  801ca9:	6a 00                	push   $0x0
  801cab:	6a 00                	push   $0x0
  801cad:	6a 00                	push   $0x0
  801caf:	6a 00                	push   $0x0
  801cb1:	6a 2b                	push   $0x2b
  801cb3:	e8 e7 fa ff ff       	call   80179f <syscall>
  801cb8:	83 c4 18             	add    $0x18,%esp
}
  801cbb:	c9                   	leave  
  801cbc:	c3                   	ret    

00801cbd <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801cbd:	55                   	push   %ebp
  801cbe:	89 e5                	mov    %esp,%ebp
  801cc0:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801cc3:	83 ec 04             	sub    $0x4,%esp
  801cc6:	68 08 2d 80 00       	push   $0x802d08
  801ccb:	68 0a 01 00 00       	push   $0x10a
  801cd0:	68 18 2d 80 00       	push   $0x802d18
  801cd5:	e8 12 e9 ff ff       	call   8005ec <_panic>

00801cda <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801cda:	55                   	push   %ebp
  801cdb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801cdd:	6a 00                	push   $0x0
  801cdf:	6a 00                	push   $0x0
  801ce1:	6a 00                	push   $0x0
  801ce3:	ff 75 0c             	pushl  0xc(%ebp)
  801ce6:	ff 75 08             	pushl  0x8(%ebp)
  801ce9:	6a 33                	push   $0x33
  801ceb:	e8 af fa ff ff       	call   80179f <syscall>
  801cf0:	83 c4 18             	add    $0x18,%esp
	return;
  801cf3:	90                   	nop
}
  801cf4:	c9                   	leave  
  801cf5:	c3                   	ret    

00801cf6 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801cf6:	55                   	push   %ebp
  801cf7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801cf9:	6a 00                	push   $0x0
  801cfb:	6a 00                	push   $0x0
  801cfd:	6a 00                	push   $0x0
  801cff:	ff 75 0c             	pushl  0xc(%ebp)
  801d02:	ff 75 08             	pushl  0x8(%ebp)
  801d05:	6a 34                	push   $0x34
  801d07:	e8 93 fa ff ff       	call   80179f <syscall>
  801d0c:	83 c4 18             	add    $0x18,%esp
	return ;
  801d0f:	90                   	nop
}
  801d10:	c9                   	leave  
  801d11:	c3                   	ret    

00801d12 <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  801d12:	55                   	push   %ebp
  801d13:	89 e5                	mov    %esp,%ebp
  801d15:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  801d18:	8b 55 08             	mov    0x8(%ebp),%edx
  801d1b:	89 d0                	mov    %edx,%eax
  801d1d:	c1 e0 02             	shl    $0x2,%eax
  801d20:	01 d0                	add    %edx,%eax
  801d22:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801d29:	01 d0                	add    %edx,%eax
  801d2b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801d32:	01 d0                	add    %edx,%eax
  801d34:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801d3b:	01 d0                	add    %edx,%eax
  801d3d:	c1 e0 04             	shl    $0x4,%eax
  801d40:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  801d43:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801d4a:	0f 31                	rdtsc  
  801d4c:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801d4f:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801d52:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d55:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801d58:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801d5b:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801d5e:	eb 46                	jmp    801da6 <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801d60:	0f 31                	rdtsc  
  801d62:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801d65:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801d68:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801d6b:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801d6e:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801d71:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  801d74:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801d77:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d7a:	29 c2                	sub    %eax,%edx
  801d7c:	89 d0                	mov    %edx,%eax
  801d7e:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  801d81:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801d84:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d87:	89 d1                	mov    %edx,%ecx
  801d89:	29 c1                	sub    %eax,%ecx
  801d8b:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801d8e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d91:	39 c2                	cmp    %eax,%edx
  801d93:	0f 97 c0             	seta   %al
  801d96:	0f b6 c0             	movzbl %al,%eax
  801d99:	29 c1                	sub    %eax,%ecx
  801d9b:	89 c8                	mov    %ecx,%eax
  801d9d:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  801da0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801da3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801da6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801da9:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801dac:	72 b2                	jb     801d60 <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  801dae:	90                   	nop
  801daf:	c9                   	leave  
  801db0:	c3                   	ret    

00801db1 <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  801db1:	55                   	push   %ebp
  801db2:	89 e5                	mov    %esp,%ebp
  801db4:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  801db7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  801dbe:	eb 03                	jmp    801dc3 <busy_wait+0x12>
  801dc0:	ff 45 fc             	incl   -0x4(%ebp)
  801dc3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801dc6:	3b 45 08             	cmp    0x8(%ebp),%eax
  801dc9:	72 f5                	jb     801dc0 <busy_wait+0xf>
	return i;
  801dcb:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801dce:	c9                   	leave  
  801dcf:	c3                   	ret    

00801dd0 <ipc_create_data_message>:
#include<inc/error.h>

/********************/
/*User IPC Functions*/
/********************/
int ipc_create_data_message(uint8 *data, uint16 length, struct Message *msg) {
  801dd0:	55                   	push   %ebp
  801dd1:	89 e5                	mov    %esp,%ebp
  801dd3:	83 ec 14             	sub    $0x14,%esp
  801dd6:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dd9:	66 89 45 ec          	mov    %ax,-0x14(%ebp)
	//TODO: [PROJECT'26.IM#4] IPC#1 - [1] ipc_create_data_message
	//Your code is here
	//Comment the following line
	//panic("ipc_create_data_message() is not implemented yet...!!");
	//Note: msg is a return param (passed by reference)
	if(msg== NULL)return E_MB_OPER_FAILED;
  801ddd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801de1:	75 07                	jne    801dea <ipc_create_data_message+0x1a>
  801de3:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801de8:	eb 68                	jmp    801e52 <ipc_create_data_message+0x82>
	if(length > MSG_MAX_SIZE) return E_MB_INV_MSG;
  801dea:	66 81 7d ec 80 00    	cmpw   $0x80,-0x14(%ebp)
  801df0:	76 07                	jbe    801df9 <ipc_create_data_message+0x29>
  801df2:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  801df7:	eb 59                	jmp    801e52 <ipc_create_data_message+0x82>
	if(length>0 && data==NULL) return E_MB_INV_MSG;
  801df9:	66 83 7d ec 00       	cmpw   $0x0,-0x14(%ebp)
  801dfe:	74 0d                	je     801e0d <ipc_create_data_message+0x3d>
  801e00:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801e04:	75 07                	jne    801e0d <ipc_create_data_message+0x3d>
  801e06:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  801e0b:	eb 45                	jmp    801e52 <ipc_create_data_message+0x82>
	msg->type =MSG_DATA;
  801e0d:	8b 45 10             	mov    0x10(%ebp),%eax
  801e10:	c6 40 08 01          	movb   $0x1,0x8(%eax)
	msg->length = length;
  801e14:	8b 55 10             	mov    0x10(%ebp),%edx
  801e17:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e1a:	66 89 82 89 00 00 00 	mov    %ax,0x89(%edx)
	for(int i =0; i<length;i++)msg->data[i]=data[i];
  801e21:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801e28:	eb 1a                	jmp    801e44 <ipc_create_data_message+0x74>
  801e2a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e2d:	8b 45 08             	mov    0x8(%ebp),%eax
  801e30:	01 d0                	add    %edx,%eax
  801e32:	8a 00                	mov    (%eax),%al
  801e34:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e37:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e3a:	01 ca                	add    %ecx,%edx
  801e3c:	83 c2 09             	add    $0x9,%edx
  801e3f:	88 02                	mov    %al,(%edx)
  801e41:	ff 45 fc             	incl   -0x4(%ebp)
  801e44:	0f b7 45 ec          	movzwl -0x14(%ebp),%eax
  801e48:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801e4b:	7f dd                	jg     801e2a <ipc_create_data_message+0x5a>
	return 0;
  801e4d:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801e52:	c9                   	leave  
  801e53:	c3                   	ret    

00801e54 <ipc_send>:


int ipc_send(uint32 destMailboxHandle, struct Message *msg) {
  801e54:	55                   	push   %ebp
  801e55:	89 e5                	mov    %esp,%ebp
  801e57:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [4] ipc_send
	//Your code is here
	//Comment the following line
	//panic("ipc_send() is not implemented yet...!!");
	if(msg==NULL)return E_MB_OPER_FAILED;
  801e5a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801e5e:	75 07                	jne    801e67 <ipc_send+0x13>
  801e60:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801e65:	eb 6b                	jmp    801ed2 <ipc_send+0x7e>
	if(msg->type==MSG_DATA && msg->length>MSG_MAX_SIZE) return E_MB_OPER_FAILED;
  801e67:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e6a:	8a 40 08             	mov    0x8(%eax),%al
  801e6d:	3c 01                	cmp    $0x1,%al
  801e6f:	75 17                	jne    801e88 <ipc_send+0x34>
  801e71:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e74:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801e7b:	66 3d 80 00          	cmp    $0x80,%ax
  801e7f:	76 07                	jbe    801e88 <ipc_send+0x34>
  801e81:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801e86:	eb 4a                	jmp    801ed2 <ipc_send+0x7e>
	if(msg->senderID!=myEnv->env_id) return E_MB_OPER_FAILED;
  801e88:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e8b:	8b 10                	mov    (%eax),%edx
  801e8d:	a1 20 30 80 00       	mov    0x803020,%eax
  801e92:	8b 00                	mov    (%eax),%eax
  801e94:	39 c2                	cmp    %eax,%edx
  801e96:	74 07                	je     801e9f <ipc_send+0x4b>
  801e98:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801e9d:	eb 33                	jmp    801ed2 <ipc_send+0x7e>
	int Elro;
	Elro=sys_ipc_send(destMailboxHandle,msg);
  801e9f:	83 ec 08             	sub    $0x8,%esp
  801ea2:	ff 75 0c             	pushl  0xc(%ebp)
  801ea5:	ff 75 08             	pushl  0x8(%ebp)
  801ea8:	e8 f6 02 00 00       	call   8021a3 <sys_ipc_send>
  801ead:	83 c4 10             	add    $0x10,%esp
  801eb0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(Elro<0) panic("ipcSend failed");
  801eb3:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801eb7:	79 14                	jns    801ecd <ipc_send+0x79>
  801eb9:	83 ec 04             	sub    $0x4,%esp
  801ebc:	68 28 2d 80 00       	push   $0x802d28
  801ec1:	6a 29                	push   $0x29
  801ec3:	68 37 2d 80 00       	push   $0x802d37
  801ec8:	e8 1f e7 ff ff       	call   8005ec <_panic>
	return 0;
  801ecd:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801ed2:	c9                   	leave  
  801ed3:	c3                   	ret    

00801ed4 <ipc_receive>:


int ipc_receive(uint32 srcMailboxHandle, struct Message *msg) {
  801ed4:	55                   	push   %ebp
  801ed5:	89 e5                	mov    %esp,%ebp
  801ed7:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [6] ipc_receive
	//Your code is here
	//Comment the following line
	//panic("ipc_receive() is not implemented yet...!!");
	if(msg == NULL)return E_MB_OPER_FAILED;
  801eda:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801ede:	75 07                	jne    801ee7 <ipc_receive+0x13>
  801ee0:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801ee5:	eb 6d                	jmp    801f54 <ipc_receive+0x80>
	if(msg->length>MSG_MAX_SIZE) return E_MB_OPER_FAILED;
  801ee7:	8b 45 0c             	mov    0xc(%ebp),%eax
  801eea:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801ef1:	66 3d 80 00          	cmp    $0x80,%ax
  801ef5:	76 07                	jbe    801efe <ipc_receive+0x2a>
  801ef7:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801efc:	eb 56                	jmp    801f54 <ipc_receive+0x80>
	if((msg->receiverID!= myEnv->env_id)&&(msg->receiverID!=UINT_MAX)) return E_MB_OPER_FAILED;
  801efe:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f01:	8b 50 04             	mov    0x4(%eax),%edx
  801f04:	a1 20 30 80 00       	mov    0x803020,%eax
  801f09:	8b 00                	mov    (%eax),%eax
  801f0b:	39 c2                	cmp    %eax,%edx
  801f0d:	74 12                	je     801f21 <ipc_receive+0x4d>
  801f0f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f12:	8b 40 04             	mov    0x4(%eax),%eax
  801f15:	83 f8 ff             	cmp    $0xffffffff,%eax
  801f18:	74 07                	je     801f21 <ipc_receive+0x4d>
  801f1a:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801f1f:	eb 33                	jmp    801f54 <ipc_receive+0x80>
	int Elroo;
	Elroo=sys_ipc_receive(srcMailboxHandle,msg);
  801f21:	83 ec 08             	sub    $0x8,%esp
  801f24:	ff 75 0c             	pushl  0xc(%ebp)
  801f27:	ff 75 08             	pushl  0x8(%ebp)
  801f2a:	e8 96 02 00 00       	call   8021c5 <sys_ipc_receive>
  801f2f:	83 c4 10             	add    $0x10,%esp
  801f32:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(Elroo < 0) panic("ipcReceive failed");
  801f35:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801f39:	79 14                	jns    801f4f <ipc_receive+0x7b>
  801f3b:	83 ec 04             	sub    $0x4,%esp
  801f3e:	68 41 2d 80 00       	push   $0x802d41
  801f43:	6a 38                	push   $0x38
  801f45:	68 37 2d 80 00       	push   $0x802d37
  801f4a:	e8 9d e6 ff ff       	call   8005ec <_panic>
	return 0;
  801f4f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801f54:	c9                   	leave  
  801f55:	c3                   	ret    

00801f56 <ipc_broadcast>:

int ipc_broadcast(uint32 destMailboxHandle, struct Message *msg) {
  801f56:	55                   	push   %ebp
  801f57:	89 e5                	mov    %esp,%ebp
  801f59:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#5] IPC#2 - [6] ipc_broadcast
	//Your code is here
	//Comment the following line
	//panic("ipc_broadcast() is not implemented yet...!!");
    if(msg==NULL || (msg->type==MSG_DATA && msg->length>MSG_MAX_SIZE)) return E_MB_OPER_FAILED;
  801f5c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801f60:	74 1a                	je     801f7c <ipc_broadcast+0x26>
  801f62:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f65:	8a 40 08             	mov    0x8(%eax),%al
  801f68:	3c 01                	cmp    $0x1,%al
  801f6a:	75 17                	jne    801f83 <ipc_broadcast+0x2d>
  801f6c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f6f:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801f76:	66 3d 80 00          	cmp    $0x80,%ax
  801f7a:	76 07                	jbe    801f83 <ipc_broadcast+0x2d>
  801f7c:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801f81:	eb 53                	jmp    801fd6 <ipc_broadcast+0x80>
    if(msg->senderID!=myEnv->env_id || msg->receiverID!=UINT_MAX) return E_MB_OPER_FAILED;
  801f83:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f86:	8b 10                	mov    (%eax),%edx
  801f88:	a1 20 30 80 00       	mov    0x803020,%eax
  801f8d:	8b 00                	mov    (%eax),%eax
  801f8f:	39 c2                	cmp    %eax,%edx
  801f91:	75 0b                	jne    801f9e <ipc_broadcast+0x48>
  801f93:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f96:	8b 40 04             	mov    0x4(%eax),%eax
  801f99:	83 f8 ff             	cmp    $0xffffffff,%eax
  801f9c:	74 07                	je     801fa5 <ipc_broadcast+0x4f>
  801f9e:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801fa3:	eb 31                	jmp    801fd6 <ipc_broadcast+0x80>
    int x=sys_ipc_broadcast(destMailboxHandle,msg);
  801fa5:	83 ec 08             	sub    $0x8,%esp
  801fa8:	ff 75 0c             	pushl  0xc(%ebp)
  801fab:	ff 75 08             	pushl  0x8(%ebp)
  801fae:	e8 34 02 00 00       	call   8021e7 <sys_ipc_broadcast>
  801fb3:	83 c4 10             	add    $0x10,%esp
  801fb6:	89 45 f4             	mov    %eax,-0xc(%ebp)
    if(x<0) panic("error in broadcast");
  801fb9:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801fbd:	79 14                	jns    801fd3 <ipc_broadcast+0x7d>
  801fbf:	83 ec 04             	sub    $0x4,%esp
  801fc2:	68 53 2d 80 00       	push   $0x802d53
  801fc7:	6a 44                	push   $0x44
  801fc9:	68 37 2d 80 00       	push   $0x802d37
  801fce:	e8 19 e6 ff ff       	call   8005ec <_panic>
    return x;
  801fd3:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801fd6:	c9                   	leave  
  801fd7:	c3                   	ret    

00801fd8 <ipc_create_mailbox>:
/******************************************************************************/
//TODO: [PROJECT'26.IM#5] IPC#2 - [0] GIVEN FUNCTIONS
int ipc_create_mailbox(char *mailboxName)
{
  801fd8:	55                   	push   %ebp
  801fd9:	89 e5                	mov    %esp,%ebp
  801fdb:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  801fde:	a1 20 30 80 00       	mov    0x803020,%eax
  801fe3:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  801fe9:	83 f8 20             	cmp    $0x20,%eax
  801fec:	75 21                	jne    80200f <ipc_create_mailbox+0x37>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't create more\n", myEnv->env_id);
  801fee:	a1 20 30 80 00       	mov    0x803020,%eax
  801ff3:	8b 00                	mov    (%eax),%eax
  801ff5:	83 ec 04             	sub    $0x4,%esp
  801ff8:	50                   	push   %eax
  801ff9:	68 68 2d 80 00       	push   $0x802d68
  801ffe:	6a 7c                	push   $0x7c
  802000:	e8 e2 e8 ff ff       	call   8008e7 <cprintf_colored>
  802005:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  802008:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80200d:	eb 21                	jmp    802030 <ipc_create_mailbox+0x58>
	}
	//2. Call sys_ipc_create_mailbox()
	int ret = sys_ipc_create_mailbox(mailboxName);
  80200f:	83 ec 0c             	sub    $0xc,%esp
  802012:	ff 75 08             	pushl  0x8(%ebp)
  802015:	e8 48 01 00 00       	call   802162 <sys_ipc_create_mailbox>
  80201a:	83 c4 10             	add    $0x10,%esp
  80201d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//3. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  802020:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802024:	79 07                	jns    80202d <ipc_create_mailbox+0x55>
  802026:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80202b:	eb 03                	jmp    802030 <ipc_create_mailbox+0x58>
	return ret;
  80202d:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802030:	c9                   	leave  
  802031:	c3                   	ret    

00802032 <ipc_delete_mailbox>:
int ipc_delete_mailbox(uint32 mailboxHandle)
{
  802032:	55                   	push   %ebp
  802033:	89 e5                	mov    %esp,%ebp
  802035:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_delete_mailbox()
	int ret = sys_ipc_delete_mailbox(mailboxHandle);
  802038:	83 ec 0c             	sub    $0xc,%esp
  80203b:	ff 75 08             	pushl  0x8(%ebp)
  80203e:	e8 40 01 00 00       	call   802183 <sys_ipc_delete_mailbox>
  802043:	83 c4 10             	add    $0x10,%esp
  802046:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  802049:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80204d:	79 07                	jns    802056 <ipc_delete_mailbox+0x24>
  80204f:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  802054:	eb 05                	jmp    80205b <ipc_delete_mailbox+0x29>
	return 0;
  802056:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80205b:	c9                   	leave  
  80205c:	c3                   	ret    

0080205d <ipc_connect>:
int ipc_connect(uint32 ownerID, char *mailboxName, uint8 connectType)
{
  80205d:	55                   	push   %ebp
  80205e:	89 e5                	mov    %esp,%ebp
  802060:	83 ec 28             	sub    $0x28,%esp
  802063:	8b 45 10             	mov    0x10(%ebp),%eax
  802066:	88 45 e4             	mov    %al,-0x1c(%ebp)
	//panic("not implemented yet!");
	//1. If type = MB_OWNER, print error message and return E_MB_OPER_FAILED
	if (connectType == MB_OWNER)
  802069:	80 7d e4 01          	cmpb   $0x1,-0x1c(%ebp)
  80206d:	75 21                	jne    802090 <ipc_connect+0x33>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] is already the owner of %x mailbox! can't connect to it\n", myEnv->env_id, mailboxName);
  80206f:	a1 20 30 80 00       	mov    0x803020,%eax
  802074:	8b 00                	mov    (%eax),%eax
  802076:	ff 75 0c             	pushl  0xc(%ebp)
  802079:	50                   	push   %eax
  80207a:	68 9c 2d 80 00       	push   $0x802d9c
  80207f:	6a 7c                	push   $0x7c
  802081:	e8 61 e8 ff ff       	call   8008e7 <cprintf_colored>
  802086:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  802089:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80208e:	eb 5a                	jmp    8020ea <ipc_connect+0x8d>
	}
	//2. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  802090:	a1 20 30 80 00       	mov    0x803020,%eax
  802095:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  80209b:	83 f8 20             	cmp    $0x20,%eax
  80209e:	75 21                	jne    8020c1 <ipc_connect+0x64>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't connect more\n", myEnv->env_id);
  8020a0:	a1 20 30 80 00       	mov    0x803020,%eax
  8020a5:	8b 00                	mov    (%eax),%eax
  8020a7:	83 ec 04             	sub    $0x4,%esp
  8020aa:	50                   	push   %eax
  8020ab:	68 dc 2d 80 00       	push   $0x802ddc
  8020b0:	6a 7c                	push   $0x7c
  8020b2:	e8 30 e8 ff ff       	call   8008e7 <cprintf_colored>
  8020b7:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  8020ba:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8020bf:	eb 29                	jmp    8020ea <ipc_connect+0x8d>
	}
	//3. Call sys_ipc_connect()
	int ret = sys_ipc_connect(ownerID, mailboxName, connectType);
  8020c1:	0f b6 45 e4          	movzbl -0x1c(%ebp),%eax
  8020c5:	83 ec 04             	sub    $0x4,%esp
  8020c8:	50                   	push   %eax
  8020c9:	ff 75 0c             	pushl  0xc(%ebp)
  8020cc:	ff 75 08             	pushl  0x8(%ebp)
  8020cf:	e8 43 00 00 00       	call   802117 <sys_ipc_connect>
  8020d4:	83 c4 10             	add    $0x10,%esp
  8020d7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//4. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  8020da:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8020de:	79 07                	jns    8020e7 <ipc_connect+0x8a>
  8020e0:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8020e5:	eb 03                	jmp    8020ea <ipc_connect+0x8d>
		return ret;
  8020e7:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8020ea:	c9                   	leave  
  8020eb:	c3                   	ret    

008020ec <ipc_disconnect>:

int ipc_disconnect(uint32 mailboxHandle)
{
  8020ec:	55                   	push   %ebp
  8020ed:	89 e5                	mov    %esp,%ebp
  8020ef:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_disconnect()
	int ret = sys_ipc_disconnect(mailboxHandle);
  8020f2:	83 ec 0c             	sub    $0xc,%esp
  8020f5:	ff 75 08             	pushl  0x8(%ebp)
  8020f8:	e8 45 00 00 00       	call   802142 <sys_ipc_disconnect>
  8020fd:	83 c4 10             	add    $0x10,%esp
  802100:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  802103:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802107:	79 07                	jns    802110 <ipc_disconnect+0x24>
  802109:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80210e:	eb 05                	jmp    802115 <ipc_disconnect+0x29>
	return 0;
  802110:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802115:	c9                   	leave  
  802116:	c3                   	ret    

00802117 <sys_ipc_connect>:

/***********************/
/*User IPC System Calls*/
/***********************/
int sys_ipc_connect(uint32 ownerID, char *mailboxName, uint8 type)
{
  802117:	55                   	push   %ebp
  802118:	89 e5                	mov    %esp,%ebp
  80211a:	83 ec 18             	sub    $0x18,%esp
  80211d:	8b 45 10             	mov    0x10(%ebp),%eax
  802120:	88 45 f4             	mov    %al,-0xc(%ebp)
	return syscall(SYS_ipc_connect, ownerID, (uint32)mailboxName, (uint32)type, 0, 0);
  802123:	0f b6 55 f4          	movzbl -0xc(%ebp),%edx
  802127:	8b 45 0c             	mov    0xc(%ebp),%eax
  80212a:	83 ec 08             	sub    $0x8,%esp
  80212d:	6a 00                	push   $0x0
  80212f:	6a 00                	push   $0x0
  802131:	52                   	push   %edx
  802132:	50                   	push   %eax
  802133:	ff 75 08             	pushl  0x8(%ebp)
  802136:	6a 2c                	push   $0x2c
  802138:	e8 62 f6 ff ff       	call   80179f <syscall>
  80213d:	83 c4 20             	add    $0x20,%esp
}
  802140:	c9                   	leave  
  802141:	c3                   	ret    

00802142 <sys_ipc_disconnect>:
int sys_ipc_disconnect(uint32 mailboxHandle)
{
  802142:	55                   	push   %ebp
  802143:	89 e5                	mov    %esp,%ebp
  802145:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_disconnect, mailboxHandle, 0, 0, 0, 0);
  802148:	83 ec 08             	sub    $0x8,%esp
  80214b:	6a 00                	push   $0x0
  80214d:	6a 00                	push   $0x0
  80214f:	6a 00                	push   $0x0
  802151:	6a 00                	push   $0x0
  802153:	ff 75 08             	pushl  0x8(%ebp)
  802156:	6a 2d                	push   $0x2d
  802158:	e8 42 f6 ff ff       	call   80179f <syscall>
  80215d:	83 c4 20             	add    $0x20,%esp
}
  802160:	c9                   	leave  
  802161:	c3                   	ret    

00802162 <sys_ipc_create_mailbox>:
int sys_ipc_create_mailbox(char *mailboxName)
{
  802162:	55                   	push   %ebp
  802163:	89 e5                	mov    %esp,%ebp
  802165:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_create_mailbox, (uint32)mailboxName, 0, 0, 0, 0);
  802168:	8b 45 08             	mov    0x8(%ebp),%eax
  80216b:	83 ec 08             	sub    $0x8,%esp
  80216e:	6a 00                	push   $0x0
  802170:	6a 00                	push   $0x0
  802172:	6a 00                	push   $0x0
  802174:	6a 00                	push   $0x0
  802176:	50                   	push   %eax
  802177:	6a 2e                	push   $0x2e
  802179:	e8 21 f6 ff ff       	call   80179f <syscall>
  80217e:	83 c4 20             	add    $0x20,%esp
}
  802181:	c9                   	leave  
  802182:	c3                   	ret    

00802183 <sys_ipc_delete_mailbox>:
int sys_ipc_delete_mailbox(uint32 mailboxHandle)
{
  802183:	55                   	push   %ebp
  802184:	89 e5                	mov    %esp,%ebp
  802186:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_delete_mailbox, mailboxHandle, 0, 0, 0, 0);
  802189:	83 ec 08             	sub    $0x8,%esp
  80218c:	6a 00                	push   $0x0
  80218e:	6a 00                	push   $0x0
  802190:	6a 00                	push   $0x0
  802192:	6a 00                	push   $0x0
  802194:	ff 75 08             	pushl  0x8(%ebp)
  802197:	6a 2f                	push   $0x2f
  802199:	e8 01 f6 ff ff       	call   80179f <syscall>
  80219e:	83 c4 20             	add    $0x20,%esp
}
  8021a1:	c9                   	leave  
  8021a2:	c3                   	ret    

008021a3 <sys_ipc_send>:
int sys_ipc_send(uint32 destMailboxHandle, struct Message *msg)
{
  8021a3:	55                   	push   %ebp
  8021a4:	89 e5                	mov    %esp,%ebp
  8021a6:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_send, destMailboxHandle, (uint32)msg, 0, 0, 0);
  8021a9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8021ac:	83 ec 08             	sub    $0x8,%esp
  8021af:	6a 00                	push   $0x0
  8021b1:	6a 00                	push   $0x0
  8021b3:	6a 00                	push   $0x0
  8021b5:	50                   	push   %eax
  8021b6:	ff 75 08             	pushl  0x8(%ebp)
  8021b9:	6a 30                	push   $0x30
  8021bb:	e8 df f5 ff ff       	call   80179f <syscall>
  8021c0:	83 c4 20             	add    $0x20,%esp
}
  8021c3:	c9                   	leave  
  8021c4:	c3                   	ret    

008021c5 <sys_ipc_receive>:
int sys_ipc_receive(uint32 srcMailboxHandle, struct Message *msg)
{
  8021c5:	55                   	push   %ebp
  8021c6:	89 e5                	mov    %esp,%ebp
  8021c8:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_receive, srcMailboxHandle, (uint32)msg, 0, 0, 0);
  8021cb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8021ce:	83 ec 08             	sub    $0x8,%esp
  8021d1:	6a 00                	push   $0x0
  8021d3:	6a 00                	push   $0x0
  8021d5:	6a 00                	push   $0x0
  8021d7:	50                   	push   %eax
  8021d8:	ff 75 08             	pushl  0x8(%ebp)
  8021db:	6a 31                	push   $0x31
  8021dd:	e8 bd f5 ff ff       	call   80179f <syscall>
  8021e2:	83 c4 20             	add    $0x20,%esp
}
  8021e5:	c9                   	leave  
  8021e6:	c3                   	ret    

008021e7 <sys_ipc_broadcast>:
int sys_ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  8021e7:	55                   	push   %ebp
  8021e8:	89 e5                	mov    %esp,%ebp
  8021ea:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_broadcast, destMailboxHandle, (uint32)msg, 0, 0, 0);
  8021ed:	8b 45 0c             	mov    0xc(%ebp),%eax
  8021f0:	83 ec 08             	sub    $0x8,%esp
  8021f3:	6a 00                	push   $0x0
  8021f5:	6a 00                	push   $0x0
  8021f7:	6a 00                	push   $0x0
  8021f9:	50                   	push   %eax
  8021fa:	ff 75 08             	pushl  0x8(%ebp)
  8021fd:	6a 32                	push   $0x32
  8021ff:	e8 9b f5 ff ff       	call   80179f <syscall>
  802204:	83 c4 20             	add    $0x20,%esp
}
  802207:	c9                   	leave  
  802208:	c3                   	ret    
  802209:	66 90                	xchg   %ax,%ax
  80220b:	90                   	nop

0080220c <__udivdi3>:
  80220c:	55                   	push   %ebp
  80220d:	57                   	push   %edi
  80220e:	56                   	push   %esi
  80220f:	53                   	push   %ebx
  802210:	83 ec 1c             	sub    $0x1c,%esp
  802213:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802217:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80221b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80221f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802223:	89 ca                	mov    %ecx,%edx
  802225:	89 f8                	mov    %edi,%eax
  802227:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80222b:	85 f6                	test   %esi,%esi
  80222d:	75 2d                	jne    80225c <__udivdi3+0x50>
  80222f:	39 cf                	cmp    %ecx,%edi
  802231:	77 65                	ja     802298 <__udivdi3+0x8c>
  802233:	89 fd                	mov    %edi,%ebp
  802235:	85 ff                	test   %edi,%edi
  802237:	75 0b                	jne    802244 <__udivdi3+0x38>
  802239:	b8 01 00 00 00       	mov    $0x1,%eax
  80223e:	31 d2                	xor    %edx,%edx
  802240:	f7 f7                	div    %edi
  802242:	89 c5                	mov    %eax,%ebp
  802244:	31 d2                	xor    %edx,%edx
  802246:	89 c8                	mov    %ecx,%eax
  802248:	f7 f5                	div    %ebp
  80224a:	89 c1                	mov    %eax,%ecx
  80224c:	89 d8                	mov    %ebx,%eax
  80224e:	f7 f5                	div    %ebp
  802250:	89 cf                	mov    %ecx,%edi
  802252:	89 fa                	mov    %edi,%edx
  802254:	83 c4 1c             	add    $0x1c,%esp
  802257:	5b                   	pop    %ebx
  802258:	5e                   	pop    %esi
  802259:	5f                   	pop    %edi
  80225a:	5d                   	pop    %ebp
  80225b:	c3                   	ret    
  80225c:	39 ce                	cmp    %ecx,%esi
  80225e:	77 28                	ja     802288 <__udivdi3+0x7c>
  802260:	0f bd fe             	bsr    %esi,%edi
  802263:	83 f7 1f             	xor    $0x1f,%edi
  802266:	75 40                	jne    8022a8 <__udivdi3+0x9c>
  802268:	39 ce                	cmp    %ecx,%esi
  80226a:	72 0a                	jb     802276 <__udivdi3+0x6a>
  80226c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802270:	0f 87 9e 00 00 00    	ja     802314 <__udivdi3+0x108>
  802276:	b8 01 00 00 00       	mov    $0x1,%eax
  80227b:	89 fa                	mov    %edi,%edx
  80227d:	83 c4 1c             	add    $0x1c,%esp
  802280:	5b                   	pop    %ebx
  802281:	5e                   	pop    %esi
  802282:	5f                   	pop    %edi
  802283:	5d                   	pop    %ebp
  802284:	c3                   	ret    
  802285:	8d 76 00             	lea    0x0(%esi),%esi
  802288:	31 ff                	xor    %edi,%edi
  80228a:	31 c0                	xor    %eax,%eax
  80228c:	89 fa                	mov    %edi,%edx
  80228e:	83 c4 1c             	add    $0x1c,%esp
  802291:	5b                   	pop    %ebx
  802292:	5e                   	pop    %esi
  802293:	5f                   	pop    %edi
  802294:	5d                   	pop    %ebp
  802295:	c3                   	ret    
  802296:	66 90                	xchg   %ax,%ax
  802298:	89 d8                	mov    %ebx,%eax
  80229a:	f7 f7                	div    %edi
  80229c:	31 ff                	xor    %edi,%edi
  80229e:	89 fa                	mov    %edi,%edx
  8022a0:	83 c4 1c             	add    $0x1c,%esp
  8022a3:	5b                   	pop    %ebx
  8022a4:	5e                   	pop    %esi
  8022a5:	5f                   	pop    %edi
  8022a6:	5d                   	pop    %ebp
  8022a7:	c3                   	ret    
  8022a8:	bd 20 00 00 00       	mov    $0x20,%ebp
  8022ad:	89 eb                	mov    %ebp,%ebx
  8022af:	29 fb                	sub    %edi,%ebx
  8022b1:	89 f9                	mov    %edi,%ecx
  8022b3:	d3 e6                	shl    %cl,%esi
  8022b5:	89 c5                	mov    %eax,%ebp
  8022b7:	88 d9                	mov    %bl,%cl
  8022b9:	d3 ed                	shr    %cl,%ebp
  8022bb:	89 e9                	mov    %ebp,%ecx
  8022bd:	09 f1                	or     %esi,%ecx
  8022bf:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8022c3:	89 f9                	mov    %edi,%ecx
  8022c5:	d3 e0                	shl    %cl,%eax
  8022c7:	89 c5                	mov    %eax,%ebp
  8022c9:	89 d6                	mov    %edx,%esi
  8022cb:	88 d9                	mov    %bl,%cl
  8022cd:	d3 ee                	shr    %cl,%esi
  8022cf:	89 f9                	mov    %edi,%ecx
  8022d1:	d3 e2                	shl    %cl,%edx
  8022d3:	8b 44 24 08          	mov    0x8(%esp),%eax
  8022d7:	88 d9                	mov    %bl,%cl
  8022d9:	d3 e8                	shr    %cl,%eax
  8022db:	09 c2                	or     %eax,%edx
  8022dd:	89 d0                	mov    %edx,%eax
  8022df:	89 f2                	mov    %esi,%edx
  8022e1:	f7 74 24 0c          	divl   0xc(%esp)
  8022e5:	89 d6                	mov    %edx,%esi
  8022e7:	89 c3                	mov    %eax,%ebx
  8022e9:	f7 e5                	mul    %ebp
  8022eb:	39 d6                	cmp    %edx,%esi
  8022ed:	72 19                	jb     802308 <__udivdi3+0xfc>
  8022ef:	74 0b                	je     8022fc <__udivdi3+0xf0>
  8022f1:	89 d8                	mov    %ebx,%eax
  8022f3:	31 ff                	xor    %edi,%edi
  8022f5:	e9 58 ff ff ff       	jmp    802252 <__udivdi3+0x46>
  8022fa:	66 90                	xchg   %ax,%ax
  8022fc:	8b 54 24 08          	mov    0x8(%esp),%edx
  802300:	89 f9                	mov    %edi,%ecx
  802302:	d3 e2                	shl    %cl,%edx
  802304:	39 c2                	cmp    %eax,%edx
  802306:	73 e9                	jae    8022f1 <__udivdi3+0xe5>
  802308:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80230b:	31 ff                	xor    %edi,%edi
  80230d:	e9 40 ff ff ff       	jmp    802252 <__udivdi3+0x46>
  802312:	66 90                	xchg   %ax,%ax
  802314:	31 c0                	xor    %eax,%eax
  802316:	e9 37 ff ff ff       	jmp    802252 <__udivdi3+0x46>
  80231b:	90                   	nop

0080231c <__umoddi3>:
  80231c:	55                   	push   %ebp
  80231d:	57                   	push   %edi
  80231e:	56                   	push   %esi
  80231f:	53                   	push   %ebx
  802320:	83 ec 1c             	sub    $0x1c,%esp
  802323:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802327:	8b 74 24 34          	mov    0x34(%esp),%esi
  80232b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80232f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802333:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802337:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80233b:	89 f3                	mov    %esi,%ebx
  80233d:	89 fa                	mov    %edi,%edx
  80233f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802343:	89 34 24             	mov    %esi,(%esp)
  802346:	85 c0                	test   %eax,%eax
  802348:	75 1a                	jne    802364 <__umoddi3+0x48>
  80234a:	39 f7                	cmp    %esi,%edi
  80234c:	0f 86 a2 00 00 00    	jbe    8023f4 <__umoddi3+0xd8>
  802352:	89 c8                	mov    %ecx,%eax
  802354:	89 f2                	mov    %esi,%edx
  802356:	f7 f7                	div    %edi
  802358:	89 d0                	mov    %edx,%eax
  80235a:	31 d2                	xor    %edx,%edx
  80235c:	83 c4 1c             	add    $0x1c,%esp
  80235f:	5b                   	pop    %ebx
  802360:	5e                   	pop    %esi
  802361:	5f                   	pop    %edi
  802362:	5d                   	pop    %ebp
  802363:	c3                   	ret    
  802364:	39 f0                	cmp    %esi,%eax
  802366:	0f 87 ac 00 00 00    	ja     802418 <__umoddi3+0xfc>
  80236c:	0f bd e8             	bsr    %eax,%ebp
  80236f:	83 f5 1f             	xor    $0x1f,%ebp
  802372:	0f 84 ac 00 00 00    	je     802424 <__umoddi3+0x108>
  802378:	bf 20 00 00 00       	mov    $0x20,%edi
  80237d:	29 ef                	sub    %ebp,%edi
  80237f:	89 fe                	mov    %edi,%esi
  802381:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802385:	89 e9                	mov    %ebp,%ecx
  802387:	d3 e0                	shl    %cl,%eax
  802389:	89 d7                	mov    %edx,%edi
  80238b:	89 f1                	mov    %esi,%ecx
  80238d:	d3 ef                	shr    %cl,%edi
  80238f:	09 c7                	or     %eax,%edi
  802391:	89 e9                	mov    %ebp,%ecx
  802393:	d3 e2                	shl    %cl,%edx
  802395:	89 14 24             	mov    %edx,(%esp)
  802398:	89 d8                	mov    %ebx,%eax
  80239a:	d3 e0                	shl    %cl,%eax
  80239c:	89 c2                	mov    %eax,%edx
  80239e:	8b 44 24 08          	mov    0x8(%esp),%eax
  8023a2:	d3 e0                	shl    %cl,%eax
  8023a4:	89 44 24 04          	mov    %eax,0x4(%esp)
  8023a8:	8b 44 24 08          	mov    0x8(%esp),%eax
  8023ac:	89 f1                	mov    %esi,%ecx
  8023ae:	d3 e8                	shr    %cl,%eax
  8023b0:	09 d0                	or     %edx,%eax
  8023b2:	d3 eb                	shr    %cl,%ebx
  8023b4:	89 da                	mov    %ebx,%edx
  8023b6:	f7 f7                	div    %edi
  8023b8:	89 d3                	mov    %edx,%ebx
  8023ba:	f7 24 24             	mull   (%esp)
  8023bd:	89 c6                	mov    %eax,%esi
  8023bf:	89 d1                	mov    %edx,%ecx
  8023c1:	39 d3                	cmp    %edx,%ebx
  8023c3:	0f 82 87 00 00 00    	jb     802450 <__umoddi3+0x134>
  8023c9:	0f 84 91 00 00 00    	je     802460 <__umoddi3+0x144>
  8023cf:	8b 54 24 04          	mov    0x4(%esp),%edx
  8023d3:	29 f2                	sub    %esi,%edx
  8023d5:	19 cb                	sbb    %ecx,%ebx
  8023d7:	89 d8                	mov    %ebx,%eax
  8023d9:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8023dd:	d3 e0                	shl    %cl,%eax
  8023df:	89 e9                	mov    %ebp,%ecx
  8023e1:	d3 ea                	shr    %cl,%edx
  8023e3:	09 d0                	or     %edx,%eax
  8023e5:	89 e9                	mov    %ebp,%ecx
  8023e7:	d3 eb                	shr    %cl,%ebx
  8023e9:	89 da                	mov    %ebx,%edx
  8023eb:	83 c4 1c             	add    $0x1c,%esp
  8023ee:	5b                   	pop    %ebx
  8023ef:	5e                   	pop    %esi
  8023f0:	5f                   	pop    %edi
  8023f1:	5d                   	pop    %ebp
  8023f2:	c3                   	ret    
  8023f3:	90                   	nop
  8023f4:	89 fd                	mov    %edi,%ebp
  8023f6:	85 ff                	test   %edi,%edi
  8023f8:	75 0b                	jne    802405 <__umoddi3+0xe9>
  8023fa:	b8 01 00 00 00       	mov    $0x1,%eax
  8023ff:	31 d2                	xor    %edx,%edx
  802401:	f7 f7                	div    %edi
  802403:	89 c5                	mov    %eax,%ebp
  802405:	89 f0                	mov    %esi,%eax
  802407:	31 d2                	xor    %edx,%edx
  802409:	f7 f5                	div    %ebp
  80240b:	89 c8                	mov    %ecx,%eax
  80240d:	f7 f5                	div    %ebp
  80240f:	89 d0                	mov    %edx,%eax
  802411:	e9 44 ff ff ff       	jmp    80235a <__umoddi3+0x3e>
  802416:	66 90                	xchg   %ax,%ax
  802418:	89 c8                	mov    %ecx,%eax
  80241a:	89 f2                	mov    %esi,%edx
  80241c:	83 c4 1c             	add    $0x1c,%esp
  80241f:	5b                   	pop    %ebx
  802420:	5e                   	pop    %esi
  802421:	5f                   	pop    %edi
  802422:	5d                   	pop    %ebp
  802423:	c3                   	ret    
  802424:	3b 04 24             	cmp    (%esp),%eax
  802427:	72 06                	jb     80242f <__umoddi3+0x113>
  802429:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  80242d:	77 0f                	ja     80243e <__umoddi3+0x122>
  80242f:	89 f2                	mov    %esi,%edx
  802431:	29 f9                	sub    %edi,%ecx
  802433:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802437:	89 14 24             	mov    %edx,(%esp)
  80243a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80243e:	8b 44 24 04          	mov    0x4(%esp),%eax
  802442:	8b 14 24             	mov    (%esp),%edx
  802445:	83 c4 1c             	add    $0x1c,%esp
  802448:	5b                   	pop    %ebx
  802449:	5e                   	pop    %esi
  80244a:	5f                   	pop    %edi
  80244b:	5d                   	pop    %ebp
  80244c:	c3                   	ret    
  80244d:	8d 76 00             	lea    0x0(%esi),%esi
  802450:	2b 04 24             	sub    (%esp),%eax
  802453:	19 fa                	sbb    %edi,%edx
  802455:	89 d1                	mov    %edx,%ecx
  802457:	89 c6                	mov    %eax,%esi
  802459:	e9 71 ff ff ff       	jmp    8023cf <__umoddi3+0xb3>
  80245e:	66 90                	xchg   %ax,%ax
  802460:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802464:	72 ea                	jb     802450 <__umoddi3+0x134>
  802466:	89 d9                	mov    %ebx,%ecx
  802468:	e9 62 ff ff ff       	jmp    8023cf <__umoddi3+0xb3>
