
obj/user/ipc2_validations:     file format elf32-i386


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
  800031:	e8 95 09 00 00       	call   8009cb <libmain>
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
  80003c:	81 ec 54 01 00 00    	sub    $0x154,%esp
	printStats = 0;
  800042:	c7 05 00 40 80 00 00 	movl   $0x0,0x804000
  800049:	00 00 00 

	rsttst();
  80004c:	e8 38 21 00 00       	call   802189 <rsttst>
	int ret;
	//Env ID
	int envID = myEnv->env_id;
  800051:	a1 20 40 80 00       	mov    0x804020,%eax
  800056:	8b 00                	mov    (%eax),%eax
  800058:	89 45 ec             	mov    %eax,-0x14(%ebp)
	char myID[NAMELEN];
	ltostr(envID, myID);
  80005b:	83 ec 08             	sub    $0x8,%esp
  80005e:	8d 45 84             	lea    -0x7c(%ebp),%eax
  800061:	50                   	push   %eax
  800062:	ff 75 ec             	pushl  -0x14(%ebp)
  800065:	e8 d9 1a 00 00       	call   801b43 <ltostr>
  80006a:	83 c4 10             	add    $0x10,%esp

	uint8 is_correct ;
	uint8 eval = 0;
  80006d:	c6 45 eb 00          	movb   $0x0,-0x15(%ebp)
	int handle0, handle1, handle2, handle3;

	//1. Validation of Create
	cprintf_colored(TEXT_cyan, "%~\n1. Validation of Create #1\n") ;
  800071:	83 ec 08             	sub    $0x8,%esp
  800074:	68 e0 2a 80 00       	push   $0x802ae0
  800079:	6a 03                	push   $0x3
  80007b:	e8 c2 0e 00 00       	call   800f42 <cprintf_colored>
  800080:	83 c4 10             	add    $0x10,%esp
	is_correct = 1;
  800083:	c6 45 f7 01          	movb   $0x1,-0x9(%ebp)
	{
		cprintf_colored(TEXT_light_cyan, "%~\na. Create MB with same name but in different env\n") ;
  800087:	83 ec 08             	sub    $0x8,%esp
  80008a:	68 00 2b 80 00       	push   $0x802b00
  80008f:	6a 0b                	push   $0xb
  800091:	e8 ac 0e 00 00       	call   800f42 <cprintf_colored>
  800096:	83 c4 10             	add    $0x10,%esp
		handle0 = sys_ipc_create_mailbox("MainMB1");
  800099:	83 ec 0c             	sub    $0xc,%esp
  80009c:	68 35 2b 80 00       	push   $0x802b35
  8000a1:	e8 17 27 00 00       	call   8027bd <sys_ipc_create_mailbox>
  8000a6:	83 c4 10             	add    $0x10,%esp
  8000a9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if (handle0 < 0) {is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Failed to create MB\n"); }
  8000ac:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8000b0:	79 16                	jns    8000c8 <_main+0x90>
  8000b2:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
  8000b6:	83 ec 08             	sub    $0x8,%esp
  8000b9:	68 3d 2b 80 00       	push   $0x802b3d
  8000be:	6a 0c                	push   $0xc
  8000c0:	e8 7d 0e 00 00       	call   800f42 <cprintf_colored>
  8000c5:	83 c4 10             	add    $0x10,%esp

		cprintf_colored(TEXT_light_cyan, "%~\nb. Create MB with different name\n") ;
  8000c8:	83 ec 08             	sub    $0x8,%esp
  8000cb:	68 54 2b 80 00       	push   $0x802b54
  8000d0:	6a 0b                	push   $0xb
  8000d2:	e8 6b 0e 00 00       	call   800f42 <cprintf_colored>
  8000d7:	83 c4 10             	add    $0x10,%esp
		handle1 = sys_ipc_create_mailbox("MB1");
  8000da:	83 ec 0c             	sub    $0xc,%esp
  8000dd:	68 79 2b 80 00       	push   $0x802b79
  8000e2:	e8 d6 26 00 00       	call   8027bd <sys_ipc_create_mailbox>
  8000e7:	83 c4 10             	add    $0x10,%esp
  8000ea:	89 45 e0             	mov    %eax,-0x20(%ebp)
		if (handle1 < 0) {is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Failed to create MB\n"); }
  8000ed:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8000f1:	79 16                	jns    800109 <_main+0xd1>
  8000f3:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
  8000f7:	83 ec 08             	sub    $0x8,%esp
  8000fa:	68 3d 2b 80 00       	push   $0x802b3d
  8000ff:	6a 0c                	push   $0xc
  800101:	e8 3c 0e 00 00       	call   800f42 <cprintf_colored>
  800106:	83 c4 10             	add    $0x10,%esp

		cprintf_colored(TEXT_light_cyan, "%~\nc. Create MB (already exist)\n") ;
  800109:	83 ec 08             	sub    $0x8,%esp
  80010c:	68 80 2b 80 00       	push   $0x802b80
  800111:	6a 0b                	push   $0xb
  800113:	e8 2a 0e 00 00       	call   800f42 <cprintf_colored>
  800118:	83 c4 10             	add    $0x10,%esp
		ret = sys_ipc_create_mailbox("MB1");
  80011b:	83 ec 0c             	sub    $0xc,%esp
  80011e:	68 79 2b 80 00       	push   $0x802b79
  800123:	e8 95 26 00 00       	call   8027bd <sys_ipc_create_mailbox>
  800128:	83 c4 10             	add    $0x10,%esp
  80012b:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (ret != E_MB_EXIST) {is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Error! Attempt to create an existing MB\n"); }
  80012e:	83 7d dc fe          	cmpl   $0xfffffffe,-0x24(%ebp)
  800132:	74 16                	je     80014a <_main+0x112>
  800134:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
  800138:	83 ec 08             	sub    $0x8,%esp
  80013b:	68 a4 2b 80 00       	push   $0x802ba4
  800140:	6a 0c                	push   $0xc
  800142:	e8 fb 0d 00 00       	call   800f42 <cprintf_colored>
  800147:	83 c4 10             	add    $0x10,%esp
	}
	eval += is_correct * 10;
  80014a:	8a 55 f7             	mov    -0x9(%ebp),%dl
  80014d:	88 d0                	mov    %dl,%al
  80014f:	c1 e0 02             	shl    $0x2,%eax
  800152:	01 d0                	add    %edx,%eax
  800154:	d1 e0                	shl    %eax
  800156:	00 45 eb             	add    %al,-0x15(%ebp)

	//2. Validation of Connect
	cprintf_colored(TEXT_cyan, "%~\n2. Validation of Connect\n") ;
  800159:	83 ec 08             	sub    $0x8,%esp
  80015c:	68 cf 2b 80 00       	push   $0x802bcf
  800161:	6a 03                	push   $0x3
  800163:	e8 da 0d 00 00       	call   800f42 <cprintf_colored>
  800168:	83 c4 10             	add    $0x10,%esp
	is_correct = 1;
  80016b:	c6 45 f7 01          	movb   $0x1,-0x9(%ebp)
	{
		cprintf_colored(TEXT_light_cyan, "%~\n	a. MB not exists\n") ;
  80016f:	83 ec 08             	sub    $0x8,%esp
  800172:	68 ec 2b 80 00       	push   $0x802bec
  800177:	6a 0b                	push   $0xb
  800179:	e8 c4 0d 00 00       	call   800f42 <cprintf_colored>
  80017e:	83 c4 10             	add    $0x10,%esp
		ret = sys_ipc_connect(myEnv->env_parent_id, "NotExist", MB_SENDER);
  800181:	a1 20 40 80 00       	mov    0x804020,%eax
  800186:	8b 40 04             	mov    0x4(%eax),%eax
  800189:	83 ec 04             	sub    $0x4,%esp
  80018c:	6a 02                	push   $0x2
  80018e:	68 02 2c 80 00       	push   $0x802c02
  800193:	50                   	push   %eax
  800194:	e8 d9 25 00 00       	call   802772 <sys_ipc_connect>
  800199:	83 c4 10             	add    $0x10,%esp
  80019c:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (ret != E_MB_NOT_EXIST) {is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Error! Attempt to connect to a non-existing MB\n"); }
  80019f:	83 7d dc ff          	cmpl   $0xffffffff,-0x24(%ebp)
  8001a3:	74 16                	je     8001bb <_main+0x183>
  8001a5:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
  8001a9:	83 ec 08             	sub    $0x8,%esp
  8001ac:	68 0c 2c 80 00       	push   $0x802c0c
  8001b1:	6a 0c                	push   $0xc
  8001b3:	e8 8a 0d 00 00       	call   800f42 <cprintf_colored>
  8001b8:	83 c4 10             	add    $0x10,%esp

		cprintf_colored(TEXT_light_cyan, "%~\n	b. Already owned MB\n") ;
  8001bb:	83 ec 08             	sub    $0x8,%esp
  8001be:	68 3e 2c 80 00       	push   $0x802c3e
  8001c3:	6a 0b                	push   $0xb
  8001c5:	e8 78 0d 00 00       	call   800f42 <cprintf_colored>
  8001ca:	83 c4 10             	add    $0x10,%esp
		ret = sys_ipc_connect(envID, "MB1", MB_SENDER);
  8001cd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8001d0:	83 ec 04             	sub    $0x4,%esp
  8001d3:	6a 02                	push   $0x2
  8001d5:	68 79 2b 80 00       	push   $0x802b79
  8001da:	50                   	push   %eax
  8001db:	e8 92 25 00 00       	call   802772 <sys_ipc_connect>
  8001e0:	83 c4 10             	add    $0x10,%esp
  8001e3:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (ret != E_MB_INV_REQUEST) {is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Error! Attempt to connect to an owned MB\n"); }
  8001e6:	83 7d dc f9          	cmpl   $0xfffffff9,-0x24(%ebp)
  8001ea:	74 16                	je     800202 <_main+0x1ca>
  8001ec:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
  8001f0:	83 ec 08             	sub    $0x8,%esp
  8001f3:	68 58 2c 80 00       	push   $0x802c58
  8001f8:	6a 0c                	push   $0xc
  8001fa:	e8 43 0d 00 00       	call   800f42 <cprintf_colored>
  8001ff:	83 c4 10             	add    $0x10,%esp

		cprintf_colored(TEXT_light_cyan, "%~\n	c. Env already connected\n") ;
  800202:	83 ec 08             	sub    $0x8,%esp
  800205:	68 84 2c 80 00       	push   $0x802c84
  80020a:	6a 0b                	push   $0xb
  80020c:	e8 31 0d 00 00       	call   800f42 <cprintf_colored>
  800211:	83 c4 10             	add    $0x10,%esp
		handle2 = sys_ipc_connect(myEnv->env_parent_id, "MainMB1", MB_SENDER);
  800214:	a1 20 40 80 00       	mov    0x804020,%eax
  800219:	8b 40 04             	mov    0x4(%eax),%eax
  80021c:	83 ec 04             	sub    $0x4,%esp
  80021f:	6a 02                	push   $0x2
  800221:	68 35 2b 80 00       	push   $0x802b35
  800226:	50                   	push   %eax
  800227:	e8 46 25 00 00       	call   802772 <sys_ipc_connect>
  80022c:	83 c4 10             	add    $0x10,%esp
  80022f:	89 45 d8             	mov    %eax,-0x28(%ebp)
		if (handle2 < 0) {is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Failed to connect to MB\n"); }
  800232:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  800236:	79 16                	jns    80024e <_main+0x216>
  800238:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
  80023c:	83 ec 08             	sub    $0x8,%esp
  80023f:	68 a2 2c 80 00       	push   $0x802ca2
  800244:	6a 0c                	push   $0xc
  800246:	e8 f7 0c 00 00       	call   800f42 <cprintf_colored>
  80024b:	83 c4 10             	add    $0x10,%esp
		ret = sys_ipc_connect(myEnv->env_parent_id, "MainMB1", MB_RECEIVER);
  80024e:	a1 20 40 80 00       	mov    0x804020,%eax
  800253:	8b 40 04             	mov    0x4(%eax),%eax
  800256:	83 ec 04             	sub    $0x4,%esp
  800259:	6a 03                	push   $0x3
  80025b:	68 35 2b 80 00       	push   $0x802b35
  800260:	50                   	push   %eax
  800261:	e8 0c 25 00 00       	call   802772 <sys_ipc_connect>
  800266:	83 c4 10             	add    $0x10,%esp
  800269:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (ret != E_MB_ENV_CONNECTED) {is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Error! Attempt to connect to an already connected MB\n"); }
  80026c:	83 7d dc fa          	cmpl   $0xfffffffa,-0x24(%ebp)
  800270:	74 16                	je     800288 <_main+0x250>
  800272:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
  800276:	83 ec 08             	sub    $0x8,%esp
  800279:	68 c0 2c 80 00       	push   $0x802cc0
  80027e:	6a 0c                	push   $0xc
  800280:	e8 bd 0c 00 00       	call   800f42 <cprintf_colored>
  800285:	83 c4 10             	add    $0x10,%esp

		cprintf_colored(TEXT_light_cyan, "%~\n	d. Senders/Receivers Array is FULL\n") ;
  800288:	83 ec 08             	sub    $0x8,%esp
  80028b:	68 f8 2c 80 00       	push   $0x802cf8
  800290:	6a 0b                	push   $0xb
  800292:	e8 ab 0c 00 00       	call   800f42 <cprintf_colored>
  800297:	83 c4 10             	add    $0x10,%esp
		//tell the parent to load and run many instances from ipc2_sender0
		inctst();
  80029a:	e8 4a 1f 00 00       	call   8021e9 <inctst>

		//Wait until all senders connect to MainMB2
		while (gettst() != MB_MAX_SENDERS + 1)
  80029f:	eb 10                	jmp    8002b1 <_main+0x279>
		{
			env_sleep(500);
  8002a1:	83 ec 0c             	sub    $0xc,%esp
  8002a4:	68 f4 01 00 00       	push   $0x1f4
  8002a9:	e8 bf 20 00 00       	call   80236d <env_sleep>
  8002ae:	83 c4 10             	add    $0x10,%esp
		cprintf_colored(TEXT_light_cyan, "%~\n	d. Senders/Receivers Array is FULL\n") ;
		//tell the parent to load and run many instances from ipc2_sender0
		inctst();

		//Wait until all senders connect to MainMB2
		while (gettst() != MB_MAX_SENDERS + 1)
  8002b1:	e8 4d 1f 00 00       	call   802203 <gettst>
  8002b6:	83 f8 41             	cmp    $0x41,%eax
  8002b9:	75 e6                	jne    8002a1 <_main+0x269>
		{
			env_sleep(500);
		}

		//Attempt to connect to a MB with full senders array
		ret = ipc_connect(myEnv->env_parent_id, "MainMB2", MB_SENDER);
  8002bb:	a1 20 40 80 00       	mov    0x804020,%eax
  8002c0:	8b 40 04             	mov    0x4(%eax),%eax
  8002c3:	83 ec 04             	sub    $0x4,%esp
  8002c6:	6a 02                	push   $0x2
  8002c8:	68 20 2d 80 00       	push   $0x802d20
  8002cd:	50                   	push   %eax
  8002ce:	e8 e5 23 00 00       	call   8026b8 <ipc_connect>
  8002d3:	83 c4 10             	add    $0x10,%esp
  8002d6:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (ret != E_MB_OPER_FAILED) {is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Error! Attempt to connect to a MB with FULL senders list\n"); }
  8002d9:	83 7d dc f8          	cmpl   $0xfffffff8,-0x24(%ebp)
  8002dd:	74 16                	je     8002f5 <_main+0x2bd>
  8002df:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
  8002e3:	83 ec 08             	sub    $0x8,%esp
  8002e6:	68 28 2d 80 00       	push   $0x802d28
  8002eb:	6a 0c                	push   $0xc
  8002ed:	e8 50 0c 00 00       	call   800f42 <cprintf_colored>
  8002f2:	83 c4 10             	add    $0x10,%esp
	}
	eval += is_correct * 20;
  8002f5:	8a 55 f7             	mov    -0x9(%ebp),%dl
  8002f8:	88 d0                	mov    %dl,%al
  8002fa:	c1 e0 02             	shl    $0x2,%eax
  8002fd:	01 d0                	add    %edx,%eax
  8002ff:	c1 e0 02             	shl    $0x2,%eax
  800302:	00 45 eb             	add    %al,-0x15(%ebp)

	//3. Validation of Disconnect
	cprintf_colored(TEXT_cyan, "%~\n3. Validation of Disconnect\n") ;
  800305:	83 ec 08             	sub    $0x8,%esp
  800308:	68 64 2d 80 00       	push   $0x802d64
  80030d:	6a 03                	push   $0x3
  80030f:	e8 2e 0c 00 00       	call   800f42 <cprintf_colored>
  800314:	83 c4 10             	add    $0x10,%esp
	is_correct = 1;
  800317:	c6 45 f7 01          	movb   $0x1,-0x9(%ebp)
	{
		cprintf_colored(TEXT_light_cyan, "%~\n	a. MB not exists\n") ;
  80031b:	83 ec 08             	sub    $0x8,%esp
  80031e:	68 ec 2b 80 00       	push   $0x802bec
  800323:	6a 0b                	push   $0xb
  800325:	e8 18 0c 00 00       	call   800f42 <cprintf_colored>
  80032a:	83 c4 10             	add    $0x10,%esp
		int nonExistHandle = handle2 + 1;
  80032d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800330:	40                   	inc    %eax
  800331:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		ret = sys_ipc_disconnect(nonExistHandle);
  800334:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800337:	83 ec 0c             	sub    $0xc,%esp
  80033a:	50                   	push   %eax
  80033b:	e8 5d 24 00 00       	call   80279d <sys_ipc_disconnect>
  800340:	83 c4 10             	add    $0x10,%esp
  800343:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (ret != E_MB_NOT_EXIST) {is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Error! Attempt to disconnect from a non-existing MB\n"); }
  800346:	83 7d dc ff          	cmpl   $0xffffffff,-0x24(%ebp)
  80034a:	74 16                	je     800362 <_main+0x32a>
  80034c:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
  800350:	83 ec 08             	sub    $0x8,%esp
  800353:	68 84 2d 80 00       	push   $0x802d84
  800358:	6a 0c                	push   $0xc
  80035a:	e8 e3 0b 00 00       	call   800f42 <cprintf_colored>
  80035f:	83 c4 10             	add    $0x10,%esp

		cprintf_colored(TEXT_light_cyan, "%~\n	b. Already owned MB\n") ;
  800362:	83 ec 08             	sub    $0x8,%esp
  800365:	68 3e 2c 80 00       	push   $0x802c3e
  80036a:	6a 0b                	push   $0xb
  80036c:	e8 d1 0b 00 00       	call   800f42 <cprintf_colored>
  800371:	83 c4 10             	add    $0x10,%esp
		ret = sys_ipc_disconnect(handle1);
  800374:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800377:	83 ec 0c             	sub    $0xc,%esp
  80037a:	50                   	push   %eax
  80037b:	e8 1d 24 00 00       	call   80279d <sys_ipc_disconnect>
  800380:	83 c4 10             	add    $0x10,%esp
  800383:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (ret != E_MB_INV_REQUEST) {is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Error! Attempt to disconnect from an owned MB\n"); }
  800386:	83 7d dc f9          	cmpl   $0xfffffff9,-0x24(%ebp)
  80038a:	74 16                	je     8003a2 <_main+0x36a>
  80038c:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
  800390:	83 ec 08             	sub    $0x8,%esp
  800393:	68 bc 2d 80 00       	push   $0x802dbc
  800398:	6a 0c                	push   $0xc
  80039a:	e8 a3 0b 00 00       	call   800f42 <cprintf_colored>
  80039f:	83 c4 10             	add    $0x10,%esp

		cprintf_colored(TEXT_light_cyan, "%~\n	c. Env is not registered in MB\n") ;
  8003a2:	83 ec 08             	sub    $0x8,%esp
  8003a5:	68 f0 2d 80 00       	push   $0x802df0
  8003aa:	6a 0b                	push   $0xb
  8003ac:	e8 91 0b 00 00       	call   800f42 <cprintf_colored>
  8003b1:	83 c4 10             	add    $0x10,%esp
		ret = sys_ipc_disconnect(handle2);
  8003b4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8003b7:	83 ec 0c             	sub    $0xc,%esp
  8003ba:	50                   	push   %eax
  8003bb:	e8 dd 23 00 00       	call   80279d <sys_ipc_disconnect>
  8003c0:	83 c4 10             	add    $0x10,%esp
  8003c3:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (ret < 0) {is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Failed to disconnect from MB\n"); }
  8003c6:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8003ca:	79 16                	jns    8003e2 <_main+0x3aa>
  8003cc:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
  8003d0:	83 ec 08             	sub    $0x8,%esp
  8003d3:	68 14 2e 80 00       	push   $0x802e14
  8003d8:	6a 0c                	push   $0xc
  8003da:	e8 63 0b 00 00       	call   800f42 <cprintf_colored>
  8003df:	83 c4 10             	add    $0x10,%esp
		ret = sys_ipc_disconnect(handle2);
  8003e2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8003e5:	83 ec 0c             	sub    $0xc,%esp
  8003e8:	50                   	push   %eax
  8003e9:	e8 af 23 00 00       	call   80279d <sys_ipc_disconnect>
  8003ee:	83 c4 10             	add    $0x10,%esp
  8003f1:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (ret != E_MB_NOT_EXIST) {is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Error! Attempt to disconnect from a non-registered MB\n"); }
  8003f4:	83 7d dc ff          	cmpl   $0xffffffff,-0x24(%ebp)
  8003f8:	74 16                	je     800410 <_main+0x3d8>
  8003fa:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
  8003fe:	83 ec 08             	sub    $0x8,%esp
  800401:	68 34 2e 80 00       	push   $0x802e34
  800406:	6a 0c                	push   $0xc
  800408:	e8 35 0b 00 00       	call   800f42 <cprintf_colored>
  80040d:	83 c4 10             	add    $0x10,%esp
	}
	eval += is_correct * 15;
  800410:	8a 55 f7             	mov    -0x9(%ebp),%dl
  800413:	88 d0                	mov    %dl,%al
  800415:	d1 e0                	shl    %eax
  800417:	01 d0                	add    %edx,%eax
  800419:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800420:	01 d0                	add    %edx,%eax
  800422:	00 45 eb             	add    %al,-0x15(%ebp)

	//4. Validation of Delete
	cprintf_colored(TEXT_cyan, "%~\n4. Validation of Delete\n") ;
  800425:	83 ec 08             	sub    $0x8,%esp
  800428:	68 6d 2e 80 00       	push   $0x802e6d
  80042d:	6a 03                	push   $0x3
  80042f:	e8 0e 0b 00 00       	call   800f42 <cprintf_colored>
  800434:	83 c4 10             	add    $0x10,%esp
	is_correct = 1;
  800437:	c6 45 f7 01          	movb   $0x1,-0x9(%ebp)
	{
		cprintf_colored(TEXT_light_cyan, "%~\n	a. Not owned MB\n") ;
  80043b:	83 ec 08             	sub    $0x8,%esp
  80043e:	68 89 2e 80 00       	push   $0x802e89
  800443:	6a 0b                	push   $0xb
  800445:	e8 f8 0a 00 00       	call   800f42 <cprintf_colored>
  80044a:	83 c4 10             	add    $0x10,%esp
		handle3 = sys_ipc_connect(myEnv->env_parent_id, "MainMB2", MB_RECEIVER);
  80044d:	a1 20 40 80 00       	mov    0x804020,%eax
  800452:	8b 40 04             	mov    0x4(%eax),%eax
  800455:	83 ec 04             	sub    $0x4,%esp
  800458:	6a 03                	push   $0x3
  80045a:	68 20 2d 80 00       	push   $0x802d20
  80045f:	50                   	push   %eax
  800460:	e8 0d 23 00 00       	call   802772 <sys_ipc_connect>
  800465:	83 c4 10             	add    $0x10,%esp
  800468:	89 45 d0             	mov    %eax,-0x30(%ebp)
		if (handle3 < 0) {is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Failed to connect to MB\n"); }
  80046b:	83 7d d0 00          	cmpl   $0x0,-0x30(%ebp)
  80046f:	79 16                	jns    800487 <_main+0x44f>
  800471:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
  800475:	83 ec 08             	sub    $0x8,%esp
  800478:	68 a2 2c 80 00       	push   $0x802ca2
  80047d:	6a 0c                	push   $0xc
  80047f:	e8 be 0a 00 00       	call   800f42 <cprintf_colored>
  800484:	83 c4 10             	add    $0x10,%esp
		ret = sys_ipc_delete_mailbox(handle3);
  800487:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80048a:	83 ec 0c             	sub    $0xc,%esp
  80048d:	50                   	push   %eax
  80048e:	e8 4b 23 00 00       	call   8027de <sys_ipc_delete_mailbox>
  800493:	83 c4 10             	add    $0x10,%esp
  800496:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (ret != E_MB_INV_OWNER) {is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Error! Attempt to delete a not-owned MB\n"); }
  800499:	83 7d dc fb          	cmpl   $0xfffffffb,-0x24(%ebp)
  80049d:	74 16                	je     8004b5 <_main+0x47d>
  80049f:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
  8004a3:	83 ec 08             	sub    $0x8,%esp
  8004a6:	68 a0 2e 80 00       	push   $0x802ea0
  8004ab:	6a 0c                	push   $0xc
  8004ad:	e8 90 0a 00 00       	call   800f42 <cprintf_colored>
  8004b2:	83 c4 10             	add    $0x10,%esp

		cprintf_colored(TEXT_light_cyan, "%~\n	b. Non-exist MB\n") ;
  8004b5:	83 ec 08             	sub    $0x8,%esp
  8004b8:	68 cb 2e 80 00       	push   $0x802ecb
  8004bd:	6a 0b                	push   $0xb
  8004bf:	e8 7e 0a 00 00       	call   800f42 <cprintf_colored>
  8004c4:	83 c4 10             	add    $0x10,%esp
		int nonExistHandle = handle1 + 1;
  8004c7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8004ca:	40                   	inc    %eax
  8004cb:	89 45 cc             	mov    %eax,-0x34(%ebp)
		ret = sys_ipc_delete_mailbox(nonExistHandle);
  8004ce:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8004d1:	83 ec 0c             	sub    $0xc,%esp
  8004d4:	50                   	push   %eax
  8004d5:	e8 04 23 00 00       	call   8027de <sys_ipc_delete_mailbox>
  8004da:	83 c4 10             	add    $0x10,%esp
  8004dd:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (ret != E_MB_NOT_EXIST) {is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Error! Attempt to delete a non-existing MB\n"); }
  8004e0:	83 7d dc ff          	cmpl   $0xffffffff,-0x24(%ebp)
  8004e4:	74 16                	je     8004fc <_main+0x4c4>
  8004e6:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
  8004ea:	83 ec 08             	sub    $0x8,%esp
  8004ed:	68 e0 2e 80 00       	push   $0x802ee0
  8004f2:	6a 0c                	push   $0xc
  8004f4:	e8 49 0a 00 00       	call   800f42 <cprintf_colored>
  8004f9:	83 c4 10             	add    $0x10,%esp
	}
	eval += is_correct * 15;
  8004fc:	8a 55 f7             	mov    -0x9(%ebp),%dl
  8004ff:	88 d0                	mov    %dl,%al
  800501:	d1 e0                	shl    %eax
  800503:	01 d0                	add    %edx,%eax
  800505:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80050c:	01 d0                	add    %edx,%eax
  80050e:	00 45 eb             	add    %al,-0x15(%ebp)

	//5. Validation of Broadcast
	cprintf_colored(TEXT_cyan, "%~\n5. Validation of Broadcast\n") ;
  800511:	83 ec 08             	sub    $0x8,%esp
  800514:	68 10 2f 80 00       	push   $0x802f10
  800519:	6a 03                	push   $0x3
  80051b:	e8 22 0a 00 00       	call   800f42 <cprintf_colored>
  800520:	83 c4 10             	add    $0x10,%esp
	is_correct = 1;
  800523:	c6 45 f7 01          	movb   $0x1,-0x9(%ebp)
	{
		char msgBody[NAMELEN] = "hello";
  800527:	c7 85 ad fe ff ff 68 	movl   $0x6c6c6568,-0x153(%ebp)
  80052e:	65 6c 6c 
  800531:	c7 85 b1 fe ff ff 6f 	movl   $0x6f,-0x14f(%ebp)
  800538:	00 00 00 
  80053b:	8d 95 b5 fe ff ff    	lea    -0x14b(%ebp),%edx
  800541:	b9 0e 00 00 00       	mov    $0xe,%ecx
  800546:	b8 00 00 00 00       	mov    $0x0,%eax
  80054b:	89 d7                	mov    %edx,%edi
  80054d:	f3 ab                	rep stos %eax,%es:(%edi)
		struct Message msg ;
		ret = ipc_create_data_message((uint8*)msgBody, strlen(msgBody), &msg);
  80054f:	83 ec 0c             	sub    $0xc,%esp
  800552:	8d 85 ad fe ff ff    	lea    -0x153(%ebp),%eax
  800558:	50                   	push   %eax
  800559:	e8 90 10 00 00       	call   8015ee <strlen>
  80055e:	83 c4 10             	add    $0x10,%esp
  800561:	0f b7 c0             	movzwl %ax,%eax
  800564:	83 ec 04             	sub    $0x4,%esp
  800567:	8d 95 ed fe ff ff    	lea    -0x113(%ebp),%edx
  80056d:	52                   	push   %edx
  80056e:	50                   	push   %eax
  80056f:	8d 85 ad fe ff ff    	lea    -0x153(%ebp),%eax
  800575:	50                   	push   %eax
  800576:	e8 b0 1e 00 00       	call   80242b <ipc_create_data_message>
  80057b:	83 c4 10             	add    $0x10,%esp
  80057e:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (ret != 0)
  800581:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800585:	74 14                	je     80059b <_main+0x563>
			panic("Failed to create the message");
  800587:	83 ec 04             	sub    $0x4,%esp
  80058a:	68 2f 2f 80 00       	push   $0x802f2f
  80058f:	6a 7c                	push   $0x7c
  800591:	68 4c 2f 80 00       	push   $0x802f4c
  800596:	e8 ac 06 00 00       	call   800c47 <_panic>
		msg.senderID = envID;
  80059b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80059e:	89 85 ed fe ff ff    	mov    %eax,-0x113(%ebp)
		msg.receiverID = UINT_MAX;
  8005a4:	c7 85 f1 fe ff ff ff 	movl   $0xffffffff,-0x10f(%ebp)
  8005ab:	ff ff ff 

		cprintf_colored(TEXT_light_cyan, "%~\n	a. Not connected\n") ;
  8005ae:	83 ec 08             	sub    $0x8,%esp
  8005b1:	68 64 2f 80 00       	push   $0x802f64
  8005b6:	6a 0b                	push   $0xb
  8005b8:	e8 85 09 00 00       	call   800f42 <cprintf_colored>
  8005bd:	83 c4 10             	add    $0x10,%esp
		ret = sys_ipc_broadcast(handle2, &msg);
  8005c0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8005c3:	83 ec 08             	sub    $0x8,%esp
  8005c6:	8d 95 ed fe ff ff    	lea    -0x113(%ebp),%edx
  8005cc:	52                   	push   %edx
  8005cd:	50                   	push   %eax
  8005ce:	e8 6f 22 00 00       	call   802842 <sys_ipc_broadcast>
  8005d3:	83 c4 10             	add    $0x10,%esp
  8005d6:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (ret != E_MB_INV_REQUEST) {is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Error! Attempt to broadcast to a not-connected MB\n"); }
  8005d9:	83 7d dc f9          	cmpl   $0xfffffff9,-0x24(%ebp)
  8005dd:	74 16                	je     8005f5 <_main+0x5bd>
  8005df:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
  8005e3:	83 ec 08             	sub    $0x8,%esp
  8005e6:	68 7c 2f 80 00       	push   $0x802f7c
  8005eb:	6a 0c                	push   $0xc
  8005ed:	e8 50 09 00 00       	call   800f42 <cprintf_colored>
  8005f2:	83 c4 10             	add    $0x10,%esp

		cprintf_colored(TEXT_light_cyan, "%~\n	b. Connected as a receiver\n") ;
  8005f5:	83 ec 08             	sub    $0x8,%esp
  8005f8:	68 b4 2f 80 00       	push   $0x802fb4
  8005fd:	6a 0b                	push   $0xb
  8005ff:	e8 3e 09 00 00       	call   800f42 <cprintf_colored>
  800604:	83 c4 10             	add    $0x10,%esp
		ret = sys_ipc_broadcast(handle3, &msg);
  800607:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80060a:	83 ec 08             	sub    $0x8,%esp
  80060d:	8d 95 ed fe ff ff    	lea    -0x113(%ebp),%edx
  800613:	52                   	push   %edx
  800614:	50                   	push   %eax
  800615:	e8 28 22 00 00       	call   802842 <sys_ipc_broadcast>
  80061a:	83 c4 10             	add    $0x10,%esp
  80061d:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (ret != E_MB_INV_REQUEST) {is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Error! Attempt to broadcast to a receiver MB\n"); }
  800620:	83 7d dc f9          	cmpl   $0xfffffff9,-0x24(%ebp)
  800624:	74 16                	je     80063c <_main+0x604>
  800626:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
  80062a:	83 ec 08             	sub    $0x8,%esp
  80062d:	68 d4 2f 80 00       	push   $0x802fd4
  800632:	6a 0c                	push   $0xc
  800634:	e8 09 09 00 00       	call   800f42 <cprintf_colored>
  800639:	83 c4 10             	add    $0x10,%esp

		cprintf_colored(TEXT_light_cyan, "%~\n	c. MB not exists\n") ;
  80063c:	83 ec 08             	sub    $0x8,%esp
  80063f:	68 04 30 80 00       	push   $0x803004
  800644:	6a 0b                	push   $0xb
  800646:	e8 f7 08 00 00       	call   800f42 <cprintf_colored>
  80064b:	83 c4 10             	add    $0x10,%esp
		int nonExistHandle = handle1 + 1;
  80064e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800651:	40                   	inc    %eax
  800652:	89 45 c8             	mov    %eax,-0x38(%ebp)
		ret = sys_ipc_broadcast(nonExistHandle, &msg);
  800655:	8b 45 c8             	mov    -0x38(%ebp),%eax
  800658:	83 ec 08             	sub    $0x8,%esp
  80065b:	8d 95 ed fe ff ff    	lea    -0x113(%ebp),%edx
  800661:	52                   	push   %edx
  800662:	50                   	push   %eax
  800663:	e8 da 21 00 00       	call   802842 <sys_ipc_broadcast>
  800668:	83 c4 10             	add    $0x10,%esp
  80066b:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (ret != E_MB_NOT_EXIST) {is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Error! Attempt to broadcast to a non-existing MB\n"); }
  80066e:	83 7d dc ff          	cmpl   $0xffffffff,-0x24(%ebp)
  800672:	74 16                	je     80068a <_main+0x652>
  800674:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
  800678:	83 ec 08             	sub    $0x8,%esp
  80067b:	68 1c 30 80 00       	push   $0x80301c
  800680:	6a 0c                	push   $0xc
  800682:	e8 bb 08 00 00       	call   800f42 <cprintf_colored>
  800687:	83 c4 10             	add    $0x10,%esp
	}
	eval += is_correct * 20;
  80068a:	8a 55 f7             	mov    -0x9(%ebp),%dl
  80068d:	88 d0                	mov    %dl,%al
  80068f:	c1 e0 02             	shl    $0x2,%eax
  800692:	01 d0                	add    %edx,%eax
  800694:	c1 e0 02             	shl    $0x2,%eax
  800697:	00 45 eb             	add    %al,-0x15(%ebp)

	//6. Validation of Broadcast Message
	cprintf_colored(TEXT_cyan, "%~\n6. Validation of Broadcast Message\n") ;
  80069a:	83 ec 08             	sub    $0x8,%esp
  80069d:	68 50 30 80 00       	push   $0x803050
  8006a2:	6a 03                	push   $0x3
  8006a4:	e8 99 08 00 00       	call   800f42 <cprintf_colored>
  8006a9:	83 c4 10             	add    $0x10,%esp
	is_correct = 1;
  8006ac:	c6 45 f7 01          	movb   $0x1,-0x9(%ebp)
	{
		char msgBody[NAMELEN] = "hello";
  8006b0:	c7 85 ad fe ff ff 68 	movl   $0x6c6c6568,-0x153(%ebp)
  8006b7:	65 6c 6c 
  8006ba:	c7 85 b1 fe ff ff 6f 	movl   $0x6f,-0x14f(%ebp)
  8006c1:	00 00 00 
  8006c4:	8d 95 b5 fe ff ff    	lea    -0x14b(%ebp),%edx
  8006ca:	b9 0e 00 00 00       	mov    $0xe,%ecx
  8006cf:	b8 00 00 00 00       	mov    $0x0,%eax
  8006d4:	89 d7                	mov    %edx,%edi
  8006d6:	f3 ab                	rep stos %eax,%es:(%edi)
		struct Message msg ;
		ret = ipc_create_data_message((uint8*)msgBody, strlen(msgBody), &msg);
  8006d8:	83 ec 0c             	sub    $0xc,%esp
  8006db:	8d 85 ad fe ff ff    	lea    -0x153(%ebp),%eax
  8006e1:	50                   	push   %eax
  8006e2:	e8 07 0f 00 00       	call   8015ee <strlen>
  8006e7:	83 c4 10             	add    $0x10,%esp
  8006ea:	0f b7 c0             	movzwl %ax,%eax
  8006ed:	83 ec 04             	sub    $0x4,%esp
  8006f0:	8d 95 ed fe ff ff    	lea    -0x113(%ebp),%edx
  8006f6:	52                   	push   %edx
  8006f7:	50                   	push   %eax
  8006f8:	8d 85 ad fe ff ff    	lea    -0x153(%ebp),%eax
  8006fe:	50                   	push   %eax
  8006ff:	e8 27 1d 00 00       	call   80242b <ipc_create_data_message>
  800704:	83 c4 10             	add    $0x10,%esp
  800707:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (ret != 0)
  80070a:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80070e:	74 17                	je     800727 <_main+0x6ef>
			panic("Failed to create the message");
  800710:	83 ec 04             	sub    $0x4,%esp
  800713:	68 2f 2f 80 00       	push   $0x802f2f
  800718:	68 97 00 00 00       	push   $0x97
  80071d:	68 4c 2f 80 00       	push   $0x802f4c
  800722:	e8 20 05 00 00       	call   800c47 <_panic>
		msg.senderID = envID;
  800727:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80072a:	89 85 ed fe ff ff    	mov    %eax,-0x113(%ebp)
		msg.receiverID = UINT_MAX;
  800730:	c7 85 f1 fe ff ff ff 	movl   $0xffffffff,-0x10f(%ebp)
  800737:	ff ff ff 
		ret = ipc_broadcast(handle1, &msg);
  80073a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80073d:	83 ec 08             	sub    $0x8,%esp
  800740:	8d 95 ed fe ff ff    	lea    -0x113(%ebp),%edx
  800746:	52                   	push   %edx
  800747:	50                   	push   %eax
  800748:	e8 64 1e 00 00       	call   8025b1 <ipc_broadcast>
  80074d:	83 c4 10             	add    $0x10,%esp
  800750:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (ret < 0) {is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Failed to broadcast a message\n"); }
  800753:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800757:	79 16                	jns    80076f <_main+0x737>
  800759:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
  80075d:	83 ec 08             	sub    $0x8,%esp
  800760:	68 78 30 80 00       	push   $0x803078
  800765:	6a 0c                	push   $0xc
  800767:	e8 d6 07 00 00       	call   800f42 <cprintf_colored>
  80076c:	83 c4 10             	add    $0x10,%esp

		cprintf_colored(TEXT_light_cyan, "%~\n	a. Invalid IDs\n") ;
  80076f:	83 ec 08             	sub    $0x8,%esp
  800772:	68 99 30 80 00       	push   $0x803099
  800777:	6a 0b                	push   $0xb
  800779:	e8 c4 07 00 00       	call   800f42 <cprintf_colored>
  80077e:	83 c4 10             	add    $0x10,%esp
		msg.senderID = myEnv->env_parent_id;
  800781:	a1 20 40 80 00       	mov    0x804020,%eax
  800786:	8b 40 04             	mov    0x4(%eax),%eax
  800789:	89 85 ed fe ff ff    	mov    %eax,-0x113(%ebp)
		msg.receiverID = UINT_MAX;
  80078f:	c7 85 f1 fe ff ff ff 	movl   $0xffffffff,-0x10f(%ebp)
  800796:	ff ff ff 
		ret = ipc_broadcast(handle1, &msg);
  800799:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80079c:	83 ec 08             	sub    $0x8,%esp
  80079f:	8d 95 ed fe ff ff    	lea    -0x113(%ebp),%edx
  8007a5:	52                   	push   %edx
  8007a6:	50                   	push   %eax
  8007a7:	e8 05 1e 00 00       	call   8025b1 <ipc_broadcast>
  8007ac:	83 c4 10             	add    $0x10,%esp
  8007af:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (ret != E_MB_OPER_FAILED) {is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Error! Attempt to broadcast a message with wrong IDs\n"); }
  8007b2:	83 7d dc f8          	cmpl   $0xfffffff8,-0x24(%ebp)
  8007b6:	74 16                	je     8007ce <_main+0x796>
  8007b8:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
  8007bc:	83 ec 08             	sub    $0x8,%esp
  8007bf:	68 b0 30 80 00       	push   $0x8030b0
  8007c4:	6a 0c                	push   $0xc
  8007c6:	e8 77 07 00 00       	call   800f42 <cprintf_colored>
  8007cb:	83 c4 10             	add    $0x10,%esp
		msg.senderID = envID;
  8007ce:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8007d1:	89 85 ed fe ff ff    	mov    %eax,-0x113(%ebp)
		msg.receiverID = UINT_MAX - 1;
  8007d7:	c7 85 f1 fe ff ff fe 	movl   $0xfffffffe,-0x10f(%ebp)
  8007de:	ff ff ff 
		ret = ipc_broadcast(handle1, &msg);
  8007e1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8007e4:	83 ec 08             	sub    $0x8,%esp
  8007e7:	8d 95 ed fe ff ff    	lea    -0x113(%ebp),%edx
  8007ed:	52                   	push   %edx
  8007ee:	50                   	push   %eax
  8007ef:	e8 bd 1d 00 00       	call   8025b1 <ipc_broadcast>
  8007f4:	83 c4 10             	add    $0x10,%esp
  8007f7:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (ret != E_MB_OPER_FAILED) {is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Error! Attempt to broadcast a message with wrong IDs\n"); }
  8007fa:	83 7d dc f8          	cmpl   $0xfffffff8,-0x24(%ebp)
  8007fe:	74 16                	je     800816 <_main+0x7de>
  800800:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
  800804:	83 ec 08             	sub    $0x8,%esp
  800807:	68 b0 30 80 00       	push   $0x8030b0
  80080c:	6a 0c                	push   $0xc
  80080e:	e8 2f 07 00 00       	call   800f42 <cprintf_colored>
  800813:	83 c4 10             	add    $0x10,%esp

		cprintf_colored(TEXT_light_cyan, "%~\n	b. Long message\n") ;
  800816:	83 ec 08             	sub    $0x8,%esp
  800819:	68 e8 30 80 00       	push   $0x8030e8
  80081e:	6a 0b                	push   $0xb
  800820:	e8 1d 07 00 00       	call   800f42 <cprintf_colored>
  800825:	83 c4 10             	add    $0x10,%esp
		msg.senderID = envID;
  800828:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80082b:	89 85 ed fe ff ff    	mov    %eax,-0x113(%ebp)
		msg.receiverID = UINT_MAX;
  800831:	c7 85 f1 fe ff ff ff 	movl   $0xffffffff,-0x10f(%ebp)
  800838:	ff ff ff 
		msg.length = 130;
  80083b:	66 c7 85 76 ff ff ff 	movw   $0x82,-0x8a(%ebp)
  800842:	82 00 
		ret = ipc_broadcast(handle1, &msg);
  800844:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800847:	83 ec 08             	sub    $0x8,%esp
  80084a:	8d 95 ed fe ff ff    	lea    -0x113(%ebp),%edx
  800850:	52                   	push   %edx
  800851:	50                   	push   %eax
  800852:	e8 5a 1d 00 00       	call   8025b1 <ipc_broadcast>
  800857:	83 c4 10             	add    $0x10,%esp
  80085a:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (ret != E_MB_OPER_FAILED) {is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Error! Attempt to broadcast a long message\n"); }
  80085d:	83 7d dc f8          	cmpl   $0xfffffff8,-0x24(%ebp)
  800861:	74 16                	je     800879 <_main+0x841>
  800863:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
  800867:	83 ec 08             	sub    $0x8,%esp
  80086a:	68 00 31 80 00       	push   $0x803100
  80086f:	6a 0c                	push   $0xc
  800871:	e8 cc 06 00 00       	call   800f42 <cprintf_colored>
  800876:	83 c4 10             	add    $0x10,%esp
	}
	eval += is_correct * 10;
  800879:	8a 55 f7             	mov    -0x9(%ebp),%dl
  80087c:	88 d0                	mov    %dl,%al
  80087e:	c1 e0 02             	shl    $0x2,%eax
  800881:	01 d0                	add    %edx,%eax
  800883:	d1 e0                	shl    %eax
  800885:	00 45 eb             	add    %al,-0x15(%ebp)

	//7. Validation of Create #2
	cprintf_colored(TEXT_cyan, "%~\n7. Validation of Create #2\n") ;
  800888:	83 ec 08             	sub    $0x8,%esp
  80088b:	68 30 31 80 00       	push   $0x803130
  800890:	6a 03                	push   $0x3
  800892:	e8 ab 06 00 00       	call   800f42 <cprintf_colored>
  800897:	83 c4 10             	add    $0x10,%esp
	is_correct = 1;
  80089a:	c6 45 f7 01          	movb   $0x1,-0x9(%ebp)
	{
		char prefix[NAMELEN] = "MB";
  80089e:	c7 85 ad fe ff ff 4d 	movl   $0x424d,-0x153(%ebp)
  8008a5:	42 00 00 
  8008a8:	8d 95 b1 fe ff ff    	lea    -0x14f(%ebp),%edx
  8008ae:	b9 0f 00 00 00       	mov    $0xf,%ecx
  8008b3:	b8 00 00 00 00       	mov    $0x0,%eax
  8008b8:	89 d7                	mov    %edx,%edi
  8008ba:	f3 ab                	rep stos %eax,%es:(%edi)
		char MBIndex[4];
		char MBName[NAMELEN];
		for (int i = 3; i < MB_MAX_HANDLES; ++i)
  8008bc:	c7 45 f0 03 00 00 00 	movl   $0x3,-0x10(%ebp)
  8008c3:	eb 63                	jmp    800928 <_main+0x8f0>
		{
			ltostr(i, MBIndex);
  8008c5:	83 ec 08             	sub    $0x8,%esp
  8008c8:	8d 45 80             	lea    -0x80(%ebp),%eax
  8008cb:	50                   	push   %eax
  8008cc:	ff 75 f0             	pushl  -0x10(%ebp)
  8008cf:	e8 6f 12 00 00       	call   801b43 <ltostr>
  8008d4:	83 c4 10             	add    $0x10,%esp
			strcconcat(prefix, MBIndex, MBName);
  8008d7:	83 ec 04             	sub    $0x4,%esp
  8008da:	8d 85 ed fe ff ff    	lea    -0x113(%ebp),%eax
  8008e0:	50                   	push   %eax
  8008e1:	8d 45 80             	lea    -0x80(%ebp),%eax
  8008e4:	50                   	push   %eax
  8008e5:	8d 85 ad fe ff ff    	lea    -0x153(%ebp),%eax
  8008eb:	50                   	push   %eax
  8008ec:	e8 2b 13 00 00       	call   801c1c <strcconcat>
  8008f1:	83 c4 10             	add    $0x10,%esp
			int handle = sys_ipc_create_mailbox(MBName);
  8008f4:	83 ec 0c             	sub    $0xc,%esp
  8008f7:	8d 85 ed fe ff ff    	lea    -0x113(%ebp),%eax
  8008fd:	50                   	push   %eax
  8008fe:	e8 ba 1e 00 00       	call   8027bd <sys_ipc_create_mailbox>
  800903:	83 c4 10             	add    $0x10,%esp
  800906:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			if (handle < 0) {is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Failed to create MB\n"); }
  800909:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  80090d:	79 16                	jns    800925 <_main+0x8ed>
  80090f:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
  800913:	83 ec 08             	sub    $0x8,%esp
  800916:	68 3d 2b 80 00       	push   $0x802b3d
  80091b:	6a 0c                	push   $0xc
  80091d:	e8 20 06 00 00       	call   800f42 <cprintf_colored>
  800922:	83 c4 10             	add    $0x10,%esp
	is_correct = 1;
	{
		char prefix[NAMELEN] = "MB";
		char MBIndex[4];
		char MBName[NAMELEN];
		for (int i = 3; i < MB_MAX_HANDLES; ++i)
  800925:	ff 45 f0             	incl   -0x10(%ebp)
  800928:	83 7d f0 1f          	cmpl   $0x1f,-0x10(%ebp)
  80092c:	7e 97                	jle    8008c5 <_main+0x88d>
			strcconcat(prefix, MBIndex, MBName);
			int handle = sys_ipc_create_mailbox(MBName);
			if (handle < 0) {is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Failed to create MB\n"); }
		}

		cprintf_colored(TEXT_light_cyan, "%~\n	MB Handles List is Full\n") ;
  80092e:	83 ec 08             	sub    $0x8,%esp
  800931:	68 4f 31 80 00       	push   $0x80314f
  800936:	6a 0b                	push   $0xb
  800938:	e8 05 06 00 00       	call   800f42 <cprintf_colored>
  80093d:	83 c4 10             	add    $0x10,%esp
		ltostr(MB_MAX_HANDLES, MBIndex);
  800940:	83 ec 08             	sub    $0x8,%esp
  800943:	8d 45 80             	lea    -0x80(%ebp),%eax
  800946:	50                   	push   %eax
  800947:	6a 20                	push   $0x20
  800949:	e8 f5 11 00 00       	call   801b43 <ltostr>
  80094e:	83 c4 10             	add    $0x10,%esp
		strcconcat(prefix, MBIndex, MBName);
  800951:	83 ec 04             	sub    $0x4,%esp
  800954:	8d 85 ed fe ff ff    	lea    -0x113(%ebp),%eax
  80095a:	50                   	push   %eax
  80095b:	8d 45 80             	lea    -0x80(%ebp),%eax
  80095e:	50                   	push   %eax
  80095f:	8d 85 ad fe ff ff    	lea    -0x153(%ebp),%eax
  800965:	50                   	push   %eax
  800966:	e8 b1 12 00 00       	call   801c1c <strcconcat>
  80096b:	83 c4 10             	add    $0x10,%esp
		ret = sys_ipc_create_mailbox(MBName);
  80096e:	83 ec 0c             	sub    $0xc,%esp
  800971:	8d 85 ed fe ff ff    	lea    -0x113(%ebp),%eax
  800977:	50                   	push   %eax
  800978:	e8 40 1e 00 00       	call   8027bd <sys_ipc_create_mailbox>
  80097d:	83 c4 10             	add    $0x10,%esp
  800980:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (ret != E_MB_HANDLES_FULL) {is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Error! Attempt to create MB while handles list is FULL\n"); }
  800983:	83 7d dc fc          	cmpl   $0xfffffffc,-0x24(%ebp)
  800987:	74 16                	je     80099f <_main+0x967>
  800989:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
  80098d:	83 ec 08             	sub    $0x8,%esp
  800990:	68 6c 31 80 00       	push   $0x80316c
  800995:	6a 0c                	push   $0xc
  800997:	e8 a6 05 00 00       	call   800f42 <cprintf_colored>
  80099c:	83 c4 10             	add    $0x10,%esp
	}
	eval += is_correct * 10;
  80099f:	8a 55 f7             	mov    -0x9(%ebp),%dl
  8009a2:	88 d0                	mov    %dl,%al
  8009a4:	c1 e0 02             	shl    $0x2,%eax
  8009a7:	01 d0                	add    %edx,%eax
  8009a9:	d1 e0                	shl    %eax
  8009ab:	00 45 eb             	add    %al,-0x15(%ebp)


	cprintf_colored(TEXT_light_green, "IPC#2 validations test is completed. Eval = %d\n\n", eval);
  8009ae:	0f b6 45 eb          	movzbl -0x15(%ebp),%eax
  8009b2:	83 ec 04             	sub    $0x4,%esp
  8009b5:	50                   	push   %eax
  8009b6:	68 a8 31 80 00       	push   $0x8031a8
  8009bb:	6a 0a                	push   $0xa
  8009bd:	e8 80 05 00 00       	call   800f42 <cprintf_colored>
  8009c2:	83 c4 10             	add    $0x10,%esp

}
  8009c5:	90                   	nop
  8009c6:	8b 7d fc             	mov    -0x4(%ebp),%edi
  8009c9:	c9                   	leave  
  8009ca:	c3                   	ret    

008009cb <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8009cb:	55                   	push   %ebp
  8009cc:	89 e5                	mov    %esp,%ebp
  8009ce:	57                   	push   %edi
  8009cf:	56                   	push   %esi
  8009d0:	53                   	push   %ebx
  8009d1:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8009d7:	e8 05 17 00 00       	call   8020e1 <sys_getenvindex>
  8009dc:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8009df:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8009e2:	89 d0                	mov    %edx,%eax
  8009e4:	c1 e0 03             	shl    $0x3,%eax
  8009e7:	01 d0                	add    %edx,%eax
  8009e9:	c1 e0 05             	shl    $0x5,%eax
  8009ec:	01 d0                	add    %edx,%eax
  8009ee:	c1 e0 04             	shl    $0x4,%eax
  8009f1:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8009f6:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8009fb:	a1 20 40 80 00       	mov    0x804020,%eax
  800a00:	8a 40 10             	mov    0x10(%eax),%al
  800a03:	84 c0                	test   %al,%al
  800a05:	74 0d                	je     800a14 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800a07:	a1 20 40 80 00       	mov    0x804020,%eax
  800a0c:	83 c0 10             	add    $0x10,%eax
  800a0f:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800a14:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800a18:	7e 0a                	jle    800a24 <libmain+0x59>
		binaryname = argv[0];
  800a1a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a1d:	8b 00                	mov    (%eax),%eax
  800a1f:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  800a24:	83 ec 08             	sub    $0x8,%esp
  800a27:	ff 75 0c             	pushl  0xc(%ebp)
  800a2a:	ff 75 08             	pushl  0x8(%ebp)
  800a2d:	e8 06 f6 ff ff       	call   800038 <_main>
  800a32:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800a35:	a1 00 40 80 00       	mov    0x804000,%eax
  800a3a:	85 c0                	test   %eax,%eax
  800a3c:	0f 84 d3 01 00 00    	je     800c15 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800a42:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800a48:	bb 57 33 80 00       	mov    $0x803357,%ebx
  800a4d:	ba 0e 00 00 00       	mov    $0xe,%edx
  800a52:	89 c7                	mov    %eax,%edi
  800a54:	89 de                	mov    %ebx,%esi
  800a56:	89 d1                	mov    %edx,%ecx
  800a58:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800a5a:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800a60:	b9 56 00 00 00       	mov    $0x56,%ecx
  800a65:	b0 00                	mov    $0x0,%al
  800a67:	89 d7                	mov    %edx,%edi
  800a69:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800a6b:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800a72:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800a75:	83 ec 08             	sub    $0x8,%esp
  800a78:	50                   	push   %eax
  800a79:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800a7f:	50                   	push   %eax
  800a80:	e8 5c 18 00 00       	call   8022e1 <sys_utilities>
  800a85:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800a88:	e8 dc 13 00 00       	call   801e69 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800a8d:	83 ec 0c             	sub    $0xc,%esp
  800a90:	68 f4 31 80 00       	push   $0x8031f4
  800a95:	e8 7b 04 00 00       	call   800f15 <cprintf>
  800a9a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800a9d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800aa0:	85 c0                	test   %eax,%eax
  800aa2:	74 58                	je     800afc <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800aa4:	e8 56 18 00 00       	call   8022ff <sys_get_optimal_num_faults>
  800aa9:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800aac:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800ab2:	bb bb 33 80 00       	mov    $0x8033bb,%ebx
  800ab7:	ba 11 00 00 00       	mov    $0x11,%edx
  800abc:	89 c7                	mov    %eax,%edi
  800abe:	89 de                	mov    %ebx,%esi
  800ac0:	89 d1                	mov    %edx,%ecx
  800ac2:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800ac4:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800ac7:	b9 53 00 00 00       	mov    $0x53,%ecx
  800acc:	b0 00                	mov    $0x0,%al
  800ace:	89 d7                	mov    %edx,%edi
  800ad0:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800ad2:	83 ec 08             	sub    $0x8,%esp
  800ad5:	ff 75 dc             	pushl  -0x24(%ebp)
  800ad8:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800ade:	50                   	push   %eax
  800adf:	e8 fd 17 00 00       	call   8022e1 <sys_utilities>
  800ae4:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800ae7:	83 ec 08             	sub    $0x8,%esp
  800aea:	ff 75 dc             	pushl  -0x24(%ebp)
  800aed:	68 1c 32 80 00       	push   $0x80321c
  800af2:	e8 1e 04 00 00       	call   800f15 <cprintf>
  800af7:	83 c4 10             	add    $0x10,%esp
  800afa:	eb 59                	jmp    800b55 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800afc:	a1 20 40 80 00       	mov    0x804020,%eax
  800b01:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800b07:	a1 20 40 80 00       	mov    0x804020,%eax
  800b0c:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800b12:	83 ec 04             	sub    $0x4,%esp
  800b15:	52                   	push   %edx
  800b16:	50                   	push   %eax
  800b17:	68 40 32 80 00       	push   $0x803240
  800b1c:	e8 f4 03 00 00       	call   800f15 <cprintf>
  800b21:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800b24:	a1 20 40 80 00       	mov    0x804020,%eax
  800b29:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800b2f:	a1 20 40 80 00       	mov    0x804020,%eax
  800b34:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800b3a:	a1 20 40 80 00       	mov    0x804020,%eax
  800b3f:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800b45:	51                   	push   %ecx
  800b46:	52                   	push   %edx
  800b47:	50                   	push   %eax
  800b48:	68 6c 32 80 00       	push   $0x80326c
  800b4d:	e8 c3 03 00 00       	call   800f15 <cprintf>
  800b52:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800b55:	a1 20 40 80 00       	mov    0x804020,%eax
  800b5a:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800b60:	83 ec 08             	sub    $0x8,%esp
  800b63:	50                   	push   %eax
  800b64:	68 c9 32 80 00       	push   $0x8032c9
  800b69:	e8 a7 03 00 00       	call   800f15 <cprintf>
  800b6e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800b71:	83 ec 0c             	sub    $0xc,%esp
  800b74:	68 e2 32 80 00       	push   $0x8032e2
  800b79:	e8 97 03 00 00       	call   800f15 <cprintf>
  800b7e:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800b81:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800b88:	eb 28                	jmp    800bb2 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800b8a:	a1 20 40 80 00       	mov    0x804020,%eax
  800b8f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800b92:	81 c2 74 04 00 00    	add    $0x474,%edx
  800b98:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800b9b:	83 ec 04             	sub    $0x4,%esp
  800b9e:	50                   	push   %eax
  800b9f:	ff 75 e4             	pushl  -0x1c(%ebp)
  800ba2:	68 fe 32 80 00       	push   $0x8032fe
  800ba7:	e8 69 03 00 00       	call   800f15 <cprintf>
  800bac:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800baf:	ff 45 e4             	incl   -0x1c(%ebp)
  800bb2:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800bb6:	7e d2                	jle    800b8a <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800bb8:	83 ec 0c             	sub    $0xc,%esp
  800bbb:	68 0d 33 80 00       	push   $0x80330d
  800bc0:	e8 50 03 00 00       	call   800f15 <cprintf>
  800bc5:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800bc8:	a1 20 40 80 00       	mov    0x804020,%eax
  800bcd:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800bd3:	83 ec 08             	sub    $0x8,%esp
  800bd6:	50                   	push   %eax
  800bd7:	68 14 33 80 00       	push   $0x803314
  800bdc:	e8 34 03 00 00       	call   800f15 <cprintf>
  800be1:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800be4:	a1 20 40 80 00       	mov    0x804020,%eax
  800be9:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800bef:	83 ec 08             	sub    $0x8,%esp
  800bf2:	50                   	push   %eax
  800bf3:	68 34 33 80 00       	push   $0x803334
  800bf8:	e8 18 03 00 00       	call   800f15 <cprintf>
  800bfd:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800c00:	83 ec 0c             	sub    $0xc,%esp
  800c03:	68 f4 31 80 00       	push   $0x8031f4
  800c08:	e8 08 03 00 00       	call   800f15 <cprintf>
  800c0d:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800c10:	e8 6e 12 00 00       	call   801e83 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800c15:	e8 1f 00 00 00       	call   800c39 <exit>
}
  800c1a:	90                   	nop
  800c1b:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800c1e:	5b                   	pop    %ebx
  800c1f:	5e                   	pop    %esi
  800c20:	5f                   	pop    %edi
  800c21:	5d                   	pop    %ebp
  800c22:	c3                   	ret    

00800c23 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800c23:	55                   	push   %ebp
  800c24:	89 e5                	mov    %esp,%ebp
  800c26:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800c29:	83 ec 0c             	sub    $0xc,%esp
  800c2c:	6a 00                	push   $0x0
  800c2e:	e8 7a 14 00 00       	call   8020ad <sys_destroy_env>
  800c33:	83 c4 10             	add    $0x10,%esp
}
  800c36:	90                   	nop
  800c37:	c9                   	leave  
  800c38:	c3                   	ret    

00800c39 <exit>:

void
exit(void)
{
  800c39:	55                   	push   %ebp
  800c3a:	89 e5                	mov    %esp,%ebp
  800c3c:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800c3f:	e8 cf 14 00 00       	call   802113 <sys_exit_env>
}
  800c44:	90                   	nop
  800c45:	c9                   	leave  
  800c46:	c3                   	ret    

00800c47 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800c47:	55                   	push   %ebp
  800c48:	89 e5                	mov    %esp,%ebp
  800c4a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800c4d:	8d 45 10             	lea    0x10(%ebp),%eax
  800c50:	83 c0 04             	add    $0x4,%eax
  800c53:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800c56:	a1 28 41 80 00       	mov    0x804128,%eax
  800c5b:	85 c0                	test   %eax,%eax
  800c5d:	74 16                	je     800c75 <_panic+0x2e>
		cprintf("%s: ", argv0);
  800c5f:	a1 28 41 80 00       	mov    0x804128,%eax
  800c64:	83 ec 08             	sub    $0x8,%esp
  800c67:	50                   	push   %eax
  800c68:	68 20 34 80 00       	push   $0x803420
  800c6d:	e8 a3 02 00 00       	call   800f15 <cprintf>
  800c72:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800c75:	a1 04 40 80 00       	mov    0x804004,%eax
  800c7a:	83 ec 0c             	sub    $0xc,%esp
  800c7d:	ff 75 0c             	pushl  0xc(%ebp)
  800c80:	ff 75 08             	pushl  0x8(%ebp)
  800c83:	50                   	push   %eax
  800c84:	68 28 34 80 00       	push   $0x803428
  800c89:	6a 74                	push   $0x74
  800c8b:	e8 b2 02 00 00       	call   800f42 <cprintf_colored>
  800c90:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800c93:	8b 45 10             	mov    0x10(%ebp),%eax
  800c96:	83 ec 08             	sub    $0x8,%esp
  800c99:	ff 75 f4             	pushl  -0xc(%ebp)
  800c9c:	50                   	push   %eax
  800c9d:	e8 04 02 00 00       	call   800ea6 <vcprintf>
  800ca2:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800ca5:	83 ec 08             	sub    $0x8,%esp
  800ca8:	6a 00                	push   $0x0
  800caa:	68 50 34 80 00       	push   $0x803450
  800caf:	e8 f2 01 00 00       	call   800ea6 <vcprintf>
  800cb4:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800cb7:	e8 7d ff ff ff       	call   800c39 <exit>

	// should not return here
	while (1) ;
  800cbc:	eb fe                	jmp    800cbc <_panic+0x75>

00800cbe <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800cbe:	55                   	push   %ebp
  800cbf:	89 e5                	mov    %esp,%ebp
  800cc1:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800cc4:	a1 20 40 80 00       	mov    0x804020,%eax
  800cc9:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800ccf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cd2:	39 c2                	cmp    %eax,%edx
  800cd4:	74 14                	je     800cea <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800cd6:	83 ec 04             	sub    $0x4,%esp
  800cd9:	68 54 34 80 00       	push   $0x803454
  800cde:	6a 26                	push   $0x26
  800ce0:	68 a0 34 80 00       	push   $0x8034a0
  800ce5:	e8 5d ff ff ff       	call   800c47 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800cea:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800cf1:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800cf8:	e9 c5 00 00 00       	jmp    800dc2 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800cfd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d00:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800d07:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0a:	01 d0                	add    %edx,%eax
  800d0c:	8b 00                	mov    (%eax),%eax
  800d0e:	85 c0                	test   %eax,%eax
  800d10:	75 08                	jne    800d1a <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800d12:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800d15:	e9 a5 00 00 00       	jmp    800dbf <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800d1a:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800d21:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800d28:	eb 69                	jmp    800d93 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800d2a:	a1 20 40 80 00       	mov    0x804020,%eax
  800d2f:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800d35:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800d38:	89 d0                	mov    %edx,%eax
  800d3a:	01 c0                	add    %eax,%eax
  800d3c:	01 d0                	add    %edx,%eax
  800d3e:	c1 e0 03             	shl    $0x3,%eax
  800d41:	01 c8                	add    %ecx,%eax
  800d43:	8a 40 04             	mov    0x4(%eax),%al
  800d46:	84 c0                	test   %al,%al
  800d48:	75 46                	jne    800d90 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800d4a:	a1 20 40 80 00       	mov    0x804020,%eax
  800d4f:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800d55:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800d58:	89 d0                	mov    %edx,%eax
  800d5a:	01 c0                	add    %eax,%eax
  800d5c:	01 d0                	add    %edx,%eax
  800d5e:	c1 e0 03             	shl    $0x3,%eax
  800d61:	01 c8                	add    %ecx,%eax
  800d63:	8b 00                	mov    (%eax),%eax
  800d65:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800d68:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800d6b:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800d70:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800d72:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d75:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800d7c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d7f:	01 c8                	add    %ecx,%eax
  800d81:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800d83:	39 c2                	cmp    %eax,%edx
  800d85:	75 09                	jne    800d90 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800d87:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800d8e:	eb 15                	jmp    800da5 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800d90:	ff 45 e8             	incl   -0x18(%ebp)
  800d93:	a1 20 40 80 00       	mov    0x804020,%eax
  800d98:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800d9e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800da1:	39 c2                	cmp    %eax,%edx
  800da3:	77 85                	ja     800d2a <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800da5:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800da9:	75 14                	jne    800dbf <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800dab:	83 ec 04             	sub    $0x4,%esp
  800dae:	68 ac 34 80 00       	push   $0x8034ac
  800db3:	6a 3a                	push   $0x3a
  800db5:	68 a0 34 80 00       	push   $0x8034a0
  800dba:	e8 88 fe ff ff       	call   800c47 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800dbf:	ff 45 f0             	incl   -0x10(%ebp)
  800dc2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800dc5:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800dc8:	0f 8c 2f ff ff ff    	jl     800cfd <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800dce:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800dd5:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800ddc:	eb 26                	jmp    800e04 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800dde:	a1 20 40 80 00       	mov    0x804020,%eax
  800de3:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800de9:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800dec:	89 d0                	mov    %edx,%eax
  800dee:	01 c0                	add    %eax,%eax
  800df0:	01 d0                	add    %edx,%eax
  800df2:	c1 e0 03             	shl    $0x3,%eax
  800df5:	01 c8                	add    %ecx,%eax
  800df7:	8a 40 04             	mov    0x4(%eax),%al
  800dfa:	3c 01                	cmp    $0x1,%al
  800dfc:	75 03                	jne    800e01 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800dfe:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800e01:	ff 45 e0             	incl   -0x20(%ebp)
  800e04:	a1 20 40 80 00       	mov    0x804020,%eax
  800e09:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800e0f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e12:	39 c2                	cmp    %eax,%edx
  800e14:	77 c8                	ja     800dde <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800e16:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800e19:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800e1c:	74 14                	je     800e32 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800e1e:	83 ec 04             	sub    $0x4,%esp
  800e21:	68 00 35 80 00       	push   $0x803500
  800e26:	6a 44                	push   $0x44
  800e28:	68 a0 34 80 00       	push   $0x8034a0
  800e2d:	e8 15 fe ff ff       	call   800c47 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800e32:	90                   	nop
  800e33:	c9                   	leave  
  800e34:	c3                   	ret    

00800e35 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800e35:	55                   	push   %ebp
  800e36:	89 e5                	mov    %esp,%ebp
  800e38:	53                   	push   %ebx
  800e39:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800e3c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e3f:	8b 00                	mov    (%eax),%eax
  800e41:	8d 48 01             	lea    0x1(%eax),%ecx
  800e44:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e47:	89 0a                	mov    %ecx,(%edx)
  800e49:	8b 55 08             	mov    0x8(%ebp),%edx
  800e4c:	88 d1                	mov    %dl,%cl
  800e4e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e51:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800e55:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e58:	8b 00                	mov    (%eax),%eax
  800e5a:	3d ff 00 00 00       	cmp    $0xff,%eax
  800e5f:	75 30                	jne    800e91 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800e61:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800e67:	a0 40 40 80 00       	mov    0x804040,%al
  800e6c:	0f b6 c0             	movzbl %al,%eax
  800e6f:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800e72:	8b 09                	mov    (%ecx),%ecx
  800e74:	89 cb                	mov    %ecx,%ebx
  800e76:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800e79:	83 c1 08             	add    $0x8,%ecx
  800e7c:	52                   	push   %edx
  800e7d:	50                   	push   %eax
  800e7e:	53                   	push   %ebx
  800e7f:	51                   	push   %ecx
  800e80:	e8 a0 0f 00 00       	call   801e25 <sys_cputs>
  800e85:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800e88:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e8b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800e91:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e94:	8b 40 04             	mov    0x4(%eax),%eax
  800e97:	8d 50 01             	lea    0x1(%eax),%edx
  800e9a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e9d:	89 50 04             	mov    %edx,0x4(%eax)
}
  800ea0:	90                   	nop
  800ea1:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800ea4:	c9                   	leave  
  800ea5:	c3                   	ret    

00800ea6 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800ea6:	55                   	push   %ebp
  800ea7:	89 e5                	mov    %esp,%ebp
  800ea9:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800eaf:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800eb6:	00 00 00 
	b.cnt = 0;
  800eb9:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800ec0:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800ec3:	ff 75 0c             	pushl  0xc(%ebp)
  800ec6:	ff 75 08             	pushl  0x8(%ebp)
  800ec9:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800ecf:	50                   	push   %eax
  800ed0:	68 35 0e 80 00       	push   $0x800e35
  800ed5:	e8 5a 02 00 00       	call   801134 <vprintfmt>
  800eda:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800edd:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800ee3:	a0 40 40 80 00       	mov    0x804040,%al
  800ee8:	0f b6 c0             	movzbl %al,%eax
  800eeb:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800ef1:	52                   	push   %edx
  800ef2:	50                   	push   %eax
  800ef3:	51                   	push   %ecx
  800ef4:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800efa:	83 c0 08             	add    $0x8,%eax
  800efd:	50                   	push   %eax
  800efe:	e8 22 0f 00 00       	call   801e25 <sys_cputs>
  800f03:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800f06:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800f0d:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800f13:	c9                   	leave  
  800f14:	c3                   	ret    

00800f15 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800f15:	55                   	push   %ebp
  800f16:	89 e5                	mov    %esp,%ebp
  800f18:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800f1b:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800f22:	8d 45 0c             	lea    0xc(%ebp),%eax
  800f25:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800f28:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2b:	83 ec 08             	sub    $0x8,%esp
  800f2e:	ff 75 f4             	pushl  -0xc(%ebp)
  800f31:	50                   	push   %eax
  800f32:	e8 6f ff ff ff       	call   800ea6 <vcprintf>
  800f37:	83 c4 10             	add    $0x10,%esp
  800f3a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800f3d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800f40:	c9                   	leave  
  800f41:	c3                   	ret    

00800f42 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800f42:	55                   	push   %ebp
  800f43:	89 e5                	mov    %esp,%ebp
  800f45:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800f48:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800f4f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f52:	c1 e0 08             	shl    $0x8,%eax
  800f55:	a3 2c 41 80 00       	mov    %eax,0x80412c
	va_start(ap, fmt);
  800f5a:	8d 45 0c             	lea    0xc(%ebp),%eax
  800f5d:	83 c0 04             	add    $0x4,%eax
  800f60:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800f63:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f66:	83 ec 08             	sub    $0x8,%esp
  800f69:	ff 75 f4             	pushl  -0xc(%ebp)
  800f6c:	50                   	push   %eax
  800f6d:	e8 34 ff ff ff       	call   800ea6 <vcprintf>
  800f72:	83 c4 10             	add    $0x10,%esp
  800f75:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800f78:	c7 05 2c 41 80 00 00 	movl   $0x700,0x80412c
  800f7f:	07 00 00 

	return cnt;
  800f82:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800f85:	c9                   	leave  
  800f86:	c3                   	ret    

00800f87 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800f87:	55                   	push   %ebp
  800f88:	89 e5                	mov    %esp,%ebp
  800f8a:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800f8d:	e8 d7 0e 00 00       	call   801e69 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800f92:	8d 45 0c             	lea    0xc(%ebp),%eax
  800f95:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800f98:	8b 45 08             	mov    0x8(%ebp),%eax
  800f9b:	83 ec 08             	sub    $0x8,%esp
  800f9e:	ff 75 f4             	pushl  -0xc(%ebp)
  800fa1:	50                   	push   %eax
  800fa2:	e8 ff fe ff ff       	call   800ea6 <vcprintf>
  800fa7:	83 c4 10             	add    $0x10,%esp
  800faa:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800fad:	e8 d1 0e 00 00       	call   801e83 <sys_unlock_cons>
	return cnt;
  800fb2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800fb5:	c9                   	leave  
  800fb6:	c3                   	ret    

00800fb7 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800fb7:	55                   	push   %ebp
  800fb8:	89 e5                	mov    %esp,%ebp
  800fba:	53                   	push   %ebx
  800fbb:	83 ec 14             	sub    $0x14,%esp
  800fbe:	8b 45 10             	mov    0x10(%ebp),%eax
  800fc1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fc4:	8b 45 14             	mov    0x14(%ebp),%eax
  800fc7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800fca:	8b 45 18             	mov    0x18(%ebp),%eax
  800fcd:	ba 00 00 00 00       	mov    $0x0,%edx
  800fd2:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800fd5:	77 55                	ja     80102c <printnum+0x75>
  800fd7:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800fda:	72 05                	jb     800fe1 <printnum+0x2a>
  800fdc:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800fdf:	77 4b                	ja     80102c <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800fe1:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800fe4:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800fe7:	8b 45 18             	mov    0x18(%ebp),%eax
  800fea:	ba 00 00 00 00       	mov    $0x0,%edx
  800fef:	52                   	push   %edx
  800ff0:	50                   	push   %eax
  800ff1:	ff 75 f4             	pushl  -0xc(%ebp)
  800ff4:	ff 75 f0             	pushl  -0x10(%ebp)
  800ff7:	e8 68 18 00 00       	call   802864 <__udivdi3>
  800ffc:	83 c4 10             	add    $0x10,%esp
  800fff:	83 ec 04             	sub    $0x4,%esp
  801002:	ff 75 20             	pushl  0x20(%ebp)
  801005:	53                   	push   %ebx
  801006:	ff 75 18             	pushl  0x18(%ebp)
  801009:	52                   	push   %edx
  80100a:	50                   	push   %eax
  80100b:	ff 75 0c             	pushl  0xc(%ebp)
  80100e:	ff 75 08             	pushl  0x8(%ebp)
  801011:	e8 a1 ff ff ff       	call   800fb7 <printnum>
  801016:	83 c4 20             	add    $0x20,%esp
  801019:	eb 1a                	jmp    801035 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80101b:	83 ec 08             	sub    $0x8,%esp
  80101e:	ff 75 0c             	pushl  0xc(%ebp)
  801021:	ff 75 20             	pushl  0x20(%ebp)
  801024:	8b 45 08             	mov    0x8(%ebp),%eax
  801027:	ff d0                	call   *%eax
  801029:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80102c:	ff 4d 1c             	decl   0x1c(%ebp)
  80102f:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  801033:	7f e6                	jg     80101b <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  801035:	8b 4d 18             	mov    0x18(%ebp),%ecx
  801038:	bb 00 00 00 00       	mov    $0x0,%ebx
  80103d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801040:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801043:	53                   	push   %ebx
  801044:	51                   	push   %ecx
  801045:	52                   	push   %edx
  801046:	50                   	push   %eax
  801047:	e8 28 19 00 00       	call   802974 <__umoddi3>
  80104c:	83 c4 10             	add    $0x10,%esp
  80104f:	05 74 37 80 00       	add    $0x803774,%eax
  801054:	8a 00                	mov    (%eax),%al
  801056:	0f be c0             	movsbl %al,%eax
  801059:	83 ec 08             	sub    $0x8,%esp
  80105c:	ff 75 0c             	pushl  0xc(%ebp)
  80105f:	50                   	push   %eax
  801060:	8b 45 08             	mov    0x8(%ebp),%eax
  801063:	ff d0                	call   *%eax
  801065:	83 c4 10             	add    $0x10,%esp
}
  801068:	90                   	nop
  801069:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80106c:	c9                   	leave  
  80106d:	c3                   	ret    

0080106e <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80106e:	55                   	push   %ebp
  80106f:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  801071:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  801075:	7e 1c                	jle    801093 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  801077:	8b 45 08             	mov    0x8(%ebp),%eax
  80107a:	8b 00                	mov    (%eax),%eax
  80107c:	8d 50 08             	lea    0x8(%eax),%edx
  80107f:	8b 45 08             	mov    0x8(%ebp),%eax
  801082:	89 10                	mov    %edx,(%eax)
  801084:	8b 45 08             	mov    0x8(%ebp),%eax
  801087:	8b 00                	mov    (%eax),%eax
  801089:	83 e8 08             	sub    $0x8,%eax
  80108c:	8b 50 04             	mov    0x4(%eax),%edx
  80108f:	8b 00                	mov    (%eax),%eax
  801091:	eb 40                	jmp    8010d3 <getuint+0x65>
	else if (lflag)
  801093:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801097:	74 1e                	je     8010b7 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  801099:	8b 45 08             	mov    0x8(%ebp),%eax
  80109c:	8b 00                	mov    (%eax),%eax
  80109e:	8d 50 04             	lea    0x4(%eax),%edx
  8010a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a4:	89 10                	mov    %edx,(%eax)
  8010a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a9:	8b 00                	mov    (%eax),%eax
  8010ab:	83 e8 04             	sub    $0x4,%eax
  8010ae:	8b 00                	mov    (%eax),%eax
  8010b0:	ba 00 00 00 00       	mov    $0x0,%edx
  8010b5:	eb 1c                	jmp    8010d3 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8010b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ba:	8b 00                	mov    (%eax),%eax
  8010bc:	8d 50 04             	lea    0x4(%eax),%edx
  8010bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c2:	89 10                	mov    %edx,(%eax)
  8010c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c7:	8b 00                	mov    (%eax),%eax
  8010c9:	83 e8 04             	sub    $0x4,%eax
  8010cc:	8b 00                	mov    (%eax),%eax
  8010ce:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8010d3:	5d                   	pop    %ebp
  8010d4:	c3                   	ret    

008010d5 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8010d5:	55                   	push   %ebp
  8010d6:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8010d8:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8010dc:	7e 1c                	jle    8010fa <getint+0x25>
		return va_arg(*ap, long long);
  8010de:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e1:	8b 00                	mov    (%eax),%eax
  8010e3:	8d 50 08             	lea    0x8(%eax),%edx
  8010e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e9:	89 10                	mov    %edx,(%eax)
  8010eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ee:	8b 00                	mov    (%eax),%eax
  8010f0:	83 e8 08             	sub    $0x8,%eax
  8010f3:	8b 50 04             	mov    0x4(%eax),%edx
  8010f6:	8b 00                	mov    (%eax),%eax
  8010f8:	eb 38                	jmp    801132 <getint+0x5d>
	else if (lflag)
  8010fa:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8010fe:	74 1a                	je     80111a <getint+0x45>
		return va_arg(*ap, long);
  801100:	8b 45 08             	mov    0x8(%ebp),%eax
  801103:	8b 00                	mov    (%eax),%eax
  801105:	8d 50 04             	lea    0x4(%eax),%edx
  801108:	8b 45 08             	mov    0x8(%ebp),%eax
  80110b:	89 10                	mov    %edx,(%eax)
  80110d:	8b 45 08             	mov    0x8(%ebp),%eax
  801110:	8b 00                	mov    (%eax),%eax
  801112:	83 e8 04             	sub    $0x4,%eax
  801115:	8b 00                	mov    (%eax),%eax
  801117:	99                   	cltd   
  801118:	eb 18                	jmp    801132 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80111a:	8b 45 08             	mov    0x8(%ebp),%eax
  80111d:	8b 00                	mov    (%eax),%eax
  80111f:	8d 50 04             	lea    0x4(%eax),%edx
  801122:	8b 45 08             	mov    0x8(%ebp),%eax
  801125:	89 10                	mov    %edx,(%eax)
  801127:	8b 45 08             	mov    0x8(%ebp),%eax
  80112a:	8b 00                	mov    (%eax),%eax
  80112c:	83 e8 04             	sub    $0x4,%eax
  80112f:	8b 00                	mov    (%eax),%eax
  801131:	99                   	cltd   
}
  801132:	5d                   	pop    %ebp
  801133:	c3                   	ret    

00801134 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  801134:	55                   	push   %ebp
  801135:	89 e5                	mov    %esp,%ebp
  801137:	56                   	push   %esi
  801138:	53                   	push   %ebx
  801139:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80113c:	eb 17                	jmp    801155 <vprintfmt+0x21>
			if (ch == '\0')
  80113e:	85 db                	test   %ebx,%ebx
  801140:	0f 84 c1 03 00 00    	je     801507 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  801146:	83 ec 08             	sub    $0x8,%esp
  801149:	ff 75 0c             	pushl  0xc(%ebp)
  80114c:	53                   	push   %ebx
  80114d:	8b 45 08             	mov    0x8(%ebp),%eax
  801150:	ff d0                	call   *%eax
  801152:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  801155:	8b 45 10             	mov    0x10(%ebp),%eax
  801158:	8d 50 01             	lea    0x1(%eax),%edx
  80115b:	89 55 10             	mov    %edx,0x10(%ebp)
  80115e:	8a 00                	mov    (%eax),%al
  801160:	0f b6 d8             	movzbl %al,%ebx
  801163:	83 fb 25             	cmp    $0x25,%ebx
  801166:	75 d6                	jne    80113e <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  801168:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80116c:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  801173:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80117a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  801181:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  801188:	8b 45 10             	mov    0x10(%ebp),%eax
  80118b:	8d 50 01             	lea    0x1(%eax),%edx
  80118e:	89 55 10             	mov    %edx,0x10(%ebp)
  801191:	8a 00                	mov    (%eax),%al
  801193:	0f b6 d8             	movzbl %al,%ebx
  801196:	8d 43 dd             	lea    -0x23(%ebx),%eax
  801199:	83 f8 5b             	cmp    $0x5b,%eax
  80119c:	0f 87 3d 03 00 00    	ja     8014df <vprintfmt+0x3ab>
  8011a2:	8b 04 85 98 37 80 00 	mov    0x803798(,%eax,4),%eax
  8011a9:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8011ab:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8011af:	eb d7                	jmp    801188 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8011b1:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8011b5:	eb d1                	jmp    801188 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8011b7:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8011be:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8011c1:	89 d0                	mov    %edx,%eax
  8011c3:	c1 e0 02             	shl    $0x2,%eax
  8011c6:	01 d0                	add    %edx,%eax
  8011c8:	01 c0                	add    %eax,%eax
  8011ca:	01 d8                	add    %ebx,%eax
  8011cc:	83 e8 30             	sub    $0x30,%eax
  8011cf:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8011d2:	8b 45 10             	mov    0x10(%ebp),%eax
  8011d5:	8a 00                	mov    (%eax),%al
  8011d7:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8011da:	83 fb 2f             	cmp    $0x2f,%ebx
  8011dd:	7e 3e                	jle    80121d <vprintfmt+0xe9>
  8011df:	83 fb 39             	cmp    $0x39,%ebx
  8011e2:	7f 39                	jg     80121d <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8011e4:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8011e7:	eb d5                	jmp    8011be <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8011e9:	8b 45 14             	mov    0x14(%ebp),%eax
  8011ec:	83 c0 04             	add    $0x4,%eax
  8011ef:	89 45 14             	mov    %eax,0x14(%ebp)
  8011f2:	8b 45 14             	mov    0x14(%ebp),%eax
  8011f5:	83 e8 04             	sub    $0x4,%eax
  8011f8:	8b 00                	mov    (%eax),%eax
  8011fa:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8011fd:	eb 1f                	jmp    80121e <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8011ff:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801203:	79 83                	jns    801188 <vprintfmt+0x54>
				width = 0;
  801205:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80120c:	e9 77 ff ff ff       	jmp    801188 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  801211:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  801218:	e9 6b ff ff ff       	jmp    801188 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80121d:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80121e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801222:	0f 89 60 ff ff ff    	jns    801188 <vprintfmt+0x54>
				width = precision, precision = -1;
  801228:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80122b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80122e:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  801235:	e9 4e ff ff ff       	jmp    801188 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80123a:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80123d:	e9 46 ff ff ff       	jmp    801188 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  801242:	8b 45 14             	mov    0x14(%ebp),%eax
  801245:	83 c0 04             	add    $0x4,%eax
  801248:	89 45 14             	mov    %eax,0x14(%ebp)
  80124b:	8b 45 14             	mov    0x14(%ebp),%eax
  80124e:	83 e8 04             	sub    $0x4,%eax
  801251:	8b 00                	mov    (%eax),%eax
  801253:	83 ec 08             	sub    $0x8,%esp
  801256:	ff 75 0c             	pushl  0xc(%ebp)
  801259:	50                   	push   %eax
  80125a:	8b 45 08             	mov    0x8(%ebp),%eax
  80125d:	ff d0                	call   *%eax
  80125f:	83 c4 10             	add    $0x10,%esp
			break;
  801262:	e9 9b 02 00 00       	jmp    801502 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  801267:	8b 45 14             	mov    0x14(%ebp),%eax
  80126a:	83 c0 04             	add    $0x4,%eax
  80126d:	89 45 14             	mov    %eax,0x14(%ebp)
  801270:	8b 45 14             	mov    0x14(%ebp),%eax
  801273:	83 e8 04             	sub    $0x4,%eax
  801276:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  801278:	85 db                	test   %ebx,%ebx
  80127a:	79 02                	jns    80127e <vprintfmt+0x14a>
				err = -err;
  80127c:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80127e:	83 fb 64             	cmp    $0x64,%ebx
  801281:	7f 0b                	jg     80128e <vprintfmt+0x15a>
  801283:	8b 34 9d e0 35 80 00 	mov    0x8035e0(,%ebx,4),%esi
  80128a:	85 f6                	test   %esi,%esi
  80128c:	75 19                	jne    8012a7 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80128e:	53                   	push   %ebx
  80128f:	68 85 37 80 00       	push   $0x803785
  801294:	ff 75 0c             	pushl  0xc(%ebp)
  801297:	ff 75 08             	pushl  0x8(%ebp)
  80129a:	e8 70 02 00 00       	call   80150f <printfmt>
  80129f:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8012a2:	e9 5b 02 00 00       	jmp    801502 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8012a7:	56                   	push   %esi
  8012a8:	68 8e 37 80 00       	push   $0x80378e
  8012ad:	ff 75 0c             	pushl  0xc(%ebp)
  8012b0:	ff 75 08             	pushl  0x8(%ebp)
  8012b3:	e8 57 02 00 00       	call   80150f <printfmt>
  8012b8:	83 c4 10             	add    $0x10,%esp
			break;
  8012bb:	e9 42 02 00 00       	jmp    801502 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8012c0:	8b 45 14             	mov    0x14(%ebp),%eax
  8012c3:	83 c0 04             	add    $0x4,%eax
  8012c6:	89 45 14             	mov    %eax,0x14(%ebp)
  8012c9:	8b 45 14             	mov    0x14(%ebp),%eax
  8012cc:	83 e8 04             	sub    $0x4,%eax
  8012cf:	8b 30                	mov    (%eax),%esi
  8012d1:	85 f6                	test   %esi,%esi
  8012d3:	75 05                	jne    8012da <vprintfmt+0x1a6>
				p = "(null)";
  8012d5:	be 91 37 80 00       	mov    $0x803791,%esi
			if (width > 0 && padc != '-')
  8012da:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8012de:	7e 6d                	jle    80134d <vprintfmt+0x219>
  8012e0:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8012e4:	74 67                	je     80134d <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8012e6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8012e9:	83 ec 08             	sub    $0x8,%esp
  8012ec:	50                   	push   %eax
  8012ed:	56                   	push   %esi
  8012ee:	e8 1e 03 00 00       	call   801611 <strnlen>
  8012f3:	83 c4 10             	add    $0x10,%esp
  8012f6:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8012f9:	eb 16                	jmp    801311 <vprintfmt+0x1dd>
					putch(padc, putdat);
  8012fb:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8012ff:	83 ec 08             	sub    $0x8,%esp
  801302:	ff 75 0c             	pushl  0xc(%ebp)
  801305:	50                   	push   %eax
  801306:	8b 45 08             	mov    0x8(%ebp),%eax
  801309:	ff d0                	call   *%eax
  80130b:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  80130e:	ff 4d e4             	decl   -0x1c(%ebp)
  801311:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801315:	7f e4                	jg     8012fb <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  801317:	eb 34                	jmp    80134d <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  801319:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80131d:	74 1c                	je     80133b <vprintfmt+0x207>
  80131f:	83 fb 1f             	cmp    $0x1f,%ebx
  801322:	7e 05                	jle    801329 <vprintfmt+0x1f5>
  801324:	83 fb 7e             	cmp    $0x7e,%ebx
  801327:	7e 12                	jle    80133b <vprintfmt+0x207>
					putch('?', putdat);
  801329:	83 ec 08             	sub    $0x8,%esp
  80132c:	ff 75 0c             	pushl  0xc(%ebp)
  80132f:	6a 3f                	push   $0x3f
  801331:	8b 45 08             	mov    0x8(%ebp),%eax
  801334:	ff d0                	call   *%eax
  801336:	83 c4 10             	add    $0x10,%esp
  801339:	eb 0f                	jmp    80134a <vprintfmt+0x216>
				else
					putch(ch, putdat);
  80133b:	83 ec 08             	sub    $0x8,%esp
  80133e:	ff 75 0c             	pushl  0xc(%ebp)
  801341:	53                   	push   %ebx
  801342:	8b 45 08             	mov    0x8(%ebp),%eax
  801345:	ff d0                	call   *%eax
  801347:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80134a:	ff 4d e4             	decl   -0x1c(%ebp)
  80134d:	89 f0                	mov    %esi,%eax
  80134f:	8d 70 01             	lea    0x1(%eax),%esi
  801352:	8a 00                	mov    (%eax),%al
  801354:	0f be d8             	movsbl %al,%ebx
  801357:	85 db                	test   %ebx,%ebx
  801359:	74 24                	je     80137f <vprintfmt+0x24b>
  80135b:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80135f:	78 b8                	js     801319 <vprintfmt+0x1e5>
  801361:	ff 4d e0             	decl   -0x20(%ebp)
  801364:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801368:	79 af                	jns    801319 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80136a:	eb 13                	jmp    80137f <vprintfmt+0x24b>
				putch(' ', putdat);
  80136c:	83 ec 08             	sub    $0x8,%esp
  80136f:	ff 75 0c             	pushl  0xc(%ebp)
  801372:	6a 20                	push   $0x20
  801374:	8b 45 08             	mov    0x8(%ebp),%eax
  801377:	ff d0                	call   *%eax
  801379:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80137c:	ff 4d e4             	decl   -0x1c(%ebp)
  80137f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801383:	7f e7                	jg     80136c <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  801385:	e9 78 01 00 00       	jmp    801502 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80138a:	83 ec 08             	sub    $0x8,%esp
  80138d:	ff 75 e8             	pushl  -0x18(%ebp)
  801390:	8d 45 14             	lea    0x14(%ebp),%eax
  801393:	50                   	push   %eax
  801394:	e8 3c fd ff ff       	call   8010d5 <getint>
  801399:	83 c4 10             	add    $0x10,%esp
  80139c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80139f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8013a2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8013a5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013a8:	85 d2                	test   %edx,%edx
  8013aa:	79 23                	jns    8013cf <vprintfmt+0x29b>
				putch('-', putdat);
  8013ac:	83 ec 08             	sub    $0x8,%esp
  8013af:	ff 75 0c             	pushl  0xc(%ebp)
  8013b2:	6a 2d                	push   $0x2d
  8013b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b7:	ff d0                	call   *%eax
  8013b9:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8013bc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8013bf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013c2:	f7 d8                	neg    %eax
  8013c4:	83 d2 00             	adc    $0x0,%edx
  8013c7:	f7 da                	neg    %edx
  8013c9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8013cc:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8013cf:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8013d6:	e9 bc 00 00 00       	jmp    801497 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8013db:	83 ec 08             	sub    $0x8,%esp
  8013de:	ff 75 e8             	pushl  -0x18(%ebp)
  8013e1:	8d 45 14             	lea    0x14(%ebp),%eax
  8013e4:	50                   	push   %eax
  8013e5:	e8 84 fc ff ff       	call   80106e <getuint>
  8013ea:	83 c4 10             	add    $0x10,%esp
  8013ed:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8013f0:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8013f3:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8013fa:	e9 98 00 00 00       	jmp    801497 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8013ff:	83 ec 08             	sub    $0x8,%esp
  801402:	ff 75 0c             	pushl  0xc(%ebp)
  801405:	6a 58                	push   $0x58
  801407:	8b 45 08             	mov    0x8(%ebp),%eax
  80140a:	ff d0                	call   *%eax
  80140c:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80140f:	83 ec 08             	sub    $0x8,%esp
  801412:	ff 75 0c             	pushl  0xc(%ebp)
  801415:	6a 58                	push   $0x58
  801417:	8b 45 08             	mov    0x8(%ebp),%eax
  80141a:	ff d0                	call   *%eax
  80141c:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80141f:	83 ec 08             	sub    $0x8,%esp
  801422:	ff 75 0c             	pushl  0xc(%ebp)
  801425:	6a 58                	push   $0x58
  801427:	8b 45 08             	mov    0x8(%ebp),%eax
  80142a:	ff d0                	call   *%eax
  80142c:	83 c4 10             	add    $0x10,%esp
			break;
  80142f:	e9 ce 00 00 00       	jmp    801502 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  801434:	83 ec 08             	sub    $0x8,%esp
  801437:	ff 75 0c             	pushl  0xc(%ebp)
  80143a:	6a 30                	push   $0x30
  80143c:	8b 45 08             	mov    0x8(%ebp),%eax
  80143f:	ff d0                	call   *%eax
  801441:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  801444:	83 ec 08             	sub    $0x8,%esp
  801447:	ff 75 0c             	pushl  0xc(%ebp)
  80144a:	6a 78                	push   $0x78
  80144c:	8b 45 08             	mov    0x8(%ebp),%eax
  80144f:	ff d0                	call   *%eax
  801451:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  801454:	8b 45 14             	mov    0x14(%ebp),%eax
  801457:	83 c0 04             	add    $0x4,%eax
  80145a:	89 45 14             	mov    %eax,0x14(%ebp)
  80145d:	8b 45 14             	mov    0x14(%ebp),%eax
  801460:	83 e8 04             	sub    $0x4,%eax
  801463:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  801465:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801468:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80146f:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  801476:	eb 1f                	jmp    801497 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  801478:	83 ec 08             	sub    $0x8,%esp
  80147b:	ff 75 e8             	pushl  -0x18(%ebp)
  80147e:	8d 45 14             	lea    0x14(%ebp),%eax
  801481:	50                   	push   %eax
  801482:	e8 e7 fb ff ff       	call   80106e <getuint>
  801487:	83 c4 10             	add    $0x10,%esp
  80148a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80148d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  801490:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  801497:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80149b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80149e:	83 ec 04             	sub    $0x4,%esp
  8014a1:	52                   	push   %edx
  8014a2:	ff 75 e4             	pushl  -0x1c(%ebp)
  8014a5:	50                   	push   %eax
  8014a6:	ff 75 f4             	pushl  -0xc(%ebp)
  8014a9:	ff 75 f0             	pushl  -0x10(%ebp)
  8014ac:	ff 75 0c             	pushl  0xc(%ebp)
  8014af:	ff 75 08             	pushl  0x8(%ebp)
  8014b2:	e8 00 fb ff ff       	call   800fb7 <printnum>
  8014b7:	83 c4 20             	add    $0x20,%esp
			break;
  8014ba:	eb 46                	jmp    801502 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8014bc:	83 ec 08             	sub    $0x8,%esp
  8014bf:	ff 75 0c             	pushl  0xc(%ebp)
  8014c2:	53                   	push   %ebx
  8014c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c6:	ff d0                	call   *%eax
  8014c8:	83 c4 10             	add    $0x10,%esp
			break;
  8014cb:	eb 35                	jmp    801502 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8014cd:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  8014d4:	eb 2c                	jmp    801502 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8014d6:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  8014dd:	eb 23                	jmp    801502 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8014df:	83 ec 08             	sub    $0x8,%esp
  8014e2:	ff 75 0c             	pushl  0xc(%ebp)
  8014e5:	6a 25                	push   $0x25
  8014e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ea:	ff d0                	call   *%eax
  8014ec:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8014ef:	ff 4d 10             	decl   0x10(%ebp)
  8014f2:	eb 03                	jmp    8014f7 <vprintfmt+0x3c3>
  8014f4:	ff 4d 10             	decl   0x10(%ebp)
  8014f7:	8b 45 10             	mov    0x10(%ebp),%eax
  8014fa:	48                   	dec    %eax
  8014fb:	8a 00                	mov    (%eax),%al
  8014fd:	3c 25                	cmp    $0x25,%al
  8014ff:	75 f3                	jne    8014f4 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801501:	90                   	nop
		}
	}
  801502:	e9 35 fc ff ff       	jmp    80113c <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801507:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801508:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80150b:	5b                   	pop    %ebx
  80150c:	5e                   	pop    %esi
  80150d:	5d                   	pop    %ebp
  80150e:	c3                   	ret    

0080150f <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  80150f:	55                   	push   %ebp
  801510:	89 e5                	mov    %esp,%ebp
  801512:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  801515:	8d 45 10             	lea    0x10(%ebp),%eax
  801518:	83 c0 04             	add    $0x4,%eax
  80151b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  80151e:	8b 45 10             	mov    0x10(%ebp),%eax
  801521:	ff 75 f4             	pushl  -0xc(%ebp)
  801524:	50                   	push   %eax
  801525:	ff 75 0c             	pushl  0xc(%ebp)
  801528:	ff 75 08             	pushl  0x8(%ebp)
  80152b:	e8 04 fc ff ff       	call   801134 <vprintfmt>
  801530:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  801533:	90                   	nop
  801534:	c9                   	leave  
  801535:	c3                   	ret    

00801536 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  801536:	55                   	push   %ebp
  801537:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  801539:	8b 45 0c             	mov    0xc(%ebp),%eax
  80153c:	8b 40 08             	mov    0x8(%eax),%eax
  80153f:	8d 50 01             	lea    0x1(%eax),%edx
  801542:	8b 45 0c             	mov    0xc(%ebp),%eax
  801545:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  801548:	8b 45 0c             	mov    0xc(%ebp),%eax
  80154b:	8b 10                	mov    (%eax),%edx
  80154d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801550:	8b 40 04             	mov    0x4(%eax),%eax
  801553:	39 c2                	cmp    %eax,%edx
  801555:	73 12                	jae    801569 <sprintputch+0x33>
		*b->buf++ = ch;
  801557:	8b 45 0c             	mov    0xc(%ebp),%eax
  80155a:	8b 00                	mov    (%eax),%eax
  80155c:	8d 48 01             	lea    0x1(%eax),%ecx
  80155f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801562:	89 0a                	mov    %ecx,(%edx)
  801564:	8b 55 08             	mov    0x8(%ebp),%edx
  801567:	88 10                	mov    %dl,(%eax)
}
  801569:	90                   	nop
  80156a:	5d                   	pop    %ebp
  80156b:	c3                   	ret    

0080156c <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  80156c:	55                   	push   %ebp
  80156d:	89 e5                	mov    %esp,%ebp
  80156f:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  801572:	8b 45 08             	mov    0x8(%ebp),%eax
  801575:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801578:	8b 45 0c             	mov    0xc(%ebp),%eax
  80157b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80157e:	8b 45 08             	mov    0x8(%ebp),%eax
  801581:	01 d0                	add    %edx,%eax
  801583:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801586:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  80158d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801591:	74 06                	je     801599 <vsnprintf+0x2d>
  801593:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801597:	7f 07                	jg     8015a0 <vsnprintf+0x34>
		return -E_INVAL;
  801599:	b8 03 00 00 00       	mov    $0x3,%eax
  80159e:	eb 20                	jmp    8015c0 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8015a0:	ff 75 14             	pushl  0x14(%ebp)
  8015a3:	ff 75 10             	pushl  0x10(%ebp)
  8015a6:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8015a9:	50                   	push   %eax
  8015aa:	68 36 15 80 00       	push   $0x801536
  8015af:	e8 80 fb ff ff       	call   801134 <vprintfmt>
  8015b4:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8015b7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8015ba:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  8015bd:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8015c0:	c9                   	leave  
  8015c1:	c3                   	ret    

008015c2 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  8015c2:	55                   	push   %ebp
  8015c3:	89 e5                	mov    %esp,%ebp
  8015c5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  8015c8:	8d 45 10             	lea    0x10(%ebp),%eax
  8015cb:	83 c0 04             	add    $0x4,%eax
  8015ce:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  8015d1:	8b 45 10             	mov    0x10(%ebp),%eax
  8015d4:	ff 75 f4             	pushl  -0xc(%ebp)
  8015d7:	50                   	push   %eax
  8015d8:	ff 75 0c             	pushl  0xc(%ebp)
  8015db:	ff 75 08             	pushl  0x8(%ebp)
  8015de:	e8 89 ff ff ff       	call   80156c <vsnprintf>
  8015e3:	83 c4 10             	add    $0x10,%esp
  8015e6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8015e9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8015ec:	c9                   	leave  
  8015ed:	c3                   	ret    

008015ee <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8015ee:	55                   	push   %ebp
  8015ef:	89 e5                	mov    %esp,%ebp
  8015f1:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  8015f4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8015fb:	eb 06                	jmp    801603 <strlen+0x15>
		n++;
  8015fd:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801600:	ff 45 08             	incl   0x8(%ebp)
  801603:	8b 45 08             	mov    0x8(%ebp),%eax
  801606:	8a 00                	mov    (%eax),%al
  801608:	84 c0                	test   %al,%al
  80160a:	75 f1                	jne    8015fd <strlen+0xf>
		n++;
	return n;
  80160c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80160f:	c9                   	leave  
  801610:	c3                   	ret    

00801611 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801611:	55                   	push   %ebp
  801612:	89 e5                	mov    %esp,%ebp
  801614:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801617:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80161e:	eb 09                	jmp    801629 <strnlen+0x18>
		n++;
  801620:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801623:	ff 45 08             	incl   0x8(%ebp)
  801626:	ff 4d 0c             	decl   0xc(%ebp)
  801629:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80162d:	74 09                	je     801638 <strnlen+0x27>
  80162f:	8b 45 08             	mov    0x8(%ebp),%eax
  801632:	8a 00                	mov    (%eax),%al
  801634:	84 c0                	test   %al,%al
  801636:	75 e8                	jne    801620 <strnlen+0xf>
		n++;
	return n;
  801638:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80163b:	c9                   	leave  
  80163c:	c3                   	ret    

0080163d <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  80163d:	55                   	push   %ebp
  80163e:	89 e5                	mov    %esp,%ebp
  801640:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801643:	8b 45 08             	mov    0x8(%ebp),%eax
  801646:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  801649:	90                   	nop
  80164a:	8b 45 08             	mov    0x8(%ebp),%eax
  80164d:	8d 50 01             	lea    0x1(%eax),%edx
  801650:	89 55 08             	mov    %edx,0x8(%ebp)
  801653:	8b 55 0c             	mov    0xc(%ebp),%edx
  801656:	8d 4a 01             	lea    0x1(%edx),%ecx
  801659:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80165c:	8a 12                	mov    (%edx),%dl
  80165e:	88 10                	mov    %dl,(%eax)
  801660:	8a 00                	mov    (%eax),%al
  801662:	84 c0                	test   %al,%al
  801664:	75 e4                	jne    80164a <strcpy+0xd>
		/* do nothing */;
	return ret;
  801666:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801669:	c9                   	leave  
  80166a:	c3                   	ret    

0080166b <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  80166b:	55                   	push   %ebp
  80166c:	89 e5                	mov    %esp,%ebp
  80166e:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  801671:	8b 45 08             	mov    0x8(%ebp),%eax
  801674:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  801677:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80167e:	eb 1f                	jmp    80169f <strncpy+0x34>
		*dst++ = *src;
  801680:	8b 45 08             	mov    0x8(%ebp),%eax
  801683:	8d 50 01             	lea    0x1(%eax),%edx
  801686:	89 55 08             	mov    %edx,0x8(%ebp)
  801689:	8b 55 0c             	mov    0xc(%ebp),%edx
  80168c:	8a 12                	mov    (%edx),%dl
  80168e:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  801690:	8b 45 0c             	mov    0xc(%ebp),%eax
  801693:	8a 00                	mov    (%eax),%al
  801695:	84 c0                	test   %al,%al
  801697:	74 03                	je     80169c <strncpy+0x31>
			src++;
  801699:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  80169c:	ff 45 fc             	incl   -0x4(%ebp)
  80169f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016a2:	3b 45 10             	cmp    0x10(%ebp),%eax
  8016a5:	72 d9                	jb     801680 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8016a7:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8016aa:	c9                   	leave  
  8016ab:	c3                   	ret    

008016ac <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8016ac:	55                   	push   %ebp
  8016ad:	89 e5                	mov    %esp,%ebp
  8016af:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8016b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8016b5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  8016b8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016bc:	74 30                	je     8016ee <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8016be:	eb 16                	jmp    8016d6 <strlcpy+0x2a>
			*dst++ = *src++;
  8016c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c3:	8d 50 01             	lea    0x1(%eax),%edx
  8016c6:	89 55 08             	mov    %edx,0x8(%ebp)
  8016c9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016cc:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016cf:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8016d2:	8a 12                	mov    (%edx),%dl
  8016d4:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  8016d6:	ff 4d 10             	decl   0x10(%ebp)
  8016d9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016dd:	74 09                	je     8016e8 <strlcpy+0x3c>
  8016df:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016e2:	8a 00                	mov    (%eax),%al
  8016e4:	84 c0                	test   %al,%al
  8016e6:	75 d8                	jne    8016c0 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8016e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8016eb:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8016ee:	8b 55 08             	mov    0x8(%ebp),%edx
  8016f1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016f4:	29 c2                	sub    %eax,%edx
  8016f6:	89 d0                	mov    %edx,%eax
}
  8016f8:	c9                   	leave  
  8016f9:	c3                   	ret    

008016fa <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8016fa:	55                   	push   %ebp
  8016fb:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8016fd:	eb 06                	jmp    801705 <strcmp+0xb>
		p++, q++;
  8016ff:	ff 45 08             	incl   0x8(%ebp)
  801702:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801705:	8b 45 08             	mov    0x8(%ebp),%eax
  801708:	8a 00                	mov    (%eax),%al
  80170a:	84 c0                	test   %al,%al
  80170c:	74 0e                	je     80171c <strcmp+0x22>
  80170e:	8b 45 08             	mov    0x8(%ebp),%eax
  801711:	8a 10                	mov    (%eax),%dl
  801713:	8b 45 0c             	mov    0xc(%ebp),%eax
  801716:	8a 00                	mov    (%eax),%al
  801718:	38 c2                	cmp    %al,%dl
  80171a:	74 e3                	je     8016ff <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80171c:	8b 45 08             	mov    0x8(%ebp),%eax
  80171f:	8a 00                	mov    (%eax),%al
  801721:	0f b6 d0             	movzbl %al,%edx
  801724:	8b 45 0c             	mov    0xc(%ebp),%eax
  801727:	8a 00                	mov    (%eax),%al
  801729:	0f b6 c0             	movzbl %al,%eax
  80172c:	29 c2                	sub    %eax,%edx
  80172e:	89 d0                	mov    %edx,%eax
}
  801730:	5d                   	pop    %ebp
  801731:	c3                   	ret    

00801732 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801732:	55                   	push   %ebp
  801733:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801735:	eb 09                	jmp    801740 <strncmp+0xe>
		n--, p++, q++;
  801737:	ff 4d 10             	decl   0x10(%ebp)
  80173a:	ff 45 08             	incl   0x8(%ebp)
  80173d:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801740:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801744:	74 17                	je     80175d <strncmp+0x2b>
  801746:	8b 45 08             	mov    0x8(%ebp),%eax
  801749:	8a 00                	mov    (%eax),%al
  80174b:	84 c0                	test   %al,%al
  80174d:	74 0e                	je     80175d <strncmp+0x2b>
  80174f:	8b 45 08             	mov    0x8(%ebp),%eax
  801752:	8a 10                	mov    (%eax),%dl
  801754:	8b 45 0c             	mov    0xc(%ebp),%eax
  801757:	8a 00                	mov    (%eax),%al
  801759:	38 c2                	cmp    %al,%dl
  80175b:	74 da                	je     801737 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  80175d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801761:	75 07                	jne    80176a <strncmp+0x38>
		return 0;
  801763:	b8 00 00 00 00       	mov    $0x0,%eax
  801768:	eb 14                	jmp    80177e <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  80176a:	8b 45 08             	mov    0x8(%ebp),%eax
  80176d:	8a 00                	mov    (%eax),%al
  80176f:	0f b6 d0             	movzbl %al,%edx
  801772:	8b 45 0c             	mov    0xc(%ebp),%eax
  801775:	8a 00                	mov    (%eax),%al
  801777:	0f b6 c0             	movzbl %al,%eax
  80177a:	29 c2                	sub    %eax,%edx
  80177c:	89 d0                	mov    %edx,%eax
}
  80177e:	5d                   	pop    %ebp
  80177f:	c3                   	ret    

00801780 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801780:	55                   	push   %ebp
  801781:	89 e5                	mov    %esp,%ebp
  801783:	83 ec 04             	sub    $0x4,%esp
  801786:	8b 45 0c             	mov    0xc(%ebp),%eax
  801789:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80178c:	eb 12                	jmp    8017a0 <strchr+0x20>
		if (*s == c)
  80178e:	8b 45 08             	mov    0x8(%ebp),%eax
  801791:	8a 00                	mov    (%eax),%al
  801793:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801796:	75 05                	jne    80179d <strchr+0x1d>
			return (char *) s;
  801798:	8b 45 08             	mov    0x8(%ebp),%eax
  80179b:	eb 11                	jmp    8017ae <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80179d:	ff 45 08             	incl   0x8(%ebp)
  8017a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a3:	8a 00                	mov    (%eax),%al
  8017a5:	84 c0                	test   %al,%al
  8017a7:	75 e5                	jne    80178e <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8017a9:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8017ae:	c9                   	leave  
  8017af:	c3                   	ret    

008017b0 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8017b0:	55                   	push   %ebp
  8017b1:	89 e5                	mov    %esp,%ebp
  8017b3:	83 ec 04             	sub    $0x4,%esp
  8017b6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017b9:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8017bc:	eb 0d                	jmp    8017cb <strfind+0x1b>
		if (*s == c)
  8017be:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c1:	8a 00                	mov    (%eax),%al
  8017c3:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8017c6:	74 0e                	je     8017d6 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8017c8:	ff 45 08             	incl   0x8(%ebp)
  8017cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ce:	8a 00                	mov    (%eax),%al
  8017d0:	84 c0                	test   %al,%al
  8017d2:	75 ea                	jne    8017be <strfind+0xe>
  8017d4:	eb 01                	jmp    8017d7 <strfind+0x27>
		if (*s == c)
			break;
  8017d6:	90                   	nop
	return (char *) s;
  8017d7:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8017da:	c9                   	leave  
  8017db:	c3                   	ret    

008017dc <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8017dc:	55                   	push   %ebp
  8017dd:	89 e5                	mov    %esp,%ebp
  8017df:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8017e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8017e8:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8017ec:	76 63                	jbe    801851 <memset+0x75>
		uint64 data_block = c;
  8017ee:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017f1:	99                   	cltd   
  8017f2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8017f5:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8017f8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017fb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8017fe:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801802:	c1 e0 08             	shl    $0x8,%eax
  801805:	09 45 f0             	or     %eax,-0x10(%ebp)
  801808:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80180b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80180e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801811:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801815:	c1 e0 10             	shl    $0x10,%eax
  801818:	09 45 f0             	or     %eax,-0x10(%ebp)
  80181b:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80181e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801821:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801824:	89 c2                	mov    %eax,%edx
  801826:	b8 00 00 00 00       	mov    $0x0,%eax
  80182b:	09 45 f0             	or     %eax,-0x10(%ebp)
  80182e:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801831:	eb 18                	jmp    80184b <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801833:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801836:	8d 41 08             	lea    0x8(%ecx),%eax
  801839:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80183c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80183f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801842:	89 01                	mov    %eax,(%ecx)
  801844:	89 51 04             	mov    %edx,0x4(%ecx)
  801847:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80184b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80184f:	77 e2                	ja     801833 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801851:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801855:	74 23                	je     80187a <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801857:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80185a:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80185d:	eb 0e                	jmp    80186d <memset+0x91>
			*p8++ = (uint8)c;
  80185f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801862:	8d 50 01             	lea    0x1(%eax),%edx
  801865:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801868:	8b 55 0c             	mov    0xc(%ebp),%edx
  80186b:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80186d:	8b 45 10             	mov    0x10(%ebp),%eax
  801870:	8d 50 ff             	lea    -0x1(%eax),%edx
  801873:	89 55 10             	mov    %edx,0x10(%ebp)
  801876:	85 c0                	test   %eax,%eax
  801878:	75 e5                	jne    80185f <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80187a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80187d:	c9                   	leave  
  80187e:	c3                   	ret    

0080187f <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80187f:	55                   	push   %ebp
  801880:	89 e5                	mov    %esp,%ebp
  801882:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801885:	8b 45 0c             	mov    0xc(%ebp),%eax
  801888:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80188b:	8b 45 08             	mov    0x8(%ebp),%eax
  80188e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801891:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801895:	76 24                	jbe    8018bb <memcpy+0x3c>
		while(n >= 8){
  801897:	eb 1c                	jmp    8018b5 <memcpy+0x36>
			*d64 = *s64;
  801899:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80189c:	8b 50 04             	mov    0x4(%eax),%edx
  80189f:	8b 00                	mov    (%eax),%eax
  8018a1:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8018a4:	89 01                	mov    %eax,(%ecx)
  8018a6:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8018a9:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8018ad:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8018b1:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8018b5:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8018b9:	77 de                	ja     801899 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8018bb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018bf:	74 31                	je     8018f2 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8018c1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8018c4:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8018c7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018ca:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8018cd:	eb 16                	jmp    8018e5 <memcpy+0x66>
			*d8++ = *s8++;
  8018cf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018d2:	8d 50 01             	lea    0x1(%eax),%edx
  8018d5:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8018d8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8018db:	8d 4a 01             	lea    0x1(%edx),%ecx
  8018de:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8018e1:	8a 12                	mov    (%edx),%dl
  8018e3:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8018e5:	8b 45 10             	mov    0x10(%ebp),%eax
  8018e8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8018eb:	89 55 10             	mov    %edx,0x10(%ebp)
  8018ee:	85 c0                	test   %eax,%eax
  8018f0:	75 dd                	jne    8018cf <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8018f2:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8018f5:	c9                   	leave  
  8018f6:	c3                   	ret    

008018f7 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8018f7:	55                   	push   %ebp
  8018f8:	89 e5                	mov    %esp,%ebp
  8018fa:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8018fd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801900:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801903:	8b 45 08             	mov    0x8(%ebp),%eax
  801906:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801909:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80190c:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80190f:	73 50                	jae    801961 <memmove+0x6a>
  801911:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801914:	8b 45 10             	mov    0x10(%ebp),%eax
  801917:	01 d0                	add    %edx,%eax
  801919:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80191c:	76 43                	jbe    801961 <memmove+0x6a>
		s += n;
  80191e:	8b 45 10             	mov    0x10(%ebp),%eax
  801921:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801924:	8b 45 10             	mov    0x10(%ebp),%eax
  801927:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80192a:	eb 10                	jmp    80193c <memmove+0x45>
			*--d = *--s;
  80192c:	ff 4d f8             	decl   -0x8(%ebp)
  80192f:	ff 4d fc             	decl   -0x4(%ebp)
  801932:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801935:	8a 10                	mov    (%eax),%dl
  801937:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80193a:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80193c:	8b 45 10             	mov    0x10(%ebp),%eax
  80193f:	8d 50 ff             	lea    -0x1(%eax),%edx
  801942:	89 55 10             	mov    %edx,0x10(%ebp)
  801945:	85 c0                	test   %eax,%eax
  801947:	75 e3                	jne    80192c <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801949:	eb 23                	jmp    80196e <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80194b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80194e:	8d 50 01             	lea    0x1(%eax),%edx
  801951:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801954:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801957:	8d 4a 01             	lea    0x1(%edx),%ecx
  80195a:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80195d:	8a 12                	mov    (%edx),%dl
  80195f:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801961:	8b 45 10             	mov    0x10(%ebp),%eax
  801964:	8d 50 ff             	lea    -0x1(%eax),%edx
  801967:	89 55 10             	mov    %edx,0x10(%ebp)
  80196a:	85 c0                	test   %eax,%eax
  80196c:	75 dd                	jne    80194b <memmove+0x54>
			*d++ = *s++;

	return dst;
  80196e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801971:	c9                   	leave  
  801972:	c3                   	ret    

00801973 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801973:	55                   	push   %ebp
  801974:	89 e5                	mov    %esp,%ebp
  801976:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801979:	8b 45 08             	mov    0x8(%ebp),%eax
  80197c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80197f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801982:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801985:	eb 2a                	jmp    8019b1 <memcmp+0x3e>
		if (*s1 != *s2)
  801987:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80198a:	8a 10                	mov    (%eax),%dl
  80198c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80198f:	8a 00                	mov    (%eax),%al
  801991:	38 c2                	cmp    %al,%dl
  801993:	74 16                	je     8019ab <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801995:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801998:	8a 00                	mov    (%eax),%al
  80199a:	0f b6 d0             	movzbl %al,%edx
  80199d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019a0:	8a 00                	mov    (%eax),%al
  8019a2:	0f b6 c0             	movzbl %al,%eax
  8019a5:	29 c2                	sub    %eax,%edx
  8019a7:	89 d0                	mov    %edx,%eax
  8019a9:	eb 18                	jmp    8019c3 <memcmp+0x50>
		s1++, s2++;
  8019ab:	ff 45 fc             	incl   -0x4(%ebp)
  8019ae:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8019b1:	8b 45 10             	mov    0x10(%ebp),%eax
  8019b4:	8d 50 ff             	lea    -0x1(%eax),%edx
  8019b7:	89 55 10             	mov    %edx,0x10(%ebp)
  8019ba:	85 c0                	test   %eax,%eax
  8019bc:	75 c9                	jne    801987 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8019be:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8019c3:	c9                   	leave  
  8019c4:	c3                   	ret    

008019c5 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8019c5:	55                   	push   %ebp
  8019c6:	89 e5                	mov    %esp,%ebp
  8019c8:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8019cb:	8b 55 08             	mov    0x8(%ebp),%edx
  8019ce:	8b 45 10             	mov    0x10(%ebp),%eax
  8019d1:	01 d0                	add    %edx,%eax
  8019d3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8019d6:	eb 15                	jmp    8019ed <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8019d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8019db:	8a 00                	mov    (%eax),%al
  8019dd:	0f b6 d0             	movzbl %al,%edx
  8019e0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019e3:	0f b6 c0             	movzbl %al,%eax
  8019e6:	39 c2                	cmp    %eax,%edx
  8019e8:	74 0d                	je     8019f7 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8019ea:	ff 45 08             	incl   0x8(%ebp)
  8019ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8019f0:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8019f3:	72 e3                	jb     8019d8 <memfind+0x13>
  8019f5:	eb 01                	jmp    8019f8 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8019f7:	90                   	nop
	return (void *) s;
  8019f8:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8019fb:	c9                   	leave  
  8019fc:	c3                   	ret    

008019fd <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8019fd:	55                   	push   %ebp
  8019fe:	89 e5                	mov    %esp,%ebp
  801a00:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801a03:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801a0a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801a11:	eb 03                	jmp    801a16 <strtol+0x19>
		s++;
  801a13:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801a16:	8b 45 08             	mov    0x8(%ebp),%eax
  801a19:	8a 00                	mov    (%eax),%al
  801a1b:	3c 20                	cmp    $0x20,%al
  801a1d:	74 f4                	je     801a13 <strtol+0x16>
  801a1f:	8b 45 08             	mov    0x8(%ebp),%eax
  801a22:	8a 00                	mov    (%eax),%al
  801a24:	3c 09                	cmp    $0x9,%al
  801a26:	74 eb                	je     801a13 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801a28:	8b 45 08             	mov    0x8(%ebp),%eax
  801a2b:	8a 00                	mov    (%eax),%al
  801a2d:	3c 2b                	cmp    $0x2b,%al
  801a2f:	75 05                	jne    801a36 <strtol+0x39>
		s++;
  801a31:	ff 45 08             	incl   0x8(%ebp)
  801a34:	eb 13                	jmp    801a49 <strtol+0x4c>
	else if (*s == '-')
  801a36:	8b 45 08             	mov    0x8(%ebp),%eax
  801a39:	8a 00                	mov    (%eax),%al
  801a3b:	3c 2d                	cmp    $0x2d,%al
  801a3d:	75 0a                	jne    801a49 <strtol+0x4c>
		s++, neg = 1;
  801a3f:	ff 45 08             	incl   0x8(%ebp)
  801a42:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801a49:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801a4d:	74 06                	je     801a55 <strtol+0x58>
  801a4f:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801a53:	75 20                	jne    801a75 <strtol+0x78>
  801a55:	8b 45 08             	mov    0x8(%ebp),%eax
  801a58:	8a 00                	mov    (%eax),%al
  801a5a:	3c 30                	cmp    $0x30,%al
  801a5c:	75 17                	jne    801a75 <strtol+0x78>
  801a5e:	8b 45 08             	mov    0x8(%ebp),%eax
  801a61:	40                   	inc    %eax
  801a62:	8a 00                	mov    (%eax),%al
  801a64:	3c 78                	cmp    $0x78,%al
  801a66:	75 0d                	jne    801a75 <strtol+0x78>
		s += 2, base = 16;
  801a68:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801a6c:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801a73:	eb 28                	jmp    801a9d <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801a75:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801a79:	75 15                	jne    801a90 <strtol+0x93>
  801a7b:	8b 45 08             	mov    0x8(%ebp),%eax
  801a7e:	8a 00                	mov    (%eax),%al
  801a80:	3c 30                	cmp    $0x30,%al
  801a82:	75 0c                	jne    801a90 <strtol+0x93>
		s++, base = 8;
  801a84:	ff 45 08             	incl   0x8(%ebp)
  801a87:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801a8e:	eb 0d                	jmp    801a9d <strtol+0xa0>
	else if (base == 0)
  801a90:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801a94:	75 07                	jne    801a9d <strtol+0xa0>
		base = 10;
  801a96:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801a9d:	8b 45 08             	mov    0x8(%ebp),%eax
  801aa0:	8a 00                	mov    (%eax),%al
  801aa2:	3c 2f                	cmp    $0x2f,%al
  801aa4:	7e 19                	jle    801abf <strtol+0xc2>
  801aa6:	8b 45 08             	mov    0x8(%ebp),%eax
  801aa9:	8a 00                	mov    (%eax),%al
  801aab:	3c 39                	cmp    $0x39,%al
  801aad:	7f 10                	jg     801abf <strtol+0xc2>
			dig = *s - '0';
  801aaf:	8b 45 08             	mov    0x8(%ebp),%eax
  801ab2:	8a 00                	mov    (%eax),%al
  801ab4:	0f be c0             	movsbl %al,%eax
  801ab7:	83 e8 30             	sub    $0x30,%eax
  801aba:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801abd:	eb 42                	jmp    801b01 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801abf:	8b 45 08             	mov    0x8(%ebp),%eax
  801ac2:	8a 00                	mov    (%eax),%al
  801ac4:	3c 60                	cmp    $0x60,%al
  801ac6:	7e 19                	jle    801ae1 <strtol+0xe4>
  801ac8:	8b 45 08             	mov    0x8(%ebp),%eax
  801acb:	8a 00                	mov    (%eax),%al
  801acd:	3c 7a                	cmp    $0x7a,%al
  801acf:	7f 10                	jg     801ae1 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801ad1:	8b 45 08             	mov    0x8(%ebp),%eax
  801ad4:	8a 00                	mov    (%eax),%al
  801ad6:	0f be c0             	movsbl %al,%eax
  801ad9:	83 e8 57             	sub    $0x57,%eax
  801adc:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801adf:	eb 20                	jmp    801b01 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801ae1:	8b 45 08             	mov    0x8(%ebp),%eax
  801ae4:	8a 00                	mov    (%eax),%al
  801ae6:	3c 40                	cmp    $0x40,%al
  801ae8:	7e 39                	jle    801b23 <strtol+0x126>
  801aea:	8b 45 08             	mov    0x8(%ebp),%eax
  801aed:	8a 00                	mov    (%eax),%al
  801aef:	3c 5a                	cmp    $0x5a,%al
  801af1:	7f 30                	jg     801b23 <strtol+0x126>
			dig = *s - 'A' + 10;
  801af3:	8b 45 08             	mov    0x8(%ebp),%eax
  801af6:	8a 00                	mov    (%eax),%al
  801af8:	0f be c0             	movsbl %al,%eax
  801afb:	83 e8 37             	sub    $0x37,%eax
  801afe:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801b01:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b04:	3b 45 10             	cmp    0x10(%ebp),%eax
  801b07:	7d 19                	jge    801b22 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801b09:	ff 45 08             	incl   0x8(%ebp)
  801b0c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b0f:	0f af 45 10          	imul   0x10(%ebp),%eax
  801b13:	89 c2                	mov    %eax,%edx
  801b15:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b18:	01 d0                	add    %edx,%eax
  801b1a:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801b1d:	e9 7b ff ff ff       	jmp    801a9d <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801b22:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801b23:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801b27:	74 08                	je     801b31 <strtol+0x134>
		*endptr = (char *) s;
  801b29:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b2c:	8b 55 08             	mov    0x8(%ebp),%edx
  801b2f:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801b31:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801b35:	74 07                	je     801b3e <strtol+0x141>
  801b37:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b3a:	f7 d8                	neg    %eax
  801b3c:	eb 03                	jmp    801b41 <strtol+0x144>
  801b3e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801b41:	c9                   	leave  
  801b42:	c3                   	ret    

00801b43 <ltostr>:

void
ltostr(long value, char *str)
{
  801b43:	55                   	push   %ebp
  801b44:	89 e5                	mov    %esp,%ebp
  801b46:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801b49:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801b50:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801b57:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801b5b:	79 13                	jns    801b70 <ltostr+0x2d>
	{
		neg = 1;
  801b5d:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801b64:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b67:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801b6a:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801b6d:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801b70:	8b 45 08             	mov    0x8(%ebp),%eax
  801b73:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801b78:	99                   	cltd   
  801b79:	f7 f9                	idiv   %ecx
  801b7b:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801b7e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b81:	8d 50 01             	lea    0x1(%eax),%edx
  801b84:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801b87:	89 c2                	mov    %eax,%edx
  801b89:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b8c:	01 d0                	add    %edx,%eax
  801b8e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801b91:	83 c2 30             	add    $0x30,%edx
  801b94:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801b96:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801b99:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801b9e:	f7 e9                	imul   %ecx
  801ba0:	c1 fa 02             	sar    $0x2,%edx
  801ba3:	89 c8                	mov    %ecx,%eax
  801ba5:	c1 f8 1f             	sar    $0x1f,%eax
  801ba8:	29 c2                	sub    %eax,%edx
  801baa:	89 d0                	mov    %edx,%eax
  801bac:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801baf:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801bb3:	75 bb                	jne    801b70 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801bb5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801bbc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801bbf:	48                   	dec    %eax
  801bc0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801bc3:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801bc7:	74 3d                	je     801c06 <ltostr+0xc3>
		start = 1 ;
  801bc9:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801bd0:	eb 34                	jmp    801c06 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801bd2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801bd5:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bd8:	01 d0                	add    %edx,%eax
  801bda:	8a 00                	mov    (%eax),%al
  801bdc:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801bdf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801be2:	8b 45 0c             	mov    0xc(%ebp),%eax
  801be5:	01 c2                	add    %eax,%edx
  801be7:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801bea:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bed:	01 c8                	add    %ecx,%eax
  801bef:	8a 00                	mov    (%eax),%al
  801bf1:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801bf3:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801bf6:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bf9:	01 c2                	add    %eax,%edx
  801bfb:	8a 45 eb             	mov    -0x15(%ebp),%al
  801bfe:	88 02                	mov    %al,(%edx)
		start++ ;
  801c00:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801c03:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801c06:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c09:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801c0c:	7c c4                	jl     801bd2 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801c0e:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801c11:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c14:	01 d0                	add    %edx,%eax
  801c16:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801c19:	90                   	nop
  801c1a:	c9                   	leave  
  801c1b:	c3                   	ret    

00801c1c <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801c1c:	55                   	push   %ebp
  801c1d:	89 e5                	mov    %esp,%ebp
  801c1f:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801c22:	ff 75 08             	pushl  0x8(%ebp)
  801c25:	e8 c4 f9 ff ff       	call   8015ee <strlen>
  801c2a:	83 c4 04             	add    $0x4,%esp
  801c2d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801c30:	ff 75 0c             	pushl  0xc(%ebp)
  801c33:	e8 b6 f9 ff ff       	call   8015ee <strlen>
  801c38:	83 c4 04             	add    $0x4,%esp
  801c3b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801c3e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801c45:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801c4c:	eb 17                	jmp    801c65 <strcconcat+0x49>
		final[s] = str1[s] ;
  801c4e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c51:	8b 45 10             	mov    0x10(%ebp),%eax
  801c54:	01 c2                	add    %eax,%edx
  801c56:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801c59:	8b 45 08             	mov    0x8(%ebp),%eax
  801c5c:	01 c8                	add    %ecx,%eax
  801c5e:	8a 00                	mov    (%eax),%al
  801c60:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801c62:	ff 45 fc             	incl   -0x4(%ebp)
  801c65:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c68:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801c6b:	7c e1                	jl     801c4e <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801c6d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801c74:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801c7b:	eb 1f                	jmp    801c9c <strcconcat+0x80>
		final[s++] = str2[i] ;
  801c7d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c80:	8d 50 01             	lea    0x1(%eax),%edx
  801c83:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801c86:	89 c2                	mov    %eax,%edx
  801c88:	8b 45 10             	mov    0x10(%ebp),%eax
  801c8b:	01 c2                	add    %eax,%edx
  801c8d:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801c90:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c93:	01 c8                	add    %ecx,%eax
  801c95:	8a 00                	mov    (%eax),%al
  801c97:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801c99:	ff 45 f8             	incl   -0x8(%ebp)
  801c9c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801c9f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801ca2:	7c d9                	jl     801c7d <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801ca4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801ca7:	8b 45 10             	mov    0x10(%ebp),%eax
  801caa:	01 d0                	add    %edx,%eax
  801cac:	c6 00 00             	movb   $0x0,(%eax)
}
  801caf:	90                   	nop
  801cb0:	c9                   	leave  
  801cb1:	c3                   	ret    

00801cb2 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801cb2:	55                   	push   %ebp
  801cb3:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801cb5:	8b 45 14             	mov    0x14(%ebp),%eax
  801cb8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801cbe:	8b 45 14             	mov    0x14(%ebp),%eax
  801cc1:	8b 00                	mov    (%eax),%eax
  801cc3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801cca:	8b 45 10             	mov    0x10(%ebp),%eax
  801ccd:	01 d0                	add    %edx,%eax
  801ccf:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801cd5:	eb 0c                	jmp    801ce3 <strsplit+0x31>
			*string++ = 0;
  801cd7:	8b 45 08             	mov    0x8(%ebp),%eax
  801cda:	8d 50 01             	lea    0x1(%eax),%edx
  801cdd:	89 55 08             	mov    %edx,0x8(%ebp)
  801ce0:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801ce3:	8b 45 08             	mov    0x8(%ebp),%eax
  801ce6:	8a 00                	mov    (%eax),%al
  801ce8:	84 c0                	test   %al,%al
  801cea:	74 18                	je     801d04 <strsplit+0x52>
  801cec:	8b 45 08             	mov    0x8(%ebp),%eax
  801cef:	8a 00                	mov    (%eax),%al
  801cf1:	0f be c0             	movsbl %al,%eax
  801cf4:	50                   	push   %eax
  801cf5:	ff 75 0c             	pushl  0xc(%ebp)
  801cf8:	e8 83 fa ff ff       	call   801780 <strchr>
  801cfd:	83 c4 08             	add    $0x8,%esp
  801d00:	85 c0                	test   %eax,%eax
  801d02:	75 d3                	jne    801cd7 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801d04:	8b 45 08             	mov    0x8(%ebp),%eax
  801d07:	8a 00                	mov    (%eax),%al
  801d09:	84 c0                	test   %al,%al
  801d0b:	74 5a                	je     801d67 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801d0d:	8b 45 14             	mov    0x14(%ebp),%eax
  801d10:	8b 00                	mov    (%eax),%eax
  801d12:	83 f8 0f             	cmp    $0xf,%eax
  801d15:	75 07                	jne    801d1e <strsplit+0x6c>
		{
			return 0;
  801d17:	b8 00 00 00 00       	mov    $0x0,%eax
  801d1c:	eb 66                	jmp    801d84 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801d1e:	8b 45 14             	mov    0x14(%ebp),%eax
  801d21:	8b 00                	mov    (%eax),%eax
  801d23:	8d 48 01             	lea    0x1(%eax),%ecx
  801d26:	8b 55 14             	mov    0x14(%ebp),%edx
  801d29:	89 0a                	mov    %ecx,(%edx)
  801d2b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801d32:	8b 45 10             	mov    0x10(%ebp),%eax
  801d35:	01 c2                	add    %eax,%edx
  801d37:	8b 45 08             	mov    0x8(%ebp),%eax
  801d3a:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801d3c:	eb 03                	jmp    801d41 <strsplit+0x8f>
			string++;
  801d3e:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801d41:	8b 45 08             	mov    0x8(%ebp),%eax
  801d44:	8a 00                	mov    (%eax),%al
  801d46:	84 c0                	test   %al,%al
  801d48:	74 8b                	je     801cd5 <strsplit+0x23>
  801d4a:	8b 45 08             	mov    0x8(%ebp),%eax
  801d4d:	8a 00                	mov    (%eax),%al
  801d4f:	0f be c0             	movsbl %al,%eax
  801d52:	50                   	push   %eax
  801d53:	ff 75 0c             	pushl  0xc(%ebp)
  801d56:	e8 25 fa ff ff       	call   801780 <strchr>
  801d5b:	83 c4 08             	add    $0x8,%esp
  801d5e:	85 c0                	test   %eax,%eax
  801d60:	74 dc                	je     801d3e <strsplit+0x8c>
			string++;
	}
  801d62:	e9 6e ff ff ff       	jmp    801cd5 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801d67:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801d68:	8b 45 14             	mov    0x14(%ebp),%eax
  801d6b:	8b 00                	mov    (%eax),%eax
  801d6d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801d74:	8b 45 10             	mov    0x10(%ebp),%eax
  801d77:	01 d0                	add    %edx,%eax
  801d79:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801d7f:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801d84:	c9                   	leave  
  801d85:	c3                   	ret    

00801d86 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801d86:	55                   	push   %ebp
  801d87:	89 e5                	mov    %esp,%ebp
  801d89:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801d8c:	8b 45 08             	mov    0x8(%ebp),%eax
  801d8f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801d92:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801d99:	eb 4a                	jmp    801de5 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801d9b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801d9e:	8b 45 08             	mov    0x8(%ebp),%eax
  801da1:	01 c2                	add    %eax,%edx
  801da3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801da6:	8b 45 0c             	mov    0xc(%ebp),%eax
  801da9:	01 c8                	add    %ecx,%eax
  801dab:	8a 00                	mov    (%eax),%al
  801dad:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801daf:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801db2:	8b 45 0c             	mov    0xc(%ebp),%eax
  801db5:	01 d0                	add    %edx,%eax
  801db7:	8a 00                	mov    (%eax),%al
  801db9:	3c 40                	cmp    $0x40,%al
  801dbb:	7e 25                	jle    801de2 <str2lower+0x5c>
  801dbd:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801dc0:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dc3:	01 d0                	add    %edx,%eax
  801dc5:	8a 00                	mov    (%eax),%al
  801dc7:	3c 5a                	cmp    $0x5a,%al
  801dc9:	7f 17                	jg     801de2 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801dcb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801dce:	8b 45 08             	mov    0x8(%ebp),%eax
  801dd1:	01 d0                	add    %edx,%eax
  801dd3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801dd6:	8b 55 08             	mov    0x8(%ebp),%edx
  801dd9:	01 ca                	add    %ecx,%edx
  801ddb:	8a 12                	mov    (%edx),%dl
  801ddd:	83 c2 20             	add    $0x20,%edx
  801de0:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801de2:	ff 45 fc             	incl   -0x4(%ebp)
  801de5:	ff 75 0c             	pushl  0xc(%ebp)
  801de8:	e8 01 f8 ff ff       	call   8015ee <strlen>
  801ded:	83 c4 04             	add    $0x4,%esp
  801df0:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801df3:	7f a6                	jg     801d9b <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801df5:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801df8:	c9                   	leave  
  801df9:	c3                   	ret    

00801dfa <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801dfa:	55                   	push   %ebp
  801dfb:	89 e5                	mov    %esp,%ebp
  801dfd:	57                   	push   %edi
  801dfe:	56                   	push   %esi
  801dff:	53                   	push   %ebx
  801e00:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801e03:	8b 45 08             	mov    0x8(%ebp),%eax
  801e06:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e09:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e0c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e0f:	8b 7d 18             	mov    0x18(%ebp),%edi
  801e12:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801e15:	cd 30                	int    $0x30
  801e17:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801e1a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801e1d:	83 c4 10             	add    $0x10,%esp
  801e20:	5b                   	pop    %ebx
  801e21:	5e                   	pop    %esi
  801e22:	5f                   	pop    %edi
  801e23:	5d                   	pop    %ebp
  801e24:	c3                   	ret    

00801e25 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801e25:	55                   	push   %ebp
  801e26:	89 e5                	mov    %esp,%ebp
  801e28:	83 ec 04             	sub    $0x4,%esp
  801e2b:	8b 45 10             	mov    0x10(%ebp),%eax
  801e2e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801e31:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801e34:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801e38:	8b 45 08             	mov    0x8(%ebp),%eax
  801e3b:	6a 00                	push   $0x0
  801e3d:	51                   	push   %ecx
  801e3e:	52                   	push   %edx
  801e3f:	ff 75 0c             	pushl  0xc(%ebp)
  801e42:	50                   	push   %eax
  801e43:	6a 00                	push   $0x0
  801e45:	e8 b0 ff ff ff       	call   801dfa <syscall>
  801e4a:	83 c4 18             	add    $0x18,%esp
}
  801e4d:	90                   	nop
  801e4e:	c9                   	leave  
  801e4f:	c3                   	ret    

00801e50 <sys_cgetc>:

int
sys_cgetc(void)
{
  801e50:	55                   	push   %ebp
  801e51:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801e53:	6a 00                	push   $0x0
  801e55:	6a 00                	push   $0x0
  801e57:	6a 00                	push   $0x0
  801e59:	6a 00                	push   $0x0
  801e5b:	6a 00                	push   $0x0
  801e5d:	6a 02                	push   $0x2
  801e5f:	e8 96 ff ff ff       	call   801dfa <syscall>
  801e64:	83 c4 18             	add    $0x18,%esp
}
  801e67:	c9                   	leave  
  801e68:	c3                   	ret    

00801e69 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801e69:	55                   	push   %ebp
  801e6a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801e6c:	6a 00                	push   $0x0
  801e6e:	6a 00                	push   $0x0
  801e70:	6a 00                	push   $0x0
  801e72:	6a 00                	push   $0x0
  801e74:	6a 00                	push   $0x0
  801e76:	6a 03                	push   $0x3
  801e78:	e8 7d ff ff ff       	call   801dfa <syscall>
  801e7d:	83 c4 18             	add    $0x18,%esp
}
  801e80:	90                   	nop
  801e81:	c9                   	leave  
  801e82:	c3                   	ret    

00801e83 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801e83:	55                   	push   %ebp
  801e84:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801e86:	6a 00                	push   $0x0
  801e88:	6a 00                	push   $0x0
  801e8a:	6a 00                	push   $0x0
  801e8c:	6a 00                	push   $0x0
  801e8e:	6a 00                	push   $0x0
  801e90:	6a 04                	push   $0x4
  801e92:	e8 63 ff ff ff       	call   801dfa <syscall>
  801e97:	83 c4 18             	add    $0x18,%esp
}
  801e9a:	90                   	nop
  801e9b:	c9                   	leave  
  801e9c:	c3                   	ret    

00801e9d <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801e9d:	55                   	push   %ebp
  801e9e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801ea0:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ea3:	8b 45 08             	mov    0x8(%ebp),%eax
  801ea6:	6a 00                	push   $0x0
  801ea8:	6a 00                	push   $0x0
  801eaa:	6a 00                	push   $0x0
  801eac:	52                   	push   %edx
  801ead:	50                   	push   %eax
  801eae:	6a 08                	push   $0x8
  801eb0:	e8 45 ff ff ff       	call   801dfa <syscall>
  801eb5:	83 c4 18             	add    $0x18,%esp
}
  801eb8:	c9                   	leave  
  801eb9:	c3                   	ret    

00801eba <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801eba:	55                   	push   %ebp
  801ebb:	89 e5                	mov    %esp,%ebp
  801ebd:	56                   	push   %esi
  801ebe:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801ebf:	8b 75 18             	mov    0x18(%ebp),%esi
  801ec2:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801ec5:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801ec8:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ecb:	8b 45 08             	mov    0x8(%ebp),%eax
  801ece:	56                   	push   %esi
  801ecf:	53                   	push   %ebx
  801ed0:	51                   	push   %ecx
  801ed1:	52                   	push   %edx
  801ed2:	50                   	push   %eax
  801ed3:	6a 09                	push   $0x9
  801ed5:	e8 20 ff ff ff       	call   801dfa <syscall>
  801eda:	83 c4 18             	add    $0x18,%esp
}
  801edd:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801ee0:	5b                   	pop    %ebx
  801ee1:	5e                   	pop    %esi
  801ee2:	5d                   	pop    %ebp
  801ee3:	c3                   	ret    

00801ee4 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801ee4:	55                   	push   %ebp
  801ee5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801ee7:	6a 00                	push   $0x0
  801ee9:	6a 00                	push   $0x0
  801eeb:	6a 00                	push   $0x0
  801eed:	6a 00                	push   $0x0
  801eef:	ff 75 08             	pushl  0x8(%ebp)
  801ef2:	6a 0a                	push   $0xa
  801ef4:	e8 01 ff ff ff       	call   801dfa <syscall>
  801ef9:	83 c4 18             	add    $0x18,%esp
}
  801efc:	c9                   	leave  
  801efd:	c3                   	ret    

00801efe <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801efe:	55                   	push   %ebp
  801eff:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801f01:	6a 00                	push   $0x0
  801f03:	6a 00                	push   $0x0
  801f05:	6a 00                	push   $0x0
  801f07:	ff 75 0c             	pushl  0xc(%ebp)
  801f0a:	ff 75 08             	pushl  0x8(%ebp)
  801f0d:	6a 0b                	push   $0xb
  801f0f:	e8 e6 fe ff ff       	call   801dfa <syscall>
  801f14:	83 c4 18             	add    $0x18,%esp
}
  801f17:	c9                   	leave  
  801f18:	c3                   	ret    

00801f19 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801f19:	55                   	push   %ebp
  801f1a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801f1c:	6a 00                	push   $0x0
  801f1e:	6a 00                	push   $0x0
  801f20:	6a 00                	push   $0x0
  801f22:	6a 00                	push   $0x0
  801f24:	6a 00                	push   $0x0
  801f26:	6a 0c                	push   $0xc
  801f28:	e8 cd fe ff ff       	call   801dfa <syscall>
  801f2d:	83 c4 18             	add    $0x18,%esp
}
  801f30:	c9                   	leave  
  801f31:	c3                   	ret    

00801f32 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801f32:	55                   	push   %ebp
  801f33:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801f35:	6a 00                	push   $0x0
  801f37:	6a 00                	push   $0x0
  801f39:	6a 00                	push   $0x0
  801f3b:	6a 00                	push   $0x0
  801f3d:	6a 00                	push   $0x0
  801f3f:	6a 0d                	push   $0xd
  801f41:	e8 b4 fe ff ff       	call   801dfa <syscall>
  801f46:	83 c4 18             	add    $0x18,%esp
}
  801f49:	c9                   	leave  
  801f4a:	c3                   	ret    

00801f4b <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801f4b:	55                   	push   %ebp
  801f4c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801f4e:	6a 00                	push   $0x0
  801f50:	6a 00                	push   $0x0
  801f52:	6a 00                	push   $0x0
  801f54:	6a 00                	push   $0x0
  801f56:	6a 00                	push   $0x0
  801f58:	6a 0e                	push   $0xe
  801f5a:	e8 9b fe ff ff       	call   801dfa <syscall>
  801f5f:	83 c4 18             	add    $0x18,%esp
}
  801f62:	c9                   	leave  
  801f63:	c3                   	ret    

00801f64 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801f64:	55                   	push   %ebp
  801f65:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801f67:	6a 00                	push   $0x0
  801f69:	6a 00                	push   $0x0
  801f6b:	6a 00                	push   $0x0
  801f6d:	6a 00                	push   $0x0
  801f6f:	6a 00                	push   $0x0
  801f71:	6a 0f                	push   $0xf
  801f73:	e8 82 fe ff ff       	call   801dfa <syscall>
  801f78:	83 c4 18             	add    $0x18,%esp
}
  801f7b:	c9                   	leave  
  801f7c:	c3                   	ret    

00801f7d <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801f7d:	55                   	push   %ebp
  801f7e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801f80:	6a 00                	push   $0x0
  801f82:	6a 00                	push   $0x0
  801f84:	6a 00                	push   $0x0
  801f86:	6a 00                	push   $0x0
  801f88:	ff 75 08             	pushl  0x8(%ebp)
  801f8b:	6a 10                	push   $0x10
  801f8d:	e8 68 fe ff ff       	call   801dfa <syscall>
  801f92:	83 c4 18             	add    $0x18,%esp
}
  801f95:	c9                   	leave  
  801f96:	c3                   	ret    

00801f97 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801f97:	55                   	push   %ebp
  801f98:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801f9a:	6a 00                	push   $0x0
  801f9c:	6a 00                	push   $0x0
  801f9e:	6a 00                	push   $0x0
  801fa0:	6a 00                	push   $0x0
  801fa2:	6a 00                	push   $0x0
  801fa4:	6a 11                	push   $0x11
  801fa6:	e8 4f fe ff ff       	call   801dfa <syscall>
  801fab:	83 c4 18             	add    $0x18,%esp
}
  801fae:	90                   	nop
  801faf:	c9                   	leave  
  801fb0:	c3                   	ret    

00801fb1 <sys_cputc>:

void
sys_cputc(const char c)
{
  801fb1:	55                   	push   %ebp
  801fb2:	89 e5                	mov    %esp,%ebp
  801fb4:	83 ec 04             	sub    $0x4,%esp
  801fb7:	8b 45 08             	mov    0x8(%ebp),%eax
  801fba:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801fbd:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801fc1:	6a 00                	push   $0x0
  801fc3:	6a 00                	push   $0x0
  801fc5:	6a 00                	push   $0x0
  801fc7:	6a 00                	push   $0x0
  801fc9:	50                   	push   %eax
  801fca:	6a 01                	push   $0x1
  801fcc:	e8 29 fe ff ff       	call   801dfa <syscall>
  801fd1:	83 c4 18             	add    $0x18,%esp
}
  801fd4:	90                   	nop
  801fd5:	c9                   	leave  
  801fd6:	c3                   	ret    

00801fd7 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801fd7:	55                   	push   %ebp
  801fd8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801fda:	6a 00                	push   $0x0
  801fdc:	6a 00                	push   $0x0
  801fde:	6a 00                	push   $0x0
  801fe0:	6a 00                	push   $0x0
  801fe2:	6a 00                	push   $0x0
  801fe4:	6a 14                	push   $0x14
  801fe6:	e8 0f fe ff ff       	call   801dfa <syscall>
  801feb:	83 c4 18             	add    $0x18,%esp
}
  801fee:	90                   	nop
  801fef:	c9                   	leave  
  801ff0:	c3                   	ret    

00801ff1 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801ff1:	55                   	push   %ebp
  801ff2:	89 e5                	mov    %esp,%ebp
  801ff4:	83 ec 04             	sub    $0x4,%esp
  801ff7:	8b 45 10             	mov    0x10(%ebp),%eax
  801ffa:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801ffd:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802000:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802004:	8b 45 08             	mov    0x8(%ebp),%eax
  802007:	6a 00                	push   $0x0
  802009:	51                   	push   %ecx
  80200a:	52                   	push   %edx
  80200b:	ff 75 0c             	pushl  0xc(%ebp)
  80200e:	50                   	push   %eax
  80200f:	6a 15                	push   $0x15
  802011:	e8 e4 fd ff ff       	call   801dfa <syscall>
  802016:	83 c4 18             	add    $0x18,%esp
}
  802019:	c9                   	leave  
  80201a:	c3                   	ret    

0080201b <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80201b:	55                   	push   %ebp
  80201c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80201e:	8b 55 10             	mov    0x10(%ebp),%edx
  802021:	8b 45 0c             	mov    0xc(%ebp),%eax
  802024:	6a 00                	push   $0x0
  802026:	6a 00                	push   $0x0
  802028:	52                   	push   %edx
  802029:	50                   	push   %eax
  80202a:	ff 75 08             	pushl  0x8(%ebp)
  80202d:	6a 16                	push   $0x16
  80202f:	e8 c6 fd ff ff       	call   801dfa <syscall>
  802034:	83 c4 18             	add    $0x18,%esp
}
  802037:	c9                   	leave  
  802038:	c3                   	ret    

00802039 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802039:	55                   	push   %ebp
  80203a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80203c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80203f:	8b 45 08             	mov    0x8(%ebp),%eax
  802042:	6a 00                	push   $0x0
  802044:	6a 00                	push   $0x0
  802046:	6a 00                	push   $0x0
  802048:	52                   	push   %edx
  802049:	50                   	push   %eax
  80204a:	6a 17                	push   $0x17
  80204c:	e8 a9 fd ff ff       	call   801dfa <syscall>
  802051:	83 c4 18             	add    $0x18,%esp
}
  802054:	c9                   	leave  
  802055:	c3                   	ret    

00802056 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802056:	55                   	push   %ebp
  802057:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802059:	8b 55 0c             	mov    0xc(%ebp),%edx
  80205c:	8b 45 08             	mov    0x8(%ebp),%eax
  80205f:	6a 00                	push   $0x0
  802061:	6a 00                	push   $0x0
  802063:	6a 00                	push   $0x0
  802065:	52                   	push   %edx
  802066:	50                   	push   %eax
  802067:	6a 18                	push   $0x18
  802069:	e8 8c fd ff ff       	call   801dfa <syscall>
  80206e:	83 c4 18             	add    $0x18,%esp
}
  802071:	c9                   	leave  
  802072:	c3                   	ret    

00802073 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802073:	55                   	push   %ebp
  802074:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802076:	8b 45 08             	mov    0x8(%ebp),%eax
  802079:	6a 00                	push   $0x0
  80207b:	ff 75 14             	pushl  0x14(%ebp)
  80207e:	ff 75 10             	pushl  0x10(%ebp)
  802081:	ff 75 0c             	pushl  0xc(%ebp)
  802084:	50                   	push   %eax
  802085:	6a 19                	push   $0x19
  802087:	e8 6e fd ff ff       	call   801dfa <syscall>
  80208c:	83 c4 18             	add    $0x18,%esp
}
  80208f:	c9                   	leave  
  802090:	c3                   	ret    

00802091 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802091:	55                   	push   %ebp
  802092:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802094:	8b 45 08             	mov    0x8(%ebp),%eax
  802097:	6a 00                	push   $0x0
  802099:	6a 00                	push   $0x0
  80209b:	6a 00                	push   $0x0
  80209d:	6a 00                	push   $0x0
  80209f:	50                   	push   %eax
  8020a0:	6a 1a                	push   $0x1a
  8020a2:	e8 53 fd ff ff       	call   801dfa <syscall>
  8020a7:	83 c4 18             	add    $0x18,%esp
}
  8020aa:	90                   	nop
  8020ab:	c9                   	leave  
  8020ac:	c3                   	ret    

008020ad <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8020ad:	55                   	push   %ebp
  8020ae:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8020b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8020b3:	6a 00                	push   $0x0
  8020b5:	6a 00                	push   $0x0
  8020b7:	6a 00                	push   $0x0
  8020b9:	6a 00                	push   $0x0
  8020bb:	50                   	push   %eax
  8020bc:	6a 1b                	push   $0x1b
  8020be:	e8 37 fd ff ff       	call   801dfa <syscall>
  8020c3:	83 c4 18             	add    $0x18,%esp
}
  8020c6:	c9                   	leave  
  8020c7:	c3                   	ret    

008020c8 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8020c8:	55                   	push   %ebp
  8020c9:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8020cb:	6a 00                	push   $0x0
  8020cd:	6a 00                	push   $0x0
  8020cf:	6a 00                	push   $0x0
  8020d1:	6a 00                	push   $0x0
  8020d3:	6a 00                	push   $0x0
  8020d5:	6a 05                	push   $0x5
  8020d7:	e8 1e fd ff ff       	call   801dfa <syscall>
  8020dc:	83 c4 18             	add    $0x18,%esp
}
  8020df:	c9                   	leave  
  8020e0:	c3                   	ret    

008020e1 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8020e1:	55                   	push   %ebp
  8020e2:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8020e4:	6a 00                	push   $0x0
  8020e6:	6a 00                	push   $0x0
  8020e8:	6a 00                	push   $0x0
  8020ea:	6a 00                	push   $0x0
  8020ec:	6a 00                	push   $0x0
  8020ee:	6a 06                	push   $0x6
  8020f0:	e8 05 fd ff ff       	call   801dfa <syscall>
  8020f5:	83 c4 18             	add    $0x18,%esp
}
  8020f8:	c9                   	leave  
  8020f9:	c3                   	ret    

008020fa <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8020fa:	55                   	push   %ebp
  8020fb:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8020fd:	6a 00                	push   $0x0
  8020ff:	6a 00                	push   $0x0
  802101:	6a 00                	push   $0x0
  802103:	6a 00                	push   $0x0
  802105:	6a 00                	push   $0x0
  802107:	6a 07                	push   $0x7
  802109:	e8 ec fc ff ff       	call   801dfa <syscall>
  80210e:	83 c4 18             	add    $0x18,%esp
}
  802111:	c9                   	leave  
  802112:	c3                   	ret    

00802113 <sys_exit_env>:


void sys_exit_env(void)
{
  802113:	55                   	push   %ebp
  802114:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802116:	6a 00                	push   $0x0
  802118:	6a 00                	push   $0x0
  80211a:	6a 00                	push   $0x0
  80211c:	6a 00                	push   $0x0
  80211e:	6a 00                	push   $0x0
  802120:	6a 1c                	push   $0x1c
  802122:	e8 d3 fc ff ff       	call   801dfa <syscall>
  802127:	83 c4 18             	add    $0x18,%esp
}
  80212a:	90                   	nop
  80212b:	c9                   	leave  
  80212c:	c3                   	ret    

0080212d <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80212d:	55                   	push   %ebp
  80212e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802130:	6a 00                	push   $0x0
  802132:	6a 00                	push   $0x0
  802134:	ff 75 10             	pushl  0x10(%ebp)
  802137:	ff 75 0c             	pushl  0xc(%ebp)
  80213a:	ff 75 08             	pushl  0x8(%ebp)
  80213d:	6a 13                	push   $0x13
  80213f:	e8 b6 fc ff ff       	call   801dfa <syscall>
  802144:	83 c4 18             	add    $0x18,%esp
	return ;
  802147:	90                   	nop
}
  802148:	c9                   	leave  
  802149:	c3                   	ret    

0080214a <sys_rcr2>:
uint32 sys_rcr2()
{
  80214a:	55                   	push   %ebp
  80214b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80214d:	6a 00                	push   $0x0
  80214f:	6a 00                	push   $0x0
  802151:	6a 00                	push   $0x0
  802153:	6a 00                	push   $0x0
  802155:	6a 00                	push   $0x0
  802157:	6a 1e                	push   $0x1e
  802159:	e8 9c fc ff ff       	call   801dfa <syscall>
  80215e:	83 c4 18             	add    $0x18,%esp
}
  802161:	c9                   	leave  
  802162:	c3                   	ret    

00802163 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802163:	55                   	push   %ebp
  802164:	89 e5                	mov    %esp,%ebp
  802166:	83 ec 04             	sub    $0x4,%esp
  802169:	8b 45 08             	mov    0x8(%ebp),%eax
  80216c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80216f:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802173:	6a 00                	push   $0x0
  802175:	6a 00                	push   $0x0
  802177:	6a 00                	push   $0x0
  802179:	6a 00                	push   $0x0
  80217b:	50                   	push   %eax
  80217c:	6a 1f                	push   $0x1f
  80217e:	e8 77 fc ff ff       	call   801dfa <syscall>
  802183:	83 c4 18             	add    $0x18,%esp
	return ;
  802186:	90                   	nop
}
  802187:	c9                   	leave  
  802188:	c3                   	ret    

00802189 <rsttst>:
void rsttst()
{
  802189:	55                   	push   %ebp
  80218a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80218c:	6a 00                	push   $0x0
  80218e:	6a 00                	push   $0x0
  802190:	6a 00                	push   $0x0
  802192:	6a 00                	push   $0x0
  802194:	6a 00                	push   $0x0
  802196:	6a 21                	push   $0x21
  802198:	e8 5d fc ff ff       	call   801dfa <syscall>
  80219d:	83 c4 18             	add    $0x18,%esp
	return ;
  8021a0:	90                   	nop
}
  8021a1:	c9                   	leave  
  8021a2:	c3                   	ret    

008021a3 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8021a3:	55                   	push   %ebp
  8021a4:	89 e5                	mov    %esp,%ebp
  8021a6:	83 ec 04             	sub    $0x4,%esp
  8021a9:	8b 45 14             	mov    0x14(%ebp),%eax
  8021ac:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8021af:	8b 55 18             	mov    0x18(%ebp),%edx
  8021b2:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8021b6:	52                   	push   %edx
  8021b7:	50                   	push   %eax
  8021b8:	ff 75 10             	pushl  0x10(%ebp)
  8021bb:	ff 75 0c             	pushl  0xc(%ebp)
  8021be:	ff 75 08             	pushl  0x8(%ebp)
  8021c1:	6a 20                	push   $0x20
  8021c3:	e8 32 fc ff ff       	call   801dfa <syscall>
  8021c8:	83 c4 18             	add    $0x18,%esp
	return ;
  8021cb:	90                   	nop
}
  8021cc:	c9                   	leave  
  8021cd:	c3                   	ret    

008021ce <chktst>:
void chktst(uint32 n)
{
  8021ce:	55                   	push   %ebp
  8021cf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8021d1:	6a 00                	push   $0x0
  8021d3:	6a 00                	push   $0x0
  8021d5:	6a 00                	push   $0x0
  8021d7:	6a 00                	push   $0x0
  8021d9:	ff 75 08             	pushl  0x8(%ebp)
  8021dc:	6a 22                	push   $0x22
  8021de:	e8 17 fc ff ff       	call   801dfa <syscall>
  8021e3:	83 c4 18             	add    $0x18,%esp
	return ;
  8021e6:	90                   	nop
}
  8021e7:	c9                   	leave  
  8021e8:	c3                   	ret    

008021e9 <inctst>:

void inctst()
{
  8021e9:	55                   	push   %ebp
  8021ea:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8021ec:	6a 00                	push   $0x0
  8021ee:	6a 00                	push   $0x0
  8021f0:	6a 00                	push   $0x0
  8021f2:	6a 00                	push   $0x0
  8021f4:	6a 00                	push   $0x0
  8021f6:	6a 23                	push   $0x23
  8021f8:	e8 fd fb ff ff       	call   801dfa <syscall>
  8021fd:	83 c4 18             	add    $0x18,%esp
	return ;
  802200:	90                   	nop
}
  802201:	c9                   	leave  
  802202:	c3                   	ret    

00802203 <gettst>:
uint32 gettst()
{
  802203:	55                   	push   %ebp
  802204:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802206:	6a 00                	push   $0x0
  802208:	6a 00                	push   $0x0
  80220a:	6a 00                	push   $0x0
  80220c:	6a 00                	push   $0x0
  80220e:	6a 00                	push   $0x0
  802210:	6a 24                	push   $0x24
  802212:	e8 e3 fb ff ff       	call   801dfa <syscall>
  802217:	83 c4 18             	add    $0x18,%esp
}
  80221a:	c9                   	leave  
  80221b:	c3                   	ret    

0080221c <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80221c:	55                   	push   %ebp
  80221d:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80221f:	6a 00                	push   $0x0
  802221:	6a 00                	push   $0x0
  802223:	6a 00                	push   $0x0
  802225:	6a 00                	push   $0x0
  802227:	6a 00                	push   $0x0
  802229:	6a 25                	push   $0x25
  80222b:	e8 ca fb ff ff       	call   801dfa <syscall>
  802230:	83 c4 18             	add    $0x18,%esp
  802233:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  802238:	a1 48 40 80 00       	mov    0x804048,%eax
}
  80223d:	c9                   	leave  
  80223e:	c3                   	ret    

0080223f <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80223f:	55                   	push   %ebp
  802240:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802242:	8b 45 08             	mov    0x8(%ebp),%eax
  802245:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80224a:	6a 00                	push   $0x0
  80224c:	6a 00                	push   $0x0
  80224e:	6a 00                	push   $0x0
  802250:	6a 00                	push   $0x0
  802252:	ff 75 08             	pushl  0x8(%ebp)
  802255:	6a 26                	push   $0x26
  802257:	e8 9e fb ff ff       	call   801dfa <syscall>
  80225c:	83 c4 18             	add    $0x18,%esp
	return ;
  80225f:	90                   	nop
}
  802260:	c9                   	leave  
  802261:	c3                   	ret    

00802262 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802262:	55                   	push   %ebp
  802263:	89 e5                	mov    %esp,%ebp
  802265:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802266:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802269:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80226c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80226f:	8b 45 08             	mov    0x8(%ebp),%eax
  802272:	6a 00                	push   $0x0
  802274:	53                   	push   %ebx
  802275:	51                   	push   %ecx
  802276:	52                   	push   %edx
  802277:	50                   	push   %eax
  802278:	6a 27                	push   $0x27
  80227a:	e8 7b fb ff ff       	call   801dfa <syscall>
  80227f:	83 c4 18             	add    $0x18,%esp
}
  802282:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802285:	c9                   	leave  
  802286:	c3                   	ret    

00802287 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802287:	55                   	push   %ebp
  802288:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80228a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80228d:	8b 45 08             	mov    0x8(%ebp),%eax
  802290:	6a 00                	push   $0x0
  802292:	6a 00                	push   $0x0
  802294:	6a 00                	push   $0x0
  802296:	52                   	push   %edx
  802297:	50                   	push   %eax
  802298:	6a 28                	push   $0x28
  80229a:	e8 5b fb ff ff       	call   801dfa <syscall>
  80229f:	83 c4 18             	add    $0x18,%esp
}
  8022a2:	c9                   	leave  
  8022a3:	c3                   	ret    

008022a4 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8022a4:	55                   	push   %ebp
  8022a5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8022a7:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8022aa:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8022b0:	6a 00                	push   $0x0
  8022b2:	51                   	push   %ecx
  8022b3:	ff 75 10             	pushl  0x10(%ebp)
  8022b6:	52                   	push   %edx
  8022b7:	50                   	push   %eax
  8022b8:	6a 29                	push   $0x29
  8022ba:	e8 3b fb ff ff       	call   801dfa <syscall>
  8022bf:	83 c4 18             	add    $0x18,%esp
}
  8022c2:	c9                   	leave  
  8022c3:	c3                   	ret    

008022c4 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8022c4:	55                   	push   %ebp
  8022c5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8022c7:	6a 00                	push   $0x0
  8022c9:	6a 00                	push   $0x0
  8022cb:	ff 75 10             	pushl  0x10(%ebp)
  8022ce:	ff 75 0c             	pushl  0xc(%ebp)
  8022d1:	ff 75 08             	pushl  0x8(%ebp)
  8022d4:	6a 12                	push   $0x12
  8022d6:	e8 1f fb ff ff       	call   801dfa <syscall>
  8022db:	83 c4 18             	add    $0x18,%esp
	return ;
  8022de:	90                   	nop
}
  8022df:	c9                   	leave  
  8022e0:	c3                   	ret    

008022e1 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8022e1:	55                   	push   %ebp
  8022e2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8022e4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8022ea:	6a 00                	push   $0x0
  8022ec:	6a 00                	push   $0x0
  8022ee:	6a 00                	push   $0x0
  8022f0:	52                   	push   %edx
  8022f1:	50                   	push   %eax
  8022f2:	6a 2a                	push   $0x2a
  8022f4:	e8 01 fb ff ff       	call   801dfa <syscall>
  8022f9:	83 c4 18             	add    $0x18,%esp
	return;
  8022fc:	90                   	nop
}
  8022fd:	c9                   	leave  
  8022fe:	c3                   	ret    

008022ff <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8022ff:	55                   	push   %ebp
  802300:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802302:	6a 00                	push   $0x0
  802304:	6a 00                	push   $0x0
  802306:	6a 00                	push   $0x0
  802308:	6a 00                	push   $0x0
  80230a:	6a 00                	push   $0x0
  80230c:	6a 2b                	push   $0x2b
  80230e:	e8 e7 fa ff ff       	call   801dfa <syscall>
  802313:	83 c4 18             	add    $0x18,%esp
}
  802316:	c9                   	leave  
  802317:	c3                   	ret    

00802318 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802318:	55                   	push   %ebp
  802319:	89 e5                	mov    %esp,%ebp
  80231b:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80231e:	83 ec 04             	sub    $0x4,%esp
  802321:	68 08 39 80 00       	push   $0x803908
  802326:	68 0a 01 00 00       	push   $0x10a
  80232b:	68 18 39 80 00       	push   $0x803918
  802330:	e8 12 e9 ff ff       	call   800c47 <_panic>

00802335 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802335:	55                   	push   %ebp
  802336:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802338:	6a 00                	push   $0x0
  80233a:	6a 00                	push   $0x0
  80233c:	6a 00                	push   $0x0
  80233e:	ff 75 0c             	pushl  0xc(%ebp)
  802341:	ff 75 08             	pushl  0x8(%ebp)
  802344:	6a 33                	push   $0x33
  802346:	e8 af fa ff ff       	call   801dfa <syscall>
  80234b:	83 c4 18             	add    $0x18,%esp
	return;
  80234e:	90                   	nop
}
  80234f:	c9                   	leave  
  802350:	c3                   	ret    

00802351 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802351:	55                   	push   %ebp
  802352:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802354:	6a 00                	push   $0x0
  802356:	6a 00                	push   $0x0
  802358:	6a 00                	push   $0x0
  80235a:	ff 75 0c             	pushl  0xc(%ebp)
  80235d:	ff 75 08             	pushl  0x8(%ebp)
  802360:	6a 34                	push   $0x34
  802362:	e8 93 fa ff ff       	call   801dfa <syscall>
  802367:	83 c4 18             	add    $0x18,%esp
	return ;
  80236a:	90                   	nop
}
  80236b:	c9                   	leave  
  80236c:	c3                   	ret    

0080236d <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  80236d:	55                   	push   %ebp
  80236e:	89 e5                	mov    %esp,%ebp
  802370:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  802373:	8b 55 08             	mov    0x8(%ebp),%edx
  802376:	89 d0                	mov    %edx,%eax
  802378:	c1 e0 02             	shl    $0x2,%eax
  80237b:	01 d0                	add    %edx,%eax
  80237d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802384:	01 d0                	add    %edx,%eax
  802386:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80238d:	01 d0                	add    %edx,%eax
  80238f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802396:	01 d0                	add    %edx,%eax
  802398:	c1 e0 04             	shl    $0x4,%eax
  80239b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  80239e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  8023a5:	0f 31                	rdtsc  
  8023a7:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8023aa:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  8023ad:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023b0:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8023b3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8023b6:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  8023b9:	eb 46                	jmp    802401 <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  8023bb:	0f 31                	rdtsc  
  8023bd:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8023c0:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  8023c3:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8023c6:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8023c9:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8023cc:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  8023cf:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8023d2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023d5:	29 c2                	sub    %eax,%edx
  8023d7:	89 d0                	mov    %edx,%eax
  8023d9:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  8023dc:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8023df:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023e2:	89 d1                	mov    %edx,%ecx
  8023e4:	29 c1                	sub    %eax,%ecx
  8023e6:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8023e9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023ec:	39 c2                	cmp    %eax,%edx
  8023ee:	0f 97 c0             	seta   %al
  8023f1:	0f b6 c0             	movzbl %al,%eax
  8023f4:	29 c1                	sub    %eax,%ecx
  8023f6:	89 c8                	mov    %ecx,%eax
  8023f8:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  8023fb:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8023fe:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  802401:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802404:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802407:	72 b2                	jb     8023bb <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  802409:	90                   	nop
  80240a:	c9                   	leave  
  80240b:	c3                   	ret    

0080240c <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  80240c:	55                   	push   %ebp
  80240d:	89 e5                	mov    %esp,%ebp
  80240f:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  802412:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  802419:	eb 03                	jmp    80241e <busy_wait+0x12>
  80241b:	ff 45 fc             	incl   -0x4(%ebp)
  80241e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802421:	3b 45 08             	cmp    0x8(%ebp),%eax
  802424:	72 f5                	jb     80241b <busy_wait+0xf>
	return i;
  802426:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802429:	c9                   	leave  
  80242a:	c3                   	ret    

0080242b <ipc_create_data_message>:
#include<inc/error.h>

/********************/
/*User IPC Functions*/
/********************/
int ipc_create_data_message(uint8 *data, uint16 length, struct Message *msg) {
  80242b:	55                   	push   %ebp
  80242c:	89 e5                	mov    %esp,%ebp
  80242e:	83 ec 14             	sub    $0x14,%esp
  802431:	8b 45 0c             	mov    0xc(%ebp),%eax
  802434:	66 89 45 ec          	mov    %ax,-0x14(%ebp)
	//TODO: [PROJECT'26.IM#4] IPC#1 - [1] ipc_create_data_message
	//Your code is here
	//Comment the following line
	//panic("ipc_create_data_message() is not implemented yet...!!");
	//Note: msg is a return param (passed by reference)
	if(msg== NULL)return E_MB_OPER_FAILED;
  802438:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80243c:	75 07                	jne    802445 <ipc_create_data_message+0x1a>
  80243e:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  802443:	eb 68                	jmp    8024ad <ipc_create_data_message+0x82>
	if(length > MSG_MAX_SIZE) return E_MB_INV_MSG;
  802445:	66 81 7d ec 80 00    	cmpw   $0x80,-0x14(%ebp)
  80244b:	76 07                	jbe    802454 <ipc_create_data_message+0x29>
  80244d:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  802452:	eb 59                	jmp    8024ad <ipc_create_data_message+0x82>
	if(length>0 && data==NULL) return E_MB_INV_MSG;
  802454:	66 83 7d ec 00       	cmpw   $0x0,-0x14(%ebp)
  802459:	74 0d                	je     802468 <ipc_create_data_message+0x3d>
  80245b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80245f:	75 07                	jne    802468 <ipc_create_data_message+0x3d>
  802461:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  802466:	eb 45                	jmp    8024ad <ipc_create_data_message+0x82>
	msg->type =MSG_DATA;
  802468:	8b 45 10             	mov    0x10(%ebp),%eax
  80246b:	c6 40 08 01          	movb   $0x1,0x8(%eax)
	msg->length = length;
  80246f:	8b 55 10             	mov    0x10(%ebp),%edx
  802472:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802475:	66 89 82 89 00 00 00 	mov    %ax,0x89(%edx)
	for(int i =0; i<length;i++)msg->data[i]=data[i];
  80247c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802483:	eb 1a                	jmp    80249f <ipc_create_data_message+0x74>
  802485:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802488:	8b 45 08             	mov    0x8(%ebp),%eax
  80248b:	01 d0                	add    %edx,%eax
  80248d:	8a 00                	mov    (%eax),%al
  80248f:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802492:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802495:	01 ca                	add    %ecx,%edx
  802497:	83 c2 09             	add    $0x9,%edx
  80249a:	88 02                	mov    %al,(%edx)
  80249c:	ff 45 fc             	incl   -0x4(%ebp)
  80249f:	0f b7 45 ec          	movzwl -0x14(%ebp),%eax
  8024a3:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8024a6:	7f dd                	jg     802485 <ipc_create_data_message+0x5a>
	return 0;
  8024a8:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8024ad:	c9                   	leave  
  8024ae:	c3                   	ret    

008024af <ipc_send>:


int ipc_send(uint32 destMailboxHandle, struct Message *msg) {
  8024af:	55                   	push   %ebp
  8024b0:	89 e5                	mov    %esp,%ebp
  8024b2:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [4] ipc_send
	//Your code is here
	//Comment the following line
	//panic("ipc_send() is not implemented yet...!!");
	if(msg==NULL)return E_MB_OPER_FAILED;
  8024b5:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8024b9:	75 07                	jne    8024c2 <ipc_send+0x13>
  8024bb:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8024c0:	eb 6b                	jmp    80252d <ipc_send+0x7e>
	if(msg->type==MSG_DATA && msg->length>MSG_MAX_SIZE) return E_MB_OPER_FAILED;
  8024c2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024c5:	8a 40 08             	mov    0x8(%eax),%al
  8024c8:	3c 01                	cmp    $0x1,%al
  8024ca:	75 17                	jne    8024e3 <ipc_send+0x34>
  8024cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024cf:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  8024d6:	66 3d 80 00          	cmp    $0x80,%ax
  8024da:	76 07                	jbe    8024e3 <ipc_send+0x34>
  8024dc:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8024e1:	eb 4a                	jmp    80252d <ipc_send+0x7e>
	if(msg->senderID!=myEnv->env_id) return E_MB_OPER_FAILED;
  8024e3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024e6:	8b 10                	mov    (%eax),%edx
  8024e8:	a1 20 40 80 00       	mov    0x804020,%eax
  8024ed:	8b 00                	mov    (%eax),%eax
  8024ef:	39 c2                	cmp    %eax,%edx
  8024f1:	74 07                	je     8024fa <ipc_send+0x4b>
  8024f3:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8024f8:	eb 33                	jmp    80252d <ipc_send+0x7e>
	int Elro;
	Elro=sys_ipc_send(destMailboxHandle,msg);
  8024fa:	83 ec 08             	sub    $0x8,%esp
  8024fd:	ff 75 0c             	pushl  0xc(%ebp)
  802500:	ff 75 08             	pushl  0x8(%ebp)
  802503:	e8 f6 02 00 00       	call   8027fe <sys_ipc_send>
  802508:	83 c4 10             	add    $0x10,%esp
  80250b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(Elro<0) panic("ipcSend failed");
  80250e:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802512:	79 14                	jns    802528 <ipc_send+0x79>
  802514:	83 ec 04             	sub    $0x4,%esp
  802517:	68 28 39 80 00       	push   $0x803928
  80251c:	6a 29                	push   $0x29
  80251e:	68 37 39 80 00       	push   $0x803937
  802523:	e8 1f e7 ff ff       	call   800c47 <_panic>
	return 0;
  802528:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80252d:	c9                   	leave  
  80252e:	c3                   	ret    

0080252f <ipc_receive>:


int ipc_receive(uint32 srcMailboxHandle, struct Message *msg) {
  80252f:	55                   	push   %ebp
  802530:	89 e5                	mov    %esp,%ebp
  802532:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [6] ipc_receive
	//Your code is here
	//Comment the following line
	//panic("ipc_receive() is not implemented yet...!!");
	if(msg == NULL)return E_MB_OPER_FAILED;
  802535:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802539:	75 07                	jne    802542 <ipc_receive+0x13>
  80253b:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  802540:	eb 6d                	jmp    8025af <ipc_receive+0x80>
	if(msg->length>MSG_MAX_SIZE) return E_MB_OPER_FAILED;
  802542:	8b 45 0c             	mov    0xc(%ebp),%eax
  802545:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  80254c:	66 3d 80 00          	cmp    $0x80,%ax
  802550:	76 07                	jbe    802559 <ipc_receive+0x2a>
  802552:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  802557:	eb 56                	jmp    8025af <ipc_receive+0x80>
	if((msg->receiverID!= myEnv->env_id)&&(msg->receiverID!=UINT_MAX)) return E_MB_OPER_FAILED;
  802559:	8b 45 0c             	mov    0xc(%ebp),%eax
  80255c:	8b 50 04             	mov    0x4(%eax),%edx
  80255f:	a1 20 40 80 00       	mov    0x804020,%eax
  802564:	8b 00                	mov    (%eax),%eax
  802566:	39 c2                	cmp    %eax,%edx
  802568:	74 12                	je     80257c <ipc_receive+0x4d>
  80256a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80256d:	8b 40 04             	mov    0x4(%eax),%eax
  802570:	83 f8 ff             	cmp    $0xffffffff,%eax
  802573:	74 07                	je     80257c <ipc_receive+0x4d>
  802575:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80257a:	eb 33                	jmp    8025af <ipc_receive+0x80>
	int Elroo;
	Elroo=sys_ipc_receive(srcMailboxHandle,msg);
  80257c:	83 ec 08             	sub    $0x8,%esp
  80257f:	ff 75 0c             	pushl  0xc(%ebp)
  802582:	ff 75 08             	pushl  0x8(%ebp)
  802585:	e8 96 02 00 00       	call   802820 <sys_ipc_receive>
  80258a:	83 c4 10             	add    $0x10,%esp
  80258d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(Elroo < 0) panic("ipcReceive failed");
  802590:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802594:	79 14                	jns    8025aa <ipc_receive+0x7b>
  802596:	83 ec 04             	sub    $0x4,%esp
  802599:	68 41 39 80 00       	push   $0x803941
  80259e:	6a 38                	push   $0x38
  8025a0:	68 37 39 80 00       	push   $0x803937
  8025a5:	e8 9d e6 ff ff       	call   800c47 <_panic>
	return 0;
  8025aa:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8025af:	c9                   	leave  
  8025b0:	c3                   	ret    

008025b1 <ipc_broadcast>:

int ipc_broadcast(uint32 destMailboxHandle, struct Message *msg) {
  8025b1:	55                   	push   %ebp
  8025b2:	89 e5                	mov    %esp,%ebp
  8025b4:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#5] IPC#2 - [6] ipc_broadcast
	//Your code is here
	//Comment the following line
	//panic("ipc_broadcast() is not implemented yet...!!");
    if(msg==NULL || (msg->type==MSG_DATA && msg->length>MSG_MAX_SIZE)) return E_MB_OPER_FAILED;
  8025b7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8025bb:	74 1a                	je     8025d7 <ipc_broadcast+0x26>
  8025bd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025c0:	8a 40 08             	mov    0x8(%eax),%al
  8025c3:	3c 01                	cmp    $0x1,%al
  8025c5:	75 17                	jne    8025de <ipc_broadcast+0x2d>
  8025c7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025ca:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  8025d1:	66 3d 80 00          	cmp    $0x80,%ax
  8025d5:	76 07                	jbe    8025de <ipc_broadcast+0x2d>
  8025d7:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8025dc:	eb 53                	jmp    802631 <ipc_broadcast+0x80>
    if(msg->senderID!=myEnv->env_id || msg->receiverID!=UINT_MAX) return E_MB_OPER_FAILED;
  8025de:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025e1:	8b 10                	mov    (%eax),%edx
  8025e3:	a1 20 40 80 00       	mov    0x804020,%eax
  8025e8:	8b 00                	mov    (%eax),%eax
  8025ea:	39 c2                	cmp    %eax,%edx
  8025ec:	75 0b                	jne    8025f9 <ipc_broadcast+0x48>
  8025ee:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025f1:	8b 40 04             	mov    0x4(%eax),%eax
  8025f4:	83 f8 ff             	cmp    $0xffffffff,%eax
  8025f7:	74 07                	je     802600 <ipc_broadcast+0x4f>
  8025f9:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8025fe:	eb 31                	jmp    802631 <ipc_broadcast+0x80>
    int x=sys_ipc_broadcast(destMailboxHandle,msg);
  802600:	83 ec 08             	sub    $0x8,%esp
  802603:	ff 75 0c             	pushl  0xc(%ebp)
  802606:	ff 75 08             	pushl  0x8(%ebp)
  802609:	e8 34 02 00 00       	call   802842 <sys_ipc_broadcast>
  80260e:	83 c4 10             	add    $0x10,%esp
  802611:	89 45 f4             	mov    %eax,-0xc(%ebp)
    if(x<0) panic("error in broadcast");
  802614:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802618:	79 14                	jns    80262e <ipc_broadcast+0x7d>
  80261a:	83 ec 04             	sub    $0x4,%esp
  80261d:	68 53 39 80 00       	push   $0x803953
  802622:	6a 44                	push   $0x44
  802624:	68 37 39 80 00       	push   $0x803937
  802629:	e8 19 e6 ff ff       	call   800c47 <_panic>
    return x;
  80262e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802631:	c9                   	leave  
  802632:	c3                   	ret    

00802633 <ipc_create_mailbox>:
/******************************************************************************/
//TODO: [PROJECT'26.IM#5] IPC#2 - [0] GIVEN FUNCTIONS
int ipc_create_mailbox(char *mailboxName)
{
  802633:	55                   	push   %ebp
  802634:	89 e5                	mov    %esp,%ebp
  802636:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  802639:	a1 20 40 80 00       	mov    0x804020,%eax
  80263e:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  802644:	83 f8 20             	cmp    $0x20,%eax
  802647:	75 21                	jne    80266a <ipc_create_mailbox+0x37>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't create more\n", myEnv->env_id);
  802649:	a1 20 40 80 00       	mov    0x804020,%eax
  80264e:	8b 00                	mov    (%eax),%eax
  802650:	83 ec 04             	sub    $0x4,%esp
  802653:	50                   	push   %eax
  802654:	68 68 39 80 00       	push   $0x803968
  802659:	6a 7c                	push   $0x7c
  80265b:	e8 e2 e8 ff ff       	call   800f42 <cprintf_colored>
  802660:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  802663:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  802668:	eb 21                	jmp    80268b <ipc_create_mailbox+0x58>
	}
	//2. Call sys_ipc_create_mailbox()
	int ret = sys_ipc_create_mailbox(mailboxName);
  80266a:	83 ec 0c             	sub    $0xc,%esp
  80266d:	ff 75 08             	pushl  0x8(%ebp)
  802670:	e8 48 01 00 00       	call   8027bd <sys_ipc_create_mailbox>
  802675:	83 c4 10             	add    $0x10,%esp
  802678:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//3. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  80267b:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80267f:	79 07                	jns    802688 <ipc_create_mailbox+0x55>
  802681:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  802686:	eb 03                	jmp    80268b <ipc_create_mailbox+0x58>
	return ret;
  802688:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80268b:	c9                   	leave  
  80268c:	c3                   	ret    

0080268d <ipc_delete_mailbox>:
int ipc_delete_mailbox(uint32 mailboxHandle)
{
  80268d:	55                   	push   %ebp
  80268e:	89 e5                	mov    %esp,%ebp
  802690:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_delete_mailbox()
	int ret = sys_ipc_delete_mailbox(mailboxHandle);
  802693:	83 ec 0c             	sub    $0xc,%esp
  802696:	ff 75 08             	pushl  0x8(%ebp)
  802699:	e8 40 01 00 00       	call   8027de <sys_ipc_delete_mailbox>
  80269e:	83 c4 10             	add    $0x10,%esp
  8026a1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  8026a4:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8026a8:	79 07                	jns    8026b1 <ipc_delete_mailbox+0x24>
  8026aa:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8026af:	eb 05                	jmp    8026b6 <ipc_delete_mailbox+0x29>
	return 0;
  8026b1:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8026b6:	c9                   	leave  
  8026b7:	c3                   	ret    

008026b8 <ipc_connect>:
int ipc_connect(uint32 ownerID, char *mailboxName, uint8 connectType)
{
  8026b8:	55                   	push   %ebp
  8026b9:	89 e5                	mov    %esp,%ebp
  8026bb:	83 ec 28             	sub    $0x28,%esp
  8026be:	8b 45 10             	mov    0x10(%ebp),%eax
  8026c1:	88 45 e4             	mov    %al,-0x1c(%ebp)
	//panic("not implemented yet!");
	//1. If type = MB_OWNER, print error message and return E_MB_OPER_FAILED
	if (connectType == MB_OWNER)
  8026c4:	80 7d e4 01          	cmpb   $0x1,-0x1c(%ebp)
  8026c8:	75 21                	jne    8026eb <ipc_connect+0x33>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] is already the owner of %x mailbox! can't connect to it\n", myEnv->env_id, mailboxName);
  8026ca:	a1 20 40 80 00       	mov    0x804020,%eax
  8026cf:	8b 00                	mov    (%eax),%eax
  8026d1:	ff 75 0c             	pushl  0xc(%ebp)
  8026d4:	50                   	push   %eax
  8026d5:	68 9c 39 80 00       	push   $0x80399c
  8026da:	6a 7c                	push   $0x7c
  8026dc:	e8 61 e8 ff ff       	call   800f42 <cprintf_colored>
  8026e1:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  8026e4:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8026e9:	eb 5a                	jmp    802745 <ipc_connect+0x8d>
	}
	//2. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  8026eb:	a1 20 40 80 00       	mov    0x804020,%eax
  8026f0:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  8026f6:	83 f8 20             	cmp    $0x20,%eax
  8026f9:	75 21                	jne    80271c <ipc_connect+0x64>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't connect more\n", myEnv->env_id);
  8026fb:	a1 20 40 80 00       	mov    0x804020,%eax
  802700:	8b 00                	mov    (%eax),%eax
  802702:	83 ec 04             	sub    $0x4,%esp
  802705:	50                   	push   %eax
  802706:	68 dc 39 80 00       	push   $0x8039dc
  80270b:	6a 7c                	push   $0x7c
  80270d:	e8 30 e8 ff ff       	call   800f42 <cprintf_colored>
  802712:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  802715:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80271a:	eb 29                	jmp    802745 <ipc_connect+0x8d>
	}
	//3. Call sys_ipc_connect()
	int ret = sys_ipc_connect(ownerID, mailboxName, connectType);
  80271c:	0f b6 45 e4          	movzbl -0x1c(%ebp),%eax
  802720:	83 ec 04             	sub    $0x4,%esp
  802723:	50                   	push   %eax
  802724:	ff 75 0c             	pushl  0xc(%ebp)
  802727:	ff 75 08             	pushl  0x8(%ebp)
  80272a:	e8 43 00 00 00       	call   802772 <sys_ipc_connect>
  80272f:	83 c4 10             	add    $0x10,%esp
  802732:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//4. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  802735:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802739:	79 07                	jns    802742 <ipc_connect+0x8a>
  80273b:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  802740:	eb 03                	jmp    802745 <ipc_connect+0x8d>
		return ret;
  802742:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802745:	c9                   	leave  
  802746:	c3                   	ret    

00802747 <ipc_disconnect>:

int ipc_disconnect(uint32 mailboxHandle)
{
  802747:	55                   	push   %ebp
  802748:	89 e5                	mov    %esp,%ebp
  80274a:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_disconnect()
	int ret = sys_ipc_disconnect(mailboxHandle);
  80274d:	83 ec 0c             	sub    $0xc,%esp
  802750:	ff 75 08             	pushl  0x8(%ebp)
  802753:	e8 45 00 00 00       	call   80279d <sys_ipc_disconnect>
  802758:	83 c4 10             	add    $0x10,%esp
  80275b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  80275e:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802762:	79 07                	jns    80276b <ipc_disconnect+0x24>
  802764:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  802769:	eb 05                	jmp    802770 <ipc_disconnect+0x29>
	return 0;
  80276b:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802770:	c9                   	leave  
  802771:	c3                   	ret    

00802772 <sys_ipc_connect>:

/***********************/
/*User IPC System Calls*/
/***********************/
int sys_ipc_connect(uint32 ownerID, char *mailboxName, uint8 type)
{
  802772:	55                   	push   %ebp
  802773:	89 e5                	mov    %esp,%ebp
  802775:	83 ec 18             	sub    $0x18,%esp
  802778:	8b 45 10             	mov    0x10(%ebp),%eax
  80277b:	88 45 f4             	mov    %al,-0xc(%ebp)
	return syscall(SYS_ipc_connect, ownerID, (uint32)mailboxName, (uint32)type, 0, 0);
  80277e:	0f b6 55 f4          	movzbl -0xc(%ebp),%edx
  802782:	8b 45 0c             	mov    0xc(%ebp),%eax
  802785:	83 ec 08             	sub    $0x8,%esp
  802788:	6a 00                	push   $0x0
  80278a:	6a 00                	push   $0x0
  80278c:	52                   	push   %edx
  80278d:	50                   	push   %eax
  80278e:	ff 75 08             	pushl  0x8(%ebp)
  802791:	6a 2c                	push   $0x2c
  802793:	e8 62 f6 ff ff       	call   801dfa <syscall>
  802798:	83 c4 20             	add    $0x20,%esp
}
  80279b:	c9                   	leave  
  80279c:	c3                   	ret    

0080279d <sys_ipc_disconnect>:
int sys_ipc_disconnect(uint32 mailboxHandle)
{
  80279d:	55                   	push   %ebp
  80279e:	89 e5                	mov    %esp,%ebp
  8027a0:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_disconnect, mailboxHandle, 0, 0, 0, 0);
  8027a3:	83 ec 08             	sub    $0x8,%esp
  8027a6:	6a 00                	push   $0x0
  8027a8:	6a 00                	push   $0x0
  8027aa:	6a 00                	push   $0x0
  8027ac:	6a 00                	push   $0x0
  8027ae:	ff 75 08             	pushl  0x8(%ebp)
  8027b1:	6a 2d                	push   $0x2d
  8027b3:	e8 42 f6 ff ff       	call   801dfa <syscall>
  8027b8:	83 c4 20             	add    $0x20,%esp
}
  8027bb:	c9                   	leave  
  8027bc:	c3                   	ret    

008027bd <sys_ipc_create_mailbox>:
int sys_ipc_create_mailbox(char *mailboxName)
{
  8027bd:	55                   	push   %ebp
  8027be:	89 e5                	mov    %esp,%ebp
  8027c0:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_create_mailbox, (uint32)mailboxName, 0, 0, 0, 0);
  8027c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8027c6:	83 ec 08             	sub    $0x8,%esp
  8027c9:	6a 00                	push   $0x0
  8027cb:	6a 00                	push   $0x0
  8027cd:	6a 00                	push   $0x0
  8027cf:	6a 00                	push   $0x0
  8027d1:	50                   	push   %eax
  8027d2:	6a 2e                	push   $0x2e
  8027d4:	e8 21 f6 ff ff       	call   801dfa <syscall>
  8027d9:	83 c4 20             	add    $0x20,%esp
}
  8027dc:	c9                   	leave  
  8027dd:	c3                   	ret    

008027de <sys_ipc_delete_mailbox>:
int sys_ipc_delete_mailbox(uint32 mailboxHandle)
{
  8027de:	55                   	push   %ebp
  8027df:	89 e5                	mov    %esp,%ebp
  8027e1:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_delete_mailbox, mailboxHandle, 0, 0, 0, 0);
  8027e4:	83 ec 08             	sub    $0x8,%esp
  8027e7:	6a 00                	push   $0x0
  8027e9:	6a 00                	push   $0x0
  8027eb:	6a 00                	push   $0x0
  8027ed:	6a 00                	push   $0x0
  8027ef:	ff 75 08             	pushl  0x8(%ebp)
  8027f2:	6a 2f                	push   $0x2f
  8027f4:	e8 01 f6 ff ff       	call   801dfa <syscall>
  8027f9:	83 c4 20             	add    $0x20,%esp
}
  8027fc:	c9                   	leave  
  8027fd:	c3                   	ret    

008027fe <sys_ipc_send>:
int sys_ipc_send(uint32 destMailboxHandle, struct Message *msg)
{
  8027fe:	55                   	push   %ebp
  8027ff:	89 e5                	mov    %esp,%ebp
  802801:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_send, destMailboxHandle, (uint32)msg, 0, 0, 0);
  802804:	8b 45 0c             	mov    0xc(%ebp),%eax
  802807:	83 ec 08             	sub    $0x8,%esp
  80280a:	6a 00                	push   $0x0
  80280c:	6a 00                	push   $0x0
  80280e:	6a 00                	push   $0x0
  802810:	50                   	push   %eax
  802811:	ff 75 08             	pushl  0x8(%ebp)
  802814:	6a 30                	push   $0x30
  802816:	e8 df f5 ff ff       	call   801dfa <syscall>
  80281b:	83 c4 20             	add    $0x20,%esp
}
  80281e:	c9                   	leave  
  80281f:	c3                   	ret    

00802820 <sys_ipc_receive>:
int sys_ipc_receive(uint32 srcMailboxHandle, struct Message *msg)
{
  802820:	55                   	push   %ebp
  802821:	89 e5                	mov    %esp,%ebp
  802823:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_receive, srcMailboxHandle, (uint32)msg, 0, 0, 0);
  802826:	8b 45 0c             	mov    0xc(%ebp),%eax
  802829:	83 ec 08             	sub    $0x8,%esp
  80282c:	6a 00                	push   $0x0
  80282e:	6a 00                	push   $0x0
  802830:	6a 00                	push   $0x0
  802832:	50                   	push   %eax
  802833:	ff 75 08             	pushl  0x8(%ebp)
  802836:	6a 31                	push   $0x31
  802838:	e8 bd f5 ff ff       	call   801dfa <syscall>
  80283d:	83 c4 20             	add    $0x20,%esp
}
  802840:	c9                   	leave  
  802841:	c3                   	ret    

00802842 <sys_ipc_broadcast>:
int sys_ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  802842:	55                   	push   %ebp
  802843:	89 e5                	mov    %esp,%ebp
  802845:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_broadcast, destMailboxHandle, (uint32)msg, 0, 0, 0);
  802848:	8b 45 0c             	mov    0xc(%ebp),%eax
  80284b:	83 ec 08             	sub    $0x8,%esp
  80284e:	6a 00                	push   $0x0
  802850:	6a 00                	push   $0x0
  802852:	6a 00                	push   $0x0
  802854:	50                   	push   %eax
  802855:	ff 75 08             	pushl  0x8(%ebp)
  802858:	6a 32                	push   $0x32
  80285a:	e8 9b f5 ff ff       	call   801dfa <syscall>
  80285f:	83 c4 20             	add    $0x20,%esp
}
  802862:	c9                   	leave  
  802863:	c3                   	ret    

00802864 <__udivdi3>:
  802864:	55                   	push   %ebp
  802865:	57                   	push   %edi
  802866:	56                   	push   %esi
  802867:	53                   	push   %ebx
  802868:	83 ec 1c             	sub    $0x1c,%esp
  80286b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80286f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802873:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802877:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80287b:	89 ca                	mov    %ecx,%edx
  80287d:	89 f8                	mov    %edi,%eax
  80287f:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802883:	85 f6                	test   %esi,%esi
  802885:	75 2d                	jne    8028b4 <__udivdi3+0x50>
  802887:	39 cf                	cmp    %ecx,%edi
  802889:	77 65                	ja     8028f0 <__udivdi3+0x8c>
  80288b:	89 fd                	mov    %edi,%ebp
  80288d:	85 ff                	test   %edi,%edi
  80288f:	75 0b                	jne    80289c <__udivdi3+0x38>
  802891:	b8 01 00 00 00       	mov    $0x1,%eax
  802896:	31 d2                	xor    %edx,%edx
  802898:	f7 f7                	div    %edi
  80289a:	89 c5                	mov    %eax,%ebp
  80289c:	31 d2                	xor    %edx,%edx
  80289e:	89 c8                	mov    %ecx,%eax
  8028a0:	f7 f5                	div    %ebp
  8028a2:	89 c1                	mov    %eax,%ecx
  8028a4:	89 d8                	mov    %ebx,%eax
  8028a6:	f7 f5                	div    %ebp
  8028a8:	89 cf                	mov    %ecx,%edi
  8028aa:	89 fa                	mov    %edi,%edx
  8028ac:	83 c4 1c             	add    $0x1c,%esp
  8028af:	5b                   	pop    %ebx
  8028b0:	5e                   	pop    %esi
  8028b1:	5f                   	pop    %edi
  8028b2:	5d                   	pop    %ebp
  8028b3:	c3                   	ret    
  8028b4:	39 ce                	cmp    %ecx,%esi
  8028b6:	77 28                	ja     8028e0 <__udivdi3+0x7c>
  8028b8:	0f bd fe             	bsr    %esi,%edi
  8028bb:	83 f7 1f             	xor    $0x1f,%edi
  8028be:	75 40                	jne    802900 <__udivdi3+0x9c>
  8028c0:	39 ce                	cmp    %ecx,%esi
  8028c2:	72 0a                	jb     8028ce <__udivdi3+0x6a>
  8028c4:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8028c8:	0f 87 9e 00 00 00    	ja     80296c <__udivdi3+0x108>
  8028ce:	b8 01 00 00 00       	mov    $0x1,%eax
  8028d3:	89 fa                	mov    %edi,%edx
  8028d5:	83 c4 1c             	add    $0x1c,%esp
  8028d8:	5b                   	pop    %ebx
  8028d9:	5e                   	pop    %esi
  8028da:	5f                   	pop    %edi
  8028db:	5d                   	pop    %ebp
  8028dc:	c3                   	ret    
  8028dd:	8d 76 00             	lea    0x0(%esi),%esi
  8028e0:	31 ff                	xor    %edi,%edi
  8028e2:	31 c0                	xor    %eax,%eax
  8028e4:	89 fa                	mov    %edi,%edx
  8028e6:	83 c4 1c             	add    $0x1c,%esp
  8028e9:	5b                   	pop    %ebx
  8028ea:	5e                   	pop    %esi
  8028eb:	5f                   	pop    %edi
  8028ec:	5d                   	pop    %ebp
  8028ed:	c3                   	ret    
  8028ee:	66 90                	xchg   %ax,%ax
  8028f0:	89 d8                	mov    %ebx,%eax
  8028f2:	f7 f7                	div    %edi
  8028f4:	31 ff                	xor    %edi,%edi
  8028f6:	89 fa                	mov    %edi,%edx
  8028f8:	83 c4 1c             	add    $0x1c,%esp
  8028fb:	5b                   	pop    %ebx
  8028fc:	5e                   	pop    %esi
  8028fd:	5f                   	pop    %edi
  8028fe:	5d                   	pop    %ebp
  8028ff:	c3                   	ret    
  802900:	bd 20 00 00 00       	mov    $0x20,%ebp
  802905:	89 eb                	mov    %ebp,%ebx
  802907:	29 fb                	sub    %edi,%ebx
  802909:	89 f9                	mov    %edi,%ecx
  80290b:	d3 e6                	shl    %cl,%esi
  80290d:	89 c5                	mov    %eax,%ebp
  80290f:	88 d9                	mov    %bl,%cl
  802911:	d3 ed                	shr    %cl,%ebp
  802913:	89 e9                	mov    %ebp,%ecx
  802915:	09 f1                	or     %esi,%ecx
  802917:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80291b:	89 f9                	mov    %edi,%ecx
  80291d:	d3 e0                	shl    %cl,%eax
  80291f:	89 c5                	mov    %eax,%ebp
  802921:	89 d6                	mov    %edx,%esi
  802923:	88 d9                	mov    %bl,%cl
  802925:	d3 ee                	shr    %cl,%esi
  802927:	89 f9                	mov    %edi,%ecx
  802929:	d3 e2                	shl    %cl,%edx
  80292b:	8b 44 24 08          	mov    0x8(%esp),%eax
  80292f:	88 d9                	mov    %bl,%cl
  802931:	d3 e8                	shr    %cl,%eax
  802933:	09 c2                	or     %eax,%edx
  802935:	89 d0                	mov    %edx,%eax
  802937:	89 f2                	mov    %esi,%edx
  802939:	f7 74 24 0c          	divl   0xc(%esp)
  80293d:	89 d6                	mov    %edx,%esi
  80293f:	89 c3                	mov    %eax,%ebx
  802941:	f7 e5                	mul    %ebp
  802943:	39 d6                	cmp    %edx,%esi
  802945:	72 19                	jb     802960 <__udivdi3+0xfc>
  802947:	74 0b                	je     802954 <__udivdi3+0xf0>
  802949:	89 d8                	mov    %ebx,%eax
  80294b:	31 ff                	xor    %edi,%edi
  80294d:	e9 58 ff ff ff       	jmp    8028aa <__udivdi3+0x46>
  802952:	66 90                	xchg   %ax,%ax
  802954:	8b 54 24 08          	mov    0x8(%esp),%edx
  802958:	89 f9                	mov    %edi,%ecx
  80295a:	d3 e2                	shl    %cl,%edx
  80295c:	39 c2                	cmp    %eax,%edx
  80295e:	73 e9                	jae    802949 <__udivdi3+0xe5>
  802960:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802963:	31 ff                	xor    %edi,%edi
  802965:	e9 40 ff ff ff       	jmp    8028aa <__udivdi3+0x46>
  80296a:	66 90                	xchg   %ax,%ax
  80296c:	31 c0                	xor    %eax,%eax
  80296e:	e9 37 ff ff ff       	jmp    8028aa <__udivdi3+0x46>
  802973:	90                   	nop

00802974 <__umoddi3>:
  802974:	55                   	push   %ebp
  802975:	57                   	push   %edi
  802976:	56                   	push   %esi
  802977:	53                   	push   %ebx
  802978:	83 ec 1c             	sub    $0x1c,%esp
  80297b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80297f:	8b 74 24 34          	mov    0x34(%esp),%esi
  802983:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802987:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80298b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80298f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802993:	89 f3                	mov    %esi,%ebx
  802995:	89 fa                	mov    %edi,%edx
  802997:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80299b:	89 34 24             	mov    %esi,(%esp)
  80299e:	85 c0                	test   %eax,%eax
  8029a0:	75 1a                	jne    8029bc <__umoddi3+0x48>
  8029a2:	39 f7                	cmp    %esi,%edi
  8029a4:	0f 86 a2 00 00 00    	jbe    802a4c <__umoddi3+0xd8>
  8029aa:	89 c8                	mov    %ecx,%eax
  8029ac:	89 f2                	mov    %esi,%edx
  8029ae:	f7 f7                	div    %edi
  8029b0:	89 d0                	mov    %edx,%eax
  8029b2:	31 d2                	xor    %edx,%edx
  8029b4:	83 c4 1c             	add    $0x1c,%esp
  8029b7:	5b                   	pop    %ebx
  8029b8:	5e                   	pop    %esi
  8029b9:	5f                   	pop    %edi
  8029ba:	5d                   	pop    %ebp
  8029bb:	c3                   	ret    
  8029bc:	39 f0                	cmp    %esi,%eax
  8029be:	0f 87 ac 00 00 00    	ja     802a70 <__umoddi3+0xfc>
  8029c4:	0f bd e8             	bsr    %eax,%ebp
  8029c7:	83 f5 1f             	xor    $0x1f,%ebp
  8029ca:	0f 84 ac 00 00 00    	je     802a7c <__umoddi3+0x108>
  8029d0:	bf 20 00 00 00       	mov    $0x20,%edi
  8029d5:	29 ef                	sub    %ebp,%edi
  8029d7:	89 fe                	mov    %edi,%esi
  8029d9:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8029dd:	89 e9                	mov    %ebp,%ecx
  8029df:	d3 e0                	shl    %cl,%eax
  8029e1:	89 d7                	mov    %edx,%edi
  8029e3:	89 f1                	mov    %esi,%ecx
  8029e5:	d3 ef                	shr    %cl,%edi
  8029e7:	09 c7                	or     %eax,%edi
  8029e9:	89 e9                	mov    %ebp,%ecx
  8029eb:	d3 e2                	shl    %cl,%edx
  8029ed:	89 14 24             	mov    %edx,(%esp)
  8029f0:	89 d8                	mov    %ebx,%eax
  8029f2:	d3 e0                	shl    %cl,%eax
  8029f4:	89 c2                	mov    %eax,%edx
  8029f6:	8b 44 24 08          	mov    0x8(%esp),%eax
  8029fa:	d3 e0                	shl    %cl,%eax
  8029fc:	89 44 24 04          	mov    %eax,0x4(%esp)
  802a00:	8b 44 24 08          	mov    0x8(%esp),%eax
  802a04:	89 f1                	mov    %esi,%ecx
  802a06:	d3 e8                	shr    %cl,%eax
  802a08:	09 d0                	or     %edx,%eax
  802a0a:	d3 eb                	shr    %cl,%ebx
  802a0c:	89 da                	mov    %ebx,%edx
  802a0e:	f7 f7                	div    %edi
  802a10:	89 d3                	mov    %edx,%ebx
  802a12:	f7 24 24             	mull   (%esp)
  802a15:	89 c6                	mov    %eax,%esi
  802a17:	89 d1                	mov    %edx,%ecx
  802a19:	39 d3                	cmp    %edx,%ebx
  802a1b:	0f 82 87 00 00 00    	jb     802aa8 <__umoddi3+0x134>
  802a21:	0f 84 91 00 00 00    	je     802ab8 <__umoddi3+0x144>
  802a27:	8b 54 24 04          	mov    0x4(%esp),%edx
  802a2b:	29 f2                	sub    %esi,%edx
  802a2d:	19 cb                	sbb    %ecx,%ebx
  802a2f:	89 d8                	mov    %ebx,%eax
  802a31:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802a35:	d3 e0                	shl    %cl,%eax
  802a37:	89 e9                	mov    %ebp,%ecx
  802a39:	d3 ea                	shr    %cl,%edx
  802a3b:	09 d0                	or     %edx,%eax
  802a3d:	89 e9                	mov    %ebp,%ecx
  802a3f:	d3 eb                	shr    %cl,%ebx
  802a41:	89 da                	mov    %ebx,%edx
  802a43:	83 c4 1c             	add    $0x1c,%esp
  802a46:	5b                   	pop    %ebx
  802a47:	5e                   	pop    %esi
  802a48:	5f                   	pop    %edi
  802a49:	5d                   	pop    %ebp
  802a4a:	c3                   	ret    
  802a4b:	90                   	nop
  802a4c:	89 fd                	mov    %edi,%ebp
  802a4e:	85 ff                	test   %edi,%edi
  802a50:	75 0b                	jne    802a5d <__umoddi3+0xe9>
  802a52:	b8 01 00 00 00       	mov    $0x1,%eax
  802a57:	31 d2                	xor    %edx,%edx
  802a59:	f7 f7                	div    %edi
  802a5b:	89 c5                	mov    %eax,%ebp
  802a5d:	89 f0                	mov    %esi,%eax
  802a5f:	31 d2                	xor    %edx,%edx
  802a61:	f7 f5                	div    %ebp
  802a63:	89 c8                	mov    %ecx,%eax
  802a65:	f7 f5                	div    %ebp
  802a67:	89 d0                	mov    %edx,%eax
  802a69:	e9 44 ff ff ff       	jmp    8029b2 <__umoddi3+0x3e>
  802a6e:	66 90                	xchg   %ax,%ax
  802a70:	89 c8                	mov    %ecx,%eax
  802a72:	89 f2                	mov    %esi,%edx
  802a74:	83 c4 1c             	add    $0x1c,%esp
  802a77:	5b                   	pop    %ebx
  802a78:	5e                   	pop    %esi
  802a79:	5f                   	pop    %edi
  802a7a:	5d                   	pop    %ebp
  802a7b:	c3                   	ret    
  802a7c:	3b 04 24             	cmp    (%esp),%eax
  802a7f:	72 06                	jb     802a87 <__umoddi3+0x113>
  802a81:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802a85:	77 0f                	ja     802a96 <__umoddi3+0x122>
  802a87:	89 f2                	mov    %esi,%edx
  802a89:	29 f9                	sub    %edi,%ecx
  802a8b:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802a8f:	89 14 24             	mov    %edx,(%esp)
  802a92:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802a96:	8b 44 24 04          	mov    0x4(%esp),%eax
  802a9a:	8b 14 24             	mov    (%esp),%edx
  802a9d:	83 c4 1c             	add    $0x1c,%esp
  802aa0:	5b                   	pop    %ebx
  802aa1:	5e                   	pop    %esi
  802aa2:	5f                   	pop    %edi
  802aa3:	5d                   	pop    %ebp
  802aa4:	c3                   	ret    
  802aa5:	8d 76 00             	lea    0x0(%esi),%esi
  802aa8:	2b 04 24             	sub    (%esp),%eax
  802aab:	19 fa                	sbb    %edi,%edx
  802aad:	89 d1                	mov    %edx,%ecx
  802aaf:	89 c6                	mov    %eax,%esi
  802ab1:	e9 71 ff ff ff       	jmp    802a27 <__umoddi3+0xb3>
  802ab6:	66 90                	xchg   %ax,%ax
  802ab8:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802abc:	72 ea                	jb     802aa8 <__umoddi3+0x134>
  802abe:	89 d9                	mov    %ebx,%ecx
  802ac0:	e9 62 ff ff ff       	jmp    802a27 <__umoddi3+0xb3>
