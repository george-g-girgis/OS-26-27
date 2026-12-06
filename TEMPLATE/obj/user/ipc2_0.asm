
obj/user/ipc2_0:     file format elf32-i386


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
  800031:	e8 ec 00 00 00       	call   800122 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#include <inc/lib.h>

extern volatile bool printStats;

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	83 ec 58             	sub    $0x58,%esp
	printStats = 0;
  80003e:	c7 05 00 30 80 00 00 	movl   $0x0,0x803000
  800045:	00 00 00 

	rsttst();
  800048:	e8 93 18 00 00       	call   8018e0 <rsttst>
	int ret;

	//Env ID
	int envID = myEnv->env_id;
  80004d:	a1 20 30 80 00       	mov    0x803020,%eax
  800052:	8b 00                	mov    (%eax),%eax
  800054:	89 45 f4             	mov    %eax,-0xc(%ebp)
	char myID[NAMELEN];
	ltostr(envID, myID);
  800057:	83 ec 08             	sub    $0x8,%esp
  80005a:	8d 45 a8             	lea    -0x58(%ebp),%eax
  80005d:	50                   	push   %eax
  80005e:	ff 75 f4             	pushl  -0xc(%ebp)
  800061:	e8 34 12 00 00       	call   80129a <ltostr>
  800066:	83 c4 10             	add    $0x10,%esp

	//Create Mailboxes
	int handle1 = sys_ipc_create_mailbox("MainMB1");
  800069:	83 ec 0c             	sub    $0xc,%esp
  80006c:	68 80 21 80 00       	push   $0x802180
  800071:	e8 e0 1d 00 00       	call   801e56 <sys_ipc_create_mailbox>
  800076:	83 c4 10             	add    $0x10,%esp
  800079:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (handle1 < 0) {panic("%~Failed to create MB\n"); }
  80007c:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800080:	79 14                	jns    800096 <_main+0x5e>
  800082:	83 ec 04             	sub    $0x4,%esp
  800085:	68 88 21 80 00       	push   $0x802188
  80008a:	6a 19                	push   $0x19
  80008c:	68 9f 21 80 00       	push   $0x80219f
  800091:	e8 08 03 00 00       	call   80039e <_panic>
	int handle2 = sys_ipc_create_mailbox("MainMB2");
  800096:	83 ec 0c             	sub    $0xc,%esp
  800099:	68 ad 21 80 00       	push   $0x8021ad
  80009e:	e8 b3 1d 00 00       	call   801e56 <sys_ipc_create_mailbox>
  8000a3:	83 c4 10             	add    $0x10,%esp
  8000a6:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if (handle2 < 0) {panic("%~Failed to create MB\n"); }
  8000a9:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8000ad:	79 14                	jns    8000c3 <_main+0x8b>
  8000af:	83 ec 04             	sub    $0x4,%esp
  8000b2:	68 88 21 80 00       	push   $0x802188
  8000b7:	6a 1b                	push   $0x1b
  8000b9:	68 9f 21 80 00       	push   $0x80219f
  8000be:	e8 db 02 00 00       	call   80039e <_panic>

	//Load & Run Validation Program
	int32 envIdValidation = sys_create_env("ipc2_0_slave", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size) ,(myEnv->percentage_of_WS_pages_to_be_removed));
  8000c3:	a1 20 30 80 00       	mov    0x803020,%eax
  8000c8:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  8000ce:	a1 20 30 80 00       	mov    0x803020,%eax
  8000d3:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  8000d9:	a1 20 30 80 00       	mov    0x803020,%eax
  8000de:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  8000e4:	51                   	push   %ecx
  8000e5:	52                   	push   %edx
  8000e6:	50                   	push   %eax
  8000e7:	68 b5 21 80 00       	push   $0x8021b5
  8000ec:	e8 d9 16 00 00       	call   8017ca <sys_create_env>
  8000f1:	83 c4 10             	add    $0x10,%esp
  8000f4:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if (envIdValidation == E_ENV_CREATION_ERROR)
  8000f7:	83 7d e8 ee          	cmpl   $0xffffffee,-0x18(%ebp)
  8000fb:	75 14                	jne    800111 <_main+0xd9>
		panic("NO AVAILABLE ENVs...");
  8000fd:	83 ec 04             	sub    $0x4,%esp
  800100:	68 c2 21 80 00       	push   $0x8021c2
  800105:	6a 20                	push   $0x20
  800107:	68 9f 21 80 00       	push   $0x80219f
  80010c:	e8 8d 02 00 00       	call   80039e <_panic>
	sys_run_env(envIdValidation);
  800111:	83 ec 0c             	sub    $0xc,%esp
  800114:	ff 75 e8             	pushl  -0x18(%ebp)
  800117:	e8 cc 16 00 00       	call   8017e8 <sys_run_env>
  80011c:	83 c4 10             	add    $0x10,%esp
}
  80011f:	90                   	nop
  800120:	c9                   	leave  
  800121:	c3                   	ret    

00800122 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800122:	55                   	push   %ebp
  800123:	89 e5                	mov    %esp,%ebp
  800125:	57                   	push   %edi
  800126:	56                   	push   %esi
  800127:	53                   	push   %ebx
  800128:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  80012e:	e8 05 17 00 00       	call   801838 <sys_getenvindex>
  800133:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800136:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800139:	89 d0                	mov    %edx,%eax
  80013b:	c1 e0 03             	shl    $0x3,%eax
  80013e:	01 d0                	add    %edx,%eax
  800140:	c1 e0 05             	shl    $0x5,%eax
  800143:	01 d0                	add    %edx,%eax
  800145:	c1 e0 04             	shl    $0x4,%eax
  800148:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80014d:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800152:	a1 20 30 80 00       	mov    0x803020,%eax
  800157:	8a 40 10             	mov    0x10(%eax),%al
  80015a:	84 c0                	test   %al,%al
  80015c:	74 0d                	je     80016b <libmain+0x49>
		binaryname = myEnv->prog_name;
  80015e:	a1 20 30 80 00       	mov    0x803020,%eax
  800163:	83 c0 10             	add    $0x10,%eax
  800166:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80016b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80016f:	7e 0a                	jle    80017b <libmain+0x59>
		binaryname = argv[0];
  800171:	8b 45 0c             	mov    0xc(%ebp),%eax
  800174:	8b 00                	mov    (%eax),%eax
  800176:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  80017b:	83 ec 08             	sub    $0x8,%esp
  80017e:	ff 75 0c             	pushl  0xc(%ebp)
  800181:	ff 75 08             	pushl  0x8(%ebp)
  800184:	e8 af fe ff ff       	call   800038 <_main>
  800189:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80018c:	a1 00 30 80 00       	mov    0x803000,%eax
  800191:	85 c0                	test   %eax,%eax
  800193:	0f 84 d3 01 00 00    	je     80036c <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800199:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80019f:	bb 53 23 80 00       	mov    $0x802353,%ebx
  8001a4:	ba 0e 00 00 00       	mov    $0xe,%edx
  8001a9:	89 c7                	mov    %eax,%edi
  8001ab:	89 de                	mov    %ebx,%esi
  8001ad:	89 d1                	mov    %edx,%ecx
  8001af:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001b1:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8001b7:	b9 56 00 00 00       	mov    $0x56,%ecx
  8001bc:	b0 00                	mov    $0x0,%al
  8001be:	89 d7                	mov    %edx,%edi
  8001c0:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8001c2:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8001c9:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8001cc:	83 ec 08             	sub    $0x8,%esp
  8001cf:	50                   	push   %eax
  8001d0:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001d6:	50                   	push   %eax
  8001d7:	e8 5c 18 00 00       	call   801a38 <sys_utilities>
  8001dc:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001df:	e8 dc 13 00 00       	call   8015c0 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8001e4:	83 ec 0c             	sub    $0xc,%esp
  8001e7:	68 f0 21 80 00       	push   $0x8021f0
  8001ec:	e8 7b 04 00 00       	call   80066c <cprintf>
  8001f1:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8001f4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001f7:	85 c0                	test   %eax,%eax
  8001f9:	74 58                	je     800253 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8001fb:	e8 56 18 00 00       	call   801a56 <sys_get_optimal_num_faults>
  800200:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800203:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800209:	bb b7 23 80 00       	mov    $0x8023b7,%ebx
  80020e:	ba 11 00 00 00       	mov    $0x11,%edx
  800213:	89 c7                	mov    %eax,%edi
  800215:	89 de                	mov    %ebx,%esi
  800217:	89 d1                	mov    %edx,%ecx
  800219:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80021b:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80021e:	b9 53 00 00 00       	mov    $0x53,%ecx
  800223:	b0 00                	mov    $0x0,%al
  800225:	89 d7                	mov    %edx,%edi
  800227:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800229:	83 ec 08             	sub    $0x8,%esp
  80022c:	ff 75 dc             	pushl  -0x24(%ebp)
  80022f:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800235:	50                   	push   %eax
  800236:	e8 fd 17 00 00       	call   801a38 <sys_utilities>
  80023b:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80023e:	83 ec 08             	sub    $0x8,%esp
  800241:	ff 75 dc             	pushl  -0x24(%ebp)
  800244:	68 18 22 80 00       	push   $0x802218
  800249:	e8 1e 04 00 00       	call   80066c <cprintf>
  80024e:	83 c4 10             	add    $0x10,%esp
  800251:	eb 59                	jmp    8002ac <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800253:	a1 20 30 80 00       	mov    0x803020,%eax
  800258:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  80025e:	a1 20 30 80 00       	mov    0x803020,%eax
  800263:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800269:	83 ec 04             	sub    $0x4,%esp
  80026c:	52                   	push   %edx
  80026d:	50                   	push   %eax
  80026e:	68 3c 22 80 00       	push   $0x80223c
  800273:	e8 f4 03 00 00       	call   80066c <cprintf>
  800278:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80027b:	a1 20 30 80 00       	mov    0x803020,%eax
  800280:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800286:	a1 20 30 80 00       	mov    0x803020,%eax
  80028b:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800291:	a1 20 30 80 00       	mov    0x803020,%eax
  800296:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  80029c:	51                   	push   %ecx
  80029d:	52                   	push   %edx
  80029e:	50                   	push   %eax
  80029f:	68 68 22 80 00       	push   $0x802268
  8002a4:	e8 c3 03 00 00       	call   80066c <cprintf>
  8002a9:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8002ac:	a1 20 30 80 00       	mov    0x803020,%eax
  8002b1:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8002b7:	83 ec 08             	sub    $0x8,%esp
  8002ba:	50                   	push   %eax
  8002bb:	68 c5 22 80 00       	push   $0x8022c5
  8002c0:	e8 a7 03 00 00       	call   80066c <cprintf>
  8002c5:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	68 de 22 80 00       	push   $0x8022de
  8002d0:	e8 97 03 00 00       	call   80066c <cprintf>
  8002d5:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002d8:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8002df:	eb 28                	jmp    800309 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8002e1:	a1 20 30 80 00       	mov    0x803020,%eax
  8002e6:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8002e9:	81 c2 74 04 00 00    	add    $0x474,%edx
  8002ef:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8002f2:	83 ec 04             	sub    $0x4,%esp
  8002f5:	50                   	push   %eax
  8002f6:	ff 75 e4             	pushl  -0x1c(%ebp)
  8002f9:	68 fa 22 80 00       	push   $0x8022fa
  8002fe:	e8 69 03 00 00       	call   80066c <cprintf>
  800303:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800306:	ff 45 e4             	incl   -0x1c(%ebp)
  800309:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  80030d:	7e d2                	jle    8002e1 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  80030f:	83 ec 0c             	sub    $0xc,%esp
  800312:	68 09 23 80 00       	push   $0x802309
  800317:	e8 50 03 00 00       	call   80066c <cprintf>
  80031c:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  80031f:	a1 20 30 80 00       	mov    0x803020,%eax
  800324:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80032a:	83 ec 08             	sub    $0x8,%esp
  80032d:	50                   	push   %eax
  80032e:	68 10 23 80 00       	push   $0x802310
  800333:	e8 34 03 00 00       	call   80066c <cprintf>
  800338:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80033b:	a1 20 30 80 00       	mov    0x803020,%eax
  800340:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800346:	83 ec 08             	sub    $0x8,%esp
  800349:	50                   	push   %eax
  80034a:	68 30 23 80 00       	push   $0x802330
  80034f:	e8 18 03 00 00       	call   80066c <cprintf>
  800354:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800357:	83 ec 0c             	sub    $0xc,%esp
  80035a:	68 f0 21 80 00       	push   $0x8021f0
  80035f:	e8 08 03 00 00       	call   80066c <cprintf>
  800364:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800367:	e8 6e 12 00 00       	call   8015da <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80036c:	e8 1f 00 00 00       	call   800390 <exit>
}
  800371:	90                   	nop
  800372:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800375:	5b                   	pop    %ebx
  800376:	5e                   	pop    %esi
  800377:	5f                   	pop    %edi
  800378:	5d                   	pop    %ebp
  800379:	c3                   	ret    

0080037a <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80037a:	55                   	push   %ebp
  80037b:	89 e5                	mov    %esp,%ebp
  80037d:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800380:	83 ec 0c             	sub    $0xc,%esp
  800383:	6a 00                	push   $0x0
  800385:	e8 7a 14 00 00       	call   801804 <sys_destroy_env>
  80038a:	83 c4 10             	add    $0x10,%esp
}
  80038d:	90                   	nop
  80038e:	c9                   	leave  
  80038f:	c3                   	ret    

00800390 <exit>:

void
exit(void)
{
  800390:	55                   	push   %ebp
  800391:	89 e5                	mov    %esp,%ebp
  800393:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800396:	e8 cf 14 00 00       	call   80186a <sys_exit_env>
}
  80039b:	90                   	nop
  80039c:	c9                   	leave  
  80039d:	c3                   	ret    

0080039e <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80039e:	55                   	push   %ebp
  80039f:	89 e5                	mov    %esp,%ebp
  8003a1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8003a4:	8d 45 10             	lea    0x10(%ebp),%eax
  8003a7:	83 c0 04             	add    $0x4,%eax
  8003aa:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8003ad:	a1 28 31 80 00       	mov    0x803128,%eax
  8003b2:	85 c0                	test   %eax,%eax
  8003b4:	74 16                	je     8003cc <_panic+0x2e>
		cprintf("%s: ", argv0);
  8003b6:	a1 28 31 80 00       	mov    0x803128,%eax
  8003bb:	83 ec 08             	sub    $0x8,%esp
  8003be:	50                   	push   %eax
  8003bf:	68 1c 24 80 00       	push   $0x80241c
  8003c4:	e8 a3 02 00 00       	call   80066c <cprintf>
  8003c9:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8003cc:	a1 04 30 80 00       	mov    0x803004,%eax
  8003d1:	83 ec 0c             	sub    $0xc,%esp
  8003d4:	ff 75 0c             	pushl  0xc(%ebp)
  8003d7:	ff 75 08             	pushl  0x8(%ebp)
  8003da:	50                   	push   %eax
  8003db:	68 24 24 80 00       	push   $0x802424
  8003e0:	6a 74                	push   $0x74
  8003e2:	e8 b2 02 00 00       	call   800699 <cprintf_colored>
  8003e7:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8003ea:	8b 45 10             	mov    0x10(%ebp),%eax
  8003ed:	83 ec 08             	sub    $0x8,%esp
  8003f0:	ff 75 f4             	pushl  -0xc(%ebp)
  8003f3:	50                   	push   %eax
  8003f4:	e8 04 02 00 00       	call   8005fd <vcprintf>
  8003f9:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8003fc:	83 ec 08             	sub    $0x8,%esp
  8003ff:	6a 00                	push   $0x0
  800401:	68 4c 24 80 00       	push   $0x80244c
  800406:	e8 f2 01 00 00       	call   8005fd <vcprintf>
  80040b:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80040e:	e8 7d ff ff ff       	call   800390 <exit>

	// should not return here
	while (1) ;
  800413:	eb fe                	jmp    800413 <_panic+0x75>

00800415 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800415:	55                   	push   %ebp
  800416:	89 e5                	mov    %esp,%ebp
  800418:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80041b:	a1 20 30 80 00       	mov    0x803020,%eax
  800420:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800426:	8b 45 0c             	mov    0xc(%ebp),%eax
  800429:	39 c2                	cmp    %eax,%edx
  80042b:	74 14                	je     800441 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80042d:	83 ec 04             	sub    $0x4,%esp
  800430:	68 50 24 80 00       	push   $0x802450
  800435:	6a 26                	push   $0x26
  800437:	68 9c 24 80 00       	push   $0x80249c
  80043c:	e8 5d ff ff ff       	call   80039e <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800441:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800448:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80044f:	e9 c5 00 00 00       	jmp    800519 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800454:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800457:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80045e:	8b 45 08             	mov    0x8(%ebp),%eax
  800461:	01 d0                	add    %edx,%eax
  800463:	8b 00                	mov    (%eax),%eax
  800465:	85 c0                	test   %eax,%eax
  800467:	75 08                	jne    800471 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800469:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80046c:	e9 a5 00 00 00       	jmp    800516 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800471:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800478:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80047f:	eb 69                	jmp    8004ea <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800481:	a1 20 30 80 00       	mov    0x803020,%eax
  800486:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80048c:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80048f:	89 d0                	mov    %edx,%eax
  800491:	01 c0                	add    %eax,%eax
  800493:	01 d0                	add    %edx,%eax
  800495:	c1 e0 03             	shl    $0x3,%eax
  800498:	01 c8                	add    %ecx,%eax
  80049a:	8a 40 04             	mov    0x4(%eax),%al
  80049d:	84 c0                	test   %al,%al
  80049f:	75 46                	jne    8004e7 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8004a1:	a1 20 30 80 00       	mov    0x803020,%eax
  8004a6:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8004ac:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004af:	89 d0                	mov    %edx,%eax
  8004b1:	01 c0                	add    %eax,%eax
  8004b3:	01 d0                	add    %edx,%eax
  8004b5:	c1 e0 03             	shl    $0x3,%eax
  8004b8:	01 c8                	add    %ecx,%eax
  8004ba:	8b 00                	mov    (%eax),%eax
  8004bc:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8004bf:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8004c2:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8004c7:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8004c9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004cc:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8004d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8004d6:	01 c8                	add    %ecx,%eax
  8004d8:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8004da:	39 c2                	cmp    %eax,%edx
  8004dc:	75 09                	jne    8004e7 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8004de:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8004e5:	eb 15                	jmp    8004fc <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004e7:	ff 45 e8             	incl   -0x18(%ebp)
  8004ea:	a1 20 30 80 00       	mov    0x803020,%eax
  8004ef:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8004f5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8004f8:	39 c2                	cmp    %eax,%edx
  8004fa:	77 85                	ja     800481 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8004fc:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800500:	75 14                	jne    800516 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800502:	83 ec 04             	sub    $0x4,%esp
  800505:	68 a8 24 80 00       	push   $0x8024a8
  80050a:	6a 3a                	push   $0x3a
  80050c:	68 9c 24 80 00       	push   $0x80249c
  800511:	e8 88 fe ff ff       	call   80039e <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800516:	ff 45 f0             	incl   -0x10(%ebp)
  800519:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80051c:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80051f:	0f 8c 2f ff ff ff    	jl     800454 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800525:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80052c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800533:	eb 26                	jmp    80055b <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800535:	a1 20 30 80 00       	mov    0x803020,%eax
  80053a:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800540:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800543:	89 d0                	mov    %edx,%eax
  800545:	01 c0                	add    %eax,%eax
  800547:	01 d0                	add    %edx,%eax
  800549:	c1 e0 03             	shl    $0x3,%eax
  80054c:	01 c8                	add    %ecx,%eax
  80054e:	8a 40 04             	mov    0x4(%eax),%al
  800551:	3c 01                	cmp    $0x1,%al
  800553:	75 03                	jne    800558 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800555:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800558:	ff 45 e0             	incl   -0x20(%ebp)
  80055b:	a1 20 30 80 00       	mov    0x803020,%eax
  800560:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800566:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800569:	39 c2                	cmp    %eax,%edx
  80056b:	77 c8                	ja     800535 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  80056d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800570:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800573:	74 14                	je     800589 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800575:	83 ec 04             	sub    $0x4,%esp
  800578:	68 fc 24 80 00       	push   $0x8024fc
  80057d:	6a 44                	push   $0x44
  80057f:	68 9c 24 80 00       	push   $0x80249c
  800584:	e8 15 fe ff ff       	call   80039e <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800589:	90                   	nop
  80058a:	c9                   	leave  
  80058b:	c3                   	ret    

0080058c <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  80058c:	55                   	push   %ebp
  80058d:	89 e5                	mov    %esp,%ebp
  80058f:	53                   	push   %ebx
  800590:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800593:	8b 45 0c             	mov    0xc(%ebp),%eax
  800596:	8b 00                	mov    (%eax),%eax
  800598:	8d 48 01             	lea    0x1(%eax),%ecx
  80059b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80059e:	89 0a                	mov    %ecx,(%edx)
  8005a0:	8b 55 08             	mov    0x8(%ebp),%edx
  8005a3:	88 d1                	mov    %dl,%cl
  8005a5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005a8:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8005ac:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005af:	8b 00                	mov    (%eax),%eax
  8005b1:	3d ff 00 00 00       	cmp    $0xff,%eax
  8005b6:	75 30                	jne    8005e8 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8005b8:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  8005be:	a0 40 30 80 00       	mov    0x803040,%al
  8005c3:	0f b6 c0             	movzbl %al,%eax
  8005c6:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005c9:	8b 09                	mov    (%ecx),%ecx
  8005cb:	89 cb                	mov    %ecx,%ebx
  8005cd:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005d0:	83 c1 08             	add    $0x8,%ecx
  8005d3:	52                   	push   %edx
  8005d4:	50                   	push   %eax
  8005d5:	53                   	push   %ebx
  8005d6:	51                   	push   %ecx
  8005d7:	e8 a0 0f 00 00       	call   80157c <sys_cputs>
  8005dc:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8005df:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005e2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8005e8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005eb:	8b 40 04             	mov    0x4(%eax),%eax
  8005ee:	8d 50 01             	lea    0x1(%eax),%edx
  8005f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005f4:	89 50 04             	mov    %edx,0x4(%eax)
}
  8005f7:	90                   	nop
  8005f8:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8005fb:	c9                   	leave  
  8005fc:	c3                   	ret    

008005fd <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8005fd:	55                   	push   %ebp
  8005fe:	89 e5                	mov    %esp,%ebp
  800600:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800606:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80060d:	00 00 00 
	b.cnt = 0;
  800610:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800617:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80061a:	ff 75 0c             	pushl  0xc(%ebp)
  80061d:	ff 75 08             	pushl  0x8(%ebp)
  800620:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800626:	50                   	push   %eax
  800627:	68 8c 05 80 00       	push   $0x80058c
  80062c:	e8 5a 02 00 00       	call   80088b <vprintfmt>
  800631:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800634:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  80063a:	a0 40 30 80 00       	mov    0x803040,%al
  80063f:	0f b6 c0             	movzbl %al,%eax
  800642:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800648:	52                   	push   %edx
  800649:	50                   	push   %eax
  80064a:	51                   	push   %ecx
  80064b:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800651:	83 c0 08             	add    $0x8,%eax
  800654:	50                   	push   %eax
  800655:	e8 22 0f 00 00       	call   80157c <sys_cputs>
  80065a:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  80065d:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800664:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80066a:	c9                   	leave  
  80066b:	c3                   	ret    

0080066c <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  80066c:	55                   	push   %ebp
  80066d:	89 e5                	mov    %esp,%ebp
  80066f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800672:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800679:	8d 45 0c             	lea    0xc(%ebp),%eax
  80067c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80067f:	8b 45 08             	mov    0x8(%ebp),%eax
  800682:	83 ec 08             	sub    $0x8,%esp
  800685:	ff 75 f4             	pushl  -0xc(%ebp)
  800688:	50                   	push   %eax
  800689:	e8 6f ff ff ff       	call   8005fd <vcprintf>
  80068e:	83 c4 10             	add    $0x10,%esp
  800691:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800694:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800697:	c9                   	leave  
  800698:	c3                   	ret    

00800699 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800699:	55                   	push   %ebp
  80069a:	89 e5                	mov    %esp,%ebp
  80069c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80069f:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8006a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8006a9:	c1 e0 08             	shl    $0x8,%eax
  8006ac:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  8006b1:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006b4:	83 c0 04             	add    $0x4,%eax
  8006b7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8006ba:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006bd:	83 ec 08             	sub    $0x8,%esp
  8006c0:	ff 75 f4             	pushl  -0xc(%ebp)
  8006c3:	50                   	push   %eax
  8006c4:	e8 34 ff ff ff       	call   8005fd <vcprintf>
  8006c9:	83 c4 10             	add    $0x10,%esp
  8006cc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8006cf:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  8006d6:	07 00 00 

	return cnt;
  8006d9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006dc:	c9                   	leave  
  8006dd:	c3                   	ret    

008006de <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8006de:	55                   	push   %ebp
  8006df:	89 e5                	mov    %esp,%ebp
  8006e1:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8006e4:	e8 d7 0e 00 00       	call   8015c0 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8006e9:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006ec:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8006ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8006f2:	83 ec 08             	sub    $0x8,%esp
  8006f5:	ff 75 f4             	pushl  -0xc(%ebp)
  8006f8:	50                   	push   %eax
  8006f9:	e8 ff fe ff ff       	call   8005fd <vcprintf>
  8006fe:	83 c4 10             	add    $0x10,%esp
  800701:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800704:	e8 d1 0e 00 00       	call   8015da <sys_unlock_cons>
	return cnt;
  800709:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80070c:	c9                   	leave  
  80070d:	c3                   	ret    

0080070e <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80070e:	55                   	push   %ebp
  80070f:	89 e5                	mov    %esp,%ebp
  800711:	53                   	push   %ebx
  800712:	83 ec 14             	sub    $0x14,%esp
  800715:	8b 45 10             	mov    0x10(%ebp),%eax
  800718:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80071b:	8b 45 14             	mov    0x14(%ebp),%eax
  80071e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800721:	8b 45 18             	mov    0x18(%ebp),%eax
  800724:	ba 00 00 00 00       	mov    $0x0,%edx
  800729:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80072c:	77 55                	ja     800783 <printnum+0x75>
  80072e:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800731:	72 05                	jb     800738 <printnum+0x2a>
  800733:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800736:	77 4b                	ja     800783 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800738:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80073b:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80073e:	8b 45 18             	mov    0x18(%ebp),%eax
  800741:	ba 00 00 00 00       	mov    $0x0,%edx
  800746:	52                   	push   %edx
  800747:	50                   	push   %eax
  800748:	ff 75 f4             	pushl  -0xc(%ebp)
  80074b:	ff 75 f0             	pushl  -0x10(%ebp)
  80074e:	e8 ad 17 00 00       	call   801f00 <__udivdi3>
  800753:	83 c4 10             	add    $0x10,%esp
  800756:	83 ec 04             	sub    $0x4,%esp
  800759:	ff 75 20             	pushl  0x20(%ebp)
  80075c:	53                   	push   %ebx
  80075d:	ff 75 18             	pushl  0x18(%ebp)
  800760:	52                   	push   %edx
  800761:	50                   	push   %eax
  800762:	ff 75 0c             	pushl  0xc(%ebp)
  800765:	ff 75 08             	pushl  0x8(%ebp)
  800768:	e8 a1 ff ff ff       	call   80070e <printnum>
  80076d:	83 c4 20             	add    $0x20,%esp
  800770:	eb 1a                	jmp    80078c <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800772:	83 ec 08             	sub    $0x8,%esp
  800775:	ff 75 0c             	pushl  0xc(%ebp)
  800778:	ff 75 20             	pushl  0x20(%ebp)
  80077b:	8b 45 08             	mov    0x8(%ebp),%eax
  80077e:	ff d0                	call   *%eax
  800780:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800783:	ff 4d 1c             	decl   0x1c(%ebp)
  800786:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80078a:	7f e6                	jg     800772 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80078c:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80078f:	bb 00 00 00 00       	mov    $0x0,%ebx
  800794:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800797:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80079a:	53                   	push   %ebx
  80079b:	51                   	push   %ecx
  80079c:	52                   	push   %edx
  80079d:	50                   	push   %eax
  80079e:	e8 6d 18 00 00       	call   802010 <__umoddi3>
  8007a3:	83 c4 10             	add    $0x10,%esp
  8007a6:	05 74 27 80 00       	add    $0x802774,%eax
  8007ab:	8a 00                	mov    (%eax),%al
  8007ad:	0f be c0             	movsbl %al,%eax
  8007b0:	83 ec 08             	sub    $0x8,%esp
  8007b3:	ff 75 0c             	pushl  0xc(%ebp)
  8007b6:	50                   	push   %eax
  8007b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ba:	ff d0                	call   *%eax
  8007bc:	83 c4 10             	add    $0x10,%esp
}
  8007bf:	90                   	nop
  8007c0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007c3:	c9                   	leave  
  8007c4:	c3                   	ret    

008007c5 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8007c5:	55                   	push   %ebp
  8007c6:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007c8:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007cc:	7e 1c                	jle    8007ea <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8007ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d1:	8b 00                	mov    (%eax),%eax
  8007d3:	8d 50 08             	lea    0x8(%eax),%edx
  8007d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d9:	89 10                	mov    %edx,(%eax)
  8007db:	8b 45 08             	mov    0x8(%ebp),%eax
  8007de:	8b 00                	mov    (%eax),%eax
  8007e0:	83 e8 08             	sub    $0x8,%eax
  8007e3:	8b 50 04             	mov    0x4(%eax),%edx
  8007e6:	8b 00                	mov    (%eax),%eax
  8007e8:	eb 40                	jmp    80082a <getuint+0x65>
	else if (lflag)
  8007ea:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8007ee:	74 1e                	je     80080e <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8007f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f3:	8b 00                	mov    (%eax),%eax
  8007f5:	8d 50 04             	lea    0x4(%eax),%edx
  8007f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8007fb:	89 10                	mov    %edx,(%eax)
  8007fd:	8b 45 08             	mov    0x8(%ebp),%eax
  800800:	8b 00                	mov    (%eax),%eax
  800802:	83 e8 04             	sub    $0x4,%eax
  800805:	8b 00                	mov    (%eax),%eax
  800807:	ba 00 00 00 00       	mov    $0x0,%edx
  80080c:	eb 1c                	jmp    80082a <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80080e:	8b 45 08             	mov    0x8(%ebp),%eax
  800811:	8b 00                	mov    (%eax),%eax
  800813:	8d 50 04             	lea    0x4(%eax),%edx
  800816:	8b 45 08             	mov    0x8(%ebp),%eax
  800819:	89 10                	mov    %edx,(%eax)
  80081b:	8b 45 08             	mov    0x8(%ebp),%eax
  80081e:	8b 00                	mov    (%eax),%eax
  800820:	83 e8 04             	sub    $0x4,%eax
  800823:	8b 00                	mov    (%eax),%eax
  800825:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80082a:	5d                   	pop    %ebp
  80082b:	c3                   	ret    

0080082c <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80082c:	55                   	push   %ebp
  80082d:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80082f:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800833:	7e 1c                	jle    800851 <getint+0x25>
		return va_arg(*ap, long long);
  800835:	8b 45 08             	mov    0x8(%ebp),%eax
  800838:	8b 00                	mov    (%eax),%eax
  80083a:	8d 50 08             	lea    0x8(%eax),%edx
  80083d:	8b 45 08             	mov    0x8(%ebp),%eax
  800840:	89 10                	mov    %edx,(%eax)
  800842:	8b 45 08             	mov    0x8(%ebp),%eax
  800845:	8b 00                	mov    (%eax),%eax
  800847:	83 e8 08             	sub    $0x8,%eax
  80084a:	8b 50 04             	mov    0x4(%eax),%edx
  80084d:	8b 00                	mov    (%eax),%eax
  80084f:	eb 38                	jmp    800889 <getint+0x5d>
	else if (lflag)
  800851:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800855:	74 1a                	je     800871 <getint+0x45>
		return va_arg(*ap, long);
  800857:	8b 45 08             	mov    0x8(%ebp),%eax
  80085a:	8b 00                	mov    (%eax),%eax
  80085c:	8d 50 04             	lea    0x4(%eax),%edx
  80085f:	8b 45 08             	mov    0x8(%ebp),%eax
  800862:	89 10                	mov    %edx,(%eax)
  800864:	8b 45 08             	mov    0x8(%ebp),%eax
  800867:	8b 00                	mov    (%eax),%eax
  800869:	83 e8 04             	sub    $0x4,%eax
  80086c:	8b 00                	mov    (%eax),%eax
  80086e:	99                   	cltd   
  80086f:	eb 18                	jmp    800889 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800871:	8b 45 08             	mov    0x8(%ebp),%eax
  800874:	8b 00                	mov    (%eax),%eax
  800876:	8d 50 04             	lea    0x4(%eax),%edx
  800879:	8b 45 08             	mov    0x8(%ebp),%eax
  80087c:	89 10                	mov    %edx,(%eax)
  80087e:	8b 45 08             	mov    0x8(%ebp),%eax
  800881:	8b 00                	mov    (%eax),%eax
  800883:	83 e8 04             	sub    $0x4,%eax
  800886:	8b 00                	mov    (%eax),%eax
  800888:	99                   	cltd   
}
  800889:	5d                   	pop    %ebp
  80088a:	c3                   	ret    

0080088b <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  80088b:	55                   	push   %ebp
  80088c:	89 e5                	mov    %esp,%ebp
  80088e:	56                   	push   %esi
  80088f:	53                   	push   %ebx
  800890:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800893:	eb 17                	jmp    8008ac <vprintfmt+0x21>
			if (ch == '\0')
  800895:	85 db                	test   %ebx,%ebx
  800897:	0f 84 c1 03 00 00    	je     800c5e <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  80089d:	83 ec 08             	sub    $0x8,%esp
  8008a0:	ff 75 0c             	pushl  0xc(%ebp)
  8008a3:	53                   	push   %ebx
  8008a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a7:	ff d0                	call   *%eax
  8008a9:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008ac:	8b 45 10             	mov    0x10(%ebp),%eax
  8008af:	8d 50 01             	lea    0x1(%eax),%edx
  8008b2:	89 55 10             	mov    %edx,0x10(%ebp)
  8008b5:	8a 00                	mov    (%eax),%al
  8008b7:	0f b6 d8             	movzbl %al,%ebx
  8008ba:	83 fb 25             	cmp    $0x25,%ebx
  8008bd:	75 d6                	jne    800895 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8008bf:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8008c3:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8008ca:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8008d1:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8008d8:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8008df:	8b 45 10             	mov    0x10(%ebp),%eax
  8008e2:	8d 50 01             	lea    0x1(%eax),%edx
  8008e5:	89 55 10             	mov    %edx,0x10(%ebp)
  8008e8:	8a 00                	mov    (%eax),%al
  8008ea:	0f b6 d8             	movzbl %al,%ebx
  8008ed:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8008f0:	83 f8 5b             	cmp    $0x5b,%eax
  8008f3:	0f 87 3d 03 00 00    	ja     800c36 <vprintfmt+0x3ab>
  8008f9:	8b 04 85 98 27 80 00 	mov    0x802798(,%eax,4),%eax
  800900:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800902:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800906:	eb d7                	jmp    8008df <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800908:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80090c:	eb d1                	jmp    8008df <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80090e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800915:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800918:	89 d0                	mov    %edx,%eax
  80091a:	c1 e0 02             	shl    $0x2,%eax
  80091d:	01 d0                	add    %edx,%eax
  80091f:	01 c0                	add    %eax,%eax
  800921:	01 d8                	add    %ebx,%eax
  800923:	83 e8 30             	sub    $0x30,%eax
  800926:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800929:	8b 45 10             	mov    0x10(%ebp),%eax
  80092c:	8a 00                	mov    (%eax),%al
  80092e:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800931:	83 fb 2f             	cmp    $0x2f,%ebx
  800934:	7e 3e                	jle    800974 <vprintfmt+0xe9>
  800936:	83 fb 39             	cmp    $0x39,%ebx
  800939:	7f 39                	jg     800974 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80093b:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80093e:	eb d5                	jmp    800915 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800940:	8b 45 14             	mov    0x14(%ebp),%eax
  800943:	83 c0 04             	add    $0x4,%eax
  800946:	89 45 14             	mov    %eax,0x14(%ebp)
  800949:	8b 45 14             	mov    0x14(%ebp),%eax
  80094c:	83 e8 04             	sub    $0x4,%eax
  80094f:	8b 00                	mov    (%eax),%eax
  800951:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800954:	eb 1f                	jmp    800975 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800956:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80095a:	79 83                	jns    8008df <vprintfmt+0x54>
				width = 0;
  80095c:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800963:	e9 77 ff ff ff       	jmp    8008df <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800968:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80096f:	e9 6b ff ff ff       	jmp    8008df <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800974:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800975:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800979:	0f 89 60 ff ff ff    	jns    8008df <vprintfmt+0x54>
				width = precision, precision = -1;
  80097f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800982:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800985:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  80098c:	e9 4e ff ff ff       	jmp    8008df <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800991:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800994:	e9 46 ff ff ff       	jmp    8008df <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800999:	8b 45 14             	mov    0x14(%ebp),%eax
  80099c:	83 c0 04             	add    $0x4,%eax
  80099f:	89 45 14             	mov    %eax,0x14(%ebp)
  8009a2:	8b 45 14             	mov    0x14(%ebp),%eax
  8009a5:	83 e8 04             	sub    $0x4,%eax
  8009a8:	8b 00                	mov    (%eax),%eax
  8009aa:	83 ec 08             	sub    $0x8,%esp
  8009ad:	ff 75 0c             	pushl  0xc(%ebp)
  8009b0:	50                   	push   %eax
  8009b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b4:	ff d0                	call   *%eax
  8009b6:	83 c4 10             	add    $0x10,%esp
			break;
  8009b9:	e9 9b 02 00 00       	jmp    800c59 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8009be:	8b 45 14             	mov    0x14(%ebp),%eax
  8009c1:	83 c0 04             	add    $0x4,%eax
  8009c4:	89 45 14             	mov    %eax,0x14(%ebp)
  8009c7:	8b 45 14             	mov    0x14(%ebp),%eax
  8009ca:	83 e8 04             	sub    $0x4,%eax
  8009cd:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8009cf:	85 db                	test   %ebx,%ebx
  8009d1:	79 02                	jns    8009d5 <vprintfmt+0x14a>
				err = -err;
  8009d3:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8009d5:	83 fb 64             	cmp    $0x64,%ebx
  8009d8:	7f 0b                	jg     8009e5 <vprintfmt+0x15a>
  8009da:	8b 34 9d e0 25 80 00 	mov    0x8025e0(,%ebx,4),%esi
  8009e1:	85 f6                	test   %esi,%esi
  8009e3:	75 19                	jne    8009fe <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8009e5:	53                   	push   %ebx
  8009e6:	68 85 27 80 00       	push   $0x802785
  8009eb:	ff 75 0c             	pushl  0xc(%ebp)
  8009ee:	ff 75 08             	pushl  0x8(%ebp)
  8009f1:	e8 70 02 00 00       	call   800c66 <printfmt>
  8009f6:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8009f9:	e9 5b 02 00 00       	jmp    800c59 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8009fe:	56                   	push   %esi
  8009ff:	68 8e 27 80 00       	push   $0x80278e
  800a04:	ff 75 0c             	pushl  0xc(%ebp)
  800a07:	ff 75 08             	pushl  0x8(%ebp)
  800a0a:	e8 57 02 00 00       	call   800c66 <printfmt>
  800a0f:	83 c4 10             	add    $0x10,%esp
			break;
  800a12:	e9 42 02 00 00       	jmp    800c59 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800a17:	8b 45 14             	mov    0x14(%ebp),%eax
  800a1a:	83 c0 04             	add    $0x4,%eax
  800a1d:	89 45 14             	mov    %eax,0x14(%ebp)
  800a20:	8b 45 14             	mov    0x14(%ebp),%eax
  800a23:	83 e8 04             	sub    $0x4,%eax
  800a26:	8b 30                	mov    (%eax),%esi
  800a28:	85 f6                	test   %esi,%esi
  800a2a:	75 05                	jne    800a31 <vprintfmt+0x1a6>
				p = "(null)";
  800a2c:	be 91 27 80 00       	mov    $0x802791,%esi
			if (width > 0 && padc != '-')
  800a31:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a35:	7e 6d                	jle    800aa4 <vprintfmt+0x219>
  800a37:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800a3b:	74 67                	je     800aa4 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800a3d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a40:	83 ec 08             	sub    $0x8,%esp
  800a43:	50                   	push   %eax
  800a44:	56                   	push   %esi
  800a45:	e8 1e 03 00 00       	call   800d68 <strnlen>
  800a4a:	83 c4 10             	add    $0x10,%esp
  800a4d:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800a50:	eb 16                	jmp    800a68 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800a52:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800a56:	83 ec 08             	sub    $0x8,%esp
  800a59:	ff 75 0c             	pushl  0xc(%ebp)
  800a5c:	50                   	push   %eax
  800a5d:	8b 45 08             	mov    0x8(%ebp),%eax
  800a60:	ff d0                	call   *%eax
  800a62:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800a65:	ff 4d e4             	decl   -0x1c(%ebp)
  800a68:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a6c:	7f e4                	jg     800a52 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a6e:	eb 34                	jmp    800aa4 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800a70:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800a74:	74 1c                	je     800a92 <vprintfmt+0x207>
  800a76:	83 fb 1f             	cmp    $0x1f,%ebx
  800a79:	7e 05                	jle    800a80 <vprintfmt+0x1f5>
  800a7b:	83 fb 7e             	cmp    $0x7e,%ebx
  800a7e:	7e 12                	jle    800a92 <vprintfmt+0x207>
					putch('?', putdat);
  800a80:	83 ec 08             	sub    $0x8,%esp
  800a83:	ff 75 0c             	pushl  0xc(%ebp)
  800a86:	6a 3f                	push   $0x3f
  800a88:	8b 45 08             	mov    0x8(%ebp),%eax
  800a8b:	ff d0                	call   *%eax
  800a8d:	83 c4 10             	add    $0x10,%esp
  800a90:	eb 0f                	jmp    800aa1 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800a92:	83 ec 08             	sub    $0x8,%esp
  800a95:	ff 75 0c             	pushl  0xc(%ebp)
  800a98:	53                   	push   %ebx
  800a99:	8b 45 08             	mov    0x8(%ebp),%eax
  800a9c:	ff d0                	call   *%eax
  800a9e:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800aa1:	ff 4d e4             	decl   -0x1c(%ebp)
  800aa4:	89 f0                	mov    %esi,%eax
  800aa6:	8d 70 01             	lea    0x1(%eax),%esi
  800aa9:	8a 00                	mov    (%eax),%al
  800aab:	0f be d8             	movsbl %al,%ebx
  800aae:	85 db                	test   %ebx,%ebx
  800ab0:	74 24                	je     800ad6 <vprintfmt+0x24b>
  800ab2:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800ab6:	78 b8                	js     800a70 <vprintfmt+0x1e5>
  800ab8:	ff 4d e0             	decl   -0x20(%ebp)
  800abb:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800abf:	79 af                	jns    800a70 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800ac1:	eb 13                	jmp    800ad6 <vprintfmt+0x24b>
				putch(' ', putdat);
  800ac3:	83 ec 08             	sub    $0x8,%esp
  800ac6:	ff 75 0c             	pushl  0xc(%ebp)
  800ac9:	6a 20                	push   $0x20
  800acb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ace:	ff d0                	call   *%eax
  800ad0:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800ad3:	ff 4d e4             	decl   -0x1c(%ebp)
  800ad6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ada:	7f e7                	jg     800ac3 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800adc:	e9 78 01 00 00       	jmp    800c59 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800ae1:	83 ec 08             	sub    $0x8,%esp
  800ae4:	ff 75 e8             	pushl  -0x18(%ebp)
  800ae7:	8d 45 14             	lea    0x14(%ebp),%eax
  800aea:	50                   	push   %eax
  800aeb:	e8 3c fd ff ff       	call   80082c <getint>
  800af0:	83 c4 10             	add    $0x10,%esp
  800af3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800af6:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800af9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800afc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800aff:	85 d2                	test   %edx,%edx
  800b01:	79 23                	jns    800b26 <vprintfmt+0x29b>
				putch('-', putdat);
  800b03:	83 ec 08             	sub    $0x8,%esp
  800b06:	ff 75 0c             	pushl  0xc(%ebp)
  800b09:	6a 2d                	push   $0x2d
  800b0b:	8b 45 08             	mov    0x8(%ebp),%eax
  800b0e:	ff d0                	call   *%eax
  800b10:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800b13:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b16:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b19:	f7 d8                	neg    %eax
  800b1b:	83 d2 00             	adc    $0x0,%edx
  800b1e:	f7 da                	neg    %edx
  800b20:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b23:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800b26:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b2d:	e9 bc 00 00 00       	jmp    800bee <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800b32:	83 ec 08             	sub    $0x8,%esp
  800b35:	ff 75 e8             	pushl  -0x18(%ebp)
  800b38:	8d 45 14             	lea    0x14(%ebp),%eax
  800b3b:	50                   	push   %eax
  800b3c:	e8 84 fc ff ff       	call   8007c5 <getuint>
  800b41:	83 c4 10             	add    $0x10,%esp
  800b44:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b47:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800b4a:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b51:	e9 98 00 00 00       	jmp    800bee <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800b56:	83 ec 08             	sub    $0x8,%esp
  800b59:	ff 75 0c             	pushl  0xc(%ebp)
  800b5c:	6a 58                	push   $0x58
  800b5e:	8b 45 08             	mov    0x8(%ebp),%eax
  800b61:	ff d0                	call   *%eax
  800b63:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b66:	83 ec 08             	sub    $0x8,%esp
  800b69:	ff 75 0c             	pushl  0xc(%ebp)
  800b6c:	6a 58                	push   $0x58
  800b6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800b71:	ff d0                	call   *%eax
  800b73:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b76:	83 ec 08             	sub    $0x8,%esp
  800b79:	ff 75 0c             	pushl  0xc(%ebp)
  800b7c:	6a 58                	push   $0x58
  800b7e:	8b 45 08             	mov    0x8(%ebp),%eax
  800b81:	ff d0                	call   *%eax
  800b83:	83 c4 10             	add    $0x10,%esp
			break;
  800b86:	e9 ce 00 00 00       	jmp    800c59 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800b8b:	83 ec 08             	sub    $0x8,%esp
  800b8e:	ff 75 0c             	pushl  0xc(%ebp)
  800b91:	6a 30                	push   $0x30
  800b93:	8b 45 08             	mov    0x8(%ebp),%eax
  800b96:	ff d0                	call   *%eax
  800b98:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800b9b:	83 ec 08             	sub    $0x8,%esp
  800b9e:	ff 75 0c             	pushl  0xc(%ebp)
  800ba1:	6a 78                	push   $0x78
  800ba3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ba6:	ff d0                	call   *%eax
  800ba8:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800bab:	8b 45 14             	mov    0x14(%ebp),%eax
  800bae:	83 c0 04             	add    $0x4,%eax
  800bb1:	89 45 14             	mov    %eax,0x14(%ebp)
  800bb4:	8b 45 14             	mov    0x14(%ebp),%eax
  800bb7:	83 e8 04             	sub    $0x4,%eax
  800bba:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800bbc:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bbf:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800bc6:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800bcd:	eb 1f                	jmp    800bee <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800bcf:	83 ec 08             	sub    $0x8,%esp
  800bd2:	ff 75 e8             	pushl  -0x18(%ebp)
  800bd5:	8d 45 14             	lea    0x14(%ebp),%eax
  800bd8:	50                   	push   %eax
  800bd9:	e8 e7 fb ff ff       	call   8007c5 <getuint>
  800bde:	83 c4 10             	add    $0x10,%esp
  800be1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800be4:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800be7:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800bee:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800bf2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800bf5:	83 ec 04             	sub    $0x4,%esp
  800bf8:	52                   	push   %edx
  800bf9:	ff 75 e4             	pushl  -0x1c(%ebp)
  800bfc:	50                   	push   %eax
  800bfd:	ff 75 f4             	pushl  -0xc(%ebp)
  800c00:	ff 75 f0             	pushl  -0x10(%ebp)
  800c03:	ff 75 0c             	pushl  0xc(%ebp)
  800c06:	ff 75 08             	pushl  0x8(%ebp)
  800c09:	e8 00 fb ff ff       	call   80070e <printnum>
  800c0e:	83 c4 20             	add    $0x20,%esp
			break;
  800c11:	eb 46                	jmp    800c59 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800c13:	83 ec 08             	sub    $0x8,%esp
  800c16:	ff 75 0c             	pushl  0xc(%ebp)
  800c19:	53                   	push   %ebx
  800c1a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c1d:	ff d0                	call   *%eax
  800c1f:	83 c4 10             	add    $0x10,%esp
			break;
  800c22:	eb 35                	jmp    800c59 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800c24:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800c2b:	eb 2c                	jmp    800c59 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800c2d:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800c34:	eb 23                	jmp    800c59 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800c36:	83 ec 08             	sub    $0x8,%esp
  800c39:	ff 75 0c             	pushl  0xc(%ebp)
  800c3c:	6a 25                	push   $0x25
  800c3e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c41:	ff d0                	call   *%eax
  800c43:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800c46:	ff 4d 10             	decl   0x10(%ebp)
  800c49:	eb 03                	jmp    800c4e <vprintfmt+0x3c3>
  800c4b:	ff 4d 10             	decl   0x10(%ebp)
  800c4e:	8b 45 10             	mov    0x10(%ebp),%eax
  800c51:	48                   	dec    %eax
  800c52:	8a 00                	mov    (%eax),%al
  800c54:	3c 25                	cmp    $0x25,%al
  800c56:	75 f3                	jne    800c4b <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800c58:	90                   	nop
		}
	}
  800c59:	e9 35 fc ff ff       	jmp    800893 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800c5e:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800c5f:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800c62:	5b                   	pop    %ebx
  800c63:	5e                   	pop    %esi
  800c64:	5d                   	pop    %ebp
  800c65:	c3                   	ret    

00800c66 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800c66:	55                   	push   %ebp
  800c67:	89 e5                	mov    %esp,%ebp
  800c69:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800c6c:	8d 45 10             	lea    0x10(%ebp),%eax
  800c6f:	83 c0 04             	add    $0x4,%eax
  800c72:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800c75:	8b 45 10             	mov    0x10(%ebp),%eax
  800c78:	ff 75 f4             	pushl  -0xc(%ebp)
  800c7b:	50                   	push   %eax
  800c7c:	ff 75 0c             	pushl  0xc(%ebp)
  800c7f:	ff 75 08             	pushl  0x8(%ebp)
  800c82:	e8 04 fc ff ff       	call   80088b <vprintfmt>
  800c87:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800c8a:	90                   	nop
  800c8b:	c9                   	leave  
  800c8c:	c3                   	ret    

00800c8d <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800c8d:	55                   	push   %ebp
  800c8e:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800c90:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c93:	8b 40 08             	mov    0x8(%eax),%eax
  800c96:	8d 50 01             	lea    0x1(%eax),%edx
  800c99:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c9c:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800c9f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ca2:	8b 10                	mov    (%eax),%edx
  800ca4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ca7:	8b 40 04             	mov    0x4(%eax),%eax
  800caa:	39 c2                	cmp    %eax,%edx
  800cac:	73 12                	jae    800cc0 <sprintputch+0x33>
		*b->buf++ = ch;
  800cae:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cb1:	8b 00                	mov    (%eax),%eax
  800cb3:	8d 48 01             	lea    0x1(%eax),%ecx
  800cb6:	8b 55 0c             	mov    0xc(%ebp),%edx
  800cb9:	89 0a                	mov    %ecx,(%edx)
  800cbb:	8b 55 08             	mov    0x8(%ebp),%edx
  800cbe:	88 10                	mov    %dl,(%eax)
}
  800cc0:	90                   	nop
  800cc1:	5d                   	pop    %ebp
  800cc2:	c3                   	ret    

00800cc3 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800cc3:	55                   	push   %ebp
  800cc4:	89 e5                	mov    %esp,%ebp
  800cc6:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800cc9:	8b 45 08             	mov    0x8(%ebp),%eax
  800ccc:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800ccf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cd2:	8d 50 ff             	lea    -0x1(%eax),%edx
  800cd5:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd8:	01 d0                	add    %edx,%eax
  800cda:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cdd:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800ce4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800ce8:	74 06                	je     800cf0 <vsnprintf+0x2d>
  800cea:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cee:	7f 07                	jg     800cf7 <vsnprintf+0x34>
		return -E_INVAL;
  800cf0:	b8 03 00 00 00       	mov    $0x3,%eax
  800cf5:	eb 20                	jmp    800d17 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800cf7:	ff 75 14             	pushl  0x14(%ebp)
  800cfa:	ff 75 10             	pushl  0x10(%ebp)
  800cfd:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800d00:	50                   	push   %eax
  800d01:	68 8d 0c 80 00       	push   $0x800c8d
  800d06:	e8 80 fb ff ff       	call   80088b <vprintfmt>
  800d0b:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800d0e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d11:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800d14:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800d17:	c9                   	leave  
  800d18:	c3                   	ret    

00800d19 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800d19:	55                   	push   %ebp
  800d1a:	89 e5                	mov    %esp,%ebp
  800d1c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800d1f:	8d 45 10             	lea    0x10(%ebp),%eax
  800d22:	83 c0 04             	add    $0x4,%eax
  800d25:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800d28:	8b 45 10             	mov    0x10(%ebp),%eax
  800d2b:	ff 75 f4             	pushl  -0xc(%ebp)
  800d2e:	50                   	push   %eax
  800d2f:	ff 75 0c             	pushl  0xc(%ebp)
  800d32:	ff 75 08             	pushl  0x8(%ebp)
  800d35:	e8 89 ff ff ff       	call   800cc3 <vsnprintf>
  800d3a:	83 c4 10             	add    $0x10,%esp
  800d3d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800d40:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d43:	c9                   	leave  
  800d44:	c3                   	ret    

00800d45 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d45:	55                   	push   %ebp
  800d46:	89 e5                	mov    %esp,%ebp
  800d48:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d4b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d52:	eb 06                	jmp    800d5a <strlen+0x15>
		n++;
  800d54:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800d57:	ff 45 08             	incl   0x8(%ebp)
  800d5a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d5d:	8a 00                	mov    (%eax),%al
  800d5f:	84 c0                	test   %al,%al
  800d61:	75 f1                	jne    800d54 <strlen+0xf>
		n++;
	return n;
  800d63:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d66:	c9                   	leave  
  800d67:	c3                   	ret    

00800d68 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800d68:	55                   	push   %ebp
  800d69:	89 e5                	mov    %esp,%ebp
  800d6b:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d6e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d75:	eb 09                	jmp    800d80 <strnlen+0x18>
		n++;
  800d77:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d7a:	ff 45 08             	incl   0x8(%ebp)
  800d7d:	ff 4d 0c             	decl   0xc(%ebp)
  800d80:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d84:	74 09                	je     800d8f <strnlen+0x27>
  800d86:	8b 45 08             	mov    0x8(%ebp),%eax
  800d89:	8a 00                	mov    (%eax),%al
  800d8b:	84 c0                	test   %al,%al
  800d8d:	75 e8                	jne    800d77 <strnlen+0xf>
		n++;
	return n;
  800d8f:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d92:	c9                   	leave  
  800d93:	c3                   	ret    

00800d94 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d94:	55                   	push   %ebp
  800d95:	89 e5                	mov    %esp,%ebp
  800d97:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d9a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d9d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800da0:	90                   	nop
  800da1:	8b 45 08             	mov    0x8(%ebp),%eax
  800da4:	8d 50 01             	lea    0x1(%eax),%edx
  800da7:	89 55 08             	mov    %edx,0x8(%ebp)
  800daa:	8b 55 0c             	mov    0xc(%ebp),%edx
  800dad:	8d 4a 01             	lea    0x1(%edx),%ecx
  800db0:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800db3:	8a 12                	mov    (%edx),%dl
  800db5:	88 10                	mov    %dl,(%eax)
  800db7:	8a 00                	mov    (%eax),%al
  800db9:	84 c0                	test   %al,%al
  800dbb:	75 e4                	jne    800da1 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800dbd:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800dc0:	c9                   	leave  
  800dc1:	c3                   	ret    

00800dc2 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800dc2:	55                   	push   %ebp
  800dc3:	89 e5                	mov    %esp,%ebp
  800dc5:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800dc8:	8b 45 08             	mov    0x8(%ebp),%eax
  800dcb:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800dce:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800dd5:	eb 1f                	jmp    800df6 <strncpy+0x34>
		*dst++ = *src;
  800dd7:	8b 45 08             	mov    0x8(%ebp),%eax
  800dda:	8d 50 01             	lea    0x1(%eax),%edx
  800ddd:	89 55 08             	mov    %edx,0x8(%ebp)
  800de0:	8b 55 0c             	mov    0xc(%ebp),%edx
  800de3:	8a 12                	mov    (%edx),%dl
  800de5:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800de7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dea:	8a 00                	mov    (%eax),%al
  800dec:	84 c0                	test   %al,%al
  800dee:	74 03                	je     800df3 <strncpy+0x31>
			src++;
  800df0:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800df3:	ff 45 fc             	incl   -0x4(%ebp)
  800df6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800df9:	3b 45 10             	cmp    0x10(%ebp),%eax
  800dfc:	72 d9                	jb     800dd7 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800dfe:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800e01:	c9                   	leave  
  800e02:	c3                   	ret    

00800e03 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800e03:	55                   	push   %ebp
  800e04:	89 e5                	mov    %esp,%ebp
  800e06:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800e09:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800e0f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e13:	74 30                	je     800e45 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800e15:	eb 16                	jmp    800e2d <strlcpy+0x2a>
			*dst++ = *src++;
  800e17:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1a:	8d 50 01             	lea    0x1(%eax),%edx
  800e1d:	89 55 08             	mov    %edx,0x8(%ebp)
  800e20:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e23:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e26:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e29:	8a 12                	mov    (%edx),%dl
  800e2b:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e2d:	ff 4d 10             	decl   0x10(%ebp)
  800e30:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e34:	74 09                	je     800e3f <strlcpy+0x3c>
  800e36:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e39:	8a 00                	mov    (%eax),%al
  800e3b:	84 c0                	test   %al,%al
  800e3d:	75 d8                	jne    800e17 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e42:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e45:	8b 55 08             	mov    0x8(%ebp),%edx
  800e48:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e4b:	29 c2                	sub    %eax,%edx
  800e4d:	89 d0                	mov    %edx,%eax
}
  800e4f:	c9                   	leave  
  800e50:	c3                   	ret    

00800e51 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e51:	55                   	push   %ebp
  800e52:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e54:	eb 06                	jmp    800e5c <strcmp+0xb>
		p++, q++;
  800e56:	ff 45 08             	incl   0x8(%ebp)
  800e59:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800e5c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5f:	8a 00                	mov    (%eax),%al
  800e61:	84 c0                	test   %al,%al
  800e63:	74 0e                	je     800e73 <strcmp+0x22>
  800e65:	8b 45 08             	mov    0x8(%ebp),%eax
  800e68:	8a 10                	mov    (%eax),%dl
  800e6a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e6d:	8a 00                	mov    (%eax),%al
  800e6f:	38 c2                	cmp    %al,%dl
  800e71:	74 e3                	je     800e56 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800e73:	8b 45 08             	mov    0x8(%ebp),%eax
  800e76:	8a 00                	mov    (%eax),%al
  800e78:	0f b6 d0             	movzbl %al,%edx
  800e7b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e7e:	8a 00                	mov    (%eax),%al
  800e80:	0f b6 c0             	movzbl %al,%eax
  800e83:	29 c2                	sub    %eax,%edx
  800e85:	89 d0                	mov    %edx,%eax
}
  800e87:	5d                   	pop    %ebp
  800e88:	c3                   	ret    

00800e89 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e89:	55                   	push   %ebp
  800e8a:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e8c:	eb 09                	jmp    800e97 <strncmp+0xe>
		n--, p++, q++;
  800e8e:	ff 4d 10             	decl   0x10(%ebp)
  800e91:	ff 45 08             	incl   0x8(%ebp)
  800e94:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e97:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e9b:	74 17                	je     800eb4 <strncmp+0x2b>
  800e9d:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea0:	8a 00                	mov    (%eax),%al
  800ea2:	84 c0                	test   %al,%al
  800ea4:	74 0e                	je     800eb4 <strncmp+0x2b>
  800ea6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea9:	8a 10                	mov    (%eax),%dl
  800eab:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eae:	8a 00                	mov    (%eax),%al
  800eb0:	38 c2                	cmp    %al,%dl
  800eb2:	74 da                	je     800e8e <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800eb4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800eb8:	75 07                	jne    800ec1 <strncmp+0x38>
		return 0;
  800eba:	b8 00 00 00 00       	mov    $0x0,%eax
  800ebf:	eb 14                	jmp    800ed5 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800ec1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec4:	8a 00                	mov    (%eax),%al
  800ec6:	0f b6 d0             	movzbl %al,%edx
  800ec9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ecc:	8a 00                	mov    (%eax),%al
  800ece:	0f b6 c0             	movzbl %al,%eax
  800ed1:	29 c2                	sub    %eax,%edx
  800ed3:	89 d0                	mov    %edx,%eax
}
  800ed5:	5d                   	pop    %ebp
  800ed6:	c3                   	ret    

00800ed7 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800ed7:	55                   	push   %ebp
  800ed8:	89 e5                	mov    %esp,%ebp
  800eda:	83 ec 04             	sub    $0x4,%esp
  800edd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ee0:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ee3:	eb 12                	jmp    800ef7 <strchr+0x20>
		if (*s == c)
  800ee5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee8:	8a 00                	mov    (%eax),%al
  800eea:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800eed:	75 05                	jne    800ef4 <strchr+0x1d>
			return (char *) s;
  800eef:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef2:	eb 11                	jmp    800f05 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800ef4:	ff 45 08             	incl   0x8(%ebp)
  800ef7:	8b 45 08             	mov    0x8(%ebp),%eax
  800efa:	8a 00                	mov    (%eax),%al
  800efc:	84 c0                	test   %al,%al
  800efe:	75 e5                	jne    800ee5 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800f00:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f05:	c9                   	leave  
  800f06:	c3                   	ret    

00800f07 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800f07:	55                   	push   %ebp
  800f08:	89 e5                	mov    %esp,%ebp
  800f0a:	83 ec 04             	sub    $0x4,%esp
  800f0d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f10:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f13:	eb 0d                	jmp    800f22 <strfind+0x1b>
		if (*s == c)
  800f15:	8b 45 08             	mov    0x8(%ebp),%eax
  800f18:	8a 00                	mov    (%eax),%al
  800f1a:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f1d:	74 0e                	je     800f2d <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f1f:	ff 45 08             	incl   0x8(%ebp)
  800f22:	8b 45 08             	mov    0x8(%ebp),%eax
  800f25:	8a 00                	mov    (%eax),%al
  800f27:	84 c0                	test   %al,%al
  800f29:	75 ea                	jne    800f15 <strfind+0xe>
  800f2b:	eb 01                	jmp    800f2e <strfind+0x27>
		if (*s == c)
			break;
  800f2d:	90                   	nop
	return (char *) s;
  800f2e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f31:	c9                   	leave  
  800f32:	c3                   	ret    

00800f33 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f33:	55                   	push   %ebp
  800f34:	89 e5                	mov    %esp,%ebp
  800f36:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f39:	8b 45 08             	mov    0x8(%ebp),%eax
  800f3c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f3f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f43:	76 63                	jbe    800fa8 <memset+0x75>
		uint64 data_block = c;
  800f45:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f48:	99                   	cltd   
  800f49:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f4c:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f4f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f52:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f55:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800f59:	c1 e0 08             	shl    $0x8,%eax
  800f5c:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f5f:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800f62:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f65:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f68:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800f6c:	c1 e0 10             	shl    $0x10,%eax
  800f6f:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f72:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800f75:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f78:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f7b:	89 c2                	mov    %eax,%edx
  800f7d:	b8 00 00 00 00       	mov    $0x0,%eax
  800f82:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f85:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f88:	eb 18                	jmp    800fa2 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f8a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f8d:	8d 41 08             	lea    0x8(%ecx),%eax
  800f90:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f93:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f96:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f99:	89 01                	mov    %eax,(%ecx)
  800f9b:	89 51 04             	mov    %edx,0x4(%ecx)
  800f9e:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800fa2:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fa6:	77 e2                	ja     800f8a <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800fa8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fac:	74 23                	je     800fd1 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800fae:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fb1:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800fb4:	eb 0e                	jmp    800fc4 <memset+0x91>
			*p8++ = (uint8)c;
  800fb6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fb9:	8d 50 01             	lea    0x1(%eax),%edx
  800fbc:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800fbf:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fc2:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800fc4:	8b 45 10             	mov    0x10(%ebp),%eax
  800fc7:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fca:	89 55 10             	mov    %edx,0x10(%ebp)
  800fcd:	85 c0                	test   %eax,%eax
  800fcf:	75 e5                	jne    800fb6 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800fd1:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fd4:	c9                   	leave  
  800fd5:	c3                   	ret    

00800fd6 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800fd6:	55                   	push   %ebp
  800fd7:	89 e5                	mov    %esp,%ebp
  800fd9:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800fdc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fdf:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800fe2:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800fe8:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fec:	76 24                	jbe    801012 <memcpy+0x3c>
		while(n >= 8){
  800fee:	eb 1c                	jmp    80100c <memcpy+0x36>
			*d64 = *s64;
  800ff0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ff3:	8b 50 04             	mov    0x4(%eax),%edx
  800ff6:	8b 00                	mov    (%eax),%eax
  800ff8:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800ffb:	89 01                	mov    %eax,(%ecx)
  800ffd:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801000:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801004:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801008:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80100c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801010:	77 de                	ja     800ff0 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801012:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801016:	74 31                	je     801049 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801018:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80101b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80101e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801021:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801024:	eb 16                	jmp    80103c <memcpy+0x66>
			*d8++ = *s8++;
  801026:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801029:	8d 50 01             	lea    0x1(%eax),%edx
  80102c:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80102f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801032:	8d 4a 01             	lea    0x1(%edx),%ecx
  801035:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801038:	8a 12                	mov    (%edx),%dl
  80103a:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80103c:	8b 45 10             	mov    0x10(%ebp),%eax
  80103f:	8d 50 ff             	lea    -0x1(%eax),%edx
  801042:	89 55 10             	mov    %edx,0x10(%ebp)
  801045:	85 c0                	test   %eax,%eax
  801047:	75 dd                	jne    801026 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801049:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80104c:	c9                   	leave  
  80104d:	c3                   	ret    

0080104e <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80104e:	55                   	push   %ebp
  80104f:	89 e5                	mov    %esp,%ebp
  801051:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801054:	8b 45 0c             	mov    0xc(%ebp),%eax
  801057:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80105a:	8b 45 08             	mov    0x8(%ebp),%eax
  80105d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801060:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801063:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801066:	73 50                	jae    8010b8 <memmove+0x6a>
  801068:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80106b:	8b 45 10             	mov    0x10(%ebp),%eax
  80106e:	01 d0                	add    %edx,%eax
  801070:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801073:	76 43                	jbe    8010b8 <memmove+0x6a>
		s += n;
  801075:	8b 45 10             	mov    0x10(%ebp),%eax
  801078:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80107b:	8b 45 10             	mov    0x10(%ebp),%eax
  80107e:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801081:	eb 10                	jmp    801093 <memmove+0x45>
			*--d = *--s;
  801083:	ff 4d f8             	decl   -0x8(%ebp)
  801086:	ff 4d fc             	decl   -0x4(%ebp)
  801089:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80108c:	8a 10                	mov    (%eax),%dl
  80108e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801091:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801093:	8b 45 10             	mov    0x10(%ebp),%eax
  801096:	8d 50 ff             	lea    -0x1(%eax),%edx
  801099:	89 55 10             	mov    %edx,0x10(%ebp)
  80109c:	85 c0                	test   %eax,%eax
  80109e:	75 e3                	jne    801083 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8010a0:	eb 23                	jmp    8010c5 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8010a2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010a5:	8d 50 01             	lea    0x1(%eax),%edx
  8010a8:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010ab:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010ae:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010b1:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8010b4:	8a 12                	mov    (%edx),%dl
  8010b6:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8010b8:	8b 45 10             	mov    0x10(%ebp),%eax
  8010bb:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010be:	89 55 10             	mov    %edx,0x10(%ebp)
  8010c1:	85 c0                	test   %eax,%eax
  8010c3:	75 dd                	jne    8010a2 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8010c5:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010c8:	c9                   	leave  
  8010c9:	c3                   	ret    

008010ca <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8010ca:	55                   	push   %ebp
  8010cb:	89 e5                	mov    %esp,%ebp
  8010cd:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8010d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8010d3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8010d6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010d9:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8010dc:	eb 2a                	jmp    801108 <memcmp+0x3e>
		if (*s1 != *s2)
  8010de:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010e1:	8a 10                	mov    (%eax),%dl
  8010e3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010e6:	8a 00                	mov    (%eax),%al
  8010e8:	38 c2                	cmp    %al,%dl
  8010ea:	74 16                	je     801102 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8010ec:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010ef:	8a 00                	mov    (%eax),%al
  8010f1:	0f b6 d0             	movzbl %al,%edx
  8010f4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010f7:	8a 00                	mov    (%eax),%al
  8010f9:	0f b6 c0             	movzbl %al,%eax
  8010fc:	29 c2                	sub    %eax,%edx
  8010fe:	89 d0                	mov    %edx,%eax
  801100:	eb 18                	jmp    80111a <memcmp+0x50>
		s1++, s2++;
  801102:	ff 45 fc             	incl   -0x4(%ebp)
  801105:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801108:	8b 45 10             	mov    0x10(%ebp),%eax
  80110b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80110e:	89 55 10             	mov    %edx,0x10(%ebp)
  801111:	85 c0                	test   %eax,%eax
  801113:	75 c9                	jne    8010de <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801115:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80111a:	c9                   	leave  
  80111b:	c3                   	ret    

0080111c <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80111c:	55                   	push   %ebp
  80111d:	89 e5                	mov    %esp,%ebp
  80111f:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801122:	8b 55 08             	mov    0x8(%ebp),%edx
  801125:	8b 45 10             	mov    0x10(%ebp),%eax
  801128:	01 d0                	add    %edx,%eax
  80112a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80112d:	eb 15                	jmp    801144 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80112f:	8b 45 08             	mov    0x8(%ebp),%eax
  801132:	8a 00                	mov    (%eax),%al
  801134:	0f b6 d0             	movzbl %al,%edx
  801137:	8b 45 0c             	mov    0xc(%ebp),%eax
  80113a:	0f b6 c0             	movzbl %al,%eax
  80113d:	39 c2                	cmp    %eax,%edx
  80113f:	74 0d                	je     80114e <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801141:	ff 45 08             	incl   0x8(%ebp)
  801144:	8b 45 08             	mov    0x8(%ebp),%eax
  801147:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80114a:	72 e3                	jb     80112f <memfind+0x13>
  80114c:	eb 01                	jmp    80114f <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80114e:	90                   	nop
	return (void *) s;
  80114f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801152:	c9                   	leave  
  801153:	c3                   	ret    

00801154 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801154:	55                   	push   %ebp
  801155:	89 e5                	mov    %esp,%ebp
  801157:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80115a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801161:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801168:	eb 03                	jmp    80116d <strtol+0x19>
		s++;
  80116a:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80116d:	8b 45 08             	mov    0x8(%ebp),%eax
  801170:	8a 00                	mov    (%eax),%al
  801172:	3c 20                	cmp    $0x20,%al
  801174:	74 f4                	je     80116a <strtol+0x16>
  801176:	8b 45 08             	mov    0x8(%ebp),%eax
  801179:	8a 00                	mov    (%eax),%al
  80117b:	3c 09                	cmp    $0x9,%al
  80117d:	74 eb                	je     80116a <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80117f:	8b 45 08             	mov    0x8(%ebp),%eax
  801182:	8a 00                	mov    (%eax),%al
  801184:	3c 2b                	cmp    $0x2b,%al
  801186:	75 05                	jne    80118d <strtol+0x39>
		s++;
  801188:	ff 45 08             	incl   0x8(%ebp)
  80118b:	eb 13                	jmp    8011a0 <strtol+0x4c>
	else if (*s == '-')
  80118d:	8b 45 08             	mov    0x8(%ebp),%eax
  801190:	8a 00                	mov    (%eax),%al
  801192:	3c 2d                	cmp    $0x2d,%al
  801194:	75 0a                	jne    8011a0 <strtol+0x4c>
		s++, neg = 1;
  801196:	ff 45 08             	incl   0x8(%ebp)
  801199:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8011a0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011a4:	74 06                	je     8011ac <strtol+0x58>
  8011a6:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8011aa:	75 20                	jne    8011cc <strtol+0x78>
  8011ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8011af:	8a 00                	mov    (%eax),%al
  8011b1:	3c 30                	cmp    $0x30,%al
  8011b3:	75 17                	jne    8011cc <strtol+0x78>
  8011b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b8:	40                   	inc    %eax
  8011b9:	8a 00                	mov    (%eax),%al
  8011bb:	3c 78                	cmp    $0x78,%al
  8011bd:	75 0d                	jne    8011cc <strtol+0x78>
		s += 2, base = 16;
  8011bf:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8011c3:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8011ca:	eb 28                	jmp    8011f4 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8011cc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011d0:	75 15                	jne    8011e7 <strtol+0x93>
  8011d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d5:	8a 00                	mov    (%eax),%al
  8011d7:	3c 30                	cmp    $0x30,%al
  8011d9:	75 0c                	jne    8011e7 <strtol+0x93>
		s++, base = 8;
  8011db:	ff 45 08             	incl   0x8(%ebp)
  8011de:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8011e5:	eb 0d                	jmp    8011f4 <strtol+0xa0>
	else if (base == 0)
  8011e7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011eb:	75 07                	jne    8011f4 <strtol+0xa0>
		base = 10;
  8011ed:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8011f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f7:	8a 00                	mov    (%eax),%al
  8011f9:	3c 2f                	cmp    $0x2f,%al
  8011fb:	7e 19                	jle    801216 <strtol+0xc2>
  8011fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801200:	8a 00                	mov    (%eax),%al
  801202:	3c 39                	cmp    $0x39,%al
  801204:	7f 10                	jg     801216 <strtol+0xc2>
			dig = *s - '0';
  801206:	8b 45 08             	mov    0x8(%ebp),%eax
  801209:	8a 00                	mov    (%eax),%al
  80120b:	0f be c0             	movsbl %al,%eax
  80120e:	83 e8 30             	sub    $0x30,%eax
  801211:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801214:	eb 42                	jmp    801258 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801216:	8b 45 08             	mov    0x8(%ebp),%eax
  801219:	8a 00                	mov    (%eax),%al
  80121b:	3c 60                	cmp    $0x60,%al
  80121d:	7e 19                	jle    801238 <strtol+0xe4>
  80121f:	8b 45 08             	mov    0x8(%ebp),%eax
  801222:	8a 00                	mov    (%eax),%al
  801224:	3c 7a                	cmp    $0x7a,%al
  801226:	7f 10                	jg     801238 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801228:	8b 45 08             	mov    0x8(%ebp),%eax
  80122b:	8a 00                	mov    (%eax),%al
  80122d:	0f be c0             	movsbl %al,%eax
  801230:	83 e8 57             	sub    $0x57,%eax
  801233:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801236:	eb 20                	jmp    801258 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801238:	8b 45 08             	mov    0x8(%ebp),%eax
  80123b:	8a 00                	mov    (%eax),%al
  80123d:	3c 40                	cmp    $0x40,%al
  80123f:	7e 39                	jle    80127a <strtol+0x126>
  801241:	8b 45 08             	mov    0x8(%ebp),%eax
  801244:	8a 00                	mov    (%eax),%al
  801246:	3c 5a                	cmp    $0x5a,%al
  801248:	7f 30                	jg     80127a <strtol+0x126>
			dig = *s - 'A' + 10;
  80124a:	8b 45 08             	mov    0x8(%ebp),%eax
  80124d:	8a 00                	mov    (%eax),%al
  80124f:	0f be c0             	movsbl %al,%eax
  801252:	83 e8 37             	sub    $0x37,%eax
  801255:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801258:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80125b:	3b 45 10             	cmp    0x10(%ebp),%eax
  80125e:	7d 19                	jge    801279 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801260:	ff 45 08             	incl   0x8(%ebp)
  801263:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801266:	0f af 45 10          	imul   0x10(%ebp),%eax
  80126a:	89 c2                	mov    %eax,%edx
  80126c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80126f:	01 d0                	add    %edx,%eax
  801271:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801274:	e9 7b ff ff ff       	jmp    8011f4 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801279:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80127a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80127e:	74 08                	je     801288 <strtol+0x134>
		*endptr = (char *) s;
  801280:	8b 45 0c             	mov    0xc(%ebp),%eax
  801283:	8b 55 08             	mov    0x8(%ebp),%edx
  801286:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801288:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80128c:	74 07                	je     801295 <strtol+0x141>
  80128e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801291:	f7 d8                	neg    %eax
  801293:	eb 03                	jmp    801298 <strtol+0x144>
  801295:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801298:	c9                   	leave  
  801299:	c3                   	ret    

0080129a <ltostr>:

void
ltostr(long value, char *str)
{
  80129a:	55                   	push   %ebp
  80129b:	89 e5                	mov    %esp,%ebp
  80129d:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8012a0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8012a7:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8012ae:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012b2:	79 13                	jns    8012c7 <ltostr+0x2d>
	{
		neg = 1;
  8012b4:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8012bb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012be:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8012c1:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8012c4:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8012c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ca:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8012cf:	99                   	cltd   
  8012d0:	f7 f9                	idiv   %ecx
  8012d2:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8012d5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012d8:	8d 50 01             	lea    0x1(%eax),%edx
  8012db:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8012de:	89 c2                	mov    %eax,%edx
  8012e0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e3:	01 d0                	add    %edx,%eax
  8012e5:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8012e8:	83 c2 30             	add    $0x30,%edx
  8012eb:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8012ed:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8012f0:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8012f5:	f7 e9                	imul   %ecx
  8012f7:	c1 fa 02             	sar    $0x2,%edx
  8012fa:	89 c8                	mov    %ecx,%eax
  8012fc:	c1 f8 1f             	sar    $0x1f,%eax
  8012ff:	29 c2                	sub    %eax,%edx
  801301:	89 d0                	mov    %edx,%eax
  801303:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801306:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80130a:	75 bb                	jne    8012c7 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80130c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801313:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801316:	48                   	dec    %eax
  801317:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80131a:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80131e:	74 3d                	je     80135d <ltostr+0xc3>
		start = 1 ;
  801320:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801327:	eb 34                	jmp    80135d <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801329:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80132c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80132f:	01 d0                	add    %edx,%eax
  801331:	8a 00                	mov    (%eax),%al
  801333:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801336:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801339:	8b 45 0c             	mov    0xc(%ebp),%eax
  80133c:	01 c2                	add    %eax,%edx
  80133e:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801341:	8b 45 0c             	mov    0xc(%ebp),%eax
  801344:	01 c8                	add    %ecx,%eax
  801346:	8a 00                	mov    (%eax),%al
  801348:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80134a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80134d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801350:	01 c2                	add    %eax,%edx
  801352:	8a 45 eb             	mov    -0x15(%ebp),%al
  801355:	88 02                	mov    %al,(%edx)
		start++ ;
  801357:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80135a:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80135d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801360:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801363:	7c c4                	jl     801329 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801365:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801368:	8b 45 0c             	mov    0xc(%ebp),%eax
  80136b:	01 d0                	add    %edx,%eax
  80136d:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801370:	90                   	nop
  801371:	c9                   	leave  
  801372:	c3                   	ret    

00801373 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801373:	55                   	push   %ebp
  801374:	89 e5                	mov    %esp,%ebp
  801376:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801379:	ff 75 08             	pushl  0x8(%ebp)
  80137c:	e8 c4 f9 ff ff       	call   800d45 <strlen>
  801381:	83 c4 04             	add    $0x4,%esp
  801384:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801387:	ff 75 0c             	pushl  0xc(%ebp)
  80138a:	e8 b6 f9 ff ff       	call   800d45 <strlen>
  80138f:	83 c4 04             	add    $0x4,%esp
  801392:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801395:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80139c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013a3:	eb 17                	jmp    8013bc <strcconcat+0x49>
		final[s] = str1[s] ;
  8013a5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013a8:	8b 45 10             	mov    0x10(%ebp),%eax
  8013ab:	01 c2                	add    %eax,%edx
  8013ad:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8013b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b3:	01 c8                	add    %ecx,%eax
  8013b5:	8a 00                	mov    (%eax),%al
  8013b7:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8013b9:	ff 45 fc             	incl   -0x4(%ebp)
  8013bc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013bf:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8013c2:	7c e1                	jl     8013a5 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8013c4:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8013cb:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8013d2:	eb 1f                	jmp    8013f3 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8013d4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013d7:	8d 50 01             	lea    0x1(%eax),%edx
  8013da:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8013dd:	89 c2                	mov    %eax,%edx
  8013df:	8b 45 10             	mov    0x10(%ebp),%eax
  8013e2:	01 c2                	add    %eax,%edx
  8013e4:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8013e7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ea:	01 c8                	add    %ecx,%eax
  8013ec:	8a 00                	mov    (%eax),%al
  8013ee:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8013f0:	ff 45 f8             	incl   -0x8(%ebp)
  8013f3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013f6:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013f9:	7c d9                	jl     8013d4 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8013fb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013fe:	8b 45 10             	mov    0x10(%ebp),%eax
  801401:	01 d0                	add    %edx,%eax
  801403:	c6 00 00             	movb   $0x0,(%eax)
}
  801406:	90                   	nop
  801407:	c9                   	leave  
  801408:	c3                   	ret    

00801409 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801409:	55                   	push   %ebp
  80140a:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80140c:	8b 45 14             	mov    0x14(%ebp),%eax
  80140f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801415:	8b 45 14             	mov    0x14(%ebp),%eax
  801418:	8b 00                	mov    (%eax),%eax
  80141a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801421:	8b 45 10             	mov    0x10(%ebp),%eax
  801424:	01 d0                	add    %edx,%eax
  801426:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80142c:	eb 0c                	jmp    80143a <strsplit+0x31>
			*string++ = 0;
  80142e:	8b 45 08             	mov    0x8(%ebp),%eax
  801431:	8d 50 01             	lea    0x1(%eax),%edx
  801434:	89 55 08             	mov    %edx,0x8(%ebp)
  801437:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80143a:	8b 45 08             	mov    0x8(%ebp),%eax
  80143d:	8a 00                	mov    (%eax),%al
  80143f:	84 c0                	test   %al,%al
  801441:	74 18                	je     80145b <strsplit+0x52>
  801443:	8b 45 08             	mov    0x8(%ebp),%eax
  801446:	8a 00                	mov    (%eax),%al
  801448:	0f be c0             	movsbl %al,%eax
  80144b:	50                   	push   %eax
  80144c:	ff 75 0c             	pushl  0xc(%ebp)
  80144f:	e8 83 fa ff ff       	call   800ed7 <strchr>
  801454:	83 c4 08             	add    $0x8,%esp
  801457:	85 c0                	test   %eax,%eax
  801459:	75 d3                	jne    80142e <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  80145b:	8b 45 08             	mov    0x8(%ebp),%eax
  80145e:	8a 00                	mov    (%eax),%al
  801460:	84 c0                	test   %al,%al
  801462:	74 5a                	je     8014be <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801464:	8b 45 14             	mov    0x14(%ebp),%eax
  801467:	8b 00                	mov    (%eax),%eax
  801469:	83 f8 0f             	cmp    $0xf,%eax
  80146c:	75 07                	jne    801475 <strsplit+0x6c>
		{
			return 0;
  80146e:	b8 00 00 00 00       	mov    $0x0,%eax
  801473:	eb 66                	jmp    8014db <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801475:	8b 45 14             	mov    0x14(%ebp),%eax
  801478:	8b 00                	mov    (%eax),%eax
  80147a:	8d 48 01             	lea    0x1(%eax),%ecx
  80147d:	8b 55 14             	mov    0x14(%ebp),%edx
  801480:	89 0a                	mov    %ecx,(%edx)
  801482:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801489:	8b 45 10             	mov    0x10(%ebp),%eax
  80148c:	01 c2                	add    %eax,%edx
  80148e:	8b 45 08             	mov    0x8(%ebp),%eax
  801491:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801493:	eb 03                	jmp    801498 <strsplit+0x8f>
			string++;
  801495:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801498:	8b 45 08             	mov    0x8(%ebp),%eax
  80149b:	8a 00                	mov    (%eax),%al
  80149d:	84 c0                	test   %al,%al
  80149f:	74 8b                	je     80142c <strsplit+0x23>
  8014a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a4:	8a 00                	mov    (%eax),%al
  8014a6:	0f be c0             	movsbl %al,%eax
  8014a9:	50                   	push   %eax
  8014aa:	ff 75 0c             	pushl  0xc(%ebp)
  8014ad:	e8 25 fa ff ff       	call   800ed7 <strchr>
  8014b2:	83 c4 08             	add    $0x8,%esp
  8014b5:	85 c0                	test   %eax,%eax
  8014b7:	74 dc                	je     801495 <strsplit+0x8c>
			string++;
	}
  8014b9:	e9 6e ff ff ff       	jmp    80142c <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8014be:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8014bf:	8b 45 14             	mov    0x14(%ebp),%eax
  8014c2:	8b 00                	mov    (%eax),%eax
  8014c4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014cb:	8b 45 10             	mov    0x10(%ebp),%eax
  8014ce:	01 d0                	add    %edx,%eax
  8014d0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8014d6:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8014db:	c9                   	leave  
  8014dc:	c3                   	ret    

008014dd <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8014dd:	55                   	push   %ebp
  8014de:	89 e5                	mov    %esp,%ebp
  8014e0:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8014e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e6:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8014e9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014f0:	eb 4a                	jmp    80153c <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8014f2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f8:	01 c2                	add    %eax,%edx
  8014fa:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014fd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801500:	01 c8                	add    %ecx,%eax
  801502:	8a 00                	mov    (%eax),%al
  801504:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801506:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801509:	8b 45 0c             	mov    0xc(%ebp),%eax
  80150c:	01 d0                	add    %edx,%eax
  80150e:	8a 00                	mov    (%eax),%al
  801510:	3c 40                	cmp    $0x40,%al
  801512:	7e 25                	jle    801539 <str2lower+0x5c>
  801514:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801517:	8b 45 0c             	mov    0xc(%ebp),%eax
  80151a:	01 d0                	add    %edx,%eax
  80151c:	8a 00                	mov    (%eax),%al
  80151e:	3c 5a                	cmp    $0x5a,%al
  801520:	7f 17                	jg     801539 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801522:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801525:	8b 45 08             	mov    0x8(%ebp),%eax
  801528:	01 d0                	add    %edx,%eax
  80152a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80152d:	8b 55 08             	mov    0x8(%ebp),%edx
  801530:	01 ca                	add    %ecx,%edx
  801532:	8a 12                	mov    (%edx),%dl
  801534:	83 c2 20             	add    $0x20,%edx
  801537:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801539:	ff 45 fc             	incl   -0x4(%ebp)
  80153c:	ff 75 0c             	pushl  0xc(%ebp)
  80153f:	e8 01 f8 ff ff       	call   800d45 <strlen>
  801544:	83 c4 04             	add    $0x4,%esp
  801547:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80154a:	7f a6                	jg     8014f2 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  80154c:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80154f:	c9                   	leave  
  801550:	c3                   	ret    

00801551 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801551:	55                   	push   %ebp
  801552:	89 e5                	mov    %esp,%ebp
  801554:	57                   	push   %edi
  801555:	56                   	push   %esi
  801556:	53                   	push   %ebx
  801557:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80155a:	8b 45 08             	mov    0x8(%ebp),%eax
  80155d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801560:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801563:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801566:	8b 7d 18             	mov    0x18(%ebp),%edi
  801569:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80156c:	cd 30                	int    $0x30
  80156e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801571:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801574:	83 c4 10             	add    $0x10,%esp
  801577:	5b                   	pop    %ebx
  801578:	5e                   	pop    %esi
  801579:	5f                   	pop    %edi
  80157a:	5d                   	pop    %ebp
  80157b:	c3                   	ret    

0080157c <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80157c:	55                   	push   %ebp
  80157d:	89 e5                	mov    %esp,%ebp
  80157f:	83 ec 04             	sub    $0x4,%esp
  801582:	8b 45 10             	mov    0x10(%ebp),%eax
  801585:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801588:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80158b:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80158f:	8b 45 08             	mov    0x8(%ebp),%eax
  801592:	6a 00                	push   $0x0
  801594:	51                   	push   %ecx
  801595:	52                   	push   %edx
  801596:	ff 75 0c             	pushl  0xc(%ebp)
  801599:	50                   	push   %eax
  80159a:	6a 00                	push   $0x0
  80159c:	e8 b0 ff ff ff       	call   801551 <syscall>
  8015a1:	83 c4 18             	add    $0x18,%esp
}
  8015a4:	90                   	nop
  8015a5:	c9                   	leave  
  8015a6:	c3                   	ret    

008015a7 <sys_cgetc>:

int
sys_cgetc(void)
{
  8015a7:	55                   	push   %ebp
  8015a8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8015aa:	6a 00                	push   $0x0
  8015ac:	6a 00                	push   $0x0
  8015ae:	6a 00                	push   $0x0
  8015b0:	6a 00                	push   $0x0
  8015b2:	6a 00                	push   $0x0
  8015b4:	6a 02                	push   $0x2
  8015b6:	e8 96 ff ff ff       	call   801551 <syscall>
  8015bb:	83 c4 18             	add    $0x18,%esp
}
  8015be:	c9                   	leave  
  8015bf:	c3                   	ret    

008015c0 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8015c0:	55                   	push   %ebp
  8015c1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8015c3:	6a 00                	push   $0x0
  8015c5:	6a 00                	push   $0x0
  8015c7:	6a 00                	push   $0x0
  8015c9:	6a 00                	push   $0x0
  8015cb:	6a 00                	push   $0x0
  8015cd:	6a 03                	push   $0x3
  8015cf:	e8 7d ff ff ff       	call   801551 <syscall>
  8015d4:	83 c4 18             	add    $0x18,%esp
}
  8015d7:	90                   	nop
  8015d8:	c9                   	leave  
  8015d9:	c3                   	ret    

008015da <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8015da:	55                   	push   %ebp
  8015db:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8015dd:	6a 00                	push   $0x0
  8015df:	6a 00                	push   $0x0
  8015e1:	6a 00                	push   $0x0
  8015e3:	6a 00                	push   $0x0
  8015e5:	6a 00                	push   $0x0
  8015e7:	6a 04                	push   $0x4
  8015e9:	e8 63 ff ff ff       	call   801551 <syscall>
  8015ee:	83 c4 18             	add    $0x18,%esp
}
  8015f1:	90                   	nop
  8015f2:	c9                   	leave  
  8015f3:	c3                   	ret    

008015f4 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8015f4:	55                   	push   %ebp
  8015f5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8015f7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8015fd:	6a 00                	push   $0x0
  8015ff:	6a 00                	push   $0x0
  801601:	6a 00                	push   $0x0
  801603:	52                   	push   %edx
  801604:	50                   	push   %eax
  801605:	6a 08                	push   $0x8
  801607:	e8 45 ff ff ff       	call   801551 <syscall>
  80160c:	83 c4 18             	add    $0x18,%esp
}
  80160f:	c9                   	leave  
  801610:	c3                   	ret    

00801611 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801611:	55                   	push   %ebp
  801612:	89 e5                	mov    %esp,%ebp
  801614:	56                   	push   %esi
  801615:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801616:	8b 75 18             	mov    0x18(%ebp),%esi
  801619:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80161c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80161f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801622:	8b 45 08             	mov    0x8(%ebp),%eax
  801625:	56                   	push   %esi
  801626:	53                   	push   %ebx
  801627:	51                   	push   %ecx
  801628:	52                   	push   %edx
  801629:	50                   	push   %eax
  80162a:	6a 09                	push   $0x9
  80162c:	e8 20 ff ff ff       	call   801551 <syscall>
  801631:	83 c4 18             	add    $0x18,%esp
}
  801634:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801637:	5b                   	pop    %ebx
  801638:	5e                   	pop    %esi
  801639:	5d                   	pop    %ebp
  80163a:	c3                   	ret    

0080163b <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80163b:	55                   	push   %ebp
  80163c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80163e:	6a 00                	push   $0x0
  801640:	6a 00                	push   $0x0
  801642:	6a 00                	push   $0x0
  801644:	6a 00                	push   $0x0
  801646:	ff 75 08             	pushl  0x8(%ebp)
  801649:	6a 0a                	push   $0xa
  80164b:	e8 01 ff ff ff       	call   801551 <syscall>
  801650:	83 c4 18             	add    $0x18,%esp
}
  801653:	c9                   	leave  
  801654:	c3                   	ret    

00801655 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801655:	55                   	push   %ebp
  801656:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801658:	6a 00                	push   $0x0
  80165a:	6a 00                	push   $0x0
  80165c:	6a 00                	push   $0x0
  80165e:	ff 75 0c             	pushl  0xc(%ebp)
  801661:	ff 75 08             	pushl  0x8(%ebp)
  801664:	6a 0b                	push   $0xb
  801666:	e8 e6 fe ff ff       	call   801551 <syscall>
  80166b:	83 c4 18             	add    $0x18,%esp
}
  80166e:	c9                   	leave  
  80166f:	c3                   	ret    

00801670 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801670:	55                   	push   %ebp
  801671:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801673:	6a 00                	push   $0x0
  801675:	6a 00                	push   $0x0
  801677:	6a 00                	push   $0x0
  801679:	6a 00                	push   $0x0
  80167b:	6a 00                	push   $0x0
  80167d:	6a 0c                	push   $0xc
  80167f:	e8 cd fe ff ff       	call   801551 <syscall>
  801684:	83 c4 18             	add    $0x18,%esp
}
  801687:	c9                   	leave  
  801688:	c3                   	ret    

00801689 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801689:	55                   	push   %ebp
  80168a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80168c:	6a 00                	push   $0x0
  80168e:	6a 00                	push   $0x0
  801690:	6a 00                	push   $0x0
  801692:	6a 00                	push   $0x0
  801694:	6a 00                	push   $0x0
  801696:	6a 0d                	push   $0xd
  801698:	e8 b4 fe ff ff       	call   801551 <syscall>
  80169d:	83 c4 18             	add    $0x18,%esp
}
  8016a0:	c9                   	leave  
  8016a1:	c3                   	ret    

008016a2 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8016a2:	55                   	push   %ebp
  8016a3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8016a5:	6a 00                	push   $0x0
  8016a7:	6a 00                	push   $0x0
  8016a9:	6a 00                	push   $0x0
  8016ab:	6a 00                	push   $0x0
  8016ad:	6a 00                	push   $0x0
  8016af:	6a 0e                	push   $0xe
  8016b1:	e8 9b fe ff ff       	call   801551 <syscall>
  8016b6:	83 c4 18             	add    $0x18,%esp
}
  8016b9:	c9                   	leave  
  8016ba:	c3                   	ret    

008016bb <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8016bb:	55                   	push   %ebp
  8016bc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8016be:	6a 00                	push   $0x0
  8016c0:	6a 00                	push   $0x0
  8016c2:	6a 00                	push   $0x0
  8016c4:	6a 00                	push   $0x0
  8016c6:	6a 00                	push   $0x0
  8016c8:	6a 0f                	push   $0xf
  8016ca:	e8 82 fe ff ff       	call   801551 <syscall>
  8016cf:	83 c4 18             	add    $0x18,%esp
}
  8016d2:	c9                   	leave  
  8016d3:	c3                   	ret    

008016d4 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8016d4:	55                   	push   %ebp
  8016d5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8016d7:	6a 00                	push   $0x0
  8016d9:	6a 00                	push   $0x0
  8016db:	6a 00                	push   $0x0
  8016dd:	6a 00                	push   $0x0
  8016df:	ff 75 08             	pushl  0x8(%ebp)
  8016e2:	6a 10                	push   $0x10
  8016e4:	e8 68 fe ff ff       	call   801551 <syscall>
  8016e9:	83 c4 18             	add    $0x18,%esp
}
  8016ec:	c9                   	leave  
  8016ed:	c3                   	ret    

008016ee <sys_scarce_memory>:

void sys_scarce_memory()
{
  8016ee:	55                   	push   %ebp
  8016ef:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8016f1:	6a 00                	push   $0x0
  8016f3:	6a 00                	push   $0x0
  8016f5:	6a 00                	push   $0x0
  8016f7:	6a 00                	push   $0x0
  8016f9:	6a 00                	push   $0x0
  8016fb:	6a 11                	push   $0x11
  8016fd:	e8 4f fe ff ff       	call   801551 <syscall>
  801702:	83 c4 18             	add    $0x18,%esp
}
  801705:	90                   	nop
  801706:	c9                   	leave  
  801707:	c3                   	ret    

00801708 <sys_cputc>:

void
sys_cputc(const char c)
{
  801708:	55                   	push   %ebp
  801709:	89 e5                	mov    %esp,%ebp
  80170b:	83 ec 04             	sub    $0x4,%esp
  80170e:	8b 45 08             	mov    0x8(%ebp),%eax
  801711:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801714:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801718:	6a 00                	push   $0x0
  80171a:	6a 00                	push   $0x0
  80171c:	6a 00                	push   $0x0
  80171e:	6a 00                	push   $0x0
  801720:	50                   	push   %eax
  801721:	6a 01                	push   $0x1
  801723:	e8 29 fe ff ff       	call   801551 <syscall>
  801728:	83 c4 18             	add    $0x18,%esp
}
  80172b:	90                   	nop
  80172c:	c9                   	leave  
  80172d:	c3                   	ret    

0080172e <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80172e:	55                   	push   %ebp
  80172f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801731:	6a 00                	push   $0x0
  801733:	6a 00                	push   $0x0
  801735:	6a 00                	push   $0x0
  801737:	6a 00                	push   $0x0
  801739:	6a 00                	push   $0x0
  80173b:	6a 14                	push   $0x14
  80173d:	e8 0f fe ff ff       	call   801551 <syscall>
  801742:	83 c4 18             	add    $0x18,%esp
}
  801745:	90                   	nop
  801746:	c9                   	leave  
  801747:	c3                   	ret    

00801748 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801748:	55                   	push   %ebp
  801749:	89 e5                	mov    %esp,%ebp
  80174b:	83 ec 04             	sub    $0x4,%esp
  80174e:	8b 45 10             	mov    0x10(%ebp),%eax
  801751:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801754:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801757:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80175b:	8b 45 08             	mov    0x8(%ebp),%eax
  80175e:	6a 00                	push   $0x0
  801760:	51                   	push   %ecx
  801761:	52                   	push   %edx
  801762:	ff 75 0c             	pushl  0xc(%ebp)
  801765:	50                   	push   %eax
  801766:	6a 15                	push   $0x15
  801768:	e8 e4 fd ff ff       	call   801551 <syscall>
  80176d:	83 c4 18             	add    $0x18,%esp
}
  801770:	c9                   	leave  
  801771:	c3                   	ret    

00801772 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801772:	55                   	push   %ebp
  801773:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801775:	8b 55 10             	mov    0x10(%ebp),%edx
  801778:	8b 45 0c             	mov    0xc(%ebp),%eax
  80177b:	6a 00                	push   $0x0
  80177d:	6a 00                	push   $0x0
  80177f:	52                   	push   %edx
  801780:	50                   	push   %eax
  801781:	ff 75 08             	pushl  0x8(%ebp)
  801784:	6a 16                	push   $0x16
  801786:	e8 c6 fd ff ff       	call   801551 <syscall>
  80178b:	83 c4 18             	add    $0x18,%esp
}
  80178e:	c9                   	leave  
  80178f:	c3                   	ret    

00801790 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801790:	55                   	push   %ebp
  801791:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801793:	8b 55 0c             	mov    0xc(%ebp),%edx
  801796:	8b 45 08             	mov    0x8(%ebp),%eax
  801799:	6a 00                	push   $0x0
  80179b:	6a 00                	push   $0x0
  80179d:	6a 00                	push   $0x0
  80179f:	52                   	push   %edx
  8017a0:	50                   	push   %eax
  8017a1:	6a 17                	push   $0x17
  8017a3:	e8 a9 fd ff ff       	call   801551 <syscall>
  8017a8:	83 c4 18             	add    $0x18,%esp
}
  8017ab:	c9                   	leave  
  8017ac:	c3                   	ret    

008017ad <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8017ad:	55                   	push   %ebp
  8017ae:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8017b0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b6:	6a 00                	push   $0x0
  8017b8:	6a 00                	push   $0x0
  8017ba:	6a 00                	push   $0x0
  8017bc:	52                   	push   %edx
  8017bd:	50                   	push   %eax
  8017be:	6a 18                	push   $0x18
  8017c0:	e8 8c fd ff ff       	call   801551 <syscall>
  8017c5:	83 c4 18             	add    $0x18,%esp
}
  8017c8:	c9                   	leave  
  8017c9:	c3                   	ret    

008017ca <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8017ca:	55                   	push   %ebp
  8017cb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8017cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d0:	6a 00                	push   $0x0
  8017d2:	ff 75 14             	pushl  0x14(%ebp)
  8017d5:	ff 75 10             	pushl  0x10(%ebp)
  8017d8:	ff 75 0c             	pushl  0xc(%ebp)
  8017db:	50                   	push   %eax
  8017dc:	6a 19                	push   $0x19
  8017de:	e8 6e fd ff ff       	call   801551 <syscall>
  8017e3:	83 c4 18             	add    $0x18,%esp
}
  8017e6:	c9                   	leave  
  8017e7:	c3                   	ret    

008017e8 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8017e8:	55                   	push   %ebp
  8017e9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8017eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ee:	6a 00                	push   $0x0
  8017f0:	6a 00                	push   $0x0
  8017f2:	6a 00                	push   $0x0
  8017f4:	6a 00                	push   $0x0
  8017f6:	50                   	push   %eax
  8017f7:	6a 1a                	push   $0x1a
  8017f9:	e8 53 fd ff ff       	call   801551 <syscall>
  8017fe:	83 c4 18             	add    $0x18,%esp
}
  801801:	90                   	nop
  801802:	c9                   	leave  
  801803:	c3                   	ret    

00801804 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801804:	55                   	push   %ebp
  801805:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801807:	8b 45 08             	mov    0x8(%ebp),%eax
  80180a:	6a 00                	push   $0x0
  80180c:	6a 00                	push   $0x0
  80180e:	6a 00                	push   $0x0
  801810:	6a 00                	push   $0x0
  801812:	50                   	push   %eax
  801813:	6a 1b                	push   $0x1b
  801815:	e8 37 fd ff ff       	call   801551 <syscall>
  80181a:	83 c4 18             	add    $0x18,%esp
}
  80181d:	c9                   	leave  
  80181e:	c3                   	ret    

0080181f <sys_getenvid>:

int32 sys_getenvid(void)
{
  80181f:	55                   	push   %ebp
  801820:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801822:	6a 00                	push   $0x0
  801824:	6a 00                	push   $0x0
  801826:	6a 00                	push   $0x0
  801828:	6a 00                	push   $0x0
  80182a:	6a 00                	push   $0x0
  80182c:	6a 05                	push   $0x5
  80182e:	e8 1e fd ff ff       	call   801551 <syscall>
  801833:	83 c4 18             	add    $0x18,%esp
}
  801836:	c9                   	leave  
  801837:	c3                   	ret    

00801838 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801838:	55                   	push   %ebp
  801839:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80183b:	6a 00                	push   $0x0
  80183d:	6a 00                	push   $0x0
  80183f:	6a 00                	push   $0x0
  801841:	6a 00                	push   $0x0
  801843:	6a 00                	push   $0x0
  801845:	6a 06                	push   $0x6
  801847:	e8 05 fd ff ff       	call   801551 <syscall>
  80184c:	83 c4 18             	add    $0x18,%esp
}
  80184f:	c9                   	leave  
  801850:	c3                   	ret    

00801851 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801851:	55                   	push   %ebp
  801852:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801854:	6a 00                	push   $0x0
  801856:	6a 00                	push   $0x0
  801858:	6a 00                	push   $0x0
  80185a:	6a 00                	push   $0x0
  80185c:	6a 00                	push   $0x0
  80185e:	6a 07                	push   $0x7
  801860:	e8 ec fc ff ff       	call   801551 <syscall>
  801865:	83 c4 18             	add    $0x18,%esp
}
  801868:	c9                   	leave  
  801869:	c3                   	ret    

0080186a <sys_exit_env>:


void sys_exit_env(void)
{
  80186a:	55                   	push   %ebp
  80186b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80186d:	6a 00                	push   $0x0
  80186f:	6a 00                	push   $0x0
  801871:	6a 00                	push   $0x0
  801873:	6a 00                	push   $0x0
  801875:	6a 00                	push   $0x0
  801877:	6a 1c                	push   $0x1c
  801879:	e8 d3 fc ff ff       	call   801551 <syscall>
  80187e:	83 c4 18             	add    $0x18,%esp
}
  801881:	90                   	nop
  801882:	c9                   	leave  
  801883:	c3                   	ret    

00801884 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801884:	55                   	push   %ebp
  801885:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801887:	6a 00                	push   $0x0
  801889:	6a 00                	push   $0x0
  80188b:	ff 75 10             	pushl  0x10(%ebp)
  80188e:	ff 75 0c             	pushl  0xc(%ebp)
  801891:	ff 75 08             	pushl  0x8(%ebp)
  801894:	6a 13                	push   $0x13
  801896:	e8 b6 fc ff ff       	call   801551 <syscall>
  80189b:	83 c4 18             	add    $0x18,%esp
	return ;
  80189e:	90                   	nop
}
  80189f:	c9                   	leave  
  8018a0:	c3                   	ret    

008018a1 <sys_rcr2>:
uint32 sys_rcr2()
{
  8018a1:	55                   	push   %ebp
  8018a2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8018a4:	6a 00                	push   $0x0
  8018a6:	6a 00                	push   $0x0
  8018a8:	6a 00                	push   $0x0
  8018aa:	6a 00                	push   $0x0
  8018ac:	6a 00                	push   $0x0
  8018ae:	6a 1e                	push   $0x1e
  8018b0:	e8 9c fc ff ff       	call   801551 <syscall>
  8018b5:	83 c4 18             	add    $0x18,%esp
}
  8018b8:	c9                   	leave  
  8018b9:	c3                   	ret    

008018ba <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8018ba:	55                   	push   %ebp
  8018bb:	89 e5                	mov    %esp,%ebp
  8018bd:	83 ec 04             	sub    $0x4,%esp
  8018c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8018c3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8018c6:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8018ca:	6a 00                	push   $0x0
  8018cc:	6a 00                	push   $0x0
  8018ce:	6a 00                	push   $0x0
  8018d0:	6a 00                	push   $0x0
  8018d2:	50                   	push   %eax
  8018d3:	6a 1f                	push   $0x1f
  8018d5:	e8 77 fc ff ff       	call   801551 <syscall>
  8018da:	83 c4 18             	add    $0x18,%esp
	return ;
  8018dd:	90                   	nop
}
  8018de:	c9                   	leave  
  8018df:	c3                   	ret    

008018e0 <rsttst>:
void rsttst()
{
  8018e0:	55                   	push   %ebp
  8018e1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8018e3:	6a 00                	push   $0x0
  8018e5:	6a 00                	push   $0x0
  8018e7:	6a 00                	push   $0x0
  8018e9:	6a 00                	push   $0x0
  8018eb:	6a 00                	push   $0x0
  8018ed:	6a 21                	push   $0x21
  8018ef:	e8 5d fc ff ff       	call   801551 <syscall>
  8018f4:	83 c4 18             	add    $0x18,%esp
	return ;
  8018f7:	90                   	nop
}
  8018f8:	c9                   	leave  
  8018f9:	c3                   	ret    

008018fa <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8018fa:	55                   	push   %ebp
  8018fb:	89 e5                	mov    %esp,%ebp
  8018fd:	83 ec 04             	sub    $0x4,%esp
  801900:	8b 45 14             	mov    0x14(%ebp),%eax
  801903:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801906:	8b 55 18             	mov    0x18(%ebp),%edx
  801909:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80190d:	52                   	push   %edx
  80190e:	50                   	push   %eax
  80190f:	ff 75 10             	pushl  0x10(%ebp)
  801912:	ff 75 0c             	pushl  0xc(%ebp)
  801915:	ff 75 08             	pushl  0x8(%ebp)
  801918:	6a 20                	push   $0x20
  80191a:	e8 32 fc ff ff       	call   801551 <syscall>
  80191f:	83 c4 18             	add    $0x18,%esp
	return ;
  801922:	90                   	nop
}
  801923:	c9                   	leave  
  801924:	c3                   	ret    

00801925 <chktst>:
void chktst(uint32 n)
{
  801925:	55                   	push   %ebp
  801926:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801928:	6a 00                	push   $0x0
  80192a:	6a 00                	push   $0x0
  80192c:	6a 00                	push   $0x0
  80192e:	6a 00                	push   $0x0
  801930:	ff 75 08             	pushl  0x8(%ebp)
  801933:	6a 22                	push   $0x22
  801935:	e8 17 fc ff ff       	call   801551 <syscall>
  80193a:	83 c4 18             	add    $0x18,%esp
	return ;
  80193d:	90                   	nop
}
  80193e:	c9                   	leave  
  80193f:	c3                   	ret    

00801940 <inctst>:

void inctst()
{
  801940:	55                   	push   %ebp
  801941:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801943:	6a 00                	push   $0x0
  801945:	6a 00                	push   $0x0
  801947:	6a 00                	push   $0x0
  801949:	6a 00                	push   $0x0
  80194b:	6a 00                	push   $0x0
  80194d:	6a 23                	push   $0x23
  80194f:	e8 fd fb ff ff       	call   801551 <syscall>
  801954:	83 c4 18             	add    $0x18,%esp
	return ;
  801957:	90                   	nop
}
  801958:	c9                   	leave  
  801959:	c3                   	ret    

0080195a <gettst>:
uint32 gettst()
{
  80195a:	55                   	push   %ebp
  80195b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80195d:	6a 00                	push   $0x0
  80195f:	6a 00                	push   $0x0
  801961:	6a 00                	push   $0x0
  801963:	6a 00                	push   $0x0
  801965:	6a 00                	push   $0x0
  801967:	6a 24                	push   $0x24
  801969:	e8 e3 fb ff ff       	call   801551 <syscall>
  80196e:	83 c4 18             	add    $0x18,%esp
}
  801971:	c9                   	leave  
  801972:	c3                   	ret    

00801973 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801973:	55                   	push   %ebp
  801974:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801976:	6a 00                	push   $0x0
  801978:	6a 00                	push   $0x0
  80197a:	6a 00                	push   $0x0
  80197c:	6a 00                	push   $0x0
  80197e:	6a 00                	push   $0x0
  801980:	6a 25                	push   $0x25
  801982:	e8 ca fb ff ff       	call   801551 <syscall>
  801987:	83 c4 18             	add    $0x18,%esp
  80198a:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  80198f:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801994:	c9                   	leave  
  801995:	c3                   	ret    

00801996 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801996:	55                   	push   %ebp
  801997:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801999:	8b 45 08             	mov    0x8(%ebp),%eax
  80199c:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8019a1:	6a 00                	push   $0x0
  8019a3:	6a 00                	push   $0x0
  8019a5:	6a 00                	push   $0x0
  8019a7:	6a 00                	push   $0x0
  8019a9:	ff 75 08             	pushl  0x8(%ebp)
  8019ac:	6a 26                	push   $0x26
  8019ae:	e8 9e fb ff ff       	call   801551 <syscall>
  8019b3:	83 c4 18             	add    $0x18,%esp
	return ;
  8019b6:	90                   	nop
}
  8019b7:	c9                   	leave  
  8019b8:	c3                   	ret    

008019b9 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8019b9:	55                   	push   %ebp
  8019ba:	89 e5                	mov    %esp,%ebp
  8019bc:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8019bd:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8019c0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8019c3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8019c9:	6a 00                	push   $0x0
  8019cb:	53                   	push   %ebx
  8019cc:	51                   	push   %ecx
  8019cd:	52                   	push   %edx
  8019ce:	50                   	push   %eax
  8019cf:	6a 27                	push   $0x27
  8019d1:	e8 7b fb ff ff       	call   801551 <syscall>
  8019d6:	83 c4 18             	add    $0x18,%esp
}
  8019d9:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8019dc:	c9                   	leave  
  8019dd:	c3                   	ret    

008019de <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8019de:	55                   	push   %ebp
  8019df:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8019e1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8019e7:	6a 00                	push   $0x0
  8019e9:	6a 00                	push   $0x0
  8019eb:	6a 00                	push   $0x0
  8019ed:	52                   	push   %edx
  8019ee:	50                   	push   %eax
  8019ef:	6a 28                	push   $0x28
  8019f1:	e8 5b fb ff ff       	call   801551 <syscall>
  8019f6:	83 c4 18             	add    $0x18,%esp
}
  8019f9:	c9                   	leave  
  8019fa:	c3                   	ret    

008019fb <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8019fb:	55                   	push   %ebp
  8019fc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8019fe:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801a01:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a04:	8b 45 08             	mov    0x8(%ebp),%eax
  801a07:	6a 00                	push   $0x0
  801a09:	51                   	push   %ecx
  801a0a:	ff 75 10             	pushl  0x10(%ebp)
  801a0d:	52                   	push   %edx
  801a0e:	50                   	push   %eax
  801a0f:	6a 29                	push   $0x29
  801a11:	e8 3b fb ff ff       	call   801551 <syscall>
  801a16:	83 c4 18             	add    $0x18,%esp
}
  801a19:	c9                   	leave  
  801a1a:	c3                   	ret    

00801a1b <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801a1b:	55                   	push   %ebp
  801a1c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801a1e:	6a 00                	push   $0x0
  801a20:	6a 00                	push   $0x0
  801a22:	ff 75 10             	pushl  0x10(%ebp)
  801a25:	ff 75 0c             	pushl  0xc(%ebp)
  801a28:	ff 75 08             	pushl  0x8(%ebp)
  801a2b:	6a 12                	push   $0x12
  801a2d:	e8 1f fb ff ff       	call   801551 <syscall>
  801a32:	83 c4 18             	add    $0x18,%esp
	return ;
  801a35:	90                   	nop
}
  801a36:	c9                   	leave  
  801a37:	c3                   	ret    

00801a38 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801a38:	55                   	push   %ebp
  801a39:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801a3b:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a3e:	8b 45 08             	mov    0x8(%ebp),%eax
  801a41:	6a 00                	push   $0x0
  801a43:	6a 00                	push   $0x0
  801a45:	6a 00                	push   $0x0
  801a47:	52                   	push   %edx
  801a48:	50                   	push   %eax
  801a49:	6a 2a                	push   $0x2a
  801a4b:	e8 01 fb ff ff       	call   801551 <syscall>
  801a50:	83 c4 18             	add    $0x18,%esp
	return;
  801a53:	90                   	nop
}
  801a54:	c9                   	leave  
  801a55:	c3                   	ret    

00801a56 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801a56:	55                   	push   %ebp
  801a57:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801a59:	6a 00                	push   $0x0
  801a5b:	6a 00                	push   $0x0
  801a5d:	6a 00                	push   $0x0
  801a5f:	6a 00                	push   $0x0
  801a61:	6a 00                	push   $0x0
  801a63:	6a 2b                	push   $0x2b
  801a65:	e8 e7 fa ff ff       	call   801551 <syscall>
  801a6a:	83 c4 18             	add    $0x18,%esp
}
  801a6d:	c9                   	leave  
  801a6e:	c3                   	ret    

00801a6f <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801a6f:	55                   	push   %ebp
  801a70:	89 e5                	mov    %esp,%ebp
  801a72:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801a75:	83 ec 04             	sub    $0x4,%esp
  801a78:	68 08 29 80 00       	push   $0x802908
  801a7d:	68 0a 01 00 00       	push   $0x10a
  801a82:	68 18 29 80 00       	push   $0x802918
  801a87:	e8 12 e9 ff ff       	call   80039e <_panic>

00801a8c <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801a8c:	55                   	push   %ebp
  801a8d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801a8f:	6a 00                	push   $0x0
  801a91:	6a 00                	push   $0x0
  801a93:	6a 00                	push   $0x0
  801a95:	ff 75 0c             	pushl  0xc(%ebp)
  801a98:	ff 75 08             	pushl  0x8(%ebp)
  801a9b:	6a 33                	push   $0x33
  801a9d:	e8 af fa ff ff       	call   801551 <syscall>
  801aa2:	83 c4 18             	add    $0x18,%esp
	return;
  801aa5:	90                   	nop
}
  801aa6:	c9                   	leave  
  801aa7:	c3                   	ret    

00801aa8 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801aa8:	55                   	push   %ebp
  801aa9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801aab:	6a 00                	push   $0x0
  801aad:	6a 00                	push   $0x0
  801aaf:	6a 00                	push   $0x0
  801ab1:	ff 75 0c             	pushl  0xc(%ebp)
  801ab4:	ff 75 08             	pushl  0x8(%ebp)
  801ab7:	6a 34                	push   $0x34
  801ab9:	e8 93 fa ff ff       	call   801551 <syscall>
  801abe:	83 c4 18             	add    $0x18,%esp
	return ;
  801ac1:	90                   	nop
}
  801ac2:	c9                   	leave  
  801ac3:	c3                   	ret    

00801ac4 <ipc_create_data_message>:
#include<inc/error.h>

/********************/
/*User IPC Functions*/
/********************/
int ipc_create_data_message(uint8 *data, uint16 length, struct Message *msg) {
  801ac4:	55                   	push   %ebp
  801ac5:	89 e5                	mov    %esp,%ebp
  801ac7:	83 ec 14             	sub    $0x14,%esp
  801aca:	8b 45 0c             	mov    0xc(%ebp),%eax
  801acd:	66 89 45 ec          	mov    %ax,-0x14(%ebp)
	//TODO: [PROJECT'26.IM#4] IPC#1 - [1] ipc_create_data_message
	//Your code is here
	//Comment the following line
	//panic("ipc_create_data_message() is not implemented yet...!!");
	//Note: msg is a return param (passed by reference)
	if(msg== NULL)return E_MB_OPER_FAILED;
  801ad1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801ad5:	75 07                	jne    801ade <ipc_create_data_message+0x1a>
  801ad7:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801adc:	eb 68                	jmp    801b46 <ipc_create_data_message+0x82>
	if(length > MSG_MAX_SIZE) return E_MB_INV_MSG;
  801ade:	66 81 7d ec 80 00    	cmpw   $0x80,-0x14(%ebp)
  801ae4:	76 07                	jbe    801aed <ipc_create_data_message+0x29>
  801ae6:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  801aeb:	eb 59                	jmp    801b46 <ipc_create_data_message+0x82>
	if(length>0 && data==NULL) return E_MB_INV_MSG;
  801aed:	66 83 7d ec 00       	cmpw   $0x0,-0x14(%ebp)
  801af2:	74 0d                	je     801b01 <ipc_create_data_message+0x3d>
  801af4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801af8:	75 07                	jne    801b01 <ipc_create_data_message+0x3d>
  801afa:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  801aff:	eb 45                	jmp    801b46 <ipc_create_data_message+0x82>
	msg->type =MSG_DATA;
  801b01:	8b 45 10             	mov    0x10(%ebp),%eax
  801b04:	c6 40 08 01          	movb   $0x1,0x8(%eax)
	msg->length = length;
  801b08:	8b 55 10             	mov    0x10(%ebp),%edx
  801b0b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b0e:	66 89 82 89 00 00 00 	mov    %ax,0x89(%edx)
	for(int i =0; i<length;i++)msg->data[i]=data[i];
  801b15:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801b1c:	eb 1a                	jmp    801b38 <ipc_create_data_message+0x74>
  801b1e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b21:	8b 45 08             	mov    0x8(%ebp),%eax
  801b24:	01 d0                	add    %edx,%eax
  801b26:	8a 00                	mov    (%eax),%al
  801b28:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b2b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b2e:	01 ca                	add    %ecx,%edx
  801b30:	83 c2 09             	add    $0x9,%edx
  801b33:	88 02                	mov    %al,(%edx)
  801b35:	ff 45 fc             	incl   -0x4(%ebp)
  801b38:	0f b7 45 ec          	movzwl -0x14(%ebp),%eax
  801b3c:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801b3f:	7f dd                	jg     801b1e <ipc_create_data_message+0x5a>
	return 0;
  801b41:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801b46:	c9                   	leave  
  801b47:	c3                   	ret    

00801b48 <ipc_send>:


int ipc_send(uint32 destMailboxHandle, struct Message *msg) {
  801b48:	55                   	push   %ebp
  801b49:	89 e5                	mov    %esp,%ebp
  801b4b:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [4] ipc_send
	//Your code is here
	//Comment the following line
	//panic("ipc_send() is not implemented yet...!!");
	if(msg==NULL)return E_MB_OPER_FAILED;
  801b4e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801b52:	75 07                	jne    801b5b <ipc_send+0x13>
  801b54:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801b59:	eb 6b                	jmp    801bc6 <ipc_send+0x7e>
	if(msg->type==MSG_DATA && msg->length>MSG_MAX_SIZE) return E_MB_OPER_FAILED;
  801b5b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b5e:	8a 40 08             	mov    0x8(%eax),%al
  801b61:	3c 01                	cmp    $0x1,%al
  801b63:	75 17                	jne    801b7c <ipc_send+0x34>
  801b65:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b68:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801b6f:	66 3d 80 00          	cmp    $0x80,%ax
  801b73:	76 07                	jbe    801b7c <ipc_send+0x34>
  801b75:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801b7a:	eb 4a                	jmp    801bc6 <ipc_send+0x7e>
	if(msg->senderID!=myEnv->env_id) return E_MB_OPER_FAILED;
  801b7c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b7f:	8b 10                	mov    (%eax),%edx
  801b81:	a1 20 30 80 00       	mov    0x803020,%eax
  801b86:	8b 00                	mov    (%eax),%eax
  801b88:	39 c2                	cmp    %eax,%edx
  801b8a:	74 07                	je     801b93 <ipc_send+0x4b>
  801b8c:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801b91:	eb 33                	jmp    801bc6 <ipc_send+0x7e>
	int Elro;
	Elro=sys_ipc_send(destMailboxHandle,msg);
  801b93:	83 ec 08             	sub    $0x8,%esp
  801b96:	ff 75 0c             	pushl  0xc(%ebp)
  801b99:	ff 75 08             	pushl  0x8(%ebp)
  801b9c:	e8 f6 02 00 00       	call   801e97 <sys_ipc_send>
  801ba1:	83 c4 10             	add    $0x10,%esp
  801ba4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(Elro<0) panic("ipcSend failed");
  801ba7:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801bab:	79 14                	jns    801bc1 <ipc_send+0x79>
  801bad:	83 ec 04             	sub    $0x4,%esp
  801bb0:	68 28 29 80 00       	push   $0x802928
  801bb5:	6a 29                	push   $0x29
  801bb7:	68 37 29 80 00       	push   $0x802937
  801bbc:	e8 dd e7 ff ff       	call   80039e <_panic>
	return 0;
  801bc1:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801bc6:	c9                   	leave  
  801bc7:	c3                   	ret    

00801bc8 <ipc_receive>:


int ipc_receive(uint32 srcMailboxHandle, struct Message *msg) {
  801bc8:	55                   	push   %ebp
  801bc9:	89 e5                	mov    %esp,%ebp
  801bcb:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [6] ipc_receive
	//Your code is here
	//Comment the following line
	//panic("ipc_receive() is not implemented yet...!!");
	if(msg == NULL)return E_MB_OPER_FAILED;
  801bce:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801bd2:	75 07                	jne    801bdb <ipc_receive+0x13>
  801bd4:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801bd9:	eb 6d                	jmp    801c48 <ipc_receive+0x80>
	if(msg->length>MSG_MAX_SIZE) return E_MB_OPER_FAILED;
  801bdb:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bde:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801be5:	66 3d 80 00          	cmp    $0x80,%ax
  801be9:	76 07                	jbe    801bf2 <ipc_receive+0x2a>
  801beb:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801bf0:	eb 56                	jmp    801c48 <ipc_receive+0x80>
	if((msg->receiverID!= myEnv->env_id)&&(msg->receiverID!=UINT_MAX)) return E_MB_OPER_FAILED;
  801bf2:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bf5:	8b 50 04             	mov    0x4(%eax),%edx
  801bf8:	a1 20 30 80 00       	mov    0x803020,%eax
  801bfd:	8b 00                	mov    (%eax),%eax
  801bff:	39 c2                	cmp    %eax,%edx
  801c01:	74 12                	je     801c15 <ipc_receive+0x4d>
  801c03:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c06:	8b 40 04             	mov    0x4(%eax),%eax
  801c09:	83 f8 ff             	cmp    $0xffffffff,%eax
  801c0c:	74 07                	je     801c15 <ipc_receive+0x4d>
  801c0e:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801c13:	eb 33                	jmp    801c48 <ipc_receive+0x80>
	int Elroo;
	Elroo=sys_ipc_receive(srcMailboxHandle,msg);
  801c15:	83 ec 08             	sub    $0x8,%esp
  801c18:	ff 75 0c             	pushl  0xc(%ebp)
  801c1b:	ff 75 08             	pushl  0x8(%ebp)
  801c1e:	e8 96 02 00 00       	call   801eb9 <sys_ipc_receive>
  801c23:	83 c4 10             	add    $0x10,%esp
  801c26:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(Elroo < 0) panic("ipcReceive failed");
  801c29:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801c2d:	79 14                	jns    801c43 <ipc_receive+0x7b>
  801c2f:	83 ec 04             	sub    $0x4,%esp
  801c32:	68 41 29 80 00       	push   $0x802941
  801c37:	6a 38                	push   $0x38
  801c39:	68 37 29 80 00       	push   $0x802937
  801c3e:	e8 5b e7 ff ff       	call   80039e <_panic>
	return 0;
  801c43:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801c48:	c9                   	leave  
  801c49:	c3                   	ret    

00801c4a <ipc_broadcast>:

int ipc_broadcast(uint32 destMailboxHandle, struct Message *msg) {
  801c4a:	55                   	push   %ebp
  801c4b:	89 e5                	mov    %esp,%ebp
  801c4d:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#5] IPC#2 - [6] ipc_broadcast
	//Your code is here
	//Comment the following line
	//panic("ipc_broadcast() is not implemented yet...!!");
    if(msg==NULL || (msg->type==MSG_DATA && msg->length>MSG_MAX_SIZE)) return E_MB_OPER_FAILED;
  801c50:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801c54:	74 1a                	je     801c70 <ipc_broadcast+0x26>
  801c56:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c59:	8a 40 08             	mov    0x8(%eax),%al
  801c5c:	3c 01                	cmp    $0x1,%al
  801c5e:	75 17                	jne    801c77 <ipc_broadcast+0x2d>
  801c60:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c63:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801c6a:	66 3d 80 00          	cmp    $0x80,%ax
  801c6e:	76 07                	jbe    801c77 <ipc_broadcast+0x2d>
  801c70:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801c75:	eb 53                	jmp    801cca <ipc_broadcast+0x80>
    if(msg->senderID!=myEnv->env_id || msg->receiverID!=UINT_MAX) return E_MB_OPER_FAILED;
  801c77:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c7a:	8b 10                	mov    (%eax),%edx
  801c7c:	a1 20 30 80 00       	mov    0x803020,%eax
  801c81:	8b 00                	mov    (%eax),%eax
  801c83:	39 c2                	cmp    %eax,%edx
  801c85:	75 0b                	jne    801c92 <ipc_broadcast+0x48>
  801c87:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c8a:	8b 40 04             	mov    0x4(%eax),%eax
  801c8d:	83 f8 ff             	cmp    $0xffffffff,%eax
  801c90:	74 07                	je     801c99 <ipc_broadcast+0x4f>
  801c92:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801c97:	eb 31                	jmp    801cca <ipc_broadcast+0x80>
    int x=sys_ipc_broadcast(destMailboxHandle,msg);
  801c99:	83 ec 08             	sub    $0x8,%esp
  801c9c:	ff 75 0c             	pushl  0xc(%ebp)
  801c9f:	ff 75 08             	pushl  0x8(%ebp)
  801ca2:	e8 34 02 00 00       	call   801edb <sys_ipc_broadcast>
  801ca7:	83 c4 10             	add    $0x10,%esp
  801caa:	89 45 f4             	mov    %eax,-0xc(%ebp)
    if(x<0) panic("error in broadcast");
  801cad:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801cb1:	79 14                	jns    801cc7 <ipc_broadcast+0x7d>
  801cb3:	83 ec 04             	sub    $0x4,%esp
  801cb6:	68 53 29 80 00       	push   $0x802953
  801cbb:	6a 44                	push   $0x44
  801cbd:	68 37 29 80 00       	push   $0x802937
  801cc2:	e8 d7 e6 ff ff       	call   80039e <_panic>
    return x;
  801cc7:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801cca:	c9                   	leave  
  801ccb:	c3                   	ret    

00801ccc <ipc_create_mailbox>:
/******************************************************************************/
//TODO: [PROJECT'26.IM#5] IPC#2 - [0] GIVEN FUNCTIONS
int ipc_create_mailbox(char *mailboxName)
{
  801ccc:	55                   	push   %ebp
  801ccd:	89 e5                	mov    %esp,%ebp
  801ccf:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  801cd2:	a1 20 30 80 00       	mov    0x803020,%eax
  801cd7:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  801cdd:	83 f8 20             	cmp    $0x20,%eax
  801ce0:	75 21                	jne    801d03 <ipc_create_mailbox+0x37>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't create more\n", myEnv->env_id);
  801ce2:	a1 20 30 80 00       	mov    0x803020,%eax
  801ce7:	8b 00                	mov    (%eax),%eax
  801ce9:	83 ec 04             	sub    $0x4,%esp
  801cec:	50                   	push   %eax
  801ced:	68 68 29 80 00       	push   $0x802968
  801cf2:	6a 7c                	push   $0x7c
  801cf4:	e8 a0 e9 ff ff       	call   800699 <cprintf_colored>
  801cf9:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801cfc:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d01:	eb 21                	jmp    801d24 <ipc_create_mailbox+0x58>
	}
	//2. Call sys_ipc_create_mailbox()
	int ret = sys_ipc_create_mailbox(mailboxName);
  801d03:	83 ec 0c             	sub    $0xc,%esp
  801d06:	ff 75 08             	pushl  0x8(%ebp)
  801d09:	e8 48 01 00 00       	call   801e56 <sys_ipc_create_mailbox>
  801d0e:	83 c4 10             	add    $0x10,%esp
  801d11:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//3. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  801d14:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801d18:	79 07                	jns    801d21 <ipc_create_mailbox+0x55>
  801d1a:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d1f:	eb 03                	jmp    801d24 <ipc_create_mailbox+0x58>
	return ret;
  801d21:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801d24:	c9                   	leave  
  801d25:	c3                   	ret    

00801d26 <ipc_delete_mailbox>:
int ipc_delete_mailbox(uint32 mailboxHandle)
{
  801d26:	55                   	push   %ebp
  801d27:	89 e5                	mov    %esp,%ebp
  801d29:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_delete_mailbox()
	int ret = sys_ipc_delete_mailbox(mailboxHandle);
  801d2c:	83 ec 0c             	sub    $0xc,%esp
  801d2f:	ff 75 08             	pushl  0x8(%ebp)
  801d32:	e8 40 01 00 00       	call   801e77 <sys_ipc_delete_mailbox>
  801d37:	83 c4 10             	add    $0x10,%esp
  801d3a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  801d3d:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801d41:	79 07                	jns    801d4a <ipc_delete_mailbox+0x24>
  801d43:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d48:	eb 05                	jmp    801d4f <ipc_delete_mailbox+0x29>
	return 0;
  801d4a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801d4f:	c9                   	leave  
  801d50:	c3                   	ret    

00801d51 <ipc_connect>:
int ipc_connect(uint32 ownerID, char *mailboxName, uint8 connectType)
{
  801d51:	55                   	push   %ebp
  801d52:	89 e5                	mov    %esp,%ebp
  801d54:	83 ec 28             	sub    $0x28,%esp
  801d57:	8b 45 10             	mov    0x10(%ebp),%eax
  801d5a:	88 45 e4             	mov    %al,-0x1c(%ebp)
	//panic("not implemented yet!");
	//1. If type = MB_OWNER, print error message and return E_MB_OPER_FAILED
	if (connectType == MB_OWNER)
  801d5d:	80 7d e4 01          	cmpb   $0x1,-0x1c(%ebp)
  801d61:	75 21                	jne    801d84 <ipc_connect+0x33>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] is already the owner of %x mailbox! can't connect to it\n", myEnv->env_id, mailboxName);
  801d63:	a1 20 30 80 00       	mov    0x803020,%eax
  801d68:	8b 00                	mov    (%eax),%eax
  801d6a:	ff 75 0c             	pushl  0xc(%ebp)
  801d6d:	50                   	push   %eax
  801d6e:	68 9c 29 80 00       	push   $0x80299c
  801d73:	6a 7c                	push   $0x7c
  801d75:	e8 1f e9 ff ff       	call   800699 <cprintf_colored>
  801d7a:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801d7d:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d82:	eb 5a                	jmp    801dde <ipc_connect+0x8d>
	}
	//2. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  801d84:	a1 20 30 80 00       	mov    0x803020,%eax
  801d89:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  801d8f:	83 f8 20             	cmp    $0x20,%eax
  801d92:	75 21                	jne    801db5 <ipc_connect+0x64>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't connect more\n", myEnv->env_id);
  801d94:	a1 20 30 80 00       	mov    0x803020,%eax
  801d99:	8b 00                	mov    (%eax),%eax
  801d9b:	83 ec 04             	sub    $0x4,%esp
  801d9e:	50                   	push   %eax
  801d9f:	68 dc 29 80 00       	push   $0x8029dc
  801da4:	6a 7c                	push   $0x7c
  801da6:	e8 ee e8 ff ff       	call   800699 <cprintf_colored>
  801dab:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801dae:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801db3:	eb 29                	jmp    801dde <ipc_connect+0x8d>
	}
	//3. Call sys_ipc_connect()
	int ret = sys_ipc_connect(ownerID, mailboxName, connectType);
  801db5:	0f b6 45 e4          	movzbl -0x1c(%ebp),%eax
  801db9:	83 ec 04             	sub    $0x4,%esp
  801dbc:	50                   	push   %eax
  801dbd:	ff 75 0c             	pushl  0xc(%ebp)
  801dc0:	ff 75 08             	pushl  0x8(%ebp)
  801dc3:	e8 43 00 00 00       	call   801e0b <sys_ipc_connect>
  801dc8:	83 c4 10             	add    $0x10,%esp
  801dcb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//4. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  801dce:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801dd2:	79 07                	jns    801ddb <ipc_connect+0x8a>
  801dd4:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801dd9:	eb 03                	jmp    801dde <ipc_connect+0x8d>
		return ret;
  801ddb:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801dde:	c9                   	leave  
  801ddf:	c3                   	ret    

00801de0 <ipc_disconnect>:

int ipc_disconnect(uint32 mailboxHandle)
{
  801de0:	55                   	push   %ebp
  801de1:	89 e5                	mov    %esp,%ebp
  801de3:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_disconnect()
	int ret = sys_ipc_disconnect(mailboxHandle);
  801de6:	83 ec 0c             	sub    $0xc,%esp
  801de9:	ff 75 08             	pushl  0x8(%ebp)
  801dec:	e8 45 00 00 00       	call   801e36 <sys_ipc_disconnect>
  801df1:	83 c4 10             	add    $0x10,%esp
  801df4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  801df7:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801dfb:	79 07                	jns    801e04 <ipc_disconnect+0x24>
  801dfd:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801e02:	eb 05                	jmp    801e09 <ipc_disconnect+0x29>
	return 0;
  801e04:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801e09:	c9                   	leave  
  801e0a:	c3                   	ret    

00801e0b <sys_ipc_connect>:

/***********************/
/*User IPC System Calls*/
/***********************/
int sys_ipc_connect(uint32 ownerID, char *mailboxName, uint8 type)
{
  801e0b:	55                   	push   %ebp
  801e0c:	89 e5                	mov    %esp,%ebp
  801e0e:	83 ec 18             	sub    $0x18,%esp
  801e11:	8b 45 10             	mov    0x10(%ebp),%eax
  801e14:	88 45 f4             	mov    %al,-0xc(%ebp)
	return syscall(SYS_ipc_connect, ownerID, (uint32)mailboxName, (uint32)type, 0, 0);
  801e17:	0f b6 55 f4          	movzbl -0xc(%ebp),%edx
  801e1b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e1e:	83 ec 08             	sub    $0x8,%esp
  801e21:	6a 00                	push   $0x0
  801e23:	6a 00                	push   $0x0
  801e25:	52                   	push   %edx
  801e26:	50                   	push   %eax
  801e27:	ff 75 08             	pushl  0x8(%ebp)
  801e2a:	6a 2c                	push   $0x2c
  801e2c:	e8 20 f7 ff ff       	call   801551 <syscall>
  801e31:	83 c4 20             	add    $0x20,%esp
}
  801e34:	c9                   	leave  
  801e35:	c3                   	ret    

00801e36 <sys_ipc_disconnect>:
int sys_ipc_disconnect(uint32 mailboxHandle)
{
  801e36:	55                   	push   %ebp
  801e37:	89 e5                	mov    %esp,%ebp
  801e39:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_disconnect, mailboxHandle, 0, 0, 0, 0);
  801e3c:	83 ec 08             	sub    $0x8,%esp
  801e3f:	6a 00                	push   $0x0
  801e41:	6a 00                	push   $0x0
  801e43:	6a 00                	push   $0x0
  801e45:	6a 00                	push   $0x0
  801e47:	ff 75 08             	pushl  0x8(%ebp)
  801e4a:	6a 2d                	push   $0x2d
  801e4c:	e8 00 f7 ff ff       	call   801551 <syscall>
  801e51:	83 c4 20             	add    $0x20,%esp
}
  801e54:	c9                   	leave  
  801e55:	c3                   	ret    

00801e56 <sys_ipc_create_mailbox>:
int sys_ipc_create_mailbox(char *mailboxName)
{
  801e56:	55                   	push   %ebp
  801e57:	89 e5                	mov    %esp,%ebp
  801e59:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_create_mailbox, (uint32)mailboxName, 0, 0, 0, 0);
  801e5c:	8b 45 08             	mov    0x8(%ebp),%eax
  801e5f:	83 ec 08             	sub    $0x8,%esp
  801e62:	6a 00                	push   $0x0
  801e64:	6a 00                	push   $0x0
  801e66:	6a 00                	push   $0x0
  801e68:	6a 00                	push   $0x0
  801e6a:	50                   	push   %eax
  801e6b:	6a 2e                	push   $0x2e
  801e6d:	e8 df f6 ff ff       	call   801551 <syscall>
  801e72:	83 c4 20             	add    $0x20,%esp
}
  801e75:	c9                   	leave  
  801e76:	c3                   	ret    

00801e77 <sys_ipc_delete_mailbox>:
int sys_ipc_delete_mailbox(uint32 mailboxHandle)
{
  801e77:	55                   	push   %ebp
  801e78:	89 e5                	mov    %esp,%ebp
  801e7a:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_delete_mailbox, mailboxHandle, 0, 0, 0, 0);
  801e7d:	83 ec 08             	sub    $0x8,%esp
  801e80:	6a 00                	push   $0x0
  801e82:	6a 00                	push   $0x0
  801e84:	6a 00                	push   $0x0
  801e86:	6a 00                	push   $0x0
  801e88:	ff 75 08             	pushl  0x8(%ebp)
  801e8b:	6a 2f                	push   $0x2f
  801e8d:	e8 bf f6 ff ff       	call   801551 <syscall>
  801e92:	83 c4 20             	add    $0x20,%esp
}
  801e95:	c9                   	leave  
  801e96:	c3                   	ret    

00801e97 <sys_ipc_send>:
int sys_ipc_send(uint32 destMailboxHandle, struct Message *msg)
{
  801e97:	55                   	push   %ebp
  801e98:	89 e5                	mov    %esp,%ebp
  801e9a:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_send, destMailboxHandle, (uint32)msg, 0, 0, 0);
  801e9d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ea0:	83 ec 08             	sub    $0x8,%esp
  801ea3:	6a 00                	push   $0x0
  801ea5:	6a 00                	push   $0x0
  801ea7:	6a 00                	push   $0x0
  801ea9:	50                   	push   %eax
  801eaa:	ff 75 08             	pushl  0x8(%ebp)
  801ead:	6a 30                	push   $0x30
  801eaf:	e8 9d f6 ff ff       	call   801551 <syscall>
  801eb4:	83 c4 20             	add    $0x20,%esp
}
  801eb7:	c9                   	leave  
  801eb8:	c3                   	ret    

00801eb9 <sys_ipc_receive>:
int sys_ipc_receive(uint32 srcMailboxHandle, struct Message *msg)
{
  801eb9:	55                   	push   %ebp
  801eba:	89 e5                	mov    %esp,%ebp
  801ebc:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_receive, srcMailboxHandle, (uint32)msg, 0, 0, 0);
  801ebf:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ec2:	83 ec 08             	sub    $0x8,%esp
  801ec5:	6a 00                	push   $0x0
  801ec7:	6a 00                	push   $0x0
  801ec9:	6a 00                	push   $0x0
  801ecb:	50                   	push   %eax
  801ecc:	ff 75 08             	pushl  0x8(%ebp)
  801ecf:	6a 31                	push   $0x31
  801ed1:	e8 7b f6 ff ff       	call   801551 <syscall>
  801ed6:	83 c4 20             	add    $0x20,%esp
}
  801ed9:	c9                   	leave  
  801eda:	c3                   	ret    

00801edb <sys_ipc_broadcast>:
int sys_ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  801edb:	55                   	push   %ebp
  801edc:	89 e5                	mov    %esp,%ebp
  801ede:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_broadcast, destMailboxHandle, (uint32)msg, 0, 0, 0);
  801ee1:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ee4:	83 ec 08             	sub    $0x8,%esp
  801ee7:	6a 00                	push   $0x0
  801ee9:	6a 00                	push   $0x0
  801eeb:	6a 00                	push   $0x0
  801eed:	50                   	push   %eax
  801eee:	ff 75 08             	pushl  0x8(%ebp)
  801ef1:	6a 32                	push   $0x32
  801ef3:	e8 59 f6 ff ff       	call   801551 <syscall>
  801ef8:	83 c4 20             	add    $0x20,%esp
}
  801efb:	c9                   	leave  
  801efc:	c3                   	ret    
  801efd:	66 90                	xchg   %ax,%ax
  801eff:	90                   	nop

00801f00 <__udivdi3>:
  801f00:	55                   	push   %ebp
  801f01:	57                   	push   %edi
  801f02:	56                   	push   %esi
  801f03:	53                   	push   %ebx
  801f04:	83 ec 1c             	sub    $0x1c,%esp
  801f07:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801f0b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801f0f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801f13:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801f17:	89 ca                	mov    %ecx,%edx
  801f19:	89 f8                	mov    %edi,%eax
  801f1b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801f1f:	85 f6                	test   %esi,%esi
  801f21:	75 2d                	jne    801f50 <__udivdi3+0x50>
  801f23:	39 cf                	cmp    %ecx,%edi
  801f25:	77 65                	ja     801f8c <__udivdi3+0x8c>
  801f27:	89 fd                	mov    %edi,%ebp
  801f29:	85 ff                	test   %edi,%edi
  801f2b:	75 0b                	jne    801f38 <__udivdi3+0x38>
  801f2d:	b8 01 00 00 00       	mov    $0x1,%eax
  801f32:	31 d2                	xor    %edx,%edx
  801f34:	f7 f7                	div    %edi
  801f36:	89 c5                	mov    %eax,%ebp
  801f38:	31 d2                	xor    %edx,%edx
  801f3a:	89 c8                	mov    %ecx,%eax
  801f3c:	f7 f5                	div    %ebp
  801f3e:	89 c1                	mov    %eax,%ecx
  801f40:	89 d8                	mov    %ebx,%eax
  801f42:	f7 f5                	div    %ebp
  801f44:	89 cf                	mov    %ecx,%edi
  801f46:	89 fa                	mov    %edi,%edx
  801f48:	83 c4 1c             	add    $0x1c,%esp
  801f4b:	5b                   	pop    %ebx
  801f4c:	5e                   	pop    %esi
  801f4d:	5f                   	pop    %edi
  801f4e:	5d                   	pop    %ebp
  801f4f:	c3                   	ret    
  801f50:	39 ce                	cmp    %ecx,%esi
  801f52:	77 28                	ja     801f7c <__udivdi3+0x7c>
  801f54:	0f bd fe             	bsr    %esi,%edi
  801f57:	83 f7 1f             	xor    $0x1f,%edi
  801f5a:	75 40                	jne    801f9c <__udivdi3+0x9c>
  801f5c:	39 ce                	cmp    %ecx,%esi
  801f5e:	72 0a                	jb     801f6a <__udivdi3+0x6a>
  801f60:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801f64:	0f 87 9e 00 00 00    	ja     802008 <__udivdi3+0x108>
  801f6a:	b8 01 00 00 00       	mov    $0x1,%eax
  801f6f:	89 fa                	mov    %edi,%edx
  801f71:	83 c4 1c             	add    $0x1c,%esp
  801f74:	5b                   	pop    %ebx
  801f75:	5e                   	pop    %esi
  801f76:	5f                   	pop    %edi
  801f77:	5d                   	pop    %ebp
  801f78:	c3                   	ret    
  801f79:	8d 76 00             	lea    0x0(%esi),%esi
  801f7c:	31 ff                	xor    %edi,%edi
  801f7e:	31 c0                	xor    %eax,%eax
  801f80:	89 fa                	mov    %edi,%edx
  801f82:	83 c4 1c             	add    $0x1c,%esp
  801f85:	5b                   	pop    %ebx
  801f86:	5e                   	pop    %esi
  801f87:	5f                   	pop    %edi
  801f88:	5d                   	pop    %ebp
  801f89:	c3                   	ret    
  801f8a:	66 90                	xchg   %ax,%ax
  801f8c:	89 d8                	mov    %ebx,%eax
  801f8e:	f7 f7                	div    %edi
  801f90:	31 ff                	xor    %edi,%edi
  801f92:	89 fa                	mov    %edi,%edx
  801f94:	83 c4 1c             	add    $0x1c,%esp
  801f97:	5b                   	pop    %ebx
  801f98:	5e                   	pop    %esi
  801f99:	5f                   	pop    %edi
  801f9a:	5d                   	pop    %ebp
  801f9b:	c3                   	ret    
  801f9c:	bd 20 00 00 00       	mov    $0x20,%ebp
  801fa1:	89 eb                	mov    %ebp,%ebx
  801fa3:	29 fb                	sub    %edi,%ebx
  801fa5:	89 f9                	mov    %edi,%ecx
  801fa7:	d3 e6                	shl    %cl,%esi
  801fa9:	89 c5                	mov    %eax,%ebp
  801fab:	88 d9                	mov    %bl,%cl
  801fad:	d3 ed                	shr    %cl,%ebp
  801faf:	89 e9                	mov    %ebp,%ecx
  801fb1:	09 f1                	or     %esi,%ecx
  801fb3:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801fb7:	89 f9                	mov    %edi,%ecx
  801fb9:	d3 e0                	shl    %cl,%eax
  801fbb:	89 c5                	mov    %eax,%ebp
  801fbd:	89 d6                	mov    %edx,%esi
  801fbf:	88 d9                	mov    %bl,%cl
  801fc1:	d3 ee                	shr    %cl,%esi
  801fc3:	89 f9                	mov    %edi,%ecx
  801fc5:	d3 e2                	shl    %cl,%edx
  801fc7:	8b 44 24 08          	mov    0x8(%esp),%eax
  801fcb:	88 d9                	mov    %bl,%cl
  801fcd:	d3 e8                	shr    %cl,%eax
  801fcf:	09 c2                	or     %eax,%edx
  801fd1:	89 d0                	mov    %edx,%eax
  801fd3:	89 f2                	mov    %esi,%edx
  801fd5:	f7 74 24 0c          	divl   0xc(%esp)
  801fd9:	89 d6                	mov    %edx,%esi
  801fdb:	89 c3                	mov    %eax,%ebx
  801fdd:	f7 e5                	mul    %ebp
  801fdf:	39 d6                	cmp    %edx,%esi
  801fe1:	72 19                	jb     801ffc <__udivdi3+0xfc>
  801fe3:	74 0b                	je     801ff0 <__udivdi3+0xf0>
  801fe5:	89 d8                	mov    %ebx,%eax
  801fe7:	31 ff                	xor    %edi,%edi
  801fe9:	e9 58 ff ff ff       	jmp    801f46 <__udivdi3+0x46>
  801fee:	66 90                	xchg   %ax,%ax
  801ff0:	8b 54 24 08          	mov    0x8(%esp),%edx
  801ff4:	89 f9                	mov    %edi,%ecx
  801ff6:	d3 e2                	shl    %cl,%edx
  801ff8:	39 c2                	cmp    %eax,%edx
  801ffa:	73 e9                	jae    801fe5 <__udivdi3+0xe5>
  801ffc:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801fff:	31 ff                	xor    %edi,%edi
  802001:	e9 40 ff ff ff       	jmp    801f46 <__udivdi3+0x46>
  802006:	66 90                	xchg   %ax,%ax
  802008:	31 c0                	xor    %eax,%eax
  80200a:	e9 37 ff ff ff       	jmp    801f46 <__udivdi3+0x46>
  80200f:	90                   	nop

00802010 <__umoddi3>:
  802010:	55                   	push   %ebp
  802011:	57                   	push   %edi
  802012:	56                   	push   %esi
  802013:	53                   	push   %ebx
  802014:	83 ec 1c             	sub    $0x1c,%esp
  802017:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80201b:	8b 74 24 34          	mov    0x34(%esp),%esi
  80201f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802023:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802027:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80202b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80202f:	89 f3                	mov    %esi,%ebx
  802031:	89 fa                	mov    %edi,%edx
  802033:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802037:	89 34 24             	mov    %esi,(%esp)
  80203a:	85 c0                	test   %eax,%eax
  80203c:	75 1a                	jne    802058 <__umoddi3+0x48>
  80203e:	39 f7                	cmp    %esi,%edi
  802040:	0f 86 a2 00 00 00    	jbe    8020e8 <__umoddi3+0xd8>
  802046:	89 c8                	mov    %ecx,%eax
  802048:	89 f2                	mov    %esi,%edx
  80204a:	f7 f7                	div    %edi
  80204c:	89 d0                	mov    %edx,%eax
  80204e:	31 d2                	xor    %edx,%edx
  802050:	83 c4 1c             	add    $0x1c,%esp
  802053:	5b                   	pop    %ebx
  802054:	5e                   	pop    %esi
  802055:	5f                   	pop    %edi
  802056:	5d                   	pop    %ebp
  802057:	c3                   	ret    
  802058:	39 f0                	cmp    %esi,%eax
  80205a:	0f 87 ac 00 00 00    	ja     80210c <__umoddi3+0xfc>
  802060:	0f bd e8             	bsr    %eax,%ebp
  802063:	83 f5 1f             	xor    $0x1f,%ebp
  802066:	0f 84 ac 00 00 00    	je     802118 <__umoddi3+0x108>
  80206c:	bf 20 00 00 00       	mov    $0x20,%edi
  802071:	29 ef                	sub    %ebp,%edi
  802073:	89 fe                	mov    %edi,%esi
  802075:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802079:	89 e9                	mov    %ebp,%ecx
  80207b:	d3 e0                	shl    %cl,%eax
  80207d:	89 d7                	mov    %edx,%edi
  80207f:	89 f1                	mov    %esi,%ecx
  802081:	d3 ef                	shr    %cl,%edi
  802083:	09 c7                	or     %eax,%edi
  802085:	89 e9                	mov    %ebp,%ecx
  802087:	d3 e2                	shl    %cl,%edx
  802089:	89 14 24             	mov    %edx,(%esp)
  80208c:	89 d8                	mov    %ebx,%eax
  80208e:	d3 e0                	shl    %cl,%eax
  802090:	89 c2                	mov    %eax,%edx
  802092:	8b 44 24 08          	mov    0x8(%esp),%eax
  802096:	d3 e0                	shl    %cl,%eax
  802098:	89 44 24 04          	mov    %eax,0x4(%esp)
  80209c:	8b 44 24 08          	mov    0x8(%esp),%eax
  8020a0:	89 f1                	mov    %esi,%ecx
  8020a2:	d3 e8                	shr    %cl,%eax
  8020a4:	09 d0                	or     %edx,%eax
  8020a6:	d3 eb                	shr    %cl,%ebx
  8020a8:	89 da                	mov    %ebx,%edx
  8020aa:	f7 f7                	div    %edi
  8020ac:	89 d3                	mov    %edx,%ebx
  8020ae:	f7 24 24             	mull   (%esp)
  8020b1:	89 c6                	mov    %eax,%esi
  8020b3:	89 d1                	mov    %edx,%ecx
  8020b5:	39 d3                	cmp    %edx,%ebx
  8020b7:	0f 82 87 00 00 00    	jb     802144 <__umoddi3+0x134>
  8020bd:	0f 84 91 00 00 00    	je     802154 <__umoddi3+0x144>
  8020c3:	8b 54 24 04          	mov    0x4(%esp),%edx
  8020c7:	29 f2                	sub    %esi,%edx
  8020c9:	19 cb                	sbb    %ecx,%ebx
  8020cb:	89 d8                	mov    %ebx,%eax
  8020cd:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8020d1:	d3 e0                	shl    %cl,%eax
  8020d3:	89 e9                	mov    %ebp,%ecx
  8020d5:	d3 ea                	shr    %cl,%edx
  8020d7:	09 d0                	or     %edx,%eax
  8020d9:	89 e9                	mov    %ebp,%ecx
  8020db:	d3 eb                	shr    %cl,%ebx
  8020dd:	89 da                	mov    %ebx,%edx
  8020df:	83 c4 1c             	add    $0x1c,%esp
  8020e2:	5b                   	pop    %ebx
  8020e3:	5e                   	pop    %esi
  8020e4:	5f                   	pop    %edi
  8020e5:	5d                   	pop    %ebp
  8020e6:	c3                   	ret    
  8020e7:	90                   	nop
  8020e8:	89 fd                	mov    %edi,%ebp
  8020ea:	85 ff                	test   %edi,%edi
  8020ec:	75 0b                	jne    8020f9 <__umoddi3+0xe9>
  8020ee:	b8 01 00 00 00       	mov    $0x1,%eax
  8020f3:	31 d2                	xor    %edx,%edx
  8020f5:	f7 f7                	div    %edi
  8020f7:	89 c5                	mov    %eax,%ebp
  8020f9:	89 f0                	mov    %esi,%eax
  8020fb:	31 d2                	xor    %edx,%edx
  8020fd:	f7 f5                	div    %ebp
  8020ff:	89 c8                	mov    %ecx,%eax
  802101:	f7 f5                	div    %ebp
  802103:	89 d0                	mov    %edx,%eax
  802105:	e9 44 ff ff ff       	jmp    80204e <__umoddi3+0x3e>
  80210a:	66 90                	xchg   %ax,%ax
  80210c:	89 c8                	mov    %ecx,%eax
  80210e:	89 f2                	mov    %esi,%edx
  802110:	83 c4 1c             	add    $0x1c,%esp
  802113:	5b                   	pop    %ebx
  802114:	5e                   	pop    %esi
  802115:	5f                   	pop    %edi
  802116:	5d                   	pop    %ebp
  802117:	c3                   	ret    
  802118:	3b 04 24             	cmp    (%esp),%eax
  80211b:	72 06                	jb     802123 <__umoddi3+0x113>
  80211d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802121:	77 0f                	ja     802132 <__umoddi3+0x122>
  802123:	89 f2                	mov    %esi,%edx
  802125:	29 f9                	sub    %edi,%ecx
  802127:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80212b:	89 14 24             	mov    %edx,(%esp)
  80212e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802132:	8b 44 24 04          	mov    0x4(%esp),%eax
  802136:	8b 14 24             	mov    (%esp),%edx
  802139:	83 c4 1c             	add    $0x1c,%esp
  80213c:	5b                   	pop    %ebx
  80213d:	5e                   	pop    %esi
  80213e:	5f                   	pop    %edi
  80213f:	5d                   	pop    %ebp
  802140:	c3                   	ret    
  802141:	8d 76 00             	lea    0x0(%esi),%esi
  802144:	2b 04 24             	sub    (%esp),%eax
  802147:	19 fa                	sbb    %edi,%edx
  802149:	89 d1                	mov    %edx,%ecx
  80214b:	89 c6                	mov    %eax,%esi
  80214d:	e9 71 ff ff ff       	jmp    8020c3 <__umoddi3+0xb3>
  802152:	66 90                	xchg   %ax,%ax
  802154:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802158:	72 ea                	jb     802144 <__umoddi3+0x134>
  80215a:	89 d9                	mov    %ebx,%ecx
  80215c:	e9 62 ff ff ff       	jmp    8020c3 <__umoddi3+0xb3>
