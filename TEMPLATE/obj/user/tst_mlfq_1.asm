
obj/user/tst_mlfq_1:     file format elf32-i386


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
  800031:	e8 9f 01 00 00       	call   8001d5 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#include <inc/lib.h>

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	83 ec 18             	sub    $0x18,%esp
	// To check that the slave environments completed successfully
	rsttst();
  80003e:	e8 50 19 00 00       	call   801993 <rsttst>

	//Load and run small programs (expected to be finished first at level0)
	int ID;
	for (int i = 0; i < 4; ++i) {
  800043:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80004a:	eb 5f                	jmp    8000ab <_main+0x73>
		ID = sys_create_env("fib_small", (myEnv->page_WS_max_size), (myEnv->page_2nd_WS_size),(myEnv->percentage_of_WS_pages_to_be_removed));
  80004c:	a1 20 30 80 00       	mov    0x803020,%eax
  800051:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  800057:	a1 20 30 80 00       	mov    0x803020,%eax
  80005c:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  800062:	a1 20 30 80 00       	mov    0x803020,%eax
  800067:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  80006d:	51                   	push   %ecx
  80006e:	52                   	push   %edx
  80006f:	50                   	push   %eax
  800070:	68 a0 1e 80 00       	push   $0x801ea0
  800075:	e8 03 18 00 00       	call   80187d <sys_create_env>
  80007a:	83 c4 10             	add    $0x10,%esp
  80007d:	89 45 e8             	mov    %eax,-0x18(%ebp)
		if (ID == E_ENV_CREATION_ERROR)
  800080:	83 7d e8 ee          	cmpl   $0xffffffee,-0x18(%ebp)
  800084:	75 14                	jne    80009a <_main+0x62>
			panic("RUNNING OUT OF ENV!! terminating...");
  800086:	83 ec 04             	sub    $0x4,%esp
  800089:	68 ac 1e 80 00       	push   $0x801eac
  80008e:	6a 0d                	push   $0xd
  800090:	68 d0 1e 80 00       	push   $0x801ed0
  800095:	e8 b7 03 00 00       	call   800451 <_panic>
		sys_run_env(ID);
  80009a:	83 ec 0c             	sub    $0xc,%esp
  80009d:	ff 75 e8             	pushl  -0x18(%ebp)
  8000a0:	e8 f6 17 00 00       	call   80189b <sys_run_env>
  8000a5:	83 c4 10             	add    $0x10,%esp
	// To check that the slave environments completed successfully
	rsttst();

	//Load and run small programs (expected to be finished first at level0)
	int ID;
	for (int i = 0; i < 4; ++i) {
  8000a8:	ff 45 f4             	incl   -0xc(%ebp)
  8000ab:	83 7d f4 03          	cmpl   $0x3,-0xc(%ebp)
  8000af:	7e 9b                	jle    80004c <_main+0x14>
			panic("RUNNING OUT OF ENV!! terminating...");
		sys_run_env(ID);
	}

	//Wait a while to ensure that this env goes to the lowest level
	env_sleep(20000);
  8000b1:	83 ec 0c             	sub    $0xc,%esp
  8000b4:	68 20 4e 00 00       	push   $0x4e20
  8000b9:	e8 b9 1a 00 00       	call   801b77 <env_sleep>
  8000be:	83 c4 10             	add    $0x10,%esp

	//Load and run small programs (in case of FCFS: these programs should be finished after this program finishes its FCFS)
	for (int i = 0; i < 4; ++i) {
  8000c1:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8000c8:	eb 6f                	jmp    800139 <_main+0x101>
		ID = sys_create_env("fib_small", (myEnv->page_WS_max_size), (myEnv->page_2nd_WS_size),(myEnv->percentage_of_WS_pages_to_be_removed));
  8000ca:	a1 20 30 80 00       	mov    0x803020,%eax
  8000cf:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  8000d5:	a1 20 30 80 00       	mov    0x803020,%eax
  8000da:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  8000e0:	a1 20 30 80 00       	mov    0x803020,%eax
  8000e5:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  8000eb:	51                   	push   %ecx
  8000ec:	52                   	push   %edx
  8000ed:	50                   	push   %eax
  8000ee:	68 a0 1e 80 00       	push   $0x801ea0
  8000f3:	e8 85 17 00 00       	call   80187d <sys_create_env>
  8000f8:	83 c4 10             	add    $0x10,%esp
  8000fb:	89 45 e8             	mov    %eax,-0x18(%ebp)
		if (ID == E_ENV_CREATION_ERROR)
  8000fe:	83 7d e8 ee          	cmpl   $0xffffffee,-0x18(%ebp)
  800102:	75 14                	jne    800118 <_main+0xe0>
			panic("RUNNING OUT OF ENV!! terminating...");
  800104:	83 ec 04             	sub    $0x4,%esp
  800107:	68 ac 1e 80 00       	push   $0x801eac
  80010c:	6a 18                	push   $0x18
  80010e:	68 d0 1e 80 00       	push   $0x801ed0
  800113:	e8 39 03 00 00       	call   800451 <_panic>
		sys_run_env(ID);
  800118:	83 ec 0c             	sub    $0xc,%esp
  80011b:	ff 75 e8             	pushl  -0x18(%ebp)
  80011e:	e8 78 17 00 00       	call   80189b <sys_run_env>
  800123:	83 c4 10             	add    $0x10,%esp
		//delay for a while to ensure that these 4 programs will be finished in order
		env_sleep(500);
  800126:	83 ec 0c             	sub    $0xc,%esp
  800129:	68 f4 01 00 00       	push   $0x1f4
  80012e:	e8 44 1a 00 00       	call   801b77 <env_sleep>
  800133:	83 c4 10             	add    $0x10,%esp

	//Wait a while to ensure that this env goes to the lowest level
	env_sleep(20000);

	//Load and run small programs (in case of FCFS: these programs should be finished after this program finishes its FCFS)
	for (int i = 0; i < 4; ++i) {
  800136:	ff 45 f0             	incl   -0x10(%ebp)
  800139:	83 7d f0 03          	cmpl   $0x3,-0x10(%ebp)
  80013d:	7e 8b                	jle    8000ca <_main+0x92>
		//delay for a while to ensure that these 4 programs will be finished in order
		env_sleep(500);
	}

	//Load and run large programs (in case of FCFS: expected to be finished last at the lowest level BUT after this program)
	for (int i = 0; i < 4; ++i) {
  80013f:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  800146:	eb 6f                	jmp    8001b7 <_main+0x17f>
		ID = sys_create_env("fib_large", (myEnv->page_WS_max_size), (myEnv->page_2nd_WS_size),(myEnv->percentage_of_WS_pages_to_be_removed));
  800148:	a1 20 30 80 00       	mov    0x803020,%eax
  80014d:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  800153:	a1 20 30 80 00       	mov    0x803020,%eax
  800158:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  80015e:	a1 20 30 80 00       	mov    0x803020,%eax
  800163:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  800169:	51                   	push   %ecx
  80016a:	52                   	push   %edx
  80016b:	50                   	push   %eax
  80016c:	68 e2 1e 80 00       	push   $0x801ee2
  800171:	e8 07 17 00 00       	call   80187d <sys_create_env>
  800176:	83 c4 10             	add    $0x10,%esp
  800179:	89 45 e8             	mov    %eax,-0x18(%ebp)
		if (ID == E_ENV_CREATION_ERROR)
  80017c:	83 7d e8 ee          	cmpl   $0xffffffee,-0x18(%ebp)
  800180:	75 14                	jne    800196 <_main+0x15e>
			panic("RUNNING OUT OF ENV!! terminating...");
  800182:	83 ec 04             	sub    $0x4,%esp
  800185:	68 ac 1e 80 00       	push   $0x801eac
  80018a:	6a 22                	push   $0x22
  80018c:	68 d0 1e 80 00       	push   $0x801ed0
  800191:	e8 bb 02 00 00       	call   800451 <_panic>
		sys_run_env(ID);
  800196:	83 ec 0c             	sub    $0xc,%esp
  800199:	ff 75 e8             	pushl  -0x18(%ebp)
  80019c:	e8 fa 16 00 00       	call   80189b <sys_run_env>
  8001a1:	83 c4 10             	add    $0x10,%esp
		//delay for a while to ensure that these 4 programs will be finished in order
		env_sleep(5000);
  8001a4:	83 ec 0c             	sub    $0xc,%esp
  8001a7:	68 88 13 00 00       	push   $0x1388
  8001ac:	e8 c6 19 00 00       	call   801b77 <env_sleep>
  8001b1:	83 c4 10             	add    $0x10,%esp
		//delay for a while to ensure that these 4 programs will be finished in order
		env_sleep(500);
	}

	//Load and run large programs (in case of FCFS: expected to be finished last at the lowest level BUT after this program)
	for (int i = 0; i < 4; ++i) {
  8001b4:	ff 45 ec             	incl   -0x14(%ebp)
  8001b7:	83 7d ec 03          	cmpl   $0x3,-0x14(%ebp)
  8001bb:	7e 8b                	jle    800148 <_main+0x110>
		sys_run_env(ID);
		//delay for a while to ensure that these 4 programs will be finished in order
		env_sleep(5000);
	}

	env_sleep(80000);
  8001bd:	83 ec 0c             	sub    $0xc,%esp
  8001c0:	68 80 38 01 00       	push   $0x13880
  8001c5:	e8 ad 19 00 00       	call   801b77 <env_sleep>
  8001ca:	83 c4 10             	add    $0x10,%esp

	inctst();
  8001cd:	e8 21 18 00 00       	call   8019f3 <inctst>
}
  8001d2:	90                   	nop
  8001d3:	c9                   	leave  
  8001d4:	c3                   	ret    

008001d5 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8001d5:	55                   	push   %ebp
  8001d6:	89 e5                	mov    %esp,%ebp
  8001d8:	57                   	push   %edi
  8001d9:	56                   	push   %esi
  8001da:	53                   	push   %ebx
  8001db:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8001e1:	e8 05 17 00 00       	call   8018eb <sys_getenvindex>
  8001e6:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8001e9:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8001ec:	89 d0                	mov    %edx,%eax
  8001ee:	c1 e0 03             	shl    $0x3,%eax
  8001f1:	01 d0                	add    %edx,%eax
  8001f3:	c1 e0 05             	shl    $0x5,%eax
  8001f6:	01 d0                	add    %edx,%eax
  8001f8:	c1 e0 04             	shl    $0x4,%eax
  8001fb:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800200:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800205:	a1 20 30 80 00       	mov    0x803020,%eax
  80020a:	8a 40 10             	mov    0x10(%eax),%al
  80020d:	84 c0                	test   %al,%al
  80020f:	74 0d                	je     80021e <libmain+0x49>
		binaryname = myEnv->prog_name;
  800211:	a1 20 30 80 00       	mov    0x803020,%eax
  800216:	83 c0 10             	add    $0x10,%eax
  800219:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80021e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800222:	7e 0a                	jle    80022e <libmain+0x59>
		binaryname = argv[0];
  800224:	8b 45 0c             	mov    0xc(%ebp),%eax
  800227:	8b 00                	mov    (%eax),%eax
  800229:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  80022e:	83 ec 08             	sub    $0x8,%esp
  800231:	ff 75 0c             	pushl  0xc(%ebp)
  800234:	ff 75 08             	pushl  0x8(%ebp)
  800237:	e8 fc fd ff ff       	call   800038 <_main>
  80023c:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80023f:	a1 00 30 80 00       	mov    0x803000,%eax
  800244:	85 c0                	test   %eax,%eax
  800246:	0f 84 d3 01 00 00    	je     80041f <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80024c:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800252:	bb 67 20 80 00       	mov    $0x802067,%ebx
  800257:	ba 0e 00 00 00       	mov    $0xe,%edx
  80025c:	89 c7                	mov    %eax,%edi
  80025e:	89 de                	mov    %ebx,%esi
  800260:	89 d1                	mov    %edx,%ecx
  800262:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800264:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80026a:	b9 56 00 00 00       	mov    $0x56,%ecx
  80026f:	b0 00                	mov    $0x0,%al
  800271:	89 d7                	mov    %edx,%edi
  800273:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800275:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  80027c:	8d 45 d8             	lea    -0x28(%ebp),%eax
  80027f:	83 ec 08             	sub    $0x8,%esp
  800282:	50                   	push   %eax
  800283:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800289:	50                   	push   %eax
  80028a:	e8 5c 18 00 00       	call   801aeb <sys_utilities>
  80028f:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800292:	e8 dc 13 00 00       	call   801673 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800297:	83 ec 0c             	sub    $0xc,%esp
  80029a:	68 04 1f 80 00       	push   $0x801f04
  80029f:	e8 7b 04 00 00       	call   80071f <cprintf>
  8002a4:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8002a7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8002aa:	85 c0                	test   %eax,%eax
  8002ac:	74 58                	je     800306 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8002ae:	e8 56 18 00 00       	call   801b09 <sys_get_optimal_num_faults>
  8002b3:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8002b6:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8002bc:	bb cb 20 80 00       	mov    $0x8020cb,%ebx
  8002c1:	ba 11 00 00 00       	mov    $0x11,%edx
  8002c6:	89 c7                	mov    %eax,%edi
  8002c8:	89 de                	mov    %ebx,%esi
  8002ca:	89 d1                	mov    %edx,%ecx
  8002cc:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8002ce:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8002d1:	b9 53 00 00 00       	mov    $0x53,%ecx
  8002d6:	b0 00                	mov    $0x0,%al
  8002d8:	89 d7                	mov    %edx,%edi
  8002da:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8002dc:	83 ec 08             	sub    $0x8,%esp
  8002df:	ff 75 dc             	pushl  -0x24(%ebp)
  8002e2:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8002e8:	50                   	push   %eax
  8002e9:	e8 fd 17 00 00       	call   801aeb <sys_utilities>
  8002ee:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8002f1:	83 ec 08             	sub    $0x8,%esp
  8002f4:	ff 75 dc             	pushl  -0x24(%ebp)
  8002f7:	68 2c 1f 80 00       	push   $0x801f2c
  8002fc:	e8 1e 04 00 00       	call   80071f <cprintf>
  800301:	83 c4 10             	add    $0x10,%esp
  800304:	eb 59                	jmp    80035f <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800306:	a1 20 30 80 00       	mov    0x803020,%eax
  80030b:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800311:	a1 20 30 80 00       	mov    0x803020,%eax
  800316:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80031c:	83 ec 04             	sub    $0x4,%esp
  80031f:	52                   	push   %edx
  800320:	50                   	push   %eax
  800321:	68 50 1f 80 00       	push   $0x801f50
  800326:	e8 f4 03 00 00       	call   80071f <cprintf>
  80032b:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80032e:	a1 20 30 80 00       	mov    0x803020,%eax
  800333:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800339:	a1 20 30 80 00       	mov    0x803020,%eax
  80033e:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800344:	a1 20 30 80 00       	mov    0x803020,%eax
  800349:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  80034f:	51                   	push   %ecx
  800350:	52                   	push   %edx
  800351:	50                   	push   %eax
  800352:	68 7c 1f 80 00       	push   $0x801f7c
  800357:	e8 c3 03 00 00       	call   80071f <cprintf>
  80035c:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80035f:	a1 20 30 80 00       	mov    0x803020,%eax
  800364:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  80036a:	83 ec 08             	sub    $0x8,%esp
  80036d:	50                   	push   %eax
  80036e:	68 d9 1f 80 00       	push   $0x801fd9
  800373:	e8 a7 03 00 00       	call   80071f <cprintf>
  800378:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80037b:	83 ec 0c             	sub    $0xc,%esp
  80037e:	68 f2 1f 80 00       	push   $0x801ff2
  800383:	e8 97 03 00 00       	call   80071f <cprintf>
  800388:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80038b:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800392:	eb 28                	jmp    8003bc <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800394:	a1 20 30 80 00       	mov    0x803020,%eax
  800399:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80039c:	81 c2 74 04 00 00    	add    $0x474,%edx
  8003a2:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8003a5:	83 ec 04             	sub    $0x4,%esp
  8003a8:	50                   	push   %eax
  8003a9:	ff 75 e4             	pushl  -0x1c(%ebp)
  8003ac:	68 0e 20 80 00       	push   $0x80200e
  8003b1:	e8 69 03 00 00       	call   80071f <cprintf>
  8003b6:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8003b9:	ff 45 e4             	incl   -0x1c(%ebp)
  8003bc:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8003c0:	7e d2                	jle    800394 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8003c2:	83 ec 0c             	sub    $0xc,%esp
  8003c5:	68 1d 20 80 00       	push   $0x80201d
  8003ca:	e8 50 03 00 00       	call   80071f <cprintf>
  8003cf:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8003d2:	a1 20 30 80 00       	mov    0x803020,%eax
  8003d7:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8003dd:	83 ec 08             	sub    $0x8,%esp
  8003e0:	50                   	push   %eax
  8003e1:	68 24 20 80 00       	push   $0x802024
  8003e6:	e8 34 03 00 00       	call   80071f <cprintf>
  8003eb:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8003ee:	a1 20 30 80 00       	mov    0x803020,%eax
  8003f3:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8003f9:	83 ec 08             	sub    $0x8,%esp
  8003fc:	50                   	push   %eax
  8003fd:	68 44 20 80 00       	push   $0x802044
  800402:	e8 18 03 00 00       	call   80071f <cprintf>
  800407:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80040a:	83 ec 0c             	sub    $0xc,%esp
  80040d:	68 04 1f 80 00       	push   $0x801f04
  800412:	e8 08 03 00 00       	call   80071f <cprintf>
  800417:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80041a:	e8 6e 12 00 00       	call   80168d <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80041f:	e8 1f 00 00 00       	call   800443 <exit>
}
  800424:	90                   	nop
  800425:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800428:	5b                   	pop    %ebx
  800429:	5e                   	pop    %esi
  80042a:	5f                   	pop    %edi
  80042b:	5d                   	pop    %ebp
  80042c:	c3                   	ret    

0080042d <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80042d:	55                   	push   %ebp
  80042e:	89 e5                	mov    %esp,%ebp
  800430:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800433:	83 ec 0c             	sub    $0xc,%esp
  800436:	6a 00                	push   $0x0
  800438:	e8 7a 14 00 00       	call   8018b7 <sys_destroy_env>
  80043d:	83 c4 10             	add    $0x10,%esp
}
  800440:	90                   	nop
  800441:	c9                   	leave  
  800442:	c3                   	ret    

00800443 <exit>:

void
exit(void)
{
  800443:	55                   	push   %ebp
  800444:	89 e5                	mov    %esp,%ebp
  800446:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800449:	e8 cf 14 00 00       	call   80191d <sys_exit_env>
}
  80044e:	90                   	nop
  80044f:	c9                   	leave  
  800450:	c3                   	ret    

00800451 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800451:	55                   	push   %ebp
  800452:	89 e5                	mov    %esp,%ebp
  800454:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800457:	8d 45 10             	lea    0x10(%ebp),%eax
  80045a:	83 c0 04             	add    $0x4,%eax
  80045d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800460:	a1 28 31 80 00       	mov    0x803128,%eax
  800465:	85 c0                	test   %eax,%eax
  800467:	74 16                	je     80047f <_panic+0x2e>
		cprintf("%s: ", argv0);
  800469:	a1 28 31 80 00       	mov    0x803128,%eax
  80046e:	83 ec 08             	sub    $0x8,%esp
  800471:	50                   	push   %eax
  800472:	68 30 21 80 00       	push   $0x802130
  800477:	e8 a3 02 00 00       	call   80071f <cprintf>
  80047c:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80047f:	a1 04 30 80 00       	mov    0x803004,%eax
  800484:	83 ec 0c             	sub    $0xc,%esp
  800487:	ff 75 0c             	pushl  0xc(%ebp)
  80048a:	ff 75 08             	pushl  0x8(%ebp)
  80048d:	50                   	push   %eax
  80048e:	68 38 21 80 00       	push   $0x802138
  800493:	6a 74                	push   $0x74
  800495:	e8 b2 02 00 00       	call   80074c <cprintf_colored>
  80049a:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80049d:	8b 45 10             	mov    0x10(%ebp),%eax
  8004a0:	83 ec 08             	sub    $0x8,%esp
  8004a3:	ff 75 f4             	pushl  -0xc(%ebp)
  8004a6:	50                   	push   %eax
  8004a7:	e8 04 02 00 00       	call   8006b0 <vcprintf>
  8004ac:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8004af:	83 ec 08             	sub    $0x8,%esp
  8004b2:	6a 00                	push   $0x0
  8004b4:	68 60 21 80 00       	push   $0x802160
  8004b9:	e8 f2 01 00 00       	call   8006b0 <vcprintf>
  8004be:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8004c1:	e8 7d ff ff ff       	call   800443 <exit>

	// should not return here
	while (1) ;
  8004c6:	eb fe                	jmp    8004c6 <_panic+0x75>

008004c8 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8004c8:	55                   	push   %ebp
  8004c9:	89 e5                	mov    %esp,%ebp
  8004cb:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8004ce:	a1 20 30 80 00       	mov    0x803020,%eax
  8004d3:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8004d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004dc:	39 c2                	cmp    %eax,%edx
  8004de:	74 14                	je     8004f4 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8004e0:	83 ec 04             	sub    $0x4,%esp
  8004e3:	68 64 21 80 00       	push   $0x802164
  8004e8:	6a 26                	push   $0x26
  8004ea:	68 b0 21 80 00       	push   $0x8021b0
  8004ef:	e8 5d ff ff ff       	call   800451 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8004f4:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8004fb:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800502:	e9 c5 00 00 00       	jmp    8005cc <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800507:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80050a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800511:	8b 45 08             	mov    0x8(%ebp),%eax
  800514:	01 d0                	add    %edx,%eax
  800516:	8b 00                	mov    (%eax),%eax
  800518:	85 c0                	test   %eax,%eax
  80051a:	75 08                	jne    800524 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80051c:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80051f:	e9 a5 00 00 00       	jmp    8005c9 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800524:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80052b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800532:	eb 69                	jmp    80059d <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800534:	a1 20 30 80 00       	mov    0x803020,%eax
  800539:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80053f:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800542:	89 d0                	mov    %edx,%eax
  800544:	01 c0                	add    %eax,%eax
  800546:	01 d0                	add    %edx,%eax
  800548:	c1 e0 03             	shl    $0x3,%eax
  80054b:	01 c8                	add    %ecx,%eax
  80054d:	8a 40 04             	mov    0x4(%eax),%al
  800550:	84 c0                	test   %al,%al
  800552:	75 46                	jne    80059a <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800554:	a1 20 30 80 00       	mov    0x803020,%eax
  800559:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80055f:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800562:	89 d0                	mov    %edx,%eax
  800564:	01 c0                	add    %eax,%eax
  800566:	01 d0                	add    %edx,%eax
  800568:	c1 e0 03             	shl    $0x3,%eax
  80056b:	01 c8                	add    %ecx,%eax
  80056d:	8b 00                	mov    (%eax),%eax
  80056f:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800572:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800575:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80057a:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80057c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80057f:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800586:	8b 45 08             	mov    0x8(%ebp),%eax
  800589:	01 c8                	add    %ecx,%eax
  80058b:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80058d:	39 c2                	cmp    %eax,%edx
  80058f:	75 09                	jne    80059a <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800591:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800598:	eb 15                	jmp    8005af <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80059a:	ff 45 e8             	incl   -0x18(%ebp)
  80059d:	a1 20 30 80 00       	mov    0x803020,%eax
  8005a2:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8005a8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005ab:	39 c2                	cmp    %eax,%edx
  8005ad:	77 85                	ja     800534 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8005af:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8005b3:	75 14                	jne    8005c9 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8005b5:	83 ec 04             	sub    $0x4,%esp
  8005b8:	68 bc 21 80 00       	push   $0x8021bc
  8005bd:	6a 3a                	push   $0x3a
  8005bf:	68 b0 21 80 00       	push   $0x8021b0
  8005c4:	e8 88 fe ff ff       	call   800451 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8005c9:	ff 45 f0             	incl   -0x10(%ebp)
  8005cc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005cf:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8005d2:	0f 8c 2f ff ff ff    	jl     800507 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8005d8:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005df:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8005e6:	eb 26                	jmp    80060e <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8005e8:	a1 20 30 80 00       	mov    0x803020,%eax
  8005ed:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8005f3:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8005f6:	89 d0                	mov    %edx,%eax
  8005f8:	01 c0                	add    %eax,%eax
  8005fa:	01 d0                	add    %edx,%eax
  8005fc:	c1 e0 03             	shl    $0x3,%eax
  8005ff:	01 c8                	add    %ecx,%eax
  800601:	8a 40 04             	mov    0x4(%eax),%al
  800604:	3c 01                	cmp    $0x1,%al
  800606:	75 03                	jne    80060b <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800608:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80060b:	ff 45 e0             	incl   -0x20(%ebp)
  80060e:	a1 20 30 80 00       	mov    0x803020,%eax
  800613:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800619:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80061c:	39 c2                	cmp    %eax,%edx
  80061e:	77 c8                	ja     8005e8 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800620:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800623:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800626:	74 14                	je     80063c <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800628:	83 ec 04             	sub    $0x4,%esp
  80062b:	68 10 22 80 00       	push   $0x802210
  800630:	6a 44                	push   $0x44
  800632:	68 b0 21 80 00       	push   $0x8021b0
  800637:	e8 15 fe ff ff       	call   800451 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  80063c:	90                   	nop
  80063d:	c9                   	leave  
  80063e:	c3                   	ret    

0080063f <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  80063f:	55                   	push   %ebp
  800640:	89 e5                	mov    %esp,%ebp
  800642:	53                   	push   %ebx
  800643:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800646:	8b 45 0c             	mov    0xc(%ebp),%eax
  800649:	8b 00                	mov    (%eax),%eax
  80064b:	8d 48 01             	lea    0x1(%eax),%ecx
  80064e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800651:	89 0a                	mov    %ecx,(%edx)
  800653:	8b 55 08             	mov    0x8(%ebp),%edx
  800656:	88 d1                	mov    %dl,%cl
  800658:	8b 55 0c             	mov    0xc(%ebp),%edx
  80065b:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80065f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800662:	8b 00                	mov    (%eax),%eax
  800664:	3d ff 00 00 00       	cmp    $0xff,%eax
  800669:	75 30                	jne    80069b <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  80066b:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  800671:	a0 40 30 80 00       	mov    0x803040,%al
  800676:	0f b6 c0             	movzbl %al,%eax
  800679:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80067c:	8b 09                	mov    (%ecx),%ecx
  80067e:	89 cb                	mov    %ecx,%ebx
  800680:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800683:	83 c1 08             	add    $0x8,%ecx
  800686:	52                   	push   %edx
  800687:	50                   	push   %eax
  800688:	53                   	push   %ebx
  800689:	51                   	push   %ecx
  80068a:	e8 a0 0f 00 00       	call   80162f <sys_cputs>
  80068f:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800692:	8b 45 0c             	mov    0xc(%ebp),%eax
  800695:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80069b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80069e:	8b 40 04             	mov    0x4(%eax),%eax
  8006a1:	8d 50 01             	lea    0x1(%eax),%edx
  8006a4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006a7:	89 50 04             	mov    %edx,0x4(%eax)
}
  8006aa:	90                   	nop
  8006ab:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8006ae:	c9                   	leave  
  8006af:	c3                   	ret    

008006b0 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8006b0:	55                   	push   %ebp
  8006b1:	89 e5                	mov    %esp,%ebp
  8006b3:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8006b9:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8006c0:	00 00 00 
	b.cnt = 0;
  8006c3:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8006ca:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8006cd:	ff 75 0c             	pushl  0xc(%ebp)
  8006d0:	ff 75 08             	pushl  0x8(%ebp)
  8006d3:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8006d9:	50                   	push   %eax
  8006da:	68 3f 06 80 00       	push   $0x80063f
  8006df:	e8 5a 02 00 00       	call   80093e <vprintfmt>
  8006e4:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8006e7:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  8006ed:	a0 40 30 80 00       	mov    0x803040,%al
  8006f2:	0f b6 c0             	movzbl %al,%eax
  8006f5:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8006fb:	52                   	push   %edx
  8006fc:	50                   	push   %eax
  8006fd:	51                   	push   %ecx
  8006fe:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800704:	83 c0 08             	add    $0x8,%eax
  800707:	50                   	push   %eax
  800708:	e8 22 0f 00 00       	call   80162f <sys_cputs>
  80070d:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800710:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800717:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80071d:	c9                   	leave  
  80071e:	c3                   	ret    

0080071f <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  80071f:	55                   	push   %ebp
  800720:	89 e5                	mov    %esp,%ebp
  800722:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800725:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  80072c:	8d 45 0c             	lea    0xc(%ebp),%eax
  80072f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800732:	8b 45 08             	mov    0x8(%ebp),%eax
  800735:	83 ec 08             	sub    $0x8,%esp
  800738:	ff 75 f4             	pushl  -0xc(%ebp)
  80073b:	50                   	push   %eax
  80073c:	e8 6f ff ff ff       	call   8006b0 <vcprintf>
  800741:	83 c4 10             	add    $0x10,%esp
  800744:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800747:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80074a:	c9                   	leave  
  80074b:	c3                   	ret    

0080074c <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  80074c:	55                   	push   %ebp
  80074d:	89 e5                	mov    %esp,%ebp
  80074f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800752:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800759:	8b 45 08             	mov    0x8(%ebp),%eax
  80075c:	c1 e0 08             	shl    $0x8,%eax
  80075f:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  800764:	8d 45 0c             	lea    0xc(%ebp),%eax
  800767:	83 c0 04             	add    $0x4,%eax
  80076a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80076d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800770:	83 ec 08             	sub    $0x8,%esp
  800773:	ff 75 f4             	pushl  -0xc(%ebp)
  800776:	50                   	push   %eax
  800777:	e8 34 ff ff ff       	call   8006b0 <vcprintf>
  80077c:	83 c4 10             	add    $0x10,%esp
  80077f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800782:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  800789:	07 00 00 

	return cnt;
  80078c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80078f:	c9                   	leave  
  800790:	c3                   	ret    

00800791 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800791:	55                   	push   %ebp
  800792:	89 e5                	mov    %esp,%ebp
  800794:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800797:	e8 d7 0e 00 00       	call   801673 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80079c:	8d 45 0c             	lea    0xc(%ebp),%eax
  80079f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8007a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a5:	83 ec 08             	sub    $0x8,%esp
  8007a8:	ff 75 f4             	pushl  -0xc(%ebp)
  8007ab:	50                   	push   %eax
  8007ac:	e8 ff fe ff ff       	call   8006b0 <vcprintf>
  8007b1:	83 c4 10             	add    $0x10,%esp
  8007b4:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8007b7:	e8 d1 0e 00 00       	call   80168d <sys_unlock_cons>
	return cnt;
  8007bc:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8007bf:	c9                   	leave  
  8007c0:	c3                   	ret    

008007c1 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8007c1:	55                   	push   %ebp
  8007c2:	89 e5                	mov    %esp,%ebp
  8007c4:	53                   	push   %ebx
  8007c5:	83 ec 14             	sub    $0x14,%esp
  8007c8:	8b 45 10             	mov    0x10(%ebp),%eax
  8007cb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8007ce:	8b 45 14             	mov    0x14(%ebp),%eax
  8007d1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8007d4:	8b 45 18             	mov    0x18(%ebp),%eax
  8007d7:	ba 00 00 00 00       	mov    $0x0,%edx
  8007dc:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8007df:	77 55                	ja     800836 <printnum+0x75>
  8007e1:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8007e4:	72 05                	jb     8007eb <printnum+0x2a>
  8007e6:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8007e9:	77 4b                	ja     800836 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8007eb:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8007ee:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8007f1:	8b 45 18             	mov    0x18(%ebp),%eax
  8007f4:	ba 00 00 00 00       	mov    $0x0,%edx
  8007f9:	52                   	push   %edx
  8007fa:	50                   	push   %eax
  8007fb:	ff 75 f4             	pushl  -0xc(%ebp)
  8007fe:	ff 75 f0             	pushl  -0x10(%ebp)
  800801:	e8 32 14 00 00       	call   801c38 <__udivdi3>
  800806:	83 c4 10             	add    $0x10,%esp
  800809:	83 ec 04             	sub    $0x4,%esp
  80080c:	ff 75 20             	pushl  0x20(%ebp)
  80080f:	53                   	push   %ebx
  800810:	ff 75 18             	pushl  0x18(%ebp)
  800813:	52                   	push   %edx
  800814:	50                   	push   %eax
  800815:	ff 75 0c             	pushl  0xc(%ebp)
  800818:	ff 75 08             	pushl  0x8(%ebp)
  80081b:	e8 a1 ff ff ff       	call   8007c1 <printnum>
  800820:	83 c4 20             	add    $0x20,%esp
  800823:	eb 1a                	jmp    80083f <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800825:	83 ec 08             	sub    $0x8,%esp
  800828:	ff 75 0c             	pushl  0xc(%ebp)
  80082b:	ff 75 20             	pushl  0x20(%ebp)
  80082e:	8b 45 08             	mov    0x8(%ebp),%eax
  800831:	ff d0                	call   *%eax
  800833:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800836:	ff 4d 1c             	decl   0x1c(%ebp)
  800839:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80083d:	7f e6                	jg     800825 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80083f:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800842:	bb 00 00 00 00       	mov    $0x0,%ebx
  800847:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80084a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80084d:	53                   	push   %ebx
  80084e:	51                   	push   %ecx
  80084f:	52                   	push   %edx
  800850:	50                   	push   %eax
  800851:	e8 f2 14 00 00       	call   801d48 <__umoddi3>
  800856:	83 c4 10             	add    $0x10,%esp
  800859:	05 74 24 80 00       	add    $0x802474,%eax
  80085e:	8a 00                	mov    (%eax),%al
  800860:	0f be c0             	movsbl %al,%eax
  800863:	83 ec 08             	sub    $0x8,%esp
  800866:	ff 75 0c             	pushl  0xc(%ebp)
  800869:	50                   	push   %eax
  80086a:	8b 45 08             	mov    0x8(%ebp),%eax
  80086d:	ff d0                	call   *%eax
  80086f:	83 c4 10             	add    $0x10,%esp
}
  800872:	90                   	nop
  800873:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800876:	c9                   	leave  
  800877:	c3                   	ret    

00800878 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800878:	55                   	push   %ebp
  800879:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80087b:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80087f:	7e 1c                	jle    80089d <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800881:	8b 45 08             	mov    0x8(%ebp),%eax
  800884:	8b 00                	mov    (%eax),%eax
  800886:	8d 50 08             	lea    0x8(%eax),%edx
  800889:	8b 45 08             	mov    0x8(%ebp),%eax
  80088c:	89 10                	mov    %edx,(%eax)
  80088e:	8b 45 08             	mov    0x8(%ebp),%eax
  800891:	8b 00                	mov    (%eax),%eax
  800893:	83 e8 08             	sub    $0x8,%eax
  800896:	8b 50 04             	mov    0x4(%eax),%edx
  800899:	8b 00                	mov    (%eax),%eax
  80089b:	eb 40                	jmp    8008dd <getuint+0x65>
	else if (lflag)
  80089d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8008a1:	74 1e                	je     8008c1 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8008a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a6:	8b 00                	mov    (%eax),%eax
  8008a8:	8d 50 04             	lea    0x4(%eax),%edx
  8008ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ae:	89 10                	mov    %edx,(%eax)
  8008b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8008b3:	8b 00                	mov    (%eax),%eax
  8008b5:	83 e8 04             	sub    $0x4,%eax
  8008b8:	8b 00                	mov    (%eax),%eax
  8008ba:	ba 00 00 00 00       	mov    $0x0,%edx
  8008bf:	eb 1c                	jmp    8008dd <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8008c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c4:	8b 00                	mov    (%eax),%eax
  8008c6:	8d 50 04             	lea    0x4(%eax),%edx
  8008c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8008cc:	89 10                	mov    %edx,(%eax)
  8008ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8008d1:	8b 00                	mov    (%eax),%eax
  8008d3:	83 e8 04             	sub    $0x4,%eax
  8008d6:	8b 00                	mov    (%eax),%eax
  8008d8:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8008dd:	5d                   	pop    %ebp
  8008de:	c3                   	ret    

008008df <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8008df:	55                   	push   %ebp
  8008e0:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8008e2:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8008e6:	7e 1c                	jle    800904 <getint+0x25>
		return va_arg(*ap, long long);
  8008e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8008eb:	8b 00                	mov    (%eax),%eax
  8008ed:	8d 50 08             	lea    0x8(%eax),%edx
  8008f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8008f3:	89 10                	mov    %edx,(%eax)
  8008f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8008f8:	8b 00                	mov    (%eax),%eax
  8008fa:	83 e8 08             	sub    $0x8,%eax
  8008fd:	8b 50 04             	mov    0x4(%eax),%edx
  800900:	8b 00                	mov    (%eax),%eax
  800902:	eb 38                	jmp    80093c <getint+0x5d>
	else if (lflag)
  800904:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800908:	74 1a                	je     800924 <getint+0x45>
		return va_arg(*ap, long);
  80090a:	8b 45 08             	mov    0x8(%ebp),%eax
  80090d:	8b 00                	mov    (%eax),%eax
  80090f:	8d 50 04             	lea    0x4(%eax),%edx
  800912:	8b 45 08             	mov    0x8(%ebp),%eax
  800915:	89 10                	mov    %edx,(%eax)
  800917:	8b 45 08             	mov    0x8(%ebp),%eax
  80091a:	8b 00                	mov    (%eax),%eax
  80091c:	83 e8 04             	sub    $0x4,%eax
  80091f:	8b 00                	mov    (%eax),%eax
  800921:	99                   	cltd   
  800922:	eb 18                	jmp    80093c <getint+0x5d>
	else
		return va_arg(*ap, int);
  800924:	8b 45 08             	mov    0x8(%ebp),%eax
  800927:	8b 00                	mov    (%eax),%eax
  800929:	8d 50 04             	lea    0x4(%eax),%edx
  80092c:	8b 45 08             	mov    0x8(%ebp),%eax
  80092f:	89 10                	mov    %edx,(%eax)
  800931:	8b 45 08             	mov    0x8(%ebp),%eax
  800934:	8b 00                	mov    (%eax),%eax
  800936:	83 e8 04             	sub    $0x4,%eax
  800939:	8b 00                	mov    (%eax),%eax
  80093b:	99                   	cltd   
}
  80093c:	5d                   	pop    %ebp
  80093d:	c3                   	ret    

0080093e <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  80093e:	55                   	push   %ebp
  80093f:	89 e5                	mov    %esp,%ebp
  800941:	56                   	push   %esi
  800942:	53                   	push   %ebx
  800943:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800946:	eb 17                	jmp    80095f <vprintfmt+0x21>
			if (ch == '\0')
  800948:	85 db                	test   %ebx,%ebx
  80094a:	0f 84 c1 03 00 00    	je     800d11 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800950:	83 ec 08             	sub    $0x8,%esp
  800953:	ff 75 0c             	pushl  0xc(%ebp)
  800956:	53                   	push   %ebx
  800957:	8b 45 08             	mov    0x8(%ebp),%eax
  80095a:	ff d0                	call   *%eax
  80095c:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80095f:	8b 45 10             	mov    0x10(%ebp),%eax
  800962:	8d 50 01             	lea    0x1(%eax),%edx
  800965:	89 55 10             	mov    %edx,0x10(%ebp)
  800968:	8a 00                	mov    (%eax),%al
  80096a:	0f b6 d8             	movzbl %al,%ebx
  80096d:	83 fb 25             	cmp    $0x25,%ebx
  800970:	75 d6                	jne    800948 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800972:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800976:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80097d:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800984:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80098b:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800992:	8b 45 10             	mov    0x10(%ebp),%eax
  800995:	8d 50 01             	lea    0x1(%eax),%edx
  800998:	89 55 10             	mov    %edx,0x10(%ebp)
  80099b:	8a 00                	mov    (%eax),%al
  80099d:	0f b6 d8             	movzbl %al,%ebx
  8009a0:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8009a3:	83 f8 5b             	cmp    $0x5b,%eax
  8009a6:	0f 87 3d 03 00 00    	ja     800ce9 <vprintfmt+0x3ab>
  8009ac:	8b 04 85 98 24 80 00 	mov    0x802498(,%eax,4),%eax
  8009b3:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8009b5:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8009b9:	eb d7                	jmp    800992 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8009bb:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8009bf:	eb d1                	jmp    800992 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8009c1:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8009c8:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8009cb:	89 d0                	mov    %edx,%eax
  8009cd:	c1 e0 02             	shl    $0x2,%eax
  8009d0:	01 d0                	add    %edx,%eax
  8009d2:	01 c0                	add    %eax,%eax
  8009d4:	01 d8                	add    %ebx,%eax
  8009d6:	83 e8 30             	sub    $0x30,%eax
  8009d9:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8009dc:	8b 45 10             	mov    0x10(%ebp),%eax
  8009df:	8a 00                	mov    (%eax),%al
  8009e1:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8009e4:	83 fb 2f             	cmp    $0x2f,%ebx
  8009e7:	7e 3e                	jle    800a27 <vprintfmt+0xe9>
  8009e9:	83 fb 39             	cmp    $0x39,%ebx
  8009ec:	7f 39                	jg     800a27 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8009ee:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8009f1:	eb d5                	jmp    8009c8 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8009f3:	8b 45 14             	mov    0x14(%ebp),%eax
  8009f6:	83 c0 04             	add    $0x4,%eax
  8009f9:	89 45 14             	mov    %eax,0x14(%ebp)
  8009fc:	8b 45 14             	mov    0x14(%ebp),%eax
  8009ff:	83 e8 04             	sub    $0x4,%eax
  800a02:	8b 00                	mov    (%eax),%eax
  800a04:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800a07:	eb 1f                	jmp    800a28 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800a09:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a0d:	79 83                	jns    800992 <vprintfmt+0x54>
				width = 0;
  800a0f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800a16:	e9 77 ff ff ff       	jmp    800992 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800a1b:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800a22:	e9 6b ff ff ff       	jmp    800992 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800a27:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800a28:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a2c:	0f 89 60 ff ff ff    	jns    800992 <vprintfmt+0x54>
				width = precision, precision = -1;
  800a32:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a35:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800a38:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800a3f:	e9 4e ff ff ff       	jmp    800992 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800a44:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800a47:	e9 46 ff ff ff       	jmp    800992 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800a4c:	8b 45 14             	mov    0x14(%ebp),%eax
  800a4f:	83 c0 04             	add    $0x4,%eax
  800a52:	89 45 14             	mov    %eax,0x14(%ebp)
  800a55:	8b 45 14             	mov    0x14(%ebp),%eax
  800a58:	83 e8 04             	sub    $0x4,%eax
  800a5b:	8b 00                	mov    (%eax),%eax
  800a5d:	83 ec 08             	sub    $0x8,%esp
  800a60:	ff 75 0c             	pushl  0xc(%ebp)
  800a63:	50                   	push   %eax
  800a64:	8b 45 08             	mov    0x8(%ebp),%eax
  800a67:	ff d0                	call   *%eax
  800a69:	83 c4 10             	add    $0x10,%esp
			break;
  800a6c:	e9 9b 02 00 00       	jmp    800d0c <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800a71:	8b 45 14             	mov    0x14(%ebp),%eax
  800a74:	83 c0 04             	add    $0x4,%eax
  800a77:	89 45 14             	mov    %eax,0x14(%ebp)
  800a7a:	8b 45 14             	mov    0x14(%ebp),%eax
  800a7d:	83 e8 04             	sub    $0x4,%eax
  800a80:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800a82:	85 db                	test   %ebx,%ebx
  800a84:	79 02                	jns    800a88 <vprintfmt+0x14a>
				err = -err;
  800a86:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800a88:	83 fb 64             	cmp    $0x64,%ebx
  800a8b:	7f 0b                	jg     800a98 <vprintfmt+0x15a>
  800a8d:	8b 34 9d e0 22 80 00 	mov    0x8022e0(,%ebx,4),%esi
  800a94:	85 f6                	test   %esi,%esi
  800a96:	75 19                	jne    800ab1 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800a98:	53                   	push   %ebx
  800a99:	68 85 24 80 00       	push   $0x802485
  800a9e:	ff 75 0c             	pushl  0xc(%ebp)
  800aa1:	ff 75 08             	pushl  0x8(%ebp)
  800aa4:	e8 70 02 00 00       	call   800d19 <printfmt>
  800aa9:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800aac:	e9 5b 02 00 00       	jmp    800d0c <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800ab1:	56                   	push   %esi
  800ab2:	68 8e 24 80 00       	push   $0x80248e
  800ab7:	ff 75 0c             	pushl  0xc(%ebp)
  800aba:	ff 75 08             	pushl  0x8(%ebp)
  800abd:	e8 57 02 00 00       	call   800d19 <printfmt>
  800ac2:	83 c4 10             	add    $0x10,%esp
			break;
  800ac5:	e9 42 02 00 00       	jmp    800d0c <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800aca:	8b 45 14             	mov    0x14(%ebp),%eax
  800acd:	83 c0 04             	add    $0x4,%eax
  800ad0:	89 45 14             	mov    %eax,0x14(%ebp)
  800ad3:	8b 45 14             	mov    0x14(%ebp),%eax
  800ad6:	83 e8 04             	sub    $0x4,%eax
  800ad9:	8b 30                	mov    (%eax),%esi
  800adb:	85 f6                	test   %esi,%esi
  800add:	75 05                	jne    800ae4 <vprintfmt+0x1a6>
				p = "(null)";
  800adf:	be 91 24 80 00       	mov    $0x802491,%esi
			if (width > 0 && padc != '-')
  800ae4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ae8:	7e 6d                	jle    800b57 <vprintfmt+0x219>
  800aea:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800aee:	74 67                	je     800b57 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800af0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800af3:	83 ec 08             	sub    $0x8,%esp
  800af6:	50                   	push   %eax
  800af7:	56                   	push   %esi
  800af8:	e8 1e 03 00 00       	call   800e1b <strnlen>
  800afd:	83 c4 10             	add    $0x10,%esp
  800b00:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800b03:	eb 16                	jmp    800b1b <vprintfmt+0x1dd>
					putch(padc, putdat);
  800b05:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800b09:	83 ec 08             	sub    $0x8,%esp
  800b0c:	ff 75 0c             	pushl  0xc(%ebp)
  800b0f:	50                   	push   %eax
  800b10:	8b 45 08             	mov    0x8(%ebp),%eax
  800b13:	ff d0                	call   *%eax
  800b15:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800b18:	ff 4d e4             	decl   -0x1c(%ebp)
  800b1b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b1f:	7f e4                	jg     800b05 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800b21:	eb 34                	jmp    800b57 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800b23:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800b27:	74 1c                	je     800b45 <vprintfmt+0x207>
  800b29:	83 fb 1f             	cmp    $0x1f,%ebx
  800b2c:	7e 05                	jle    800b33 <vprintfmt+0x1f5>
  800b2e:	83 fb 7e             	cmp    $0x7e,%ebx
  800b31:	7e 12                	jle    800b45 <vprintfmt+0x207>
					putch('?', putdat);
  800b33:	83 ec 08             	sub    $0x8,%esp
  800b36:	ff 75 0c             	pushl  0xc(%ebp)
  800b39:	6a 3f                	push   $0x3f
  800b3b:	8b 45 08             	mov    0x8(%ebp),%eax
  800b3e:	ff d0                	call   *%eax
  800b40:	83 c4 10             	add    $0x10,%esp
  800b43:	eb 0f                	jmp    800b54 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800b45:	83 ec 08             	sub    $0x8,%esp
  800b48:	ff 75 0c             	pushl  0xc(%ebp)
  800b4b:	53                   	push   %ebx
  800b4c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b4f:	ff d0                	call   *%eax
  800b51:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800b54:	ff 4d e4             	decl   -0x1c(%ebp)
  800b57:	89 f0                	mov    %esi,%eax
  800b59:	8d 70 01             	lea    0x1(%eax),%esi
  800b5c:	8a 00                	mov    (%eax),%al
  800b5e:	0f be d8             	movsbl %al,%ebx
  800b61:	85 db                	test   %ebx,%ebx
  800b63:	74 24                	je     800b89 <vprintfmt+0x24b>
  800b65:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800b69:	78 b8                	js     800b23 <vprintfmt+0x1e5>
  800b6b:	ff 4d e0             	decl   -0x20(%ebp)
  800b6e:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800b72:	79 af                	jns    800b23 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b74:	eb 13                	jmp    800b89 <vprintfmt+0x24b>
				putch(' ', putdat);
  800b76:	83 ec 08             	sub    $0x8,%esp
  800b79:	ff 75 0c             	pushl  0xc(%ebp)
  800b7c:	6a 20                	push   $0x20
  800b7e:	8b 45 08             	mov    0x8(%ebp),%eax
  800b81:	ff d0                	call   *%eax
  800b83:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b86:	ff 4d e4             	decl   -0x1c(%ebp)
  800b89:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b8d:	7f e7                	jg     800b76 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800b8f:	e9 78 01 00 00       	jmp    800d0c <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800b94:	83 ec 08             	sub    $0x8,%esp
  800b97:	ff 75 e8             	pushl  -0x18(%ebp)
  800b9a:	8d 45 14             	lea    0x14(%ebp),%eax
  800b9d:	50                   	push   %eax
  800b9e:	e8 3c fd ff ff       	call   8008df <getint>
  800ba3:	83 c4 10             	add    $0x10,%esp
  800ba6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ba9:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800bac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800baf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800bb2:	85 d2                	test   %edx,%edx
  800bb4:	79 23                	jns    800bd9 <vprintfmt+0x29b>
				putch('-', putdat);
  800bb6:	83 ec 08             	sub    $0x8,%esp
  800bb9:	ff 75 0c             	pushl  0xc(%ebp)
  800bbc:	6a 2d                	push   $0x2d
  800bbe:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc1:	ff d0                	call   *%eax
  800bc3:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800bc6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800bc9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800bcc:	f7 d8                	neg    %eax
  800bce:	83 d2 00             	adc    $0x0,%edx
  800bd1:	f7 da                	neg    %edx
  800bd3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bd6:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800bd9:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800be0:	e9 bc 00 00 00       	jmp    800ca1 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800be5:	83 ec 08             	sub    $0x8,%esp
  800be8:	ff 75 e8             	pushl  -0x18(%ebp)
  800beb:	8d 45 14             	lea    0x14(%ebp),%eax
  800bee:	50                   	push   %eax
  800bef:	e8 84 fc ff ff       	call   800878 <getuint>
  800bf4:	83 c4 10             	add    $0x10,%esp
  800bf7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bfa:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800bfd:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800c04:	e9 98 00 00 00       	jmp    800ca1 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800c09:	83 ec 08             	sub    $0x8,%esp
  800c0c:	ff 75 0c             	pushl  0xc(%ebp)
  800c0f:	6a 58                	push   $0x58
  800c11:	8b 45 08             	mov    0x8(%ebp),%eax
  800c14:	ff d0                	call   *%eax
  800c16:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800c19:	83 ec 08             	sub    $0x8,%esp
  800c1c:	ff 75 0c             	pushl  0xc(%ebp)
  800c1f:	6a 58                	push   $0x58
  800c21:	8b 45 08             	mov    0x8(%ebp),%eax
  800c24:	ff d0                	call   *%eax
  800c26:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800c29:	83 ec 08             	sub    $0x8,%esp
  800c2c:	ff 75 0c             	pushl  0xc(%ebp)
  800c2f:	6a 58                	push   $0x58
  800c31:	8b 45 08             	mov    0x8(%ebp),%eax
  800c34:	ff d0                	call   *%eax
  800c36:	83 c4 10             	add    $0x10,%esp
			break;
  800c39:	e9 ce 00 00 00       	jmp    800d0c <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800c3e:	83 ec 08             	sub    $0x8,%esp
  800c41:	ff 75 0c             	pushl  0xc(%ebp)
  800c44:	6a 30                	push   $0x30
  800c46:	8b 45 08             	mov    0x8(%ebp),%eax
  800c49:	ff d0                	call   *%eax
  800c4b:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800c4e:	83 ec 08             	sub    $0x8,%esp
  800c51:	ff 75 0c             	pushl  0xc(%ebp)
  800c54:	6a 78                	push   $0x78
  800c56:	8b 45 08             	mov    0x8(%ebp),%eax
  800c59:	ff d0                	call   *%eax
  800c5b:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800c5e:	8b 45 14             	mov    0x14(%ebp),%eax
  800c61:	83 c0 04             	add    $0x4,%eax
  800c64:	89 45 14             	mov    %eax,0x14(%ebp)
  800c67:	8b 45 14             	mov    0x14(%ebp),%eax
  800c6a:	83 e8 04             	sub    $0x4,%eax
  800c6d:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800c6f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c72:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800c79:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800c80:	eb 1f                	jmp    800ca1 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800c82:	83 ec 08             	sub    $0x8,%esp
  800c85:	ff 75 e8             	pushl  -0x18(%ebp)
  800c88:	8d 45 14             	lea    0x14(%ebp),%eax
  800c8b:	50                   	push   %eax
  800c8c:	e8 e7 fb ff ff       	call   800878 <getuint>
  800c91:	83 c4 10             	add    $0x10,%esp
  800c94:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c97:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800c9a:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800ca1:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800ca5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800ca8:	83 ec 04             	sub    $0x4,%esp
  800cab:	52                   	push   %edx
  800cac:	ff 75 e4             	pushl  -0x1c(%ebp)
  800caf:	50                   	push   %eax
  800cb0:	ff 75 f4             	pushl  -0xc(%ebp)
  800cb3:	ff 75 f0             	pushl  -0x10(%ebp)
  800cb6:	ff 75 0c             	pushl  0xc(%ebp)
  800cb9:	ff 75 08             	pushl  0x8(%ebp)
  800cbc:	e8 00 fb ff ff       	call   8007c1 <printnum>
  800cc1:	83 c4 20             	add    $0x20,%esp
			break;
  800cc4:	eb 46                	jmp    800d0c <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800cc6:	83 ec 08             	sub    $0x8,%esp
  800cc9:	ff 75 0c             	pushl  0xc(%ebp)
  800ccc:	53                   	push   %ebx
  800ccd:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd0:	ff d0                	call   *%eax
  800cd2:	83 c4 10             	add    $0x10,%esp
			break;
  800cd5:	eb 35                	jmp    800d0c <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800cd7:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800cde:	eb 2c                	jmp    800d0c <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800ce0:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800ce7:	eb 23                	jmp    800d0c <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800ce9:	83 ec 08             	sub    $0x8,%esp
  800cec:	ff 75 0c             	pushl  0xc(%ebp)
  800cef:	6a 25                	push   $0x25
  800cf1:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf4:	ff d0                	call   *%eax
  800cf6:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800cf9:	ff 4d 10             	decl   0x10(%ebp)
  800cfc:	eb 03                	jmp    800d01 <vprintfmt+0x3c3>
  800cfe:	ff 4d 10             	decl   0x10(%ebp)
  800d01:	8b 45 10             	mov    0x10(%ebp),%eax
  800d04:	48                   	dec    %eax
  800d05:	8a 00                	mov    (%eax),%al
  800d07:	3c 25                	cmp    $0x25,%al
  800d09:	75 f3                	jne    800cfe <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800d0b:	90                   	nop
		}
	}
  800d0c:	e9 35 fc ff ff       	jmp    800946 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800d11:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800d12:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800d15:	5b                   	pop    %ebx
  800d16:	5e                   	pop    %esi
  800d17:	5d                   	pop    %ebp
  800d18:	c3                   	ret    

00800d19 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800d19:	55                   	push   %ebp
  800d1a:	89 e5                	mov    %esp,%ebp
  800d1c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800d1f:	8d 45 10             	lea    0x10(%ebp),%eax
  800d22:	83 c0 04             	add    $0x4,%eax
  800d25:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800d28:	8b 45 10             	mov    0x10(%ebp),%eax
  800d2b:	ff 75 f4             	pushl  -0xc(%ebp)
  800d2e:	50                   	push   %eax
  800d2f:	ff 75 0c             	pushl  0xc(%ebp)
  800d32:	ff 75 08             	pushl  0x8(%ebp)
  800d35:	e8 04 fc ff ff       	call   80093e <vprintfmt>
  800d3a:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800d3d:	90                   	nop
  800d3e:	c9                   	leave  
  800d3f:	c3                   	ret    

00800d40 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800d40:	55                   	push   %ebp
  800d41:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800d43:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d46:	8b 40 08             	mov    0x8(%eax),%eax
  800d49:	8d 50 01             	lea    0x1(%eax),%edx
  800d4c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d4f:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800d52:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d55:	8b 10                	mov    (%eax),%edx
  800d57:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d5a:	8b 40 04             	mov    0x4(%eax),%eax
  800d5d:	39 c2                	cmp    %eax,%edx
  800d5f:	73 12                	jae    800d73 <sprintputch+0x33>
		*b->buf++ = ch;
  800d61:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d64:	8b 00                	mov    (%eax),%eax
  800d66:	8d 48 01             	lea    0x1(%eax),%ecx
  800d69:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d6c:	89 0a                	mov    %ecx,(%edx)
  800d6e:	8b 55 08             	mov    0x8(%ebp),%edx
  800d71:	88 10                	mov    %dl,(%eax)
}
  800d73:	90                   	nop
  800d74:	5d                   	pop    %ebp
  800d75:	c3                   	ret    

00800d76 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800d76:	55                   	push   %ebp
  800d77:	89 e5                	mov    %esp,%ebp
  800d79:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800d7c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d7f:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800d82:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d85:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d88:	8b 45 08             	mov    0x8(%ebp),%eax
  800d8b:	01 d0                	add    %edx,%eax
  800d8d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d90:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800d97:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800d9b:	74 06                	je     800da3 <vsnprintf+0x2d>
  800d9d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800da1:	7f 07                	jg     800daa <vsnprintf+0x34>
		return -E_INVAL;
  800da3:	b8 03 00 00 00       	mov    $0x3,%eax
  800da8:	eb 20                	jmp    800dca <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800daa:	ff 75 14             	pushl  0x14(%ebp)
  800dad:	ff 75 10             	pushl  0x10(%ebp)
  800db0:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800db3:	50                   	push   %eax
  800db4:	68 40 0d 80 00       	push   $0x800d40
  800db9:	e8 80 fb ff ff       	call   80093e <vprintfmt>
  800dbe:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800dc1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800dc4:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800dc7:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800dca:	c9                   	leave  
  800dcb:	c3                   	ret    

00800dcc <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800dcc:	55                   	push   %ebp
  800dcd:	89 e5                	mov    %esp,%ebp
  800dcf:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800dd2:	8d 45 10             	lea    0x10(%ebp),%eax
  800dd5:	83 c0 04             	add    $0x4,%eax
  800dd8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800ddb:	8b 45 10             	mov    0x10(%ebp),%eax
  800dde:	ff 75 f4             	pushl  -0xc(%ebp)
  800de1:	50                   	push   %eax
  800de2:	ff 75 0c             	pushl  0xc(%ebp)
  800de5:	ff 75 08             	pushl  0x8(%ebp)
  800de8:	e8 89 ff ff ff       	call   800d76 <vsnprintf>
  800ded:	83 c4 10             	add    $0x10,%esp
  800df0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800df3:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800df6:	c9                   	leave  
  800df7:	c3                   	ret    

00800df8 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800df8:	55                   	push   %ebp
  800df9:	89 e5                	mov    %esp,%ebp
  800dfb:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800dfe:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e05:	eb 06                	jmp    800e0d <strlen+0x15>
		n++;
  800e07:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800e0a:	ff 45 08             	incl   0x8(%ebp)
  800e0d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e10:	8a 00                	mov    (%eax),%al
  800e12:	84 c0                	test   %al,%al
  800e14:	75 f1                	jne    800e07 <strlen+0xf>
		n++;
	return n;
  800e16:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e19:	c9                   	leave  
  800e1a:	c3                   	ret    

00800e1b <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800e1b:	55                   	push   %ebp
  800e1c:	89 e5                	mov    %esp,%ebp
  800e1e:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800e21:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e28:	eb 09                	jmp    800e33 <strnlen+0x18>
		n++;
  800e2a:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800e2d:	ff 45 08             	incl   0x8(%ebp)
  800e30:	ff 4d 0c             	decl   0xc(%ebp)
  800e33:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e37:	74 09                	je     800e42 <strnlen+0x27>
  800e39:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3c:	8a 00                	mov    (%eax),%al
  800e3e:	84 c0                	test   %al,%al
  800e40:	75 e8                	jne    800e2a <strnlen+0xf>
		n++;
	return n;
  800e42:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e45:	c9                   	leave  
  800e46:	c3                   	ret    

00800e47 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800e47:	55                   	push   %ebp
  800e48:	89 e5                	mov    %esp,%ebp
  800e4a:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800e4d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e50:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800e53:	90                   	nop
  800e54:	8b 45 08             	mov    0x8(%ebp),%eax
  800e57:	8d 50 01             	lea    0x1(%eax),%edx
  800e5a:	89 55 08             	mov    %edx,0x8(%ebp)
  800e5d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e60:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e63:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e66:	8a 12                	mov    (%edx),%dl
  800e68:	88 10                	mov    %dl,(%eax)
  800e6a:	8a 00                	mov    (%eax),%al
  800e6c:	84 c0                	test   %al,%al
  800e6e:	75 e4                	jne    800e54 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800e70:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e73:	c9                   	leave  
  800e74:	c3                   	ret    

00800e75 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800e75:	55                   	push   %ebp
  800e76:	89 e5                	mov    %esp,%ebp
  800e78:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800e7b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800e81:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e88:	eb 1f                	jmp    800ea9 <strncpy+0x34>
		*dst++ = *src;
  800e8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8d:	8d 50 01             	lea    0x1(%eax),%edx
  800e90:	89 55 08             	mov    %edx,0x8(%ebp)
  800e93:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e96:	8a 12                	mov    (%edx),%dl
  800e98:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800e9a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e9d:	8a 00                	mov    (%eax),%al
  800e9f:	84 c0                	test   %al,%al
  800ea1:	74 03                	je     800ea6 <strncpy+0x31>
			src++;
  800ea3:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800ea6:	ff 45 fc             	incl   -0x4(%ebp)
  800ea9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800eac:	3b 45 10             	cmp    0x10(%ebp),%eax
  800eaf:	72 d9                	jb     800e8a <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800eb1:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800eb4:	c9                   	leave  
  800eb5:	c3                   	ret    

00800eb6 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800eb6:	55                   	push   %ebp
  800eb7:	89 e5                	mov    %esp,%ebp
  800eb9:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800ebc:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebf:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800ec2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ec6:	74 30                	je     800ef8 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800ec8:	eb 16                	jmp    800ee0 <strlcpy+0x2a>
			*dst++ = *src++;
  800eca:	8b 45 08             	mov    0x8(%ebp),%eax
  800ecd:	8d 50 01             	lea    0x1(%eax),%edx
  800ed0:	89 55 08             	mov    %edx,0x8(%ebp)
  800ed3:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ed6:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ed9:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800edc:	8a 12                	mov    (%edx),%dl
  800ede:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800ee0:	ff 4d 10             	decl   0x10(%ebp)
  800ee3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ee7:	74 09                	je     800ef2 <strlcpy+0x3c>
  800ee9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eec:	8a 00                	mov    (%eax),%al
  800eee:	84 c0                	test   %al,%al
  800ef0:	75 d8                	jne    800eca <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800ef2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef5:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800ef8:	8b 55 08             	mov    0x8(%ebp),%edx
  800efb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800efe:	29 c2                	sub    %eax,%edx
  800f00:	89 d0                	mov    %edx,%eax
}
  800f02:	c9                   	leave  
  800f03:	c3                   	ret    

00800f04 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800f04:	55                   	push   %ebp
  800f05:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800f07:	eb 06                	jmp    800f0f <strcmp+0xb>
		p++, q++;
  800f09:	ff 45 08             	incl   0x8(%ebp)
  800f0c:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800f0f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f12:	8a 00                	mov    (%eax),%al
  800f14:	84 c0                	test   %al,%al
  800f16:	74 0e                	je     800f26 <strcmp+0x22>
  800f18:	8b 45 08             	mov    0x8(%ebp),%eax
  800f1b:	8a 10                	mov    (%eax),%dl
  800f1d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f20:	8a 00                	mov    (%eax),%al
  800f22:	38 c2                	cmp    %al,%dl
  800f24:	74 e3                	je     800f09 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800f26:	8b 45 08             	mov    0x8(%ebp),%eax
  800f29:	8a 00                	mov    (%eax),%al
  800f2b:	0f b6 d0             	movzbl %al,%edx
  800f2e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f31:	8a 00                	mov    (%eax),%al
  800f33:	0f b6 c0             	movzbl %al,%eax
  800f36:	29 c2                	sub    %eax,%edx
  800f38:	89 d0                	mov    %edx,%eax
}
  800f3a:	5d                   	pop    %ebp
  800f3b:	c3                   	ret    

00800f3c <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800f3c:	55                   	push   %ebp
  800f3d:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800f3f:	eb 09                	jmp    800f4a <strncmp+0xe>
		n--, p++, q++;
  800f41:	ff 4d 10             	decl   0x10(%ebp)
  800f44:	ff 45 08             	incl   0x8(%ebp)
  800f47:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800f4a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f4e:	74 17                	je     800f67 <strncmp+0x2b>
  800f50:	8b 45 08             	mov    0x8(%ebp),%eax
  800f53:	8a 00                	mov    (%eax),%al
  800f55:	84 c0                	test   %al,%al
  800f57:	74 0e                	je     800f67 <strncmp+0x2b>
  800f59:	8b 45 08             	mov    0x8(%ebp),%eax
  800f5c:	8a 10                	mov    (%eax),%dl
  800f5e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f61:	8a 00                	mov    (%eax),%al
  800f63:	38 c2                	cmp    %al,%dl
  800f65:	74 da                	je     800f41 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800f67:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f6b:	75 07                	jne    800f74 <strncmp+0x38>
		return 0;
  800f6d:	b8 00 00 00 00       	mov    $0x0,%eax
  800f72:	eb 14                	jmp    800f88 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800f74:	8b 45 08             	mov    0x8(%ebp),%eax
  800f77:	8a 00                	mov    (%eax),%al
  800f79:	0f b6 d0             	movzbl %al,%edx
  800f7c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f7f:	8a 00                	mov    (%eax),%al
  800f81:	0f b6 c0             	movzbl %al,%eax
  800f84:	29 c2                	sub    %eax,%edx
  800f86:	89 d0                	mov    %edx,%eax
}
  800f88:	5d                   	pop    %ebp
  800f89:	c3                   	ret    

00800f8a <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800f8a:	55                   	push   %ebp
  800f8b:	89 e5                	mov    %esp,%ebp
  800f8d:	83 ec 04             	sub    $0x4,%esp
  800f90:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f93:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f96:	eb 12                	jmp    800faa <strchr+0x20>
		if (*s == c)
  800f98:	8b 45 08             	mov    0x8(%ebp),%eax
  800f9b:	8a 00                	mov    (%eax),%al
  800f9d:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800fa0:	75 05                	jne    800fa7 <strchr+0x1d>
			return (char *) s;
  800fa2:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa5:	eb 11                	jmp    800fb8 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800fa7:	ff 45 08             	incl   0x8(%ebp)
  800faa:	8b 45 08             	mov    0x8(%ebp),%eax
  800fad:	8a 00                	mov    (%eax),%al
  800faf:	84 c0                	test   %al,%al
  800fb1:	75 e5                	jne    800f98 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800fb3:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800fb8:	c9                   	leave  
  800fb9:	c3                   	ret    

00800fba <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800fba:	55                   	push   %ebp
  800fbb:	89 e5                	mov    %esp,%ebp
  800fbd:	83 ec 04             	sub    $0x4,%esp
  800fc0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fc3:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800fc6:	eb 0d                	jmp    800fd5 <strfind+0x1b>
		if (*s == c)
  800fc8:	8b 45 08             	mov    0x8(%ebp),%eax
  800fcb:	8a 00                	mov    (%eax),%al
  800fcd:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800fd0:	74 0e                	je     800fe0 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800fd2:	ff 45 08             	incl   0x8(%ebp)
  800fd5:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd8:	8a 00                	mov    (%eax),%al
  800fda:	84 c0                	test   %al,%al
  800fdc:	75 ea                	jne    800fc8 <strfind+0xe>
  800fde:	eb 01                	jmp    800fe1 <strfind+0x27>
		if (*s == c)
			break;
  800fe0:	90                   	nop
	return (char *) s;
  800fe1:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fe4:	c9                   	leave  
  800fe5:	c3                   	ret    

00800fe6 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800fe6:	55                   	push   %ebp
  800fe7:	89 e5                	mov    %esp,%ebp
  800fe9:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800fec:	8b 45 08             	mov    0x8(%ebp),%eax
  800fef:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800ff2:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ff6:	76 63                	jbe    80105b <memset+0x75>
		uint64 data_block = c;
  800ff8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ffb:	99                   	cltd   
  800ffc:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fff:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801002:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801005:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801008:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  80100c:	c1 e0 08             	shl    $0x8,%eax
  80100f:	09 45 f0             	or     %eax,-0x10(%ebp)
  801012:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801015:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801018:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80101b:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  80101f:	c1 e0 10             	shl    $0x10,%eax
  801022:	09 45 f0             	or     %eax,-0x10(%ebp)
  801025:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801028:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80102b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80102e:	89 c2                	mov    %eax,%edx
  801030:	b8 00 00 00 00       	mov    $0x0,%eax
  801035:	09 45 f0             	or     %eax,-0x10(%ebp)
  801038:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  80103b:	eb 18                	jmp    801055 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  80103d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801040:	8d 41 08             	lea    0x8(%ecx),%eax
  801043:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801046:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801049:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80104c:	89 01                	mov    %eax,(%ecx)
  80104e:	89 51 04             	mov    %edx,0x4(%ecx)
  801051:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801055:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801059:	77 e2                	ja     80103d <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  80105b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80105f:	74 23                	je     801084 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801061:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801064:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801067:	eb 0e                	jmp    801077 <memset+0x91>
			*p8++ = (uint8)c;
  801069:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80106c:	8d 50 01             	lea    0x1(%eax),%edx
  80106f:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801072:	8b 55 0c             	mov    0xc(%ebp),%edx
  801075:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801077:	8b 45 10             	mov    0x10(%ebp),%eax
  80107a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80107d:	89 55 10             	mov    %edx,0x10(%ebp)
  801080:	85 c0                	test   %eax,%eax
  801082:	75 e5                	jne    801069 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801084:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801087:	c9                   	leave  
  801088:	c3                   	ret    

00801089 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801089:	55                   	push   %ebp
  80108a:	89 e5                	mov    %esp,%ebp
  80108c:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80108f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801092:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801095:	8b 45 08             	mov    0x8(%ebp),%eax
  801098:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  80109b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80109f:	76 24                	jbe    8010c5 <memcpy+0x3c>
		while(n >= 8){
  8010a1:	eb 1c                	jmp    8010bf <memcpy+0x36>
			*d64 = *s64;
  8010a3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010a6:	8b 50 04             	mov    0x4(%eax),%edx
  8010a9:	8b 00                	mov    (%eax),%eax
  8010ab:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8010ae:	89 01                	mov    %eax,(%ecx)
  8010b0:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8010b3:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8010b7:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8010bb:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8010bf:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010c3:	77 de                	ja     8010a3 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8010c5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010c9:	74 31                	je     8010fc <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8010cb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010ce:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8010d1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010d4:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8010d7:	eb 16                	jmp    8010ef <memcpy+0x66>
			*d8++ = *s8++;
  8010d9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010dc:	8d 50 01             	lea    0x1(%eax),%edx
  8010df:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8010e2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010e5:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010e8:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8010eb:	8a 12                	mov    (%edx),%dl
  8010ed:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8010ef:	8b 45 10             	mov    0x10(%ebp),%eax
  8010f2:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010f5:	89 55 10             	mov    %edx,0x10(%ebp)
  8010f8:	85 c0                	test   %eax,%eax
  8010fa:	75 dd                	jne    8010d9 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8010fc:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010ff:	c9                   	leave  
  801100:	c3                   	ret    

00801101 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801101:	55                   	push   %ebp
  801102:	89 e5                	mov    %esp,%ebp
  801104:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801107:	8b 45 0c             	mov    0xc(%ebp),%eax
  80110a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80110d:	8b 45 08             	mov    0x8(%ebp),%eax
  801110:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801113:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801116:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801119:	73 50                	jae    80116b <memmove+0x6a>
  80111b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80111e:	8b 45 10             	mov    0x10(%ebp),%eax
  801121:	01 d0                	add    %edx,%eax
  801123:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801126:	76 43                	jbe    80116b <memmove+0x6a>
		s += n;
  801128:	8b 45 10             	mov    0x10(%ebp),%eax
  80112b:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80112e:	8b 45 10             	mov    0x10(%ebp),%eax
  801131:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801134:	eb 10                	jmp    801146 <memmove+0x45>
			*--d = *--s;
  801136:	ff 4d f8             	decl   -0x8(%ebp)
  801139:	ff 4d fc             	decl   -0x4(%ebp)
  80113c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80113f:	8a 10                	mov    (%eax),%dl
  801141:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801144:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801146:	8b 45 10             	mov    0x10(%ebp),%eax
  801149:	8d 50 ff             	lea    -0x1(%eax),%edx
  80114c:	89 55 10             	mov    %edx,0x10(%ebp)
  80114f:	85 c0                	test   %eax,%eax
  801151:	75 e3                	jne    801136 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801153:	eb 23                	jmp    801178 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801155:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801158:	8d 50 01             	lea    0x1(%eax),%edx
  80115b:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80115e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801161:	8d 4a 01             	lea    0x1(%edx),%ecx
  801164:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801167:	8a 12                	mov    (%edx),%dl
  801169:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80116b:	8b 45 10             	mov    0x10(%ebp),%eax
  80116e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801171:	89 55 10             	mov    %edx,0x10(%ebp)
  801174:	85 c0                	test   %eax,%eax
  801176:	75 dd                	jne    801155 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801178:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80117b:	c9                   	leave  
  80117c:	c3                   	ret    

0080117d <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80117d:	55                   	push   %ebp
  80117e:	89 e5                	mov    %esp,%ebp
  801180:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801183:	8b 45 08             	mov    0x8(%ebp),%eax
  801186:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801189:	8b 45 0c             	mov    0xc(%ebp),%eax
  80118c:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80118f:	eb 2a                	jmp    8011bb <memcmp+0x3e>
		if (*s1 != *s2)
  801191:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801194:	8a 10                	mov    (%eax),%dl
  801196:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801199:	8a 00                	mov    (%eax),%al
  80119b:	38 c2                	cmp    %al,%dl
  80119d:	74 16                	je     8011b5 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80119f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011a2:	8a 00                	mov    (%eax),%al
  8011a4:	0f b6 d0             	movzbl %al,%edx
  8011a7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011aa:	8a 00                	mov    (%eax),%al
  8011ac:	0f b6 c0             	movzbl %al,%eax
  8011af:	29 c2                	sub    %eax,%edx
  8011b1:	89 d0                	mov    %edx,%eax
  8011b3:	eb 18                	jmp    8011cd <memcmp+0x50>
		s1++, s2++;
  8011b5:	ff 45 fc             	incl   -0x4(%ebp)
  8011b8:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8011bb:	8b 45 10             	mov    0x10(%ebp),%eax
  8011be:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011c1:	89 55 10             	mov    %edx,0x10(%ebp)
  8011c4:	85 c0                	test   %eax,%eax
  8011c6:	75 c9                	jne    801191 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8011c8:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8011cd:	c9                   	leave  
  8011ce:	c3                   	ret    

008011cf <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8011cf:	55                   	push   %ebp
  8011d0:	89 e5                	mov    %esp,%ebp
  8011d2:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8011d5:	8b 55 08             	mov    0x8(%ebp),%edx
  8011d8:	8b 45 10             	mov    0x10(%ebp),%eax
  8011db:	01 d0                	add    %edx,%eax
  8011dd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8011e0:	eb 15                	jmp    8011f7 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8011e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e5:	8a 00                	mov    (%eax),%al
  8011e7:	0f b6 d0             	movzbl %al,%edx
  8011ea:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011ed:	0f b6 c0             	movzbl %al,%eax
  8011f0:	39 c2                	cmp    %eax,%edx
  8011f2:	74 0d                	je     801201 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8011f4:	ff 45 08             	incl   0x8(%ebp)
  8011f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011fa:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8011fd:	72 e3                	jb     8011e2 <memfind+0x13>
  8011ff:	eb 01                	jmp    801202 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801201:	90                   	nop
	return (void *) s;
  801202:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801205:	c9                   	leave  
  801206:	c3                   	ret    

00801207 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801207:	55                   	push   %ebp
  801208:	89 e5                	mov    %esp,%ebp
  80120a:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80120d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801214:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80121b:	eb 03                	jmp    801220 <strtol+0x19>
		s++;
  80121d:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801220:	8b 45 08             	mov    0x8(%ebp),%eax
  801223:	8a 00                	mov    (%eax),%al
  801225:	3c 20                	cmp    $0x20,%al
  801227:	74 f4                	je     80121d <strtol+0x16>
  801229:	8b 45 08             	mov    0x8(%ebp),%eax
  80122c:	8a 00                	mov    (%eax),%al
  80122e:	3c 09                	cmp    $0x9,%al
  801230:	74 eb                	je     80121d <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801232:	8b 45 08             	mov    0x8(%ebp),%eax
  801235:	8a 00                	mov    (%eax),%al
  801237:	3c 2b                	cmp    $0x2b,%al
  801239:	75 05                	jne    801240 <strtol+0x39>
		s++;
  80123b:	ff 45 08             	incl   0x8(%ebp)
  80123e:	eb 13                	jmp    801253 <strtol+0x4c>
	else if (*s == '-')
  801240:	8b 45 08             	mov    0x8(%ebp),%eax
  801243:	8a 00                	mov    (%eax),%al
  801245:	3c 2d                	cmp    $0x2d,%al
  801247:	75 0a                	jne    801253 <strtol+0x4c>
		s++, neg = 1;
  801249:	ff 45 08             	incl   0x8(%ebp)
  80124c:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801253:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801257:	74 06                	je     80125f <strtol+0x58>
  801259:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80125d:	75 20                	jne    80127f <strtol+0x78>
  80125f:	8b 45 08             	mov    0x8(%ebp),%eax
  801262:	8a 00                	mov    (%eax),%al
  801264:	3c 30                	cmp    $0x30,%al
  801266:	75 17                	jne    80127f <strtol+0x78>
  801268:	8b 45 08             	mov    0x8(%ebp),%eax
  80126b:	40                   	inc    %eax
  80126c:	8a 00                	mov    (%eax),%al
  80126e:	3c 78                	cmp    $0x78,%al
  801270:	75 0d                	jne    80127f <strtol+0x78>
		s += 2, base = 16;
  801272:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801276:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80127d:	eb 28                	jmp    8012a7 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80127f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801283:	75 15                	jne    80129a <strtol+0x93>
  801285:	8b 45 08             	mov    0x8(%ebp),%eax
  801288:	8a 00                	mov    (%eax),%al
  80128a:	3c 30                	cmp    $0x30,%al
  80128c:	75 0c                	jne    80129a <strtol+0x93>
		s++, base = 8;
  80128e:	ff 45 08             	incl   0x8(%ebp)
  801291:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801298:	eb 0d                	jmp    8012a7 <strtol+0xa0>
	else if (base == 0)
  80129a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80129e:	75 07                	jne    8012a7 <strtol+0xa0>
		base = 10;
  8012a0:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8012a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8012aa:	8a 00                	mov    (%eax),%al
  8012ac:	3c 2f                	cmp    $0x2f,%al
  8012ae:	7e 19                	jle    8012c9 <strtol+0xc2>
  8012b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b3:	8a 00                	mov    (%eax),%al
  8012b5:	3c 39                	cmp    $0x39,%al
  8012b7:	7f 10                	jg     8012c9 <strtol+0xc2>
			dig = *s - '0';
  8012b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012bc:	8a 00                	mov    (%eax),%al
  8012be:	0f be c0             	movsbl %al,%eax
  8012c1:	83 e8 30             	sub    $0x30,%eax
  8012c4:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8012c7:	eb 42                	jmp    80130b <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8012c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012cc:	8a 00                	mov    (%eax),%al
  8012ce:	3c 60                	cmp    $0x60,%al
  8012d0:	7e 19                	jle    8012eb <strtol+0xe4>
  8012d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d5:	8a 00                	mov    (%eax),%al
  8012d7:	3c 7a                	cmp    $0x7a,%al
  8012d9:	7f 10                	jg     8012eb <strtol+0xe4>
			dig = *s - 'a' + 10;
  8012db:	8b 45 08             	mov    0x8(%ebp),%eax
  8012de:	8a 00                	mov    (%eax),%al
  8012e0:	0f be c0             	movsbl %al,%eax
  8012e3:	83 e8 57             	sub    $0x57,%eax
  8012e6:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8012e9:	eb 20                	jmp    80130b <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8012eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ee:	8a 00                	mov    (%eax),%al
  8012f0:	3c 40                	cmp    $0x40,%al
  8012f2:	7e 39                	jle    80132d <strtol+0x126>
  8012f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f7:	8a 00                	mov    (%eax),%al
  8012f9:	3c 5a                	cmp    $0x5a,%al
  8012fb:	7f 30                	jg     80132d <strtol+0x126>
			dig = *s - 'A' + 10;
  8012fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801300:	8a 00                	mov    (%eax),%al
  801302:	0f be c0             	movsbl %al,%eax
  801305:	83 e8 37             	sub    $0x37,%eax
  801308:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80130b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80130e:	3b 45 10             	cmp    0x10(%ebp),%eax
  801311:	7d 19                	jge    80132c <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801313:	ff 45 08             	incl   0x8(%ebp)
  801316:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801319:	0f af 45 10          	imul   0x10(%ebp),%eax
  80131d:	89 c2                	mov    %eax,%edx
  80131f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801322:	01 d0                	add    %edx,%eax
  801324:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801327:	e9 7b ff ff ff       	jmp    8012a7 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80132c:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80132d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801331:	74 08                	je     80133b <strtol+0x134>
		*endptr = (char *) s;
  801333:	8b 45 0c             	mov    0xc(%ebp),%eax
  801336:	8b 55 08             	mov    0x8(%ebp),%edx
  801339:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80133b:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80133f:	74 07                	je     801348 <strtol+0x141>
  801341:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801344:	f7 d8                	neg    %eax
  801346:	eb 03                	jmp    80134b <strtol+0x144>
  801348:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80134b:	c9                   	leave  
  80134c:	c3                   	ret    

0080134d <ltostr>:

void
ltostr(long value, char *str)
{
  80134d:	55                   	push   %ebp
  80134e:	89 e5                	mov    %esp,%ebp
  801350:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801353:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80135a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801361:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801365:	79 13                	jns    80137a <ltostr+0x2d>
	{
		neg = 1;
  801367:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80136e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801371:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801374:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801377:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80137a:	8b 45 08             	mov    0x8(%ebp),%eax
  80137d:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801382:	99                   	cltd   
  801383:	f7 f9                	idiv   %ecx
  801385:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801388:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80138b:	8d 50 01             	lea    0x1(%eax),%edx
  80138e:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801391:	89 c2                	mov    %eax,%edx
  801393:	8b 45 0c             	mov    0xc(%ebp),%eax
  801396:	01 d0                	add    %edx,%eax
  801398:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80139b:	83 c2 30             	add    $0x30,%edx
  80139e:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8013a0:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8013a3:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8013a8:	f7 e9                	imul   %ecx
  8013aa:	c1 fa 02             	sar    $0x2,%edx
  8013ad:	89 c8                	mov    %ecx,%eax
  8013af:	c1 f8 1f             	sar    $0x1f,%eax
  8013b2:	29 c2                	sub    %eax,%edx
  8013b4:	89 d0                	mov    %edx,%eax
  8013b6:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8013b9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8013bd:	75 bb                	jne    80137a <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8013bf:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8013c6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013c9:	48                   	dec    %eax
  8013ca:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8013cd:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8013d1:	74 3d                	je     801410 <ltostr+0xc3>
		start = 1 ;
  8013d3:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8013da:	eb 34                	jmp    801410 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8013dc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013df:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013e2:	01 d0                	add    %edx,%eax
  8013e4:	8a 00                	mov    (%eax),%al
  8013e6:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8013e9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013ec:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ef:	01 c2                	add    %eax,%edx
  8013f1:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8013f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013f7:	01 c8                	add    %ecx,%eax
  8013f9:	8a 00                	mov    (%eax),%al
  8013fb:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8013fd:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801400:	8b 45 0c             	mov    0xc(%ebp),%eax
  801403:	01 c2                	add    %eax,%edx
  801405:	8a 45 eb             	mov    -0x15(%ebp),%al
  801408:	88 02                	mov    %al,(%edx)
		start++ ;
  80140a:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80140d:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801410:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801413:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801416:	7c c4                	jl     8013dc <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801418:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80141b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80141e:	01 d0                	add    %edx,%eax
  801420:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801423:	90                   	nop
  801424:	c9                   	leave  
  801425:	c3                   	ret    

00801426 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801426:	55                   	push   %ebp
  801427:	89 e5                	mov    %esp,%ebp
  801429:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80142c:	ff 75 08             	pushl  0x8(%ebp)
  80142f:	e8 c4 f9 ff ff       	call   800df8 <strlen>
  801434:	83 c4 04             	add    $0x4,%esp
  801437:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80143a:	ff 75 0c             	pushl  0xc(%ebp)
  80143d:	e8 b6 f9 ff ff       	call   800df8 <strlen>
  801442:	83 c4 04             	add    $0x4,%esp
  801445:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801448:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80144f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801456:	eb 17                	jmp    80146f <strcconcat+0x49>
		final[s] = str1[s] ;
  801458:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80145b:	8b 45 10             	mov    0x10(%ebp),%eax
  80145e:	01 c2                	add    %eax,%edx
  801460:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801463:	8b 45 08             	mov    0x8(%ebp),%eax
  801466:	01 c8                	add    %ecx,%eax
  801468:	8a 00                	mov    (%eax),%al
  80146a:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80146c:	ff 45 fc             	incl   -0x4(%ebp)
  80146f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801472:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801475:	7c e1                	jl     801458 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801477:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80147e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801485:	eb 1f                	jmp    8014a6 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801487:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80148a:	8d 50 01             	lea    0x1(%eax),%edx
  80148d:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801490:	89 c2                	mov    %eax,%edx
  801492:	8b 45 10             	mov    0x10(%ebp),%eax
  801495:	01 c2                	add    %eax,%edx
  801497:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80149a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80149d:	01 c8                	add    %ecx,%eax
  80149f:	8a 00                	mov    (%eax),%al
  8014a1:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8014a3:	ff 45 f8             	incl   -0x8(%ebp)
  8014a6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014a9:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8014ac:	7c d9                	jl     801487 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8014ae:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014b1:	8b 45 10             	mov    0x10(%ebp),%eax
  8014b4:	01 d0                	add    %edx,%eax
  8014b6:	c6 00 00             	movb   $0x0,(%eax)
}
  8014b9:	90                   	nop
  8014ba:	c9                   	leave  
  8014bb:	c3                   	ret    

008014bc <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8014bc:	55                   	push   %ebp
  8014bd:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8014bf:	8b 45 14             	mov    0x14(%ebp),%eax
  8014c2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8014c8:	8b 45 14             	mov    0x14(%ebp),%eax
  8014cb:	8b 00                	mov    (%eax),%eax
  8014cd:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014d4:	8b 45 10             	mov    0x10(%ebp),%eax
  8014d7:	01 d0                	add    %edx,%eax
  8014d9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8014df:	eb 0c                	jmp    8014ed <strsplit+0x31>
			*string++ = 0;
  8014e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e4:	8d 50 01             	lea    0x1(%eax),%edx
  8014e7:	89 55 08             	mov    %edx,0x8(%ebp)
  8014ea:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8014ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f0:	8a 00                	mov    (%eax),%al
  8014f2:	84 c0                	test   %al,%al
  8014f4:	74 18                	je     80150e <strsplit+0x52>
  8014f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f9:	8a 00                	mov    (%eax),%al
  8014fb:	0f be c0             	movsbl %al,%eax
  8014fe:	50                   	push   %eax
  8014ff:	ff 75 0c             	pushl  0xc(%ebp)
  801502:	e8 83 fa ff ff       	call   800f8a <strchr>
  801507:	83 c4 08             	add    $0x8,%esp
  80150a:	85 c0                	test   %eax,%eax
  80150c:	75 d3                	jne    8014e1 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  80150e:	8b 45 08             	mov    0x8(%ebp),%eax
  801511:	8a 00                	mov    (%eax),%al
  801513:	84 c0                	test   %al,%al
  801515:	74 5a                	je     801571 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801517:	8b 45 14             	mov    0x14(%ebp),%eax
  80151a:	8b 00                	mov    (%eax),%eax
  80151c:	83 f8 0f             	cmp    $0xf,%eax
  80151f:	75 07                	jne    801528 <strsplit+0x6c>
		{
			return 0;
  801521:	b8 00 00 00 00       	mov    $0x0,%eax
  801526:	eb 66                	jmp    80158e <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801528:	8b 45 14             	mov    0x14(%ebp),%eax
  80152b:	8b 00                	mov    (%eax),%eax
  80152d:	8d 48 01             	lea    0x1(%eax),%ecx
  801530:	8b 55 14             	mov    0x14(%ebp),%edx
  801533:	89 0a                	mov    %ecx,(%edx)
  801535:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80153c:	8b 45 10             	mov    0x10(%ebp),%eax
  80153f:	01 c2                	add    %eax,%edx
  801541:	8b 45 08             	mov    0x8(%ebp),%eax
  801544:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801546:	eb 03                	jmp    80154b <strsplit+0x8f>
			string++;
  801548:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80154b:	8b 45 08             	mov    0x8(%ebp),%eax
  80154e:	8a 00                	mov    (%eax),%al
  801550:	84 c0                	test   %al,%al
  801552:	74 8b                	je     8014df <strsplit+0x23>
  801554:	8b 45 08             	mov    0x8(%ebp),%eax
  801557:	8a 00                	mov    (%eax),%al
  801559:	0f be c0             	movsbl %al,%eax
  80155c:	50                   	push   %eax
  80155d:	ff 75 0c             	pushl  0xc(%ebp)
  801560:	e8 25 fa ff ff       	call   800f8a <strchr>
  801565:	83 c4 08             	add    $0x8,%esp
  801568:	85 c0                	test   %eax,%eax
  80156a:	74 dc                	je     801548 <strsplit+0x8c>
			string++;
	}
  80156c:	e9 6e ff ff ff       	jmp    8014df <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801571:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801572:	8b 45 14             	mov    0x14(%ebp),%eax
  801575:	8b 00                	mov    (%eax),%eax
  801577:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80157e:	8b 45 10             	mov    0x10(%ebp),%eax
  801581:	01 d0                	add    %edx,%eax
  801583:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801589:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80158e:	c9                   	leave  
  80158f:	c3                   	ret    

00801590 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801590:	55                   	push   %ebp
  801591:	89 e5                	mov    %esp,%ebp
  801593:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801596:	8b 45 08             	mov    0x8(%ebp),%eax
  801599:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80159c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8015a3:	eb 4a                	jmp    8015ef <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8015a5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ab:	01 c2                	add    %eax,%edx
  8015ad:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015b3:	01 c8                	add    %ecx,%eax
  8015b5:	8a 00                	mov    (%eax),%al
  8015b7:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8015b9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015bc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015bf:	01 d0                	add    %edx,%eax
  8015c1:	8a 00                	mov    (%eax),%al
  8015c3:	3c 40                	cmp    $0x40,%al
  8015c5:	7e 25                	jle    8015ec <str2lower+0x5c>
  8015c7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015ca:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015cd:	01 d0                	add    %edx,%eax
  8015cf:	8a 00                	mov    (%eax),%al
  8015d1:	3c 5a                	cmp    $0x5a,%al
  8015d3:	7f 17                	jg     8015ec <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8015d5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8015db:	01 d0                	add    %edx,%eax
  8015dd:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015e0:	8b 55 08             	mov    0x8(%ebp),%edx
  8015e3:	01 ca                	add    %ecx,%edx
  8015e5:	8a 12                	mov    (%edx),%dl
  8015e7:	83 c2 20             	add    $0x20,%edx
  8015ea:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8015ec:	ff 45 fc             	incl   -0x4(%ebp)
  8015ef:	ff 75 0c             	pushl  0xc(%ebp)
  8015f2:	e8 01 f8 ff ff       	call   800df8 <strlen>
  8015f7:	83 c4 04             	add    $0x4,%esp
  8015fa:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8015fd:	7f a6                	jg     8015a5 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8015ff:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801602:	c9                   	leave  
  801603:	c3                   	ret    

00801604 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801604:	55                   	push   %ebp
  801605:	89 e5                	mov    %esp,%ebp
  801607:	57                   	push   %edi
  801608:	56                   	push   %esi
  801609:	53                   	push   %ebx
  80160a:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80160d:	8b 45 08             	mov    0x8(%ebp),%eax
  801610:	8b 55 0c             	mov    0xc(%ebp),%edx
  801613:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801616:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801619:	8b 7d 18             	mov    0x18(%ebp),%edi
  80161c:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80161f:	cd 30                	int    $0x30
  801621:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801624:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801627:	83 c4 10             	add    $0x10,%esp
  80162a:	5b                   	pop    %ebx
  80162b:	5e                   	pop    %esi
  80162c:	5f                   	pop    %edi
  80162d:	5d                   	pop    %ebp
  80162e:	c3                   	ret    

0080162f <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80162f:	55                   	push   %ebp
  801630:	89 e5                	mov    %esp,%ebp
  801632:	83 ec 04             	sub    $0x4,%esp
  801635:	8b 45 10             	mov    0x10(%ebp),%eax
  801638:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80163b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80163e:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801642:	8b 45 08             	mov    0x8(%ebp),%eax
  801645:	6a 00                	push   $0x0
  801647:	51                   	push   %ecx
  801648:	52                   	push   %edx
  801649:	ff 75 0c             	pushl  0xc(%ebp)
  80164c:	50                   	push   %eax
  80164d:	6a 00                	push   $0x0
  80164f:	e8 b0 ff ff ff       	call   801604 <syscall>
  801654:	83 c4 18             	add    $0x18,%esp
}
  801657:	90                   	nop
  801658:	c9                   	leave  
  801659:	c3                   	ret    

0080165a <sys_cgetc>:

int
sys_cgetc(void)
{
  80165a:	55                   	push   %ebp
  80165b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80165d:	6a 00                	push   $0x0
  80165f:	6a 00                	push   $0x0
  801661:	6a 00                	push   $0x0
  801663:	6a 00                	push   $0x0
  801665:	6a 00                	push   $0x0
  801667:	6a 02                	push   $0x2
  801669:	e8 96 ff ff ff       	call   801604 <syscall>
  80166e:	83 c4 18             	add    $0x18,%esp
}
  801671:	c9                   	leave  
  801672:	c3                   	ret    

00801673 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801673:	55                   	push   %ebp
  801674:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801676:	6a 00                	push   $0x0
  801678:	6a 00                	push   $0x0
  80167a:	6a 00                	push   $0x0
  80167c:	6a 00                	push   $0x0
  80167e:	6a 00                	push   $0x0
  801680:	6a 03                	push   $0x3
  801682:	e8 7d ff ff ff       	call   801604 <syscall>
  801687:	83 c4 18             	add    $0x18,%esp
}
  80168a:	90                   	nop
  80168b:	c9                   	leave  
  80168c:	c3                   	ret    

0080168d <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80168d:	55                   	push   %ebp
  80168e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801690:	6a 00                	push   $0x0
  801692:	6a 00                	push   $0x0
  801694:	6a 00                	push   $0x0
  801696:	6a 00                	push   $0x0
  801698:	6a 00                	push   $0x0
  80169a:	6a 04                	push   $0x4
  80169c:	e8 63 ff ff ff       	call   801604 <syscall>
  8016a1:	83 c4 18             	add    $0x18,%esp
}
  8016a4:	90                   	nop
  8016a5:	c9                   	leave  
  8016a6:	c3                   	ret    

008016a7 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8016a7:	55                   	push   %ebp
  8016a8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8016aa:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8016b0:	6a 00                	push   $0x0
  8016b2:	6a 00                	push   $0x0
  8016b4:	6a 00                	push   $0x0
  8016b6:	52                   	push   %edx
  8016b7:	50                   	push   %eax
  8016b8:	6a 08                	push   $0x8
  8016ba:	e8 45 ff ff ff       	call   801604 <syscall>
  8016bf:	83 c4 18             	add    $0x18,%esp
}
  8016c2:	c9                   	leave  
  8016c3:	c3                   	ret    

008016c4 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8016c4:	55                   	push   %ebp
  8016c5:	89 e5                	mov    %esp,%ebp
  8016c7:	56                   	push   %esi
  8016c8:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8016c9:	8b 75 18             	mov    0x18(%ebp),%esi
  8016cc:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8016cf:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8016d2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d8:	56                   	push   %esi
  8016d9:	53                   	push   %ebx
  8016da:	51                   	push   %ecx
  8016db:	52                   	push   %edx
  8016dc:	50                   	push   %eax
  8016dd:	6a 09                	push   $0x9
  8016df:	e8 20 ff ff ff       	call   801604 <syscall>
  8016e4:	83 c4 18             	add    $0x18,%esp
}
  8016e7:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8016ea:	5b                   	pop    %ebx
  8016eb:	5e                   	pop    %esi
  8016ec:	5d                   	pop    %ebp
  8016ed:	c3                   	ret    

008016ee <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8016ee:	55                   	push   %ebp
  8016ef:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8016f1:	6a 00                	push   $0x0
  8016f3:	6a 00                	push   $0x0
  8016f5:	6a 00                	push   $0x0
  8016f7:	6a 00                	push   $0x0
  8016f9:	ff 75 08             	pushl  0x8(%ebp)
  8016fc:	6a 0a                	push   $0xa
  8016fe:	e8 01 ff ff ff       	call   801604 <syscall>
  801703:	83 c4 18             	add    $0x18,%esp
}
  801706:	c9                   	leave  
  801707:	c3                   	ret    

00801708 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801708:	55                   	push   %ebp
  801709:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80170b:	6a 00                	push   $0x0
  80170d:	6a 00                	push   $0x0
  80170f:	6a 00                	push   $0x0
  801711:	ff 75 0c             	pushl  0xc(%ebp)
  801714:	ff 75 08             	pushl  0x8(%ebp)
  801717:	6a 0b                	push   $0xb
  801719:	e8 e6 fe ff ff       	call   801604 <syscall>
  80171e:	83 c4 18             	add    $0x18,%esp
}
  801721:	c9                   	leave  
  801722:	c3                   	ret    

00801723 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801723:	55                   	push   %ebp
  801724:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801726:	6a 00                	push   $0x0
  801728:	6a 00                	push   $0x0
  80172a:	6a 00                	push   $0x0
  80172c:	6a 00                	push   $0x0
  80172e:	6a 00                	push   $0x0
  801730:	6a 0c                	push   $0xc
  801732:	e8 cd fe ff ff       	call   801604 <syscall>
  801737:	83 c4 18             	add    $0x18,%esp
}
  80173a:	c9                   	leave  
  80173b:	c3                   	ret    

0080173c <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80173c:	55                   	push   %ebp
  80173d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80173f:	6a 00                	push   $0x0
  801741:	6a 00                	push   $0x0
  801743:	6a 00                	push   $0x0
  801745:	6a 00                	push   $0x0
  801747:	6a 00                	push   $0x0
  801749:	6a 0d                	push   $0xd
  80174b:	e8 b4 fe ff ff       	call   801604 <syscall>
  801750:	83 c4 18             	add    $0x18,%esp
}
  801753:	c9                   	leave  
  801754:	c3                   	ret    

00801755 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801755:	55                   	push   %ebp
  801756:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801758:	6a 00                	push   $0x0
  80175a:	6a 00                	push   $0x0
  80175c:	6a 00                	push   $0x0
  80175e:	6a 00                	push   $0x0
  801760:	6a 00                	push   $0x0
  801762:	6a 0e                	push   $0xe
  801764:	e8 9b fe ff ff       	call   801604 <syscall>
  801769:	83 c4 18             	add    $0x18,%esp
}
  80176c:	c9                   	leave  
  80176d:	c3                   	ret    

0080176e <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80176e:	55                   	push   %ebp
  80176f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801771:	6a 00                	push   $0x0
  801773:	6a 00                	push   $0x0
  801775:	6a 00                	push   $0x0
  801777:	6a 00                	push   $0x0
  801779:	6a 00                	push   $0x0
  80177b:	6a 0f                	push   $0xf
  80177d:	e8 82 fe ff ff       	call   801604 <syscall>
  801782:	83 c4 18             	add    $0x18,%esp
}
  801785:	c9                   	leave  
  801786:	c3                   	ret    

00801787 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801787:	55                   	push   %ebp
  801788:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80178a:	6a 00                	push   $0x0
  80178c:	6a 00                	push   $0x0
  80178e:	6a 00                	push   $0x0
  801790:	6a 00                	push   $0x0
  801792:	ff 75 08             	pushl  0x8(%ebp)
  801795:	6a 10                	push   $0x10
  801797:	e8 68 fe ff ff       	call   801604 <syscall>
  80179c:	83 c4 18             	add    $0x18,%esp
}
  80179f:	c9                   	leave  
  8017a0:	c3                   	ret    

008017a1 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8017a1:	55                   	push   %ebp
  8017a2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8017a4:	6a 00                	push   $0x0
  8017a6:	6a 00                	push   $0x0
  8017a8:	6a 00                	push   $0x0
  8017aa:	6a 00                	push   $0x0
  8017ac:	6a 00                	push   $0x0
  8017ae:	6a 11                	push   $0x11
  8017b0:	e8 4f fe ff ff       	call   801604 <syscall>
  8017b5:	83 c4 18             	add    $0x18,%esp
}
  8017b8:	90                   	nop
  8017b9:	c9                   	leave  
  8017ba:	c3                   	ret    

008017bb <sys_cputc>:

void
sys_cputc(const char c)
{
  8017bb:	55                   	push   %ebp
  8017bc:	89 e5                	mov    %esp,%ebp
  8017be:	83 ec 04             	sub    $0x4,%esp
  8017c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c4:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8017c7:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8017cb:	6a 00                	push   $0x0
  8017cd:	6a 00                	push   $0x0
  8017cf:	6a 00                	push   $0x0
  8017d1:	6a 00                	push   $0x0
  8017d3:	50                   	push   %eax
  8017d4:	6a 01                	push   $0x1
  8017d6:	e8 29 fe ff ff       	call   801604 <syscall>
  8017db:	83 c4 18             	add    $0x18,%esp
}
  8017de:	90                   	nop
  8017df:	c9                   	leave  
  8017e0:	c3                   	ret    

008017e1 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8017e1:	55                   	push   %ebp
  8017e2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8017e4:	6a 00                	push   $0x0
  8017e6:	6a 00                	push   $0x0
  8017e8:	6a 00                	push   $0x0
  8017ea:	6a 00                	push   $0x0
  8017ec:	6a 00                	push   $0x0
  8017ee:	6a 14                	push   $0x14
  8017f0:	e8 0f fe ff ff       	call   801604 <syscall>
  8017f5:	83 c4 18             	add    $0x18,%esp
}
  8017f8:	90                   	nop
  8017f9:	c9                   	leave  
  8017fa:	c3                   	ret    

008017fb <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8017fb:	55                   	push   %ebp
  8017fc:	89 e5                	mov    %esp,%ebp
  8017fe:	83 ec 04             	sub    $0x4,%esp
  801801:	8b 45 10             	mov    0x10(%ebp),%eax
  801804:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801807:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80180a:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80180e:	8b 45 08             	mov    0x8(%ebp),%eax
  801811:	6a 00                	push   $0x0
  801813:	51                   	push   %ecx
  801814:	52                   	push   %edx
  801815:	ff 75 0c             	pushl  0xc(%ebp)
  801818:	50                   	push   %eax
  801819:	6a 15                	push   $0x15
  80181b:	e8 e4 fd ff ff       	call   801604 <syscall>
  801820:	83 c4 18             	add    $0x18,%esp
}
  801823:	c9                   	leave  
  801824:	c3                   	ret    

00801825 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801825:	55                   	push   %ebp
  801826:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801828:	8b 55 10             	mov    0x10(%ebp),%edx
  80182b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80182e:	6a 00                	push   $0x0
  801830:	6a 00                	push   $0x0
  801832:	52                   	push   %edx
  801833:	50                   	push   %eax
  801834:	ff 75 08             	pushl  0x8(%ebp)
  801837:	6a 16                	push   $0x16
  801839:	e8 c6 fd ff ff       	call   801604 <syscall>
  80183e:	83 c4 18             	add    $0x18,%esp
}
  801841:	c9                   	leave  
  801842:	c3                   	ret    

00801843 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801843:	55                   	push   %ebp
  801844:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801846:	8b 55 0c             	mov    0xc(%ebp),%edx
  801849:	8b 45 08             	mov    0x8(%ebp),%eax
  80184c:	6a 00                	push   $0x0
  80184e:	6a 00                	push   $0x0
  801850:	6a 00                	push   $0x0
  801852:	52                   	push   %edx
  801853:	50                   	push   %eax
  801854:	6a 17                	push   $0x17
  801856:	e8 a9 fd ff ff       	call   801604 <syscall>
  80185b:	83 c4 18             	add    $0x18,%esp
}
  80185e:	c9                   	leave  
  80185f:	c3                   	ret    

00801860 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801860:	55                   	push   %ebp
  801861:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801863:	8b 55 0c             	mov    0xc(%ebp),%edx
  801866:	8b 45 08             	mov    0x8(%ebp),%eax
  801869:	6a 00                	push   $0x0
  80186b:	6a 00                	push   $0x0
  80186d:	6a 00                	push   $0x0
  80186f:	52                   	push   %edx
  801870:	50                   	push   %eax
  801871:	6a 18                	push   $0x18
  801873:	e8 8c fd ff ff       	call   801604 <syscall>
  801878:	83 c4 18             	add    $0x18,%esp
}
  80187b:	c9                   	leave  
  80187c:	c3                   	ret    

0080187d <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80187d:	55                   	push   %ebp
  80187e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801880:	8b 45 08             	mov    0x8(%ebp),%eax
  801883:	6a 00                	push   $0x0
  801885:	ff 75 14             	pushl  0x14(%ebp)
  801888:	ff 75 10             	pushl  0x10(%ebp)
  80188b:	ff 75 0c             	pushl  0xc(%ebp)
  80188e:	50                   	push   %eax
  80188f:	6a 19                	push   $0x19
  801891:	e8 6e fd ff ff       	call   801604 <syscall>
  801896:	83 c4 18             	add    $0x18,%esp
}
  801899:	c9                   	leave  
  80189a:	c3                   	ret    

0080189b <sys_run_env>:

void sys_run_env(int32 envId)
{
  80189b:	55                   	push   %ebp
  80189c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80189e:	8b 45 08             	mov    0x8(%ebp),%eax
  8018a1:	6a 00                	push   $0x0
  8018a3:	6a 00                	push   $0x0
  8018a5:	6a 00                	push   $0x0
  8018a7:	6a 00                	push   $0x0
  8018a9:	50                   	push   %eax
  8018aa:	6a 1a                	push   $0x1a
  8018ac:	e8 53 fd ff ff       	call   801604 <syscall>
  8018b1:	83 c4 18             	add    $0x18,%esp
}
  8018b4:	90                   	nop
  8018b5:	c9                   	leave  
  8018b6:	c3                   	ret    

008018b7 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8018b7:	55                   	push   %ebp
  8018b8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8018ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8018bd:	6a 00                	push   $0x0
  8018bf:	6a 00                	push   $0x0
  8018c1:	6a 00                	push   $0x0
  8018c3:	6a 00                	push   $0x0
  8018c5:	50                   	push   %eax
  8018c6:	6a 1b                	push   $0x1b
  8018c8:	e8 37 fd ff ff       	call   801604 <syscall>
  8018cd:	83 c4 18             	add    $0x18,%esp
}
  8018d0:	c9                   	leave  
  8018d1:	c3                   	ret    

008018d2 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8018d2:	55                   	push   %ebp
  8018d3:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8018d5:	6a 00                	push   $0x0
  8018d7:	6a 00                	push   $0x0
  8018d9:	6a 00                	push   $0x0
  8018db:	6a 00                	push   $0x0
  8018dd:	6a 00                	push   $0x0
  8018df:	6a 05                	push   $0x5
  8018e1:	e8 1e fd ff ff       	call   801604 <syscall>
  8018e6:	83 c4 18             	add    $0x18,%esp
}
  8018e9:	c9                   	leave  
  8018ea:	c3                   	ret    

008018eb <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8018eb:	55                   	push   %ebp
  8018ec:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8018ee:	6a 00                	push   $0x0
  8018f0:	6a 00                	push   $0x0
  8018f2:	6a 00                	push   $0x0
  8018f4:	6a 00                	push   $0x0
  8018f6:	6a 00                	push   $0x0
  8018f8:	6a 06                	push   $0x6
  8018fa:	e8 05 fd ff ff       	call   801604 <syscall>
  8018ff:	83 c4 18             	add    $0x18,%esp
}
  801902:	c9                   	leave  
  801903:	c3                   	ret    

00801904 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801904:	55                   	push   %ebp
  801905:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801907:	6a 00                	push   $0x0
  801909:	6a 00                	push   $0x0
  80190b:	6a 00                	push   $0x0
  80190d:	6a 00                	push   $0x0
  80190f:	6a 00                	push   $0x0
  801911:	6a 07                	push   $0x7
  801913:	e8 ec fc ff ff       	call   801604 <syscall>
  801918:	83 c4 18             	add    $0x18,%esp
}
  80191b:	c9                   	leave  
  80191c:	c3                   	ret    

0080191d <sys_exit_env>:


void sys_exit_env(void)
{
  80191d:	55                   	push   %ebp
  80191e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801920:	6a 00                	push   $0x0
  801922:	6a 00                	push   $0x0
  801924:	6a 00                	push   $0x0
  801926:	6a 00                	push   $0x0
  801928:	6a 00                	push   $0x0
  80192a:	6a 1c                	push   $0x1c
  80192c:	e8 d3 fc ff ff       	call   801604 <syscall>
  801931:	83 c4 18             	add    $0x18,%esp
}
  801934:	90                   	nop
  801935:	c9                   	leave  
  801936:	c3                   	ret    

00801937 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801937:	55                   	push   %ebp
  801938:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80193a:	6a 00                	push   $0x0
  80193c:	6a 00                	push   $0x0
  80193e:	ff 75 10             	pushl  0x10(%ebp)
  801941:	ff 75 0c             	pushl  0xc(%ebp)
  801944:	ff 75 08             	pushl  0x8(%ebp)
  801947:	6a 13                	push   $0x13
  801949:	e8 b6 fc ff ff       	call   801604 <syscall>
  80194e:	83 c4 18             	add    $0x18,%esp
	return ;
  801951:	90                   	nop
}
  801952:	c9                   	leave  
  801953:	c3                   	ret    

00801954 <sys_rcr2>:
uint32 sys_rcr2()
{
  801954:	55                   	push   %ebp
  801955:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801957:	6a 00                	push   $0x0
  801959:	6a 00                	push   $0x0
  80195b:	6a 00                	push   $0x0
  80195d:	6a 00                	push   $0x0
  80195f:	6a 00                	push   $0x0
  801961:	6a 1e                	push   $0x1e
  801963:	e8 9c fc ff ff       	call   801604 <syscall>
  801968:	83 c4 18             	add    $0x18,%esp
}
  80196b:	c9                   	leave  
  80196c:	c3                   	ret    

0080196d <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80196d:	55                   	push   %ebp
  80196e:	89 e5                	mov    %esp,%ebp
  801970:	83 ec 04             	sub    $0x4,%esp
  801973:	8b 45 08             	mov    0x8(%ebp),%eax
  801976:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801979:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80197d:	6a 00                	push   $0x0
  80197f:	6a 00                	push   $0x0
  801981:	6a 00                	push   $0x0
  801983:	6a 00                	push   $0x0
  801985:	50                   	push   %eax
  801986:	6a 1f                	push   $0x1f
  801988:	e8 77 fc ff ff       	call   801604 <syscall>
  80198d:	83 c4 18             	add    $0x18,%esp
	return ;
  801990:	90                   	nop
}
  801991:	c9                   	leave  
  801992:	c3                   	ret    

00801993 <rsttst>:
void rsttst()
{
  801993:	55                   	push   %ebp
  801994:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801996:	6a 00                	push   $0x0
  801998:	6a 00                	push   $0x0
  80199a:	6a 00                	push   $0x0
  80199c:	6a 00                	push   $0x0
  80199e:	6a 00                	push   $0x0
  8019a0:	6a 21                	push   $0x21
  8019a2:	e8 5d fc ff ff       	call   801604 <syscall>
  8019a7:	83 c4 18             	add    $0x18,%esp
	return ;
  8019aa:	90                   	nop
}
  8019ab:	c9                   	leave  
  8019ac:	c3                   	ret    

008019ad <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8019ad:	55                   	push   %ebp
  8019ae:	89 e5                	mov    %esp,%ebp
  8019b0:	83 ec 04             	sub    $0x4,%esp
  8019b3:	8b 45 14             	mov    0x14(%ebp),%eax
  8019b6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8019b9:	8b 55 18             	mov    0x18(%ebp),%edx
  8019bc:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8019c0:	52                   	push   %edx
  8019c1:	50                   	push   %eax
  8019c2:	ff 75 10             	pushl  0x10(%ebp)
  8019c5:	ff 75 0c             	pushl  0xc(%ebp)
  8019c8:	ff 75 08             	pushl  0x8(%ebp)
  8019cb:	6a 20                	push   $0x20
  8019cd:	e8 32 fc ff ff       	call   801604 <syscall>
  8019d2:	83 c4 18             	add    $0x18,%esp
	return ;
  8019d5:	90                   	nop
}
  8019d6:	c9                   	leave  
  8019d7:	c3                   	ret    

008019d8 <chktst>:
void chktst(uint32 n)
{
  8019d8:	55                   	push   %ebp
  8019d9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8019db:	6a 00                	push   $0x0
  8019dd:	6a 00                	push   $0x0
  8019df:	6a 00                	push   $0x0
  8019e1:	6a 00                	push   $0x0
  8019e3:	ff 75 08             	pushl  0x8(%ebp)
  8019e6:	6a 22                	push   $0x22
  8019e8:	e8 17 fc ff ff       	call   801604 <syscall>
  8019ed:	83 c4 18             	add    $0x18,%esp
	return ;
  8019f0:	90                   	nop
}
  8019f1:	c9                   	leave  
  8019f2:	c3                   	ret    

008019f3 <inctst>:

void inctst()
{
  8019f3:	55                   	push   %ebp
  8019f4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8019f6:	6a 00                	push   $0x0
  8019f8:	6a 00                	push   $0x0
  8019fa:	6a 00                	push   $0x0
  8019fc:	6a 00                	push   $0x0
  8019fe:	6a 00                	push   $0x0
  801a00:	6a 23                	push   $0x23
  801a02:	e8 fd fb ff ff       	call   801604 <syscall>
  801a07:	83 c4 18             	add    $0x18,%esp
	return ;
  801a0a:	90                   	nop
}
  801a0b:	c9                   	leave  
  801a0c:	c3                   	ret    

00801a0d <gettst>:
uint32 gettst()
{
  801a0d:	55                   	push   %ebp
  801a0e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801a10:	6a 00                	push   $0x0
  801a12:	6a 00                	push   $0x0
  801a14:	6a 00                	push   $0x0
  801a16:	6a 00                	push   $0x0
  801a18:	6a 00                	push   $0x0
  801a1a:	6a 24                	push   $0x24
  801a1c:	e8 e3 fb ff ff       	call   801604 <syscall>
  801a21:	83 c4 18             	add    $0x18,%esp
}
  801a24:	c9                   	leave  
  801a25:	c3                   	ret    

00801a26 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801a26:	55                   	push   %ebp
  801a27:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801a29:	6a 00                	push   $0x0
  801a2b:	6a 00                	push   $0x0
  801a2d:	6a 00                	push   $0x0
  801a2f:	6a 00                	push   $0x0
  801a31:	6a 00                	push   $0x0
  801a33:	6a 25                	push   $0x25
  801a35:	e8 ca fb ff ff       	call   801604 <syscall>
  801a3a:	83 c4 18             	add    $0x18,%esp
  801a3d:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801a42:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801a47:	c9                   	leave  
  801a48:	c3                   	ret    

00801a49 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801a49:	55                   	push   %ebp
  801a4a:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801a4c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a4f:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801a54:	6a 00                	push   $0x0
  801a56:	6a 00                	push   $0x0
  801a58:	6a 00                	push   $0x0
  801a5a:	6a 00                	push   $0x0
  801a5c:	ff 75 08             	pushl  0x8(%ebp)
  801a5f:	6a 26                	push   $0x26
  801a61:	e8 9e fb ff ff       	call   801604 <syscall>
  801a66:	83 c4 18             	add    $0x18,%esp
	return ;
  801a69:	90                   	nop
}
  801a6a:	c9                   	leave  
  801a6b:	c3                   	ret    

00801a6c <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801a6c:	55                   	push   %ebp
  801a6d:	89 e5                	mov    %esp,%ebp
  801a6f:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801a70:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801a73:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801a76:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a79:	8b 45 08             	mov    0x8(%ebp),%eax
  801a7c:	6a 00                	push   $0x0
  801a7e:	53                   	push   %ebx
  801a7f:	51                   	push   %ecx
  801a80:	52                   	push   %edx
  801a81:	50                   	push   %eax
  801a82:	6a 27                	push   $0x27
  801a84:	e8 7b fb ff ff       	call   801604 <syscall>
  801a89:	83 c4 18             	add    $0x18,%esp
}
  801a8c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801a8f:	c9                   	leave  
  801a90:	c3                   	ret    

00801a91 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801a91:	55                   	push   %ebp
  801a92:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801a94:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a97:	8b 45 08             	mov    0x8(%ebp),%eax
  801a9a:	6a 00                	push   $0x0
  801a9c:	6a 00                	push   $0x0
  801a9e:	6a 00                	push   $0x0
  801aa0:	52                   	push   %edx
  801aa1:	50                   	push   %eax
  801aa2:	6a 28                	push   $0x28
  801aa4:	e8 5b fb ff ff       	call   801604 <syscall>
  801aa9:	83 c4 18             	add    $0x18,%esp
}
  801aac:	c9                   	leave  
  801aad:	c3                   	ret    

00801aae <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801aae:	55                   	push   %ebp
  801aaf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801ab1:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801ab4:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ab7:	8b 45 08             	mov    0x8(%ebp),%eax
  801aba:	6a 00                	push   $0x0
  801abc:	51                   	push   %ecx
  801abd:	ff 75 10             	pushl  0x10(%ebp)
  801ac0:	52                   	push   %edx
  801ac1:	50                   	push   %eax
  801ac2:	6a 29                	push   $0x29
  801ac4:	e8 3b fb ff ff       	call   801604 <syscall>
  801ac9:	83 c4 18             	add    $0x18,%esp
}
  801acc:	c9                   	leave  
  801acd:	c3                   	ret    

00801ace <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801ace:	55                   	push   %ebp
  801acf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801ad1:	6a 00                	push   $0x0
  801ad3:	6a 00                	push   $0x0
  801ad5:	ff 75 10             	pushl  0x10(%ebp)
  801ad8:	ff 75 0c             	pushl  0xc(%ebp)
  801adb:	ff 75 08             	pushl  0x8(%ebp)
  801ade:	6a 12                	push   $0x12
  801ae0:	e8 1f fb ff ff       	call   801604 <syscall>
  801ae5:	83 c4 18             	add    $0x18,%esp
	return ;
  801ae8:	90                   	nop
}
  801ae9:	c9                   	leave  
  801aea:	c3                   	ret    

00801aeb <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801aeb:	55                   	push   %ebp
  801aec:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801aee:	8b 55 0c             	mov    0xc(%ebp),%edx
  801af1:	8b 45 08             	mov    0x8(%ebp),%eax
  801af4:	6a 00                	push   $0x0
  801af6:	6a 00                	push   $0x0
  801af8:	6a 00                	push   $0x0
  801afa:	52                   	push   %edx
  801afb:	50                   	push   %eax
  801afc:	6a 2a                	push   $0x2a
  801afe:	e8 01 fb ff ff       	call   801604 <syscall>
  801b03:	83 c4 18             	add    $0x18,%esp
	return;
  801b06:	90                   	nop
}
  801b07:	c9                   	leave  
  801b08:	c3                   	ret    

00801b09 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801b09:	55                   	push   %ebp
  801b0a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801b0c:	6a 00                	push   $0x0
  801b0e:	6a 00                	push   $0x0
  801b10:	6a 00                	push   $0x0
  801b12:	6a 00                	push   $0x0
  801b14:	6a 00                	push   $0x0
  801b16:	6a 2b                	push   $0x2b
  801b18:	e8 e7 fa ff ff       	call   801604 <syscall>
  801b1d:	83 c4 18             	add    $0x18,%esp
}
  801b20:	c9                   	leave  
  801b21:	c3                   	ret    

00801b22 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801b22:	55                   	push   %ebp
  801b23:	89 e5                	mov    %esp,%ebp
  801b25:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801b28:	83 ec 04             	sub    $0x4,%esp
  801b2b:	68 08 26 80 00       	push   $0x802608
  801b30:	68 0a 01 00 00       	push   $0x10a
  801b35:	68 18 26 80 00       	push   $0x802618
  801b3a:	e8 12 e9 ff ff       	call   800451 <_panic>

00801b3f <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801b3f:	55                   	push   %ebp
  801b40:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801b42:	6a 00                	push   $0x0
  801b44:	6a 00                	push   $0x0
  801b46:	6a 00                	push   $0x0
  801b48:	ff 75 0c             	pushl  0xc(%ebp)
  801b4b:	ff 75 08             	pushl  0x8(%ebp)
  801b4e:	6a 33                	push   $0x33
  801b50:	e8 af fa ff ff       	call   801604 <syscall>
  801b55:	83 c4 18             	add    $0x18,%esp
	return;
  801b58:	90                   	nop
}
  801b59:	c9                   	leave  
  801b5a:	c3                   	ret    

00801b5b <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801b5b:	55                   	push   %ebp
  801b5c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801b5e:	6a 00                	push   $0x0
  801b60:	6a 00                	push   $0x0
  801b62:	6a 00                	push   $0x0
  801b64:	ff 75 0c             	pushl  0xc(%ebp)
  801b67:	ff 75 08             	pushl  0x8(%ebp)
  801b6a:	6a 34                	push   $0x34
  801b6c:	e8 93 fa ff ff       	call   801604 <syscall>
  801b71:	83 c4 18             	add    $0x18,%esp
	return ;
  801b74:	90                   	nop
}
  801b75:	c9                   	leave  
  801b76:	c3                   	ret    

00801b77 <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  801b77:	55                   	push   %ebp
  801b78:	89 e5                	mov    %esp,%ebp
  801b7a:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  801b7d:	8b 55 08             	mov    0x8(%ebp),%edx
  801b80:	89 d0                	mov    %edx,%eax
  801b82:	c1 e0 02             	shl    $0x2,%eax
  801b85:	01 d0                	add    %edx,%eax
  801b87:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b8e:	01 d0                	add    %edx,%eax
  801b90:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b97:	01 d0                	add    %edx,%eax
  801b99:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ba0:	01 d0                	add    %edx,%eax
  801ba2:	c1 e0 04             	shl    $0x4,%eax
  801ba5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  801ba8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801baf:	0f 31                	rdtsc  
  801bb1:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801bb4:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801bb7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801bba:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801bbd:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801bc0:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801bc3:	eb 46                	jmp    801c0b <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801bc5:	0f 31                	rdtsc  
  801bc7:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801bca:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801bcd:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801bd0:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801bd3:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801bd6:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  801bd9:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801bdc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801bdf:	29 c2                	sub    %eax,%edx
  801be1:	89 d0                	mov    %edx,%eax
  801be3:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  801be6:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801be9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801bec:	89 d1                	mov    %edx,%ecx
  801bee:	29 c1                	sub    %eax,%ecx
  801bf0:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801bf3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801bf6:	39 c2                	cmp    %eax,%edx
  801bf8:	0f 97 c0             	seta   %al
  801bfb:	0f b6 c0             	movzbl %al,%eax
  801bfe:	29 c1                	sub    %eax,%ecx
  801c00:	89 c8                	mov    %ecx,%eax
  801c02:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  801c05:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c08:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801c0b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c0e:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801c11:	72 b2                	jb     801bc5 <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  801c13:	90                   	nop
  801c14:	c9                   	leave  
  801c15:	c3                   	ret    

00801c16 <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  801c16:	55                   	push   %ebp
  801c17:	89 e5                	mov    %esp,%ebp
  801c19:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  801c1c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  801c23:	eb 03                	jmp    801c28 <busy_wait+0x12>
  801c25:	ff 45 fc             	incl   -0x4(%ebp)
  801c28:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c2b:	3b 45 08             	cmp    0x8(%ebp),%eax
  801c2e:	72 f5                	jb     801c25 <busy_wait+0xf>
	return i;
  801c30:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801c33:	c9                   	leave  
  801c34:	c3                   	ret    
  801c35:	66 90                	xchg   %ax,%ax
  801c37:	90                   	nop

00801c38 <__udivdi3>:
  801c38:	55                   	push   %ebp
  801c39:	57                   	push   %edi
  801c3a:	56                   	push   %esi
  801c3b:	53                   	push   %ebx
  801c3c:	83 ec 1c             	sub    $0x1c,%esp
  801c3f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801c43:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801c47:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801c4b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801c4f:	89 ca                	mov    %ecx,%edx
  801c51:	89 f8                	mov    %edi,%eax
  801c53:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801c57:	85 f6                	test   %esi,%esi
  801c59:	75 2d                	jne    801c88 <__udivdi3+0x50>
  801c5b:	39 cf                	cmp    %ecx,%edi
  801c5d:	77 65                	ja     801cc4 <__udivdi3+0x8c>
  801c5f:	89 fd                	mov    %edi,%ebp
  801c61:	85 ff                	test   %edi,%edi
  801c63:	75 0b                	jne    801c70 <__udivdi3+0x38>
  801c65:	b8 01 00 00 00       	mov    $0x1,%eax
  801c6a:	31 d2                	xor    %edx,%edx
  801c6c:	f7 f7                	div    %edi
  801c6e:	89 c5                	mov    %eax,%ebp
  801c70:	31 d2                	xor    %edx,%edx
  801c72:	89 c8                	mov    %ecx,%eax
  801c74:	f7 f5                	div    %ebp
  801c76:	89 c1                	mov    %eax,%ecx
  801c78:	89 d8                	mov    %ebx,%eax
  801c7a:	f7 f5                	div    %ebp
  801c7c:	89 cf                	mov    %ecx,%edi
  801c7e:	89 fa                	mov    %edi,%edx
  801c80:	83 c4 1c             	add    $0x1c,%esp
  801c83:	5b                   	pop    %ebx
  801c84:	5e                   	pop    %esi
  801c85:	5f                   	pop    %edi
  801c86:	5d                   	pop    %ebp
  801c87:	c3                   	ret    
  801c88:	39 ce                	cmp    %ecx,%esi
  801c8a:	77 28                	ja     801cb4 <__udivdi3+0x7c>
  801c8c:	0f bd fe             	bsr    %esi,%edi
  801c8f:	83 f7 1f             	xor    $0x1f,%edi
  801c92:	75 40                	jne    801cd4 <__udivdi3+0x9c>
  801c94:	39 ce                	cmp    %ecx,%esi
  801c96:	72 0a                	jb     801ca2 <__udivdi3+0x6a>
  801c98:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801c9c:	0f 87 9e 00 00 00    	ja     801d40 <__udivdi3+0x108>
  801ca2:	b8 01 00 00 00       	mov    $0x1,%eax
  801ca7:	89 fa                	mov    %edi,%edx
  801ca9:	83 c4 1c             	add    $0x1c,%esp
  801cac:	5b                   	pop    %ebx
  801cad:	5e                   	pop    %esi
  801cae:	5f                   	pop    %edi
  801caf:	5d                   	pop    %ebp
  801cb0:	c3                   	ret    
  801cb1:	8d 76 00             	lea    0x0(%esi),%esi
  801cb4:	31 ff                	xor    %edi,%edi
  801cb6:	31 c0                	xor    %eax,%eax
  801cb8:	89 fa                	mov    %edi,%edx
  801cba:	83 c4 1c             	add    $0x1c,%esp
  801cbd:	5b                   	pop    %ebx
  801cbe:	5e                   	pop    %esi
  801cbf:	5f                   	pop    %edi
  801cc0:	5d                   	pop    %ebp
  801cc1:	c3                   	ret    
  801cc2:	66 90                	xchg   %ax,%ax
  801cc4:	89 d8                	mov    %ebx,%eax
  801cc6:	f7 f7                	div    %edi
  801cc8:	31 ff                	xor    %edi,%edi
  801cca:	89 fa                	mov    %edi,%edx
  801ccc:	83 c4 1c             	add    $0x1c,%esp
  801ccf:	5b                   	pop    %ebx
  801cd0:	5e                   	pop    %esi
  801cd1:	5f                   	pop    %edi
  801cd2:	5d                   	pop    %ebp
  801cd3:	c3                   	ret    
  801cd4:	bd 20 00 00 00       	mov    $0x20,%ebp
  801cd9:	89 eb                	mov    %ebp,%ebx
  801cdb:	29 fb                	sub    %edi,%ebx
  801cdd:	89 f9                	mov    %edi,%ecx
  801cdf:	d3 e6                	shl    %cl,%esi
  801ce1:	89 c5                	mov    %eax,%ebp
  801ce3:	88 d9                	mov    %bl,%cl
  801ce5:	d3 ed                	shr    %cl,%ebp
  801ce7:	89 e9                	mov    %ebp,%ecx
  801ce9:	09 f1                	or     %esi,%ecx
  801ceb:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801cef:	89 f9                	mov    %edi,%ecx
  801cf1:	d3 e0                	shl    %cl,%eax
  801cf3:	89 c5                	mov    %eax,%ebp
  801cf5:	89 d6                	mov    %edx,%esi
  801cf7:	88 d9                	mov    %bl,%cl
  801cf9:	d3 ee                	shr    %cl,%esi
  801cfb:	89 f9                	mov    %edi,%ecx
  801cfd:	d3 e2                	shl    %cl,%edx
  801cff:	8b 44 24 08          	mov    0x8(%esp),%eax
  801d03:	88 d9                	mov    %bl,%cl
  801d05:	d3 e8                	shr    %cl,%eax
  801d07:	09 c2                	or     %eax,%edx
  801d09:	89 d0                	mov    %edx,%eax
  801d0b:	89 f2                	mov    %esi,%edx
  801d0d:	f7 74 24 0c          	divl   0xc(%esp)
  801d11:	89 d6                	mov    %edx,%esi
  801d13:	89 c3                	mov    %eax,%ebx
  801d15:	f7 e5                	mul    %ebp
  801d17:	39 d6                	cmp    %edx,%esi
  801d19:	72 19                	jb     801d34 <__udivdi3+0xfc>
  801d1b:	74 0b                	je     801d28 <__udivdi3+0xf0>
  801d1d:	89 d8                	mov    %ebx,%eax
  801d1f:	31 ff                	xor    %edi,%edi
  801d21:	e9 58 ff ff ff       	jmp    801c7e <__udivdi3+0x46>
  801d26:	66 90                	xchg   %ax,%ax
  801d28:	8b 54 24 08          	mov    0x8(%esp),%edx
  801d2c:	89 f9                	mov    %edi,%ecx
  801d2e:	d3 e2                	shl    %cl,%edx
  801d30:	39 c2                	cmp    %eax,%edx
  801d32:	73 e9                	jae    801d1d <__udivdi3+0xe5>
  801d34:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801d37:	31 ff                	xor    %edi,%edi
  801d39:	e9 40 ff ff ff       	jmp    801c7e <__udivdi3+0x46>
  801d3e:	66 90                	xchg   %ax,%ax
  801d40:	31 c0                	xor    %eax,%eax
  801d42:	e9 37 ff ff ff       	jmp    801c7e <__udivdi3+0x46>
  801d47:	90                   	nop

00801d48 <__umoddi3>:
  801d48:	55                   	push   %ebp
  801d49:	57                   	push   %edi
  801d4a:	56                   	push   %esi
  801d4b:	53                   	push   %ebx
  801d4c:	83 ec 1c             	sub    $0x1c,%esp
  801d4f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801d53:	8b 74 24 34          	mov    0x34(%esp),%esi
  801d57:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801d5b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801d5f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801d63:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801d67:	89 f3                	mov    %esi,%ebx
  801d69:	89 fa                	mov    %edi,%edx
  801d6b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801d6f:	89 34 24             	mov    %esi,(%esp)
  801d72:	85 c0                	test   %eax,%eax
  801d74:	75 1a                	jne    801d90 <__umoddi3+0x48>
  801d76:	39 f7                	cmp    %esi,%edi
  801d78:	0f 86 a2 00 00 00    	jbe    801e20 <__umoddi3+0xd8>
  801d7e:	89 c8                	mov    %ecx,%eax
  801d80:	89 f2                	mov    %esi,%edx
  801d82:	f7 f7                	div    %edi
  801d84:	89 d0                	mov    %edx,%eax
  801d86:	31 d2                	xor    %edx,%edx
  801d88:	83 c4 1c             	add    $0x1c,%esp
  801d8b:	5b                   	pop    %ebx
  801d8c:	5e                   	pop    %esi
  801d8d:	5f                   	pop    %edi
  801d8e:	5d                   	pop    %ebp
  801d8f:	c3                   	ret    
  801d90:	39 f0                	cmp    %esi,%eax
  801d92:	0f 87 ac 00 00 00    	ja     801e44 <__umoddi3+0xfc>
  801d98:	0f bd e8             	bsr    %eax,%ebp
  801d9b:	83 f5 1f             	xor    $0x1f,%ebp
  801d9e:	0f 84 ac 00 00 00    	je     801e50 <__umoddi3+0x108>
  801da4:	bf 20 00 00 00       	mov    $0x20,%edi
  801da9:	29 ef                	sub    %ebp,%edi
  801dab:	89 fe                	mov    %edi,%esi
  801dad:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801db1:	89 e9                	mov    %ebp,%ecx
  801db3:	d3 e0                	shl    %cl,%eax
  801db5:	89 d7                	mov    %edx,%edi
  801db7:	89 f1                	mov    %esi,%ecx
  801db9:	d3 ef                	shr    %cl,%edi
  801dbb:	09 c7                	or     %eax,%edi
  801dbd:	89 e9                	mov    %ebp,%ecx
  801dbf:	d3 e2                	shl    %cl,%edx
  801dc1:	89 14 24             	mov    %edx,(%esp)
  801dc4:	89 d8                	mov    %ebx,%eax
  801dc6:	d3 e0                	shl    %cl,%eax
  801dc8:	89 c2                	mov    %eax,%edx
  801dca:	8b 44 24 08          	mov    0x8(%esp),%eax
  801dce:	d3 e0                	shl    %cl,%eax
  801dd0:	89 44 24 04          	mov    %eax,0x4(%esp)
  801dd4:	8b 44 24 08          	mov    0x8(%esp),%eax
  801dd8:	89 f1                	mov    %esi,%ecx
  801dda:	d3 e8                	shr    %cl,%eax
  801ddc:	09 d0                	or     %edx,%eax
  801dde:	d3 eb                	shr    %cl,%ebx
  801de0:	89 da                	mov    %ebx,%edx
  801de2:	f7 f7                	div    %edi
  801de4:	89 d3                	mov    %edx,%ebx
  801de6:	f7 24 24             	mull   (%esp)
  801de9:	89 c6                	mov    %eax,%esi
  801deb:	89 d1                	mov    %edx,%ecx
  801ded:	39 d3                	cmp    %edx,%ebx
  801def:	0f 82 87 00 00 00    	jb     801e7c <__umoddi3+0x134>
  801df5:	0f 84 91 00 00 00    	je     801e8c <__umoddi3+0x144>
  801dfb:	8b 54 24 04          	mov    0x4(%esp),%edx
  801dff:	29 f2                	sub    %esi,%edx
  801e01:	19 cb                	sbb    %ecx,%ebx
  801e03:	89 d8                	mov    %ebx,%eax
  801e05:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801e09:	d3 e0                	shl    %cl,%eax
  801e0b:	89 e9                	mov    %ebp,%ecx
  801e0d:	d3 ea                	shr    %cl,%edx
  801e0f:	09 d0                	or     %edx,%eax
  801e11:	89 e9                	mov    %ebp,%ecx
  801e13:	d3 eb                	shr    %cl,%ebx
  801e15:	89 da                	mov    %ebx,%edx
  801e17:	83 c4 1c             	add    $0x1c,%esp
  801e1a:	5b                   	pop    %ebx
  801e1b:	5e                   	pop    %esi
  801e1c:	5f                   	pop    %edi
  801e1d:	5d                   	pop    %ebp
  801e1e:	c3                   	ret    
  801e1f:	90                   	nop
  801e20:	89 fd                	mov    %edi,%ebp
  801e22:	85 ff                	test   %edi,%edi
  801e24:	75 0b                	jne    801e31 <__umoddi3+0xe9>
  801e26:	b8 01 00 00 00       	mov    $0x1,%eax
  801e2b:	31 d2                	xor    %edx,%edx
  801e2d:	f7 f7                	div    %edi
  801e2f:	89 c5                	mov    %eax,%ebp
  801e31:	89 f0                	mov    %esi,%eax
  801e33:	31 d2                	xor    %edx,%edx
  801e35:	f7 f5                	div    %ebp
  801e37:	89 c8                	mov    %ecx,%eax
  801e39:	f7 f5                	div    %ebp
  801e3b:	89 d0                	mov    %edx,%eax
  801e3d:	e9 44 ff ff ff       	jmp    801d86 <__umoddi3+0x3e>
  801e42:	66 90                	xchg   %ax,%ax
  801e44:	89 c8                	mov    %ecx,%eax
  801e46:	89 f2                	mov    %esi,%edx
  801e48:	83 c4 1c             	add    $0x1c,%esp
  801e4b:	5b                   	pop    %ebx
  801e4c:	5e                   	pop    %esi
  801e4d:	5f                   	pop    %edi
  801e4e:	5d                   	pop    %ebp
  801e4f:	c3                   	ret    
  801e50:	3b 04 24             	cmp    (%esp),%eax
  801e53:	72 06                	jb     801e5b <__umoddi3+0x113>
  801e55:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801e59:	77 0f                	ja     801e6a <__umoddi3+0x122>
  801e5b:	89 f2                	mov    %esi,%edx
  801e5d:	29 f9                	sub    %edi,%ecx
  801e5f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801e63:	89 14 24             	mov    %edx,(%esp)
  801e66:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801e6a:	8b 44 24 04          	mov    0x4(%esp),%eax
  801e6e:	8b 14 24             	mov    (%esp),%edx
  801e71:	83 c4 1c             	add    $0x1c,%esp
  801e74:	5b                   	pop    %ebx
  801e75:	5e                   	pop    %esi
  801e76:	5f                   	pop    %edi
  801e77:	5d                   	pop    %ebp
  801e78:	c3                   	ret    
  801e79:	8d 76 00             	lea    0x0(%esi),%esi
  801e7c:	2b 04 24             	sub    (%esp),%eax
  801e7f:	19 fa                	sbb    %edi,%edx
  801e81:	89 d1                	mov    %edx,%ecx
  801e83:	89 c6                	mov    %eax,%esi
  801e85:	e9 71 ff ff ff       	jmp    801dfb <__umoddi3+0xb3>
  801e8a:	66 90                	xchg   %ax,%ax
  801e8c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801e90:	72 ea                	jb     801e7c <__umoddi3+0x134>
  801e92:	89 d9                	mov    %ebx,%ecx
  801e94:	e9 62 ff ff ff       	jmp    801dfb <__umoddi3+0xb3>
