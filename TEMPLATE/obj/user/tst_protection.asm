
obj/user/tst_protection:     file format elf32-i386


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
  800031:	e8 bc 00 00 00       	call   8000f2 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#include <inc/lib.h>

void
_main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	83 ec 18             	sub    $0x18,%esp
	/*=================================================*/
	//Initial test to ensure it works on "PLACEMENT" not "REPLACEMENT"
#if USE_KHEAP
	{
		if (LIST_SIZE(&(myEnv->page_WS_active_list)) >= myEnv->page_WS_max_size)
  80003e:	a1 20 30 80 00       	mov    0x803020,%eax
  800043:	8b 90 90 00 00 00    	mov    0x90(%eax),%edx
  800049:	a1 20 30 80 00       	mov    0x803020,%eax
  80004e:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  800054:	39 c2                	cmp    %eax,%edx
  800056:	72 14                	jb     80006c <_main+0x34>
			panic("Please increase the WS size");
  800058:	83 ec 04             	sub    $0x4,%esp
  80005b:	68 00 1d 80 00       	push   $0x801d00
  800060:	6a 0b                	push   $0xb
  800062:	68 1c 1d 80 00       	push   $0x801d1c
  800067:	e8 02 03 00 00       	call   80036e <_panic>
#else
	panic("make sure to enable the kernel heap: USE_KHEAP=1");
#endif
	/*=================================================*/

	int numOfSlaves = 3;
  80006c:	c7 45 f0 03 00 00 00 	movl   $0x3,-0x10(%ebp)
	rsttst();
  800073:	e8 38 18 00 00       	call   8018b0 <rsttst>
	//[1] Run programs that allocate many shared variables
	for (int i = 0; i < numOfSlaves; ++i) {
  800078:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80007f:	eb 45                	jmp    8000c6 <_main+0x8e>
		int32 envId = sys_create_env("protection_slave1", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size), (myEnv->percentage_of_WS_pages_to_be_removed));
  800081:	a1 20 30 80 00       	mov    0x803020,%eax
  800086:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  80008c:	a1 20 30 80 00       	mov    0x803020,%eax
  800091:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  800097:	a1 20 30 80 00       	mov    0x803020,%eax
  80009c:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  8000a2:	51                   	push   %ecx
  8000a3:	52                   	push   %edx
  8000a4:	50                   	push   %eax
  8000a5:	68 32 1d 80 00       	push   $0x801d32
  8000aa:	e8 eb 16 00 00       	call   80179a <sys_create_env>
  8000af:	83 c4 10             	add    $0x10,%esp
  8000b2:	89 45 ec             	mov    %eax,-0x14(%ebp)
		sys_run_env(envId);
  8000b5:	83 ec 0c             	sub    $0xc,%esp
  8000b8:	ff 75 ec             	pushl  -0x14(%ebp)
  8000bb:	e8 f8 16 00 00       	call   8017b8 <sys_run_env>
  8000c0:	83 c4 10             	add    $0x10,%esp
	/*=================================================*/

	int numOfSlaves = 3;
	rsttst();
	//[1] Run programs that allocate many shared variables
	for (int i = 0; i < numOfSlaves; ++i) {
  8000c3:	ff 45 f4             	incl   -0xc(%ebp)
  8000c6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8000c9:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8000cc:	7c b3                	jl     800081 <_main+0x49>
		int32 envId = sys_create_env("protection_slave1", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size), (myEnv->percentage_of_WS_pages_to_be_removed));
		sys_run_env(envId);
	}

	while (gettst() != numOfSlaves) ;
  8000ce:	90                   	nop
  8000cf:	e8 56 18 00 00       	call   80192a <gettst>
  8000d4:	89 c2                	mov    %eax,%edx
  8000d6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8000d9:	39 c2                	cmp    %eax,%edx
  8000db:	75 f2                	jne    8000cf <_main+0x97>

	cprintf_colored(TEXT_light_green, "%~\nCongratulations... test protection is run successfully\n");
  8000dd:	83 ec 08             	sub    $0x8,%esp
  8000e0:	68 44 1d 80 00       	push   $0x801d44
  8000e5:	6a 0a                	push   $0xa
  8000e7:	e8 7d 05 00 00       	call   800669 <cprintf_colored>
  8000ec:	83 c4 10             	add    $0x10,%esp

}
  8000ef:	90                   	nop
  8000f0:	c9                   	leave  
  8000f1:	c3                   	ret    

008000f2 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8000f2:	55                   	push   %ebp
  8000f3:	89 e5                	mov    %esp,%ebp
  8000f5:	57                   	push   %edi
  8000f6:	56                   	push   %esi
  8000f7:	53                   	push   %ebx
  8000f8:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8000fe:	e8 05 17 00 00       	call   801808 <sys_getenvindex>
  800103:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800106:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800109:	89 d0                	mov    %edx,%eax
  80010b:	c1 e0 03             	shl    $0x3,%eax
  80010e:	01 d0                	add    %edx,%eax
  800110:	c1 e0 05             	shl    $0x5,%eax
  800113:	01 d0                	add    %edx,%eax
  800115:	c1 e0 04             	shl    $0x4,%eax
  800118:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80011d:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800122:	a1 20 30 80 00       	mov    0x803020,%eax
  800127:	8a 40 10             	mov    0x10(%eax),%al
  80012a:	84 c0                	test   %al,%al
  80012c:	74 0d                	je     80013b <libmain+0x49>
		binaryname = myEnv->prog_name;
  80012e:	a1 20 30 80 00       	mov    0x803020,%eax
  800133:	83 c0 10             	add    $0x10,%eax
  800136:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80013b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80013f:	7e 0a                	jle    80014b <libmain+0x59>
		binaryname = argv[0];
  800141:	8b 45 0c             	mov    0xc(%ebp),%eax
  800144:	8b 00                	mov    (%eax),%eax
  800146:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  80014b:	83 ec 08             	sub    $0x8,%esp
  80014e:	ff 75 0c             	pushl  0xc(%ebp)
  800151:	ff 75 08             	pushl  0x8(%ebp)
  800154:	e8 df fe ff ff       	call   800038 <_main>
  800159:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80015c:	a1 00 30 80 00       	mov    0x803000,%eax
  800161:	85 c0                	test   %eax,%eax
  800163:	0f 84 d3 01 00 00    	je     80033c <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800169:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80016f:	bb fb 1e 80 00       	mov    $0x801efb,%ebx
  800174:	ba 0e 00 00 00       	mov    $0xe,%edx
  800179:	89 c7                	mov    %eax,%edi
  80017b:	89 de                	mov    %ebx,%esi
  80017d:	89 d1                	mov    %edx,%ecx
  80017f:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800181:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800187:	b9 56 00 00 00       	mov    $0x56,%ecx
  80018c:	b0 00                	mov    $0x0,%al
  80018e:	89 d7                	mov    %edx,%edi
  800190:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800192:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800199:	8d 45 d8             	lea    -0x28(%ebp),%eax
  80019c:	83 ec 08             	sub    $0x8,%esp
  80019f:	50                   	push   %eax
  8001a0:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001a6:	50                   	push   %eax
  8001a7:	e8 5c 18 00 00       	call   801a08 <sys_utilities>
  8001ac:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001af:	e8 dc 13 00 00       	call   801590 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8001b4:	83 ec 0c             	sub    $0xc,%esp
  8001b7:	68 98 1d 80 00       	push   $0x801d98
  8001bc:	e8 7b 04 00 00       	call   80063c <cprintf>
  8001c1:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8001c4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001c7:	85 c0                	test   %eax,%eax
  8001c9:	74 58                	je     800223 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8001cb:	e8 56 18 00 00       	call   801a26 <sys_get_optimal_num_faults>
  8001d0:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8001d3:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001d9:	bb 5f 1f 80 00       	mov    $0x801f5f,%ebx
  8001de:	ba 11 00 00 00       	mov    $0x11,%edx
  8001e3:	89 c7                	mov    %eax,%edi
  8001e5:	89 de                	mov    %ebx,%esi
  8001e7:	89 d1                	mov    %edx,%ecx
  8001e9:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001eb:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8001ee:	b9 53 00 00 00       	mov    $0x53,%ecx
  8001f3:	b0 00                	mov    $0x0,%al
  8001f5:	89 d7                	mov    %edx,%edi
  8001f7:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8001f9:	83 ec 08             	sub    $0x8,%esp
  8001fc:	ff 75 dc             	pushl  -0x24(%ebp)
  8001ff:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800205:	50                   	push   %eax
  800206:	e8 fd 17 00 00       	call   801a08 <sys_utilities>
  80020b:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80020e:	83 ec 08             	sub    $0x8,%esp
  800211:	ff 75 dc             	pushl  -0x24(%ebp)
  800214:	68 c0 1d 80 00       	push   $0x801dc0
  800219:	e8 1e 04 00 00       	call   80063c <cprintf>
  80021e:	83 c4 10             	add    $0x10,%esp
  800221:	eb 59                	jmp    80027c <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800223:	a1 20 30 80 00       	mov    0x803020,%eax
  800228:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  80022e:	a1 20 30 80 00       	mov    0x803020,%eax
  800233:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800239:	83 ec 04             	sub    $0x4,%esp
  80023c:	52                   	push   %edx
  80023d:	50                   	push   %eax
  80023e:	68 e4 1d 80 00       	push   $0x801de4
  800243:	e8 f4 03 00 00       	call   80063c <cprintf>
  800248:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80024b:	a1 20 30 80 00       	mov    0x803020,%eax
  800250:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800256:	a1 20 30 80 00       	mov    0x803020,%eax
  80025b:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800261:	a1 20 30 80 00       	mov    0x803020,%eax
  800266:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  80026c:	51                   	push   %ecx
  80026d:	52                   	push   %edx
  80026e:	50                   	push   %eax
  80026f:	68 10 1e 80 00       	push   $0x801e10
  800274:	e8 c3 03 00 00       	call   80063c <cprintf>
  800279:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80027c:	a1 20 30 80 00       	mov    0x803020,%eax
  800281:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800287:	83 ec 08             	sub    $0x8,%esp
  80028a:	50                   	push   %eax
  80028b:	68 6d 1e 80 00       	push   $0x801e6d
  800290:	e8 a7 03 00 00       	call   80063c <cprintf>
  800295:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800298:	83 ec 0c             	sub    $0xc,%esp
  80029b:	68 86 1e 80 00       	push   $0x801e86
  8002a0:	e8 97 03 00 00       	call   80063c <cprintf>
  8002a5:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002a8:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8002af:	eb 28                	jmp    8002d9 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8002b1:	a1 20 30 80 00       	mov    0x803020,%eax
  8002b6:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8002b9:	81 c2 74 04 00 00    	add    $0x474,%edx
  8002bf:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8002c2:	83 ec 04             	sub    $0x4,%esp
  8002c5:	50                   	push   %eax
  8002c6:	ff 75 e4             	pushl  -0x1c(%ebp)
  8002c9:	68 a2 1e 80 00       	push   $0x801ea2
  8002ce:	e8 69 03 00 00       	call   80063c <cprintf>
  8002d3:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002d6:	ff 45 e4             	incl   -0x1c(%ebp)
  8002d9:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8002dd:	7e d2                	jle    8002b1 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8002df:	83 ec 0c             	sub    $0xc,%esp
  8002e2:	68 b1 1e 80 00       	push   $0x801eb1
  8002e7:	e8 50 03 00 00       	call   80063c <cprintf>
  8002ec:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8002ef:	a1 20 30 80 00       	mov    0x803020,%eax
  8002f4:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8002fa:	83 ec 08             	sub    $0x8,%esp
  8002fd:	50                   	push   %eax
  8002fe:	68 b8 1e 80 00       	push   $0x801eb8
  800303:	e8 34 03 00 00       	call   80063c <cprintf>
  800308:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80030b:	a1 20 30 80 00       	mov    0x803020,%eax
  800310:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800316:	83 ec 08             	sub    $0x8,%esp
  800319:	50                   	push   %eax
  80031a:	68 d8 1e 80 00       	push   $0x801ed8
  80031f:	e8 18 03 00 00       	call   80063c <cprintf>
  800324:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800327:	83 ec 0c             	sub    $0xc,%esp
  80032a:	68 98 1d 80 00       	push   $0x801d98
  80032f:	e8 08 03 00 00       	call   80063c <cprintf>
  800334:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800337:	e8 6e 12 00 00       	call   8015aa <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80033c:	e8 1f 00 00 00       	call   800360 <exit>
}
  800341:	90                   	nop
  800342:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800345:	5b                   	pop    %ebx
  800346:	5e                   	pop    %esi
  800347:	5f                   	pop    %edi
  800348:	5d                   	pop    %ebp
  800349:	c3                   	ret    

0080034a <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80034a:	55                   	push   %ebp
  80034b:	89 e5                	mov    %esp,%ebp
  80034d:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800350:	83 ec 0c             	sub    $0xc,%esp
  800353:	6a 00                	push   $0x0
  800355:	e8 7a 14 00 00       	call   8017d4 <sys_destroy_env>
  80035a:	83 c4 10             	add    $0x10,%esp
}
  80035d:	90                   	nop
  80035e:	c9                   	leave  
  80035f:	c3                   	ret    

00800360 <exit>:

void
exit(void)
{
  800360:	55                   	push   %ebp
  800361:	89 e5                	mov    %esp,%ebp
  800363:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800366:	e8 cf 14 00 00       	call   80183a <sys_exit_env>
}
  80036b:	90                   	nop
  80036c:	c9                   	leave  
  80036d:	c3                   	ret    

0080036e <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80036e:	55                   	push   %ebp
  80036f:	89 e5                	mov    %esp,%ebp
  800371:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800374:	8d 45 10             	lea    0x10(%ebp),%eax
  800377:	83 c0 04             	add    $0x4,%eax
  80037a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80037d:	a1 28 31 80 00       	mov    0x803128,%eax
  800382:	85 c0                	test   %eax,%eax
  800384:	74 16                	je     80039c <_panic+0x2e>
		cprintf("%s: ", argv0);
  800386:	a1 28 31 80 00       	mov    0x803128,%eax
  80038b:	83 ec 08             	sub    $0x8,%esp
  80038e:	50                   	push   %eax
  80038f:	68 c4 1f 80 00       	push   $0x801fc4
  800394:	e8 a3 02 00 00       	call   80063c <cprintf>
  800399:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80039c:	a1 04 30 80 00       	mov    0x803004,%eax
  8003a1:	83 ec 0c             	sub    $0xc,%esp
  8003a4:	ff 75 0c             	pushl  0xc(%ebp)
  8003a7:	ff 75 08             	pushl  0x8(%ebp)
  8003aa:	50                   	push   %eax
  8003ab:	68 cc 1f 80 00       	push   $0x801fcc
  8003b0:	6a 74                	push   $0x74
  8003b2:	e8 b2 02 00 00       	call   800669 <cprintf_colored>
  8003b7:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8003ba:	8b 45 10             	mov    0x10(%ebp),%eax
  8003bd:	83 ec 08             	sub    $0x8,%esp
  8003c0:	ff 75 f4             	pushl  -0xc(%ebp)
  8003c3:	50                   	push   %eax
  8003c4:	e8 04 02 00 00       	call   8005cd <vcprintf>
  8003c9:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8003cc:	83 ec 08             	sub    $0x8,%esp
  8003cf:	6a 00                	push   $0x0
  8003d1:	68 f4 1f 80 00       	push   $0x801ff4
  8003d6:	e8 f2 01 00 00       	call   8005cd <vcprintf>
  8003db:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8003de:	e8 7d ff ff ff       	call   800360 <exit>

	// should not return here
	while (1) ;
  8003e3:	eb fe                	jmp    8003e3 <_panic+0x75>

008003e5 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8003e5:	55                   	push   %ebp
  8003e6:	89 e5                	mov    %esp,%ebp
  8003e8:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8003eb:	a1 20 30 80 00       	mov    0x803020,%eax
  8003f0:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8003f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003f9:	39 c2                	cmp    %eax,%edx
  8003fb:	74 14                	je     800411 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8003fd:	83 ec 04             	sub    $0x4,%esp
  800400:	68 f8 1f 80 00       	push   $0x801ff8
  800405:	6a 26                	push   $0x26
  800407:	68 44 20 80 00       	push   $0x802044
  80040c:	e8 5d ff ff ff       	call   80036e <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800411:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800418:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80041f:	e9 c5 00 00 00       	jmp    8004e9 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800424:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800427:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80042e:	8b 45 08             	mov    0x8(%ebp),%eax
  800431:	01 d0                	add    %edx,%eax
  800433:	8b 00                	mov    (%eax),%eax
  800435:	85 c0                	test   %eax,%eax
  800437:	75 08                	jne    800441 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800439:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80043c:	e9 a5 00 00 00       	jmp    8004e6 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800441:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800448:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80044f:	eb 69                	jmp    8004ba <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800451:	a1 20 30 80 00       	mov    0x803020,%eax
  800456:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80045c:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80045f:	89 d0                	mov    %edx,%eax
  800461:	01 c0                	add    %eax,%eax
  800463:	01 d0                	add    %edx,%eax
  800465:	c1 e0 03             	shl    $0x3,%eax
  800468:	01 c8                	add    %ecx,%eax
  80046a:	8a 40 04             	mov    0x4(%eax),%al
  80046d:	84 c0                	test   %al,%al
  80046f:	75 46                	jne    8004b7 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800471:	a1 20 30 80 00       	mov    0x803020,%eax
  800476:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80047c:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80047f:	89 d0                	mov    %edx,%eax
  800481:	01 c0                	add    %eax,%eax
  800483:	01 d0                	add    %edx,%eax
  800485:	c1 e0 03             	shl    $0x3,%eax
  800488:	01 c8                	add    %ecx,%eax
  80048a:	8b 00                	mov    (%eax),%eax
  80048c:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80048f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800492:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800497:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800499:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80049c:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8004a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8004a6:	01 c8                	add    %ecx,%eax
  8004a8:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8004aa:	39 c2                	cmp    %eax,%edx
  8004ac:	75 09                	jne    8004b7 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8004ae:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8004b5:	eb 15                	jmp    8004cc <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004b7:	ff 45 e8             	incl   -0x18(%ebp)
  8004ba:	a1 20 30 80 00       	mov    0x803020,%eax
  8004bf:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8004c5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8004c8:	39 c2                	cmp    %eax,%edx
  8004ca:	77 85                	ja     800451 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8004cc:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8004d0:	75 14                	jne    8004e6 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8004d2:	83 ec 04             	sub    $0x4,%esp
  8004d5:	68 50 20 80 00       	push   $0x802050
  8004da:	6a 3a                	push   $0x3a
  8004dc:	68 44 20 80 00       	push   $0x802044
  8004e1:	e8 88 fe ff ff       	call   80036e <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8004e6:	ff 45 f0             	incl   -0x10(%ebp)
  8004e9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004ec:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8004ef:	0f 8c 2f ff ff ff    	jl     800424 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8004f5:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004fc:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800503:	eb 26                	jmp    80052b <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800505:	a1 20 30 80 00       	mov    0x803020,%eax
  80050a:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800510:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800513:	89 d0                	mov    %edx,%eax
  800515:	01 c0                	add    %eax,%eax
  800517:	01 d0                	add    %edx,%eax
  800519:	c1 e0 03             	shl    $0x3,%eax
  80051c:	01 c8                	add    %ecx,%eax
  80051e:	8a 40 04             	mov    0x4(%eax),%al
  800521:	3c 01                	cmp    $0x1,%al
  800523:	75 03                	jne    800528 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800525:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800528:	ff 45 e0             	incl   -0x20(%ebp)
  80052b:	a1 20 30 80 00       	mov    0x803020,%eax
  800530:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800536:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800539:	39 c2                	cmp    %eax,%edx
  80053b:	77 c8                	ja     800505 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  80053d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800540:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800543:	74 14                	je     800559 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800545:	83 ec 04             	sub    $0x4,%esp
  800548:	68 a4 20 80 00       	push   $0x8020a4
  80054d:	6a 44                	push   $0x44
  80054f:	68 44 20 80 00       	push   $0x802044
  800554:	e8 15 fe ff ff       	call   80036e <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800559:	90                   	nop
  80055a:	c9                   	leave  
  80055b:	c3                   	ret    

0080055c <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  80055c:	55                   	push   %ebp
  80055d:	89 e5                	mov    %esp,%ebp
  80055f:	53                   	push   %ebx
  800560:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800563:	8b 45 0c             	mov    0xc(%ebp),%eax
  800566:	8b 00                	mov    (%eax),%eax
  800568:	8d 48 01             	lea    0x1(%eax),%ecx
  80056b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80056e:	89 0a                	mov    %ecx,(%edx)
  800570:	8b 55 08             	mov    0x8(%ebp),%edx
  800573:	88 d1                	mov    %dl,%cl
  800575:	8b 55 0c             	mov    0xc(%ebp),%edx
  800578:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80057c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80057f:	8b 00                	mov    (%eax),%eax
  800581:	3d ff 00 00 00       	cmp    $0xff,%eax
  800586:	75 30                	jne    8005b8 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800588:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  80058e:	a0 40 30 80 00       	mov    0x803040,%al
  800593:	0f b6 c0             	movzbl %al,%eax
  800596:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800599:	8b 09                	mov    (%ecx),%ecx
  80059b:	89 cb                	mov    %ecx,%ebx
  80059d:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005a0:	83 c1 08             	add    $0x8,%ecx
  8005a3:	52                   	push   %edx
  8005a4:	50                   	push   %eax
  8005a5:	53                   	push   %ebx
  8005a6:	51                   	push   %ecx
  8005a7:	e8 a0 0f 00 00       	call   80154c <sys_cputs>
  8005ac:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8005af:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005b2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8005b8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005bb:	8b 40 04             	mov    0x4(%eax),%eax
  8005be:	8d 50 01             	lea    0x1(%eax),%edx
  8005c1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005c4:	89 50 04             	mov    %edx,0x4(%eax)
}
  8005c7:	90                   	nop
  8005c8:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8005cb:	c9                   	leave  
  8005cc:	c3                   	ret    

008005cd <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8005cd:	55                   	push   %ebp
  8005ce:	89 e5                	mov    %esp,%ebp
  8005d0:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8005d6:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8005dd:	00 00 00 
	b.cnt = 0;
  8005e0:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8005e7:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8005ea:	ff 75 0c             	pushl  0xc(%ebp)
  8005ed:	ff 75 08             	pushl  0x8(%ebp)
  8005f0:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8005f6:	50                   	push   %eax
  8005f7:	68 5c 05 80 00       	push   $0x80055c
  8005fc:	e8 5a 02 00 00       	call   80085b <vprintfmt>
  800601:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800604:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  80060a:	a0 40 30 80 00       	mov    0x803040,%al
  80060f:	0f b6 c0             	movzbl %al,%eax
  800612:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800618:	52                   	push   %edx
  800619:	50                   	push   %eax
  80061a:	51                   	push   %ecx
  80061b:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800621:	83 c0 08             	add    $0x8,%eax
  800624:	50                   	push   %eax
  800625:	e8 22 0f 00 00       	call   80154c <sys_cputs>
  80062a:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  80062d:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800634:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80063a:	c9                   	leave  
  80063b:	c3                   	ret    

0080063c <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  80063c:	55                   	push   %ebp
  80063d:	89 e5                	mov    %esp,%ebp
  80063f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800642:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800649:	8d 45 0c             	lea    0xc(%ebp),%eax
  80064c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80064f:	8b 45 08             	mov    0x8(%ebp),%eax
  800652:	83 ec 08             	sub    $0x8,%esp
  800655:	ff 75 f4             	pushl  -0xc(%ebp)
  800658:	50                   	push   %eax
  800659:	e8 6f ff ff ff       	call   8005cd <vcprintf>
  80065e:	83 c4 10             	add    $0x10,%esp
  800661:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800664:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800667:	c9                   	leave  
  800668:	c3                   	ret    

00800669 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800669:	55                   	push   %ebp
  80066a:	89 e5                	mov    %esp,%ebp
  80066c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80066f:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800676:	8b 45 08             	mov    0x8(%ebp),%eax
  800679:	c1 e0 08             	shl    $0x8,%eax
  80067c:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  800681:	8d 45 0c             	lea    0xc(%ebp),%eax
  800684:	83 c0 04             	add    $0x4,%eax
  800687:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80068a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80068d:	83 ec 08             	sub    $0x8,%esp
  800690:	ff 75 f4             	pushl  -0xc(%ebp)
  800693:	50                   	push   %eax
  800694:	e8 34 ff ff ff       	call   8005cd <vcprintf>
  800699:	83 c4 10             	add    $0x10,%esp
  80069c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80069f:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  8006a6:	07 00 00 

	return cnt;
  8006a9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006ac:	c9                   	leave  
  8006ad:	c3                   	ret    

008006ae <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8006ae:	55                   	push   %ebp
  8006af:	89 e5                	mov    %esp,%ebp
  8006b1:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8006b4:	e8 d7 0e 00 00       	call   801590 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8006b9:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006bc:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8006bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8006c2:	83 ec 08             	sub    $0x8,%esp
  8006c5:	ff 75 f4             	pushl  -0xc(%ebp)
  8006c8:	50                   	push   %eax
  8006c9:	e8 ff fe ff ff       	call   8005cd <vcprintf>
  8006ce:	83 c4 10             	add    $0x10,%esp
  8006d1:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8006d4:	e8 d1 0e 00 00       	call   8015aa <sys_unlock_cons>
	return cnt;
  8006d9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006dc:	c9                   	leave  
  8006dd:	c3                   	ret    

008006de <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8006de:	55                   	push   %ebp
  8006df:	89 e5                	mov    %esp,%ebp
  8006e1:	53                   	push   %ebx
  8006e2:	83 ec 14             	sub    $0x14,%esp
  8006e5:	8b 45 10             	mov    0x10(%ebp),%eax
  8006e8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8006eb:	8b 45 14             	mov    0x14(%ebp),%eax
  8006ee:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8006f1:	8b 45 18             	mov    0x18(%ebp),%eax
  8006f4:	ba 00 00 00 00       	mov    $0x0,%edx
  8006f9:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006fc:	77 55                	ja     800753 <printnum+0x75>
  8006fe:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800701:	72 05                	jb     800708 <printnum+0x2a>
  800703:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800706:	77 4b                	ja     800753 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800708:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80070b:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80070e:	8b 45 18             	mov    0x18(%ebp),%eax
  800711:	ba 00 00 00 00       	mov    $0x0,%edx
  800716:	52                   	push   %edx
  800717:	50                   	push   %eax
  800718:	ff 75 f4             	pushl  -0xc(%ebp)
  80071b:	ff 75 f0             	pushl  -0x10(%ebp)
  80071e:	e8 71 13 00 00       	call   801a94 <__udivdi3>
  800723:	83 c4 10             	add    $0x10,%esp
  800726:	83 ec 04             	sub    $0x4,%esp
  800729:	ff 75 20             	pushl  0x20(%ebp)
  80072c:	53                   	push   %ebx
  80072d:	ff 75 18             	pushl  0x18(%ebp)
  800730:	52                   	push   %edx
  800731:	50                   	push   %eax
  800732:	ff 75 0c             	pushl  0xc(%ebp)
  800735:	ff 75 08             	pushl  0x8(%ebp)
  800738:	e8 a1 ff ff ff       	call   8006de <printnum>
  80073d:	83 c4 20             	add    $0x20,%esp
  800740:	eb 1a                	jmp    80075c <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800742:	83 ec 08             	sub    $0x8,%esp
  800745:	ff 75 0c             	pushl  0xc(%ebp)
  800748:	ff 75 20             	pushl  0x20(%ebp)
  80074b:	8b 45 08             	mov    0x8(%ebp),%eax
  80074e:	ff d0                	call   *%eax
  800750:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800753:	ff 4d 1c             	decl   0x1c(%ebp)
  800756:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80075a:	7f e6                	jg     800742 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80075c:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80075f:	bb 00 00 00 00       	mov    $0x0,%ebx
  800764:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800767:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80076a:	53                   	push   %ebx
  80076b:	51                   	push   %ecx
  80076c:	52                   	push   %edx
  80076d:	50                   	push   %eax
  80076e:	e8 31 14 00 00       	call   801ba4 <__umoddi3>
  800773:	83 c4 10             	add    $0x10,%esp
  800776:	05 14 23 80 00       	add    $0x802314,%eax
  80077b:	8a 00                	mov    (%eax),%al
  80077d:	0f be c0             	movsbl %al,%eax
  800780:	83 ec 08             	sub    $0x8,%esp
  800783:	ff 75 0c             	pushl  0xc(%ebp)
  800786:	50                   	push   %eax
  800787:	8b 45 08             	mov    0x8(%ebp),%eax
  80078a:	ff d0                	call   *%eax
  80078c:	83 c4 10             	add    $0x10,%esp
}
  80078f:	90                   	nop
  800790:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800793:	c9                   	leave  
  800794:	c3                   	ret    

00800795 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800795:	55                   	push   %ebp
  800796:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800798:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80079c:	7e 1c                	jle    8007ba <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80079e:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a1:	8b 00                	mov    (%eax),%eax
  8007a3:	8d 50 08             	lea    0x8(%eax),%edx
  8007a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a9:	89 10                	mov    %edx,(%eax)
  8007ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ae:	8b 00                	mov    (%eax),%eax
  8007b0:	83 e8 08             	sub    $0x8,%eax
  8007b3:	8b 50 04             	mov    0x4(%eax),%edx
  8007b6:	8b 00                	mov    (%eax),%eax
  8007b8:	eb 40                	jmp    8007fa <getuint+0x65>
	else if (lflag)
  8007ba:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8007be:	74 1e                	je     8007de <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8007c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8007c3:	8b 00                	mov    (%eax),%eax
  8007c5:	8d 50 04             	lea    0x4(%eax),%edx
  8007c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8007cb:	89 10                	mov    %edx,(%eax)
  8007cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d0:	8b 00                	mov    (%eax),%eax
  8007d2:	83 e8 04             	sub    $0x4,%eax
  8007d5:	8b 00                	mov    (%eax),%eax
  8007d7:	ba 00 00 00 00       	mov    $0x0,%edx
  8007dc:	eb 1c                	jmp    8007fa <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8007de:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e1:	8b 00                	mov    (%eax),%eax
  8007e3:	8d 50 04             	lea    0x4(%eax),%edx
  8007e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e9:	89 10                	mov    %edx,(%eax)
  8007eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ee:	8b 00                	mov    (%eax),%eax
  8007f0:	83 e8 04             	sub    $0x4,%eax
  8007f3:	8b 00                	mov    (%eax),%eax
  8007f5:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8007fa:	5d                   	pop    %ebp
  8007fb:	c3                   	ret    

008007fc <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8007fc:	55                   	push   %ebp
  8007fd:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007ff:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800803:	7e 1c                	jle    800821 <getint+0x25>
		return va_arg(*ap, long long);
  800805:	8b 45 08             	mov    0x8(%ebp),%eax
  800808:	8b 00                	mov    (%eax),%eax
  80080a:	8d 50 08             	lea    0x8(%eax),%edx
  80080d:	8b 45 08             	mov    0x8(%ebp),%eax
  800810:	89 10                	mov    %edx,(%eax)
  800812:	8b 45 08             	mov    0x8(%ebp),%eax
  800815:	8b 00                	mov    (%eax),%eax
  800817:	83 e8 08             	sub    $0x8,%eax
  80081a:	8b 50 04             	mov    0x4(%eax),%edx
  80081d:	8b 00                	mov    (%eax),%eax
  80081f:	eb 38                	jmp    800859 <getint+0x5d>
	else if (lflag)
  800821:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800825:	74 1a                	je     800841 <getint+0x45>
		return va_arg(*ap, long);
  800827:	8b 45 08             	mov    0x8(%ebp),%eax
  80082a:	8b 00                	mov    (%eax),%eax
  80082c:	8d 50 04             	lea    0x4(%eax),%edx
  80082f:	8b 45 08             	mov    0x8(%ebp),%eax
  800832:	89 10                	mov    %edx,(%eax)
  800834:	8b 45 08             	mov    0x8(%ebp),%eax
  800837:	8b 00                	mov    (%eax),%eax
  800839:	83 e8 04             	sub    $0x4,%eax
  80083c:	8b 00                	mov    (%eax),%eax
  80083e:	99                   	cltd   
  80083f:	eb 18                	jmp    800859 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800841:	8b 45 08             	mov    0x8(%ebp),%eax
  800844:	8b 00                	mov    (%eax),%eax
  800846:	8d 50 04             	lea    0x4(%eax),%edx
  800849:	8b 45 08             	mov    0x8(%ebp),%eax
  80084c:	89 10                	mov    %edx,(%eax)
  80084e:	8b 45 08             	mov    0x8(%ebp),%eax
  800851:	8b 00                	mov    (%eax),%eax
  800853:	83 e8 04             	sub    $0x4,%eax
  800856:	8b 00                	mov    (%eax),%eax
  800858:	99                   	cltd   
}
  800859:	5d                   	pop    %ebp
  80085a:	c3                   	ret    

0080085b <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  80085b:	55                   	push   %ebp
  80085c:	89 e5                	mov    %esp,%ebp
  80085e:	56                   	push   %esi
  80085f:	53                   	push   %ebx
  800860:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800863:	eb 17                	jmp    80087c <vprintfmt+0x21>
			if (ch == '\0')
  800865:	85 db                	test   %ebx,%ebx
  800867:	0f 84 c1 03 00 00    	je     800c2e <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  80086d:	83 ec 08             	sub    $0x8,%esp
  800870:	ff 75 0c             	pushl  0xc(%ebp)
  800873:	53                   	push   %ebx
  800874:	8b 45 08             	mov    0x8(%ebp),%eax
  800877:	ff d0                	call   *%eax
  800879:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80087c:	8b 45 10             	mov    0x10(%ebp),%eax
  80087f:	8d 50 01             	lea    0x1(%eax),%edx
  800882:	89 55 10             	mov    %edx,0x10(%ebp)
  800885:	8a 00                	mov    (%eax),%al
  800887:	0f b6 d8             	movzbl %al,%ebx
  80088a:	83 fb 25             	cmp    $0x25,%ebx
  80088d:	75 d6                	jne    800865 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80088f:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800893:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80089a:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8008a1:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8008a8:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8008af:	8b 45 10             	mov    0x10(%ebp),%eax
  8008b2:	8d 50 01             	lea    0x1(%eax),%edx
  8008b5:	89 55 10             	mov    %edx,0x10(%ebp)
  8008b8:	8a 00                	mov    (%eax),%al
  8008ba:	0f b6 d8             	movzbl %al,%ebx
  8008bd:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8008c0:	83 f8 5b             	cmp    $0x5b,%eax
  8008c3:	0f 87 3d 03 00 00    	ja     800c06 <vprintfmt+0x3ab>
  8008c9:	8b 04 85 38 23 80 00 	mov    0x802338(,%eax,4),%eax
  8008d0:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8008d2:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8008d6:	eb d7                	jmp    8008af <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8008d8:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8008dc:	eb d1                	jmp    8008af <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8008de:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8008e5:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8008e8:	89 d0                	mov    %edx,%eax
  8008ea:	c1 e0 02             	shl    $0x2,%eax
  8008ed:	01 d0                	add    %edx,%eax
  8008ef:	01 c0                	add    %eax,%eax
  8008f1:	01 d8                	add    %ebx,%eax
  8008f3:	83 e8 30             	sub    $0x30,%eax
  8008f6:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8008f9:	8b 45 10             	mov    0x10(%ebp),%eax
  8008fc:	8a 00                	mov    (%eax),%al
  8008fe:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800901:	83 fb 2f             	cmp    $0x2f,%ebx
  800904:	7e 3e                	jle    800944 <vprintfmt+0xe9>
  800906:	83 fb 39             	cmp    $0x39,%ebx
  800909:	7f 39                	jg     800944 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80090b:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80090e:	eb d5                	jmp    8008e5 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800910:	8b 45 14             	mov    0x14(%ebp),%eax
  800913:	83 c0 04             	add    $0x4,%eax
  800916:	89 45 14             	mov    %eax,0x14(%ebp)
  800919:	8b 45 14             	mov    0x14(%ebp),%eax
  80091c:	83 e8 04             	sub    $0x4,%eax
  80091f:	8b 00                	mov    (%eax),%eax
  800921:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800924:	eb 1f                	jmp    800945 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800926:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80092a:	79 83                	jns    8008af <vprintfmt+0x54>
				width = 0;
  80092c:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800933:	e9 77 ff ff ff       	jmp    8008af <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800938:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80093f:	e9 6b ff ff ff       	jmp    8008af <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800944:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800945:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800949:	0f 89 60 ff ff ff    	jns    8008af <vprintfmt+0x54>
				width = precision, precision = -1;
  80094f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800952:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800955:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  80095c:	e9 4e ff ff ff       	jmp    8008af <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800961:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800964:	e9 46 ff ff ff       	jmp    8008af <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800969:	8b 45 14             	mov    0x14(%ebp),%eax
  80096c:	83 c0 04             	add    $0x4,%eax
  80096f:	89 45 14             	mov    %eax,0x14(%ebp)
  800972:	8b 45 14             	mov    0x14(%ebp),%eax
  800975:	83 e8 04             	sub    $0x4,%eax
  800978:	8b 00                	mov    (%eax),%eax
  80097a:	83 ec 08             	sub    $0x8,%esp
  80097d:	ff 75 0c             	pushl  0xc(%ebp)
  800980:	50                   	push   %eax
  800981:	8b 45 08             	mov    0x8(%ebp),%eax
  800984:	ff d0                	call   *%eax
  800986:	83 c4 10             	add    $0x10,%esp
			break;
  800989:	e9 9b 02 00 00       	jmp    800c29 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  80098e:	8b 45 14             	mov    0x14(%ebp),%eax
  800991:	83 c0 04             	add    $0x4,%eax
  800994:	89 45 14             	mov    %eax,0x14(%ebp)
  800997:	8b 45 14             	mov    0x14(%ebp),%eax
  80099a:	83 e8 04             	sub    $0x4,%eax
  80099d:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  80099f:	85 db                	test   %ebx,%ebx
  8009a1:	79 02                	jns    8009a5 <vprintfmt+0x14a>
				err = -err;
  8009a3:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8009a5:	83 fb 64             	cmp    $0x64,%ebx
  8009a8:	7f 0b                	jg     8009b5 <vprintfmt+0x15a>
  8009aa:	8b 34 9d 80 21 80 00 	mov    0x802180(,%ebx,4),%esi
  8009b1:	85 f6                	test   %esi,%esi
  8009b3:	75 19                	jne    8009ce <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8009b5:	53                   	push   %ebx
  8009b6:	68 25 23 80 00       	push   $0x802325
  8009bb:	ff 75 0c             	pushl  0xc(%ebp)
  8009be:	ff 75 08             	pushl  0x8(%ebp)
  8009c1:	e8 70 02 00 00       	call   800c36 <printfmt>
  8009c6:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8009c9:	e9 5b 02 00 00       	jmp    800c29 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8009ce:	56                   	push   %esi
  8009cf:	68 2e 23 80 00       	push   $0x80232e
  8009d4:	ff 75 0c             	pushl  0xc(%ebp)
  8009d7:	ff 75 08             	pushl  0x8(%ebp)
  8009da:	e8 57 02 00 00       	call   800c36 <printfmt>
  8009df:	83 c4 10             	add    $0x10,%esp
			break;
  8009e2:	e9 42 02 00 00       	jmp    800c29 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8009e7:	8b 45 14             	mov    0x14(%ebp),%eax
  8009ea:	83 c0 04             	add    $0x4,%eax
  8009ed:	89 45 14             	mov    %eax,0x14(%ebp)
  8009f0:	8b 45 14             	mov    0x14(%ebp),%eax
  8009f3:	83 e8 04             	sub    $0x4,%eax
  8009f6:	8b 30                	mov    (%eax),%esi
  8009f8:	85 f6                	test   %esi,%esi
  8009fa:	75 05                	jne    800a01 <vprintfmt+0x1a6>
				p = "(null)";
  8009fc:	be 31 23 80 00       	mov    $0x802331,%esi
			if (width > 0 && padc != '-')
  800a01:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a05:	7e 6d                	jle    800a74 <vprintfmt+0x219>
  800a07:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800a0b:	74 67                	je     800a74 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800a0d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a10:	83 ec 08             	sub    $0x8,%esp
  800a13:	50                   	push   %eax
  800a14:	56                   	push   %esi
  800a15:	e8 1e 03 00 00       	call   800d38 <strnlen>
  800a1a:	83 c4 10             	add    $0x10,%esp
  800a1d:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800a20:	eb 16                	jmp    800a38 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800a22:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800a26:	83 ec 08             	sub    $0x8,%esp
  800a29:	ff 75 0c             	pushl  0xc(%ebp)
  800a2c:	50                   	push   %eax
  800a2d:	8b 45 08             	mov    0x8(%ebp),%eax
  800a30:	ff d0                	call   *%eax
  800a32:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800a35:	ff 4d e4             	decl   -0x1c(%ebp)
  800a38:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a3c:	7f e4                	jg     800a22 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a3e:	eb 34                	jmp    800a74 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800a40:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800a44:	74 1c                	je     800a62 <vprintfmt+0x207>
  800a46:	83 fb 1f             	cmp    $0x1f,%ebx
  800a49:	7e 05                	jle    800a50 <vprintfmt+0x1f5>
  800a4b:	83 fb 7e             	cmp    $0x7e,%ebx
  800a4e:	7e 12                	jle    800a62 <vprintfmt+0x207>
					putch('?', putdat);
  800a50:	83 ec 08             	sub    $0x8,%esp
  800a53:	ff 75 0c             	pushl  0xc(%ebp)
  800a56:	6a 3f                	push   $0x3f
  800a58:	8b 45 08             	mov    0x8(%ebp),%eax
  800a5b:	ff d0                	call   *%eax
  800a5d:	83 c4 10             	add    $0x10,%esp
  800a60:	eb 0f                	jmp    800a71 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800a62:	83 ec 08             	sub    $0x8,%esp
  800a65:	ff 75 0c             	pushl  0xc(%ebp)
  800a68:	53                   	push   %ebx
  800a69:	8b 45 08             	mov    0x8(%ebp),%eax
  800a6c:	ff d0                	call   *%eax
  800a6e:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a71:	ff 4d e4             	decl   -0x1c(%ebp)
  800a74:	89 f0                	mov    %esi,%eax
  800a76:	8d 70 01             	lea    0x1(%eax),%esi
  800a79:	8a 00                	mov    (%eax),%al
  800a7b:	0f be d8             	movsbl %al,%ebx
  800a7e:	85 db                	test   %ebx,%ebx
  800a80:	74 24                	je     800aa6 <vprintfmt+0x24b>
  800a82:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a86:	78 b8                	js     800a40 <vprintfmt+0x1e5>
  800a88:	ff 4d e0             	decl   -0x20(%ebp)
  800a8b:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a8f:	79 af                	jns    800a40 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a91:	eb 13                	jmp    800aa6 <vprintfmt+0x24b>
				putch(' ', putdat);
  800a93:	83 ec 08             	sub    $0x8,%esp
  800a96:	ff 75 0c             	pushl  0xc(%ebp)
  800a99:	6a 20                	push   $0x20
  800a9b:	8b 45 08             	mov    0x8(%ebp),%eax
  800a9e:	ff d0                	call   *%eax
  800aa0:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800aa3:	ff 4d e4             	decl   -0x1c(%ebp)
  800aa6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800aaa:	7f e7                	jg     800a93 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800aac:	e9 78 01 00 00       	jmp    800c29 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800ab1:	83 ec 08             	sub    $0x8,%esp
  800ab4:	ff 75 e8             	pushl  -0x18(%ebp)
  800ab7:	8d 45 14             	lea    0x14(%ebp),%eax
  800aba:	50                   	push   %eax
  800abb:	e8 3c fd ff ff       	call   8007fc <getint>
  800ac0:	83 c4 10             	add    $0x10,%esp
  800ac3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ac6:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800ac9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800acc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800acf:	85 d2                	test   %edx,%edx
  800ad1:	79 23                	jns    800af6 <vprintfmt+0x29b>
				putch('-', putdat);
  800ad3:	83 ec 08             	sub    $0x8,%esp
  800ad6:	ff 75 0c             	pushl  0xc(%ebp)
  800ad9:	6a 2d                	push   $0x2d
  800adb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ade:	ff d0                	call   *%eax
  800ae0:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800ae3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ae6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ae9:	f7 d8                	neg    %eax
  800aeb:	83 d2 00             	adc    $0x0,%edx
  800aee:	f7 da                	neg    %edx
  800af0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800af3:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800af6:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800afd:	e9 bc 00 00 00       	jmp    800bbe <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800b02:	83 ec 08             	sub    $0x8,%esp
  800b05:	ff 75 e8             	pushl  -0x18(%ebp)
  800b08:	8d 45 14             	lea    0x14(%ebp),%eax
  800b0b:	50                   	push   %eax
  800b0c:	e8 84 fc ff ff       	call   800795 <getuint>
  800b11:	83 c4 10             	add    $0x10,%esp
  800b14:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b17:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800b1a:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b21:	e9 98 00 00 00       	jmp    800bbe <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800b26:	83 ec 08             	sub    $0x8,%esp
  800b29:	ff 75 0c             	pushl  0xc(%ebp)
  800b2c:	6a 58                	push   $0x58
  800b2e:	8b 45 08             	mov    0x8(%ebp),%eax
  800b31:	ff d0                	call   *%eax
  800b33:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b36:	83 ec 08             	sub    $0x8,%esp
  800b39:	ff 75 0c             	pushl  0xc(%ebp)
  800b3c:	6a 58                	push   $0x58
  800b3e:	8b 45 08             	mov    0x8(%ebp),%eax
  800b41:	ff d0                	call   *%eax
  800b43:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b46:	83 ec 08             	sub    $0x8,%esp
  800b49:	ff 75 0c             	pushl  0xc(%ebp)
  800b4c:	6a 58                	push   $0x58
  800b4e:	8b 45 08             	mov    0x8(%ebp),%eax
  800b51:	ff d0                	call   *%eax
  800b53:	83 c4 10             	add    $0x10,%esp
			break;
  800b56:	e9 ce 00 00 00       	jmp    800c29 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800b5b:	83 ec 08             	sub    $0x8,%esp
  800b5e:	ff 75 0c             	pushl  0xc(%ebp)
  800b61:	6a 30                	push   $0x30
  800b63:	8b 45 08             	mov    0x8(%ebp),%eax
  800b66:	ff d0                	call   *%eax
  800b68:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800b6b:	83 ec 08             	sub    $0x8,%esp
  800b6e:	ff 75 0c             	pushl  0xc(%ebp)
  800b71:	6a 78                	push   $0x78
  800b73:	8b 45 08             	mov    0x8(%ebp),%eax
  800b76:	ff d0                	call   *%eax
  800b78:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800b7b:	8b 45 14             	mov    0x14(%ebp),%eax
  800b7e:	83 c0 04             	add    $0x4,%eax
  800b81:	89 45 14             	mov    %eax,0x14(%ebp)
  800b84:	8b 45 14             	mov    0x14(%ebp),%eax
  800b87:	83 e8 04             	sub    $0x4,%eax
  800b8a:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800b8c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b8f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800b96:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800b9d:	eb 1f                	jmp    800bbe <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800b9f:	83 ec 08             	sub    $0x8,%esp
  800ba2:	ff 75 e8             	pushl  -0x18(%ebp)
  800ba5:	8d 45 14             	lea    0x14(%ebp),%eax
  800ba8:	50                   	push   %eax
  800ba9:	e8 e7 fb ff ff       	call   800795 <getuint>
  800bae:	83 c4 10             	add    $0x10,%esp
  800bb1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bb4:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800bb7:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800bbe:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800bc2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800bc5:	83 ec 04             	sub    $0x4,%esp
  800bc8:	52                   	push   %edx
  800bc9:	ff 75 e4             	pushl  -0x1c(%ebp)
  800bcc:	50                   	push   %eax
  800bcd:	ff 75 f4             	pushl  -0xc(%ebp)
  800bd0:	ff 75 f0             	pushl  -0x10(%ebp)
  800bd3:	ff 75 0c             	pushl  0xc(%ebp)
  800bd6:	ff 75 08             	pushl  0x8(%ebp)
  800bd9:	e8 00 fb ff ff       	call   8006de <printnum>
  800bde:	83 c4 20             	add    $0x20,%esp
			break;
  800be1:	eb 46                	jmp    800c29 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800be3:	83 ec 08             	sub    $0x8,%esp
  800be6:	ff 75 0c             	pushl  0xc(%ebp)
  800be9:	53                   	push   %ebx
  800bea:	8b 45 08             	mov    0x8(%ebp),%eax
  800bed:	ff d0                	call   *%eax
  800bef:	83 c4 10             	add    $0x10,%esp
			break;
  800bf2:	eb 35                	jmp    800c29 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800bf4:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800bfb:	eb 2c                	jmp    800c29 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800bfd:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800c04:	eb 23                	jmp    800c29 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800c06:	83 ec 08             	sub    $0x8,%esp
  800c09:	ff 75 0c             	pushl  0xc(%ebp)
  800c0c:	6a 25                	push   $0x25
  800c0e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c11:	ff d0                	call   *%eax
  800c13:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800c16:	ff 4d 10             	decl   0x10(%ebp)
  800c19:	eb 03                	jmp    800c1e <vprintfmt+0x3c3>
  800c1b:	ff 4d 10             	decl   0x10(%ebp)
  800c1e:	8b 45 10             	mov    0x10(%ebp),%eax
  800c21:	48                   	dec    %eax
  800c22:	8a 00                	mov    (%eax),%al
  800c24:	3c 25                	cmp    $0x25,%al
  800c26:	75 f3                	jne    800c1b <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800c28:	90                   	nop
		}
	}
  800c29:	e9 35 fc ff ff       	jmp    800863 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800c2e:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800c2f:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800c32:	5b                   	pop    %ebx
  800c33:	5e                   	pop    %esi
  800c34:	5d                   	pop    %ebp
  800c35:	c3                   	ret    

00800c36 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800c36:	55                   	push   %ebp
  800c37:	89 e5                	mov    %esp,%ebp
  800c39:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800c3c:	8d 45 10             	lea    0x10(%ebp),%eax
  800c3f:	83 c0 04             	add    $0x4,%eax
  800c42:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800c45:	8b 45 10             	mov    0x10(%ebp),%eax
  800c48:	ff 75 f4             	pushl  -0xc(%ebp)
  800c4b:	50                   	push   %eax
  800c4c:	ff 75 0c             	pushl  0xc(%ebp)
  800c4f:	ff 75 08             	pushl  0x8(%ebp)
  800c52:	e8 04 fc ff ff       	call   80085b <vprintfmt>
  800c57:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800c5a:	90                   	nop
  800c5b:	c9                   	leave  
  800c5c:	c3                   	ret    

00800c5d <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800c5d:	55                   	push   %ebp
  800c5e:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800c60:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c63:	8b 40 08             	mov    0x8(%eax),%eax
  800c66:	8d 50 01             	lea    0x1(%eax),%edx
  800c69:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c6c:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800c6f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c72:	8b 10                	mov    (%eax),%edx
  800c74:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c77:	8b 40 04             	mov    0x4(%eax),%eax
  800c7a:	39 c2                	cmp    %eax,%edx
  800c7c:	73 12                	jae    800c90 <sprintputch+0x33>
		*b->buf++ = ch;
  800c7e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c81:	8b 00                	mov    (%eax),%eax
  800c83:	8d 48 01             	lea    0x1(%eax),%ecx
  800c86:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c89:	89 0a                	mov    %ecx,(%edx)
  800c8b:	8b 55 08             	mov    0x8(%ebp),%edx
  800c8e:	88 10                	mov    %dl,(%eax)
}
  800c90:	90                   	nop
  800c91:	5d                   	pop    %ebp
  800c92:	c3                   	ret    

00800c93 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800c93:	55                   	push   %ebp
  800c94:	89 e5                	mov    %esp,%ebp
  800c96:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800c99:	8b 45 08             	mov    0x8(%ebp),%eax
  800c9c:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800c9f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ca2:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ca5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca8:	01 d0                	add    %edx,%eax
  800caa:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cad:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800cb4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800cb8:	74 06                	je     800cc0 <vsnprintf+0x2d>
  800cba:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cbe:	7f 07                	jg     800cc7 <vsnprintf+0x34>
		return -E_INVAL;
  800cc0:	b8 03 00 00 00       	mov    $0x3,%eax
  800cc5:	eb 20                	jmp    800ce7 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800cc7:	ff 75 14             	pushl  0x14(%ebp)
  800cca:	ff 75 10             	pushl  0x10(%ebp)
  800ccd:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800cd0:	50                   	push   %eax
  800cd1:	68 5d 0c 80 00       	push   $0x800c5d
  800cd6:	e8 80 fb ff ff       	call   80085b <vprintfmt>
  800cdb:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800cde:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800ce1:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800ce4:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800ce7:	c9                   	leave  
  800ce8:	c3                   	ret    

00800ce9 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800ce9:	55                   	push   %ebp
  800cea:	89 e5                	mov    %esp,%ebp
  800cec:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800cef:	8d 45 10             	lea    0x10(%ebp),%eax
  800cf2:	83 c0 04             	add    $0x4,%eax
  800cf5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800cf8:	8b 45 10             	mov    0x10(%ebp),%eax
  800cfb:	ff 75 f4             	pushl  -0xc(%ebp)
  800cfe:	50                   	push   %eax
  800cff:	ff 75 0c             	pushl  0xc(%ebp)
  800d02:	ff 75 08             	pushl  0x8(%ebp)
  800d05:	e8 89 ff ff ff       	call   800c93 <vsnprintf>
  800d0a:	83 c4 10             	add    $0x10,%esp
  800d0d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800d10:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d13:	c9                   	leave  
  800d14:	c3                   	ret    

00800d15 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d15:	55                   	push   %ebp
  800d16:	89 e5                	mov    %esp,%ebp
  800d18:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d1b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d22:	eb 06                	jmp    800d2a <strlen+0x15>
		n++;
  800d24:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800d27:	ff 45 08             	incl   0x8(%ebp)
  800d2a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d2d:	8a 00                	mov    (%eax),%al
  800d2f:	84 c0                	test   %al,%al
  800d31:	75 f1                	jne    800d24 <strlen+0xf>
		n++;
	return n;
  800d33:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d36:	c9                   	leave  
  800d37:	c3                   	ret    

00800d38 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800d38:	55                   	push   %ebp
  800d39:	89 e5                	mov    %esp,%ebp
  800d3b:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d3e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d45:	eb 09                	jmp    800d50 <strnlen+0x18>
		n++;
  800d47:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d4a:	ff 45 08             	incl   0x8(%ebp)
  800d4d:	ff 4d 0c             	decl   0xc(%ebp)
  800d50:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d54:	74 09                	je     800d5f <strnlen+0x27>
  800d56:	8b 45 08             	mov    0x8(%ebp),%eax
  800d59:	8a 00                	mov    (%eax),%al
  800d5b:	84 c0                	test   %al,%al
  800d5d:	75 e8                	jne    800d47 <strnlen+0xf>
		n++;
	return n;
  800d5f:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d62:	c9                   	leave  
  800d63:	c3                   	ret    

00800d64 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d64:	55                   	push   %ebp
  800d65:	89 e5                	mov    %esp,%ebp
  800d67:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d6a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d6d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800d70:	90                   	nop
  800d71:	8b 45 08             	mov    0x8(%ebp),%eax
  800d74:	8d 50 01             	lea    0x1(%eax),%edx
  800d77:	89 55 08             	mov    %edx,0x8(%ebp)
  800d7a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d7d:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d80:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d83:	8a 12                	mov    (%edx),%dl
  800d85:	88 10                	mov    %dl,(%eax)
  800d87:	8a 00                	mov    (%eax),%al
  800d89:	84 c0                	test   %al,%al
  800d8b:	75 e4                	jne    800d71 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800d8d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d90:	c9                   	leave  
  800d91:	c3                   	ret    

00800d92 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800d92:	55                   	push   %ebp
  800d93:	89 e5                	mov    %esp,%ebp
  800d95:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800d98:	8b 45 08             	mov    0x8(%ebp),%eax
  800d9b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800d9e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800da5:	eb 1f                	jmp    800dc6 <strncpy+0x34>
		*dst++ = *src;
  800da7:	8b 45 08             	mov    0x8(%ebp),%eax
  800daa:	8d 50 01             	lea    0x1(%eax),%edx
  800dad:	89 55 08             	mov    %edx,0x8(%ebp)
  800db0:	8b 55 0c             	mov    0xc(%ebp),%edx
  800db3:	8a 12                	mov    (%edx),%dl
  800db5:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800db7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dba:	8a 00                	mov    (%eax),%al
  800dbc:	84 c0                	test   %al,%al
  800dbe:	74 03                	je     800dc3 <strncpy+0x31>
			src++;
  800dc0:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800dc3:	ff 45 fc             	incl   -0x4(%ebp)
  800dc6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dc9:	3b 45 10             	cmp    0x10(%ebp),%eax
  800dcc:	72 d9                	jb     800da7 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800dce:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800dd1:	c9                   	leave  
  800dd2:	c3                   	ret    

00800dd3 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800dd3:	55                   	push   %ebp
  800dd4:	89 e5                	mov    %esp,%ebp
  800dd6:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800dd9:	8b 45 08             	mov    0x8(%ebp),%eax
  800ddc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800ddf:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800de3:	74 30                	je     800e15 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800de5:	eb 16                	jmp    800dfd <strlcpy+0x2a>
			*dst++ = *src++;
  800de7:	8b 45 08             	mov    0x8(%ebp),%eax
  800dea:	8d 50 01             	lea    0x1(%eax),%edx
  800ded:	89 55 08             	mov    %edx,0x8(%ebp)
  800df0:	8b 55 0c             	mov    0xc(%ebp),%edx
  800df3:	8d 4a 01             	lea    0x1(%edx),%ecx
  800df6:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800df9:	8a 12                	mov    (%edx),%dl
  800dfb:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800dfd:	ff 4d 10             	decl   0x10(%ebp)
  800e00:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e04:	74 09                	je     800e0f <strlcpy+0x3c>
  800e06:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e09:	8a 00                	mov    (%eax),%al
  800e0b:	84 c0                	test   %al,%al
  800e0d:	75 d8                	jne    800de7 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e0f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e12:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e15:	8b 55 08             	mov    0x8(%ebp),%edx
  800e18:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e1b:	29 c2                	sub    %eax,%edx
  800e1d:	89 d0                	mov    %edx,%eax
}
  800e1f:	c9                   	leave  
  800e20:	c3                   	ret    

00800e21 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e21:	55                   	push   %ebp
  800e22:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e24:	eb 06                	jmp    800e2c <strcmp+0xb>
		p++, q++;
  800e26:	ff 45 08             	incl   0x8(%ebp)
  800e29:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800e2c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2f:	8a 00                	mov    (%eax),%al
  800e31:	84 c0                	test   %al,%al
  800e33:	74 0e                	je     800e43 <strcmp+0x22>
  800e35:	8b 45 08             	mov    0x8(%ebp),%eax
  800e38:	8a 10                	mov    (%eax),%dl
  800e3a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e3d:	8a 00                	mov    (%eax),%al
  800e3f:	38 c2                	cmp    %al,%dl
  800e41:	74 e3                	je     800e26 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800e43:	8b 45 08             	mov    0x8(%ebp),%eax
  800e46:	8a 00                	mov    (%eax),%al
  800e48:	0f b6 d0             	movzbl %al,%edx
  800e4b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e4e:	8a 00                	mov    (%eax),%al
  800e50:	0f b6 c0             	movzbl %al,%eax
  800e53:	29 c2                	sub    %eax,%edx
  800e55:	89 d0                	mov    %edx,%eax
}
  800e57:	5d                   	pop    %ebp
  800e58:	c3                   	ret    

00800e59 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e59:	55                   	push   %ebp
  800e5a:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e5c:	eb 09                	jmp    800e67 <strncmp+0xe>
		n--, p++, q++;
  800e5e:	ff 4d 10             	decl   0x10(%ebp)
  800e61:	ff 45 08             	incl   0x8(%ebp)
  800e64:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e67:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e6b:	74 17                	je     800e84 <strncmp+0x2b>
  800e6d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e70:	8a 00                	mov    (%eax),%al
  800e72:	84 c0                	test   %al,%al
  800e74:	74 0e                	je     800e84 <strncmp+0x2b>
  800e76:	8b 45 08             	mov    0x8(%ebp),%eax
  800e79:	8a 10                	mov    (%eax),%dl
  800e7b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e7e:	8a 00                	mov    (%eax),%al
  800e80:	38 c2                	cmp    %al,%dl
  800e82:	74 da                	je     800e5e <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800e84:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e88:	75 07                	jne    800e91 <strncmp+0x38>
		return 0;
  800e8a:	b8 00 00 00 00       	mov    $0x0,%eax
  800e8f:	eb 14                	jmp    800ea5 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800e91:	8b 45 08             	mov    0x8(%ebp),%eax
  800e94:	8a 00                	mov    (%eax),%al
  800e96:	0f b6 d0             	movzbl %al,%edx
  800e99:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e9c:	8a 00                	mov    (%eax),%al
  800e9e:	0f b6 c0             	movzbl %al,%eax
  800ea1:	29 c2                	sub    %eax,%edx
  800ea3:	89 d0                	mov    %edx,%eax
}
  800ea5:	5d                   	pop    %ebp
  800ea6:	c3                   	ret    

00800ea7 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800ea7:	55                   	push   %ebp
  800ea8:	89 e5                	mov    %esp,%ebp
  800eaa:	83 ec 04             	sub    $0x4,%esp
  800ead:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eb0:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800eb3:	eb 12                	jmp    800ec7 <strchr+0x20>
		if (*s == c)
  800eb5:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb8:	8a 00                	mov    (%eax),%al
  800eba:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ebd:	75 05                	jne    800ec4 <strchr+0x1d>
			return (char *) s;
  800ebf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec2:	eb 11                	jmp    800ed5 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800ec4:	ff 45 08             	incl   0x8(%ebp)
  800ec7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eca:	8a 00                	mov    (%eax),%al
  800ecc:	84 c0                	test   %al,%al
  800ece:	75 e5                	jne    800eb5 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800ed0:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800ed5:	c9                   	leave  
  800ed6:	c3                   	ret    

00800ed7 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800ed7:	55                   	push   %ebp
  800ed8:	89 e5                	mov    %esp,%ebp
  800eda:	83 ec 04             	sub    $0x4,%esp
  800edd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ee0:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ee3:	eb 0d                	jmp    800ef2 <strfind+0x1b>
		if (*s == c)
  800ee5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee8:	8a 00                	mov    (%eax),%al
  800eea:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800eed:	74 0e                	je     800efd <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800eef:	ff 45 08             	incl   0x8(%ebp)
  800ef2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef5:	8a 00                	mov    (%eax),%al
  800ef7:	84 c0                	test   %al,%al
  800ef9:	75 ea                	jne    800ee5 <strfind+0xe>
  800efb:	eb 01                	jmp    800efe <strfind+0x27>
		if (*s == c)
			break;
  800efd:	90                   	nop
	return (char *) s;
  800efe:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f01:	c9                   	leave  
  800f02:	c3                   	ret    

00800f03 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f03:	55                   	push   %ebp
  800f04:	89 e5                	mov    %esp,%ebp
  800f06:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f09:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f0f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f13:	76 63                	jbe    800f78 <memset+0x75>
		uint64 data_block = c;
  800f15:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f18:	99                   	cltd   
  800f19:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f1c:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f1f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f22:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f25:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800f29:	c1 e0 08             	shl    $0x8,%eax
  800f2c:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f2f:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800f32:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f35:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f38:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800f3c:	c1 e0 10             	shl    $0x10,%eax
  800f3f:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f42:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800f45:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f48:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f4b:	89 c2                	mov    %eax,%edx
  800f4d:	b8 00 00 00 00       	mov    $0x0,%eax
  800f52:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f55:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f58:	eb 18                	jmp    800f72 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f5a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f5d:	8d 41 08             	lea    0x8(%ecx),%eax
  800f60:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f63:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f66:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f69:	89 01                	mov    %eax,(%ecx)
  800f6b:	89 51 04             	mov    %edx,0x4(%ecx)
  800f6e:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800f72:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f76:	77 e2                	ja     800f5a <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800f78:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f7c:	74 23                	je     800fa1 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800f7e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f81:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800f84:	eb 0e                	jmp    800f94 <memset+0x91>
			*p8++ = (uint8)c;
  800f86:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f89:	8d 50 01             	lea    0x1(%eax),%edx
  800f8c:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800f8f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f92:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800f94:	8b 45 10             	mov    0x10(%ebp),%eax
  800f97:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f9a:	89 55 10             	mov    %edx,0x10(%ebp)
  800f9d:	85 c0                	test   %eax,%eax
  800f9f:	75 e5                	jne    800f86 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800fa1:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fa4:	c9                   	leave  
  800fa5:	c3                   	ret    

00800fa6 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800fa6:	55                   	push   %ebp
  800fa7:	89 e5                	mov    %esp,%ebp
  800fa9:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800fac:	8b 45 0c             	mov    0xc(%ebp),%eax
  800faf:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800fb2:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800fb8:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fbc:	76 24                	jbe    800fe2 <memcpy+0x3c>
		while(n >= 8){
  800fbe:	eb 1c                	jmp    800fdc <memcpy+0x36>
			*d64 = *s64;
  800fc0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fc3:	8b 50 04             	mov    0x4(%eax),%edx
  800fc6:	8b 00                	mov    (%eax),%eax
  800fc8:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800fcb:	89 01                	mov    %eax,(%ecx)
  800fcd:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800fd0:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800fd4:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800fd8:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800fdc:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fe0:	77 de                	ja     800fc0 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800fe2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fe6:	74 31                	je     801019 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800fe8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800feb:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800fee:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800ff1:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800ff4:	eb 16                	jmp    80100c <memcpy+0x66>
			*d8++ = *s8++;
  800ff6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ff9:	8d 50 01             	lea    0x1(%eax),%edx
  800ffc:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800fff:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801002:	8d 4a 01             	lea    0x1(%edx),%ecx
  801005:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801008:	8a 12                	mov    (%edx),%dl
  80100a:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80100c:	8b 45 10             	mov    0x10(%ebp),%eax
  80100f:	8d 50 ff             	lea    -0x1(%eax),%edx
  801012:	89 55 10             	mov    %edx,0x10(%ebp)
  801015:	85 c0                	test   %eax,%eax
  801017:	75 dd                	jne    800ff6 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801019:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80101c:	c9                   	leave  
  80101d:	c3                   	ret    

0080101e <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80101e:	55                   	push   %ebp
  80101f:	89 e5                	mov    %esp,%ebp
  801021:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801024:	8b 45 0c             	mov    0xc(%ebp),%eax
  801027:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80102a:	8b 45 08             	mov    0x8(%ebp),%eax
  80102d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801030:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801033:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801036:	73 50                	jae    801088 <memmove+0x6a>
  801038:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80103b:	8b 45 10             	mov    0x10(%ebp),%eax
  80103e:	01 d0                	add    %edx,%eax
  801040:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801043:	76 43                	jbe    801088 <memmove+0x6a>
		s += n;
  801045:	8b 45 10             	mov    0x10(%ebp),%eax
  801048:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80104b:	8b 45 10             	mov    0x10(%ebp),%eax
  80104e:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801051:	eb 10                	jmp    801063 <memmove+0x45>
			*--d = *--s;
  801053:	ff 4d f8             	decl   -0x8(%ebp)
  801056:	ff 4d fc             	decl   -0x4(%ebp)
  801059:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80105c:	8a 10                	mov    (%eax),%dl
  80105e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801061:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801063:	8b 45 10             	mov    0x10(%ebp),%eax
  801066:	8d 50 ff             	lea    -0x1(%eax),%edx
  801069:	89 55 10             	mov    %edx,0x10(%ebp)
  80106c:	85 c0                	test   %eax,%eax
  80106e:	75 e3                	jne    801053 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801070:	eb 23                	jmp    801095 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801072:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801075:	8d 50 01             	lea    0x1(%eax),%edx
  801078:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80107b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80107e:	8d 4a 01             	lea    0x1(%edx),%ecx
  801081:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801084:	8a 12                	mov    (%edx),%dl
  801086:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801088:	8b 45 10             	mov    0x10(%ebp),%eax
  80108b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80108e:	89 55 10             	mov    %edx,0x10(%ebp)
  801091:	85 c0                	test   %eax,%eax
  801093:	75 dd                	jne    801072 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801095:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801098:	c9                   	leave  
  801099:	c3                   	ret    

0080109a <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80109a:	55                   	push   %ebp
  80109b:	89 e5                	mov    %esp,%ebp
  80109d:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8010a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8010a6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010a9:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8010ac:	eb 2a                	jmp    8010d8 <memcmp+0x3e>
		if (*s1 != *s2)
  8010ae:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010b1:	8a 10                	mov    (%eax),%dl
  8010b3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010b6:	8a 00                	mov    (%eax),%al
  8010b8:	38 c2                	cmp    %al,%dl
  8010ba:	74 16                	je     8010d2 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8010bc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010bf:	8a 00                	mov    (%eax),%al
  8010c1:	0f b6 d0             	movzbl %al,%edx
  8010c4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010c7:	8a 00                	mov    (%eax),%al
  8010c9:	0f b6 c0             	movzbl %al,%eax
  8010cc:	29 c2                	sub    %eax,%edx
  8010ce:	89 d0                	mov    %edx,%eax
  8010d0:	eb 18                	jmp    8010ea <memcmp+0x50>
		s1++, s2++;
  8010d2:	ff 45 fc             	incl   -0x4(%ebp)
  8010d5:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8010d8:	8b 45 10             	mov    0x10(%ebp),%eax
  8010db:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010de:	89 55 10             	mov    %edx,0x10(%ebp)
  8010e1:	85 c0                	test   %eax,%eax
  8010e3:	75 c9                	jne    8010ae <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8010e5:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8010ea:	c9                   	leave  
  8010eb:	c3                   	ret    

008010ec <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8010ec:	55                   	push   %ebp
  8010ed:	89 e5                	mov    %esp,%ebp
  8010ef:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8010f2:	8b 55 08             	mov    0x8(%ebp),%edx
  8010f5:	8b 45 10             	mov    0x10(%ebp),%eax
  8010f8:	01 d0                	add    %edx,%eax
  8010fa:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8010fd:	eb 15                	jmp    801114 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8010ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801102:	8a 00                	mov    (%eax),%al
  801104:	0f b6 d0             	movzbl %al,%edx
  801107:	8b 45 0c             	mov    0xc(%ebp),%eax
  80110a:	0f b6 c0             	movzbl %al,%eax
  80110d:	39 c2                	cmp    %eax,%edx
  80110f:	74 0d                	je     80111e <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801111:	ff 45 08             	incl   0x8(%ebp)
  801114:	8b 45 08             	mov    0x8(%ebp),%eax
  801117:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80111a:	72 e3                	jb     8010ff <memfind+0x13>
  80111c:	eb 01                	jmp    80111f <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80111e:	90                   	nop
	return (void *) s;
  80111f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801122:	c9                   	leave  
  801123:	c3                   	ret    

00801124 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801124:	55                   	push   %ebp
  801125:	89 e5                	mov    %esp,%ebp
  801127:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80112a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801131:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801138:	eb 03                	jmp    80113d <strtol+0x19>
		s++;
  80113a:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80113d:	8b 45 08             	mov    0x8(%ebp),%eax
  801140:	8a 00                	mov    (%eax),%al
  801142:	3c 20                	cmp    $0x20,%al
  801144:	74 f4                	je     80113a <strtol+0x16>
  801146:	8b 45 08             	mov    0x8(%ebp),%eax
  801149:	8a 00                	mov    (%eax),%al
  80114b:	3c 09                	cmp    $0x9,%al
  80114d:	74 eb                	je     80113a <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80114f:	8b 45 08             	mov    0x8(%ebp),%eax
  801152:	8a 00                	mov    (%eax),%al
  801154:	3c 2b                	cmp    $0x2b,%al
  801156:	75 05                	jne    80115d <strtol+0x39>
		s++;
  801158:	ff 45 08             	incl   0x8(%ebp)
  80115b:	eb 13                	jmp    801170 <strtol+0x4c>
	else if (*s == '-')
  80115d:	8b 45 08             	mov    0x8(%ebp),%eax
  801160:	8a 00                	mov    (%eax),%al
  801162:	3c 2d                	cmp    $0x2d,%al
  801164:	75 0a                	jne    801170 <strtol+0x4c>
		s++, neg = 1;
  801166:	ff 45 08             	incl   0x8(%ebp)
  801169:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801170:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801174:	74 06                	je     80117c <strtol+0x58>
  801176:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80117a:	75 20                	jne    80119c <strtol+0x78>
  80117c:	8b 45 08             	mov    0x8(%ebp),%eax
  80117f:	8a 00                	mov    (%eax),%al
  801181:	3c 30                	cmp    $0x30,%al
  801183:	75 17                	jne    80119c <strtol+0x78>
  801185:	8b 45 08             	mov    0x8(%ebp),%eax
  801188:	40                   	inc    %eax
  801189:	8a 00                	mov    (%eax),%al
  80118b:	3c 78                	cmp    $0x78,%al
  80118d:	75 0d                	jne    80119c <strtol+0x78>
		s += 2, base = 16;
  80118f:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801193:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80119a:	eb 28                	jmp    8011c4 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80119c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011a0:	75 15                	jne    8011b7 <strtol+0x93>
  8011a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a5:	8a 00                	mov    (%eax),%al
  8011a7:	3c 30                	cmp    $0x30,%al
  8011a9:	75 0c                	jne    8011b7 <strtol+0x93>
		s++, base = 8;
  8011ab:	ff 45 08             	incl   0x8(%ebp)
  8011ae:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8011b5:	eb 0d                	jmp    8011c4 <strtol+0xa0>
	else if (base == 0)
  8011b7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011bb:	75 07                	jne    8011c4 <strtol+0xa0>
		base = 10;
  8011bd:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8011c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c7:	8a 00                	mov    (%eax),%al
  8011c9:	3c 2f                	cmp    $0x2f,%al
  8011cb:	7e 19                	jle    8011e6 <strtol+0xc2>
  8011cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d0:	8a 00                	mov    (%eax),%al
  8011d2:	3c 39                	cmp    $0x39,%al
  8011d4:	7f 10                	jg     8011e6 <strtol+0xc2>
			dig = *s - '0';
  8011d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d9:	8a 00                	mov    (%eax),%al
  8011db:	0f be c0             	movsbl %al,%eax
  8011de:	83 e8 30             	sub    $0x30,%eax
  8011e1:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011e4:	eb 42                	jmp    801228 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8011e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e9:	8a 00                	mov    (%eax),%al
  8011eb:	3c 60                	cmp    $0x60,%al
  8011ed:	7e 19                	jle    801208 <strtol+0xe4>
  8011ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f2:	8a 00                	mov    (%eax),%al
  8011f4:	3c 7a                	cmp    $0x7a,%al
  8011f6:	7f 10                	jg     801208 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8011f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011fb:	8a 00                	mov    (%eax),%al
  8011fd:	0f be c0             	movsbl %al,%eax
  801200:	83 e8 57             	sub    $0x57,%eax
  801203:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801206:	eb 20                	jmp    801228 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801208:	8b 45 08             	mov    0x8(%ebp),%eax
  80120b:	8a 00                	mov    (%eax),%al
  80120d:	3c 40                	cmp    $0x40,%al
  80120f:	7e 39                	jle    80124a <strtol+0x126>
  801211:	8b 45 08             	mov    0x8(%ebp),%eax
  801214:	8a 00                	mov    (%eax),%al
  801216:	3c 5a                	cmp    $0x5a,%al
  801218:	7f 30                	jg     80124a <strtol+0x126>
			dig = *s - 'A' + 10;
  80121a:	8b 45 08             	mov    0x8(%ebp),%eax
  80121d:	8a 00                	mov    (%eax),%al
  80121f:	0f be c0             	movsbl %al,%eax
  801222:	83 e8 37             	sub    $0x37,%eax
  801225:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801228:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80122b:	3b 45 10             	cmp    0x10(%ebp),%eax
  80122e:	7d 19                	jge    801249 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801230:	ff 45 08             	incl   0x8(%ebp)
  801233:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801236:	0f af 45 10          	imul   0x10(%ebp),%eax
  80123a:	89 c2                	mov    %eax,%edx
  80123c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80123f:	01 d0                	add    %edx,%eax
  801241:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801244:	e9 7b ff ff ff       	jmp    8011c4 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801249:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80124a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80124e:	74 08                	je     801258 <strtol+0x134>
		*endptr = (char *) s;
  801250:	8b 45 0c             	mov    0xc(%ebp),%eax
  801253:	8b 55 08             	mov    0x8(%ebp),%edx
  801256:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801258:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80125c:	74 07                	je     801265 <strtol+0x141>
  80125e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801261:	f7 d8                	neg    %eax
  801263:	eb 03                	jmp    801268 <strtol+0x144>
  801265:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801268:	c9                   	leave  
  801269:	c3                   	ret    

0080126a <ltostr>:

void
ltostr(long value, char *str)
{
  80126a:	55                   	push   %ebp
  80126b:	89 e5                	mov    %esp,%ebp
  80126d:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801270:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801277:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80127e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801282:	79 13                	jns    801297 <ltostr+0x2d>
	{
		neg = 1;
  801284:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80128b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80128e:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801291:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801294:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801297:	8b 45 08             	mov    0x8(%ebp),%eax
  80129a:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80129f:	99                   	cltd   
  8012a0:	f7 f9                	idiv   %ecx
  8012a2:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8012a5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012a8:	8d 50 01             	lea    0x1(%eax),%edx
  8012ab:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8012ae:	89 c2                	mov    %eax,%edx
  8012b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b3:	01 d0                	add    %edx,%eax
  8012b5:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8012b8:	83 c2 30             	add    $0x30,%edx
  8012bb:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8012bd:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8012c0:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8012c5:	f7 e9                	imul   %ecx
  8012c7:	c1 fa 02             	sar    $0x2,%edx
  8012ca:	89 c8                	mov    %ecx,%eax
  8012cc:	c1 f8 1f             	sar    $0x1f,%eax
  8012cf:	29 c2                	sub    %eax,%edx
  8012d1:	89 d0                	mov    %edx,%eax
  8012d3:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8012d6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012da:	75 bb                	jne    801297 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8012dc:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8012e3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012e6:	48                   	dec    %eax
  8012e7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8012ea:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012ee:	74 3d                	je     80132d <ltostr+0xc3>
		start = 1 ;
  8012f0:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8012f7:	eb 34                	jmp    80132d <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8012f9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012fc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ff:	01 d0                	add    %edx,%eax
  801301:	8a 00                	mov    (%eax),%al
  801303:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801306:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801309:	8b 45 0c             	mov    0xc(%ebp),%eax
  80130c:	01 c2                	add    %eax,%edx
  80130e:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801311:	8b 45 0c             	mov    0xc(%ebp),%eax
  801314:	01 c8                	add    %ecx,%eax
  801316:	8a 00                	mov    (%eax),%al
  801318:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80131a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80131d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801320:	01 c2                	add    %eax,%edx
  801322:	8a 45 eb             	mov    -0x15(%ebp),%al
  801325:	88 02                	mov    %al,(%edx)
		start++ ;
  801327:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80132a:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80132d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801330:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801333:	7c c4                	jl     8012f9 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801335:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801338:	8b 45 0c             	mov    0xc(%ebp),%eax
  80133b:	01 d0                	add    %edx,%eax
  80133d:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801340:	90                   	nop
  801341:	c9                   	leave  
  801342:	c3                   	ret    

00801343 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801343:	55                   	push   %ebp
  801344:	89 e5                	mov    %esp,%ebp
  801346:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801349:	ff 75 08             	pushl  0x8(%ebp)
  80134c:	e8 c4 f9 ff ff       	call   800d15 <strlen>
  801351:	83 c4 04             	add    $0x4,%esp
  801354:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801357:	ff 75 0c             	pushl  0xc(%ebp)
  80135a:	e8 b6 f9 ff ff       	call   800d15 <strlen>
  80135f:	83 c4 04             	add    $0x4,%esp
  801362:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801365:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80136c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801373:	eb 17                	jmp    80138c <strcconcat+0x49>
		final[s] = str1[s] ;
  801375:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801378:	8b 45 10             	mov    0x10(%ebp),%eax
  80137b:	01 c2                	add    %eax,%edx
  80137d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801380:	8b 45 08             	mov    0x8(%ebp),%eax
  801383:	01 c8                	add    %ecx,%eax
  801385:	8a 00                	mov    (%eax),%al
  801387:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801389:	ff 45 fc             	incl   -0x4(%ebp)
  80138c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80138f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801392:	7c e1                	jl     801375 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801394:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80139b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8013a2:	eb 1f                	jmp    8013c3 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8013a4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013a7:	8d 50 01             	lea    0x1(%eax),%edx
  8013aa:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8013ad:	89 c2                	mov    %eax,%edx
  8013af:	8b 45 10             	mov    0x10(%ebp),%eax
  8013b2:	01 c2                	add    %eax,%edx
  8013b4:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8013b7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ba:	01 c8                	add    %ecx,%eax
  8013bc:	8a 00                	mov    (%eax),%al
  8013be:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8013c0:	ff 45 f8             	incl   -0x8(%ebp)
  8013c3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013c6:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013c9:	7c d9                	jl     8013a4 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8013cb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013ce:	8b 45 10             	mov    0x10(%ebp),%eax
  8013d1:	01 d0                	add    %edx,%eax
  8013d3:	c6 00 00             	movb   $0x0,(%eax)
}
  8013d6:	90                   	nop
  8013d7:	c9                   	leave  
  8013d8:	c3                   	ret    

008013d9 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8013d9:	55                   	push   %ebp
  8013da:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8013dc:	8b 45 14             	mov    0x14(%ebp),%eax
  8013df:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8013e5:	8b 45 14             	mov    0x14(%ebp),%eax
  8013e8:	8b 00                	mov    (%eax),%eax
  8013ea:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8013f1:	8b 45 10             	mov    0x10(%ebp),%eax
  8013f4:	01 d0                	add    %edx,%eax
  8013f6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013fc:	eb 0c                	jmp    80140a <strsplit+0x31>
			*string++ = 0;
  8013fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801401:	8d 50 01             	lea    0x1(%eax),%edx
  801404:	89 55 08             	mov    %edx,0x8(%ebp)
  801407:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80140a:	8b 45 08             	mov    0x8(%ebp),%eax
  80140d:	8a 00                	mov    (%eax),%al
  80140f:	84 c0                	test   %al,%al
  801411:	74 18                	je     80142b <strsplit+0x52>
  801413:	8b 45 08             	mov    0x8(%ebp),%eax
  801416:	8a 00                	mov    (%eax),%al
  801418:	0f be c0             	movsbl %al,%eax
  80141b:	50                   	push   %eax
  80141c:	ff 75 0c             	pushl  0xc(%ebp)
  80141f:	e8 83 fa ff ff       	call   800ea7 <strchr>
  801424:	83 c4 08             	add    $0x8,%esp
  801427:	85 c0                	test   %eax,%eax
  801429:	75 d3                	jne    8013fe <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  80142b:	8b 45 08             	mov    0x8(%ebp),%eax
  80142e:	8a 00                	mov    (%eax),%al
  801430:	84 c0                	test   %al,%al
  801432:	74 5a                	je     80148e <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801434:	8b 45 14             	mov    0x14(%ebp),%eax
  801437:	8b 00                	mov    (%eax),%eax
  801439:	83 f8 0f             	cmp    $0xf,%eax
  80143c:	75 07                	jne    801445 <strsplit+0x6c>
		{
			return 0;
  80143e:	b8 00 00 00 00       	mov    $0x0,%eax
  801443:	eb 66                	jmp    8014ab <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801445:	8b 45 14             	mov    0x14(%ebp),%eax
  801448:	8b 00                	mov    (%eax),%eax
  80144a:	8d 48 01             	lea    0x1(%eax),%ecx
  80144d:	8b 55 14             	mov    0x14(%ebp),%edx
  801450:	89 0a                	mov    %ecx,(%edx)
  801452:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801459:	8b 45 10             	mov    0x10(%ebp),%eax
  80145c:	01 c2                	add    %eax,%edx
  80145e:	8b 45 08             	mov    0x8(%ebp),%eax
  801461:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801463:	eb 03                	jmp    801468 <strsplit+0x8f>
			string++;
  801465:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801468:	8b 45 08             	mov    0x8(%ebp),%eax
  80146b:	8a 00                	mov    (%eax),%al
  80146d:	84 c0                	test   %al,%al
  80146f:	74 8b                	je     8013fc <strsplit+0x23>
  801471:	8b 45 08             	mov    0x8(%ebp),%eax
  801474:	8a 00                	mov    (%eax),%al
  801476:	0f be c0             	movsbl %al,%eax
  801479:	50                   	push   %eax
  80147a:	ff 75 0c             	pushl  0xc(%ebp)
  80147d:	e8 25 fa ff ff       	call   800ea7 <strchr>
  801482:	83 c4 08             	add    $0x8,%esp
  801485:	85 c0                	test   %eax,%eax
  801487:	74 dc                	je     801465 <strsplit+0x8c>
			string++;
	}
  801489:	e9 6e ff ff ff       	jmp    8013fc <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80148e:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80148f:	8b 45 14             	mov    0x14(%ebp),%eax
  801492:	8b 00                	mov    (%eax),%eax
  801494:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80149b:	8b 45 10             	mov    0x10(%ebp),%eax
  80149e:	01 d0                	add    %edx,%eax
  8014a0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8014a6:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8014ab:	c9                   	leave  
  8014ac:	c3                   	ret    

008014ad <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8014ad:	55                   	push   %ebp
  8014ae:	89 e5                	mov    %esp,%ebp
  8014b0:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8014b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b6:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8014b9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014c0:	eb 4a                	jmp    80150c <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8014c2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c8:	01 c2                	add    %eax,%edx
  8014ca:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014cd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d0:	01 c8                	add    %ecx,%eax
  8014d2:	8a 00                	mov    (%eax),%al
  8014d4:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8014d6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014dc:	01 d0                	add    %edx,%eax
  8014de:	8a 00                	mov    (%eax),%al
  8014e0:	3c 40                	cmp    $0x40,%al
  8014e2:	7e 25                	jle    801509 <str2lower+0x5c>
  8014e4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014e7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014ea:	01 d0                	add    %edx,%eax
  8014ec:	8a 00                	mov    (%eax),%al
  8014ee:	3c 5a                	cmp    $0x5a,%al
  8014f0:	7f 17                	jg     801509 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8014f2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f8:	01 d0                	add    %edx,%eax
  8014fa:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014fd:	8b 55 08             	mov    0x8(%ebp),%edx
  801500:	01 ca                	add    %ecx,%edx
  801502:	8a 12                	mov    (%edx),%dl
  801504:	83 c2 20             	add    $0x20,%edx
  801507:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801509:	ff 45 fc             	incl   -0x4(%ebp)
  80150c:	ff 75 0c             	pushl  0xc(%ebp)
  80150f:	e8 01 f8 ff ff       	call   800d15 <strlen>
  801514:	83 c4 04             	add    $0x4,%esp
  801517:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80151a:	7f a6                	jg     8014c2 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  80151c:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80151f:	c9                   	leave  
  801520:	c3                   	ret    

00801521 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801521:	55                   	push   %ebp
  801522:	89 e5                	mov    %esp,%ebp
  801524:	57                   	push   %edi
  801525:	56                   	push   %esi
  801526:	53                   	push   %ebx
  801527:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80152a:	8b 45 08             	mov    0x8(%ebp),%eax
  80152d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801530:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801533:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801536:	8b 7d 18             	mov    0x18(%ebp),%edi
  801539:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80153c:	cd 30                	int    $0x30
  80153e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801541:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801544:	83 c4 10             	add    $0x10,%esp
  801547:	5b                   	pop    %ebx
  801548:	5e                   	pop    %esi
  801549:	5f                   	pop    %edi
  80154a:	5d                   	pop    %ebp
  80154b:	c3                   	ret    

0080154c <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80154c:	55                   	push   %ebp
  80154d:	89 e5                	mov    %esp,%ebp
  80154f:	83 ec 04             	sub    $0x4,%esp
  801552:	8b 45 10             	mov    0x10(%ebp),%eax
  801555:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801558:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80155b:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80155f:	8b 45 08             	mov    0x8(%ebp),%eax
  801562:	6a 00                	push   $0x0
  801564:	51                   	push   %ecx
  801565:	52                   	push   %edx
  801566:	ff 75 0c             	pushl  0xc(%ebp)
  801569:	50                   	push   %eax
  80156a:	6a 00                	push   $0x0
  80156c:	e8 b0 ff ff ff       	call   801521 <syscall>
  801571:	83 c4 18             	add    $0x18,%esp
}
  801574:	90                   	nop
  801575:	c9                   	leave  
  801576:	c3                   	ret    

00801577 <sys_cgetc>:

int
sys_cgetc(void)
{
  801577:	55                   	push   %ebp
  801578:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80157a:	6a 00                	push   $0x0
  80157c:	6a 00                	push   $0x0
  80157e:	6a 00                	push   $0x0
  801580:	6a 00                	push   $0x0
  801582:	6a 00                	push   $0x0
  801584:	6a 02                	push   $0x2
  801586:	e8 96 ff ff ff       	call   801521 <syscall>
  80158b:	83 c4 18             	add    $0x18,%esp
}
  80158e:	c9                   	leave  
  80158f:	c3                   	ret    

00801590 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801590:	55                   	push   %ebp
  801591:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801593:	6a 00                	push   $0x0
  801595:	6a 00                	push   $0x0
  801597:	6a 00                	push   $0x0
  801599:	6a 00                	push   $0x0
  80159b:	6a 00                	push   $0x0
  80159d:	6a 03                	push   $0x3
  80159f:	e8 7d ff ff ff       	call   801521 <syscall>
  8015a4:	83 c4 18             	add    $0x18,%esp
}
  8015a7:	90                   	nop
  8015a8:	c9                   	leave  
  8015a9:	c3                   	ret    

008015aa <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8015aa:	55                   	push   %ebp
  8015ab:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8015ad:	6a 00                	push   $0x0
  8015af:	6a 00                	push   $0x0
  8015b1:	6a 00                	push   $0x0
  8015b3:	6a 00                	push   $0x0
  8015b5:	6a 00                	push   $0x0
  8015b7:	6a 04                	push   $0x4
  8015b9:	e8 63 ff ff ff       	call   801521 <syscall>
  8015be:	83 c4 18             	add    $0x18,%esp
}
  8015c1:	90                   	nop
  8015c2:	c9                   	leave  
  8015c3:	c3                   	ret    

008015c4 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8015c4:	55                   	push   %ebp
  8015c5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8015c7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8015cd:	6a 00                	push   $0x0
  8015cf:	6a 00                	push   $0x0
  8015d1:	6a 00                	push   $0x0
  8015d3:	52                   	push   %edx
  8015d4:	50                   	push   %eax
  8015d5:	6a 08                	push   $0x8
  8015d7:	e8 45 ff ff ff       	call   801521 <syscall>
  8015dc:	83 c4 18             	add    $0x18,%esp
}
  8015df:	c9                   	leave  
  8015e0:	c3                   	ret    

008015e1 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8015e1:	55                   	push   %ebp
  8015e2:	89 e5                	mov    %esp,%ebp
  8015e4:	56                   	push   %esi
  8015e5:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8015e6:	8b 75 18             	mov    0x18(%ebp),%esi
  8015e9:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8015ec:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8015ef:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f5:	56                   	push   %esi
  8015f6:	53                   	push   %ebx
  8015f7:	51                   	push   %ecx
  8015f8:	52                   	push   %edx
  8015f9:	50                   	push   %eax
  8015fa:	6a 09                	push   $0x9
  8015fc:	e8 20 ff ff ff       	call   801521 <syscall>
  801601:	83 c4 18             	add    $0x18,%esp
}
  801604:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801607:	5b                   	pop    %ebx
  801608:	5e                   	pop    %esi
  801609:	5d                   	pop    %ebp
  80160a:	c3                   	ret    

0080160b <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80160b:	55                   	push   %ebp
  80160c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80160e:	6a 00                	push   $0x0
  801610:	6a 00                	push   $0x0
  801612:	6a 00                	push   $0x0
  801614:	6a 00                	push   $0x0
  801616:	ff 75 08             	pushl  0x8(%ebp)
  801619:	6a 0a                	push   $0xa
  80161b:	e8 01 ff ff ff       	call   801521 <syscall>
  801620:	83 c4 18             	add    $0x18,%esp
}
  801623:	c9                   	leave  
  801624:	c3                   	ret    

00801625 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801625:	55                   	push   %ebp
  801626:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801628:	6a 00                	push   $0x0
  80162a:	6a 00                	push   $0x0
  80162c:	6a 00                	push   $0x0
  80162e:	ff 75 0c             	pushl  0xc(%ebp)
  801631:	ff 75 08             	pushl  0x8(%ebp)
  801634:	6a 0b                	push   $0xb
  801636:	e8 e6 fe ff ff       	call   801521 <syscall>
  80163b:	83 c4 18             	add    $0x18,%esp
}
  80163e:	c9                   	leave  
  80163f:	c3                   	ret    

00801640 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801640:	55                   	push   %ebp
  801641:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801643:	6a 00                	push   $0x0
  801645:	6a 00                	push   $0x0
  801647:	6a 00                	push   $0x0
  801649:	6a 00                	push   $0x0
  80164b:	6a 00                	push   $0x0
  80164d:	6a 0c                	push   $0xc
  80164f:	e8 cd fe ff ff       	call   801521 <syscall>
  801654:	83 c4 18             	add    $0x18,%esp
}
  801657:	c9                   	leave  
  801658:	c3                   	ret    

00801659 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801659:	55                   	push   %ebp
  80165a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80165c:	6a 00                	push   $0x0
  80165e:	6a 00                	push   $0x0
  801660:	6a 00                	push   $0x0
  801662:	6a 00                	push   $0x0
  801664:	6a 00                	push   $0x0
  801666:	6a 0d                	push   $0xd
  801668:	e8 b4 fe ff ff       	call   801521 <syscall>
  80166d:	83 c4 18             	add    $0x18,%esp
}
  801670:	c9                   	leave  
  801671:	c3                   	ret    

00801672 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801672:	55                   	push   %ebp
  801673:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801675:	6a 00                	push   $0x0
  801677:	6a 00                	push   $0x0
  801679:	6a 00                	push   $0x0
  80167b:	6a 00                	push   $0x0
  80167d:	6a 00                	push   $0x0
  80167f:	6a 0e                	push   $0xe
  801681:	e8 9b fe ff ff       	call   801521 <syscall>
  801686:	83 c4 18             	add    $0x18,%esp
}
  801689:	c9                   	leave  
  80168a:	c3                   	ret    

0080168b <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80168b:	55                   	push   %ebp
  80168c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80168e:	6a 00                	push   $0x0
  801690:	6a 00                	push   $0x0
  801692:	6a 00                	push   $0x0
  801694:	6a 00                	push   $0x0
  801696:	6a 00                	push   $0x0
  801698:	6a 0f                	push   $0xf
  80169a:	e8 82 fe ff ff       	call   801521 <syscall>
  80169f:	83 c4 18             	add    $0x18,%esp
}
  8016a2:	c9                   	leave  
  8016a3:	c3                   	ret    

008016a4 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8016a4:	55                   	push   %ebp
  8016a5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8016a7:	6a 00                	push   $0x0
  8016a9:	6a 00                	push   $0x0
  8016ab:	6a 00                	push   $0x0
  8016ad:	6a 00                	push   $0x0
  8016af:	ff 75 08             	pushl  0x8(%ebp)
  8016b2:	6a 10                	push   $0x10
  8016b4:	e8 68 fe ff ff       	call   801521 <syscall>
  8016b9:	83 c4 18             	add    $0x18,%esp
}
  8016bc:	c9                   	leave  
  8016bd:	c3                   	ret    

008016be <sys_scarce_memory>:

void sys_scarce_memory()
{
  8016be:	55                   	push   %ebp
  8016bf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8016c1:	6a 00                	push   $0x0
  8016c3:	6a 00                	push   $0x0
  8016c5:	6a 00                	push   $0x0
  8016c7:	6a 00                	push   $0x0
  8016c9:	6a 00                	push   $0x0
  8016cb:	6a 11                	push   $0x11
  8016cd:	e8 4f fe ff ff       	call   801521 <syscall>
  8016d2:	83 c4 18             	add    $0x18,%esp
}
  8016d5:	90                   	nop
  8016d6:	c9                   	leave  
  8016d7:	c3                   	ret    

008016d8 <sys_cputc>:

void
sys_cputc(const char c)
{
  8016d8:	55                   	push   %ebp
  8016d9:	89 e5                	mov    %esp,%ebp
  8016db:	83 ec 04             	sub    $0x4,%esp
  8016de:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e1:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8016e4:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8016e8:	6a 00                	push   $0x0
  8016ea:	6a 00                	push   $0x0
  8016ec:	6a 00                	push   $0x0
  8016ee:	6a 00                	push   $0x0
  8016f0:	50                   	push   %eax
  8016f1:	6a 01                	push   $0x1
  8016f3:	e8 29 fe ff ff       	call   801521 <syscall>
  8016f8:	83 c4 18             	add    $0x18,%esp
}
  8016fb:	90                   	nop
  8016fc:	c9                   	leave  
  8016fd:	c3                   	ret    

008016fe <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8016fe:	55                   	push   %ebp
  8016ff:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801701:	6a 00                	push   $0x0
  801703:	6a 00                	push   $0x0
  801705:	6a 00                	push   $0x0
  801707:	6a 00                	push   $0x0
  801709:	6a 00                	push   $0x0
  80170b:	6a 14                	push   $0x14
  80170d:	e8 0f fe ff ff       	call   801521 <syscall>
  801712:	83 c4 18             	add    $0x18,%esp
}
  801715:	90                   	nop
  801716:	c9                   	leave  
  801717:	c3                   	ret    

00801718 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801718:	55                   	push   %ebp
  801719:	89 e5                	mov    %esp,%ebp
  80171b:	83 ec 04             	sub    $0x4,%esp
  80171e:	8b 45 10             	mov    0x10(%ebp),%eax
  801721:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801724:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801727:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80172b:	8b 45 08             	mov    0x8(%ebp),%eax
  80172e:	6a 00                	push   $0x0
  801730:	51                   	push   %ecx
  801731:	52                   	push   %edx
  801732:	ff 75 0c             	pushl  0xc(%ebp)
  801735:	50                   	push   %eax
  801736:	6a 15                	push   $0x15
  801738:	e8 e4 fd ff ff       	call   801521 <syscall>
  80173d:	83 c4 18             	add    $0x18,%esp
}
  801740:	c9                   	leave  
  801741:	c3                   	ret    

00801742 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801742:	55                   	push   %ebp
  801743:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801745:	8b 55 10             	mov    0x10(%ebp),%edx
  801748:	8b 45 0c             	mov    0xc(%ebp),%eax
  80174b:	6a 00                	push   $0x0
  80174d:	6a 00                	push   $0x0
  80174f:	52                   	push   %edx
  801750:	50                   	push   %eax
  801751:	ff 75 08             	pushl  0x8(%ebp)
  801754:	6a 16                	push   $0x16
  801756:	e8 c6 fd ff ff       	call   801521 <syscall>
  80175b:	83 c4 18             	add    $0x18,%esp
}
  80175e:	c9                   	leave  
  80175f:	c3                   	ret    

00801760 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801760:	55                   	push   %ebp
  801761:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801763:	8b 55 0c             	mov    0xc(%ebp),%edx
  801766:	8b 45 08             	mov    0x8(%ebp),%eax
  801769:	6a 00                	push   $0x0
  80176b:	6a 00                	push   $0x0
  80176d:	6a 00                	push   $0x0
  80176f:	52                   	push   %edx
  801770:	50                   	push   %eax
  801771:	6a 17                	push   $0x17
  801773:	e8 a9 fd ff ff       	call   801521 <syscall>
  801778:	83 c4 18             	add    $0x18,%esp
}
  80177b:	c9                   	leave  
  80177c:	c3                   	ret    

0080177d <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80177d:	55                   	push   %ebp
  80177e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801780:	8b 55 0c             	mov    0xc(%ebp),%edx
  801783:	8b 45 08             	mov    0x8(%ebp),%eax
  801786:	6a 00                	push   $0x0
  801788:	6a 00                	push   $0x0
  80178a:	6a 00                	push   $0x0
  80178c:	52                   	push   %edx
  80178d:	50                   	push   %eax
  80178e:	6a 18                	push   $0x18
  801790:	e8 8c fd ff ff       	call   801521 <syscall>
  801795:	83 c4 18             	add    $0x18,%esp
}
  801798:	c9                   	leave  
  801799:	c3                   	ret    

0080179a <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80179a:	55                   	push   %ebp
  80179b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80179d:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a0:	6a 00                	push   $0x0
  8017a2:	ff 75 14             	pushl  0x14(%ebp)
  8017a5:	ff 75 10             	pushl  0x10(%ebp)
  8017a8:	ff 75 0c             	pushl  0xc(%ebp)
  8017ab:	50                   	push   %eax
  8017ac:	6a 19                	push   $0x19
  8017ae:	e8 6e fd ff ff       	call   801521 <syscall>
  8017b3:	83 c4 18             	add    $0x18,%esp
}
  8017b6:	c9                   	leave  
  8017b7:	c3                   	ret    

008017b8 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8017b8:	55                   	push   %ebp
  8017b9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8017bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8017be:	6a 00                	push   $0x0
  8017c0:	6a 00                	push   $0x0
  8017c2:	6a 00                	push   $0x0
  8017c4:	6a 00                	push   $0x0
  8017c6:	50                   	push   %eax
  8017c7:	6a 1a                	push   $0x1a
  8017c9:	e8 53 fd ff ff       	call   801521 <syscall>
  8017ce:	83 c4 18             	add    $0x18,%esp
}
  8017d1:	90                   	nop
  8017d2:	c9                   	leave  
  8017d3:	c3                   	ret    

008017d4 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8017d4:	55                   	push   %ebp
  8017d5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8017d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8017da:	6a 00                	push   $0x0
  8017dc:	6a 00                	push   $0x0
  8017de:	6a 00                	push   $0x0
  8017e0:	6a 00                	push   $0x0
  8017e2:	50                   	push   %eax
  8017e3:	6a 1b                	push   $0x1b
  8017e5:	e8 37 fd ff ff       	call   801521 <syscall>
  8017ea:	83 c4 18             	add    $0x18,%esp
}
  8017ed:	c9                   	leave  
  8017ee:	c3                   	ret    

008017ef <sys_getenvid>:

int32 sys_getenvid(void)
{
  8017ef:	55                   	push   %ebp
  8017f0:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8017f2:	6a 00                	push   $0x0
  8017f4:	6a 00                	push   $0x0
  8017f6:	6a 00                	push   $0x0
  8017f8:	6a 00                	push   $0x0
  8017fa:	6a 00                	push   $0x0
  8017fc:	6a 05                	push   $0x5
  8017fe:	e8 1e fd ff ff       	call   801521 <syscall>
  801803:	83 c4 18             	add    $0x18,%esp
}
  801806:	c9                   	leave  
  801807:	c3                   	ret    

00801808 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801808:	55                   	push   %ebp
  801809:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80180b:	6a 00                	push   $0x0
  80180d:	6a 00                	push   $0x0
  80180f:	6a 00                	push   $0x0
  801811:	6a 00                	push   $0x0
  801813:	6a 00                	push   $0x0
  801815:	6a 06                	push   $0x6
  801817:	e8 05 fd ff ff       	call   801521 <syscall>
  80181c:	83 c4 18             	add    $0x18,%esp
}
  80181f:	c9                   	leave  
  801820:	c3                   	ret    

00801821 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801821:	55                   	push   %ebp
  801822:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801824:	6a 00                	push   $0x0
  801826:	6a 00                	push   $0x0
  801828:	6a 00                	push   $0x0
  80182a:	6a 00                	push   $0x0
  80182c:	6a 00                	push   $0x0
  80182e:	6a 07                	push   $0x7
  801830:	e8 ec fc ff ff       	call   801521 <syscall>
  801835:	83 c4 18             	add    $0x18,%esp
}
  801838:	c9                   	leave  
  801839:	c3                   	ret    

0080183a <sys_exit_env>:


void sys_exit_env(void)
{
  80183a:	55                   	push   %ebp
  80183b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80183d:	6a 00                	push   $0x0
  80183f:	6a 00                	push   $0x0
  801841:	6a 00                	push   $0x0
  801843:	6a 00                	push   $0x0
  801845:	6a 00                	push   $0x0
  801847:	6a 1c                	push   $0x1c
  801849:	e8 d3 fc ff ff       	call   801521 <syscall>
  80184e:	83 c4 18             	add    $0x18,%esp
}
  801851:	90                   	nop
  801852:	c9                   	leave  
  801853:	c3                   	ret    

00801854 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801854:	55                   	push   %ebp
  801855:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801857:	6a 00                	push   $0x0
  801859:	6a 00                	push   $0x0
  80185b:	ff 75 10             	pushl  0x10(%ebp)
  80185e:	ff 75 0c             	pushl  0xc(%ebp)
  801861:	ff 75 08             	pushl  0x8(%ebp)
  801864:	6a 13                	push   $0x13
  801866:	e8 b6 fc ff ff       	call   801521 <syscall>
  80186b:	83 c4 18             	add    $0x18,%esp
	return ;
  80186e:	90                   	nop
}
  80186f:	c9                   	leave  
  801870:	c3                   	ret    

00801871 <sys_rcr2>:
uint32 sys_rcr2()
{
  801871:	55                   	push   %ebp
  801872:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801874:	6a 00                	push   $0x0
  801876:	6a 00                	push   $0x0
  801878:	6a 00                	push   $0x0
  80187a:	6a 00                	push   $0x0
  80187c:	6a 00                	push   $0x0
  80187e:	6a 1e                	push   $0x1e
  801880:	e8 9c fc ff ff       	call   801521 <syscall>
  801885:	83 c4 18             	add    $0x18,%esp
}
  801888:	c9                   	leave  
  801889:	c3                   	ret    

0080188a <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80188a:	55                   	push   %ebp
  80188b:	89 e5                	mov    %esp,%ebp
  80188d:	83 ec 04             	sub    $0x4,%esp
  801890:	8b 45 08             	mov    0x8(%ebp),%eax
  801893:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801896:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80189a:	6a 00                	push   $0x0
  80189c:	6a 00                	push   $0x0
  80189e:	6a 00                	push   $0x0
  8018a0:	6a 00                	push   $0x0
  8018a2:	50                   	push   %eax
  8018a3:	6a 1f                	push   $0x1f
  8018a5:	e8 77 fc ff ff       	call   801521 <syscall>
  8018aa:	83 c4 18             	add    $0x18,%esp
	return ;
  8018ad:	90                   	nop
}
  8018ae:	c9                   	leave  
  8018af:	c3                   	ret    

008018b0 <rsttst>:
void rsttst()
{
  8018b0:	55                   	push   %ebp
  8018b1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8018b3:	6a 00                	push   $0x0
  8018b5:	6a 00                	push   $0x0
  8018b7:	6a 00                	push   $0x0
  8018b9:	6a 00                	push   $0x0
  8018bb:	6a 00                	push   $0x0
  8018bd:	6a 21                	push   $0x21
  8018bf:	e8 5d fc ff ff       	call   801521 <syscall>
  8018c4:	83 c4 18             	add    $0x18,%esp
	return ;
  8018c7:	90                   	nop
}
  8018c8:	c9                   	leave  
  8018c9:	c3                   	ret    

008018ca <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8018ca:	55                   	push   %ebp
  8018cb:	89 e5                	mov    %esp,%ebp
  8018cd:	83 ec 04             	sub    $0x4,%esp
  8018d0:	8b 45 14             	mov    0x14(%ebp),%eax
  8018d3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8018d6:	8b 55 18             	mov    0x18(%ebp),%edx
  8018d9:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8018dd:	52                   	push   %edx
  8018de:	50                   	push   %eax
  8018df:	ff 75 10             	pushl  0x10(%ebp)
  8018e2:	ff 75 0c             	pushl  0xc(%ebp)
  8018e5:	ff 75 08             	pushl  0x8(%ebp)
  8018e8:	6a 20                	push   $0x20
  8018ea:	e8 32 fc ff ff       	call   801521 <syscall>
  8018ef:	83 c4 18             	add    $0x18,%esp
	return ;
  8018f2:	90                   	nop
}
  8018f3:	c9                   	leave  
  8018f4:	c3                   	ret    

008018f5 <chktst>:
void chktst(uint32 n)
{
  8018f5:	55                   	push   %ebp
  8018f6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8018f8:	6a 00                	push   $0x0
  8018fa:	6a 00                	push   $0x0
  8018fc:	6a 00                	push   $0x0
  8018fe:	6a 00                	push   $0x0
  801900:	ff 75 08             	pushl  0x8(%ebp)
  801903:	6a 22                	push   $0x22
  801905:	e8 17 fc ff ff       	call   801521 <syscall>
  80190a:	83 c4 18             	add    $0x18,%esp
	return ;
  80190d:	90                   	nop
}
  80190e:	c9                   	leave  
  80190f:	c3                   	ret    

00801910 <inctst>:

void inctst()
{
  801910:	55                   	push   %ebp
  801911:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801913:	6a 00                	push   $0x0
  801915:	6a 00                	push   $0x0
  801917:	6a 00                	push   $0x0
  801919:	6a 00                	push   $0x0
  80191b:	6a 00                	push   $0x0
  80191d:	6a 23                	push   $0x23
  80191f:	e8 fd fb ff ff       	call   801521 <syscall>
  801924:	83 c4 18             	add    $0x18,%esp
	return ;
  801927:	90                   	nop
}
  801928:	c9                   	leave  
  801929:	c3                   	ret    

0080192a <gettst>:
uint32 gettst()
{
  80192a:	55                   	push   %ebp
  80192b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80192d:	6a 00                	push   $0x0
  80192f:	6a 00                	push   $0x0
  801931:	6a 00                	push   $0x0
  801933:	6a 00                	push   $0x0
  801935:	6a 00                	push   $0x0
  801937:	6a 24                	push   $0x24
  801939:	e8 e3 fb ff ff       	call   801521 <syscall>
  80193e:	83 c4 18             	add    $0x18,%esp
}
  801941:	c9                   	leave  
  801942:	c3                   	ret    

00801943 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801943:	55                   	push   %ebp
  801944:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801946:	6a 00                	push   $0x0
  801948:	6a 00                	push   $0x0
  80194a:	6a 00                	push   $0x0
  80194c:	6a 00                	push   $0x0
  80194e:	6a 00                	push   $0x0
  801950:	6a 25                	push   $0x25
  801952:	e8 ca fb ff ff       	call   801521 <syscall>
  801957:	83 c4 18             	add    $0x18,%esp
  80195a:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  80195f:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801964:	c9                   	leave  
  801965:	c3                   	ret    

00801966 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801966:	55                   	push   %ebp
  801967:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801969:	8b 45 08             	mov    0x8(%ebp),%eax
  80196c:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801971:	6a 00                	push   $0x0
  801973:	6a 00                	push   $0x0
  801975:	6a 00                	push   $0x0
  801977:	6a 00                	push   $0x0
  801979:	ff 75 08             	pushl  0x8(%ebp)
  80197c:	6a 26                	push   $0x26
  80197e:	e8 9e fb ff ff       	call   801521 <syscall>
  801983:	83 c4 18             	add    $0x18,%esp
	return ;
  801986:	90                   	nop
}
  801987:	c9                   	leave  
  801988:	c3                   	ret    

00801989 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801989:	55                   	push   %ebp
  80198a:	89 e5                	mov    %esp,%ebp
  80198c:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80198d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801990:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801993:	8b 55 0c             	mov    0xc(%ebp),%edx
  801996:	8b 45 08             	mov    0x8(%ebp),%eax
  801999:	6a 00                	push   $0x0
  80199b:	53                   	push   %ebx
  80199c:	51                   	push   %ecx
  80199d:	52                   	push   %edx
  80199e:	50                   	push   %eax
  80199f:	6a 27                	push   $0x27
  8019a1:	e8 7b fb ff ff       	call   801521 <syscall>
  8019a6:	83 c4 18             	add    $0x18,%esp
}
  8019a9:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8019ac:	c9                   	leave  
  8019ad:	c3                   	ret    

008019ae <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8019ae:	55                   	push   %ebp
  8019af:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8019b1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8019b7:	6a 00                	push   $0x0
  8019b9:	6a 00                	push   $0x0
  8019bb:	6a 00                	push   $0x0
  8019bd:	52                   	push   %edx
  8019be:	50                   	push   %eax
  8019bf:	6a 28                	push   $0x28
  8019c1:	e8 5b fb ff ff       	call   801521 <syscall>
  8019c6:	83 c4 18             	add    $0x18,%esp
}
  8019c9:	c9                   	leave  
  8019ca:	c3                   	ret    

008019cb <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8019cb:	55                   	push   %ebp
  8019cc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8019ce:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8019d1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8019d7:	6a 00                	push   $0x0
  8019d9:	51                   	push   %ecx
  8019da:	ff 75 10             	pushl  0x10(%ebp)
  8019dd:	52                   	push   %edx
  8019de:	50                   	push   %eax
  8019df:	6a 29                	push   $0x29
  8019e1:	e8 3b fb ff ff       	call   801521 <syscall>
  8019e6:	83 c4 18             	add    $0x18,%esp
}
  8019e9:	c9                   	leave  
  8019ea:	c3                   	ret    

008019eb <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8019eb:	55                   	push   %ebp
  8019ec:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8019ee:	6a 00                	push   $0x0
  8019f0:	6a 00                	push   $0x0
  8019f2:	ff 75 10             	pushl  0x10(%ebp)
  8019f5:	ff 75 0c             	pushl  0xc(%ebp)
  8019f8:	ff 75 08             	pushl  0x8(%ebp)
  8019fb:	6a 12                	push   $0x12
  8019fd:	e8 1f fb ff ff       	call   801521 <syscall>
  801a02:	83 c4 18             	add    $0x18,%esp
	return ;
  801a05:	90                   	nop
}
  801a06:	c9                   	leave  
  801a07:	c3                   	ret    

00801a08 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801a08:	55                   	push   %ebp
  801a09:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801a0b:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a0e:	8b 45 08             	mov    0x8(%ebp),%eax
  801a11:	6a 00                	push   $0x0
  801a13:	6a 00                	push   $0x0
  801a15:	6a 00                	push   $0x0
  801a17:	52                   	push   %edx
  801a18:	50                   	push   %eax
  801a19:	6a 2a                	push   $0x2a
  801a1b:	e8 01 fb ff ff       	call   801521 <syscall>
  801a20:	83 c4 18             	add    $0x18,%esp
	return;
  801a23:	90                   	nop
}
  801a24:	c9                   	leave  
  801a25:	c3                   	ret    

00801a26 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801a26:	55                   	push   %ebp
  801a27:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801a29:	6a 00                	push   $0x0
  801a2b:	6a 00                	push   $0x0
  801a2d:	6a 00                	push   $0x0
  801a2f:	6a 00                	push   $0x0
  801a31:	6a 00                	push   $0x0
  801a33:	6a 2b                	push   $0x2b
  801a35:	e8 e7 fa ff ff       	call   801521 <syscall>
  801a3a:	83 c4 18             	add    $0x18,%esp
}
  801a3d:	c9                   	leave  
  801a3e:	c3                   	ret    

00801a3f <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801a3f:	55                   	push   %ebp
  801a40:	89 e5                	mov    %esp,%ebp
  801a42:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801a45:	83 ec 04             	sub    $0x4,%esp
  801a48:	68 a8 24 80 00       	push   $0x8024a8
  801a4d:	68 0a 01 00 00       	push   $0x10a
  801a52:	68 b8 24 80 00       	push   $0x8024b8
  801a57:	e8 12 e9 ff ff       	call   80036e <_panic>

00801a5c <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801a5c:	55                   	push   %ebp
  801a5d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801a5f:	6a 00                	push   $0x0
  801a61:	6a 00                	push   $0x0
  801a63:	6a 00                	push   $0x0
  801a65:	ff 75 0c             	pushl  0xc(%ebp)
  801a68:	ff 75 08             	pushl  0x8(%ebp)
  801a6b:	6a 33                	push   $0x33
  801a6d:	e8 af fa ff ff       	call   801521 <syscall>
  801a72:	83 c4 18             	add    $0x18,%esp
	return;
  801a75:	90                   	nop
}
  801a76:	c9                   	leave  
  801a77:	c3                   	ret    

00801a78 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801a78:	55                   	push   %ebp
  801a79:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801a7b:	6a 00                	push   $0x0
  801a7d:	6a 00                	push   $0x0
  801a7f:	6a 00                	push   $0x0
  801a81:	ff 75 0c             	pushl  0xc(%ebp)
  801a84:	ff 75 08             	pushl  0x8(%ebp)
  801a87:	6a 34                	push   $0x34
  801a89:	e8 93 fa ff ff       	call   801521 <syscall>
  801a8e:	83 c4 18             	add    $0x18,%esp
	return ;
  801a91:	90                   	nop
}
  801a92:	c9                   	leave  
  801a93:	c3                   	ret    

00801a94 <__udivdi3>:
  801a94:	55                   	push   %ebp
  801a95:	57                   	push   %edi
  801a96:	56                   	push   %esi
  801a97:	53                   	push   %ebx
  801a98:	83 ec 1c             	sub    $0x1c,%esp
  801a9b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801a9f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801aa3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801aa7:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801aab:	89 ca                	mov    %ecx,%edx
  801aad:	89 f8                	mov    %edi,%eax
  801aaf:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801ab3:	85 f6                	test   %esi,%esi
  801ab5:	75 2d                	jne    801ae4 <__udivdi3+0x50>
  801ab7:	39 cf                	cmp    %ecx,%edi
  801ab9:	77 65                	ja     801b20 <__udivdi3+0x8c>
  801abb:	89 fd                	mov    %edi,%ebp
  801abd:	85 ff                	test   %edi,%edi
  801abf:	75 0b                	jne    801acc <__udivdi3+0x38>
  801ac1:	b8 01 00 00 00       	mov    $0x1,%eax
  801ac6:	31 d2                	xor    %edx,%edx
  801ac8:	f7 f7                	div    %edi
  801aca:	89 c5                	mov    %eax,%ebp
  801acc:	31 d2                	xor    %edx,%edx
  801ace:	89 c8                	mov    %ecx,%eax
  801ad0:	f7 f5                	div    %ebp
  801ad2:	89 c1                	mov    %eax,%ecx
  801ad4:	89 d8                	mov    %ebx,%eax
  801ad6:	f7 f5                	div    %ebp
  801ad8:	89 cf                	mov    %ecx,%edi
  801ada:	89 fa                	mov    %edi,%edx
  801adc:	83 c4 1c             	add    $0x1c,%esp
  801adf:	5b                   	pop    %ebx
  801ae0:	5e                   	pop    %esi
  801ae1:	5f                   	pop    %edi
  801ae2:	5d                   	pop    %ebp
  801ae3:	c3                   	ret    
  801ae4:	39 ce                	cmp    %ecx,%esi
  801ae6:	77 28                	ja     801b10 <__udivdi3+0x7c>
  801ae8:	0f bd fe             	bsr    %esi,%edi
  801aeb:	83 f7 1f             	xor    $0x1f,%edi
  801aee:	75 40                	jne    801b30 <__udivdi3+0x9c>
  801af0:	39 ce                	cmp    %ecx,%esi
  801af2:	72 0a                	jb     801afe <__udivdi3+0x6a>
  801af4:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801af8:	0f 87 9e 00 00 00    	ja     801b9c <__udivdi3+0x108>
  801afe:	b8 01 00 00 00       	mov    $0x1,%eax
  801b03:	89 fa                	mov    %edi,%edx
  801b05:	83 c4 1c             	add    $0x1c,%esp
  801b08:	5b                   	pop    %ebx
  801b09:	5e                   	pop    %esi
  801b0a:	5f                   	pop    %edi
  801b0b:	5d                   	pop    %ebp
  801b0c:	c3                   	ret    
  801b0d:	8d 76 00             	lea    0x0(%esi),%esi
  801b10:	31 ff                	xor    %edi,%edi
  801b12:	31 c0                	xor    %eax,%eax
  801b14:	89 fa                	mov    %edi,%edx
  801b16:	83 c4 1c             	add    $0x1c,%esp
  801b19:	5b                   	pop    %ebx
  801b1a:	5e                   	pop    %esi
  801b1b:	5f                   	pop    %edi
  801b1c:	5d                   	pop    %ebp
  801b1d:	c3                   	ret    
  801b1e:	66 90                	xchg   %ax,%ax
  801b20:	89 d8                	mov    %ebx,%eax
  801b22:	f7 f7                	div    %edi
  801b24:	31 ff                	xor    %edi,%edi
  801b26:	89 fa                	mov    %edi,%edx
  801b28:	83 c4 1c             	add    $0x1c,%esp
  801b2b:	5b                   	pop    %ebx
  801b2c:	5e                   	pop    %esi
  801b2d:	5f                   	pop    %edi
  801b2e:	5d                   	pop    %ebp
  801b2f:	c3                   	ret    
  801b30:	bd 20 00 00 00       	mov    $0x20,%ebp
  801b35:	89 eb                	mov    %ebp,%ebx
  801b37:	29 fb                	sub    %edi,%ebx
  801b39:	89 f9                	mov    %edi,%ecx
  801b3b:	d3 e6                	shl    %cl,%esi
  801b3d:	89 c5                	mov    %eax,%ebp
  801b3f:	88 d9                	mov    %bl,%cl
  801b41:	d3 ed                	shr    %cl,%ebp
  801b43:	89 e9                	mov    %ebp,%ecx
  801b45:	09 f1                	or     %esi,%ecx
  801b47:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801b4b:	89 f9                	mov    %edi,%ecx
  801b4d:	d3 e0                	shl    %cl,%eax
  801b4f:	89 c5                	mov    %eax,%ebp
  801b51:	89 d6                	mov    %edx,%esi
  801b53:	88 d9                	mov    %bl,%cl
  801b55:	d3 ee                	shr    %cl,%esi
  801b57:	89 f9                	mov    %edi,%ecx
  801b59:	d3 e2                	shl    %cl,%edx
  801b5b:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b5f:	88 d9                	mov    %bl,%cl
  801b61:	d3 e8                	shr    %cl,%eax
  801b63:	09 c2                	or     %eax,%edx
  801b65:	89 d0                	mov    %edx,%eax
  801b67:	89 f2                	mov    %esi,%edx
  801b69:	f7 74 24 0c          	divl   0xc(%esp)
  801b6d:	89 d6                	mov    %edx,%esi
  801b6f:	89 c3                	mov    %eax,%ebx
  801b71:	f7 e5                	mul    %ebp
  801b73:	39 d6                	cmp    %edx,%esi
  801b75:	72 19                	jb     801b90 <__udivdi3+0xfc>
  801b77:	74 0b                	je     801b84 <__udivdi3+0xf0>
  801b79:	89 d8                	mov    %ebx,%eax
  801b7b:	31 ff                	xor    %edi,%edi
  801b7d:	e9 58 ff ff ff       	jmp    801ada <__udivdi3+0x46>
  801b82:	66 90                	xchg   %ax,%ax
  801b84:	8b 54 24 08          	mov    0x8(%esp),%edx
  801b88:	89 f9                	mov    %edi,%ecx
  801b8a:	d3 e2                	shl    %cl,%edx
  801b8c:	39 c2                	cmp    %eax,%edx
  801b8e:	73 e9                	jae    801b79 <__udivdi3+0xe5>
  801b90:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801b93:	31 ff                	xor    %edi,%edi
  801b95:	e9 40 ff ff ff       	jmp    801ada <__udivdi3+0x46>
  801b9a:	66 90                	xchg   %ax,%ax
  801b9c:	31 c0                	xor    %eax,%eax
  801b9e:	e9 37 ff ff ff       	jmp    801ada <__udivdi3+0x46>
  801ba3:	90                   	nop

00801ba4 <__umoddi3>:
  801ba4:	55                   	push   %ebp
  801ba5:	57                   	push   %edi
  801ba6:	56                   	push   %esi
  801ba7:	53                   	push   %ebx
  801ba8:	83 ec 1c             	sub    $0x1c,%esp
  801bab:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801baf:	8b 74 24 34          	mov    0x34(%esp),%esi
  801bb3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801bb7:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801bbb:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801bbf:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801bc3:	89 f3                	mov    %esi,%ebx
  801bc5:	89 fa                	mov    %edi,%edx
  801bc7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801bcb:	89 34 24             	mov    %esi,(%esp)
  801bce:	85 c0                	test   %eax,%eax
  801bd0:	75 1a                	jne    801bec <__umoddi3+0x48>
  801bd2:	39 f7                	cmp    %esi,%edi
  801bd4:	0f 86 a2 00 00 00    	jbe    801c7c <__umoddi3+0xd8>
  801bda:	89 c8                	mov    %ecx,%eax
  801bdc:	89 f2                	mov    %esi,%edx
  801bde:	f7 f7                	div    %edi
  801be0:	89 d0                	mov    %edx,%eax
  801be2:	31 d2                	xor    %edx,%edx
  801be4:	83 c4 1c             	add    $0x1c,%esp
  801be7:	5b                   	pop    %ebx
  801be8:	5e                   	pop    %esi
  801be9:	5f                   	pop    %edi
  801bea:	5d                   	pop    %ebp
  801beb:	c3                   	ret    
  801bec:	39 f0                	cmp    %esi,%eax
  801bee:	0f 87 ac 00 00 00    	ja     801ca0 <__umoddi3+0xfc>
  801bf4:	0f bd e8             	bsr    %eax,%ebp
  801bf7:	83 f5 1f             	xor    $0x1f,%ebp
  801bfa:	0f 84 ac 00 00 00    	je     801cac <__umoddi3+0x108>
  801c00:	bf 20 00 00 00       	mov    $0x20,%edi
  801c05:	29 ef                	sub    %ebp,%edi
  801c07:	89 fe                	mov    %edi,%esi
  801c09:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801c0d:	89 e9                	mov    %ebp,%ecx
  801c0f:	d3 e0                	shl    %cl,%eax
  801c11:	89 d7                	mov    %edx,%edi
  801c13:	89 f1                	mov    %esi,%ecx
  801c15:	d3 ef                	shr    %cl,%edi
  801c17:	09 c7                	or     %eax,%edi
  801c19:	89 e9                	mov    %ebp,%ecx
  801c1b:	d3 e2                	shl    %cl,%edx
  801c1d:	89 14 24             	mov    %edx,(%esp)
  801c20:	89 d8                	mov    %ebx,%eax
  801c22:	d3 e0                	shl    %cl,%eax
  801c24:	89 c2                	mov    %eax,%edx
  801c26:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c2a:	d3 e0                	shl    %cl,%eax
  801c2c:	89 44 24 04          	mov    %eax,0x4(%esp)
  801c30:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c34:	89 f1                	mov    %esi,%ecx
  801c36:	d3 e8                	shr    %cl,%eax
  801c38:	09 d0                	or     %edx,%eax
  801c3a:	d3 eb                	shr    %cl,%ebx
  801c3c:	89 da                	mov    %ebx,%edx
  801c3e:	f7 f7                	div    %edi
  801c40:	89 d3                	mov    %edx,%ebx
  801c42:	f7 24 24             	mull   (%esp)
  801c45:	89 c6                	mov    %eax,%esi
  801c47:	89 d1                	mov    %edx,%ecx
  801c49:	39 d3                	cmp    %edx,%ebx
  801c4b:	0f 82 87 00 00 00    	jb     801cd8 <__umoddi3+0x134>
  801c51:	0f 84 91 00 00 00    	je     801ce8 <__umoddi3+0x144>
  801c57:	8b 54 24 04          	mov    0x4(%esp),%edx
  801c5b:	29 f2                	sub    %esi,%edx
  801c5d:	19 cb                	sbb    %ecx,%ebx
  801c5f:	89 d8                	mov    %ebx,%eax
  801c61:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801c65:	d3 e0                	shl    %cl,%eax
  801c67:	89 e9                	mov    %ebp,%ecx
  801c69:	d3 ea                	shr    %cl,%edx
  801c6b:	09 d0                	or     %edx,%eax
  801c6d:	89 e9                	mov    %ebp,%ecx
  801c6f:	d3 eb                	shr    %cl,%ebx
  801c71:	89 da                	mov    %ebx,%edx
  801c73:	83 c4 1c             	add    $0x1c,%esp
  801c76:	5b                   	pop    %ebx
  801c77:	5e                   	pop    %esi
  801c78:	5f                   	pop    %edi
  801c79:	5d                   	pop    %ebp
  801c7a:	c3                   	ret    
  801c7b:	90                   	nop
  801c7c:	89 fd                	mov    %edi,%ebp
  801c7e:	85 ff                	test   %edi,%edi
  801c80:	75 0b                	jne    801c8d <__umoddi3+0xe9>
  801c82:	b8 01 00 00 00       	mov    $0x1,%eax
  801c87:	31 d2                	xor    %edx,%edx
  801c89:	f7 f7                	div    %edi
  801c8b:	89 c5                	mov    %eax,%ebp
  801c8d:	89 f0                	mov    %esi,%eax
  801c8f:	31 d2                	xor    %edx,%edx
  801c91:	f7 f5                	div    %ebp
  801c93:	89 c8                	mov    %ecx,%eax
  801c95:	f7 f5                	div    %ebp
  801c97:	89 d0                	mov    %edx,%eax
  801c99:	e9 44 ff ff ff       	jmp    801be2 <__umoddi3+0x3e>
  801c9e:	66 90                	xchg   %ax,%ax
  801ca0:	89 c8                	mov    %ecx,%eax
  801ca2:	89 f2                	mov    %esi,%edx
  801ca4:	83 c4 1c             	add    $0x1c,%esp
  801ca7:	5b                   	pop    %ebx
  801ca8:	5e                   	pop    %esi
  801ca9:	5f                   	pop    %edi
  801caa:	5d                   	pop    %ebp
  801cab:	c3                   	ret    
  801cac:	3b 04 24             	cmp    (%esp),%eax
  801caf:	72 06                	jb     801cb7 <__umoddi3+0x113>
  801cb1:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801cb5:	77 0f                	ja     801cc6 <__umoddi3+0x122>
  801cb7:	89 f2                	mov    %esi,%edx
  801cb9:	29 f9                	sub    %edi,%ecx
  801cbb:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801cbf:	89 14 24             	mov    %edx,(%esp)
  801cc2:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801cc6:	8b 44 24 04          	mov    0x4(%esp),%eax
  801cca:	8b 14 24             	mov    (%esp),%edx
  801ccd:	83 c4 1c             	add    $0x1c,%esp
  801cd0:	5b                   	pop    %ebx
  801cd1:	5e                   	pop    %esi
  801cd2:	5f                   	pop    %edi
  801cd3:	5d                   	pop    %ebp
  801cd4:	c3                   	ret    
  801cd5:	8d 76 00             	lea    0x0(%esi),%esi
  801cd8:	2b 04 24             	sub    (%esp),%eax
  801cdb:	19 fa                	sbb    %edi,%edx
  801cdd:	89 d1                	mov    %edx,%ecx
  801cdf:	89 c6                	mov    %eax,%esi
  801ce1:	e9 71 ff ff ff       	jmp    801c57 <__umoddi3+0xb3>
  801ce6:	66 90                	xchg   %ax,%ax
  801ce8:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801cec:	72 ea                	jb     801cd8 <__umoddi3+0x134>
  801cee:	89 d9                	mov    %ebx,%ecx
  801cf0:	e9 62 ff ff ff       	jmp    801c57 <__umoddi3+0xb3>
