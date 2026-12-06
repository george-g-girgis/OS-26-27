
obj/user/ipc2_1:     file format elf32-i386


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
  800031:	e8 1c 02 00 00       	call   800252 <libmain>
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
  80003c:	81 ec f4 00 00 00    	sub    $0xf4,%esp
	printStats = 0;
  800042:	c7 05 00 30 80 00 00 	movl   $0x0,0x803000
  800049:	00 00 00 

	rsttst();
  80004c:	e8 bf 19 00 00       	call   801a10 <rsttst>
	int ret;

	//Env ID
	int envID = myEnv->env_id;
  800051:	a1 20 30 80 00       	mov    0x803020,%eax
  800056:	8b 00                	mov    (%eax),%eax
  800058:	89 45 ec             	mov    %eax,-0x14(%ebp)
	char myID[NAMELEN];
	ltostr(envID, myID);
  80005b:	83 ec 08             	sub    $0x8,%esp
  80005e:	8d 45 98             	lea    -0x68(%ebp),%eax
  800061:	50                   	push   %eax
  800062:	ff 75 ec             	pushl  -0x14(%ebp)
  800065:	e8 60 13 00 00       	call   8013ca <ltostr>
  80006a:	83 c4 10             	add    $0x10,%esp

	//Create Mailboxes
	int handle1 = sys_ipc_create_mailbox("MainMB1");
  80006d:	83 ec 0c             	sub    $0xc,%esp
  800070:	68 60 23 80 00       	push   $0x802360
  800075:	e8 ca 1f 00 00       	call   802044 <sys_ipc_create_mailbox>
  80007a:	83 c4 10             	add    $0x10,%esp
  80007d:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if (handle1 < 0) {panic("%~Failed to create MB\n"); }
  800080:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  800084:	79 14                	jns    80009a <_main+0x62>
  800086:	83 ec 04             	sub    $0x4,%esp
  800089:	68 68 23 80 00       	push   $0x802368
  80008e:	6a 19                	push   $0x19
  800090:	68 7f 23 80 00       	push   $0x80237f
  800095:	e8 34 04 00 00       	call   8004ce <_panic>
	int handle2 = sys_ipc_create_mailbox("MainMB2");
  80009a:	83 ec 0c             	sub    $0xc,%esp
  80009d:	68 8d 23 80 00       	push   $0x80238d
  8000a2:	e8 9d 1f 00 00       	call   802044 <sys_ipc_create_mailbox>
  8000a7:	83 c4 10             	add    $0x10,%esp
  8000aa:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (handle2 < 0) {panic("%~Failed to create MB\n"); }
  8000ad:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8000b1:	79 14                	jns    8000c7 <_main+0x8f>
  8000b3:	83 ec 04             	sub    $0x4,%esp
  8000b6:	68 68 23 80 00       	push   $0x802368
  8000bb:	6a 1b                	push   $0x1b
  8000bd:	68 7f 23 80 00       	push   $0x80237f
  8000c2:	e8 07 04 00 00       	call   8004ce <_panic>

	for (int i = 3; i <= MB_MAX_HANDLES; ++i)
  8000c7:	c7 45 f4 03 00 00 00 	movl   $0x3,-0xc(%ebp)
  8000ce:	e9 89 00 00 00       	jmp    80015c <_main+0x124>
	{
		char prefix[NAMELEN] = "Main";
  8000d3:	c7 85 14 ff ff ff 4d 	movl   $0x6e69614d,-0xec(%ebp)
  8000da:	61 69 6e 
  8000dd:	c7 85 18 ff ff ff 00 	movl   $0x0,-0xe8(%ebp)
  8000e4:	00 00 00 
  8000e7:	8d 95 1c ff ff ff    	lea    -0xe4(%ebp),%edx
  8000ed:	b9 0e 00 00 00       	mov    $0xe,%ecx
  8000f2:	b8 00 00 00 00       	mov    $0x0,%eax
  8000f7:	89 d7                	mov    %edx,%edi
  8000f9:	f3 ab                	rep stos %eax,%es:(%edi)
		char MBIndex[4];
		ltostr(i, MBIndex);
  8000fb:	83 ec 08             	sub    $0x8,%esp
  8000fe:	8d 45 94             	lea    -0x6c(%ebp),%eax
  800101:	50                   	push   %eax
  800102:	ff 75 f4             	pushl  -0xc(%ebp)
  800105:	e8 c0 12 00 00       	call   8013ca <ltostr>
  80010a:	83 c4 10             	add    $0x10,%esp
		char MBName[NAMELEN];
		strcconcat(prefix, MBIndex, MBName);
  80010d:	83 ec 04             	sub    $0x4,%esp
  800110:	8d 85 54 ff ff ff    	lea    -0xac(%ebp),%eax
  800116:	50                   	push   %eax
  800117:	8d 45 94             	lea    -0x6c(%ebp),%eax
  80011a:	50                   	push   %eax
  80011b:	8d 85 14 ff ff ff    	lea    -0xec(%ebp),%eax
  800121:	50                   	push   %eax
  800122:	e8 7c 13 00 00       	call   8014a3 <strcconcat>
  800127:	83 c4 10             	add    $0x10,%esp
		int handle = sys_ipc_create_mailbox(MBName);
  80012a:	83 ec 0c             	sub    $0xc,%esp
  80012d:	8d 85 54 ff ff ff    	lea    -0xac(%ebp),%eax
  800133:	50                   	push   %eax
  800134:	e8 0b 1f 00 00       	call   802044 <sys_ipc_create_mailbox>
  800139:	83 c4 10             	add    $0x10,%esp
  80013c:	89 45 e0             	mov    %eax,-0x20(%ebp)
		if (handle < 0) {panic("%~Failed to create MB\n"); }
  80013f:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800143:	79 14                	jns    800159 <_main+0x121>
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	68 68 23 80 00       	push   $0x802368
  80014d:	6a 25                	push   $0x25
  80014f:	68 7f 23 80 00       	push   $0x80237f
  800154:	e8 75 03 00 00       	call   8004ce <_panic>
	int handle1 = sys_ipc_create_mailbox("MainMB1");
	if (handle1 < 0) {panic("%~Failed to create MB\n"); }
	int handle2 = sys_ipc_create_mailbox("MainMB2");
	if (handle2 < 0) {panic("%~Failed to create MB\n"); }

	for (int i = 3; i <= MB_MAX_HANDLES; ++i)
  800159:	ff 45 f4             	incl   -0xc(%ebp)
  80015c:	83 7d f4 20          	cmpl   $0x20,-0xc(%ebp)
  800160:	0f 8e 6d ff ff ff    	jle    8000d3 <_main+0x9b>
		strcconcat(prefix, MBIndex, MBName);
		int handle = sys_ipc_create_mailbox(MBName);
		if (handle < 0) {panic("%~Failed to create MB\n"); }
	}
	//Load & Run Validation Program
	int32 envIdValidation = sys_create_env("ipc2_validations", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size) ,(myEnv->percentage_of_WS_pages_to_be_removed));
  800166:	a1 20 30 80 00       	mov    0x803020,%eax
  80016b:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  800171:	a1 20 30 80 00       	mov    0x803020,%eax
  800176:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  80017c:	a1 20 30 80 00       	mov    0x803020,%eax
  800181:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  800187:	51                   	push   %ecx
  800188:	52                   	push   %edx
  800189:	50                   	push   %eax
  80018a:	68 95 23 80 00       	push   $0x802395
  80018f:	e8 66 17 00 00       	call   8018fa <sys_create_env>
  800194:	83 c4 10             	add    $0x10,%esp
  800197:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (envIdValidation == E_ENV_CREATION_ERROR)
  80019a:	83 7d dc ee          	cmpl   $0xffffffee,-0x24(%ebp)
  80019e:	75 14                	jne    8001b4 <_main+0x17c>
		panic("NO AVAILABLE ENVs...");
  8001a0:	83 ec 04             	sub    $0x4,%esp
  8001a3:	68 a6 23 80 00       	push   $0x8023a6
  8001a8:	6a 2a                	push   $0x2a
  8001aa:	68 7f 23 80 00       	push   $0x80237f
  8001af:	e8 1a 03 00 00       	call   8004ce <_panic>
	sys_run_env(envIdValidation);
  8001b4:	83 ec 0c             	sub    $0xc,%esp
  8001b7:	ff 75 dc             	pushl  -0x24(%ebp)
  8001ba:	e8 59 17 00 00       	call   801918 <sys_run_env>
  8001bf:	83 c4 10             	add    $0x10,%esp

	//Wait for signal from "validations" to start loading & running ipc2_sender0
	while (gettst() != 1)
  8001c2:	eb 10                	jmp    8001d4 <_main+0x19c>
	{
		env_sleep(500);
  8001c4:	83 ec 0c             	sub    $0xc,%esp
  8001c7:	68 f4 01 00 00       	push   $0x1f4
  8001cc:	e8 23 1a 00 00       	call   801bf4 <env_sleep>
  8001d1:	83 c4 10             	add    $0x10,%esp
	if (envIdValidation == E_ENV_CREATION_ERROR)
		panic("NO AVAILABLE ENVs...");
	sys_run_env(envIdValidation);

	//Wait for signal from "validations" to start loading & running ipc2_sender0
	while (gettst() != 1)
  8001d4:	e8 b1 18 00 00       	call   801a8a <gettst>
  8001d9:	83 f8 01             	cmp    $0x1,%eax
  8001dc:	75 e6                	jne    8001c4 <_main+0x18c>
	{
		env_sleep(500);
	}

	//Load & run different instances from ipc2_sender0 that connect to MainMB2
	for (int i = 0; i < MB_MAX_SENDERS; ++i)
  8001de:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8001e5:	eb 5f                	jmp    800246 <_main+0x20e>
	{
		int32 envIdSender = sys_create_env("ipc2_sender0", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size) ,(myEnv->percentage_of_WS_pages_to_be_removed));
  8001e7:	a1 20 30 80 00       	mov    0x803020,%eax
  8001ec:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  8001f2:	a1 20 30 80 00       	mov    0x803020,%eax
  8001f7:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  8001fd:	a1 20 30 80 00       	mov    0x803020,%eax
  800202:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  800208:	51                   	push   %ecx
  800209:	52                   	push   %edx
  80020a:	50                   	push   %eax
  80020b:	68 bb 23 80 00       	push   $0x8023bb
  800210:	e8 e5 16 00 00       	call   8018fa <sys_create_env>
  800215:	83 c4 10             	add    $0x10,%esp
  800218:	89 45 d8             	mov    %eax,-0x28(%ebp)
		if (envIdSender == E_ENV_CREATION_ERROR)
  80021b:	83 7d d8 ee          	cmpl   $0xffffffee,-0x28(%ebp)
  80021f:	75 14                	jne    800235 <_main+0x1fd>
			panic("NO AVAILABLE ENVs...");
  800221:	83 ec 04             	sub    $0x4,%esp
  800224:	68 a6 23 80 00       	push   $0x8023a6
  800229:	6a 38                	push   $0x38
  80022b:	68 7f 23 80 00       	push   $0x80237f
  800230:	e8 99 02 00 00       	call   8004ce <_panic>
		sys_run_env(envIdSender);
  800235:	83 ec 0c             	sub    $0xc,%esp
  800238:	ff 75 d8             	pushl  -0x28(%ebp)
  80023b:	e8 d8 16 00 00       	call   801918 <sys_run_env>
  800240:	83 c4 10             	add    $0x10,%esp
	{
		env_sleep(500);
	}

	//Load & run different instances from ipc2_sender0 that connect to MainMB2
	for (int i = 0; i < MB_MAX_SENDERS; ++i)
  800243:	ff 45 f0             	incl   -0x10(%ebp)
  800246:	83 7d f0 3f          	cmpl   $0x3f,-0x10(%ebp)
  80024a:	7e 9b                	jle    8001e7 <_main+0x1af>
		int32 envIdSender = sys_create_env("ipc2_sender0", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size) ,(myEnv->percentage_of_WS_pages_to_be_removed));
		if (envIdSender == E_ENV_CREATION_ERROR)
			panic("NO AVAILABLE ENVs...");
		sys_run_env(envIdSender);
	}
}
  80024c:	90                   	nop
  80024d:	8b 7d fc             	mov    -0x4(%ebp),%edi
  800250:	c9                   	leave  
  800251:	c3                   	ret    

00800252 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800252:	55                   	push   %ebp
  800253:	89 e5                	mov    %esp,%ebp
  800255:	57                   	push   %edi
  800256:	56                   	push   %esi
  800257:	53                   	push   %ebx
  800258:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  80025e:	e8 05 17 00 00       	call   801968 <sys_getenvindex>
  800263:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800266:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800269:	89 d0                	mov    %edx,%eax
  80026b:	c1 e0 03             	shl    $0x3,%eax
  80026e:	01 d0                	add    %edx,%eax
  800270:	c1 e0 05             	shl    $0x5,%eax
  800273:	01 d0                	add    %edx,%eax
  800275:	c1 e0 04             	shl    $0x4,%eax
  800278:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80027d:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800282:	a1 20 30 80 00       	mov    0x803020,%eax
  800287:	8a 40 10             	mov    0x10(%eax),%al
  80028a:	84 c0                	test   %al,%al
  80028c:	74 0d                	je     80029b <libmain+0x49>
		binaryname = myEnv->prog_name;
  80028e:	a1 20 30 80 00       	mov    0x803020,%eax
  800293:	83 c0 10             	add    $0x10,%eax
  800296:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80029b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80029f:	7e 0a                	jle    8002ab <libmain+0x59>
		binaryname = argv[0];
  8002a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002a4:	8b 00                	mov    (%eax),%eax
  8002a6:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  8002ab:	83 ec 08             	sub    $0x8,%esp
  8002ae:	ff 75 0c             	pushl  0xc(%ebp)
  8002b1:	ff 75 08             	pushl  0x8(%ebp)
  8002b4:	e8 7f fd ff ff       	call   800038 <_main>
  8002b9:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8002bc:	a1 00 30 80 00       	mov    0x803000,%eax
  8002c1:	85 c0                	test   %eax,%eax
  8002c3:	0f 84 d3 01 00 00    	je     80049c <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8002c9:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8002cf:	bb 43 25 80 00       	mov    $0x802543,%ebx
  8002d4:	ba 0e 00 00 00       	mov    $0xe,%edx
  8002d9:	89 c7                	mov    %eax,%edi
  8002db:	89 de                	mov    %ebx,%esi
  8002dd:	89 d1                	mov    %edx,%ecx
  8002df:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8002e1:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8002e7:	b9 56 00 00 00       	mov    $0x56,%ecx
  8002ec:	b0 00                	mov    $0x0,%al
  8002ee:	89 d7                	mov    %edx,%edi
  8002f0:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8002f2:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8002f9:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8002fc:	83 ec 08             	sub    $0x8,%esp
  8002ff:	50                   	push   %eax
  800300:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800306:	50                   	push   %eax
  800307:	e8 5c 18 00 00       	call   801b68 <sys_utilities>
  80030c:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80030f:	e8 dc 13 00 00       	call   8016f0 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800314:	83 ec 0c             	sub    $0xc,%esp
  800317:	68 e0 23 80 00       	push   $0x8023e0
  80031c:	e8 7b 04 00 00       	call   80079c <cprintf>
  800321:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800324:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800327:	85 c0                	test   %eax,%eax
  800329:	74 58                	je     800383 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80032b:	e8 56 18 00 00       	call   801b86 <sys_get_optimal_num_faults>
  800330:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800333:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800339:	bb a7 25 80 00       	mov    $0x8025a7,%ebx
  80033e:	ba 11 00 00 00       	mov    $0x11,%edx
  800343:	89 c7                	mov    %eax,%edi
  800345:	89 de                	mov    %ebx,%esi
  800347:	89 d1                	mov    %edx,%ecx
  800349:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80034b:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80034e:	b9 53 00 00 00       	mov    $0x53,%ecx
  800353:	b0 00                	mov    $0x0,%al
  800355:	89 d7                	mov    %edx,%edi
  800357:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800359:	83 ec 08             	sub    $0x8,%esp
  80035c:	ff 75 dc             	pushl  -0x24(%ebp)
  80035f:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800365:	50                   	push   %eax
  800366:	e8 fd 17 00 00       	call   801b68 <sys_utilities>
  80036b:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80036e:	83 ec 08             	sub    $0x8,%esp
  800371:	ff 75 dc             	pushl  -0x24(%ebp)
  800374:	68 08 24 80 00       	push   $0x802408
  800379:	e8 1e 04 00 00       	call   80079c <cprintf>
  80037e:	83 c4 10             	add    $0x10,%esp
  800381:	eb 59                	jmp    8003dc <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800383:	a1 20 30 80 00       	mov    0x803020,%eax
  800388:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  80038e:	a1 20 30 80 00       	mov    0x803020,%eax
  800393:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800399:	83 ec 04             	sub    $0x4,%esp
  80039c:	52                   	push   %edx
  80039d:	50                   	push   %eax
  80039e:	68 2c 24 80 00       	push   $0x80242c
  8003a3:	e8 f4 03 00 00       	call   80079c <cprintf>
  8003a8:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8003ab:	a1 20 30 80 00       	mov    0x803020,%eax
  8003b0:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8003b6:	a1 20 30 80 00       	mov    0x803020,%eax
  8003bb:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8003c1:	a1 20 30 80 00       	mov    0x803020,%eax
  8003c6:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8003cc:	51                   	push   %ecx
  8003cd:	52                   	push   %edx
  8003ce:	50                   	push   %eax
  8003cf:	68 58 24 80 00       	push   $0x802458
  8003d4:	e8 c3 03 00 00       	call   80079c <cprintf>
  8003d9:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8003dc:	a1 20 30 80 00       	mov    0x803020,%eax
  8003e1:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8003e7:	83 ec 08             	sub    $0x8,%esp
  8003ea:	50                   	push   %eax
  8003eb:	68 b5 24 80 00       	push   $0x8024b5
  8003f0:	e8 a7 03 00 00       	call   80079c <cprintf>
  8003f5:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8003f8:	83 ec 0c             	sub    $0xc,%esp
  8003fb:	68 ce 24 80 00       	push   $0x8024ce
  800400:	e8 97 03 00 00       	call   80079c <cprintf>
  800405:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800408:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80040f:	eb 28                	jmp    800439 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800411:	a1 20 30 80 00       	mov    0x803020,%eax
  800416:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800419:	81 c2 74 04 00 00    	add    $0x474,%edx
  80041f:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800422:	83 ec 04             	sub    $0x4,%esp
  800425:	50                   	push   %eax
  800426:	ff 75 e4             	pushl  -0x1c(%ebp)
  800429:	68 ea 24 80 00       	push   $0x8024ea
  80042e:	e8 69 03 00 00       	call   80079c <cprintf>
  800433:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800436:	ff 45 e4             	incl   -0x1c(%ebp)
  800439:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  80043d:	7e d2                	jle    800411 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  80043f:	83 ec 0c             	sub    $0xc,%esp
  800442:	68 f9 24 80 00       	push   $0x8024f9
  800447:	e8 50 03 00 00       	call   80079c <cprintf>
  80044c:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  80044f:	a1 20 30 80 00       	mov    0x803020,%eax
  800454:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80045a:	83 ec 08             	sub    $0x8,%esp
  80045d:	50                   	push   %eax
  80045e:	68 00 25 80 00       	push   $0x802500
  800463:	e8 34 03 00 00       	call   80079c <cprintf>
  800468:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80046b:	a1 20 30 80 00       	mov    0x803020,%eax
  800470:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800476:	83 ec 08             	sub    $0x8,%esp
  800479:	50                   	push   %eax
  80047a:	68 20 25 80 00       	push   $0x802520
  80047f:	e8 18 03 00 00       	call   80079c <cprintf>
  800484:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800487:	83 ec 0c             	sub    $0xc,%esp
  80048a:	68 e0 23 80 00       	push   $0x8023e0
  80048f:	e8 08 03 00 00       	call   80079c <cprintf>
  800494:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800497:	e8 6e 12 00 00       	call   80170a <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80049c:	e8 1f 00 00 00       	call   8004c0 <exit>
}
  8004a1:	90                   	nop
  8004a2:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8004a5:	5b                   	pop    %ebx
  8004a6:	5e                   	pop    %esi
  8004a7:	5f                   	pop    %edi
  8004a8:	5d                   	pop    %ebp
  8004a9:	c3                   	ret    

008004aa <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8004aa:	55                   	push   %ebp
  8004ab:	89 e5                	mov    %esp,%ebp
  8004ad:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8004b0:	83 ec 0c             	sub    $0xc,%esp
  8004b3:	6a 00                	push   $0x0
  8004b5:	e8 7a 14 00 00       	call   801934 <sys_destroy_env>
  8004ba:	83 c4 10             	add    $0x10,%esp
}
  8004bd:	90                   	nop
  8004be:	c9                   	leave  
  8004bf:	c3                   	ret    

008004c0 <exit>:

void
exit(void)
{
  8004c0:	55                   	push   %ebp
  8004c1:	89 e5                	mov    %esp,%ebp
  8004c3:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8004c6:	e8 cf 14 00 00       	call   80199a <sys_exit_env>
}
  8004cb:	90                   	nop
  8004cc:	c9                   	leave  
  8004cd:	c3                   	ret    

008004ce <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8004ce:	55                   	push   %ebp
  8004cf:	89 e5                	mov    %esp,%ebp
  8004d1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8004d4:	8d 45 10             	lea    0x10(%ebp),%eax
  8004d7:	83 c0 04             	add    $0x4,%eax
  8004da:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8004dd:	a1 28 31 80 00       	mov    0x803128,%eax
  8004e2:	85 c0                	test   %eax,%eax
  8004e4:	74 16                	je     8004fc <_panic+0x2e>
		cprintf("%s: ", argv0);
  8004e6:	a1 28 31 80 00       	mov    0x803128,%eax
  8004eb:	83 ec 08             	sub    $0x8,%esp
  8004ee:	50                   	push   %eax
  8004ef:	68 0c 26 80 00       	push   $0x80260c
  8004f4:	e8 a3 02 00 00       	call   80079c <cprintf>
  8004f9:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8004fc:	a1 04 30 80 00       	mov    0x803004,%eax
  800501:	83 ec 0c             	sub    $0xc,%esp
  800504:	ff 75 0c             	pushl  0xc(%ebp)
  800507:	ff 75 08             	pushl  0x8(%ebp)
  80050a:	50                   	push   %eax
  80050b:	68 14 26 80 00       	push   $0x802614
  800510:	6a 74                	push   $0x74
  800512:	e8 b2 02 00 00       	call   8007c9 <cprintf_colored>
  800517:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80051a:	8b 45 10             	mov    0x10(%ebp),%eax
  80051d:	83 ec 08             	sub    $0x8,%esp
  800520:	ff 75 f4             	pushl  -0xc(%ebp)
  800523:	50                   	push   %eax
  800524:	e8 04 02 00 00       	call   80072d <vcprintf>
  800529:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80052c:	83 ec 08             	sub    $0x8,%esp
  80052f:	6a 00                	push   $0x0
  800531:	68 3c 26 80 00       	push   $0x80263c
  800536:	e8 f2 01 00 00       	call   80072d <vcprintf>
  80053b:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80053e:	e8 7d ff ff ff       	call   8004c0 <exit>

	// should not return here
	while (1) ;
  800543:	eb fe                	jmp    800543 <_panic+0x75>

00800545 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800545:	55                   	push   %ebp
  800546:	89 e5                	mov    %esp,%ebp
  800548:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80054b:	a1 20 30 80 00       	mov    0x803020,%eax
  800550:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800556:	8b 45 0c             	mov    0xc(%ebp),%eax
  800559:	39 c2                	cmp    %eax,%edx
  80055b:	74 14                	je     800571 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80055d:	83 ec 04             	sub    $0x4,%esp
  800560:	68 40 26 80 00       	push   $0x802640
  800565:	6a 26                	push   $0x26
  800567:	68 8c 26 80 00       	push   $0x80268c
  80056c:	e8 5d ff ff ff       	call   8004ce <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800571:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800578:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80057f:	e9 c5 00 00 00       	jmp    800649 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800584:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800587:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80058e:	8b 45 08             	mov    0x8(%ebp),%eax
  800591:	01 d0                	add    %edx,%eax
  800593:	8b 00                	mov    (%eax),%eax
  800595:	85 c0                	test   %eax,%eax
  800597:	75 08                	jne    8005a1 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800599:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80059c:	e9 a5 00 00 00       	jmp    800646 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8005a1:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005a8:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8005af:	eb 69                	jmp    80061a <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8005b1:	a1 20 30 80 00       	mov    0x803020,%eax
  8005b6:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8005bc:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8005bf:	89 d0                	mov    %edx,%eax
  8005c1:	01 c0                	add    %eax,%eax
  8005c3:	01 d0                	add    %edx,%eax
  8005c5:	c1 e0 03             	shl    $0x3,%eax
  8005c8:	01 c8                	add    %ecx,%eax
  8005ca:	8a 40 04             	mov    0x4(%eax),%al
  8005cd:	84 c0                	test   %al,%al
  8005cf:	75 46                	jne    800617 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8005d1:	a1 20 30 80 00       	mov    0x803020,%eax
  8005d6:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8005dc:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8005df:	89 d0                	mov    %edx,%eax
  8005e1:	01 c0                	add    %eax,%eax
  8005e3:	01 d0                	add    %edx,%eax
  8005e5:	c1 e0 03             	shl    $0x3,%eax
  8005e8:	01 c8                	add    %ecx,%eax
  8005ea:	8b 00                	mov    (%eax),%eax
  8005ec:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8005ef:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8005f2:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8005f7:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8005f9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005fc:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800603:	8b 45 08             	mov    0x8(%ebp),%eax
  800606:	01 c8                	add    %ecx,%eax
  800608:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80060a:	39 c2                	cmp    %eax,%edx
  80060c:	75 09                	jne    800617 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80060e:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800615:	eb 15                	jmp    80062c <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800617:	ff 45 e8             	incl   -0x18(%ebp)
  80061a:	a1 20 30 80 00       	mov    0x803020,%eax
  80061f:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800625:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800628:	39 c2                	cmp    %eax,%edx
  80062a:	77 85                	ja     8005b1 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80062c:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800630:	75 14                	jne    800646 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800632:	83 ec 04             	sub    $0x4,%esp
  800635:	68 98 26 80 00       	push   $0x802698
  80063a:	6a 3a                	push   $0x3a
  80063c:	68 8c 26 80 00       	push   $0x80268c
  800641:	e8 88 fe ff ff       	call   8004ce <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800646:	ff 45 f0             	incl   -0x10(%ebp)
  800649:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80064c:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80064f:	0f 8c 2f ff ff ff    	jl     800584 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800655:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80065c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800663:	eb 26                	jmp    80068b <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800665:	a1 20 30 80 00       	mov    0x803020,%eax
  80066a:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800670:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800673:	89 d0                	mov    %edx,%eax
  800675:	01 c0                	add    %eax,%eax
  800677:	01 d0                	add    %edx,%eax
  800679:	c1 e0 03             	shl    $0x3,%eax
  80067c:	01 c8                	add    %ecx,%eax
  80067e:	8a 40 04             	mov    0x4(%eax),%al
  800681:	3c 01                	cmp    $0x1,%al
  800683:	75 03                	jne    800688 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800685:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800688:	ff 45 e0             	incl   -0x20(%ebp)
  80068b:	a1 20 30 80 00       	mov    0x803020,%eax
  800690:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800696:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800699:	39 c2                	cmp    %eax,%edx
  80069b:	77 c8                	ja     800665 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  80069d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006a0:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8006a3:	74 14                	je     8006b9 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8006a5:	83 ec 04             	sub    $0x4,%esp
  8006a8:	68 ec 26 80 00       	push   $0x8026ec
  8006ad:	6a 44                	push   $0x44
  8006af:	68 8c 26 80 00       	push   $0x80268c
  8006b4:	e8 15 fe ff ff       	call   8004ce <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8006b9:	90                   	nop
  8006ba:	c9                   	leave  
  8006bb:	c3                   	ret    

008006bc <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8006bc:	55                   	push   %ebp
  8006bd:	89 e5                	mov    %esp,%ebp
  8006bf:	53                   	push   %ebx
  8006c0:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8006c3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006c6:	8b 00                	mov    (%eax),%eax
  8006c8:	8d 48 01             	lea    0x1(%eax),%ecx
  8006cb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006ce:	89 0a                	mov    %ecx,(%edx)
  8006d0:	8b 55 08             	mov    0x8(%ebp),%edx
  8006d3:	88 d1                	mov    %dl,%cl
  8006d5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006d8:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8006dc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006df:	8b 00                	mov    (%eax),%eax
  8006e1:	3d ff 00 00 00       	cmp    $0xff,%eax
  8006e6:	75 30                	jne    800718 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8006e8:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  8006ee:	a0 40 30 80 00       	mov    0x803040,%al
  8006f3:	0f b6 c0             	movzbl %al,%eax
  8006f6:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8006f9:	8b 09                	mov    (%ecx),%ecx
  8006fb:	89 cb                	mov    %ecx,%ebx
  8006fd:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800700:	83 c1 08             	add    $0x8,%ecx
  800703:	52                   	push   %edx
  800704:	50                   	push   %eax
  800705:	53                   	push   %ebx
  800706:	51                   	push   %ecx
  800707:	e8 a0 0f 00 00       	call   8016ac <sys_cputs>
  80070c:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80070f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800712:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800718:	8b 45 0c             	mov    0xc(%ebp),%eax
  80071b:	8b 40 04             	mov    0x4(%eax),%eax
  80071e:	8d 50 01             	lea    0x1(%eax),%edx
  800721:	8b 45 0c             	mov    0xc(%ebp),%eax
  800724:	89 50 04             	mov    %edx,0x4(%eax)
}
  800727:	90                   	nop
  800728:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80072b:	c9                   	leave  
  80072c:	c3                   	ret    

0080072d <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80072d:	55                   	push   %ebp
  80072e:	89 e5                	mov    %esp,%ebp
  800730:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800736:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80073d:	00 00 00 
	b.cnt = 0;
  800740:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800747:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80074a:	ff 75 0c             	pushl  0xc(%ebp)
  80074d:	ff 75 08             	pushl  0x8(%ebp)
  800750:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800756:	50                   	push   %eax
  800757:	68 bc 06 80 00       	push   $0x8006bc
  80075c:	e8 5a 02 00 00       	call   8009bb <vprintfmt>
  800761:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800764:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  80076a:	a0 40 30 80 00       	mov    0x803040,%al
  80076f:	0f b6 c0             	movzbl %al,%eax
  800772:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800778:	52                   	push   %edx
  800779:	50                   	push   %eax
  80077a:	51                   	push   %ecx
  80077b:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800781:	83 c0 08             	add    $0x8,%eax
  800784:	50                   	push   %eax
  800785:	e8 22 0f 00 00       	call   8016ac <sys_cputs>
  80078a:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  80078d:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800794:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80079a:	c9                   	leave  
  80079b:	c3                   	ret    

0080079c <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  80079c:	55                   	push   %ebp
  80079d:	89 e5                	mov    %esp,%ebp
  80079f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8007a2:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  8007a9:	8d 45 0c             	lea    0xc(%ebp),%eax
  8007ac:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8007af:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b2:	83 ec 08             	sub    $0x8,%esp
  8007b5:	ff 75 f4             	pushl  -0xc(%ebp)
  8007b8:	50                   	push   %eax
  8007b9:	e8 6f ff ff ff       	call   80072d <vcprintf>
  8007be:	83 c4 10             	add    $0x10,%esp
  8007c1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8007c4:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8007c7:	c9                   	leave  
  8007c8:	c3                   	ret    

008007c9 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8007c9:	55                   	push   %ebp
  8007ca:	89 e5                	mov    %esp,%ebp
  8007cc:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8007cf:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8007d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d9:	c1 e0 08             	shl    $0x8,%eax
  8007dc:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  8007e1:	8d 45 0c             	lea    0xc(%ebp),%eax
  8007e4:	83 c0 04             	add    $0x4,%eax
  8007e7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8007ea:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007ed:	83 ec 08             	sub    $0x8,%esp
  8007f0:	ff 75 f4             	pushl  -0xc(%ebp)
  8007f3:	50                   	push   %eax
  8007f4:	e8 34 ff ff ff       	call   80072d <vcprintf>
  8007f9:	83 c4 10             	add    $0x10,%esp
  8007fc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8007ff:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  800806:	07 00 00 

	return cnt;
  800809:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80080c:	c9                   	leave  
  80080d:	c3                   	ret    

0080080e <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80080e:	55                   	push   %ebp
  80080f:	89 e5                	mov    %esp,%ebp
  800811:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800814:	e8 d7 0e 00 00       	call   8016f0 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800819:	8d 45 0c             	lea    0xc(%ebp),%eax
  80081c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80081f:	8b 45 08             	mov    0x8(%ebp),%eax
  800822:	83 ec 08             	sub    $0x8,%esp
  800825:	ff 75 f4             	pushl  -0xc(%ebp)
  800828:	50                   	push   %eax
  800829:	e8 ff fe ff ff       	call   80072d <vcprintf>
  80082e:	83 c4 10             	add    $0x10,%esp
  800831:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800834:	e8 d1 0e 00 00       	call   80170a <sys_unlock_cons>
	return cnt;
  800839:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80083c:	c9                   	leave  
  80083d:	c3                   	ret    

0080083e <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80083e:	55                   	push   %ebp
  80083f:	89 e5                	mov    %esp,%ebp
  800841:	53                   	push   %ebx
  800842:	83 ec 14             	sub    $0x14,%esp
  800845:	8b 45 10             	mov    0x10(%ebp),%eax
  800848:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80084b:	8b 45 14             	mov    0x14(%ebp),%eax
  80084e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800851:	8b 45 18             	mov    0x18(%ebp),%eax
  800854:	ba 00 00 00 00       	mov    $0x0,%edx
  800859:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80085c:	77 55                	ja     8008b3 <printnum+0x75>
  80085e:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800861:	72 05                	jb     800868 <printnum+0x2a>
  800863:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800866:	77 4b                	ja     8008b3 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800868:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80086b:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80086e:	8b 45 18             	mov    0x18(%ebp),%eax
  800871:	ba 00 00 00 00       	mov    $0x0,%edx
  800876:	52                   	push   %edx
  800877:	50                   	push   %eax
  800878:	ff 75 f4             	pushl  -0xc(%ebp)
  80087b:	ff 75 f0             	pushl  -0x10(%ebp)
  80087e:	e8 69 18 00 00       	call   8020ec <__udivdi3>
  800883:	83 c4 10             	add    $0x10,%esp
  800886:	83 ec 04             	sub    $0x4,%esp
  800889:	ff 75 20             	pushl  0x20(%ebp)
  80088c:	53                   	push   %ebx
  80088d:	ff 75 18             	pushl  0x18(%ebp)
  800890:	52                   	push   %edx
  800891:	50                   	push   %eax
  800892:	ff 75 0c             	pushl  0xc(%ebp)
  800895:	ff 75 08             	pushl  0x8(%ebp)
  800898:	e8 a1 ff ff ff       	call   80083e <printnum>
  80089d:	83 c4 20             	add    $0x20,%esp
  8008a0:	eb 1a                	jmp    8008bc <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8008a2:	83 ec 08             	sub    $0x8,%esp
  8008a5:	ff 75 0c             	pushl  0xc(%ebp)
  8008a8:	ff 75 20             	pushl  0x20(%ebp)
  8008ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ae:	ff d0                	call   *%eax
  8008b0:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8008b3:	ff 4d 1c             	decl   0x1c(%ebp)
  8008b6:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8008ba:	7f e6                	jg     8008a2 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8008bc:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8008bf:	bb 00 00 00 00       	mov    $0x0,%ebx
  8008c4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008c7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008ca:	53                   	push   %ebx
  8008cb:	51                   	push   %ecx
  8008cc:	52                   	push   %edx
  8008cd:	50                   	push   %eax
  8008ce:	e8 29 19 00 00       	call   8021fc <__umoddi3>
  8008d3:	83 c4 10             	add    $0x10,%esp
  8008d6:	05 54 29 80 00       	add    $0x802954,%eax
  8008db:	8a 00                	mov    (%eax),%al
  8008dd:	0f be c0             	movsbl %al,%eax
  8008e0:	83 ec 08             	sub    $0x8,%esp
  8008e3:	ff 75 0c             	pushl  0xc(%ebp)
  8008e6:	50                   	push   %eax
  8008e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ea:	ff d0                	call   *%eax
  8008ec:	83 c4 10             	add    $0x10,%esp
}
  8008ef:	90                   	nop
  8008f0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8008f3:	c9                   	leave  
  8008f4:	c3                   	ret    

008008f5 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8008f5:	55                   	push   %ebp
  8008f6:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8008f8:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8008fc:	7e 1c                	jle    80091a <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8008fe:	8b 45 08             	mov    0x8(%ebp),%eax
  800901:	8b 00                	mov    (%eax),%eax
  800903:	8d 50 08             	lea    0x8(%eax),%edx
  800906:	8b 45 08             	mov    0x8(%ebp),%eax
  800909:	89 10                	mov    %edx,(%eax)
  80090b:	8b 45 08             	mov    0x8(%ebp),%eax
  80090e:	8b 00                	mov    (%eax),%eax
  800910:	83 e8 08             	sub    $0x8,%eax
  800913:	8b 50 04             	mov    0x4(%eax),%edx
  800916:	8b 00                	mov    (%eax),%eax
  800918:	eb 40                	jmp    80095a <getuint+0x65>
	else if (lflag)
  80091a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80091e:	74 1e                	je     80093e <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800920:	8b 45 08             	mov    0x8(%ebp),%eax
  800923:	8b 00                	mov    (%eax),%eax
  800925:	8d 50 04             	lea    0x4(%eax),%edx
  800928:	8b 45 08             	mov    0x8(%ebp),%eax
  80092b:	89 10                	mov    %edx,(%eax)
  80092d:	8b 45 08             	mov    0x8(%ebp),%eax
  800930:	8b 00                	mov    (%eax),%eax
  800932:	83 e8 04             	sub    $0x4,%eax
  800935:	8b 00                	mov    (%eax),%eax
  800937:	ba 00 00 00 00       	mov    $0x0,%edx
  80093c:	eb 1c                	jmp    80095a <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80093e:	8b 45 08             	mov    0x8(%ebp),%eax
  800941:	8b 00                	mov    (%eax),%eax
  800943:	8d 50 04             	lea    0x4(%eax),%edx
  800946:	8b 45 08             	mov    0x8(%ebp),%eax
  800949:	89 10                	mov    %edx,(%eax)
  80094b:	8b 45 08             	mov    0x8(%ebp),%eax
  80094e:	8b 00                	mov    (%eax),%eax
  800950:	83 e8 04             	sub    $0x4,%eax
  800953:	8b 00                	mov    (%eax),%eax
  800955:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80095a:	5d                   	pop    %ebp
  80095b:	c3                   	ret    

0080095c <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80095c:	55                   	push   %ebp
  80095d:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80095f:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800963:	7e 1c                	jle    800981 <getint+0x25>
		return va_arg(*ap, long long);
  800965:	8b 45 08             	mov    0x8(%ebp),%eax
  800968:	8b 00                	mov    (%eax),%eax
  80096a:	8d 50 08             	lea    0x8(%eax),%edx
  80096d:	8b 45 08             	mov    0x8(%ebp),%eax
  800970:	89 10                	mov    %edx,(%eax)
  800972:	8b 45 08             	mov    0x8(%ebp),%eax
  800975:	8b 00                	mov    (%eax),%eax
  800977:	83 e8 08             	sub    $0x8,%eax
  80097a:	8b 50 04             	mov    0x4(%eax),%edx
  80097d:	8b 00                	mov    (%eax),%eax
  80097f:	eb 38                	jmp    8009b9 <getint+0x5d>
	else if (lflag)
  800981:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800985:	74 1a                	je     8009a1 <getint+0x45>
		return va_arg(*ap, long);
  800987:	8b 45 08             	mov    0x8(%ebp),%eax
  80098a:	8b 00                	mov    (%eax),%eax
  80098c:	8d 50 04             	lea    0x4(%eax),%edx
  80098f:	8b 45 08             	mov    0x8(%ebp),%eax
  800992:	89 10                	mov    %edx,(%eax)
  800994:	8b 45 08             	mov    0x8(%ebp),%eax
  800997:	8b 00                	mov    (%eax),%eax
  800999:	83 e8 04             	sub    $0x4,%eax
  80099c:	8b 00                	mov    (%eax),%eax
  80099e:	99                   	cltd   
  80099f:	eb 18                	jmp    8009b9 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8009a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a4:	8b 00                	mov    (%eax),%eax
  8009a6:	8d 50 04             	lea    0x4(%eax),%edx
  8009a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ac:	89 10                	mov    %edx,(%eax)
  8009ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b1:	8b 00                	mov    (%eax),%eax
  8009b3:	83 e8 04             	sub    $0x4,%eax
  8009b6:	8b 00                	mov    (%eax),%eax
  8009b8:	99                   	cltd   
}
  8009b9:	5d                   	pop    %ebp
  8009ba:	c3                   	ret    

008009bb <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8009bb:	55                   	push   %ebp
  8009bc:	89 e5                	mov    %esp,%ebp
  8009be:	56                   	push   %esi
  8009bf:	53                   	push   %ebx
  8009c0:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8009c3:	eb 17                	jmp    8009dc <vprintfmt+0x21>
			if (ch == '\0')
  8009c5:	85 db                	test   %ebx,%ebx
  8009c7:	0f 84 c1 03 00 00    	je     800d8e <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8009cd:	83 ec 08             	sub    $0x8,%esp
  8009d0:	ff 75 0c             	pushl  0xc(%ebp)
  8009d3:	53                   	push   %ebx
  8009d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d7:	ff d0                	call   *%eax
  8009d9:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8009dc:	8b 45 10             	mov    0x10(%ebp),%eax
  8009df:	8d 50 01             	lea    0x1(%eax),%edx
  8009e2:	89 55 10             	mov    %edx,0x10(%ebp)
  8009e5:	8a 00                	mov    (%eax),%al
  8009e7:	0f b6 d8             	movzbl %al,%ebx
  8009ea:	83 fb 25             	cmp    $0x25,%ebx
  8009ed:	75 d6                	jne    8009c5 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8009ef:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8009f3:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8009fa:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800a01:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800a08:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800a0f:	8b 45 10             	mov    0x10(%ebp),%eax
  800a12:	8d 50 01             	lea    0x1(%eax),%edx
  800a15:	89 55 10             	mov    %edx,0x10(%ebp)
  800a18:	8a 00                	mov    (%eax),%al
  800a1a:	0f b6 d8             	movzbl %al,%ebx
  800a1d:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800a20:	83 f8 5b             	cmp    $0x5b,%eax
  800a23:	0f 87 3d 03 00 00    	ja     800d66 <vprintfmt+0x3ab>
  800a29:	8b 04 85 78 29 80 00 	mov    0x802978(,%eax,4),%eax
  800a30:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800a32:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800a36:	eb d7                	jmp    800a0f <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800a38:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800a3c:	eb d1                	jmp    800a0f <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a3e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800a45:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a48:	89 d0                	mov    %edx,%eax
  800a4a:	c1 e0 02             	shl    $0x2,%eax
  800a4d:	01 d0                	add    %edx,%eax
  800a4f:	01 c0                	add    %eax,%eax
  800a51:	01 d8                	add    %ebx,%eax
  800a53:	83 e8 30             	sub    $0x30,%eax
  800a56:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800a59:	8b 45 10             	mov    0x10(%ebp),%eax
  800a5c:	8a 00                	mov    (%eax),%al
  800a5e:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800a61:	83 fb 2f             	cmp    $0x2f,%ebx
  800a64:	7e 3e                	jle    800aa4 <vprintfmt+0xe9>
  800a66:	83 fb 39             	cmp    $0x39,%ebx
  800a69:	7f 39                	jg     800aa4 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a6b:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800a6e:	eb d5                	jmp    800a45 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800a70:	8b 45 14             	mov    0x14(%ebp),%eax
  800a73:	83 c0 04             	add    $0x4,%eax
  800a76:	89 45 14             	mov    %eax,0x14(%ebp)
  800a79:	8b 45 14             	mov    0x14(%ebp),%eax
  800a7c:	83 e8 04             	sub    $0x4,%eax
  800a7f:	8b 00                	mov    (%eax),%eax
  800a81:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800a84:	eb 1f                	jmp    800aa5 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800a86:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a8a:	79 83                	jns    800a0f <vprintfmt+0x54>
				width = 0;
  800a8c:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800a93:	e9 77 ff ff ff       	jmp    800a0f <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800a98:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800a9f:	e9 6b ff ff ff       	jmp    800a0f <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800aa4:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800aa5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800aa9:	0f 89 60 ff ff ff    	jns    800a0f <vprintfmt+0x54>
				width = precision, precision = -1;
  800aaf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800ab2:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800ab5:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800abc:	e9 4e ff ff ff       	jmp    800a0f <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800ac1:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800ac4:	e9 46 ff ff ff       	jmp    800a0f <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800ac9:	8b 45 14             	mov    0x14(%ebp),%eax
  800acc:	83 c0 04             	add    $0x4,%eax
  800acf:	89 45 14             	mov    %eax,0x14(%ebp)
  800ad2:	8b 45 14             	mov    0x14(%ebp),%eax
  800ad5:	83 e8 04             	sub    $0x4,%eax
  800ad8:	8b 00                	mov    (%eax),%eax
  800ada:	83 ec 08             	sub    $0x8,%esp
  800add:	ff 75 0c             	pushl  0xc(%ebp)
  800ae0:	50                   	push   %eax
  800ae1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae4:	ff d0                	call   *%eax
  800ae6:	83 c4 10             	add    $0x10,%esp
			break;
  800ae9:	e9 9b 02 00 00       	jmp    800d89 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800aee:	8b 45 14             	mov    0x14(%ebp),%eax
  800af1:	83 c0 04             	add    $0x4,%eax
  800af4:	89 45 14             	mov    %eax,0x14(%ebp)
  800af7:	8b 45 14             	mov    0x14(%ebp),%eax
  800afa:	83 e8 04             	sub    $0x4,%eax
  800afd:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800aff:	85 db                	test   %ebx,%ebx
  800b01:	79 02                	jns    800b05 <vprintfmt+0x14a>
				err = -err;
  800b03:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800b05:	83 fb 64             	cmp    $0x64,%ebx
  800b08:	7f 0b                	jg     800b15 <vprintfmt+0x15a>
  800b0a:	8b 34 9d c0 27 80 00 	mov    0x8027c0(,%ebx,4),%esi
  800b11:	85 f6                	test   %esi,%esi
  800b13:	75 19                	jne    800b2e <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800b15:	53                   	push   %ebx
  800b16:	68 65 29 80 00       	push   $0x802965
  800b1b:	ff 75 0c             	pushl  0xc(%ebp)
  800b1e:	ff 75 08             	pushl  0x8(%ebp)
  800b21:	e8 70 02 00 00       	call   800d96 <printfmt>
  800b26:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800b29:	e9 5b 02 00 00       	jmp    800d89 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800b2e:	56                   	push   %esi
  800b2f:	68 6e 29 80 00       	push   $0x80296e
  800b34:	ff 75 0c             	pushl  0xc(%ebp)
  800b37:	ff 75 08             	pushl  0x8(%ebp)
  800b3a:	e8 57 02 00 00       	call   800d96 <printfmt>
  800b3f:	83 c4 10             	add    $0x10,%esp
			break;
  800b42:	e9 42 02 00 00       	jmp    800d89 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800b47:	8b 45 14             	mov    0x14(%ebp),%eax
  800b4a:	83 c0 04             	add    $0x4,%eax
  800b4d:	89 45 14             	mov    %eax,0x14(%ebp)
  800b50:	8b 45 14             	mov    0x14(%ebp),%eax
  800b53:	83 e8 04             	sub    $0x4,%eax
  800b56:	8b 30                	mov    (%eax),%esi
  800b58:	85 f6                	test   %esi,%esi
  800b5a:	75 05                	jne    800b61 <vprintfmt+0x1a6>
				p = "(null)";
  800b5c:	be 71 29 80 00       	mov    $0x802971,%esi
			if (width > 0 && padc != '-')
  800b61:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b65:	7e 6d                	jle    800bd4 <vprintfmt+0x219>
  800b67:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800b6b:	74 67                	je     800bd4 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800b6d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b70:	83 ec 08             	sub    $0x8,%esp
  800b73:	50                   	push   %eax
  800b74:	56                   	push   %esi
  800b75:	e8 1e 03 00 00       	call   800e98 <strnlen>
  800b7a:	83 c4 10             	add    $0x10,%esp
  800b7d:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800b80:	eb 16                	jmp    800b98 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800b82:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800b86:	83 ec 08             	sub    $0x8,%esp
  800b89:	ff 75 0c             	pushl  0xc(%ebp)
  800b8c:	50                   	push   %eax
  800b8d:	8b 45 08             	mov    0x8(%ebp),%eax
  800b90:	ff d0                	call   *%eax
  800b92:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800b95:	ff 4d e4             	decl   -0x1c(%ebp)
  800b98:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b9c:	7f e4                	jg     800b82 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800b9e:	eb 34                	jmp    800bd4 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800ba0:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800ba4:	74 1c                	je     800bc2 <vprintfmt+0x207>
  800ba6:	83 fb 1f             	cmp    $0x1f,%ebx
  800ba9:	7e 05                	jle    800bb0 <vprintfmt+0x1f5>
  800bab:	83 fb 7e             	cmp    $0x7e,%ebx
  800bae:	7e 12                	jle    800bc2 <vprintfmt+0x207>
					putch('?', putdat);
  800bb0:	83 ec 08             	sub    $0x8,%esp
  800bb3:	ff 75 0c             	pushl  0xc(%ebp)
  800bb6:	6a 3f                	push   $0x3f
  800bb8:	8b 45 08             	mov    0x8(%ebp),%eax
  800bbb:	ff d0                	call   *%eax
  800bbd:	83 c4 10             	add    $0x10,%esp
  800bc0:	eb 0f                	jmp    800bd1 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800bc2:	83 ec 08             	sub    $0x8,%esp
  800bc5:	ff 75 0c             	pushl  0xc(%ebp)
  800bc8:	53                   	push   %ebx
  800bc9:	8b 45 08             	mov    0x8(%ebp),%eax
  800bcc:	ff d0                	call   *%eax
  800bce:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800bd1:	ff 4d e4             	decl   -0x1c(%ebp)
  800bd4:	89 f0                	mov    %esi,%eax
  800bd6:	8d 70 01             	lea    0x1(%eax),%esi
  800bd9:	8a 00                	mov    (%eax),%al
  800bdb:	0f be d8             	movsbl %al,%ebx
  800bde:	85 db                	test   %ebx,%ebx
  800be0:	74 24                	je     800c06 <vprintfmt+0x24b>
  800be2:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800be6:	78 b8                	js     800ba0 <vprintfmt+0x1e5>
  800be8:	ff 4d e0             	decl   -0x20(%ebp)
  800beb:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800bef:	79 af                	jns    800ba0 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800bf1:	eb 13                	jmp    800c06 <vprintfmt+0x24b>
				putch(' ', putdat);
  800bf3:	83 ec 08             	sub    $0x8,%esp
  800bf6:	ff 75 0c             	pushl  0xc(%ebp)
  800bf9:	6a 20                	push   $0x20
  800bfb:	8b 45 08             	mov    0x8(%ebp),%eax
  800bfe:	ff d0                	call   *%eax
  800c00:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c03:	ff 4d e4             	decl   -0x1c(%ebp)
  800c06:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c0a:	7f e7                	jg     800bf3 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800c0c:	e9 78 01 00 00       	jmp    800d89 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800c11:	83 ec 08             	sub    $0x8,%esp
  800c14:	ff 75 e8             	pushl  -0x18(%ebp)
  800c17:	8d 45 14             	lea    0x14(%ebp),%eax
  800c1a:	50                   	push   %eax
  800c1b:	e8 3c fd ff ff       	call   80095c <getint>
  800c20:	83 c4 10             	add    $0x10,%esp
  800c23:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c26:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800c29:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c2c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c2f:	85 d2                	test   %edx,%edx
  800c31:	79 23                	jns    800c56 <vprintfmt+0x29b>
				putch('-', putdat);
  800c33:	83 ec 08             	sub    $0x8,%esp
  800c36:	ff 75 0c             	pushl  0xc(%ebp)
  800c39:	6a 2d                	push   $0x2d
  800c3b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c3e:	ff d0                	call   *%eax
  800c40:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800c43:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c46:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c49:	f7 d8                	neg    %eax
  800c4b:	83 d2 00             	adc    $0x0,%edx
  800c4e:	f7 da                	neg    %edx
  800c50:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c53:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800c56:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800c5d:	e9 bc 00 00 00       	jmp    800d1e <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800c62:	83 ec 08             	sub    $0x8,%esp
  800c65:	ff 75 e8             	pushl  -0x18(%ebp)
  800c68:	8d 45 14             	lea    0x14(%ebp),%eax
  800c6b:	50                   	push   %eax
  800c6c:	e8 84 fc ff ff       	call   8008f5 <getuint>
  800c71:	83 c4 10             	add    $0x10,%esp
  800c74:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c77:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800c7a:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800c81:	e9 98 00 00 00       	jmp    800d1e <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800c86:	83 ec 08             	sub    $0x8,%esp
  800c89:	ff 75 0c             	pushl  0xc(%ebp)
  800c8c:	6a 58                	push   $0x58
  800c8e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c91:	ff d0                	call   *%eax
  800c93:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800c96:	83 ec 08             	sub    $0x8,%esp
  800c99:	ff 75 0c             	pushl  0xc(%ebp)
  800c9c:	6a 58                	push   $0x58
  800c9e:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca1:	ff d0                	call   *%eax
  800ca3:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800ca6:	83 ec 08             	sub    $0x8,%esp
  800ca9:	ff 75 0c             	pushl  0xc(%ebp)
  800cac:	6a 58                	push   $0x58
  800cae:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb1:	ff d0                	call   *%eax
  800cb3:	83 c4 10             	add    $0x10,%esp
			break;
  800cb6:	e9 ce 00 00 00       	jmp    800d89 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800cbb:	83 ec 08             	sub    $0x8,%esp
  800cbe:	ff 75 0c             	pushl  0xc(%ebp)
  800cc1:	6a 30                	push   $0x30
  800cc3:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc6:	ff d0                	call   *%eax
  800cc8:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800ccb:	83 ec 08             	sub    $0x8,%esp
  800cce:	ff 75 0c             	pushl  0xc(%ebp)
  800cd1:	6a 78                	push   $0x78
  800cd3:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd6:	ff d0                	call   *%eax
  800cd8:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800cdb:	8b 45 14             	mov    0x14(%ebp),%eax
  800cde:	83 c0 04             	add    $0x4,%eax
  800ce1:	89 45 14             	mov    %eax,0x14(%ebp)
  800ce4:	8b 45 14             	mov    0x14(%ebp),%eax
  800ce7:	83 e8 04             	sub    $0x4,%eax
  800cea:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800cec:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cef:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800cf6:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800cfd:	eb 1f                	jmp    800d1e <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800cff:	83 ec 08             	sub    $0x8,%esp
  800d02:	ff 75 e8             	pushl  -0x18(%ebp)
  800d05:	8d 45 14             	lea    0x14(%ebp),%eax
  800d08:	50                   	push   %eax
  800d09:	e8 e7 fb ff ff       	call   8008f5 <getuint>
  800d0e:	83 c4 10             	add    $0x10,%esp
  800d11:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d14:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800d17:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800d1e:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800d22:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d25:	83 ec 04             	sub    $0x4,%esp
  800d28:	52                   	push   %edx
  800d29:	ff 75 e4             	pushl  -0x1c(%ebp)
  800d2c:	50                   	push   %eax
  800d2d:	ff 75 f4             	pushl  -0xc(%ebp)
  800d30:	ff 75 f0             	pushl  -0x10(%ebp)
  800d33:	ff 75 0c             	pushl  0xc(%ebp)
  800d36:	ff 75 08             	pushl  0x8(%ebp)
  800d39:	e8 00 fb ff ff       	call   80083e <printnum>
  800d3e:	83 c4 20             	add    $0x20,%esp
			break;
  800d41:	eb 46                	jmp    800d89 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800d43:	83 ec 08             	sub    $0x8,%esp
  800d46:	ff 75 0c             	pushl  0xc(%ebp)
  800d49:	53                   	push   %ebx
  800d4a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d4d:	ff d0                	call   *%eax
  800d4f:	83 c4 10             	add    $0x10,%esp
			break;
  800d52:	eb 35                	jmp    800d89 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800d54:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800d5b:	eb 2c                	jmp    800d89 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800d5d:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800d64:	eb 23                	jmp    800d89 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800d66:	83 ec 08             	sub    $0x8,%esp
  800d69:	ff 75 0c             	pushl  0xc(%ebp)
  800d6c:	6a 25                	push   $0x25
  800d6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d71:	ff d0                	call   *%eax
  800d73:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800d76:	ff 4d 10             	decl   0x10(%ebp)
  800d79:	eb 03                	jmp    800d7e <vprintfmt+0x3c3>
  800d7b:	ff 4d 10             	decl   0x10(%ebp)
  800d7e:	8b 45 10             	mov    0x10(%ebp),%eax
  800d81:	48                   	dec    %eax
  800d82:	8a 00                	mov    (%eax),%al
  800d84:	3c 25                	cmp    $0x25,%al
  800d86:	75 f3                	jne    800d7b <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800d88:	90                   	nop
		}
	}
  800d89:	e9 35 fc ff ff       	jmp    8009c3 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800d8e:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800d8f:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800d92:	5b                   	pop    %ebx
  800d93:	5e                   	pop    %esi
  800d94:	5d                   	pop    %ebp
  800d95:	c3                   	ret    

00800d96 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800d96:	55                   	push   %ebp
  800d97:	89 e5                	mov    %esp,%ebp
  800d99:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800d9c:	8d 45 10             	lea    0x10(%ebp),%eax
  800d9f:	83 c0 04             	add    $0x4,%eax
  800da2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800da5:	8b 45 10             	mov    0x10(%ebp),%eax
  800da8:	ff 75 f4             	pushl  -0xc(%ebp)
  800dab:	50                   	push   %eax
  800dac:	ff 75 0c             	pushl  0xc(%ebp)
  800daf:	ff 75 08             	pushl  0x8(%ebp)
  800db2:	e8 04 fc ff ff       	call   8009bb <vprintfmt>
  800db7:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800dba:	90                   	nop
  800dbb:	c9                   	leave  
  800dbc:	c3                   	ret    

00800dbd <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800dbd:	55                   	push   %ebp
  800dbe:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800dc0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dc3:	8b 40 08             	mov    0x8(%eax),%eax
  800dc6:	8d 50 01             	lea    0x1(%eax),%edx
  800dc9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dcc:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800dcf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dd2:	8b 10                	mov    (%eax),%edx
  800dd4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dd7:	8b 40 04             	mov    0x4(%eax),%eax
  800dda:	39 c2                	cmp    %eax,%edx
  800ddc:	73 12                	jae    800df0 <sprintputch+0x33>
		*b->buf++ = ch;
  800dde:	8b 45 0c             	mov    0xc(%ebp),%eax
  800de1:	8b 00                	mov    (%eax),%eax
  800de3:	8d 48 01             	lea    0x1(%eax),%ecx
  800de6:	8b 55 0c             	mov    0xc(%ebp),%edx
  800de9:	89 0a                	mov    %ecx,(%edx)
  800deb:	8b 55 08             	mov    0x8(%ebp),%edx
  800dee:	88 10                	mov    %dl,(%eax)
}
  800df0:	90                   	nop
  800df1:	5d                   	pop    %ebp
  800df2:	c3                   	ret    

00800df3 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800df3:	55                   	push   %ebp
  800df4:	89 e5                	mov    %esp,%ebp
  800df6:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800df9:	8b 45 08             	mov    0x8(%ebp),%eax
  800dfc:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800dff:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e02:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e05:	8b 45 08             	mov    0x8(%ebp),%eax
  800e08:	01 d0                	add    %edx,%eax
  800e0a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e0d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800e14:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800e18:	74 06                	je     800e20 <vsnprintf+0x2d>
  800e1a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e1e:	7f 07                	jg     800e27 <vsnprintf+0x34>
		return -E_INVAL;
  800e20:	b8 03 00 00 00       	mov    $0x3,%eax
  800e25:	eb 20                	jmp    800e47 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800e27:	ff 75 14             	pushl  0x14(%ebp)
  800e2a:	ff 75 10             	pushl  0x10(%ebp)
  800e2d:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800e30:	50                   	push   %eax
  800e31:	68 bd 0d 80 00       	push   $0x800dbd
  800e36:	e8 80 fb ff ff       	call   8009bb <vprintfmt>
  800e3b:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800e3e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800e41:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800e44:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800e47:	c9                   	leave  
  800e48:	c3                   	ret    

00800e49 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800e49:	55                   	push   %ebp
  800e4a:	89 e5                	mov    %esp,%ebp
  800e4c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800e4f:	8d 45 10             	lea    0x10(%ebp),%eax
  800e52:	83 c0 04             	add    $0x4,%eax
  800e55:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800e58:	8b 45 10             	mov    0x10(%ebp),%eax
  800e5b:	ff 75 f4             	pushl  -0xc(%ebp)
  800e5e:	50                   	push   %eax
  800e5f:	ff 75 0c             	pushl  0xc(%ebp)
  800e62:	ff 75 08             	pushl  0x8(%ebp)
  800e65:	e8 89 ff ff ff       	call   800df3 <vsnprintf>
  800e6a:	83 c4 10             	add    $0x10,%esp
  800e6d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800e70:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800e73:	c9                   	leave  
  800e74:	c3                   	ret    

00800e75 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800e75:	55                   	push   %ebp
  800e76:	89 e5                	mov    %esp,%ebp
  800e78:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800e7b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e82:	eb 06                	jmp    800e8a <strlen+0x15>
		n++;
  800e84:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800e87:	ff 45 08             	incl   0x8(%ebp)
  800e8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8d:	8a 00                	mov    (%eax),%al
  800e8f:	84 c0                	test   %al,%al
  800e91:	75 f1                	jne    800e84 <strlen+0xf>
		n++;
	return n;
  800e93:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e96:	c9                   	leave  
  800e97:	c3                   	ret    

00800e98 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800e98:	55                   	push   %ebp
  800e99:	89 e5                	mov    %esp,%ebp
  800e9b:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800e9e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ea5:	eb 09                	jmp    800eb0 <strnlen+0x18>
		n++;
  800ea7:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800eaa:	ff 45 08             	incl   0x8(%ebp)
  800ead:	ff 4d 0c             	decl   0xc(%ebp)
  800eb0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800eb4:	74 09                	je     800ebf <strnlen+0x27>
  800eb6:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb9:	8a 00                	mov    (%eax),%al
  800ebb:	84 c0                	test   %al,%al
  800ebd:	75 e8                	jne    800ea7 <strnlen+0xf>
		n++;
	return n;
  800ebf:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ec2:	c9                   	leave  
  800ec3:	c3                   	ret    

00800ec4 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800ec4:	55                   	push   %ebp
  800ec5:	89 e5                	mov    %esp,%ebp
  800ec7:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800eca:	8b 45 08             	mov    0x8(%ebp),%eax
  800ecd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800ed0:	90                   	nop
  800ed1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed4:	8d 50 01             	lea    0x1(%eax),%edx
  800ed7:	89 55 08             	mov    %edx,0x8(%ebp)
  800eda:	8b 55 0c             	mov    0xc(%ebp),%edx
  800edd:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ee0:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800ee3:	8a 12                	mov    (%edx),%dl
  800ee5:	88 10                	mov    %dl,(%eax)
  800ee7:	8a 00                	mov    (%eax),%al
  800ee9:	84 c0                	test   %al,%al
  800eeb:	75 e4                	jne    800ed1 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800eed:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ef0:	c9                   	leave  
  800ef1:	c3                   	ret    

00800ef2 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800ef2:	55                   	push   %ebp
  800ef3:	89 e5                	mov    %esp,%ebp
  800ef5:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800ef8:	8b 45 08             	mov    0x8(%ebp),%eax
  800efb:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800efe:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f05:	eb 1f                	jmp    800f26 <strncpy+0x34>
		*dst++ = *src;
  800f07:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0a:	8d 50 01             	lea    0x1(%eax),%edx
  800f0d:	89 55 08             	mov    %edx,0x8(%ebp)
  800f10:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f13:	8a 12                	mov    (%edx),%dl
  800f15:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800f17:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f1a:	8a 00                	mov    (%eax),%al
  800f1c:	84 c0                	test   %al,%al
  800f1e:	74 03                	je     800f23 <strncpy+0x31>
			src++;
  800f20:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800f23:	ff 45 fc             	incl   -0x4(%ebp)
  800f26:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f29:	3b 45 10             	cmp    0x10(%ebp),%eax
  800f2c:	72 d9                	jb     800f07 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800f2e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800f31:	c9                   	leave  
  800f32:	c3                   	ret    

00800f33 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800f33:	55                   	push   %ebp
  800f34:	89 e5                	mov    %esp,%ebp
  800f36:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800f39:	8b 45 08             	mov    0x8(%ebp),%eax
  800f3c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800f3f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f43:	74 30                	je     800f75 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800f45:	eb 16                	jmp    800f5d <strlcpy+0x2a>
			*dst++ = *src++;
  800f47:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4a:	8d 50 01             	lea    0x1(%eax),%edx
  800f4d:	89 55 08             	mov    %edx,0x8(%ebp)
  800f50:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f53:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f56:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f59:	8a 12                	mov    (%edx),%dl
  800f5b:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800f5d:	ff 4d 10             	decl   0x10(%ebp)
  800f60:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f64:	74 09                	je     800f6f <strlcpy+0x3c>
  800f66:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f69:	8a 00                	mov    (%eax),%al
  800f6b:	84 c0                	test   %al,%al
  800f6d:	75 d8                	jne    800f47 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800f6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f72:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800f75:	8b 55 08             	mov    0x8(%ebp),%edx
  800f78:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f7b:	29 c2                	sub    %eax,%edx
  800f7d:	89 d0                	mov    %edx,%eax
}
  800f7f:	c9                   	leave  
  800f80:	c3                   	ret    

00800f81 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800f81:	55                   	push   %ebp
  800f82:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800f84:	eb 06                	jmp    800f8c <strcmp+0xb>
		p++, q++;
  800f86:	ff 45 08             	incl   0x8(%ebp)
  800f89:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800f8c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8f:	8a 00                	mov    (%eax),%al
  800f91:	84 c0                	test   %al,%al
  800f93:	74 0e                	je     800fa3 <strcmp+0x22>
  800f95:	8b 45 08             	mov    0x8(%ebp),%eax
  800f98:	8a 10                	mov    (%eax),%dl
  800f9a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f9d:	8a 00                	mov    (%eax),%al
  800f9f:	38 c2                	cmp    %al,%dl
  800fa1:	74 e3                	je     800f86 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800fa3:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa6:	8a 00                	mov    (%eax),%al
  800fa8:	0f b6 d0             	movzbl %al,%edx
  800fab:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fae:	8a 00                	mov    (%eax),%al
  800fb0:	0f b6 c0             	movzbl %al,%eax
  800fb3:	29 c2                	sub    %eax,%edx
  800fb5:	89 d0                	mov    %edx,%eax
}
  800fb7:	5d                   	pop    %ebp
  800fb8:	c3                   	ret    

00800fb9 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800fb9:	55                   	push   %ebp
  800fba:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800fbc:	eb 09                	jmp    800fc7 <strncmp+0xe>
		n--, p++, q++;
  800fbe:	ff 4d 10             	decl   0x10(%ebp)
  800fc1:	ff 45 08             	incl   0x8(%ebp)
  800fc4:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800fc7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fcb:	74 17                	je     800fe4 <strncmp+0x2b>
  800fcd:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd0:	8a 00                	mov    (%eax),%al
  800fd2:	84 c0                	test   %al,%al
  800fd4:	74 0e                	je     800fe4 <strncmp+0x2b>
  800fd6:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd9:	8a 10                	mov    (%eax),%dl
  800fdb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fde:	8a 00                	mov    (%eax),%al
  800fe0:	38 c2                	cmp    %al,%dl
  800fe2:	74 da                	je     800fbe <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800fe4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fe8:	75 07                	jne    800ff1 <strncmp+0x38>
		return 0;
  800fea:	b8 00 00 00 00       	mov    $0x0,%eax
  800fef:	eb 14                	jmp    801005 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800ff1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff4:	8a 00                	mov    (%eax),%al
  800ff6:	0f b6 d0             	movzbl %al,%edx
  800ff9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ffc:	8a 00                	mov    (%eax),%al
  800ffe:	0f b6 c0             	movzbl %al,%eax
  801001:	29 c2                	sub    %eax,%edx
  801003:	89 d0                	mov    %edx,%eax
}
  801005:	5d                   	pop    %ebp
  801006:	c3                   	ret    

00801007 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801007:	55                   	push   %ebp
  801008:	89 e5                	mov    %esp,%ebp
  80100a:	83 ec 04             	sub    $0x4,%esp
  80100d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801010:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801013:	eb 12                	jmp    801027 <strchr+0x20>
		if (*s == c)
  801015:	8b 45 08             	mov    0x8(%ebp),%eax
  801018:	8a 00                	mov    (%eax),%al
  80101a:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80101d:	75 05                	jne    801024 <strchr+0x1d>
			return (char *) s;
  80101f:	8b 45 08             	mov    0x8(%ebp),%eax
  801022:	eb 11                	jmp    801035 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801024:	ff 45 08             	incl   0x8(%ebp)
  801027:	8b 45 08             	mov    0x8(%ebp),%eax
  80102a:	8a 00                	mov    (%eax),%al
  80102c:	84 c0                	test   %al,%al
  80102e:	75 e5                	jne    801015 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801030:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801035:	c9                   	leave  
  801036:	c3                   	ret    

00801037 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801037:	55                   	push   %ebp
  801038:	89 e5                	mov    %esp,%ebp
  80103a:	83 ec 04             	sub    $0x4,%esp
  80103d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801040:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801043:	eb 0d                	jmp    801052 <strfind+0x1b>
		if (*s == c)
  801045:	8b 45 08             	mov    0x8(%ebp),%eax
  801048:	8a 00                	mov    (%eax),%al
  80104a:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80104d:	74 0e                	je     80105d <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  80104f:	ff 45 08             	incl   0x8(%ebp)
  801052:	8b 45 08             	mov    0x8(%ebp),%eax
  801055:	8a 00                	mov    (%eax),%al
  801057:	84 c0                	test   %al,%al
  801059:	75 ea                	jne    801045 <strfind+0xe>
  80105b:	eb 01                	jmp    80105e <strfind+0x27>
		if (*s == c)
			break;
  80105d:	90                   	nop
	return (char *) s;
  80105e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801061:	c9                   	leave  
  801062:	c3                   	ret    

00801063 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801063:	55                   	push   %ebp
  801064:	89 e5                	mov    %esp,%ebp
  801066:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801069:	8b 45 08             	mov    0x8(%ebp),%eax
  80106c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  80106f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801073:	76 63                	jbe    8010d8 <memset+0x75>
		uint64 data_block = c;
  801075:	8b 45 0c             	mov    0xc(%ebp),%eax
  801078:	99                   	cltd   
  801079:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80107c:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  80107f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801082:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801085:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801089:	c1 e0 08             	shl    $0x8,%eax
  80108c:	09 45 f0             	or     %eax,-0x10(%ebp)
  80108f:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801092:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801095:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801098:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  80109c:	c1 e0 10             	shl    $0x10,%eax
  80109f:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010a2:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8010a5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010a8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010ab:	89 c2                	mov    %eax,%edx
  8010ad:	b8 00 00 00 00       	mov    $0x0,%eax
  8010b2:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010b5:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8010b8:	eb 18                	jmp    8010d2 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8010ba:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8010bd:	8d 41 08             	lea    0x8(%ecx),%eax
  8010c0:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8010c3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010c6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010c9:	89 01                	mov    %eax,(%ecx)
  8010cb:	89 51 04             	mov    %edx,0x4(%ecx)
  8010ce:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8010d2:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010d6:	77 e2                	ja     8010ba <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8010d8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010dc:	74 23                	je     801101 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8010de:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010e1:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8010e4:	eb 0e                	jmp    8010f4 <memset+0x91>
			*p8++ = (uint8)c;
  8010e6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010e9:	8d 50 01             	lea    0x1(%eax),%edx
  8010ec:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010ef:	8b 55 0c             	mov    0xc(%ebp),%edx
  8010f2:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8010f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8010f7:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010fa:	89 55 10             	mov    %edx,0x10(%ebp)
  8010fd:	85 c0                	test   %eax,%eax
  8010ff:	75 e5                	jne    8010e6 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801101:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801104:	c9                   	leave  
  801105:	c3                   	ret    

00801106 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801106:	55                   	push   %ebp
  801107:	89 e5                	mov    %esp,%ebp
  801109:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80110c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80110f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801112:	8b 45 08             	mov    0x8(%ebp),%eax
  801115:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801118:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80111c:	76 24                	jbe    801142 <memcpy+0x3c>
		while(n >= 8){
  80111e:	eb 1c                	jmp    80113c <memcpy+0x36>
			*d64 = *s64;
  801120:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801123:	8b 50 04             	mov    0x4(%eax),%edx
  801126:	8b 00                	mov    (%eax),%eax
  801128:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80112b:	89 01                	mov    %eax,(%ecx)
  80112d:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801130:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801134:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801138:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80113c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801140:	77 de                	ja     801120 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801142:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801146:	74 31                	je     801179 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801148:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80114b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80114e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801151:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801154:	eb 16                	jmp    80116c <memcpy+0x66>
			*d8++ = *s8++;
  801156:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801159:	8d 50 01             	lea    0x1(%eax),%edx
  80115c:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80115f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801162:	8d 4a 01             	lea    0x1(%edx),%ecx
  801165:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801168:	8a 12                	mov    (%edx),%dl
  80116a:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80116c:	8b 45 10             	mov    0x10(%ebp),%eax
  80116f:	8d 50 ff             	lea    -0x1(%eax),%edx
  801172:	89 55 10             	mov    %edx,0x10(%ebp)
  801175:	85 c0                	test   %eax,%eax
  801177:	75 dd                	jne    801156 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801179:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80117c:	c9                   	leave  
  80117d:	c3                   	ret    

0080117e <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80117e:	55                   	push   %ebp
  80117f:	89 e5                	mov    %esp,%ebp
  801181:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801184:	8b 45 0c             	mov    0xc(%ebp),%eax
  801187:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80118a:	8b 45 08             	mov    0x8(%ebp),%eax
  80118d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801190:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801193:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801196:	73 50                	jae    8011e8 <memmove+0x6a>
  801198:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80119b:	8b 45 10             	mov    0x10(%ebp),%eax
  80119e:	01 d0                	add    %edx,%eax
  8011a0:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8011a3:	76 43                	jbe    8011e8 <memmove+0x6a>
		s += n;
  8011a5:	8b 45 10             	mov    0x10(%ebp),%eax
  8011a8:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8011ab:	8b 45 10             	mov    0x10(%ebp),%eax
  8011ae:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8011b1:	eb 10                	jmp    8011c3 <memmove+0x45>
			*--d = *--s;
  8011b3:	ff 4d f8             	decl   -0x8(%ebp)
  8011b6:	ff 4d fc             	decl   -0x4(%ebp)
  8011b9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011bc:	8a 10                	mov    (%eax),%dl
  8011be:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011c1:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8011c3:	8b 45 10             	mov    0x10(%ebp),%eax
  8011c6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011c9:	89 55 10             	mov    %edx,0x10(%ebp)
  8011cc:	85 c0                	test   %eax,%eax
  8011ce:	75 e3                	jne    8011b3 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8011d0:	eb 23                	jmp    8011f5 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8011d2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011d5:	8d 50 01             	lea    0x1(%eax),%edx
  8011d8:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8011db:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011de:	8d 4a 01             	lea    0x1(%edx),%ecx
  8011e1:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8011e4:	8a 12                	mov    (%edx),%dl
  8011e6:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8011e8:	8b 45 10             	mov    0x10(%ebp),%eax
  8011eb:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011ee:	89 55 10             	mov    %edx,0x10(%ebp)
  8011f1:	85 c0                	test   %eax,%eax
  8011f3:	75 dd                	jne    8011d2 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8011f5:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011f8:	c9                   	leave  
  8011f9:	c3                   	ret    

008011fa <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8011fa:	55                   	push   %ebp
  8011fb:	89 e5                	mov    %esp,%ebp
  8011fd:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801200:	8b 45 08             	mov    0x8(%ebp),%eax
  801203:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801206:	8b 45 0c             	mov    0xc(%ebp),%eax
  801209:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80120c:	eb 2a                	jmp    801238 <memcmp+0x3e>
		if (*s1 != *s2)
  80120e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801211:	8a 10                	mov    (%eax),%dl
  801213:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801216:	8a 00                	mov    (%eax),%al
  801218:	38 c2                	cmp    %al,%dl
  80121a:	74 16                	je     801232 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80121c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80121f:	8a 00                	mov    (%eax),%al
  801221:	0f b6 d0             	movzbl %al,%edx
  801224:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801227:	8a 00                	mov    (%eax),%al
  801229:	0f b6 c0             	movzbl %al,%eax
  80122c:	29 c2                	sub    %eax,%edx
  80122e:	89 d0                	mov    %edx,%eax
  801230:	eb 18                	jmp    80124a <memcmp+0x50>
		s1++, s2++;
  801232:	ff 45 fc             	incl   -0x4(%ebp)
  801235:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801238:	8b 45 10             	mov    0x10(%ebp),%eax
  80123b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80123e:	89 55 10             	mov    %edx,0x10(%ebp)
  801241:	85 c0                	test   %eax,%eax
  801243:	75 c9                	jne    80120e <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801245:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80124a:	c9                   	leave  
  80124b:	c3                   	ret    

0080124c <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80124c:	55                   	push   %ebp
  80124d:	89 e5                	mov    %esp,%ebp
  80124f:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801252:	8b 55 08             	mov    0x8(%ebp),%edx
  801255:	8b 45 10             	mov    0x10(%ebp),%eax
  801258:	01 d0                	add    %edx,%eax
  80125a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80125d:	eb 15                	jmp    801274 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80125f:	8b 45 08             	mov    0x8(%ebp),%eax
  801262:	8a 00                	mov    (%eax),%al
  801264:	0f b6 d0             	movzbl %al,%edx
  801267:	8b 45 0c             	mov    0xc(%ebp),%eax
  80126a:	0f b6 c0             	movzbl %al,%eax
  80126d:	39 c2                	cmp    %eax,%edx
  80126f:	74 0d                	je     80127e <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801271:	ff 45 08             	incl   0x8(%ebp)
  801274:	8b 45 08             	mov    0x8(%ebp),%eax
  801277:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80127a:	72 e3                	jb     80125f <memfind+0x13>
  80127c:	eb 01                	jmp    80127f <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80127e:	90                   	nop
	return (void *) s;
  80127f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801282:	c9                   	leave  
  801283:	c3                   	ret    

00801284 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801284:	55                   	push   %ebp
  801285:	89 e5                	mov    %esp,%ebp
  801287:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80128a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801291:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801298:	eb 03                	jmp    80129d <strtol+0x19>
		s++;
  80129a:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80129d:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a0:	8a 00                	mov    (%eax),%al
  8012a2:	3c 20                	cmp    $0x20,%al
  8012a4:	74 f4                	je     80129a <strtol+0x16>
  8012a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a9:	8a 00                	mov    (%eax),%al
  8012ab:	3c 09                	cmp    $0x9,%al
  8012ad:	74 eb                	je     80129a <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8012af:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b2:	8a 00                	mov    (%eax),%al
  8012b4:	3c 2b                	cmp    $0x2b,%al
  8012b6:	75 05                	jne    8012bd <strtol+0x39>
		s++;
  8012b8:	ff 45 08             	incl   0x8(%ebp)
  8012bb:	eb 13                	jmp    8012d0 <strtol+0x4c>
	else if (*s == '-')
  8012bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c0:	8a 00                	mov    (%eax),%al
  8012c2:	3c 2d                	cmp    $0x2d,%al
  8012c4:	75 0a                	jne    8012d0 <strtol+0x4c>
		s++, neg = 1;
  8012c6:	ff 45 08             	incl   0x8(%ebp)
  8012c9:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8012d0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012d4:	74 06                	je     8012dc <strtol+0x58>
  8012d6:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8012da:	75 20                	jne    8012fc <strtol+0x78>
  8012dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8012df:	8a 00                	mov    (%eax),%al
  8012e1:	3c 30                	cmp    $0x30,%al
  8012e3:	75 17                	jne    8012fc <strtol+0x78>
  8012e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e8:	40                   	inc    %eax
  8012e9:	8a 00                	mov    (%eax),%al
  8012eb:	3c 78                	cmp    $0x78,%al
  8012ed:	75 0d                	jne    8012fc <strtol+0x78>
		s += 2, base = 16;
  8012ef:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8012f3:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8012fa:	eb 28                	jmp    801324 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8012fc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801300:	75 15                	jne    801317 <strtol+0x93>
  801302:	8b 45 08             	mov    0x8(%ebp),%eax
  801305:	8a 00                	mov    (%eax),%al
  801307:	3c 30                	cmp    $0x30,%al
  801309:	75 0c                	jne    801317 <strtol+0x93>
		s++, base = 8;
  80130b:	ff 45 08             	incl   0x8(%ebp)
  80130e:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801315:	eb 0d                	jmp    801324 <strtol+0xa0>
	else if (base == 0)
  801317:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80131b:	75 07                	jne    801324 <strtol+0xa0>
		base = 10;
  80131d:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801324:	8b 45 08             	mov    0x8(%ebp),%eax
  801327:	8a 00                	mov    (%eax),%al
  801329:	3c 2f                	cmp    $0x2f,%al
  80132b:	7e 19                	jle    801346 <strtol+0xc2>
  80132d:	8b 45 08             	mov    0x8(%ebp),%eax
  801330:	8a 00                	mov    (%eax),%al
  801332:	3c 39                	cmp    $0x39,%al
  801334:	7f 10                	jg     801346 <strtol+0xc2>
			dig = *s - '0';
  801336:	8b 45 08             	mov    0x8(%ebp),%eax
  801339:	8a 00                	mov    (%eax),%al
  80133b:	0f be c0             	movsbl %al,%eax
  80133e:	83 e8 30             	sub    $0x30,%eax
  801341:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801344:	eb 42                	jmp    801388 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801346:	8b 45 08             	mov    0x8(%ebp),%eax
  801349:	8a 00                	mov    (%eax),%al
  80134b:	3c 60                	cmp    $0x60,%al
  80134d:	7e 19                	jle    801368 <strtol+0xe4>
  80134f:	8b 45 08             	mov    0x8(%ebp),%eax
  801352:	8a 00                	mov    (%eax),%al
  801354:	3c 7a                	cmp    $0x7a,%al
  801356:	7f 10                	jg     801368 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801358:	8b 45 08             	mov    0x8(%ebp),%eax
  80135b:	8a 00                	mov    (%eax),%al
  80135d:	0f be c0             	movsbl %al,%eax
  801360:	83 e8 57             	sub    $0x57,%eax
  801363:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801366:	eb 20                	jmp    801388 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801368:	8b 45 08             	mov    0x8(%ebp),%eax
  80136b:	8a 00                	mov    (%eax),%al
  80136d:	3c 40                	cmp    $0x40,%al
  80136f:	7e 39                	jle    8013aa <strtol+0x126>
  801371:	8b 45 08             	mov    0x8(%ebp),%eax
  801374:	8a 00                	mov    (%eax),%al
  801376:	3c 5a                	cmp    $0x5a,%al
  801378:	7f 30                	jg     8013aa <strtol+0x126>
			dig = *s - 'A' + 10;
  80137a:	8b 45 08             	mov    0x8(%ebp),%eax
  80137d:	8a 00                	mov    (%eax),%al
  80137f:	0f be c0             	movsbl %al,%eax
  801382:	83 e8 37             	sub    $0x37,%eax
  801385:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801388:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80138b:	3b 45 10             	cmp    0x10(%ebp),%eax
  80138e:	7d 19                	jge    8013a9 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801390:	ff 45 08             	incl   0x8(%ebp)
  801393:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801396:	0f af 45 10          	imul   0x10(%ebp),%eax
  80139a:	89 c2                	mov    %eax,%edx
  80139c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80139f:	01 d0                	add    %edx,%eax
  8013a1:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8013a4:	e9 7b ff ff ff       	jmp    801324 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8013a9:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8013aa:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013ae:	74 08                	je     8013b8 <strtol+0x134>
		*endptr = (char *) s;
  8013b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013b3:	8b 55 08             	mov    0x8(%ebp),%edx
  8013b6:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8013b8:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8013bc:	74 07                	je     8013c5 <strtol+0x141>
  8013be:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013c1:	f7 d8                	neg    %eax
  8013c3:	eb 03                	jmp    8013c8 <strtol+0x144>
  8013c5:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8013c8:	c9                   	leave  
  8013c9:	c3                   	ret    

008013ca <ltostr>:

void
ltostr(long value, char *str)
{
  8013ca:	55                   	push   %ebp
  8013cb:	89 e5                	mov    %esp,%ebp
  8013cd:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8013d0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8013d7:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8013de:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8013e2:	79 13                	jns    8013f7 <ltostr+0x2d>
	{
		neg = 1;
  8013e4:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8013eb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ee:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8013f1:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8013f4:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8013f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8013fa:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8013ff:	99                   	cltd   
  801400:	f7 f9                	idiv   %ecx
  801402:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801405:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801408:	8d 50 01             	lea    0x1(%eax),%edx
  80140b:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80140e:	89 c2                	mov    %eax,%edx
  801410:	8b 45 0c             	mov    0xc(%ebp),%eax
  801413:	01 d0                	add    %edx,%eax
  801415:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801418:	83 c2 30             	add    $0x30,%edx
  80141b:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80141d:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801420:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801425:	f7 e9                	imul   %ecx
  801427:	c1 fa 02             	sar    $0x2,%edx
  80142a:	89 c8                	mov    %ecx,%eax
  80142c:	c1 f8 1f             	sar    $0x1f,%eax
  80142f:	29 c2                	sub    %eax,%edx
  801431:	89 d0                	mov    %edx,%eax
  801433:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801436:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80143a:	75 bb                	jne    8013f7 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80143c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801443:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801446:	48                   	dec    %eax
  801447:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80144a:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80144e:	74 3d                	je     80148d <ltostr+0xc3>
		start = 1 ;
  801450:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801457:	eb 34                	jmp    80148d <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801459:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80145c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80145f:	01 d0                	add    %edx,%eax
  801461:	8a 00                	mov    (%eax),%al
  801463:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801466:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801469:	8b 45 0c             	mov    0xc(%ebp),%eax
  80146c:	01 c2                	add    %eax,%edx
  80146e:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801471:	8b 45 0c             	mov    0xc(%ebp),%eax
  801474:	01 c8                	add    %ecx,%eax
  801476:	8a 00                	mov    (%eax),%al
  801478:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80147a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80147d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801480:	01 c2                	add    %eax,%edx
  801482:	8a 45 eb             	mov    -0x15(%ebp),%al
  801485:	88 02                	mov    %al,(%edx)
		start++ ;
  801487:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80148a:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80148d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801490:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801493:	7c c4                	jl     801459 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801495:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801498:	8b 45 0c             	mov    0xc(%ebp),%eax
  80149b:	01 d0                	add    %edx,%eax
  80149d:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8014a0:	90                   	nop
  8014a1:	c9                   	leave  
  8014a2:	c3                   	ret    

008014a3 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8014a3:	55                   	push   %ebp
  8014a4:	89 e5                	mov    %esp,%ebp
  8014a6:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8014a9:	ff 75 08             	pushl  0x8(%ebp)
  8014ac:	e8 c4 f9 ff ff       	call   800e75 <strlen>
  8014b1:	83 c4 04             	add    $0x4,%esp
  8014b4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8014b7:	ff 75 0c             	pushl  0xc(%ebp)
  8014ba:	e8 b6 f9 ff ff       	call   800e75 <strlen>
  8014bf:	83 c4 04             	add    $0x4,%esp
  8014c2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8014c5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8014cc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014d3:	eb 17                	jmp    8014ec <strcconcat+0x49>
		final[s] = str1[s] ;
  8014d5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014d8:	8b 45 10             	mov    0x10(%ebp),%eax
  8014db:	01 c2                	add    %eax,%edx
  8014dd:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e3:	01 c8                	add    %ecx,%eax
  8014e5:	8a 00                	mov    (%eax),%al
  8014e7:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8014e9:	ff 45 fc             	incl   -0x4(%ebp)
  8014ec:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014ef:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8014f2:	7c e1                	jl     8014d5 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8014f4:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8014fb:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801502:	eb 1f                	jmp    801523 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801504:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801507:	8d 50 01             	lea    0x1(%eax),%edx
  80150a:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80150d:	89 c2                	mov    %eax,%edx
  80150f:	8b 45 10             	mov    0x10(%ebp),%eax
  801512:	01 c2                	add    %eax,%edx
  801514:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801517:	8b 45 0c             	mov    0xc(%ebp),%eax
  80151a:	01 c8                	add    %ecx,%eax
  80151c:	8a 00                	mov    (%eax),%al
  80151e:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801520:	ff 45 f8             	incl   -0x8(%ebp)
  801523:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801526:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801529:	7c d9                	jl     801504 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80152b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80152e:	8b 45 10             	mov    0x10(%ebp),%eax
  801531:	01 d0                	add    %edx,%eax
  801533:	c6 00 00             	movb   $0x0,(%eax)
}
  801536:	90                   	nop
  801537:	c9                   	leave  
  801538:	c3                   	ret    

00801539 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801539:	55                   	push   %ebp
  80153a:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80153c:	8b 45 14             	mov    0x14(%ebp),%eax
  80153f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801545:	8b 45 14             	mov    0x14(%ebp),%eax
  801548:	8b 00                	mov    (%eax),%eax
  80154a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801551:	8b 45 10             	mov    0x10(%ebp),%eax
  801554:	01 d0                	add    %edx,%eax
  801556:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80155c:	eb 0c                	jmp    80156a <strsplit+0x31>
			*string++ = 0;
  80155e:	8b 45 08             	mov    0x8(%ebp),%eax
  801561:	8d 50 01             	lea    0x1(%eax),%edx
  801564:	89 55 08             	mov    %edx,0x8(%ebp)
  801567:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80156a:	8b 45 08             	mov    0x8(%ebp),%eax
  80156d:	8a 00                	mov    (%eax),%al
  80156f:	84 c0                	test   %al,%al
  801571:	74 18                	je     80158b <strsplit+0x52>
  801573:	8b 45 08             	mov    0x8(%ebp),%eax
  801576:	8a 00                	mov    (%eax),%al
  801578:	0f be c0             	movsbl %al,%eax
  80157b:	50                   	push   %eax
  80157c:	ff 75 0c             	pushl  0xc(%ebp)
  80157f:	e8 83 fa ff ff       	call   801007 <strchr>
  801584:	83 c4 08             	add    $0x8,%esp
  801587:	85 c0                	test   %eax,%eax
  801589:	75 d3                	jne    80155e <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  80158b:	8b 45 08             	mov    0x8(%ebp),%eax
  80158e:	8a 00                	mov    (%eax),%al
  801590:	84 c0                	test   %al,%al
  801592:	74 5a                	je     8015ee <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801594:	8b 45 14             	mov    0x14(%ebp),%eax
  801597:	8b 00                	mov    (%eax),%eax
  801599:	83 f8 0f             	cmp    $0xf,%eax
  80159c:	75 07                	jne    8015a5 <strsplit+0x6c>
		{
			return 0;
  80159e:	b8 00 00 00 00       	mov    $0x0,%eax
  8015a3:	eb 66                	jmp    80160b <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8015a5:	8b 45 14             	mov    0x14(%ebp),%eax
  8015a8:	8b 00                	mov    (%eax),%eax
  8015aa:	8d 48 01             	lea    0x1(%eax),%ecx
  8015ad:	8b 55 14             	mov    0x14(%ebp),%edx
  8015b0:	89 0a                	mov    %ecx,(%edx)
  8015b2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015b9:	8b 45 10             	mov    0x10(%ebp),%eax
  8015bc:	01 c2                	add    %eax,%edx
  8015be:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c1:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8015c3:	eb 03                	jmp    8015c8 <strsplit+0x8f>
			string++;
  8015c5:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8015c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8015cb:	8a 00                	mov    (%eax),%al
  8015cd:	84 c0                	test   %al,%al
  8015cf:	74 8b                	je     80155c <strsplit+0x23>
  8015d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d4:	8a 00                	mov    (%eax),%al
  8015d6:	0f be c0             	movsbl %al,%eax
  8015d9:	50                   	push   %eax
  8015da:	ff 75 0c             	pushl  0xc(%ebp)
  8015dd:	e8 25 fa ff ff       	call   801007 <strchr>
  8015e2:	83 c4 08             	add    $0x8,%esp
  8015e5:	85 c0                	test   %eax,%eax
  8015e7:	74 dc                	je     8015c5 <strsplit+0x8c>
			string++;
	}
  8015e9:	e9 6e ff ff ff       	jmp    80155c <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8015ee:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8015ef:	8b 45 14             	mov    0x14(%ebp),%eax
  8015f2:	8b 00                	mov    (%eax),%eax
  8015f4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015fb:	8b 45 10             	mov    0x10(%ebp),%eax
  8015fe:	01 d0                	add    %edx,%eax
  801600:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801606:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80160b:	c9                   	leave  
  80160c:	c3                   	ret    

0080160d <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80160d:	55                   	push   %ebp
  80160e:	89 e5                	mov    %esp,%ebp
  801610:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801613:	8b 45 08             	mov    0x8(%ebp),%eax
  801616:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801619:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801620:	eb 4a                	jmp    80166c <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801622:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801625:	8b 45 08             	mov    0x8(%ebp),%eax
  801628:	01 c2                	add    %eax,%edx
  80162a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80162d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801630:	01 c8                	add    %ecx,%eax
  801632:	8a 00                	mov    (%eax),%al
  801634:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801636:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801639:	8b 45 0c             	mov    0xc(%ebp),%eax
  80163c:	01 d0                	add    %edx,%eax
  80163e:	8a 00                	mov    (%eax),%al
  801640:	3c 40                	cmp    $0x40,%al
  801642:	7e 25                	jle    801669 <str2lower+0x5c>
  801644:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801647:	8b 45 0c             	mov    0xc(%ebp),%eax
  80164a:	01 d0                	add    %edx,%eax
  80164c:	8a 00                	mov    (%eax),%al
  80164e:	3c 5a                	cmp    $0x5a,%al
  801650:	7f 17                	jg     801669 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801652:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801655:	8b 45 08             	mov    0x8(%ebp),%eax
  801658:	01 d0                	add    %edx,%eax
  80165a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80165d:	8b 55 08             	mov    0x8(%ebp),%edx
  801660:	01 ca                	add    %ecx,%edx
  801662:	8a 12                	mov    (%edx),%dl
  801664:	83 c2 20             	add    $0x20,%edx
  801667:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801669:	ff 45 fc             	incl   -0x4(%ebp)
  80166c:	ff 75 0c             	pushl  0xc(%ebp)
  80166f:	e8 01 f8 ff ff       	call   800e75 <strlen>
  801674:	83 c4 04             	add    $0x4,%esp
  801677:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80167a:	7f a6                	jg     801622 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  80167c:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80167f:	c9                   	leave  
  801680:	c3                   	ret    

00801681 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801681:	55                   	push   %ebp
  801682:	89 e5                	mov    %esp,%ebp
  801684:	57                   	push   %edi
  801685:	56                   	push   %esi
  801686:	53                   	push   %ebx
  801687:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80168a:	8b 45 08             	mov    0x8(%ebp),%eax
  80168d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801690:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801693:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801696:	8b 7d 18             	mov    0x18(%ebp),%edi
  801699:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80169c:	cd 30                	int    $0x30
  80169e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8016a1:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8016a4:	83 c4 10             	add    $0x10,%esp
  8016a7:	5b                   	pop    %ebx
  8016a8:	5e                   	pop    %esi
  8016a9:	5f                   	pop    %edi
  8016aa:	5d                   	pop    %ebp
  8016ab:	c3                   	ret    

008016ac <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8016ac:	55                   	push   %ebp
  8016ad:	89 e5                	mov    %esp,%ebp
  8016af:	83 ec 04             	sub    $0x4,%esp
  8016b2:	8b 45 10             	mov    0x10(%ebp),%eax
  8016b5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8016b8:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8016bb:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8016bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c2:	6a 00                	push   $0x0
  8016c4:	51                   	push   %ecx
  8016c5:	52                   	push   %edx
  8016c6:	ff 75 0c             	pushl  0xc(%ebp)
  8016c9:	50                   	push   %eax
  8016ca:	6a 00                	push   $0x0
  8016cc:	e8 b0 ff ff ff       	call   801681 <syscall>
  8016d1:	83 c4 18             	add    $0x18,%esp
}
  8016d4:	90                   	nop
  8016d5:	c9                   	leave  
  8016d6:	c3                   	ret    

008016d7 <sys_cgetc>:

int
sys_cgetc(void)
{
  8016d7:	55                   	push   %ebp
  8016d8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8016da:	6a 00                	push   $0x0
  8016dc:	6a 00                	push   $0x0
  8016de:	6a 00                	push   $0x0
  8016e0:	6a 00                	push   $0x0
  8016e2:	6a 00                	push   $0x0
  8016e4:	6a 02                	push   $0x2
  8016e6:	e8 96 ff ff ff       	call   801681 <syscall>
  8016eb:	83 c4 18             	add    $0x18,%esp
}
  8016ee:	c9                   	leave  
  8016ef:	c3                   	ret    

008016f0 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8016f0:	55                   	push   %ebp
  8016f1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8016f3:	6a 00                	push   $0x0
  8016f5:	6a 00                	push   $0x0
  8016f7:	6a 00                	push   $0x0
  8016f9:	6a 00                	push   $0x0
  8016fb:	6a 00                	push   $0x0
  8016fd:	6a 03                	push   $0x3
  8016ff:	e8 7d ff ff ff       	call   801681 <syscall>
  801704:	83 c4 18             	add    $0x18,%esp
}
  801707:	90                   	nop
  801708:	c9                   	leave  
  801709:	c3                   	ret    

0080170a <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80170a:	55                   	push   %ebp
  80170b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80170d:	6a 00                	push   $0x0
  80170f:	6a 00                	push   $0x0
  801711:	6a 00                	push   $0x0
  801713:	6a 00                	push   $0x0
  801715:	6a 00                	push   $0x0
  801717:	6a 04                	push   $0x4
  801719:	e8 63 ff ff ff       	call   801681 <syscall>
  80171e:	83 c4 18             	add    $0x18,%esp
}
  801721:	90                   	nop
  801722:	c9                   	leave  
  801723:	c3                   	ret    

00801724 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801724:	55                   	push   %ebp
  801725:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801727:	8b 55 0c             	mov    0xc(%ebp),%edx
  80172a:	8b 45 08             	mov    0x8(%ebp),%eax
  80172d:	6a 00                	push   $0x0
  80172f:	6a 00                	push   $0x0
  801731:	6a 00                	push   $0x0
  801733:	52                   	push   %edx
  801734:	50                   	push   %eax
  801735:	6a 08                	push   $0x8
  801737:	e8 45 ff ff ff       	call   801681 <syscall>
  80173c:	83 c4 18             	add    $0x18,%esp
}
  80173f:	c9                   	leave  
  801740:	c3                   	ret    

00801741 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801741:	55                   	push   %ebp
  801742:	89 e5                	mov    %esp,%ebp
  801744:	56                   	push   %esi
  801745:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801746:	8b 75 18             	mov    0x18(%ebp),%esi
  801749:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80174c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80174f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801752:	8b 45 08             	mov    0x8(%ebp),%eax
  801755:	56                   	push   %esi
  801756:	53                   	push   %ebx
  801757:	51                   	push   %ecx
  801758:	52                   	push   %edx
  801759:	50                   	push   %eax
  80175a:	6a 09                	push   $0x9
  80175c:	e8 20 ff ff ff       	call   801681 <syscall>
  801761:	83 c4 18             	add    $0x18,%esp
}
  801764:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801767:	5b                   	pop    %ebx
  801768:	5e                   	pop    %esi
  801769:	5d                   	pop    %ebp
  80176a:	c3                   	ret    

0080176b <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80176b:	55                   	push   %ebp
  80176c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80176e:	6a 00                	push   $0x0
  801770:	6a 00                	push   $0x0
  801772:	6a 00                	push   $0x0
  801774:	6a 00                	push   $0x0
  801776:	ff 75 08             	pushl  0x8(%ebp)
  801779:	6a 0a                	push   $0xa
  80177b:	e8 01 ff ff ff       	call   801681 <syscall>
  801780:	83 c4 18             	add    $0x18,%esp
}
  801783:	c9                   	leave  
  801784:	c3                   	ret    

00801785 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801785:	55                   	push   %ebp
  801786:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801788:	6a 00                	push   $0x0
  80178a:	6a 00                	push   $0x0
  80178c:	6a 00                	push   $0x0
  80178e:	ff 75 0c             	pushl  0xc(%ebp)
  801791:	ff 75 08             	pushl  0x8(%ebp)
  801794:	6a 0b                	push   $0xb
  801796:	e8 e6 fe ff ff       	call   801681 <syscall>
  80179b:	83 c4 18             	add    $0x18,%esp
}
  80179e:	c9                   	leave  
  80179f:	c3                   	ret    

008017a0 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8017a0:	55                   	push   %ebp
  8017a1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8017a3:	6a 00                	push   $0x0
  8017a5:	6a 00                	push   $0x0
  8017a7:	6a 00                	push   $0x0
  8017a9:	6a 00                	push   $0x0
  8017ab:	6a 00                	push   $0x0
  8017ad:	6a 0c                	push   $0xc
  8017af:	e8 cd fe ff ff       	call   801681 <syscall>
  8017b4:	83 c4 18             	add    $0x18,%esp
}
  8017b7:	c9                   	leave  
  8017b8:	c3                   	ret    

008017b9 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8017b9:	55                   	push   %ebp
  8017ba:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8017bc:	6a 00                	push   $0x0
  8017be:	6a 00                	push   $0x0
  8017c0:	6a 00                	push   $0x0
  8017c2:	6a 00                	push   $0x0
  8017c4:	6a 00                	push   $0x0
  8017c6:	6a 0d                	push   $0xd
  8017c8:	e8 b4 fe ff ff       	call   801681 <syscall>
  8017cd:	83 c4 18             	add    $0x18,%esp
}
  8017d0:	c9                   	leave  
  8017d1:	c3                   	ret    

008017d2 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8017d2:	55                   	push   %ebp
  8017d3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8017d5:	6a 00                	push   $0x0
  8017d7:	6a 00                	push   $0x0
  8017d9:	6a 00                	push   $0x0
  8017db:	6a 00                	push   $0x0
  8017dd:	6a 00                	push   $0x0
  8017df:	6a 0e                	push   $0xe
  8017e1:	e8 9b fe ff ff       	call   801681 <syscall>
  8017e6:	83 c4 18             	add    $0x18,%esp
}
  8017e9:	c9                   	leave  
  8017ea:	c3                   	ret    

008017eb <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8017eb:	55                   	push   %ebp
  8017ec:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8017ee:	6a 00                	push   $0x0
  8017f0:	6a 00                	push   $0x0
  8017f2:	6a 00                	push   $0x0
  8017f4:	6a 00                	push   $0x0
  8017f6:	6a 00                	push   $0x0
  8017f8:	6a 0f                	push   $0xf
  8017fa:	e8 82 fe ff ff       	call   801681 <syscall>
  8017ff:	83 c4 18             	add    $0x18,%esp
}
  801802:	c9                   	leave  
  801803:	c3                   	ret    

00801804 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801804:	55                   	push   %ebp
  801805:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801807:	6a 00                	push   $0x0
  801809:	6a 00                	push   $0x0
  80180b:	6a 00                	push   $0x0
  80180d:	6a 00                	push   $0x0
  80180f:	ff 75 08             	pushl  0x8(%ebp)
  801812:	6a 10                	push   $0x10
  801814:	e8 68 fe ff ff       	call   801681 <syscall>
  801819:	83 c4 18             	add    $0x18,%esp
}
  80181c:	c9                   	leave  
  80181d:	c3                   	ret    

0080181e <sys_scarce_memory>:

void sys_scarce_memory()
{
  80181e:	55                   	push   %ebp
  80181f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801821:	6a 00                	push   $0x0
  801823:	6a 00                	push   $0x0
  801825:	6a 00                	push   $0x0
  801827:	6a 00                	push   $0x0
  801829:	6a 00                	push   $0x0
  80182b:	6a 11                	push   $0x11
  80182d:	e8 4f fe ff ff       	call   801681 <syscall>
  801832:	83 c4 18             	add    $0x18,%esp
}
  801835:	90                   	nop
  801836:	c9                   	leave  
  801837:	c3                   	ret    

00801838 <sys_cputc>:

void
sys_cputc(const char c)
{
  801838:	55                   	push   %ebp
  801839:	89 e5                	mov    %esp,%ebp
  80183b:	83 ec 04             	sub    $0x4,%esp
  80183e:	8b 45 08             	mov    0x8(%ebp),%eax
  801841:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801844:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801848:	6a 00                	push   $0x0
  80184a:	6a 00                	push   $0x0
  80184c:	6a 00                	push   $0x0
  80184e:	6a 00                	push   $0x0
  801850:	50                   	push   %eax
  801851:	6a 01                	push   $0x1
  801853:	e8 29 fe ff ff       	call   801681 <syscall>
  801858:	83 c4 18             	add    $0x18,%esp
}
  80185b:	90                   	nop
  80185c:	c9                   	leave  
  80185d:	c3                   	ret    

0080185e <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80185e:	55                   	push   %ebp
  80185f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801861:	6a 00                	push   $0x0
  801863:	6a 00                	push   $0x0
  801865:	6a 00                	push   $0x0
  801867:	6a 00                	push   $0x0
  801869:	6a 00                	push   $0x0
  80186b:	6a 14                	push   $0x14
  80186d:	e8 0f fe ff ff       	call   801681 <syscall>
  801872:	83 c4 18             	add    $0x18,%esp
}
  801875:	90                   	nop
  801876:	c9                   	leave  
  801877:	c3                   	ret    

00801878 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801878:	55                   	push   %ebp
  801879:	89 e5                	mov    %esp,%ebp
  80187b:	83 ec 04             	sub    $0x4,%esp
  80187e:	8b 45 10             	mov    0x10(%ebp),%eax
  801881:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801884:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801887:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80188b:	8b 45 08             	mov    0x8(%ebp),%eax
  80188e:	6a 00                	push   $0x0
  801890:	51                   	push   %ecx
  801891:	52                   	push   %edx
  801892:	ff 75 0c             	pushl  0xc(%ebp)
  801895:	50                   	push   %eax
  801896:	6a 15                	push   $0x15
  801898:	e8 e4 fd ff ff       	call   801681 <syscall>
  80189d:	83 c4 18             	add    $0x18,%esp
}
  8018a0:	c9                   	leave  
  8018a1:	c3                   	ret    

008018a2 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8018a2:	55                   	push   %ebp
  8018a3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8018a5:	8b 55 10             	mov    0x10(%ebp),%edx
  8018a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018ab:	6a 00                	push   $0x0
  8018ad:	6a 00                	push   $0x0
  8018af:	52                   	push   %edx
  8018b0:	50                   	push   %eax
  8018b1:	ff 75 08             	pushl  0x8(%ebp)
  8018b4:	6a 16                	push   $0x16
  8018b6:	e8 c6 fd ff ff       	call   801681 <syscall>
  8018bb:	83 c4 18             	add    $0x18,%esp
}
  8018be:	c9                   	leave  
  8018bf:	c3                   	ret    

008018c0 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8018c0:	55                   	push   %ebp
  8018c1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8018c3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8018c9:	6a 00                	push   $0x0
  8018cb:	6a 00                	push   $0x0
  8018cd:	6a 00                	push   $0x0
  8018cf:	52                   	push   %edx
  8018d0:	50                   	push   %eax
  8018d1:	6a 17                	push   $0x17
  8018d3:	e8 a9 fd ff ff       	call   801681 <syscall>
  8018d8:	83 c4 18             	add    $0x18,%esp
}
  8018db:	c9                   	leave  
  8018dc:	c3                   	ret    

008018dd <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8018dd:	55                   	push   %ebp
  8018de:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8018e0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e6:	6a 00                	push   $0x0
  8018e8:	6a 00                	push   $0x0
  8018ea:	6a 00                	push   $0x0
  8018ec:	52                   	push   %edx
  8018ed:	50                   	push   %eax
  8018ee:	6a 18                	push   $0x18
  8018f0:	e8 8c fd ff ff       	call   801681 <syscall>
  8018f5:	83 c4 18             	add    $0x18,%esp
}
  8018f8:	c9                   	leave  
  8018f9:	c3                   	ret    

008018fa <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8018fa:	55                   	push   %ebp
  8018fb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8018fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801900:	6a 00                	push   $0x0
  801902:	ff 75 14             	pushl  0x14(%ebp)
  801905:	ff 75 10             	pushl  0x10(%ebp)
  801908:	ff 75 0c             	pushl  0xc(%ebp)
  80190b:	50                   	push   %eax
  80190c:	6a 19                	push   $0x19
  80190e:	e8 6e fd ff ff       	call   801681 <syscall>
  801913:	83 c4 18             	add    $0x18,%esp
}
  801916:	c9                   	leave  
  801917:	c3                   	ret    

00801918 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801918:	55                   	push   %ebp
  801919:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80191b:	8b 45 08             	mov    0x8(%ebp),%eax
  80191e:	6a 00                	push   $0x0
  801920:	6a 00                	push   $0x0
  801922:	6a 00                	push   $0x0
  801924:	6a 00                	push   $0x0
  801926:	50                   	push   %eax
  801927:	6a 1a                	push   $0x1a
  801929:	e8 53 fd ff ff       	call   801681 <syscall>
  80192e:	83 c4 18             	add    $0x18,%esp
}
  801931:	90                   	nop
  801932:	c9                   	leave  
  801933:	c3                   	ret    

00801934 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801934:	55                   	push   %ebp
  801935:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801937:	8b 45 08             	mov    0x8(%ebp),%eax
  80193a:	6a 00                	push   $0x0
  80193c:	6a 00                	push   $0x0
  80193e:	6a 00                	push   $0x0
  801940:	6a 00                	push   $0x0
  801942:	50                   	push   %eax
  801943:	6a 1b                	push   $0x1b
  801945:	e8 37 fd ff ff       	call   801681 <syscall>
  80194a:	83 c4 18             	add    $0x18,%esp
}
  80194d:	c9                   	leave  
  80194e:	c3                   	ret    

0080194f <sys_getenvid>:

int32 sys_getenvid(void)
{
  80194f:	55                   	push   %ebp
  801950:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801952:	6a 00                	push   $0x0
  801954:	6a 00                	push   $0x0
  801956:	6a 00                	push   $0x0
  801958:	6a 00                	push   $0x0
  80195a:	6a 00                	push   $0x0
  80195c:	6a 05                	push   $0x5
  80195e:	e8 1e fd ff ff       	call   801681 <syscall>
  801963:	83 c4 18             	add    $0x18,%esp
}
  801966:	c9                   	leave  
  801967:	c3                   	ret    

00801968 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801968:	55                   	push   %ebp
  801969:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80196b:	6a 00                	push   $0x0
  80196d:	6a 00                	push   $0x0
  80196f:	6a 00                	push   $0x0
  801971:	6a 00                	push   $0x0
  801973:	6a 00                	push   $0x0
  801975:	6a 06                	push   $0x6
  801977:	e8 05 fd ff ff       	call   801681 <syscall>
  80197c:	83 c4 18             	add    $0x18,%esp
}
  80197f:	c9                   	leave  
  801980:	c3                   	ret    

00801981 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801981:	55                   	push   %ebp
  801982:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801984:	6a 00                	push   $0x0
  801986:	6a 00                	push   $0x0
  801988:	6a 00                	push   $0x0
  80198a:	6a 00                	push   $0x0
  80198c:	6a 00                	push   $0x0
  80198e:	6a 07                	push   $0x7
  801990:	e8 ec fc ff ff       	call   801681 <syscall>
  801995:	83 c4 18             	add    $0x18,%esp
}
  801998:	c9                   	leave  
  801999:	c3                   	ret    

0080199a <sys_exit_env>:


void sys_exit_env(void)
{
  80199a:	55                   	push   %ebp
  80199b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80199d:	6a 00                	push   $0x0
  80199f:	6a 00                	push   $0x0
  8019a1:	6a 00                	push   $0x0
  8019a3:	6a 00                	push   $0x0
  8019a5:	6a 00                	push   $0x0
  8019a7:	6a 1c                	push   $0x1c
  8019a9:	e8 d3 fc ff ff       	call   801681 <syscall>
  8019ae:	83 c4 18             	add    $0x18,%esp
}
  8019b1:	90                   	nop
  8019b2:	c9                   	leave  
  8019b3:	c3                   	ret    

008019b4 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8019b4:	55                   	push   %ebp
  8019b5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8019b7:	6a 00                	push   $0x0
  8019b9:	6a 00                	push   $0x0
  8019bb:	ff 75 10             	pushl  0x10(%ebp)
  8019be:	ff 75 0c             	pushl  0xc(%ebp)
  8019c1:	ff 75 08             	pushl  0x8(%ebp)
  8019c4:	6a 13                	push   $0x13
  8019c6:	e8 b6 fc ff ff       	call   801681 <syscall>
  8019cb:	83 c4 18             	add    $0x18,%esp
	return ;
  8019ce:	90                   	nop
}
  8019cf:	c9                   	leave  
  8019d0:	c3                   	ret    

008019d1 <sys_rcr2>:
uint32 sys_rcr2()
{
  8019d1:	55                   	push   %ebp
  8019d2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8019d4:	6a 00                	push   $0x0
  8019d6:	6a 00                	push   $0x0
  8019d8:	6a 00                	push   $0x0
  8019da:	6a 00                	push   $0x0
  8019dc:	6a 00                	push   $0x0
  8019de:	6a 1e                	push   $0x1e
  8019e0:	e8 9c fc ff ff       	call   801681 <syscall>
  8019e5:	83 c4 18             	add    $0x18,%esp
}
  8019e8:	c9                   	leave  
  8019e9:	c3                   	ret    

008019ea <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8019ea:	55                   	push   %ebp
  8019eb:	89 e5                	mov    %esp,%ebp
  8019ed:	83 ec 04             	sub    $0x4,%esp
  8019f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8019f3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8019f6:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8019fa:	6a 00                	push   $0x0
  8019fc:	6a 00                	push   $0x0
  8019fe:	6a 00                	push   $0x0
  801a00:	6a 00                	push   $0x0
  801a02:	50                   	push   %eax
  801a03:	6a 1f                	push   $0x1f
  801a05:	e8 77 fc ff ff       	call   801681 <syscall>
  801a0a:	83 c4 18             	add    $0x18,%esp
	return ;
  801a0d:	90                   	nop
}
  801a0e:	c9                   	leave  
  801a0f:	c3                   	ret    

00801a10 <rsttst>:
void rsttst()
{
  801a10:	55                   	push   %ebp
  801a11:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801a13:	6a 00                	push   $0x0
  801a15:	6a 00                	push   $0x0
  801a17:	6a 00                	push   $0x0
  801a19:	6a 00                	push   $0x0
  801a1b:	6a 00                	push   $0x0
  801a1d:	6a 21                	push   $0x21
  801a1f:	e8 5d fc ff ff       	call   801681 <syscall>
  801a24:	83 c4 18             	add    $0x18,%esp
	return ;
  801a27:	90                   	nop
}
  801a28:	c9                   	leave  
  801a29:	c3                   	ret    

00801a2a <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801a2a:	55                   	push   %ebp
  801a2b:	89 e5                	mov    %esp,%ebp
  801a2d:	83 ec 04             	sub    $0x4,%esp
  801a30:	8b 45 14             	mov    0x14(%ebp),%eax
  801a33:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801a36:	8b 55 18             	mov    0x18(%ebp),%edx
  801a39:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801a3d:	52                   	push   %edx
  801a3e:	50                   	push   %eax
  801a3f:	ff 75 10             	pushl  0x10(%ebp)
  801a42:	ff 75 0c             	pushl  0xc(%ebp)
  801a45:	ff 75 08             	pushl  0x8(%ebp)
  801a48:	6a 20                	push   $0x20
  801a4a:	e8 32 fc ff ff       	call   801681 <syscall>
  801a4f:	83 c4 18             	add    $0x18,%esp
	return ;
  801a52:	90                   	nop
}
  801a53:	c9                   	leave  
  801a54:	c3                   	ret    

00801a55 <chktst>:
void chktst(uint32 n)
{
  801a55:	55                   	push   %ebp
  801a56:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801a58:	6a 00                	push   $0x0
  801a5a:	6a 00                	push   $0x0
  801a5c:	6a 00                	push   $0x0
  801a5e:	6a 00                	push   $0x0
  801a60:	ff 75 08             	pushl  0x8(%ebp)
  801a63:	6a 22                	push   $0x22
  801a65:	e8 17 fc ff ff       	call   801681 <syscall>
  801a6a:	83 c4 18             	add    $0x18,%esp
	return ;
  801a6d:	90                   	nop
}
  801a6e:	c9                   	leave  
  801a6f:	c3                   	ret    

00801a70 <inctst>:

void inctst()
{
  801a70:	55                   	push   %ebp
  801a71:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801a73:	6a 00                	push   $0x0
  801a75:	6a 00                	push   $0x0
  801a77:	6a 00                	push   $0x0
  801a79:	6a 00                	push   $0x0
  801a7b:	6a 00                	push   $0x0
  801a7d:	6a 23                	push   $0x23
  801a7f:	e8 fd fb ff ff       	call   801681 <syscall>
  801a84:	83 c4 18             	add    $0x18,%esp
	return ;
  801a87:	90                   	nop
}
  801a88:	c9                   	leave  
  801a89:	c3                   	ret    

00801a8a <gettst>:
uint32 gettst()
{
  801a8a:	55                   	push   %ebp
  801a8b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801a8d:	6a 00                	push   $0x0
  801a8f:	6a 00                	push   $0x0
  801a91:	6a 00                	push   $0x0
  801a93:	6a 00                	push   $0x0
  801a95:	6a 00                	push   $0x0
  801a97:	6a 24                	push   $0x24
  801a99:	e8 e3 fb ff ff       	call   801681 <syscall>
  801a9e:	83 c4 18             	add    $0x18,%esp
}
  801aa1:	c9                   	leave  
  801aa2:	c3                   	ret    

00801aa3 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801aa3:	55                   	push   %ebp
  801aa4:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801aa6:	6a 00                	push   $0x0
  801aa8:	6a 00                	push   $0x0
  801aaa:	6a 00                	push   $0x0
  801aac:	6a 00                	push   $0x0
  801aae:	6a 00                	push   $0x0
  801ab0:	6a 25                	push   $0x25
  801ab2:	e8 ca fb ff ff       	call   801681 <syscall>
  801ab7:	83 c4 18             	add    $0x18,%esp
  801aba:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801abf:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801ac4:	c9                   	leave  
  801ac5:	c3                   	ret    

00801ac6 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801ac6:	55                   	push   %ebp
  801ac7:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801ac9:	8b 45 08             	mov    0x8(%ebp),%eax
  801acc:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801ad1:	6a 00                	push   $0x0
  801ad3:	6a 00                	push   $0x0
  801ad5:	6a 00                	push   $0x0
  801ad7:	6a 00                	push   $0x0
  801ad9:	ff 75 08             	pushl  0x8(%ebp)
  801adc:	6a 26                	push   $0x26
  801ade:	e8 9e fb ff ff       	call   801681 <syscall>
  801ae3:	83 c4 18             	add    $0x18,%esp
	return ;
  801ae6:	90                   	nop
}
  801ae7:	c9                   	leave  
  801ae8:	c3                   	ret    

00801ae9 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801ae9:	55                   	push   %ebp
  801aea:	89 e5                	mov    %esp,%ebp
  801aec:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801aed:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801af0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801af3:	8b 55 0c             	mov    0xc(%ebp),%edx
  801af6:	8b 45 08             	mov    0x8(%ebp),%eax
  801af9:	6a 00                	push   $0x0
  801afb:	53                   	push   %ebx
  801afc:	51                   	push   %ecx
  801afd:	52                   	push   %edx
  801afe:	50                   	push   %eax
  801aff:	6a 27                	push   $0x27
  801b01:	e8 7b fb ff ff       	call   801681 <syscall>
  801b06:	83 c4 18             	add    $0x18,%esp
}
  801b09:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801b0c:	c9                   	leave  
  801b0d:	c3                   	ret    

00801b0e <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801b0e:	55                   	push   %ebp
  801b0f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801b11:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b14:	8b 45 08             	mov    0x8(%ebp),%eax
  801b17:	6a 00                	push   $0x0
  801b19:	6a 00                	push   $0x0
  801b1b:	6a 00                	push   $0x0
  801b1d:	52                   	push   %edx
  801b1e:	50                   	push   %eax
  801b1f:	6a 28                	push   $0x28
  801b21:	e8 5b fb ff ff       	call   801681 <syscall>
  801b26:	83 c4 18             	add    $0x18,%esp
}
  801b29:	c9                   	leave  
  801b2a:	c3                   	ret    

00801b2b <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801b2b:	55                   	push   %ebp
  801b2c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801b2e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801b31:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b34:	8b 45 08             	mov    0x8(%ebp),%eax
  801b37:	6a 00                	push   $0x0
  801b39:	51                   	push   %ecx
  801b3a:	ff 75 10             	pushl  0x10(%ebp)
  801b3d:	52                   	push   %edx
  801b3e:	50                   	push   %eax
  801b3f:	6a 29                	push   $0x29
  801b41:	e8 3b fb ff ff       	call   801681 <syscall>
  801b46:	83 c4 18             	add    $0x18,%esp
}
  801b49:	c9                   	leave  
  801b4a:	c3                   	ret    

00801b4b <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801b4b:	55                   	push   %ebp
  801b4c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801b4e:	6a 00                	push   $0x0
  801b50:	6a 00                	push   $0x0
  801b52:	ff 75 10             	pushl  0x10(%ebp)
  801b55:	ff 75 0c             	pushl  0xc(%ebp)
  801b58:	ff 75 08             	pushl  0x8(%ebp)
  801b5b:	6a 12                	push   $0x12
  801b5d:	e8 1f fb ff ff       	call   801681 <syscall>
  801b62:	83 c4 18             	add    $0x18,%esp
	return ;
  801b65:	90                   	nop
}
  801b66:	c9                   	leave  
  801b67:	c3                   	ret    

00801b68 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801b68:	55                   	push   %ebp
  801b69:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801b6b:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b6e:	8b 45 08             	mov    0x8(%ebp),%eax
  801b71:	6a 00                	push   $0x0
  801b73:	6a 00                	push   $0x0
  801b75:	6a 00                	push   $0x0
  801b77:	52                   	push   %edx
  801b78:	50                   	push   %eax
  801b79:	6a 2a                	push   $0x2a
  801b7b:	e8 01 fb ff ff       	call   801681 <syscall>
  801b80:	83 c4 18             	add    $0x18,%esp
	return;
  801b83:	90                   	nop
}
  801b84:	c9                   	leave  
  801b85:	c3                   	ret    

00801b86 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801b86:	55                   	push   %ebp
  801b87:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801b89:	6a 00                	push   $0x0
  801b8b:	6a 00                	push   $0x0
  801b8d:	6a 00                	push   $0x0
  801b8f:	6a 00                	push   $0x0
  801b91:	6a 00                	push   $0x0
  801b93:	6a 2b                	push   $0x2b
  801b95:	e8 e7 fa ff ff       	call   801681 <syscall>
  801b9a:	83 c4 18             	add    $0x18,%esp
}
  801b9d:	c9                   	leave  
  801b9e:	c3                   	ret    

00801b9f <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801b9f:	55                   	push   %ebp
  801ba0:	89 e5                	mov    %esp,%ebp
  801ba2:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801ba5:	83 ec 04             	sub    $0x4,%esp
  801ba8:	68 e8 2a 80 00       	push   $0x802ae8
  801bad:	68 0a 01 00 00       	push   $0x10a
  801bb2:	68 f8 2a 80 00       	push   $0x802af8
  801bb7:	e8 12 e9 ff ff       	call   8004ce <_panic>

00801bbc <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801bbc:	55                   	push   %ebp
  801bbd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801bbf:	6a 00                	push   $0x0
  801bc1:	6a 00                	push   $0x0
  801bc3:	6a 00                	push   $0x0
  801bc5:	ff 75 0c             	pushl  0xc(%ebp)
  801bc8:	ff 75 08             	pushl  0x8(%ebp)
  801bcb:	6a 33                	push   $0x33
  801bcd:	e8 af fa ff ff       	call   801681 <syscall>
  801bd2:	83 c4 18             	add    $0x18,%esp
	return;
  801bd5:	90                   	nop
}
  801bd6:	c9                   	leave  
  801bd7:	c3                   	ret    

00801bd8 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801bd8:	55                   	push   %ebp
  801bd9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801bdb:	6a 00                	push   $0x0
  801bdd:	6a 00                	push   $0x0
  801bdf:	6a 00                	push   $0x0
  801be1:	ff 75 0c             	pushl  0xc(%ebp)
  801be4:	ff 75 08             	pushl  0x8(%ebp)
  801be7:	6a 34                	push   $0x34
  801be9:	e8 93 fa ff ff       	call   801681 <syscall>
  801bee:	83 c4 18             	add    $0x18,%esp
	return ;
  801bf1:	90                   	nop
}
  801bf2:	c9                   	leave  
  801bf3:	c3                   	ret    

00801bf4 <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  801bf4:	55                   	push   %ebp
  801bf5:	89 e5                	mov    %esp,%ebp
  801bf7:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  801bfa:	8b 55 08             	mov    0x8(%ebp),%edx
  801bfd:	89 d0                	mov    %edx,%eax
  801bff:	c1 e0 02             	shl    $0x2,%eax
  801c02:	01 d0                	add    %edx,%eax
  801c04:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c0b:	01 d0                	add    %edx,%eax
  801c0d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c14:	01 d0                	add    %edx,%eax
  801c16:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c1d:	01 d0                	add    %edx,%eax
  801c1f:	c1 e0 04             	shl    $0x4,%eax
  801c22:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  801c25:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801c2c:	0f 31                	rdtsc  
  801c2e:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801c31:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801c34:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c37:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801c3a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801c3d:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801c40:	eb 46                	jmp    801c88 <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801c42:	0f 31                	rdtsc  
  801c44:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801c47:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801c4a:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801c4d:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801c50:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801c53:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  801c56:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801c59:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c5c:	29 c2                	sub    %eax,%edx
  801c5e:	89 d0                	mov    %edx,%eax
  801c60:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  801c63:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801c66:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c69:	89 d1                	mov    %edx,%ecx
  801c6b:	29 c1                	sub    %eax,%ecx
  801c6d:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801c70:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c73:	39 c2                	cmp    %eax,%edx
  801c75:	0f 97 c0             	seta   %al
  801c78:	0f b6 c0             	movzbl %al,%eax
  801c7b:	29 c1                	sub    %eax,%ecx
  801c7d:	89 c8                	mov    %ecx,%eax
  801c7f:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  801c82:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c85:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801c88:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c8b:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801c8e:	72 b2                	jb     801c42 <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  801c90:	90                   	nop
  801c91:	c9                   	leave  
  801c92:	c3                   	ret    

00801c93 <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  801c93:	55                   	push   %ebp
  801c94:	89 e5                	mov    %esp,%ebp
  801c96:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  801c99:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  801ca0:	eb 03                	jmp    801ca5 <busy_wait+0x12>
  801ca2:	ff 45 fc             	incl   -0x4(%ebp)
  801ca5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801ca8:	3b 45 08             	cmp    0x8(%ebp),%eax
  801cab:	72 f5                	jb     801ca2 <busy_wait+0xf>
	return i;
  801cad:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801cb0:	c9                   	leave  
  801cb1:	c3                   	ret    

00801cb2 <ipc_create_data_message>:
#include<inc/error.h>

/********************/
/*User IPC Functions*/
/********************/
int ipc_create_data_message(uint8 *data, uint16 length, struct Message *msg) {
  801cb2:	55                   	push   %ebp
  801cb3:	89 e5                	mov    %esp,%ebp
  801cb5:	83 ec 14             	sub    $0x14,%esp
  801cb8:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cbb:	66 89 45 ec          	mov    %ax,-0x14(%ebp)
	//TODO: [PROJECT'26.IM#4] IPC#1 - [1] ipc_create_data_message
	//Your code is here
	//Comment the following line
	//panic("ipc_create_data_message() is not implemented yet...!!");
	//Note: msg is a return param (passed by reference)
	if(msg== NULL)return E_MB_OPER_FAILED;
  801cbf:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801cc3:	75 07                	jne    801ccc <ipc_create_data_message+0x1a>
  801cc5:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801cca:	eb 68                	jmp    801d34 <ipc_create_data_message+0x82>
	if(length > MSG_MAX_SIZE) return E_MB_INV_MSG;
  801ccc:	66 81 7d ec 80 00    	cmpw   $0x80,-0x14(%ebp)
  801cd2:	76 07                	jbe    801cdb <ipc_create_data_message+0x29>
  801cd4:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  801cd9:	eb 59                	jmp    801d34 <ipc_create_data_message+0x82>
	if(length>0 && data==NULL) return E_MB_INV_MSG;
  801cdb:	66 83 7d ec 00       	cmpw   $0x0,-0x14(%ebp)
  801ce0:	74 0d                	je     801cef <ipc_create_data_message+0x3d>
  801ce2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801ce6:	75 07                	jne    801cef <ipc_create_data_message+0x3d>
  801ce8:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  801ced:	eb 45                	jmp    801d34 <ipc_create_data_message+0x82>
	msg->type =MSG_DATA;
  801cef:	8b 45 10             	mov    0x10(%ebp),%eax
  801cf2:	c6 40 08 01          	movb   $0x1,0x8(%eax)
	msg->length = length;
  801cf6:	8b 55 10             	mov    0x10(%ebp),%edx
  801cf9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801cfc:	66 89 82 89 00 00 00 	mov    %ax,0x89(%edx)
	for(int i =0; i<length;i++)msg->data[i]=data[i];
  801d03:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801d0a:	eb 1a                	jmp    801d26 <ipc_create_data_message+0x74>
  801d0c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801d0f:	8b 45 08             	mov    0x8(%ebp),%eax
  801d12:	01 d0                	add    %edx,%eax
  801d14:	8a 00                	mov    (%eax),%al
  801d16:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801d19:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801d1c:	01 ca                	add    %ecx,%edx
  801d1e:	83 c2 09             	add    $0x9,%edx
  801d21:	88 02                	mov    %al,(%edx)
  801d23:	ff 45 fc             	incl   -0x4(%ebp)
  801d26:	0f b7 45 ec          	movzwl -0x14(%ebp),%eax
  801d2a:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801d2d:	7f dd                	jg     801d0c <ipc_create_data_message+0x5a>
	return 0;
  801d2f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801d34:	c9                   	leave  
  801d35:	c3                   	ret    

00801d36 <ipc_send>:


int ipc_send(uint32 destMailboxHandle, struct Message *msg) {
  801d36:	55                   	push   %ebp
  801d37:	89 e5                	mov    %esp,%ebp
  801d39:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [4] ipc_send
	//Your code is here
	//Comment the following line
	//panic("ipc_send() is not implemented yet...!!");
	if(msg==NULL)return E_MB_OPER_FAILED;
  801d3c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801d40:	75 07                	jne    801d49 <ipc_send+0x13>
  801d42:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d47:	eb 6b                	jmp    801db4 <ipc_send+0x7e>
	if(msg->type==MSG_DATA && msg->length>MSG_MAX_SIZE) return E_MB_OPER_FAILED;
  801d49:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d4c:	8a 40 08             	mov    0x8(%eax),%al
  801d4f:	3c 01                	cmp    $0x1,%al
  801d51:	75 17                	jne    801d6a <ipc_send+0x34>
  801d53:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d56:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801d5d:	66 3d 80 00          	cmp    $0x80,%ax
  801d61:	76 07                	jbe    801d6a <ipc_send+0x34>
  801d63:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d68:	eb 4a                	jmp    801db4 <ipc_send+0x7e>
	if(msg->senderID!=myEnv->env_id) return E_MB_OPER_FAILED;
  801d6a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d6d:	8b 10                	mov    (%eax),%edx
  801d6f:	a1 20 30 80 00       	mov    0x803020,%eax
  801d74:	8b 00                	mov    (%eax),%eax
  801d76:	39 c2                	cmp    %eax,%edx
  801d78:	74 07                	je     801d81 <ipc_send+0x4b>
  801d7a:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d7f:	eb 33                	jmp    801db4 <ipc_send+0x7e>
	int Elro;
	Elro=sys_ipc_send(destMailboxHandle,msg);
  801d81:	83 ec 08             	sub    $0x8,%esp
  801d84:	ff 75 0c             	pushl  0xc(%ebp)
  801d87:	ff 75 08             	pushl  0x8(%ebp)
  801d8a:	e8 f6 02 00 00       	call   802085 <sys_ipc_send>
  801d8f:	83 c4 10             	add    $0x10,%esp
  801d92:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(Elro<0) panic("ipcSend failed");
  801d95:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801d99:	79 14                	jns    801daf <ipc_send+0x79>
  801d9b:	83 ec 04             	sub    $0x4,%esp
  801d9e:	68 08 2b 80 00       	push   $0x802b08
  801da3:	6a 29                	push   $0x29
  801da5:	68 17 2b 80 00       	push   $0x802b17
  801daa:	e8 1f e7 ff ff       	call   8004ce <_panic>
	return 0;
  801daf:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801db4:	c9                   	leave  
  801db5:	c3                   	ret    

00801db6 <ipc_receive>:


int ipc_receive(uint32 srcMailboxHandle, struct Message *msg) {
  801db6:	55                   	push   %ebp
  801db7:	89 e5                	mov    %esp,%ebp
  801db9:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [6] ipc_receive
	//Your code is here
	//Comment the following line
	//panic("ipc_receive() is not implemented yet...!!");
	if(msg == NULL)return E_MB_OPER_FAILED;
  801dbc:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801dc0:	75 07                	jne    801dc9 <ipc_receive+0x13>
  801dc2:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801dc7:	eb 6d                	jmp    801e36 <ipc_receive+0x80>
	if(msg->length>MSG_MAX_SIZE) return E_MB_OPER_FAILED;
  801dc9:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dcc:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801dd3:	66 3d 80 00          	cmp    $0x80,%ax
  801dd7:	76 07                	jbe    801de0 <ipc_receive+0x2a>
  801dd9:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801dde:	eb 56                	jmp    801e36 <ipc_receive+0x80>
	if((msg->receiverID!= myEnv->env_id)&&(msg->receiverID!=UINT_MAX)) return E_MB_OPER_FAILED;
  801de0:	8b 45 0c             	mov    0xc(%ebp),%eax
  801de3:	8b 50 04             	mov    0x4(%eax),%edx
  801de6:	a1 20 30 80 00       	mov    0x803020,%eax
  801deb:	8b 00                	mov    (%eax),%eax
  801ded:	39 c2                	cmp    %eax,%edx
  801def:	74 12                	je     801e03 <ipc_receive+0x4d>
  801df1:	8b 45 0c             	mov    0xc(%ebp),%eax
  801df4:	8b 40 04             	mov    0x4(%eax),%eax
  801df7:	83 f8 ff             	cmp    $0xffffffff,%eax
  801dfa:	74 07                	je     801e03 <ipc_receive+0x4d>
  801dfc:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801e01:	eb 33                	jmp    801e36 <ipc_receive+0x80>
	int Elroo;
	Elroo=sys_ipc_receive(srcMailboxHandle,msg);
  801e03:	83 ec 08             	sub    $0x8,%esp
  801e06:	ff 75 0c             	pushl  0xc(%ebp)
  801e09:	ff 75 08             	pushl  0x8(%ebp)
  801e0c:	e8 96 02 00 00       	call   8020a7 <sys_ipc_receive>
  801e11:	83 c4 10             	add    $0x10,%esp
  801e14:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(Elroo < 0) panic("ipcReceive failed");
  801e17:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801e1b:	79 14                	jns    801e31 <ipc_receive+0x7b>
  801e1d:	83 ec 04             	sub    $0x4,%esp
  801e20:	68 21 2b 80 00       	push   $0x802b21
  801e25:	6a 38                	push   $0x38
  801e27:	68 17 2b 80 00       	push   $0x802b17
  801e2c:	e8 9d e6 ff ff       	call   8004ce <_panic>
	return 0;
  801e31:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801e36:	c9                   	leave  
  801e37:	c3                   	ret    

00801e38 <ipc_broadcast>:

int ipc_broadcast(uint32 destMailboxHandle, struct Message *msg) {
  801e38:	55                   	push   %ebp
  801e39:	89 e5                	mov    %esp,%ebp
  801e3b:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#5] IPC#2 - [6] ipc_broadcast
	//Your code is here
	//Comment the following line
	//panic("ipc_broadcast() is not implemented yet...!!");
    if(msg==NULL || (msg->type==MSG_DATA && msg->length>MSG_MAX_SIZE)) return E_MB_OPER_FAILED;
  801e3e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801e42:	74 1a                	je     801e5e <ipc_broadcast+0x26>
  801e44:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e47:	8a 40 08             	mov    0x8(%eax),%al
  801e4a:	3c 01                	cmp    $0x1,%al
  801e4c:	75 17                	jne    801e65 <ipc_broadcast+0x2d>
  801e4e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e51:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801e58:	66 3d 80 00          	cmp    $0x80,%ax
  801e5c:	76 07                	jbe    801e65 <ipc_broadcast+0x2d>
  801e5e:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801e63:	eb 53                	jmp    801eb8 <ipc_broadcast+0x80>
    if(msg->senderID!=myEnv->env_id || msg->receiverID!=UINT_MAX) return E_MB_OPER_FAILED;
  801e65:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e68:	8b 10                	mov    (%eax),%edx
  801e6a:	a1 20 30 80 00       	mov    0x803020,%eax
  801e6f:	8b 00                	mov    (%eax),%eax
  801e71:	39 c2                	cmp    %eax,%edx
  801e73:	75 0b                	jne    801e80 <ipc_broadcast+0x48>
  801e75:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e78:	8b 40 04             	mov    0x4(%eax),%eax
  801e7b:	83 f8 ff             	cmp    $0xffffffff,%eax
  801e7e:	74 07                	je     801e87 <ipc_broadcast+0x4f>
  801e80:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801e85:	eb 31                	jmp    801eb8 <ipc_broadcast+0x80>
    int x=sys_ipc_broadcast(destMailboxHandle,msg);
  801e87:	83 ec 08             	sub    $0x8,%esp
  801e8a:	ff 75 0c             	pushl  0xc(%ebp)
  801e8d:	ff 75 08             	pushl  0x8(%ebp)
  801e90:	e8 34 02 00 00       	call   8020c9 <sys_ipc_broadcast>
  801e95:	83 c4 10             	add    $0x10,%esp
  801e98:	89 45 f4             	mov    %eax,-0xc(%ebp)
    if(x<0) panic("error in broadcast");
  801e9b:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801e9f:	79 14                	jns    801eb5 <ipc_broadcast+0x7d>
  801ea1:	83 ec 04             	sub    $0x4,%esp
  801ea4:	68 33 2b 80 00       	push   $0x802b33
  801ea9:	6a 44                	push   $0x44
  801eab:	68 17 2b 80 00       	push   $0x802b17
  801eb0:	e8 19 e6 ff ff       	call   8004ce <_panic>
    return x;
  801eb5:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801eb8:	c9                   	leave  
  801eb9:	c3                   	ret    

00801eba <ipc_create_mailbox>:
/******************************************************************************/
//TODO: [PROJECT'26.IM#5] IPC#2 - [0] GIVEN FUNCTIONS
int ipc_create_mailbox(char *mailboxName)
{
  801eba:	55                   	push   %ebp
  801ebb:	89 e5                	mov    %esp,%ebp
  801ebd:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  801ec0:	a1 20 30 80 00       	mov    0x803020,%eax
  801ec5:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  801ecb:	83 f8 20             	cmp    $0x20,%eax
  801ece:	75 21                	jne    801ef1 <ipc_create_mailbox+0x37>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't create more\n", myEnv->env_id);
  801ed0:	a1 20 30 80 00       	mov    0x803020,%eax
  801ed5:	8b 00                	mov    (%eax),%eax
  801ed7:	83 ec 04             	sub    $0x4,%esp
  801eda:	50                   	push   %eax
  801edb:	68 48 2b 80 00       	push   $0x802b48
  801ee0:	6a 7c                	push   $0x7c
  801ee2:	e8 e2 e8 ff ff       	call   8007c9 <cprintf_colored>
  801ee7:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801eea:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801eef:	eb 21                	jmp    801f12 <ipc_create_mailbox+0x58>
	}
	//2. Call sys_ipc_create_mailbox()
	int ret = sys_ipc_create_mailbox(mailboxName);
  801ef1:	83 ec 0c             	sub    $0xc,%esp
  801ef4:	ff 75 08             	pushl  0x8(%ebp)
  801ef7:	e8 48 01 00 00       	call   802044 <sys_ipc_create_mailbox>
  801efc:	83 c4 10             	add    $0x10,%esp
  801eff:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//3. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  801f02:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801f06:	79 07                	jns    801f0f <ipc_create_mailbox+0x55>
  801f08:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801f0d:	eb 03                	jmp    801f12 <ipc_create_mailbox+0x58>
	return ret;
  801f0f:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801f12:	c9                   	leave  
  801f13:	c3                   	ret    

00801f14 <ipc_delete_mailbox>:
int ipc_delete_mailbox(uint32 mailboxHandle)
{
  801f14:	55                   	push   %ebp
  801f15:	89 e5                	mov    %esp,%ebp
  801f17:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_delete_mailbox()
	int ret = sys_ipc_delete_mailbox(mailboxHandle);
  801f1a:	83 ec 0c             	sub    $0xc,%esp
  801f1d:	ff 75 08             	pushl  0x8(%ebp)
  801f20:	e8 40 01 00 00       	call   802065 <sys_ipc_delete_mailbox>
  801f25:	83 c4 10             	add    $0x10,%esp
  801f28:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  801f2b:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801f2f:	79 07                	jns    801f38 <ipc_delete_mailbox+0x24>
  801f31:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801f36:	eb 05                	jmp    801f3d <ipc_delete_mailbox+0x29>
	return 0;
  801f38:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801f3d:	c9                   	leave  
  801f3e:	c3                   	ret    

00801f3f <ipc_connect>:
int ipc_connect(uint32 ownerID, char *mailboxName, uint8 connectType)
{
  801f3f:	55                   	push   %ebp
  801f40:	89 e5                	mov    %esp,%ebp
  801f42:	83 ec 28             	sub    $0x28,%esp
  801f45:	8b 45 10             	mov    0x10(%ebp),%eax
  801f48:	88 45 e4             	mov    %al,-0x1c(%ebp)
	//panic("not implemented yet!");
	//1. If type = MB_OWNER, print error message and return E_MB_OPER_FAILED
	if (connectType == MB_OWNER)
  801f4b:	80 7d e4 01          	cmpb   $0x1,-0x1c(%ebp)
  801f4f:	75 21                	jne    801f72 <ipc_connect+0x33>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] is already the owner of %x mailbox! can't connect to it\n", myEnv->env_id, mailboxName);
  801f51:	a1 20 30 80 00       	mov    0x803020,%eax
  801f56:	8b 00                	mov    (%eax),%eax
  801f58:	ff 75 0c             	pushl  0xc(%ebp)
  801f5b:	50                   	push   %eax
  801f5c:	68 7c 2b 80 00       	push   $0x802b7c
  801f61:	6a 7c                	push   $0x7c
  801f63:	e8 61 e8 ff ff       	call   8007c9 <cprintf_colored>
  801f68:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801f6b:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801f70:	eb 5a                	jmp    801fcc <ipc_connect+0x8d>
	}
	//2. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  801f72:	a1 20 30 80 00       	mov    0x803020,%eax
  801f77:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  801f7d:	83 f8 20             	cmp    $0x20,%eax
  801f80:	75 21                	jne    801fa3 <ipc_connect+0x64>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't connect more\n", myEnv->env_id);
  801f82:	a1 20 30 80 00       	mov    0x803020,%eax
  801f87:	8b 00                	mov    (%eax),%eax
  801f89:	83 ec 04             	sub    $0x4,%esp
  801f8c:	50                   	push   %eax
  801f8d:	68 bc 2b 80 00       	push   $0x802bbc
  801f92:	6a 7c                	push   $0x7c
  801f94:	e8 30 e8 ff ff       	call   8007c9 <cprintf_colored>
  801f99:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801f9c:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801fa1:	eb 29                	jmp    801fcc <ipc_connect+0x8d>
	}
	//3. Call sys_ipc_connect()
	int ret = sys_ipc_connect(ownerID, mailboxName, connectType);
  801fa3:	0f b6 45 e4          	movzbl -0x1c(%ebp),%eax
  801fa7:	83 ec 04             	sub    $0x4,%esp
  801faa:	50                   	push   %eax
  801fab:	ff 75 0c             	pushl  0xc(%ebp)
  801fae:	ff 75 08             	pushl  0x8(%ebp)
  801fb1:	e8 43 00 00 00       	call   801ff9 <sys_ipc_connect>
  801fb6:	83 c4 10             	add    $0x10,%esp
  801fb9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//4. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  801fbc:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801fc0:	79 07                	jns    801fc9 <ipc_connect+0x8a>
  801fc2:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801fc7:	eb 03                	jmp    801fcc <ipc_connect+0x8d>
		return ret;
  801fc9:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801fcc:	c9                   	leave  
  801fcd:	c3                   	ret    

00801fce <ipc_disconnect>:

int ipc_disconnect(uint32 mailboxHandle)
{
  801fce:	55                   	push   %ebp
  801fcf:	89 e5                	mov    %esp,%ebp
  801fd1:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_disconnect()
	int ret = sys_ipc_disconnect(mailboxHandle);
  801fd4:	83 ec 0c             	sub    $0xc,%esp
  801fd7:	ff 75 08             	pushl  0x8(%ebp)
  801fda:	e8 45 00 00 00       	call   802024 <sys_ipc_disconnect>
  801fdf:	83 c4 10             	add    $0x10,%esp
  801fe2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  801fe5:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801fe9:	79 07                	jns    801ff2 <ipc_disconnect+0x24>
  801feb:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801ff0:	eb 05                	jmp    801ff7 <ipc_disconnect+0x29>
	return 0;
  801ff2:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801ff7:	c9                   	leave  
  801ff8:	c3                   	ret    

00801ff9 <sys_ipc_connect>:

/***********************/
/*User IPC System Calls*/
/***********************/
int sys_ipc_connect(uint32 ownerID, char *mailboxName, uint8 type)
{
  801ff9:	55                   	push   %ebp
  801ffa:	89 e5                	mov    %esp,%ebp
  801ffc:	83 ec 18             	sub    $0x18,%esp
  801fff:	8b 45 10             	mov    0x10(%ebp),%eax
  802002:	88 45 f4             	mov    %al,-0xc(%ebp)
	return syscall(SYS_ipc_connect, ownerID, (uint32)mailboxName, (uint32)type, 0, 0);
  802005:	0f b6 55 f4          	movzbl -0xc(%ebp),%edx
  802009:	8b 45 0c             	mov    0xc(%ebp),%eax
  80200c:	83 ec 08             	sub    $0x8,%esp
  80200f:	6a 00                	push   $0x0
  802011:	6a 00                	push   $0x0
  802013:	52                   	push   %edx
  802014:	50                   	push   %eax
  802015:	ff 75 08             	pushl  0x8(%ebp)
  802018:	6a 2c                	push   $0x2c
  80201a:	e8 62 f6 ff ff       	call   801681 <syscall>
  80201f:	83 c4 20             	add    $0x20,%esp
}
  802022:	c9                   	leave  
  802023:	c3                   	ret    

00802024 <sys_ipc_disconnect>:
int sys_ipc_disconnect(uint32 mailboxHandle)
{
  802024:	55                   	push   %ebp
  802025:	89 e5                	mov    %esp,%ebp
  802027:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_disconnect, mailboxHandle, 0, 0, 0, 0);
  80202a:	83 ec 08             	sub    $0x8,%esp
  80202d:	6a 00                	push   $0x0
  80202f:	6a 00                	push   $0x0
  802031:	6a 00                	push   $0x0
  802033:	6a 00                	push   $0x0
  802035:	ff 75 08             	pushl  0x8(%ebp)
  802038:	6a 2d                	push   $0x2d
  80203a:	e8 42 f6 ff ff       	call   801681 <syscall>
  80203f:	83 c4 20             	add    $0x20,%esp
}
  802042:	c9                   	leave  
  802043:	c3                   	ret    

00802044 <sys_ipc_create_mailbox>:
int sys_ipc_create_mailbox(char *mailboxName)
{
  802044:	55                   	push   %ebp
  802045:	89 e5                	mov    %esp,%ebp
  802047:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_create_mailbox, (uint32)mailboxName, 0, 0, 0, 0);
  80204a:	8b 45 08             	mov    0x8(%ebp),%eax
  80204d:	83 ec 08             	sub    $0x8,%esp
  802050:	6a 00                	push   $0x0
  802052:	6a 00                	push   $0x0
  802054:	6a 00                	push   $0x0
  802056:	6a 00                	push   $0x0
  802058:	50                   	push   %eax
  802059:	6a 2e                	push   $0x2e
  80205b:	e8 21 f6 ff ff       	call   801681 <syscall>
  802060:	83 c4 20             	add    $0x20,%esp
}
  802063:	c9                   	leave  
  802064:	c3                   	ret    

00802065 <sys_ipc_delete_mailbox>:
int sys_ipc_delete_mailbox(uint32 mailboxHandle)
{
  802065:	55                   	push   %ebp
  802066:	89 e5                	mov    %esp,%ebp
  802068:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_delete_mailbox, mailboxHandle, 0, 0, 0, 0);
  80206b:	83 ec 08             	sub    $0x8,%esp
  80206e:	6a 00                	push   $0x0
  802070:	6a 00                	push   $0x0
  802072:	6a 00                	push   $0x0
  802074:	6a 00                	push   $0x0
  802076:	ff 75 08             	pushl  0x8(%ebp)
  802079:	6a 2f                	push   $0x2f
  80207b:	e8 01 f6 ff ff       	call   801681 <syscall>
  802080:	83 c4 20             	add    $0x20,%esp
}
  802083:	c9                   	leave  
  802084:	c3                   	ret    

00802085 <sys_ipc_send>:
int sys_ipc_send(uint32 destMailboxHandle, struct Message *msg)
{
  802085:	55                   	push   %ebp
  802086:	89 e5                	mov    %esp,%ebp
  802088:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_send, destMailboxHandle, (uint32)msg, 0, 0, 0);
  80208b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80208e:	83 ec 08             	sub    $0x8,%esp
  802091:	6a 00                	push   $0x0
  802093:	6a 00                	push   $0x0
  802095:	6a 00                	push   $0x0
  802097:	50                   	push   %eax
  802098:	ff 75 08             	pushl  0x8(%ebp)
  80209b:	6a 30                	push   $0x30
  80209d:	e8 df f5 ff ff       	call   801681 <syscall>
  8020a2:	83 c4 20             	add    $0x20,%esp
}
  8020a5:	c9                   	leave  
  8020a6:	c3                   	ret    

008020a7 <sys_ipc_receive>:
int sys_ipc_receive(uint32 srcMailboxHandle, struct Message *msg)
{
  8020a7:	55                   	push   %ebp
  8020a8:	89 e5                	mov    %esp,%ebp
  8020aa:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_receive, srcMailboxHandle, (uint32)msg, 0, 0, 0);
  8020ad:	8b 45 0c             	mov    0xc(%ebp),%eax
  8020b0:	83 ec 08             	sub    $0x8,%esp
  8020b3:	6a 00                	push   $0x0
  8020b5:	6a 00                	push   $0x0
  8020b7:	6a 00                	push   $0x0
  8020b9:	50                   	push   %eax
  8020ba:	ff 75 08             	pushl  0x8(%ebp)
  8020bd:	6a 31                	push   $0x31
  8020bf:	e8 bd f5 ff ff       	call   801681 <syscall>
  8020c4:	83 c4 20             	add    $0x20,%esp
}
  8020c7:	c9                   	leave  
  8020c8:	c3                   	ret    

008020c9 <sys_ipc_broadcast>:
int sys_ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  8020c9:	55                   	push   %ebp
  8020ca:	89 e5                	mov    %esp,%ebp
  8020cc:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_broadcast, destMailboxHandle, (uint32)msg, 0, 0, 0);
  8020cf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8020d2:	83 ec 08             	sub    $0x8,%esp
  8020d5:	6a 00                	push   $0x0
  8020d7:	6a 00                	push   $0x0
  8020d9:	6a 00                	push   $0x0
  8020db:	50                   	push   %eax
  8020dc:	ff 75 08             	pushl  0x8(%ebp)
  8020df:	6a 32                	push   $0x32
  8020e1:	e8 9b f5 ff ff       	call   801681 <syscall>
  8020e6:	83 c4 20             	add    $0x20,%esp
}
  8020e9:	c9                   	leave  
  8020ea:	c3                   	ret    
  8020eb:	90                   	nop

008020ec <__udivdi3>:
  8020ec:	55                   	push   %ebp
  8020ed:	57                   	push   %edi
  8020ee:	56                   	push   %esi
  8020ef:	53                   	push   %ebx
  8020f0:	83 ec 1c             	sub    $0x1c,%esp
  8020f3:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8020f7:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8020fb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8020ff:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802103:	89 ca                	mov    %ecx,%edx
  802105:	89 f8                	mov    %edi,%eax
  802107:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80210b:	85 f6                	test   %esi,%esi
  80210d:	75 2d                	jne    80213c <__udivdi3+0x50>
  80210f:	39 cf                	cmp    %ecx,%edi
  802111:	77 65                	ja     802178 <__udivdi3+0x8c>
  802113:	89 fd                	mov    %edi,%ebp
  802115:	85 ff                	test   %edi,%edi
  802117:	75 0b                	jne    802124 <__udivdi3+0x38>
  802119:	b8 01 00 00 00       	mov    $0x1,%eax
  80211e:	31 d2                	xor    %edx,%edx
  802120:	f7 f7                	div    %edi
  802122:	89 c5                	mov    %eax,%ebp
  802124:	31 d2                	xor    %edx,%edx
  802126:	89 c8                	mov    %ecx,%eax
  802128:	f7 f5                	div    %ebp
  80212a:	89 c1                	mov    %eax,%ecx
  80212c:	89 d8                	mov    %ebx,%eax
  80212e:	f7 f5                	div    %ebp
  802130:	89 cf                	mov    %ecx,%edi
  802132:	89 fa                	mov    %edi,%edx
  802134:	83 c4 1c             	add    $0x1c,%esp
  802137:	5b                   	pop    %ebx
  802138:	5e                   	pop    %esi
  802139:	5f                   	pop    %edi
  80213a:	5d                   	pop    %ebp
  80213b:	c3                   	ret    
  80213c:	39 ce                	cmp    %ecx,%esi
  80213e:	77 28                	ja     802168 <__udivdi3+0x7c>
  802140:	0f bd fe             	bsr    %esi,%edi
  802143:	83 f7 1f             	xor    $0x1f,%edi
  802146:	75 40                	jne    802188 <__udivdi3+0x9c>
  802148:	39 ce                	cmp    %ecx,%esi
  80214a:	72 0a                	jb     802156 <__udivdi3+0x6a>
  80214c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802150:	0f 87 9e 00 00 00    	ja     8021f4 <__udivdi3+0x108>
  802156:	b8 01 00 00 00       	mov    $0x1,%eax
  80215b:	89 fa                	mov    %edi,%edx
  80215d:	83 c4 1c             	add    $0x1c,%esp
  802160:	5b                   	pop    %ebx
  802161:	5e                   	pop    %esi
  802162:	5f                   	pop    %edi
  802163:	5d                   	pop    %ebp
  802164:	c3                   	ret    
  802165:	8d 76 00             	lea    0x0(%esi),%esi
  802168:	31 ff                	xor    %edi,%edi
  80216a:	31 c0                	xor    %eax,%eax
  80216c:	89 fa                	mov    %edi,%edx
  80216e:	83 c4 1c             	add    $0x1c,%esp
  802171:	5b                   	pop    %ebx
  802172:	5e                   	pop    %esi
  802173:	5f                   	pop    %edi
  802174:	5d                   	pop    %ebp
  802175:	c3                   	ret    
  802176:	66 90                	xchg   %ax,%ax
  802178:	89 d8                	mov    %ebx,%eax
  80217a:	f7 f7                	div    %edi
  80217c:	31 ff                	xor    %edi,%edi
  80217e:	89 fa                	mov    %edi,%edx
  802180:	83 c4 1c             	add    $0x1c,%esp
  802183:	5b                   	pop    %ebx
  802184:	5e                   	pop    %esi
  802185:	5f                   	pop    %edi
  802186:	5d                   	pop    %ebp
  802187:	c3                   	ret    
  802188:	bd 20 00 00 00       	mov    $0x20,%ebp
  80218d:	89 eb                	mov    %ebp,%ebx
  80218f:	29 fb                	sub    %edi,%ebx
  802191:	89 f9                	mov    %edi,%ecx
  802193:	d3 e6                	shl    %cl,%esi
  802195:	89 c5                	mov    %eax,%ebp
  802197:	88 d9                	mov    %bl,%cl
  802199:	d3 ed                	shr    %cl,%ebp
  80219b:	89 e9                	mov    %ebp,%ecx
  80219d:	09 f1                	or     %esi,%ecx
  80219f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8021a3:	89 f9                	mov    %edi,%ecx
  8021a5:	d3 e0                	shl    %cl,%eax
  8021a7:	89 c5                	mov    %eax,%ebp
  8021a9:	89 d6                	mov    %edx,%esi
  8021ab:	88 d9                	mov    %bl,%cl
  8021ad:	d3 ee                	shr    %cl,%esi
  8021af:	89 f9                	mov    %edi,%ecx
  8021b1:	d3 e2                	shl    %cl,%edx
  8021b3:	8b 44 24 08          	mov    0x8(%esp),%eax
  8021b7:	88 d9                	mov    %bl,%cl
  8021b9:	d3 e8                	shr    %cl,%eax
  8021bb:	09 c2                	or     %eax,%edx
  8021bd:	89 d0                	mov    %edx,%eax
  8021bf:	89 f2                	mov    %esi,%edx
  8021c1:	f7 74 24 0c          	divl   0xc(%esp)
  8021c5:	89 d6                	mov    %edx,%esi
  8021c7:	89 c3                	mov    %eax,%ebx
  8021c9:	f7 e5                	mul    %ebp
  8021cb:	39 d6                	cmp    %edx,%esi
  8021cd:	72 19                	jb     8021e8 <__udivdi3+0xfc>
  8021cf:	74 0b                	je     8021dc <__udivdi3+0xf0>
  8021d1:	89 d8                	mov    %ebx,%eax
  8021d3:	31 ff                	xor    %edi,%edi
  8021d5:	e9 58 ff ff ff       	jmp    802132 <__udivdi3+0x46>
  8021da:	66 90                	xchg   %ax,%ax
  8021dc:	8b 54 24 08          	mov    0x8(%esp),%edx
  8021e0:	89 f9                	mov    %edi,%ecx
  8021e2:	d3 e2                	shl    %cl,%edx
  8021e4:	39 c2                	cmp    %eax,%edx
  8021e6:	73 e9                	jae    8021d1 <__udivdi3+0xe5>
  8021e8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8021eb:	31 ff                	xor    %edi,%edi
  8021ed:	e9 40 ff ff ff       	jmp    802132 <__udivdi3+0x46>
  8021f2:	66 90                	xchg   %ax,%ax
  8021f4:	31 c0                	xor    %eax,%eax
  8021f6:	e9 37 ff ff ff       	jmp    802132 <__udivdi3+0x46>
  8021fb:	90                   	nop

008021fc <__umoddi3>:
  8021fc:	55                   	push   %ebp
  8021fd:	57                   	push   %edi
  8021fe:	56                   	push   %esi
  8021ff:	53                   	push   %ebx
  802200:	83 ec 1c             	sub    $0x1c,%esp
  802203:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802207:	8b 74 24 34          	mov    0x34(%esp),%esi
  80220b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80220f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802213:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802217:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80221b:	89 f3                	mov    %esi,%ebx
  80221d:	89 fa                	mov    %edi,%edx
  80221f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802223:	89 34 24             	mov    %esi,(%esp)
  802226:	85 c0                	test   %eax,%eax
  802228:	75 1a                	jne    802244 <__umoddi3+0x48>
  80222a:	39 f7                	cmp    %esi,%edi
  80222c:	0f 86 a2 00 00 00    	jbe    8022d4 <__umoddi3+0xd8>
  802232:	89 c8                	mov    %ecx,%eax
  802234:	89 f2                	mov    %esi,%edx
  802236:	f7 f7                	div    %edi
  802238:	89 d0                	mov    %edx,%eax
  80223a:	31 d2                	xor    %edx,%edx
  80223c:	83 c4 1c             	add    $0x1c,%esp
  80223f:	5b                   	pop    %ebx
  802240:	5e                   	pop    %esi
  802241:	5f                   	pop    %edi
  802242:	5d                   	pop    %ebp
  802243:	c3                   	ret    
  802244:	39 f0                	cmp    %esi,%eax
  802246:	0f 87 ac 00 00 00    	ja     8022f8 <__umoddi3+0xfc>
  80224c:	0f bd e8             	bsr    %eax,%ebp
  80224f:	83 f5 1f             	xor    $0x1f,%ebp
  802252:	0f 84 ac 00 00 00    	je     802304 <__umoddi3+0x108>
  802258:	bf 20 00 00 00       	mov    $0x20,%edi
  80225d:	29 ef                	sub    %ebp,%edi
  80225f:	89 fe                	mov    %edi,%esi
  802261:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802265:	89 e9                	mov    %ebp,%ecx
  802267:	d3 e0                	shl    %cl,%eax
  802269:	89 d7                	mov    %edx,%edi
  80226b:	89 f1                	mov    %esi,%ecx
  80226d:	d3 ef                	shr    %cl,%edi
  80226f:	09 c7                	or     %eax,%edi
  802271:	89 e9                	mov    %ebp,%ecx
  802273:	d3 e2                	shl    %cl,%edx
  802275:	89 14 24             	mov    %edx,(%esp)
  802278:	89 d8                	mov    %ebx,%eax
  80227a:	d3 e0                	shl    %cl,%eax
  80227c:	89 c2                	mov    %eax,%edx
  80227e:	8b 44 24 08          	mov    0x8(%esp),%eax
  802282:	d3 e0                	shl    %cl,%eax
  802284:	89 44 24 04          	mov    %eax,0x4(%esp)
  802288:	8b 44 24 08          	mov    0x8(%esp),%eax
  80228c:	89 f1                	mov    %esi,%ecx
  80228e:	d3 e8                	shr    %cl,%eax
  802290:	09 d0                	or     %edx,%eax
  802292:	d3 eb                	shr    %cl,%ebx
  802294:	89 da                	mov    %ebx,%edx
  802296:	f7 f7                	div    %edi
  802298:	89 d3                	mov    %edx,%ebx
  80229a:	f7 24 24             	mull   (%esp)
  80229d:	89 c6                	mov    %eax,%esi
  80229f:	89 d1                	mov    %edx,%ecx
  8022a1:	39 d3                	cmp    %edx,%ebx
  8022a3:	0f 82 87 00 00 00    	jb     802330 <__umoddi3+0x134>
  8022a9:	0f 84 91 00 00 00    	je     802340 <__umoddi3+0x144>
  8022af:	8b 54 24 04          	mov    0x4(%esp),%edx
  8022b3:	29 f2                	sub    %esi,%edx
  8022b5:	19 cb                	sbb    %ecx,%ebx
  8022b7:	89 d8                	mov    %ebx,%eax
  8022b9:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8022bd:	d3 e0                	shl    %cl,%eax
  8022bf:	89 e9                	mov    %ebp,%ecx
  8022c1:	d3 ea                	shr    %cl,%edx
  8022c3:	09 d0                	or     %edx,%eax
  8022c5:	89 e9                	mov    %ebp,%ecx
  8022c7:	d3 eb                	shr    %cl,%ebx
  8022c9:	89 da                	mov    %ebx,%edx
  8022cb:	83 c4 1c             	add    $0x1c,%esp
  8022ce:	5b                   	pop    %ebx
  8022cf:	5e                   	pop    %esi
  8022d0:	5f                   	pop    %edi
  8022d1:	5d                   	pop    %ebp
  8022d2:	c3                   	ret    
  8022d3:	90                   	nop
  8022d4:	89 fd                	mov    %edi,%ebp
  8022d6:	85 ff                	test   %edi,%edi
  8022d8:	75 0b                	jne    8022e5 <__umoddi3+0xe9>
  8022da:	b8 01 00 00 00       	mov    $0x1,%eax
  8022df:	31 d2                	xor    %edx,%edx
  8022e1:	f7 f7                	div    %edi
  8022e3:	89 c5                	mov    %eax,%ebp
  8022e5:	89 f0                	mov    %esi,%eax
  8022e7:	31 d2                	xor    %edx,%edx
  8022e9:	f7 f5                	div    %ebp
  8022eb:	89 c8                	mov    %ecx,%eax
  8022ed:	f7 f5                	div    %ebp
  8022ef:	89 d0                	mov    %edx,%eax
  8022f1:	e9 44 ff ff ff       	jmp    80223a <__umoddi3+0x3e>
  8022f6:	66 90                	xchg   %ax,%ax
  8022f8:	89 c8                	mov    %ecx,%eax
  8022fa:	89 f2                	mov    %esi,%edx
  8022fc:	83 c4 1c             	add    $0x1c,%esp
  8022ff:	5b                   	pop    %ebx
  802300:	5e                   	pop    %esi
  802301:	5f                   	pop    %edi
  802302:	5d                   	pop    %ebp
  802303:	c3                   	ret    
  802304:	3b 04 24             	cmp    (%esp),%eax
  802307:	72 06                	jb     80230f <__umoddi3+0x113>
  802309:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  80230d:	77 0f                	ja     80231e <__umoddi3+0x122>
  80230f:	89 f2                	mov    %esi,%edx
  802311:	29 f9                	sub    %edi,%ecx
  802313:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802317:	89 14 24             	mov    %edx,(%esp)
  80231a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80231e:	8b 44 24 04          	mov    0x4(%esp),%eax
  802322:	8b 14 24             	mov    (%esp),%edx
  802325:	83 c4 1c             	add    $0x1c,%esp
  802328:	5b                   	pop    %ebx
  802329:	5e                   	pop    %esi
  80232a:	5f                   	pop    %edi
  80232b:	5d                   	pop    %ebp
  80232c:	c3                   	ret    
  80232d:	8d 76 00             	lea    0x0(%esi),%esi
  802330:	2b 04 24             	sub    (%esp),%eax
  802333:	19 fa                	sbb    %edi,%edx
  802335:	89 d1                	mov    %edx,%ecx
  802337:	89 c6                	mov    %eax,%esi
  802339:	e9 71 ff ff ff       	jmp    8022af <__umoddi3+0xb3>
  80233e:	66 90                	xchg   %ax,%ax
  802340:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802344:	72 ea                	jb     802330 <__umoddi3+0x134>
  802346:	89 d9                	mov    %ebx,%ecx
  802348:	e9 62 ff ff ff       	jmp    8022af <__umoddi3+0xb3>
