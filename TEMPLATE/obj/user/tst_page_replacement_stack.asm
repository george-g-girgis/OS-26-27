
obj/user/tst_page_replacement_stack:     file format elf32-i386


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
  800031:	e8 fd 00 00 00       	call   800133 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
/************************************************************/

#include <inc/lib.h>

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	53                   	push   %ebx
  80003c:	81 ec 14 a0 00 00    	sub    $0xa014,%esp
	int8 arr[PAGE_SIZE*10];

	uint32 kilo = 1024;
  800042:	c7 45 f0 00 04 00 00 	movl   $0x400,-0x10(%ebp)

//	cprintf("envID = %d\n",envID);

	int freePages = sys_calculate_free_frames();
  800049:	e8 33 16 00 00       	call   801681 <sys_calculate_free_frames>
  80004e:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages();
  800051:	e8 76 16 00 00       	call   8016cc <sys_pf_calculate_allocated_pages>
  800056:	89 45 e8             	mov    %eax,-0x18(%ebp)

	int i ;
	for (i = 0 ; i < PAGE_SIZE*10 ; i+=PAGE_SIZE/2)
  800059:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800060:	eb 15                	jmp    800077 <_main+0x3f>
		arr[i] = -1 ;
  800062:	8d 95 e8 5f ff ff    	lea    -0xa018(%ebp),%edx
  800068:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80006b:	01 d0                	add    %edx,%eax
  80006d:	c6 00 ff             	movb   $0xff,(%eax)

	int freePages = sys_calculate_free_frames();
	int usedDiskPages = sys_pf_calculate_allocated_pages();

	int i ;
	for (i = 0 ; i < PAGE_SIZE*10 ; i+=PAGE_SIZE/2)
  800070:	81 45 f4 00 08 00 00 	addl   $0x800,-0xc(%ebp)
  800077:	81 7d f4 ff 9f 00 00 	cmpl   $0x9fff,-0xc(%ebp)
  80007e:	7e e2                	jle    800062 <_main+0x2a>
		arr[i] = -1 ;


	cprintf_colored(TEXT_cyan, "%~\nchecking REPLACEMENT fault handling of STACK pages... \n");
  800080:	83 ec 08             	sub    $0x8,%esp
  800083:	68 40 1d 80 00       	push   $0x801d40
  800088:	6a 03                	push   $0x3
  80008a:	e8 1b 06 00 00       	call   8006aa <cprintf_colored>
  80008f:	83 c4 10             	add    $0x10,%esp
	{
		for (i = 0 ; i < PAGE_SIZE*10 ; i+=PAGE_SIZE/2)
  800092:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800099:	eb 2c                	jmp    8000c7 <_main+0x8f>
			if( arr[i] != -1) panic("modified stack page(s) not restored correctly");
  80009b:	8d 95 e8 5f ff ff    	lea    -0xa018(%ebp),%edx
  8000a1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8000a4:	01 d0                	add    %edx,%eax
  8000a6:	8a 00                	mov    (%eax),%al
  8000a8:	3c ff                	cmp    $0xff,%al
  8000aa:	74 14                	je     8000c0 <_main+0x88>
  8000ac:	83 ec 04             	sub    $0x4,%esp
  8000af:	68 7c 1d 80 00       	push   $0x801d7c
  8000b4:	6a 1a                	push   $0x1a
  8000b6:	68 ac 1d 80 00       	push   $0x801dac
  8000bb:	e8 ef 02 00 00       	call   8003af <_panic>
		arr[i] = -1 ;


	cprintf_colored(TEXT_cyan, "%~\nchecking REPLACEMENT fault handling of STACK pages... \n");
	{
		for (i = 0 ; i < PAGE_SIZE*10 ; i+=PAGE_SIZE/2)
  8000c0:	81 45 f4 00 08 00 00 	addl   $0x800,-0xc(%ebp)
  8000c7:	81 7d f4 ff 9f 00 00 	cmpl   $0x9fff,-0xc(%ebp)
  8000ce:	7e cb                	jle    80009b <_main+0x63>
			if( arr[i] != -1) panic("modified stack page(s) not restored correctly");

		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  10) panic("Unexpected extra/less pages have been added to page file");
  8000d0:	e8 f7 15 00 00       	call   8016cc <sys_pf_calculate_allocated_pages>
  8000d5:	2b 45 e8             	sub    -0x18(%ebp),%eax
  8000d8:	83 f8 0a             	cmp    $0xa,%eax
  8000db:	74 14                	je     8000f1 <_main+0xb9>
  8000dd:	83 ec 04             	sub    $0x4,%esp
  8000e0:	68 d0 1d 80 00       	push   $0x801dd0
  8000e5:	6a 1c                	push   $0x1c
  8000e7:	68 ac 1d 80 00       	push   $0x801dac
  8000ec:	e8 be 02 00 00       	call   8003af <_panic>

		if( (freePages - (sys_calculate_free_frames() + sys_calculate_modified_frames())) != 0 ) panic("Extra memory are wrongly allocated... It's REplacement: expected that no extra frames are allocated");
  8000f1:	e8 8b 15 00 00       	call   801681 <sys_calculate_free_frames>
  8000f6:	89 c3                	mov    %eax,%ebx
  8000f8:	e8 9d 15 00 00       	call   80169a <sys_calculate_modified_frames>
  8000fd:	8d 14 03             	lea    (%ebx,%eax,1),%edx
  800100:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800103:	39 c2                	cmp    %eax,%edx
  800105:	74 14                	je     80011b <_main+0xe3>
  800107:	83 ec 04             	sub    $0x4,%esp
  80010a:	68 0c 1e 80 00       	push   $0x801e0c
  80010f:	6a 1e                	push   $0x1e
  800111:	68 ac 1d 80 00       	push   $0x801dac
  800116:	e8 94 02 00 00       	call   8003af <_panic>
	}//consider tables of PF, disk pages

	cprintf_colored(TEXT_light_green, "%~\nCongratulations: stack pages created, modified and read is completed successfully\n\n");
  80011b:	83 ec 08             	sub    $0x8,%esp
  80011e:	68 70 1e 80 00       	push   $0x801e70
  800123:	6a 0a                	push   $0xa
  800125:	e8 80 05 00 00       	call   8006aa <cprintf_colored>
  80012a:	83 c4 10             	add    $0x10,%esp


	return;
  80012d:	90                   	nop
}
  80012e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800131:	c9                   	leave  
  800132:	c3                   	ret    

00800133 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800133:	55                   	push   %ebp
  800134:	89 e5                	mov    %esp,%ebp
  800136:	57                   	push   %edi
  800137:	56                   	push   %esi
  800138:	53                   	push   %ebx
  800139:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  80013f:	e8 05 17 00 00       	call   801849 <sys_getenvindex>
  800144:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800147:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80014a:	89 d0                	mov    %edx,%eax
  80014c:	c1 e0 03             	shl    $0x3,%eax
  80014f:	01 d0                	add    %edx,%eax
  800151:	c1 e0 05             	shl    $0x5,%eax
  800154:	01 d0                	add    %edx,%eax
  800156:	c1 e0 04             	shl    $0x4,%eax
  800159:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80015e:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800163:	a1 20 30 80 00       	mov    0x803020,%eax
  800168:	8a 40 10             	mov    0x10(%eax),%al
  80016b:	84 c0                	test   %al,%al
  80016d:	74 0d                	je     80017c <libmain+0x49>
		binaryname = myEnv->prog_name;
  80016f:	a1 20 30 80 00       	mov    0x803020,%eax
  800174:	83 c0 10             	add    $0x10,%eax
  800177:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80017c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800180:	7e 0a                	jle    80018c <libmain+0x59>
		binaryname = argv[0];
  800182:	8b 45 0c             	mov    0xc(%ebp),%eax
  800185:	8b 00                	mov    (%eax),%eax
  800187:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  80018c:	83 ec 08             	sub    $0x8,%esp
  80018f:	ff 75 0c             	pushl  0xc(%ebp)
  800192:	ff 75 08             	pushl  0x8(%ebp)
  800195:	e8 9e fe ff ff       	call   800038 <_main>
  80019a:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80019d:	a1 00 30 80 00       	mov    0x803000,%eax
  8001a2:	85 c0                	test   %eax,%eax
  8001a4:	0f 84 d3 01 00 00    	je     80037d <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8001aa:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001b0:	bb 43 20 80 00       	mov    $0x802043,%ebx
  8001b5:	ba 0e 00 00 00       	mov    $0xe,%edx
  8001ba:	89 c7                	mov    %eax,%edi
  8001bc:	89 de                	mov    %ebx,%esi
  8001be:	89 d1                	mov    %edx,%ecx
  8001c0:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001c2:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8001c8:	b9 56 00 00 00       	mov    $0x56,%ecx
  8001cd:	b0 00                	mov    $0x0,%al
  8001cf:	89 d7                	mov    %edx,%edi
  8001d1:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8001d3:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8001da:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8001dd:	83 ec 08             	sub    $0x8,%esp
  8001e0:	50                   	push   %eax
  8001e1:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001e7:	50                   	push   %eax
  8001e8:	e8 5c 18 00 00       	call   801a49 <sys_utilities>
  8001ed:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001f0:	e8 dc 13 00 00       	call   8015d1 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8001f5:	83 ec 0c             	sub    $0xc,%esp
  8001f8:	68 e0 1e 80 00       	push   $0x801ee0
  8001fd:	e8 7b 04 00 00       	call   80067d <cprintf>
  800202:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800205:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800208:	85 c0                	test   %eax,%eax
  80020a:	74 58                	je     800264 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80020c:	e8 56 18 00 00       	call   801a67 <sys_get_optimal_num_faults>
  800211:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800214:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80021a:	bb a7 20 80 00       	mov    $0x8020a7,%ebx
  80021f:	ba 11 00 00 00       	mov    $0x11,%edx
  800224:	89 c7                	mov    %eax,%edi
  800226:	89 de                	mov    %ebx,%esi
  800228:	89 d1                	mov    %edx,%ecx
  80022a:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80022c:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80022f:	b9 53 00 00 00       	mov    $0x53,%ecx
  800234:	b0 00                	mov    $0x0,%al
  800236:	89 d7                	mov    %edx,%edi
  800238:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80023a:	83 ec 08             	sub    $0x8,%esp
  80023d:	ff 75 dc             	pushl  -0x24(%ebp)
  800240:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800246:	50                   	push   %eax
  800247:	e8 fd 17 00 00       	call   801a49 <sys_utilities>
  80024c:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80024f:	83 ec 08             	sub    $0x8,%esp
  800252:	ff 75 dc             	pushl  -0x24(%ebp)
  800255:	68 08 1f 80 00       	push   $0x801f08
  80025a:	e8 1e 04 00 00       	call   80067d <cprintf>
  80025f:	83 c4 10             	add    $0x10,%esp
  800262:	eb 59                	jmp    8002bd <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800264:	a1 20 30 80 00       	mov    0x803020,%eax
  800269:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  80026f:	a1 20 30 80 00       	mov    0x803020,%eax
  800274:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80027a:	83 ec 04             	sub    $0x4,%esp
  80027d:	52                   	push   %edx
  80027e:	50                   	push   %eax
  80027f:	68 2c 1f 80 00       	push   $0x801f2c
  800284:	e8 f4 03 00 00       	call   80067d <cprintf>
  800289:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80028c:	a1 20 30 80 00       	mov    0x803020,%eax
  800291:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800297:	a1 20 30 80 00       	mov    0x803020,%eax
  80029c:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8002a2:	a1 20 30 80 00       	mov    0x803020,%eax
  8002a7:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8002ad:	51                   	push   %ecx
  8002ae:	52                   	push   %edx
  8002af:	50                   	push   %eax
  8002b0:	68 58 1f 80 00       	push   $0x801f58
  8002b5:	e8 c3 03 00 00       	call   80067d <cprintf>
  8002ba:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8002bd:	a1 20 30 80 00       	mov    0x803020,%eax
  8002c2:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8002c8:	83 ec 08             	sub    $0x8,%esp
  8002cb:	50                   	push   %eax
  8002cc:	68 b5 1f 80 00       	push   $0x801fb5
  8002d1:	e8 a7 03 00 00       	call   80067d <cprintf>
  8002d6:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8002d9:	83 ec 0c             	sub    $0xc,%esp
  8002dc:	68 ce 1f 80 00       	push   $0x801fce
  8002e1:	e8 97 03 00 00       	call   80067d <cprintf>
  8002e6:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002e9:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8002f0:	eb 28                	jmp    80031a <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8002f2:	a1 20 30 80 00       	mov    0x803020,%eax
  8002f7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8002fa:	81 c2 74 04 00 00    	add    $0x474,%edx
  800300:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800303:	83 ec 04             	sub    $0x4,%esp
  800306:	50                   	push   %eax
  800307:	ff 75 e4             	pushl  -0x1c(%ebp)
  80030a:	68 ea 1f 80 00       	push   $0x801fea
  80030f:	e8 69 03 00 00       	call   80067d <cprintf>
  800314:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800317:	ff 45 e4             	incl   -0x1c(%ebp)
  80031a:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  80031e:	7e d2                	jle    8002f2 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800320:	83 ec 0c             	sub    $0xc,%esp
  800323:	68 f9 1f 80 00       	push   $0x801ff9
  800328:	e8 50 03 00 00       	call   80067d <cprintf>
  80032d:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800330:	a1 20 30 80 00       	mov    0x803020,%eax
  800335:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80033b:	83 ec 08             	sub    $0x8,%esp
  80033e:	50                   	push   %eax
  80033f:	68 00 20 80 00       	push   $0x802000
  800344:	e8 34 03 00 00       	call   80067d <cprintf>
  800349:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80034c:	a1 20 30 80 00       	mov    0x803020,%eax
  800351:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800357:	83 ec 08             	sub    $0x8,%esp
  80035a:	50                   	push   %eax
  80035b:	68 20 20 80 00       	push   $0x802020
  800360:	e8 18 03 00 00       	call   80067d <cprintf>
  800365:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800368:	83 ec 0c             	sub    $0xc,%esp
  80036b:	68 e0 1e 80 00       	push   $0x801ee0
  800370:	e8 08 03 00 00       	call   80067d <cprintf>
  800375:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800378:	e8 6e 12 00 00       	call   8015eb <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80037d:	e8 1f 00 00 00       	call   8003a1 <exit>
}
  800382:	90                   	nop
  800383:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800386:	5b                   	pop    %ebx
  800387:	5e                   	pop    %esi
  800388:	5f                   	pop    %edi
  800389:	5d                   	pop    %ebp
  80038a:	c3                   	ret    

0080038b <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80038b:	55                   	push   %ebp
  80038c:	89 e5                	mov    %esp,%ebp
  80038e:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800391:	83 ec 0c             	sub    $0xc,%esp
  800394:	6a 00                	push   $0x0
  800396:	e8 7a 14 00 00       	call   801815 <sys_destroy_env>
  80039b:	83 c4 10             	add    $0x10,%esp
}
  80039e:	90                   	nop
  80039f:	c9                   	leave  
  8003a0:	c3                   	ret    

008003a1 <exit>:

void
exit(void)
{
  8003a1:	55                   	push   %ebp
  8003a2:	89 e5                	mov    %esp,%ebp
  8003a4:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8003a7:	e8 cf 14 00 00       	call   80187b <sys_exit_env>
}
  8003ac:	90                   	nop
  8003ad:	c9                   	leave  
  8003ae:	c3                   	ret    

008003af <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8003af:	55                   	push   %ebp
  8003b0:	89 e5                	mov    %esp,%ebp
  8003b2:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8003b5:	8d 45 10             	lea    0x10(%ebp),%eax
  8003b8:	83 c0 04             	add    $0x4,%eax
  8003bb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8003be:	a1 28 31 80 00       	mov    0x803128,%eax
  8003c3:	85 c0                	test   %eax,%eax
  8003c5:	74 16                	je     8003dd <_panic+0x2e>
		cprintf("%s: ", argv0);
  8003c7:	a1 28 31 80 00       	mov    0x803128,%eax
  8003cc:	83 ec 08             	sub    $0x8,%esp
  8003cf:	50                   	push   %eax
  8003d0:	68 0c 21 80 00       	push   $0x80210c
  8003d5:	e8 a3 02 00 00       	call   80067d <cprintf>
  8003da:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8003dd:	a1 04 30 80 00       	mov    0x803004,%eax
  8003e2:	83 ec 0c             	sub    $0xc,%esp
  8003e5:	ff 75 0c             	pushl  0xc(%ebp)
  8003e8:	ff 75 08             	pushl  0x8(%ebp)
  8003eb:	50                   	push   %eax
  8003ec:	68 14 21 80 00       	push   $0x802114
  8003f1:	6a 74                	push   $0x74
  8003f3:	e8 b2 02 00 00       	call   8006aa <cprintf_colored>
  8003f8:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8003fb:	8b 45 10             	mov    0x10(%ebp),%eax
  8003fe:	83 ec 08             	sub    $0x8,%esp
  800401:	ff 75 f4             	pushl  -0xc(%ebp)
  800404:	50                   	push   %eax
  800405:	e8 04 02 00 00       	call   80060e <vcprintf>
  80040a:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80040d:	83 ec 08             	sub    $0x8,%esp
  800410:	6a 00                	push   $0x0
  800412:	68 3c 21 80 00       	push   $0x80213c
  800417:	e8 f2 01 00 00       	call   80060e <vcprintf>
  80041c:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80041f:	e8 7d ff ff ff       	call   8003a1 <exit>

	// should not return here
	while (1) ;
  800424:	eb fe                	jmp    800424 <_panic+0x75>

00800426 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800426:	55                   	push   %ebp
  800427:	89 e5                	mov    %esp,%ebp
  800429:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80042c:	a1 20 30 80 00       	mov    0x803020,%eax
  800431:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800437:	8b 45 0c             	mov    0xc(%ebp),%eax
  80043a:	39 c2                	cmp    %eax,%edx
  80043c:	74 14                	je     800452 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80043e:	83 ec 04             	sub    $0x4,%esp
  800441:	68 40 21 80 00       	push   $0x802140
  800446:	6a 26                	push   $0x26
  800448:	68 8c 21 80 00       	push   $0x80218c
  80044d:	e8 5d ff ff ff       	call   8003af <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800452:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800459:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800460:	e9 c5 00 00 00       	jmp    80052a <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800465:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800468:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80046f:	8b 45 08             	mov    0x8(%ebp),%eax
  800472:	01 d0                	add    %edx,%eax
  800474:	8b 00                	mov    (%eax),%eax
  800476:	85 c0                	test   %eax,%eax
  800478:	75 08                	jne    800482 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80047a:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80047d:	e9 a5 00 00 00       	jmp    800527 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800482:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800489:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800490:	eb 69                	jmp    8004fb <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800492:	a1 20 30 80 00       	mov    0x803020,%eax
  800497:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80049d:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004a0:	89 d0                	mov    %edx,%eax
  8004a2:	01 c0                	add    %eax,%eax
  8004a4:	01 d0                	add    %edx,%eax
  8004a6:	c1 e0 03             	shl    $0x3,%eax
  8004a9:	01 c8                	add    %ecx,%eax
  8004ab:	8a 40 04             	mov    0x4(%eax),%al
  8004ae:	84 c0                	test   %al,%al
  8004b0:	75 46                	jne    8004f8 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8004b2:	a1 20 30 80 00       	mov    0x803020,%eax
  8004b7:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8004bd:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004c0:	89 d0                	mov    %edx,%eax
  8004c2:	01 c0                	add    %eax,%eax
  8004c4:	01 d0                	add    %edx,%eax
  8004c6:	c1 e0 03             	shl    $0x3,%eax
  8004c9:	01 c8                	add    %ecx,%eax
  8004cb:	8b 00                	mov    (%eax),%eax
  8004cd:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8004d0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8004d3:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8004d8:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8004da:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004dd:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8004e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8004e7:	01 c8                	add    %ecx,%eax
  8004e9:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8004eb:	39 c2                	cmp    %eax,%edx
  8004ed:	75 09                	jne    8004f8 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8004ef:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8004f6:	eb 15                	jmp    80050d <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004f8:	ff 45 e8             	incl   -0x18(%ebp)
  8004fb:	a1 20 30 80 00       	mov    0x803020,%eax
  800500:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800506:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800509:	39 c2                	cmp    %eax,%edx
  80050b:	77 85                	ja     800492 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80050d:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800511:	75 14                	jne    800527 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800513:	83 ec 04             	sub    $0x4,%esp
  800516:	68 98 21 80 00       	push   $0x802198
  80051b:	6a 3a                	push   $0x3a
  80051d:	68 8c 21 80 00       	push   $0x80218c
  800522:	e8 88 fe ff ff       	call   8003af <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800527:	ff 45 f0             	incl   -0x10(%ebp)
  80052a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80052d:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800530:	0f 8c 2f ff ff ff    	jl     800465 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800536:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80053d:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800544:	eb 26                	jmp    80056c <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800546:	a1 20 30 80 00       	mov    0x803020,%eax
  80054b:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800551:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800554:	89 d0                	mov    %edx,%eax
  800556:	01 c0                	add    %eax,%eax
  800558:	01 d0                	add    %edx,%eax
  80055a:	c1 e0 03             	shl    $0x3,%eax
  80055d:	01 c8                	add    %ecx,%eax
  80055f:	8a 40 04             	mov    0x4(%eax),%al
  800562:	3c 01                	cmp    $0x1,%al
  800564:	75 03                	jne    800569 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800566:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800569:	ff 45 e0             	incl   -0x20(%ebp)
  80056c:	a1 20 30 80 00       	mov    0x803020,%eax
  800571:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800577:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80057a:	39 c2                	cmp    %eax,%edx
  80057c:	77 c8                	ja     800546 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  80057e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800581:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800584:	74 14                	je     80059a <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800586:	83 ec 04             	sub    $0x4,%esp
  800589:	68 ec 21 80 00       	push   $0x8021ec
  80058e:	6a 44                	push   $0x44
  800590:	68 8c 21 80 00       	push   $0x80218c
  800595:	e8 15 fe ff ff       	call   8003af <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  80059a:	90                   	nop
  80059b:	c9                   	leave  
  80059c:	c3                   	ret    

0080059d <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  80059d:	55                   	push   %ebp
  80059e:	89 e5                	mov    %esp,%ebp
  8005a0:	53                   	push   %ebx
  8005a1:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8005a4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005a7:	8b 00                	mov    (%eax),%eax
  8005a9:	8d 48 01             	lea    0x1(%eax),%ecx
  8005ac:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005af:	89 0a                	mov    %ecx,(%edx)
  8005b1:	8b 55 08             	mov    0x8(%ebp),%edx
  8005b4:	88 d1                	mov    %dl,%cl
  8005b6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005b9:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8005bd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005c0:	8b 00                	mov    (%eax),%eax
  8005c2:	3d ff 00 00 00       	cmp    $0xff,%eax
  8005c7:	75 30                	jne    8005f9 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8005c9:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  8005cf:	a0 40 30 80 00       	mov    0x803040,%al
  8005d4:	0f b6 c0             	movzbl %al,%eax
  8005d7:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005da:	8b 09                	mov    (%ecx),%ecx
  8005dc:	89 cb                	mov    %ecx,%ebx
  8005de:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005e1:	83 c1 08             	add    $0x8,%ecx
  8005e4:	52                   	push   %edx
  8005e5:	50                   	push   %eax
  8005e6:	53                   	push   %ebx
  8005e7:	51                   	push   %ecx
  8005e8:	e8 a0 0f 00 00       	call   80158d <sys_cputs>
  8005ed:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8005f0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005f3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8005f9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005fc:	8b 40 04             	mov    0x4(%eax),%eax
  8005ff:	8d 50 01             	lea    0x1(%eax),%edx
  800602:	8b 45 0c             	mov    0xc(%ebp),%eax
  800605:	89 50 04             	mov    %edx,0x4(%eax)
}
  800608:	90                   	nop
  800609:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80060c:	c9                   	leave  
  80060d:	c3                   	ret    

0080060e <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80060e:	55                   	push   %ebp
  80060f:	89 e5                	mov    %esp,%ebp
  800611:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800617:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80061e:	00 00 00 
	b.cnt = 0;
  800621:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800628:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80062b:	ff 75 0c             	pushl  0xc(%ebp)
  80062e:	ff 75 08             	pushl  0x8(%ebp)
  800631:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800637:	50                   	push   %eax
  800638:	68 9d 05 80 00       	push   $0x80059d
  80063d:	e8 5a 02 00 00       	call   80089c <vprintfmt>
  800642:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800645:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  80064b:	a0 40 30 80 00       	mov    0x803040,%al
  800650:	0f b6 c0             	movzbl %al,%eax
  800653:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800659:	52                   	push   %edx
  80065a:	50                   	push   %eax
  80065b:	51                   	push   %ecx
  80065c:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800662:	83 c0 08             	add    $0x8,%eax
  800665:	50                   	push   %eax
  800666:	e8 22 0f 00 00       	call   80158d <sys_cputs>
  80066b:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  80066e:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800675:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80067b:	c9                   	leave  
  80067c:	c3                   	ret    

0080067d <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  80067d:	55                   	push   %ebp
  80067e:	89 e5                	mov    %esp,%ebp
  800680:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800683:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  80068a:	8d 45 0c             	lea    0xc(%ebp),%eax
  80068d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800690:	8b 45 08             	mov    0x8(%ebp),%eax
  800693:	83 ec 08             	sub    $0x8,%esp
  800696:	ff 75 f4             	pushl  -0xc(%ebp)
  800699:	50                   	push   %eax
  80069a:	e8 6f ff ff ff       	call   80060e <vcprintf>
  80069f:	83 c4 10             	add    $0x10,%esp
  8006a2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8006a5:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006a8:	c9                   	leave  
  8006a9:	c3                   	ret    

008006aa <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8006aa:	55                   	push   %ebp
  8006ab:	89 e5                	mov    %esp,%ebp
  8006ad:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006b0:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8006b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ba:	c1 e0 08             	shl    $0x8,%eax
  8006bd:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  8006c2:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006c5:	83 c0 04             	add    $0x4,%eax
  8006c8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8006cb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006ce:	83 ec 08             	sub    $0x8,%esp
  8006d1:	ff 75 f4             	pushl  -0xc(%ebp)
  8006d4:	50                   	push   %eax
  8006d5:	e8 34 ff ff ff       	call   80060e <vcprintf>
  8006da:	83 c4 10             	add    $0x10,%esp
  8006dd:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8006e0:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  8006e7:	07 00 00 

	return cnt;
  8006ea:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006ed:	c9                   	leave  
  8006ee:	c3                   	ret    

008006ef <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8006ef:	55                   	push   %ebp
  8006f0:	89 e5                	mov    %esp,%ebp
  8006f2:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8006f5:	e8 d7 0e 00 00       	call   8015d1 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8006fa:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006fd:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800700:	8b 45 08             	mov    0x8(%ebp),%eax
  800703:	83 ec 08             	sub    $0x8,%esp
  800706:	ff 75 f4             	pushl  -0xc(%ebp)
  800709:	50                   	push   %eax
  80070a:	e8 ff fe ff ff       	call   80060e <vcprintf>
  80070f:	83 c4 10             	add    $0x10,%esp
  800712:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800715:	e8 d1 0e 00 00       	call   8015eb <sys_unlock_cons>
	return cnt;
  80071a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80071d:	c9                   	leave  
  80071e:	c3                   	ret    

0080071f <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80071f:	55                   	push   %ebp
  800720:	89 e5                	mov    %esp,%ebp
  800722:	53                   	push   %ebx
  800723:	83 ec 14             	sub    $0x14,%esp
  800726:	8b 45 10             	mov    0x10(%ebp),%eax
  800729:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80072c:	8b 45 14             	mov    0x14(%ebp),%eax
  80072f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800732:	8b 45 18             	mov    0x18(%ebp),%eax
  800735:	ba 00 00 00 00       	mov    $0x0,%edx
  80073a:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80073d:	77 55                	ja     800794 <printnum+0x75>
  80073f:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800742:	72 05                	jb     800749 <printnum+0x2a>
  800744:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800747:	77 4b                	ja     800794 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800749:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80074c:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80074f:	8b 45 18             	mov    0x18(%ebp),%eax
  800752:	ba 00 00 00 00       	mov    $0x0,%edx
  800757:	52                   	push   %edx
  800758:	50                   	push   %eax
  800759:	ff 75 f4             	pushl  -0xc(%ebp)
  80075c:	ff 75 f0             	pushl  -0x10(%ebp)
  80075f:	e8 74 13 00 00       	call   801ad8 <__udivdi3>
  800764:	83 c4 10             	add    $0x10,%esp
  800767:	83 ec 04             	sub    $0x4,%esp
  80076a:	ff 75 20             	pushl  0x20(%ebp)
  80076d:	53                   	push   %ebx
  80076e:	ff 75 18             	pushl  0x18(%ebp)
  800771:	52                   	push   %edx
  800772:	50                   	push   %eax
  800773:	ff 75 0c             	pushl  0xc(%ebp)
  800776:	ff 75 08             	pushl  0x8(%ebp)
  800779:	e8 a1 ff ff ff       	call   80071f <printnum>
  80077e:	83 c4 20             	add    $0x20,%esp
  800781:	eb 1a                	jmp    80079d <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800783:	83 ec 08             	sub    $0x8,%esp
  800786:	ff 75 0c             	pushl  0xc(%ebp)
  800789:	ff 75 20             	pushl  0x20(%ebp)
  80078c:	8b 45 08             	mov    0x8(%ebp),%eax
  80078f:	ff d0                	call   *%eax
  800791:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800794:	ff 4d 1c             	decl   0x1c(%ebp)
  800797:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80079b:	7f e6                	jg     800783 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80079d:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8007a0:	bb 00 00 00 00       	mov    $0x0,%ebx
  8007a5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007a8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8007ab:	53                   	push   %ebx
  8007ac:	51                   	push   %ecx
  8007ad:	52                   	push   %edx
  8007ae:	50                   	push   %eax
  8007af:	e8 34 14 00 00       	call   801be8 <__umoddi3>
  8007b4:	83 c4 10             	add    $0x10,%esp
  8007b7:	05 54 24 80 00       	add    $0x802454,%eax
  8007bc:	8a 00                	mov    (%eax),%al
  8007be:	0f be c0             	movsbl %al,%eax
  8007c1:	83 ec 08             	sub    $0x8,%esp
  8007c4:	ff 75 0c             	pushl  0xc(%ebp)
  8007c7:	50                   	push   %eax
  8007c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8007cb:	ff d0                	call   *%eax
  8007cd:	83 c4 10             	add    $0x10,%esp
}
  8007d0:	90                   	nop
  8007d1:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007d4:	c9                   	leave  
  8007d5:	c3                   	ret    

008007d6 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8007d6:	55                   	push   %ebp
  8007d7:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007d9:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007dd:	7e 1c                	jle    8007fb <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8007df:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e2:	8b 00                	mov    (%eax),%eax
  8007e4:	8d 50 08             	lea    0x8(%eax),%edx
  8007e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ea:	89 10                	mov    %edx,(%eax)
  8007ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ef:	8b 00                	mov    (%eax),%eax
  8007f1:	83 e8 08             	sub    $0x8,%eax
  8007f4:	8b 50 04             	mov    0x4(%eax),%edx
  8007f7:	8b 00                	mov    (%eax),%eax
  8007f9:	eb 40                	jmp    80083b <getuint+0x65>
	else if (lflag)
  8007fb:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8007ff:	74 1e                	je     80081f <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800801:	8b 45 08             	mov    0x8(%ebp),%eax
  800804:	8b 00                	mov    (%eax),%eax
  800806:	8d 50 04             	lea    0x4(%eax),%edx
  800809:	8b 45 08             	mov    0x8(%ebp),%eax
  80080c:	89 10                	mov    %edx,(%eax)
  80080e:	8b 45 08             	mov    0x8(%ebp),%eax
  800811:	8b 00                	mov    (%eax),%eax
  800813:	83 e8 04             	sub    $0x4,%eax
  800816:	8b 00                	mov    (%eax),%eax
  800818:	ba 00 00 00 00       	mov    $0x0,%edx
  80081d:	eb 1c                	jmp    80083b <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80081f:	8b 45 08             	mov    0x8(%ebp),%eax
  800822:	8b 00                	mov    (%eax),%eax
  800824:	8d 50 04             	lea    0x4(%eax),%edx
  800827:	8b 45 08             	mov    0x8(%ebp),%eax
  80082a:	89 10                	mov    %edx,(%eax)
  80082c:	8b 45 08             	mov    0x8(%ebp),%eax
  80082f:	8b 00                	mov    (%eax),%eax
  800831:	83 e8 04             	sub    $0x4,%eax
  800834:	8b 00                	mov    (%eax),%eax
  800836:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80083b:	5d                   	pop    %ebp
  80083c:	c3                   	ret    

0080083d <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80083d:	55                   	push   %ebp
  80083e:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800840:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800844:	7e 1c                	jle    800862 <getint+0x25>
		return va_arg(*ap, long long);
  800846:	8b 45 08             	mov    0x8(%ebp),%eax
  800849:	8b 00                	mov    (%eax),%eax
  80084b:	8d 50 08             	lea    0x8(%eax),%edx
  80084e:	8b 45 08             	mov    0x8(%ebp),%eax
  800851:	89 10                	mov    %edx,(%eax)
  800853:	8b 45 08             	mov    0x8(%ebp),%eax
  800856:	8b 00                	mov    (%eax),%eax
  800858:	83 e8 08             	sub    $0x8,%eax
  80085b:	8b 50 04             	mov    0x4(%eax),%edx
  80085e:	8b 00                	mov    (%eax),%eax
  800860:	eb 38                	jmp    80089a <getint+0x5d>
	else if (lflag)
  800862:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800866:	74 1a                	je     800882 <getint+0x45>
		return va_arg(*ap, long);
  800868:	8b 45 08             	mov    0x8(%ebp),%eax
  80086b:	8b 00                	mov    (%eax),%eax
  80086d:	8d 50 04             	lea    0x4(%eax),%edx
  800870:	8b 45 08             	mov    0x8(%ebp),%eax
  800873:	89 10                	mov    %edx,(%eax)
  800875:	8b 45 08             	mov    0x8(%ebp),%eax
  800878:	8b 00                	mov    (%eax),%eax
  80087a:	83 e8 04             	sub    $0x4,%eax
  80087d:	8b 00                	mov    (%eax),%eax
  80087f:	99                   	cltd   
  800880:	eb 18                	jmp    80089a <getint+0x5d>
	else
		return va_arg(*ap, int);
  800882:	8b 45 08             	mov    0x8(%ebp),%eax
  800885:	8b 00                	mov    (%eax),%eax
  800887:	8d 50 04             	lea    0x4(%eax),%edx
  80088a:	8b 45 08             	mov    0x8(%ebp),%eax
  80088d:	89 10                	mov    %edx,(%eax)
  80088f:	8b 45 08             	mov    0x8(%ebp),%eax
  800892:	8b 00                	mov    (%eax),%eax
  800894:	83 e8 04             	sub    $0x4,%eax
  800897:	8b 00                	mov    (%eax),%eax
  800899:	99                   	cltd   
}
  80089a:	5d                   	pop    %ebp
  80089b:	c3                   	ret    

0080089c <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  80089c:	55                   	push   %ebp
  80089d:	89 e5                	mov    %esp,%ebp
  80089f:	56                   	push   %esi
  8008a0:	53                   	push   %ebx
  8008a1:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008a4:	eb 17                	jmp    8008bd <vprintfmt+0x21>
			if (ch == '\0')
  8008a6:	85 db                	test   %ebx,%ebx
  8008a8:	0f 84 c1 03 00 00    	je     800c6f <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8008ae:	83 ec 08             	sub    $0x8,%esp
  8008b1:	ff 75 0c             	pushl  0xc(%ebp)
  8008b4:	53                   	push   %ebx
  8008b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8008b8:	ff d0                	call   *%eax
  8008ba:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008bd:	8b 45 10             	mov    0x10(%ebp),%eax
  8008c0:	8d 50 01             	lea    0x1(%eax),%edx
  8008c3:	89 55 10             	mov    %edx,0x10(%ebp)
  8008c6:	8a 00                	mov    (%eax),%al
  8008c8:	0f b6 d8             	movzbl %al,%ebx
  8008cb:	83 fb 25             	cmp    $0x25,%ebx
  8008ce:	75 d6                	jne    8008a6 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8008d0:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8008d4:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8008db:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8008e2:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8008e9:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8008f0:	8b 45 10             	mov    0x10(%ebp),%eax
  8008f3:	8d 50 01             	lea    0x1(%eax),%edx
  8008f6:	89 55 10             	mov    %edx,0x10(%ebp)
  8008f9:	8a 00                	mov    (%eax),%al
  8008fb:	0f b6 d8             	movzbl %al,%ebx
  8008fe:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800901:	83 f8 5b             	cmp    $0x5b,%eax
  800904:	0f 87 3d 03 00 00    	ja     800c47 <vprintfmt+0x3ab>
  80090a:	8b 04 85 78 24 80 00 	mov    0x802478(,%eax,4),%eax
  800911:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800913:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800917:	eb d7                	jmp    8008f0 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800919:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80091d:	eb d1                	jmp    8008f0 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80091f:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800926:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800929:	89 d0                	mov    %edx,%eax
  80092b:	c1 e0 02             	shl    $0x2,%eax
  80092e:	01 d0                	add    %edx,%eax
  800930:	01 c0                	add    %eax,%eax
  800932:	01 d8                	add    %ebx,%eax
  800934:	83 e8 30             	sub    $0x30,%eax
  800937:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80093a:	8b 45 10             	mov    0x10(%ebp),%eax
  80093d:	8a 00                	mov    (%eax),%al
  80093f:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800942:	83 fb 2f             	cmp    $0x2f,%ebx
  800945:	7e 3e                	jle    800985 <vprintfmt+0xe9>
  800947:	83 fb 39             	cmp    $0x39,%ebx
  80094a:	7f 39                	jg     800985 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80094c:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80094f:	eb d5                	jmp    800926 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800951:	8b 45 14             	mov    0x14(%ebp),%eax
  800954:	83 c0 04             	add    $0x4,%eax
  800957:	89 45 14             	mov    %eax,0x14(%ebp)
  80095a:	8b 45 14             	mov    0x14(%ebp),%eax
  80095d:	83 e8 04             	sub    $0x4,%eax
  800960:	8b 00                	mov    (%eax),%eax
  800962:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800965:	eb 1f                	jmp    800986 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800967:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80096b:	79 83                	jns    8008f0 <vprintfmt+0x54>
				width = 0;
  80096d:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800974:	e9 77 ff ff ff       	jmp    8008f0 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800979:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800980:	e9 6b ff ff ff       	jmp    8008f0 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800985:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800986:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80098a:	0f 89 60 ff ff ff    	jns    8008f0 <vprintfmt+0x54>
				width = precision, precision = -1;
  800990:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800993:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800996:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  80099d:	e9 4e ff ff ff       	jmp    8008f0 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8009a2:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8009a5:	e9 46 ff ff ff       	jmp    8008f0 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8009aa:	8b 45 14             	mov    0x14(%ebp),%eax
  8009ad:	83 c0 04             	add    $0x4,%eax
  8009b0:	89 45 14             	mov    %eax,0x14(%ebp)
  8009b3:	8b 45 14             	mov    0x14(%ebp),%eax
  8009b6:	83 e8 04             	sub    $0x4,%eax
  8009b9:	8b 00                	mov    (%eax),%eax
  8009bb:	83 ec 08             	sub    $0x8,%esp
  8009be:	ff 75 0c             	pushl  0xc(%ebp)
  8009c1:	50                   	push   %eax
  8009c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c5:	ff d0                	call   *%eax
  8009c7:	83 c4 10             	add    $0x10,%esp
			break;
  8009ca:	e9 9b 02 00 00       	jmp    800c6a <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8009cf:	8b 45 14             	mov    0x14(%ebp),%eax
  8009d2:	83 c0 04             	add    $0x4,%eax
  8009d5:	89 45 14             	mov    %eax,0x14(%ebp)
  8009d8:	8b 45 14             	mov    0x14(%ebp),%eax
  8009db:	83 e8 04             	sub    $0x4,%eax
  8009de:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8009e0:	85 db                	test   %ebx,%ebx
  8009e2:	79 02                	jns    8009e6 <vprintfmt+0x14a>
				err = -err;
  8009e4:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8009e6:	83 fb 64             	cmp    $0x64,%ebx
  8009e9:	7f 0b                	jg     8009f6 <vprintfmt+0x15a>
  8009eb:	8b 34 9d c0 22 80 00 	mov    0x8022c0(,%ebx,4),%esi
  8009f2:	85 f6                	test   %esi,%esi
  8009f4:	75 19                	jne    800a0f <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8009f6:	53                   	push   %ebx
  8009f7:	68 65 24 80 00       	push   $0x802465
  8009fc:	ff 75 0c             	pushl  0xc(%ebp)
  8009ff:	ff 75 08             	pushl  0x8(%ebp)
  800a02:	e8 70 02 00 00       	call   800c77 <printfmt>
  800a07:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800a0a:	e9 5b 02 00 00       	jmp    800c6a <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800a0f:	56                   	push   %esi
  800a10:	68 6e 24 80 00       	push   $0x80246e
  800a15:	ff 75 0c             	pushl  0xc(%ebp)
  800a18:	ff 75 08             	pushl  0x8(%ebp)
  800a1b:	e8 57 02 00 00       	call   800c77 <printfmt>
  800a20:	83 c4 10             	add    $0x10,%esp
			break;
  800a23:	e9 42 02 00 00       	jmp    800c6a <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800a28:	8b 45 14             	mov    0x14(%ebp),%eax
  800a2b:	83 c0 04             	add    $0x4,%eax
  800a2e:	89 45 14             	mov    %eax,0x14(%ebp)
  800a31:	8b 45 14             	mov    0x14(%ebp),%eax
  800a34:	83 e8 04             	sub    $0x4,%eax
  800a37:	8b 30                	mov    (%eax),%esi
  800a39:	85 f6                	test   %esi,%esi
  800a3b:	75 05                	jne    800a42 <vprintfmt+0x1a6>
				p = "(null)";
  800a3d:	be 71 24 80 00       	mov    $0x802471,%esi
			if (width > 0 && padc != '-')
  800a42:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a46:	7e 6d                	jle    800ab5 <vprintfmt+0x219>
  800a48:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800a4c:	74 67                	je     800ab5 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800a4e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a51:	83 ec 08             	sub    $0x8,%esp
  800a54:	50                   	push   %eax
  800a55:	56                   	push   %esi
  800a56:	e8 1e 03 00 00       	call   800d79 <strnlen>
  800a5b:	83 c4 10             	add    $0x10,%esp
  800a5e:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800a61:	eb 16                	jmp    800a79 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800a63:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800a67:	83 ec 08             	sub    $0x8,%esp
  800a6a:	ff 75 0c             	pushl  0xc(%ebp)
  800a6d:	50                   	push   %eax
  800a6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800a71:	ff d0                	call   *%eax
  800a73:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800a76:	ff 4d e4             	decl   -0x1c(%ebp)
  800a79:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a7d:	7f e4                	jg     800a63 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a7f:	eb 34                	jmp    800ab5 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800a81:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800a85:	74 1c                	je     800aa3 <vprintfmt+0x207>
  800a87:	83 fb 1f             	cmp    $0x1f,%ebx
  800a8a:	7e 05                	jle    800a91 <vprintfmt+0x1f5>
  800a8c:	83 fb 7e             	cmp    $0x7e,%ebx
  800a8f:	7e 12                	jle    800aa3 <vprintfmt+0x207>
					putch('?', putdat);
  800a91:	83 ec 08             	sub    $0x8,%esp
  800a94:	ff 75 0c             	pushl  0xc(%ebp)
  800a97:	6a 3f                	push   $0x3f
  800a99:	8b 45 08             	mov    0x8(%ebp),%eax
  800a9c:	ff d0                	call   *%eax
  800a9e:	83 c4 10             	add    $0x10,%esp
  800aa1:	eb 0f                	jmp    800ab2 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800aa3:	83 ec 08             	sub    $0x8,%esp
  800aa6:	ff 75 0c             	pushl  0xc(%ebp)
  800aa9:	53                   	push   %ebx
  800aaa:	8b 45 08             	mov    0x8(%ebp),%eax
  800aad:	ff d0                	call   *%eax
  800aaf:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800ab2:	ff 4d e4             	decl   -0x1c(%ebp)
  800ab5:	89 f0                	mov    %esi,%eax
  800ab7:	8d 70 01             	lea    0x1(%eax),%esi
  800aba:	8a 00                	mov    (%eax),%al
  800abc:	0f be d8             	movsbl %al,%ebx
  800abf:	85 db                	test   %ebx,%ebx
  800ac1:	74 24                	je     800ae7 <vprintfmt+0x24b>
  800ac3:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800ac7:	78 b8                	js     800a81 <vprintfmt+0x1e5>
  800ac9:	ff 4d e0             	decl   -0x20(%ebp)
  800acc:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800ad0:	79 af                	jns    800a81 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800ad2:	eb 13                	jmp    800ae7 <vprintfmt+0x24b>
				putch(' ', putdat);
  800ad4:	83 ec 08             	sub    $0x8,%esp
  800ad7:	ff 75 0c             	pushl  0xc(%ebp)
  800ada:	6a 20                	push   $0x20
  800adc:	8b 45 08             	mov    0x8(%ebp),%eax
  800adf:	ff d0                	call   *%eax
  800ae1:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800ae4:	ff 4d e4             	decl   -0x1c(%ebp)
  800ae7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800aeb:	7f e7                	jg     800ad4 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800aed:	e9 78 01 00 00       	jmp    800c6a <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800af2:	83 ec 08             	sub    $0x8,%esp
  800af5:	ff 75 e8             	pushl  -0x18(%ebp)
  800af8:	8d 45 14             	lea    0x14(%ebp),%eax
  800afb:	50                   	push   %eax
  800afc:	e8 3c fd ff ff       	call   80083d <getint>
  800b01:	83 c4 10             	add    $0x10,%esp
  800b04:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b07:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800b0a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b0d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b10:	85 d2                	test   %edx,%edx
  800b12:	79 23                	jns    800b37 <vprintfmt+0x29b>
				putch('-', putdat);
  800b14:	83 ec 08             	sub    $0x8,%esp
  800b17:	ff 75 0c             	pushl  0xc(%ebp)
  800b1a:	6a 2d                	push   $0x2d
  800b1c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b1f:	ff d0                	call   *%eax
  800b21:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800b24:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b27:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b2a:	f7 d8                	neg    %eax
  800b2c:	83 d2 00             	adc    $0x0,%edx
  800b2f:	f7 da                	neg    %edx
  800b31:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b34:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800b37:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b3e:	e9 bc 00 00 00       	jmp    800bff <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800b43:	83 ec 08             	sub    $0x8,%esp
  800b46:	ff 75 e8             	pushl  -0x18(%ebp)
  800b49:	8d 45 14             	lea    0x14(%ebp),%eax
  800b4c:	50                   	push   %eax
  800b4d:	e8 84 fc ff ff       	call   8007d6 <getuint>
  800b52:	83 c4 10             	add    $0x10,%esp
  800b55:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b58:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800b5b:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b62:	e9 98 00 00 00       	jmp    800bff <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800b67:	83 ec 08             	sub    $0x8,%esp
  800b6a:	ff 75 0c             	pushl  0xc(%ebp)
  800b6d:	6a 58                	push   $0x58
  800b6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800b72:	ff d0                	call   *%eax
  800b74:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b77:	83 ec 08             	sub    $0x8,%esp
  800b7a:	ff 75 0c             	pushl  0xc(%ebp)
  800b7d:	6a 58                	push   $0x58
  800b7f:	8b 45 08             	mov    0x8(%ebp),%eax
  800b82:	ff d0                	call   *%eax
  800b84:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b87:	83 ec 08             	sub    $0x8,%esp
  800b8a:	ff 75 0c             	pushl  0xc(%ebp)
  800b8d:	6a 58                	push   $0x58
  800b8f:	8b 45 08             	mov    0x8(%ebp),%eax
  800b92:	ff d0                	call   *%eax
  800b94:	83 c4 10             	add    $0x10,%esp
			break;
  800b97:	e9 ce 00 00 00       	jmp    800c6a <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800b9c:	83 ec 08             	sub    $0x8,%esp
  800b9f:	ff 75 0c             	pushl  0xc(%ebp)
  800ba2:	6a 30                	push   $0x30
  800ba4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ba7:	ff d0                	call   *%eax
  800ba9:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800bac:	83 ec 08             	sub    $0x8,%esp
  800baf:	ff 75 0c             	pushl  0xc(%ebp)
  800bb2:	6a 78                	push   $0x78
  800bb4:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb7:	ff d0                	call   *%eax
  800bb9:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800bbc:	8b 45 14             	mov    0x14(%ebp),%eax
  800bbf:	83 c0 04             	add    $0x4,%eax
  800bc2:	89 45 14             	mov    %eax,0x14(%ebp)
  800bc5:	8b 45 14             	mov    0x14(%ebp),%eax
  800bc8:	83 e8 04             	sub    $0x4,%eax
  800bcb:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800bcd:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bd0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800bd7:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800bde:	eb 1f                	jmp    800bff <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800be0:	83 ec 08             	sub    $0x8,%esp
  800be3:	ff 75 e8             	pushl  -0x18(%ebp)
  800be6:	8d 45 14             	lea    0x14(%ebp),%eax
  800be9:	50                   	push   %eax
  800bea:	e8 e7 fb ff ff       	call   8007d6 <getuint>
  800bef:	83 c4 10             	add    $0x10,%esp
  800bf2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bf5:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800bf8:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800bff:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800c03:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800c06:	83 ec 04             	sub    $0x4,%esp
  800c09:	52                   	push   %edx
  800c0a:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c0d:	50                   	push   %eax
  800c0e:	ff 75 f4             	pushl  -0xc(%ebp)
  800c11:	ff 75 f0             	pushl  -0x10(%ebp)
  800c14:	ff 75 0c             	pushl  0xc(%ebp)
  800c17:	ff 75 08             	pushl  0x8(%ebp)
  800c1a:	e8 00 fb ff ff       	call   80071f <printnum>
  800c1f:	83 c4 20             	add    $0x20,%esp
			break;
  800c22:	eb 46                	jmp    800c6a <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800c24:	83 ec 08             	sub    $0x8,%esp
  800c27:	ff 75 0c             	pushl  0xc(%ebp)
  800c2a:	53                   	push   %ebx
  800c2b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c2e:	ff d0                	call   *%eax
  800c30:	83 c4 10             	add    $0x10,%esp
			break;
  800c33:	eb 35                	jmp    800c6a <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800c35:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800c3c:	eb 2c                	jmp    800c6a <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800c3e:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800c45:	eb 23                	jmp    800c6a <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800c47:	83 ec 08             	sub    $0x8,%esp
  800c4a:	ff 75 0c             	pushl  0xc(%ebp)
  800c4d:	6a 25                	push   $0x25
  800c4f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c52:	ff d0                	call   *%eax
  800c54:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800c57:	ff 4d 10             	decl   0x10(%ebp)
  800c5a:	eb 03                	jmp    800c5f <vprintfmt+0x3c3>
  800c5c:	ff 4d 10             	decl   0x10(%ebp)
  800c5f:	8b 45 10             	mov    0x10(%ebp),%eax
  800c62:	48                   	dec    %eax
  800c63:	8a 00                	mov    (%eax),%al
  800c65:	3c 25                	cmp    $0x25,%al
  800c67:	75 f3                	jne    800c5c <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800c69:	90                   	nop
		}
	}
  800c6a:	e9 35 fc ff ff       	jmp    8008a4 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800c6f:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800c70:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800c73:	5b                   	pop    %ebx
  800c74:	5e                   	pop    %esi
  800c75:	5d                   	pop    %ebp
  800c76:	c3                   	ret    

00800c77 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800c77:	55                   	push   %ebp
  800c78:	89 e5                	mov    %esp,%ebp
  800c7a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800c7d:	8d 45 10             	lea    0x10(%ebp),%eax
  800c80:	83 c0 04             	add    $0x4,%eax
  800c83:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800c86:	8b 45 10             	mov    0x10(%ebp),%eax
  800c89:	ff 75 f4             	pushl  -0xc(%ebp)
  800c8c:	50                   	push   %eax
  800c8d:	ff 75 0c             	pushl  0xc(%ebp)
  800c90:	ff 75 08             	pushl  0x8(%ebp)
  800c93:	e8 04 fc ff ff       	call   80089c <vprintfmt>
  800c98:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800c9b:	90                   	nop
  800c9c:	c9                   	leave  
  800c9d:	c3                   	ret    

00800c9e <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800c9e:	55                   	push   %ebp
  800c9f:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800ca1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ca4:	8b 40 08             	mov    0x8(%eax),%eax
  800ca7:	8d 50 01             	lea    0x1(%eax),%edx
  800caa:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cad:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800cb0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cb3:	8b 10                	mov    (%eax),%edx
  800cb5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cb8:	8b 40 04             	mov    0x4(%eax),%eax
  800cbb:	39 c2                	cmp    %eax,%edx
  800cbd:	73 12                	jae    800cd1 <sprintputch+0x33>
		*b->buf++ = ch;
  800cbf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cc2:	8b 00                	mov    (%eax),%eax
  800cc4:	8d 48 01             	lea    0x1(%eax),%ecx
  800cc7:	8b 55 0c             	mov    0xc(%ebp),%edx
  800cca:	89 0a                	mov    %ecx,(%edx)
  800ccc:	8b 55 08             	mov    0x8(%ebp),%edx
  800ccf:	88 10                	mov    %dl,(%eax)
}
  800cd1:	90                   	nop
  800cd2:	5d                   	pop    %ebp
  800cd3:	c3                   	ret    

00800cd4 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800cd4:	55                   	push   %ebp
  800cd5:	89 e5                	mov    %esp,%ebp
  800cd7:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800cda:	8b 45 08             	mov    0x8(%ebp),%eax
  800cdd:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800ce0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ce3:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ce6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce9:	01 d0                	add    %edx,%eax
  800ceb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cee:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800cf5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800cf9:	74 06                	je     800d01 <vsnprintf+0x2d>
  800cfb:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cff:	7f 07                	jg     800d08 <vsnprintf+0x34>
		return -E_INVAL;
  800d01:	b8 03 00 00 00       	mov    $0x3,%eax
  800d06:	eb 20                	jmp    800d28 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800d08:	ff 75 14             	pushl  0x14(%ebp)
  800d0b:	ff 75 10             	pushl  0x10(%ebp)
  800d0e:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800d11:	50                   	push   %eax
  800d12:	68 9e 0c 80 00       	push   $0x800c9e
  800d17:	e8 80 fb ff ff       	call   80089c <vprintfmt>
  800d1c:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800d1f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d22:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800d25:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800d28:	c9                   	leave  
  800d29:	c3                   	ret    

00800d2a <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800d2a:	55                   	push   %ebp
  800d2b:	89 e5                	mov    %esp,%ebp
  800d2d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800d30:	8d 45 10             	lea    0x10(%ebp),%eax
  800d33:	83 c0 04             	add    $0x4,%eax
  800d36:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800d39:	8b 45 10             	mov    0x10(%ebp),%eax
  800d3c:	ff 75 f4             	pushl  -0xc(%ebp)
  800d3f:	50                   	push   %eax
  800d40:	ff 75 0c             	pushl  0xc(%ebp)
  800d43:	ff 75 08             	pushl  0x8(%ebp)
  800d46:	e8 89 ff ff ff       	call   800cd4 <vsnprintf>
  800d4b:	83 c4 10             	add    $0x10,%esp
  800d4e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800d51:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d54:	c9                   	leave  
  800d55:	c3                   	ret    

00800d56 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d56:	55                   	push   %ebp
  800d57:	89 e5                	mov    %esp,%ebp
  800d59:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d5c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d63:	eb 06                	jmp    800d6b <strlen+0x15>
		n++;
  800d65:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800d68:	ff 45 08             	incl   0x8(%ebp)
  800d6b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d6e:	8a 00                	mov    (%eax),%al
  800d70:	84 c0                	test   %al,%al
  800d72:	75 f1                	jne    800d65 <strlen+0xf>
		n++;
	return n;
  800d74:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d77:	c9                   	leave  
  800d78:	c3                   	ret    

00800d79 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800d79:	55                   	push   %ebp
  800d7a:	89 e5                	mov    %esp,%ebp
  800d7c:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d7f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d86:	eb 09                	jmp    800d91 <strnlen+0x18>
		n++;
  800d88:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d8b:	ff 45 08             	incl   0x8(%ebp)
  800d8e:	ff 4d 0c             	decl   0xc(%ebp)
  800d91:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d95:	74 09                	je     800da0 <strnlen+0x27>
  800d97:	8b 45 08             	mov    0x8(%ebp),%eax
  800d9a:	8a 00                	mov    (%eax),%al
  800d9c:	84 c0                	test   %al,%al
  800d9e:	75 e8                	jne    800d88 <strnlen+0xf>
		n++;
	return n;
  800da0:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800da3:	c9                   	leave  
  800da4:	c3                   	ret    

00800da5 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800da5:	55                   	push   %ebp
  800da6:	89 e5                	mov    %esp,%ebp
  800da8:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800dab:	8b 45 08             	mov    0x8(%ebp),%eax
  800dae:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800db1:	90                   	nop
  800db2:	8b 45 08             	mov    0x8(%ebp),%eax
  800db5:	8d 50 01             	lea    0x1(%eax),%edx
  800db8:	89 55 08             	mov    %edx,0x8(%ebp)
  800dbb:	8b 55 0c             	mov    0xc(%ebp),%edx
  800dbe:	8d 4a 01             	lea    0x1(%edx),%ecx
  800dc1:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800dc4:	8a 12                	mov    (%edx),%dl
  800dc6:	88 10                	mov    %dl,(%eax)
  800dc8:	8a 00                	mov    (%eax),%al
  800dca:	84 c0                	test   %al,%al
  800dcc:	75 e4                	jne    800db2 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800dce:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800dd1:	c9                   	leave  
  800dd2:	c3                   	ret    

00800dd3 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800dd3:	55                   	push   %ebp
  800dd4:	89 e5                	mov    %esp,%ebp
  800dd6:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800dd9:	8b 45 08             	mov    0x8(%ebp),%eax
  800ddc:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800ddf:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800de6:	eb 1f                	jmp    800e07 <strncpy+0x34>
		*dst++ = *src;
  800de8:	8b 45 08             	mov    0x8(%ebp),%eax
  800deb:	8d 50 01             	lea    0x1(%eax),%edx
  800dee:	89 55 08             	mov    %edx,0x8(%ebp)
  800df1:	8b 55 0c             	mov    0xc(%ebp),%edx
  800df4:	8a 12                	mov    (%edx),%dl
  800df6:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800df8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dfb:	8a 00                	mov    (%eax),%al
  800dfd:	84 c0                	test   %al,%al
  800dff:	74 03                	je     800e04 <strncpy+0x31>
			src++;
  800e01:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800e04:	ff 45 fc             	incl   -0x4(%ebp)
  800e07:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e0a:	3b 45 10             	cmp    0x10(%ebp),%eax
  800e0d:	72 d9                	jb     800de8 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800e0f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800e12:	c9                   	leave  
  800e13:	c3                   	ret    

00800e14 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800e14:	55                   	push   %ebp
  800e15:	89 e5                	mov    %esp,%ebp
  800e17:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800e1a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800e20:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e24:	74 30                	je     800e56 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800e26:	eb 16                	jmp    800e3e <strlcpy+0x2a>
			*dst++ = *src++;
  800e28:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2b:	8d 50 01             	lea    0x1(%eax),%edx
  800e2e:	89 55 08             	mov    %edx,0x8(%ebp)
  800e31:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e34:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e37:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e3a:	8a 12                	mov    (%edx),%dl
  800e3c:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e3e:	ff 4d 10             	decl   0x10(%ebp)
  800e41:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e45:	74 09                	je     800e50 <strlcpy+0x3c>
  800e47:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e4a:	8a 00                	mov    (%eax),%al
  800e4c:	84 c0                	test   %al,%al
  800e4e:	75 d8                	jne    800e28 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e50:	8b 45 08             	mov    0x8(%ebp),%eax
  800e53:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e56:	8b 55 08             	mov    0x8(%ebp),%edx
  800e59:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e5c:	29 c2                	sub    %eax,%edx
  800e5e:	89 d0                	mov    %edx,%eax
}
  800e60:	c9                   	leave  
  800e61:	c3                   	ret    

00800e62 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e62:	55                   	push   %ebp
  800e63:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e65:	eb 06                	jmp    800e6d <strcmp+0xb>
		p++, q++;
  800e67:	ff 45 08             	incl   0x8(%ebp)
  800e6a:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800e6d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e70:	8a 00                	mov    (%eax),%al
  800e72:	84 c0                	test   %al,%al
  800e74:	74 0e                	je     800e84 <strcmp+0x22>
  800e76:	8b 45 08             	mov    0x8(%ebp),%eax
  800e79:	8a 10                	mov    (%eax),%dl
  800e7b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e7e:	8a 00                	mov    (%eax),%al
  800e80:	38 c2                	cmp    %al,%dl
  800e82:	74 e3                	je     800e67 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800e84:	8b 45 08             	mov    0x8(%ebp),%eax
  800e87:	8a 00                	mov    (%eax),%al
  800e89:	0f b6 d0             	movzbl %al,%edx
  800e8c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e8f:	8a 00                	mov    (%eax),%al
  800e91:	0f b6 c0             	movzbl %al,%eax
  800e94:	29 c2                	sub    %eax,%edx
  800e96:	89 d0                	mov    %edx,%eax
}
  800e98:	5d                   	pop    %ebp
  800e99:	c3                   	ret    

00800e9a <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e9a:	55                   	push   %ebp
  800e9b:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e9d:	eb 09                	jmp    800ea8 <strncmp+0xe>
		n--, p++, q++;
  800e9f:	ff 4d 10             	decl   0x10(%ebp)
  800ea2:	ff 45 08             	incl   0x8(%ebp)
  800ea5:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800ea8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800eac:	74 17                	je     800ec5 <strncmp+0x2b>
  800eae:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb1:	8a 00                	mov    (%eax),%al
  800eb3:	84 c0                	test   %al,%al
  800eb5:	74 0e                	je     800ec5 <strncmp+0x2b>
  800eb7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eba:	8a 10                	mov    (%eax),%dl
  800ebc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ebf:	8a 00                	mov    (%eax),%al
  800ec1:	38 c2                	cmp    %al,%dl
  800ec3:	74 da                	je     800e9f <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800ec5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ec9:	75 07                	jne    800ed2 <strncmp+0x38>
		return 0;
  800ecb:	b8 00 00 00 00       	mov    $0x0,%eax
  800ed0:	eb 14                	jmp    800ee6 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800ed2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed5:	8a 00                	mov    (%eax),%al
  800ed7:	0f b6 d0             	movzbl %al,%edx
  800eda:	8b 45 0c             	mov    0xc(%ebp),%eax
  800edd:	8a 00                	mov    (%eax),%al
  800edf:	0f b6 c0             	movzbl %al,%eax
  800ee2:	29 c2                	sub    %eax,%edx
  800ee4:	89 d0                	mov    %edx,%eax
}
  800ee6:	5d                   	pop    %ebp
  800ee7:	c3                   	ret    

00800ee8 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800ee8:	55                   	push   %ebp
  800ee9:	89 e5                	mov    %esp,%ebp
  800eeb:	83 ec 04             	sub    $0x4,%esp
  800eee:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ef1:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ef4:	eb 12                	jmp    800f08 <strchr+0x20>
		if (*s == c)
  800ef6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef9:	8a 00                	mov    (%eax),%al
  800efb:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800efe:	75 05                	jne    800f05 <strchr+0x1d>
			return (char *) s;
  800f00:	8b 45 08             	mov    0x8(%ebp),%eax
  800f03:	eb 11                	jmp    800f16 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800f05:	ff 45 08             	incl   0x8(%ebp)
  800f08:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0b:	8a 00                	mov    (%eax),%al
  800f0d:	84 c0                	test   %al,%al
  800f0f:	75 e5                	jne    800ef6 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800f11:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f16:	c9                   	leave  
  800f17:	c3                   	ret    

00800f18 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800f18:	55                   	push   %ebp
  800f19:	89 e5                	mov    %esp,%ebp
  800f1b:	83 ec 04             	sub    $0x4,%esp
  800f1e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f21:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f24:	eb 0d                	jmp    800f33 <strfind+0x1b>
		if (*s == c)
  800f26:	8b 45 08             	mov    0x8(%ebp),%eax
  800f29:	8a 00                	mov    (%eax),%al
  800f2b:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f2e:	74 0e                	je     800f3e <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f30:	ff 45 08             	incl   0x8(%ebp)
  800f33:	8b 45 08             	mov    0x8(%ebp),%eax
  800f36:	8a 00                	mov    (%eax),%al
  800f38:	84 c0                	test   %al,%al
  800f3a:	75 ea                	jne    800f26 <strfind+0xe>
  800f3c:	eb 01                	jmp    800f3f <strfind+0x27>
		if (*s == c)
			break;
  800f3e:	90                   	nop
	return (char *) s;
  800f3f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f42:	c9                   	leave  
  800f43:	c3                   	ret    

00800f44 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f44:	55                   	push   %ebp
  800f45:	89 e5                	mov    %esp,%ebp
  800f47:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f4a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f50:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f54:	76 63                	jbe    800fb9 <memset+0x75>
		uint64 data_block = c;
  800f56:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f59:	99                   	cltd   
  800f5a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f5d:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f60:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f63:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f66:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800f6a:	c1 e0 08             	shl    $0x8,%eax
  800f6d:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f70:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800f73:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f76:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f79:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800f7d:	c1 e0 10             	shl    $0x10,%eax
  800f80:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f83:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800f86:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f89:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f8c:	89 c2                	mov    %eax,%edx
  800f8e:	b8 00 00 00 00       	mov    $0x0,%eax
  800f93:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f96:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f99:	eb 18                	jmp    800fb3 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f9b:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f9e:	8d 41 08             	lea    0x8(%ecx),%eax
  800fa1:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800fa4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fa7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800faa:	89 01                	mov    %eax,(%ecx)
  800fac:	89 51 04             	mov    %edx,0x4(%ecx)
  800faf:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800fb3:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fb7:	77 e2                	ja     800f9b <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800fb9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fbd:	74 23                	je     800fe2 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800fbf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fc2:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800fc5:	eb 0e                	jmp    800fd5 <memset+0x91>
			*p8++ = (uint8)c;
  800fc7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fca:	8d 50 01             	lea    0x1(%eax),%edx
  800fcd:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800fd0:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fd3:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800fd5:	8b 45 10             	mov    0x10(%ebp),%eax
  800fd8:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fdb:	89 55 10             	mov    %edx,0x10(%ebp)
  800fde:	85 c0                	test   %eax,%eax
  800fe0:	75 e5                	jne    800fc7 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800fe2:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fe5:	c9                   	leave  
  800fe6:	c3                   	ret    

00800fe7 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800fe7:	55                   	push   %ebp
  800fe8:	89 e5                	mov    %esp,%ebp
  800fea:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800fed:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ff0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800ff3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff6:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800ff9:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ffd:	76 24                	jbe    801023 <memcpy+0x3c>
		while(n >= 8){
  800fff:	eb 1c                	jmp    80101d <memcpy+0x36>
			*d64 = *s64;
  801001:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801004:	8b 50 04             	mov    0x4(%eax),%edx
  801007:	8b 00                	mov    (%eax),%eax
  801009:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80100c:	89 01                	mov    %eax,(%ecx)
  80100e:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801011:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801015:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801019:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80101d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801021:	77 de                	ja     801001 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801023:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801027:	74 31                	je     80105a <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801029:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80102c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80102f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801032:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801035:	eb 16                	jmp    80104d <memcpy+0x66>
			*d8++ = *s8++;
  801037:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80103a:	8d 50 01             	lea    0x1(%eax),%edx
  80103d:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801040:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801043:	8d 4a 01             	lea    0x1(%edx),%ecx
  801046:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801049:	8a 12                	mov    (%edx),%dl
  80104b:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80104d:	8b 45 10             	mov    0x10(%ebp),%eax
  801050:	8d 50 ff             	lea    -0x1(%eax),%edx
  801053:	89 55 10             	mov    %edx,0x10(%ebp)
  801056:	85 c0                	test   %eax,%eax
  801058:	75 dd                	jne    801037 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80105a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80105d:	c9                   	leave  
  80105e:	c3                   	ret    

0080105f <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80105f:	55                   	push   %ebp
  801060:	89 e5                	mov    %esp,%ebp
  801062:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801065:	8b 45 0c             	mov    0xc(%ebp),%eax
  801068:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80106b:	8b 45 08             	mov    0x8(%ebp),%eax
  80106e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801071:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801074:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801077:	73 50                	jae    8010c9 <memmove+0x6a>
  801079:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80107c:	8b 45 10             	mov    0x10(%ebp),%eax
  80107f:	01 d0                	add    %edx,%eax
  801081:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801084:	76 43                	jbe    8010c9 <memmove+0x6a>
		s += n;
  801086:	8b 45 10             	mov    0x10(%ebp),%eax
  801089:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80108c:	8b 45 10             	mov    0x10(%ebp),%eax
  80108f:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801092:	eb 10                	jmp    8010a4 <memmove+0x45>
			*--d = *--s;
  801094:	ff 4d f8             	decl   -0x8(%ebp)
  801097:	ff 4d fc             	decl   -0x4(%ebp)
  80109a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80109d:	8a 10                	mov    (%eax),%dl
  80109f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010a2:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8010a4:	8b 45 10             	mov    0x10(%ebp),%eax
  8010a7:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010aa:	89 55 10             	mov    %edx,0x10(%ebp)
  8010ad:	85 c0                	test   %eax,%eax
  8010af:	75 e3                	jne    801094 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8010b1:	eb 23                	jmp    8010d6 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8010b3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010b6:	8d 50 01             	lea    0x1(%eax),%edx
  8010b9:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010bc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010bf:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010c2:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8010c5:	8a 12                	mov    (%edx),%dl
  8010c7:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8010c9:	8b 45 10             	mov    0x10(%ebp),%eax
  8010cc:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010cf:	89 55 10             	mov    %edx,0x10(%ebp)
  8010d2:	85 c0                	test   %eax,%eax
  8010d4:	75 dd                	jne    8010b3 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8010d6:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010d9:	c9                   	leave  
  8010da:	c3                   	ret    

008010db <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8010db:	55                   	push   %ebp
  8010dc:	89 e5                	mov    %esp,%ebp
  8010de:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8010e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8010e7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ea:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8010ed:	eb 2a                	jmp    801119 <memcmp+0x3e>
		if (*s1 != *s2)
  8010ef:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010f2:	8a 10                	mov    (%eax),%dl
  8010f4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010f7:	8a 00                	mov    (%eax),%al
  8010f9:	38 c2                	cmp    %al,%dl
  8010fb:	74 16                	je     801113 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8010fd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801100:	8a 00                	mov    (%eax),%al
  801102:	0f b6 d0             	movzbl %al,%edx
  801105:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801108:	8a 00                	mov    (%eax),%al
  80110a:	0f b6 c0             	movzbl %al,%eax
  80110d:	29 c2                	sub    %eax,%edx
  80110f:	89 d0                	mov    %edx,%eax
  801111:	eb 18                	jmp    80112b <memcmp+0x50>
		s1++, s2++;
  801113:	ff 45 fc             	incl   -0x4(%ebp)
  801116:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801119:	8b 45 10             	mov    0x10(%ebp),%eax
  80111c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80111f:	89 55 10             	mov    %edx,0x10(%ebp)
  801122:	85 c0                	test   %eax,%eax
  801124:	75 c9                	jne    8010ef <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801126:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80112b:	c9                   	leave  
  80112c:	c3                   	ret    

0080112d <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80112d:	55                   	push   %ebp
  80112e:	89 e5                	mov    %esp,%ebp
  801130:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801133:	8b 55 08             	mov    0x8(%ebp),%edx
  801136:	8b 45 10             	mov    0x10(%ebp),%eax
  801139:	01 d0                	add    %edx,%eax
  80113b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80113e:	eb 15                	jmp    801155 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801140:	8b 45 08             	mov    0x8(%ebp),%eax
  801143:	8a 00                	mov    (%eax),%al
  801145:	0f b6 d0             	movzbl %al,%edx
  801148:	8b 45 0c             	mov    0xc(%ebp),%eax
  80114b:	0f b6 c0             	movzbl %al,%eax
  80114e:	39 c2                	cmp    %eax,%edx
  801150:	74 0d                	je     80115f <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801152:	ff 45 08             	incl   0x8(%ebp)
  801155:	8b 45 08             	mov    0x8(%ebp),%eax
  801158:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80115b:	72 e3                	jb     801140 <memfind+0x13>
  80115d:	eb 01                	jmp    801160 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80115f:	90                   	nop
	return (void *) s;
  801160:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801163:	c9                   	leave  
  801164:	c3                   	ret    

00801165 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801165:	55                   	push   %ebp
  801166:	89 e5                	mov    %esp,%ebp
  801168:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80116b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801172:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801179:	eb 03                	jmp    80117e <strtol+0x19>
		s++;
  80117b:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80117e:	8b 45 08             	mov    0x8(%ebp),%eax
  801181:	8a 00                	mov    (%eax),%al
  801183:	3c 20                	cmp    $0x20,%al
  801185:	74 f4                	je     80117b <strtol+0x16>
  801187:	8b 45 08             	mov    0x8(%ebp),%eax
  80118a:	8a 00                	mov    (%eax),%al
  80118c:	3c 09                	cmp    $0x9,%al
  80118e:	74 eb                	je     80117b <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801190:	8b 45 08             	mov    0x8(%ebp),%eax
  801193:	8a 00                	mov    (%eax),%al
  801195:	3c 2b                	cmp    $0x2b,%al
  801197:	75 05                	jne    80119e <strtol+0x39>
		s++;
  801199:	ff 45 08             	incl   0x8(%ebp)
  80119c:	eb 13                	jmp    8011b1 <strtol+0x4c>
	else if (*s == '-')
  80119e:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a1:	8a 00                	mov    (%eax),%al
  8011a3:	3c 2d                	cmp    $0x2d,%al
  8011a5:	75 0a                	jne    8011b1 <strtol+0x4c>
		s++, neg = 1;
  8011a7:	ff 45 08             	incl   0x8(%ebp)
  8011aa:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8011b1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011b5:	74 06                	je     8011bd <strtol+0x58>
  8011b7:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8011bb:	75 20                	jne    8011dd <strtol+0x78>
  8011bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c0:	8a 00                	mov    (%eax),%al
  8011c2:	3c 30                	cmp    $0x30,%al
  8011c4:	75 17                	jne    8011dd <strtol+0x78>
  8011c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c9:	40                   	inc    %eax
  8011ca:	8a 00                	mov    (%eax),%al
  8011cc:	3c 78                	cmp    $0x78,%al
  8011ce:	75 0d                	jne    8011dd <strtol+0x78>
		s += 2, base = 16;
  8011d0:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8011d4:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8011db:	eb 28                	jmp    801205 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8011dd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011e1:	75 15                	jne    8011f8 <strtol+0x93>
  8011e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e6:	8a 00                	mov    (%eax),%al
  8011e8:	3c 30                	cmp    $0x30,%al
  8011ea:	75 0c                	jne    8011f8 <strtol+0x93>
		s++, base = 8;
  8011ec:	ff 45 08             	incl   0x8(%ebp)
  8011ef:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8011f6:	eb 0d                	jmp    801205 <strtol+0xa0>
	else if (base == 0)
  8011f8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011fc:	75 07                	jne    801205 <strtol+0xa0>
		base = 10;
  8011fe:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801205:	8b 45 08             	mov    0x8(%ebp),%eax
  801208:	8a 00                	mov    (%eax),%al
  80120a:	3c 2f                	cmp    $0x2f,%al
  80120c:	7e 19                	jle    801227 <strtol+0xc2>
  80120e:	8b 45 08             	mov    0x8(%ebp),%eax
  801211:	8a 00                	mov    (%eax),%al
  801213:	3c 39                	cmp    $0x39,%al
  801215:	7f 10                	jg     801227 <strtol+0xc2>
			dig = *s - '0';
  801217:	8b 45 08             	mov    0x8(%ebp),%eax
  80121a:	8a 00                	mov    (%eax),%al
  80121c:	0f be c0             	movsbl %al,%eax
  80121f:	83 e8 30             	sub    $0x30,%eax
  801222:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801225:	eb 42                	jmp    801269 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801227:	8b 45 08             	mov    0x8(%ebp),%eax
  80122a:	8a 00                	mov    (%eax),%al
  80122c:	3c 60                	cmp    $0x60,%al
  80122e:	7e 19                	jle    801249 <strtol+0xe4>
  801230:	8b 45 08             	mov    0x8(%ebp),%eax
  801233:	8a 00                	mov    (%eax),%al
  801235:	3c 7a                	cmp    $0x7a,%al
  801237:	7f 10                	jg     801249 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801239:	8b 45 08             	mov    0x8(%ebp),%eax
  80123c:	8a 00                	mov    (%eax),%al
  80123e:	0f be c0             	movsbl %al,%eax
  801241:	83 e8 57             	sub    $0x57,%eax
  801244:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801247:	eb 20                	jmp    801269 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801249:	8b 45 08             	mov    0x8(%ebp),%eax
  80124c:	8a 00                	mov    (%eax),%al
  80124e:	3c 40                	cmp    $0x40,%al
  801250:	7e 39                	jle    80128b <strtol+0x126>
  801252:	8b 45 08             	mov    0x8(%ebp),%eax
  801255:	8a 00                	mov    (%eax),%al
  801257:	3c 5a                	cmp    $0x5a,%al
  801259:	7f 30                	jg     80128b <strtol+0x126>
			dig = *s - 'A' + 10;
  80125b:	8b 45 08             	mov    0x8(%ebp),%eax
  80125e:	8a 00                	mov    (%eax),%al
  801260:	0f be c0             	movsbl %al,%eax
  801263:	83 e8 37             	sub    $0x37,%eax
  801266:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801269:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80126c:	3b 45 10             	cmp    0x10(%ebp),%eax
  80126f:	7d 19                	jge    80128a <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801271:	ff 45 08             	incl   0x8(%ebp)
  801274:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801277:	0f af 45 10          	imul   0x10(%ebp),%eax
  80127b:	89 c2                	mov    %eax,%edx
  80127d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801280:	01 d0                	add    %edx,%eax
  801282:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801285:	e9 7b ff ff ff       	jmp    801205 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80128a:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80128b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80128f:	74 08                	je     801299 <strtol+0x134>
		*endptr = (char *) s;
  801291:	8b 45 0c             	mov    0xc(%ebp),%eax
  801294:	8b 55 08             	mov    0x8(%ebp),%edx
  801297:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801299:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80129d:	74 07                	je     8012a6 <strtol+0x141>
  80129f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012a2:	f7 d8                	neg    %eax
  8012a4:	eb 03                	jmp    8012a9 <strtol+0x144>
  8012a6:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012a9:	c9                   	leave  
  8012aa:	c3                   	ret    

008012ab <ltostr>:

void
ltostr(long value, char *str)
{
  8012ab:	55                   	push   %ebp
  8012ac:	89 e5                	mov    %esp,%ebp
  8012ae:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8012b1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8012b8:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8012bf:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012c3:	79 13                	jns    8012d8 <ltostr+0x2d>
	{
		neg = 1;
  8012c5:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8012cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012cf:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8012d2:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8012d5:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8012d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8012db:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8012e0:	99                   	cltd   
  8012e1:	f7 f9                	idiv   %ecx
  8012e3:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8012e6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012e9:	8d 50 01             	lea    0x1(%eax),%edx
  8012ec:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8012ef:	89 c2                	mov    %eax,%edx
  8012f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012f4:	01 d0                	add    %edx,%eax
  8012f6:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8012f9:	83 c2 30             	add    $0x30,%edx
  8012fc:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8012fe:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801301:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801306:	f7 e9                	imul   %ecx
  801308:	c1 fa 02             	sar    $0x2,%edx
  80130b:	89 c8                	mov    %ecx,%eax
  80130d:	c1 f8 1f             	sar    $0x1f,%eax
  801310:	29 c2                	sub    %eax,%edx
  801312:	89 d0                	mov    %edx,%eax
  801314:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801317:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80131b:	75 bb                	jne    8012d8 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80131d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801324:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801327:	48                   	dec    %eax
  801328:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80132b:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80132f:	74 3d                	je     80136e <ltostr+0xc3>
		start = 1 ;
  801331:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801338:	eb 34                	jmp    80136e <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80133a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80133d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801340:	01 d0                	add    %edx,%eax
  801342:	8a 00                	mov    (%eax),%al
  801344:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801347:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80134a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80134d:	01 c2                	add    %eax,%edx
  80134f:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801352:	8b 45 0c             	mov    0xc(%ebp),%eax
  801355:	01 c8                	add    %ecx,%eax
  801357:	8a 00                	mov    (%eax),%al
  801359:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80135b:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80135e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801361:	01 c2                	add    %eax,%edx
  801363:	8a 45 eb             	mov    -0x15(%ebp),%al
  801366:	88 02                	mov    %al,(%edx)
		start++ ;
  801368:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80136b:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80136e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801371:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801374:	7c c4                	jl     80133a <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801376:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801379:	8b 45 0c             	mov    0xc(%ebp),%eax
  80137c:	01 d0                	add    %edx,%eax
  80137e:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801381:	90                   	nop
  801382:	c9                   	leave  
  801383:	c3                   	ret    

00801384 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801384:	55                   	push   %ebp
  801385:	89 e5                	mov    %esp,%ebp
  801387:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80138a:	ff 75 08             	pushl  0x8(%ebp)
  80138d:	e8 c4 f9 ff ff       	call   800d56 <strlen>
  801392:	83 c4 04             	add    $0x4,%esp
  801395:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801398:	ff 75 0c             	pushl  0xc(%ebp)
  80139b:	e8 b6 f9 ff ff       	call   800d56 <strlen>
  8013a0:	83 c4 04             	add    $0x4,%esp
  8013a3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8013a6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8013ad:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013b4:	eb 17                	jmp    8013cd <strcconcat+0x49>
		final[s] = str1[s] ;
  8013b6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013b9:	8b 45 10             	mov    0x10(%ebp),%eax
  8013bc:	01 c2                	add    %eax,%edx
  8013be:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8013c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c4:	01 c8                	add    %ecx,%eax
  8013c6:	8a 00                	mov    (%eax),%al
  8013c8:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8013ca:	ff 45 fc             	incl   -0x4(%ebp)
  8013cd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013d0:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8013d3:	7c e1                	jl     8013b6 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8013d5:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8013dc:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8013e3:	eb 1f                	jmp    801404 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8013e5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013e8:	8d 50 01             	lea    0x1(%eax),%edx
  8013eb:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8013ee:	89 c2                	mov    %eax,%edx
  8013f0:	8b 45 10             	mov    0x10(%ebp),%eax
  8013f3:	01 c2                	add    %eax,%edx
  8013f5:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8013f8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013fb:	01 c8                	add    %ecx,%eax
  8013fd:	8a 00                	mov    (%eax),%al
  8013ff:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801401:	ff 45 f8             	incl   -0x8(%ebp)
  801404:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801407:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80140a:	7c d9                	jl     8013e5 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80140c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80140f:	8b 45 10             	mov    0x10(%ebp),%eax
  801412:	01 d0                	add    %edx,%eax
  801414:	c6 00 00             	movb   $0x0,(%eax)
}
  801417:	90                   	nop
  801418:	c9                   	leave  
  801419:	c3                   	ret    

0080141a <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80141a:	55                   	push   %ebp
  80141b:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80141d:	8b 45 14             	mov    0x14(%ebp),%eax
  801420:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801426:	8b 45 14             	mov    0x14(%ebp),%eax
  801429:	8b 00                	mov    (%eax),%eax
  80142b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801432:	8b 45 10             	mov    0x10(%ebp),%eax
  801435:	01 d0                	add    %edx,%eax
  801437:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80143d:	eb 0c                	jmp    80144b <strsplit+0x31>
			*string++ = 0;
  80143f:	8b 45 08             	mov    0x8(%ebp),%eax
  801442:	8d 50 01             	lea    0x1(%eax),%edx
  801445:	89 55 08             	mov    %edx,0x8(%ebp)
  801448:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80144b:	8b 45 08             	mov    0x8(%ebp),%eax
  80144e:	8a 00                	mov    (%eax),%al
  801450:	84 c0                	test   %al,%al
  801452:	74 18                	je     80146c <strsplit+0x52>
  801454:	8b 45 08             	mov    0x8(%ebp),%eax
  801457:	8a 00                	mov    (%eax),%al
  801459:	0f be c0             	movsbl %al,%eax
  80145c:	50                   	push   %eax
  80145d:	ff 75 0c             	pushl  0xc(%ebp)
  801460:	e8 83 fa ff ff       	call   800ee8 <strchr>
  801465:	83 c4 08             	add    $0x8,%esp
  801468:	85 c0                	test   %eax,%eax
  80146a:	75 d3                	jne    80143f <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  80146c:	8b 45 08             	mov    0x8(%ebp),%eax
  80146f:	8a 00                	mov    (%eax),%al
  801471:	84 c0                	test   %al,%al
  801473:	74 5a                	je     8014cf <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801475:	8b 45 14             	mov    0x14(%ebp),%eax
  801478:	8b 00                	mov    (%eax),%eax
  80147a:	83 f8 0f             	cmp    $0xf,%eax
  80147d:	75 07                	jne    801486 <strsplit+0x6c>
		{
			return 0;
  80147f:	b8 00 00 00 00       	mov    $0x0,%eax
  801484:	eb 66                	jmp    8014ec <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801486:	8b 45 14             	mov    0x14(%ebp),%eax
  801489:	8b 00                	mov    (%eax),%eax
  80148b:	8d 48 01             	lea    0x1(%eax),%ecx
  80148e:	8b 55 14             	mov    0x14(%ebp),%edx
  801491:	89 0a                	mov    %ecx,(%edx)
  801493:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80149a:	8b 45 10             	mov    0x10(%ebp),%eax
  80149d:	01 c2                	add    %eax,%edx
  80149f:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a2:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014a4:	eb 03                	jmp    8014a9 <strsplit+0x8f>
			string++;
  8014a6:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ac:	8a 00                	mov    (%eax),%al
  8014ae:	84 c0                	test   %al,%al
  8014b0:	74 8b                	je     80143d <strsplit+0x23>
  8014b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b5:	8a 00                	mov    (%eax),%al
  8014b7:	0f be c0             	movsbl %al,%eax
  8014ba:	50                   	push   %eax
  8014bb:	ff 75 0c             	pushl  0xc(%ebp)
  8014be:	e8 25 fa ff ff       	call   800ee8 <strchr>
  8014c3:	83 c4 08             	add    $0x8,%esp
  8014c6:	85 c0                	test   %eax,%eax
  8014c8:	74 dc                	je     8014a6 <strsplit+0x8c>
			string++;
	}
  8014ca:	e9 6e ff ff ff       	jmp    80143d <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8014cf:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8014d0:	8b 45 14             	mov    0x14(%ebp),%eax
  8014d3:	8b 00                	mov    (%eax),%eax
  8014d5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014dc:	8b 45 10             	mov    0x10(%ebp),%eax
  8014df:	01 d0                	add    %edx,%eax
  8014e1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8014e7:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8014ec:	c9                   	leave  
  8014ed:	c3                   	ret    

008014ee <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8014ee:	55                   	push   %ebp
  8014ef:	89 e5                	mov    %esp,%ebp
  8014f1:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8014f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f7:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8014fa:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801501:	eb 4a                	jmp    80154d <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801503:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801506:	8b 45 08             	mov    0x8(%ebp),%eax
  801509:	01 c2                	add    %eax,%edx
  80150b:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80150e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801511:	01 c8                	add    %ecx,%eax
  801513:	8a 00                	mov    (%eax),%al
  801515:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801517:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80151a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80151d:	01 d0                	add    %edx,%eax
  80151f:	8a 00                	mov    (%eax),%al
  801521:	3c 40                	cmp    $0x40,%al
  801523:	7e 25                	jle    80154a <str2lower+0x5c>
  801525:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801528:	8b 45 0c             	mov    0xc(%ebp),%eax
  80152b:	01 d0                	add    %edx,%eax
  80152d:	8a 00                	mov    (%eax),%al
  80152f:	3c 5a                	cmp    $0x5a,%al
  801531:	7f 17                	jg     80154a <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801533:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801536:	8b 45 08             	mov    0x8(%ebp),%eax
  801539:	01 d0                	add    %edx,%eax
  80153b:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80153e:	8b 55 08             	mov    0x8(%ebp),%edx
  801541:	01 ca                	add    %ecx,%edx
  801543:	8a 12                	mov    (%edx),%dl
  801545:	83 c2 20             	add    $0x20,%edx
  801548:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80154a:	ff 45 fc             	incl   -0x4(%ebp)
  80154d:	ff 75 0c             	pushl  0xc(%ebp)
  801550:	e8 01 f8 ff ff       	call   800d56 <strlen>
  801555:	83 c4 04             	add    $0x4,%esp
  801558:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80155b:	7f a6                	jg     801503 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  80155d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801560:	c9                   	leave  
  801561:	c3                   	ret    

00801562 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801562:	55                   	push   %ebp
  801563:	89 e5                	mov    %esp,%ebp
  801565:	57                   	push   %edi
  801566:	56                   	push   %esi
  801567:	53                   	push   %ebx
  801568:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80156b:	8b 45 08             	mov    0x8(%ebp),%eax
  80156e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801571:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801574:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801577:	8b 7d 18             	mov    0x18(%ebp),%edi
  80157a:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80157d:	cd 30                	int    $0x30
  80157f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801582:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801585:	83 c4 10             	add    $0x10,%esp
  801588:	5b                   	pop    %ebx
  801589:	5e                   	pop    %esi
  80158a:	5f                   	pop    %edi
  80158b:	5d                   	pop    %ebp
  80158c:	c3                   	ret    

0080158d <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80158d:	55                   	push   %ebp
  80158e:	89 e5                	mov    %esp,%ebp
  801590:	83 ec 04             	sub    $0x4,%esp
  801593:	8b 45 10             	mov    0x10(%ebp),%eax
  801596:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801599:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80159c:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8015a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a3:	6a 00                	push   $0x0
  8015a5:	51                   	push   %ecx
  8015a6:	52                   	push   %edx
  8015a7:	ff 75 0c             	pushl  0xc(%ebp)
  8015aa:	50                   	push   %eax
  8015ab:	6a 00                	push   $0x0
  8015ad:	e8 b0 ff ff ff       	call   801562 <syscall>
  8015b2:	83 c4 18             	add    $0x18,%esp
}
  8015b5:	90                   	nop
  8015b6:	c9                   	leave  
  8015b7:	c3                   	ret    

008015b8 <sys_cgetc>:

int
sys_cgetc(void)
{
  8015b8:	55                   	push   %ebp
  8015b9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8015bb:	6a 00                	push   $0x0
  8015bd:	6a 00                	push   $0x0
  8015bf:	6a 00                	push   $0x0
  8015c1:	6a 00                	push   $0x0
  8015c3:	6a 00                	push   $0x0
  8015c5:	6a 02                	push   $0x2
  8015c7:	e8 96 ff ff ff       	call   801562 <syscall>
  8015cc:	83 c4 18             	add    $0x18,%esp
}
  8015cf:	c9                   	leave  
  8015d0:	c3                   	ret    

008015d1 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8015d1:	55                   	push   %ebp
  8015d2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8015d4:	6a 00                	push   $0x0
  8015d6:	6a 00                	push   $0x0
  8015d8:	6a 00                	push   $0x0
  8015da:	6a 00                	push   $0x0
  8015dc:	6a 00                	push   $0x0
  8015de:	6a 03                	push   $0x3
  8015e0:	e8 7d ff ff ff       	call   801562 <syscall>
  8015e5:	83 c4 18             	add    $0x18,%esp
}
  8015e8:	90                   	nop
  8015e9:	c9                   	leave  
  8015ea:	c3                   	ret    

008015eb <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8015eb:	55                   	push   %ebp
  8015ec:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8015ee:	6a 00                	push   $0x0
  8015f0:	6a 00                	push   $0x0
  8015f2:	6a 00                	push   $0x0
  8015f4:	6a 00                	push   $0x0
  8015f6:	6a 00                	push   $0x0
  8015f8:	6a 04                	push   $0x4
  8015fa:	e8 63 ff ff ff       	call   801562 <syscall>
  8015ff:	83 c4 18             	add    $0x18,%esp
}
  801602:	90                   	nop
  801603:	c9                   	leave  
  801604:	c3                   	ret    

00801605 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801605:	55                   	push   %ebp
  801606:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801608:	8b 55 0c             	mov    0xc(%ebp),%edx
  80160b:	8b 45 08             	mov    0x8(%ebp),%eax
  80160e:	6a 00                	push   $0x0
  801610:	6a 00                	push   $0x0
  801612:	6a 00                	push   $0x0
  801614:	52                   	push   %edx
  801615:	50                   	push   %eax
  801616:	6a 08                	push   $0x8
  801618:	e8 45 ff ff ff       	call   801562 <syscall>
  80161d:	83 c4 18             	add    $0x18,%esp
}
  801620:	c9                   	leave  
  801621:	c3                   	ret    

00801622 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801622:	55                   	push   %ebp
  801623:	89 e5                	mov    %esp,%ebp
  801625:	56                   	push   %esi
  801626:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801627:	8b 75 18             	mov    0x18(%ebp),%esi
  80162a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80162d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801630:	8b 55 0c             	mov    0xc(%ebp),%edx
  801633:	8b 45 08             	mov    0x8(%ebp),%eax
  801636:	56                   	push   %esi
  801637:	53                   	push   %ebx
  801638:	51                   	push   %ecx
  801639:	52                   	push   %edx
  80163a:	50                   	push   %eax
  80163b:	6a 09                	push   $0x9
  80163d:	e8 20 ff ff ff       	call   801562 <syscall>
  801642:	83 c4 18             	add    $0x18,%esp
}
  801645:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801648:	5b                   	pop    %ebx
  801649:	5e                   	pop    %esi
  80164a:	5d                   	pop    %ebp
  80164b:	c3                   	ret    

0080164c <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80164c:	55                   	push   %ebp
  80164d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80164f:	6a 00                	push   $0x0
  801651:	6a 00                	push   $0x0
  801653:	6a 00                	push   $0x0
  801655:	6a 00                	push   $0x0
  801657:	ff 75 08             	pushl  0x8(%ebp)
  80165a:	6a 0a                	push   $0xa
  80165c:	e8 01 ff ff ff       	call   801562 <syscall>
  801661:	83 c4 18             	add    $0x18,%esp
}
  801664:	c9                   	leave  
  801665:	c3                   	ret    

00801666 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801666:	55                   	push   %ebp
  801667:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801669:	6a 00                	push   $0x0
  80166b:	6a 00                	push   $0x0
  80166d:	6a 00                	push   $0x0
  80166f:	ff 75 0c             	pushl  0xc(%ebp)
  801672:	ff 75 08             	pushl  0x8(%ebp)
  801675:	6a 0b                	push   $0xb
  801677:	e8 e6 fe ff ff       	call   801562 <syscall>
  80167c:	83 c4 18             	add    $0x18,%esp
}
  80167f:	c9                   	leave  
  801680:	c3                   	ret    

00801681 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801681:	55                   	push   %ebp
  801682:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801684:	6a 00                	push   $0x0
  801686:	6a 00                	push   $0x0
  801688:	6a 00                	push   $0x0
  80168a:	6a 00                	push   $0x0
  80168c:	6a 00                	push   $0x0
  80168e:	6a 0c                	push   $0xc
  801690:	e8 cd fe ff ff       	call   801562 <syscall>
  801695:	83 c4 18             	add    $0x18,%esp
}
  801698:	c9                   	leave  
  801699:	c3                   	ret    

0080169a <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80169a:	55                   	push   %ebp
  80169b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80169d:	6a 00                	push   $0x0
  80169f:	6a 00                	push   $0x0
  8016a1:	6a 00                	push   $0x0
  8016a3:	6a 00                	push   $0x0
  8016a5:	6a 00                	push   $0x0
  8016a7:	6a 0d                	push   $0xd
  8016a9:	e8 b4 fe ff ff       	call   801562 <syscall>
  8016ae:	83 c4 18             	add    $0x18,%esp
}
  8016b1:	c9                   	leave  
  8016b2:	c3                   	ret    

008016b3 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8016b3:	55                   	push   %ebp
  8016b4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8016b6:	6a 00                	push   $0x0
  8016b8:	6a 00                	push   $0x0
  8016ba:	6a 00                	push   $0x0
  8016bc:	6a 00                	push   $0x0
  8016be:	6a 00                	push   $0x0
  8016c0:	6a 0e                	push   $0xe
  8016c2:	e8 9b fe ff ff       	call   801562 <syscall>
  8016c7:	83 c4 18             	add    $0x18,%esp
}
  8016ca:	c9                   	leave  
  8016cb:	c3                   	ret    

008016cc <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8016cc:	55                   	push   %ebp
  8016cd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8016cf:	6a 00                	push   $0x0
  8016d1:	6a 00                	push   $0x0
  8016d3:	6a 00                	push   $0x0
  8016d5:	6a 00                	push   $0x0
  8016d7:	6a 00                	push   $0x0
  8016d9:	6a 0f                	push   $0xf
  8016db:	e8 82 fe ff ff       	call   801562 <syscall>
  8016e0:	83 c4 18             	add    $0x18,%esp
}
  8016e3:	c9                   	leave  
  8016e4:	c3                   	ret    

008016e5 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8016e5:	55                   	push   %ebp
  8016e6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8016e8:	6a 00                	push   $0x0
  8016ea:	6a 00                	push   $0x0
  8016ec:	6a 00                	push   $0x0
  8016ee:	6a 00                	push   $0x0
  8016f0:	ff 75 08             	pushl  0x8(%ebp)
  8016f3:	6a 10                	push   $0x10
  8016f5:	e8 68 fe ff ff       	call   801562 <syscall>
  8016fa:	83 c4 18             	add    $0x18,%esp
}
  8016fd:	c9                   	leave  
  8016fe:	c3                   	ret    

008016ff <sys_scarce_memory>:

void sys_scarce_memory()
{
  8016ff:	55                   	push   %ebp
  801700:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801702:	6a 00                	push   $0x0
  801704:	6a 00                	push   $0x0
  801706:	6a 00                	push   $0x0
  801708:	6a 00                	push   $0x0
  80170a:	6a 00                	push   $0x0
  80170c:	6a 11                	push   $0x11
  80170e:	e8 4f fe ff ff       	call   801562 <syscall>
  801713:	83 c4 18             	add    $0x18,%esp
}
  801716:	90                   	nop
  801717:	c9                   	leave  
  801718:	c3                   	ret    

00801719 <sys_cputc>:

void
sys_cputc(const char c)
{
  801719:	55                   	push   %ebp
  80171a:	89 e5                	mov    %esp,%ebp
  80171c:	83 ec 04             	sub    $0x4,%esp
  80171f:	8b 45 08             	mov    0x8(%ebp),%eax
  801722:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801725:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801729:	6a 00                	push   $0x0
  80172b:	6a 00                	push   $0x0
  80172d:	6a 00                	push   $0x0
  80172f:	6a 00                	push   $0x0
  801731:	50                   	push   %eax
  801732:	6a 01                	push   $0x1
  801734:	e8 29 fe ff ff       	call   801562 <syscall>
  801739:	83 c4 18             	add    $0x18,%esp
}
  80173c:	90                   	nop
  80173d:	c9                   	leave  
  80173e:	c3                   	ret    

0080173f <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80173f:	55                   	push   %ebp
  801740:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801742:	6a 00                	push   $0x0
  801744:	6a 00                	push   $0x0
  801746:	6a 00                	push   $0x0
  801748:	6a 00                	push   $0x0
  80174a:	6a 00                	push   $0x0
  80174c:	6a 14                	push   $0x14
  80174e:	e8 0f fe ff ff       	call   801562 <syscall>
  801753:	83 c4 18             	add    $0x18,%esp
}
  801756:	90                   	nop
  801757:	c9                   	leave  
  801758:	c3                   	ret    

00801759 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801759:	55                   	push   %ebp
  80175a:	89 e5                	mov    %esp,%ebp
  80175c:	83 ec 04             	sub    $0x4,%esp
  80175f:	8b 45 10             	mov    0x10(%ebp),%eax
  801762:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801765:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801768:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80176c:	8b 45 08             	mov    0x8(%ebp),%eax
  80176f:	6a 00                	push   $0x0
  801771:	51                   	push   %ecx
  801772:	52                   	push   %edx
  801773:	ff 75 0c             	pushl  0xc(%ebp)
  801776:	50                   	push   %eax
  801777:	6a 15                	push   $0x15
  801779:	e8 e4 fd ff ff       	call   801562 <syscall>
  80177e:	83 c4 18             	add    $0x18,%esp
}
  801781:	c9                   	leave  
  801782:	c3                   	ret    

00801783 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801783:	55                   	push   %ebp
  801784:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801786:	8b 55 10             	mov    0x10(%ebp),%edx
  801789:	8b 45 0c             	mov    0xc(%ebp),%eax
  80178c:	6a 00                	push   $0x0
  80178e:	6a 00                	push   $0x0
  801790:	52                   	push   %edx
  801791:	50                   	push   %eax
  801792:	ff 75 08             	pushl  0x8(%ebp)
  801795:	6a 16                	push   $0x16
  801797:	e8 c6 fd ff ff       	call   801562 <syscall>
  80179c:	83 c4 18             	add    $0x18,%esp
}
  80179f:	c9                   	leave  
  8017a0:	c3                   	ret    

008017a1 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8017a1:	55                   	push   %ebp
  8017a2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8017a4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8017aa:	6a 00                	push   $0x0
  8017ac:	6a 00                	push   $0x0
  8017ae:	6a 00                	push   $0x0
  8017b0:	52                   	push   %edx
  8017b1:	50                   	push   %eax
  8017b2:	6a 17                	push   $0x17
  8017b4:	e8 a9 fd ff ff       	call   801562 <syscall>
  8017b9:	83 c4 18             	add    $0x18,%esp
}
  8017bc:	c9                   	leave  
  8017bd:	c3                   	ret    

008017be <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8017be:	55                   	push   %ebp
  8017bf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8017c1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c7:	6a 00                	push   $0x0
  8017c9:	6a 00                	push   $0x0
  8017cb:	6a 00                	push   $0x0
  8017cd:	52                   	push   %edx
  8017ce:	50                   	push   %eax
  8017cf:	6a 18                	push   $0x18
  8017d1:	e8 8c fd ff ff       	call   801562 <syscall>
  8017d6:	83 c4 18             	add    $0x18,%esp
}
  8017d9:	c9                   	leave  
  8017da:	c3                   	ret    

008017db <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8017db:	55                   	push   %ebp
  8017dc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8017de:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e1:	6a 00                	push   $0x0
  8017e3:	ff 75 14             	pushl  0x14(%ebp)
  8017e6:	ff 75 10             	pushl  0x10(%ebp)
  8017e9:	ff 75 0c             	pushl  0xc(%ebp)
  8017ec:	50                   	push   %eax
  8017ed:	6a 19                	push   $0x19
  8017ef:	e8 6e fd ff ff       	call   801562 <syscall>
  8017f4:	83 c4 18             	add    $0x18,%esp
}
  8017f7:	c9                   	leave  
  8017f8:	c3                   	ret    

008017f9 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8017f9:	55                   	push   %ebp
  8017fa:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8017fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ff:	6a 00                	push   $0x0
  801801:	6a 00                	push   $0x0
  801803:	6a 00                	push   $0x0
  801805:	6a 00                	push   $0x0
  801807:	50                   	push   %eax
  801808:	6a 1a                	push   $0x1a
  80180a:	e8 53 fd ff ff       	call   801562 <syscall>
  80180f:	83 c4 18             	add    $0x18,%esp
}
  801812:	90                   	nop
  801813:	c9                   	leave  
  801814:	c3                   	ret    

00801815 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801815:	55                   	push   %ebp
  801816:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801818:	8b 45 08             	mov    0x8(%ebp),%eax
  80181b:	6a 00                	push   $0x0
  80181d:	6a 00                	push   $0x0
  80181f:	6a 00                	push   $0x0
  801821:	6a 00                	push   $0x0
  801823:	50                   	push   %eax
  801824:	6a 1b                	push   $0x1b
  801826:	e8 37 fd ff ff       	call   801562 <syscall>
  80182b:	83 c4 18             	add    $0x18,%esp
}
  80182e:	c9                   	leave  
  80182f:	c3                   	ret    

00801830 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801830:	55                   	push   %ebp
  801831:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801833:	6a 00                	push   $0x0
  801835:	6a 00                	push   $0x0
  801837:	6a 00                	push   $0x0
  801839:	6a 00                	push   $0x0
  80183b:	6a 00                	push   $0x0
  80183d:	6a 05                	push   $0x5
  80183f:	e8 1e fd ff ff       	call   801562 <syscall>
  801844:	83 c4 18             	add    $0x18,%esp
}
  801847:	c9                   	leave  
  801848:	c3                   	ret    

00801849 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801849:	55                   	push   %ebp
  80184a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80184c:	6a 00                	push   $0x0
  80184e:	6a 00                	push   $0x0
  801850:	6a 00                	push   $0x0
  801852:	6a 00                	push   $0x0
  801854:	6a 00                	push   $0x0
  801856:	6a 06                	push   $0x6
  801858:	e8 05 fd ff ff       	call   801562 <syscall>
  80185d:	83 c4 18             	add    $0x18,%esp
}
  801860:	c9                   	leave  
  801861:	c3                   	ret    

00801862 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801862:	55                   	push   %ebp
  801863:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801865:	6a 00                	push   $0x0
  801867:	6a 00                	push   $0x0
  801869:	6a 00                	push   $0x0
  80186b:	6a 00                	push   $0x0
  80186d:	6a 00                	push   $0x0
  80186f:	6a 07                	push   $0x7
  801871:	e8 ec fc ff ff       	call   801562 <syscall>
  801876:	83 c4 18             	add    $0x18,%esp
}
  801879:	c9                   	leave  
  80187a:	c3                   	ret    

0080187b <sys_exit_env>:


void sys_exit_env(void)
{
  80187b:	55                   	push   %ebp
  80187c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80187e:	6a 00                	push   $0x0
  801880:	6a 00                	push   $0x0
  801882:	6a 00                	push   $0x0
  801884:	6a 00                	push   $0x0
  801886:	6a 00                	push   $0x0
  801888:	6a 1c                	push   $0x1c
  80188a:	e8 d3 fc ff ff       	call   801562 <syscall>
  80188f:	83 c4 18             	add    $0x18,%esp
}
  801892:	90                   	nop
  801893:	c9                   	leave  
  801894:	c3                   	ret    

00801895 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801895:	55                   	push   %ebp
  801896:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801898:	6a 00                	push   $0x0
  80189a:	6a 00                	push   $0x0
  80189c:	ff 75 10             	pushl  0x10(%ebp)
  80189f:	ff 75 0c             	pushl  0xc(%ebp)
  8018a2:	ff 75 08             	pushl  0x8(%ebp)
  8018a5:	6a 13                	push   $0x13
  8018a7:	e8 b6 fc ff ff       	call   801562 <syscall>
  8018ac:	83 c4 18             	add    $0x18,%esp
	return ;
  8018af:	90                   	nop
}
  8018b0:	c9                   	leave  
  8018b1:	c3                   	ret    

008018b2 <sys_rcr2>:
uint32 sys_rcr2()
{
  8018b2:	55                   	push   %ebp
  8018b3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8018b5:	6a 00                	push   $0x0
  8018b7:	6a 00                	push   $0x0
  8018b9:	6a 00                	push   $0x0
  8018bb:	6a 00                	push   $0x0
  8018bd:	6a 00                	push   $0x0
  8018bf:	6a 1e                	push   $0x1e
  8018c1:	e8 9c fc ff ff       	call   801562 <syscall>
  8018c6:	83 c4 18             	add    $0x18,%esp
}
  8018c9:	c9                   	leave  
  8018ca:	c3                   	ret    

008018cb <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8018cb:	55                   	push   %ebp
  8018cc:	89 e5                	mov    %esp,%ebp
  8018ce:	83 ec 04             	sub    $0x4,%esp
  8018d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8018d4:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8018d7:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8018db:	6a 00                	push   $0x0
  8018dd:	6a 00                	push   $0x0
  8018df:	6a 00                	push   $0x0
  8018e1:	6a 00                	push   $0x0
  8018e3:	50                   	push   %eax
  8018e4:	6a 1f                	push   $0x1f
  8018e6:	e8 77 fc ff ff       	call   801562 <syscall>
  8018eb:	83 c4 18             	add    $0x18,%esp
	return ;
  8018ee:	90                   	nop
}
  8018ef:	c9                   	leave  
  8018f0:	c3                   	ret    

008018f1 <rsttst>:
void rsttst()
{
  8018f1:	55                   	push   %ebp
  8018f2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8018f4:	6a 00                	push   $0x0
  8018f6:	6a 00                	push   $0x0
  8018f8:	6a 00                	push   $0x0
  8018fa:	6a 00                	push   $0x0
  8018fc:	6a 00                	push   $0x0
  8018fe:	6a 21                	push   $0x21
  801900:	e8 5d fc ff ff       	call   801562 <syscall>
  801905:	83 c4 18             	add    $0x18,%esp
	return ;
  801908:	90                   	nop
}
  801909:	c9                   	leave  
  80190a:	c3                   	ret    

0080190b <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80190b:	55                   	push   %ebp
  80190c:	89 e5                	mov    %esp,%ebp
  80190e:	83 ec 04             	sub    $0x4,%esp
  801911:	8b 45 14             	mov    0x14(%ebp),%eax
  801914:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801917:	8b 55 18             	mov    0x18(%ebp),%edx
  80191a:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80191e:	52                   	push   %edx
  80191f:	50                   	push   %eax
  801920:	ff 75 10             	pushl  0x10(%ebp)
  801923:	ff 75 0c             	pushl  0xc(%ebp)
  801926:	ff 75 08             	pushl  0x8(%ebp)
  801929:	6a 20                	push   $0x20
  80192b:	e8 32 fc ff ff       	call   801562 <syscall>
  801930:	83 c4 18             	add    $0x18,%esp
	return ;
  801933:	90                   	nop
}
  801934:	c9                   	leave  
  801935:	c3                   	ret    

00801936 <chktst>:
void chktst(uint32 n)
{
  801936:	55                   	push   %ebp
  801937:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801939:	6a 00                	push   $0x0
  80193b:	6a 00                	push   $0x0
  80193d:	6a 00                	push   $0x0
  80193f:	6a 00                	push   $0x0
  801941:	ff 75 08             	pushl  0x8(%ebp)
  801944:	6a 22                	push   $0x22
  801946:	e8 17 fc ff ff       	call   801562 <syscall>
  80194b:	83 c4 18             	add    $0x18,%esp
	return ;
  80194e:	90                   	nop
}
  80194f:	c9                   	leave  
  801950:	c3                   	ret    

00801951 <inctst>:

void inctst()
{
  801951:	55                   	push   %ebp
  801952:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801954:	6a 00                	push   $0x0
  801956:	6a 00                	push   $0x0
  801958:	6a 00                	push   $0x0
  80195a:	6a 00                	push   $0x0
  80195c:	6a 00                	push   $0x0
  80195e:	6a 23                	push   $0x23
  801960:	e8 fd fb ff ff       	call   801562 <syscall>
  801965:	83 c4 18             	add    $0x18,%esp
	return ;
  801968:	90                   	nop
}
  801969:	c9                   	leave  
  80196a:	c3                   	ret    

0080196b <gettst>:
uint32 gettst()
{
  80196b:	55                   	push   %ebp
  80196c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80196e:	6a 00                	push   $0x0
  801970:	6a 00                	push   $0x0
  801972:	6a 00                	push   $0x0
  801974:	6a 00                	push   $0x0
  801976:	6a 00                	push   $0x0
  801978:	6a 24                	push   $0x24
  80197a:	e8 e3 fb ff ff       	call   801562 <syscall>
  80197f:	83 c4 18             	add    $0x18,%esp
}
  801982:	c9                   	leave  
  801983:	c3                   	ret    

00801984 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801984:	55                   	push   %ebp
  801985:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801987:	6a 00                	push   $0x0
  801989:	6a 00                	push   $0x0
  80198b:	6a 00                	push   $0x0
  80198d:	6a 00                	push   $0x0
  80198f:	6a 00                	push   $0x0
  801991:	6a 25                	push   $0x25
  801993:	e8 ca fb ff ff       	call   801562 <syscall>
  801998:	83 c4 18             	add    $0x18,%esp
  80199b:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  8019a0:	a1 48 30 80 00       	mov    0x803048,%eax
}
  8019a5:	c9                   	leave  
  8019a6:	c3                   	ret    

008019a7 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8019a7:	55                   	push   %ebp
  8019a8:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8019aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8019ad:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8019b2:	6a 00                	push   $0x0
  8019b4:	6a 00                	push   $0x0
  8019b6:	6a 00                	push   $0x0
  8019b8:	6a 00                	push   $0x0
  8019ba:	ff 75 08             	pushl  0x8(%ebp)
  8019bd:	6a 26                	push   $0x26
  8019bf:	e8 9e fb ff ff       	call   801562 <syscall>
  8019c4:	83 c4 18             	add    $0x18,%esp
	return ;
  8019c7:	90                   	nop
}
  8019c8:	c9                   	leave  
  8019c9:	c3                   	ret    

008019ca <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8019ca:	55                   	push   %ebp
  8019cb:	89 e5                	mov    %esp,%ebp
  8019cd:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8019ce:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8019d1:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8019d4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8019da:	6a 00                	push   $0x0
  8019dc:	53                   	push   %ebx
  8019dd:	51                   	push   %ecx
  8019de:	52                   	push   %edx
  8019df:	50                   	push   %eax
  8019e0:	6a 27                	push   $0x27
  8019e2:	e8 7b fb ff ff       	call   801562 <syscall>
  8019e7:	83 c4 18             	add    $0x18,%esp
}
  8019ea:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8019ed:	c9                   	leave  
  8019ee:	c3                   	ret    

008019ef <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8019ef:	55                   	push   %ebp
  8019f0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8019f2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8019f8:	6a 00                	push   $0x0
  8019fa:	6a 00                	push   $0x0
  8019fc:	6a 00                	push   $0x0
  8019fe:	52                   	push   %edx
  8019ff:	50                   	push   %eax
  801a00:	6a 28                	push   $0x28
  801a02:	e8 5b fb ff ff       	call   801562 <syscall>
  801a07:	83 c4 18             	add    $0x18,%esp
}
  801a0a:	c9                   	leave  
  801a0b:	c3                   	ret    

00801a0c <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801a0c:	55                   	push   %ebp
  801a0d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801a0f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801a12:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a15:	8b 45 08             	mov    0x8(%ebp),%eax
  801a18:	6a 00                	push   $0x0
  801a1a:	51                   	push   %ecx
  801a1b:	ff 75 10             	pushl  0x10(%ebp)
  801a1e:	52                   	push   %edx
  801a1f:	50                   	push   %eax
  801a20:	6a 29                	push   $0x29
  801a22:	e8 3b fb ff ff       	call   801562 <syscall>
  801a27:	83 c4 18             	add    $0x18,%esp
}
  801a2a:	c9                   	leave  
  801a2b:	c3                   	ret    

00801a2c <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801a2c:	55                   	push   %ebp
  801a2d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801a2f:	6a 00                	push   $0x0
  801a31:	6a 00                	push   $0x0
  801a33:	ff 75 10             	pushl  0x10(%ebp)
  801a36:	ff 75 0c             	pushl  0xc(%ebp)
  801a39:	ff 75 08             	pushl  0x8(%ebp)
  801a3c:	6a 12                	push   $0x12
  801a3e:	e8 1f fb ff ff       	call   801562 <syscall>
  801a43:	83 c4 18             	add    $0x18,%esp
	return ;
  801a46:	90                   	nop
}
  801a47:	c9                   	leave  
  801a48:	c3                   	ret    

00801a49 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801a49:	55                   	push   %ebp
  801a4a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801a4c:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a4f:	8b 45 08             	mov    0x8(%ebp),%eax
  801a52:	6a 00                	push   $0x0
  801a54:	6a 00                	push   $0x0
  801a56:	6a 00                	push   $0x0
  801a58:	52                   	push   %edx
  801a59:	50                   	push   %eax
  801a5a:	6a 2a                	push   $0x2a
  801a5c:	e8 01 fb ff ff       	call   801562 <syscall>
  801a61:	83 c4 18             	add    $0x18,%esp
	return;
  801a64:	90                   	nop
}
  801a65:	c9                   	leave  
  801a66:	c3                   	ret    

00801a67 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801a67:	55                   	push   %ebp
  801a68:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801a6a:	6a 00                	push   $0x0
  801a6c:	6a 00                	push   $0x0
  801a6e:	6a 00                	push   $0x0
  801a70:	6a 00                	push   $0x0
  801a72:	6a 00                	push   $0x0
  801a74:	6a 2b                	push   $0x2b
  801a76:	e8 e7 fa ff ff       	call   801562 <syscall>
  801a7b:	83 c4 18             	add    $0x18,%esp
}
  801a7e:	c9                   	leave  
  801a7f:	c3                   	ret    

00801a80 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801a80:	55                   	push   %ebp
  801a81:	89 e5                	mov    %esp,%ebp
  801a83:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801a86:	83 ec 04             	sub    $0x4,%esp
  801a89:	68 e8 25 80 00       	push   $0x8025e8
  801a8e:	68 0a 01 00 00       	push   $0x10a
  801a93:	68 f8 25 80 00       	push   $0x8025f8
  801a98:	e8 12 e9 ff ff       	call   8003af <_panic>

00801a9d <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801a9d:	55                   	push   %ebp
  801a9e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801aa0:	6a 00                	push   $0x0
  801aa2:	6a 00                	push   $0x0
  801aa4:	6a 00                	push   $0x0
  801aa6:	ff 75 0c             	pushl  0xc(%ebp)
  801aa9:	ff 75 08             	pushl  0x8(%ebp)
  801aac:	6a 33                	push   $0x33
  801aae:	e8 af fa ff ff       	call   801562 <syscall>
  801ab3:	83 c4 18             	add    $0x18,%esp
	return;
  801ab6:	90                   	nop
}
  801ab7:	c9                   	leave  
  801ab8:	c3                   	ret    

00801ab9 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801ab9:	55                   	push   %ebp
  801aba:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801abc:	6a 00                	push   $0x0
  801abe:	6a 00                	push   $0x0
  801ac0:	6a 00                	push   $0x0
  801ac2:	ff 75 0c             	pushl  0xc(%ebp)
  801ac5:	ff 75 08             	pushl  0x8(%ebp)
  801ac8:	6a 34                	push   $0x34
  801aca:	e8 93 fa ff ff       	call   801562 <syscall>
  801acf:	83 c4 18             	add    $0x18,%esp
	return ;
  801ad2:	90                   	nop
}
  801ad3:	c9                   	leave  
  801ad4:	c3                   	ret    
  801ad5:	66 90                	xchg   %ax,%ax
  801ad7:	90                   	nop

00801ad8 <__udivdi3>:
  801ad8:	55                   	push   %ebp
  801ad9:	57                   	push   %edi
  801ada:	56                   	push   %esi
  801adb:	53                   	push   %ebx
  801adc:	83 ec 1c             	sub    $0x1c,%esp
  801adf:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801ae3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801ae7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801aeb:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801aef:	89 ca                	mov    %ecx,%edx
  801af1:	89 f8                	mov    %edi,%eax
  801af3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801af7:	85 f6                	test   %esi,%esi
  801af9:	75 2d                	jne    801b28 <__udivdi3+0x50>
  801afb:	39 cf                	cmp    %ecx,%edi
  801afd:	77 65                	ja     801b64 <__udivdi3+0x8c>
  801aff:	89 fd                	mov    %edi,%ebp
  801b01:	85 ff                	test   %edi,%edi
  801b03:	75 0b                	jne    801b10 <__udivdi3+0x38>
  801b05:	b8 01 00 00 00       	mov    $0x1,%eax
  801b0a:	31 d2                	xor    %edx,%edx
  801b0c:	f7 f7                	div    %edi
  801b0e:	89 c5                	mov    %eax,%ebp
  801b10:	31 d2                	xor    %edx,%edx
  801b12:	89 c8                	mov    %ecx,%eax
  801b14:	f7 f5                	div    %ebp
  801b16:	89 c1                	mov    %eax,%ecx
  801b18:	89 d8                	mov    %ebx,%eax
  801b1a:	f7 f5                	div    %ebp
  801b1c:	89 cf                	mov    %ecx,%edi
  801b1e:	89 fa                	mov    %edi,%edx
  801b20:	83 c4 1c             	add    $0x1c,%esp
  801b23:	5b                   	pop    %ebx
  801b24:	5e                   	pop    %esi
  801b25:	5f                   	pop    %edi
  801b26:	5d                   	pop    %ebp
  801b27:	c3                   	ret    
  801b28:	39 ce                	cmp    %ecx,%esi
  801b2a:	77 28                	ja     801b54 <__udivdi3+0x7c>
  801b2c:	0f bd fe             	bsr    %esi,%edi
  801b2f:	83 f7 1f             	xor    $0x1f,%edi
  801b32:	75 40                	jne    801b74 <__udivdi3+0x9c>
  801b34:	39 ce                	cmp    %ecx,%esi
  801b36:	72 0a                	jb     801b42 <__udivdi3+0x6a>
  801b38:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801b3c:	0f 87 9e 00 00 00    	ja     801be0 <__udivdi3+0x108>
  801b42:	b8 01 00 00 00       	mov    $0x1,%eax
  801b47:	89 fa                	mov    %edi,%edx
  801b49:	83 c4 1c             	add    $0x1c,%esp
  801b4c:	5b                   	pop    %ebx
  801b4d:	5e                   	pop    %esi
  801b4e:	5f                   	pop    %edi
  801b4f:	5d                   	pop    %ebp
  801b50:	c3                   	ret    
  801b51:	8d 76 00             	lea    0x0(%esi),%esi
  801b54:	31 ff                	xor    %edi,%edi
  801b56:	31 c0                	xor    %eax,%eax
  801b58:	89 fa                	mov    %edi,%edx
  801b5a:	83 c4 1c             	add    $0x1c,%esp
  801b5d:	5b                   	pop    %ebx
  801b5e:	5e                   	pop    %esi
  801b5f:	5f                   	pop    %edi
  801b60:	5d                   	pop    %ebp
  801b61:	c3                   	ret    
  801b62:	66 90                	xchg   %ax,%ax
  801b64:	89 d8                	mov    %ebx,%eax
  801b66:	f7 f7                	div    %edi
  801b68:	31 ff                	xor    %edi,%edi
  801b6a:	89 fa                	mov    %edi,%edx
  801b6c:	83 c4 1c             	add    $0x1c,%esp
  801b6f:	5b                   	pop    %ebx
  801b70:	5e                   	pop    %esi
  801b71:	5f                   	pop    %edi
  801b72:	5d                   	pop    %ebp
  801b73:	c3                   	ret    
  801b74:	bd 20 00 00 00       	mov    $0x20,%ebp
  801b79:	89 eb                	mov    %ebp,%ebx
  801b7b:	29 fb                	sub    %edi,%ebx
  801b7d:	89 f9                	mov    %edi,%ecx
  801b7f:	d3 e6                	shl    %cl,%esi
  801b81:	89 c5                	mov    %eax,%ebp
  801b83:	88 d9                	mov    %bl,%cl
  801b85:	d3 ed                	shr    %cl,%ebp
  801b87:	89 e9                	mov    %ebp,%ecx
  801b89:	09 f1                	or     %esi,%ecx
  801b8b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801b8f:	89 f9                	mov    %edi,%ecx
  801b91:	d3 e0                	shl    %cl,%eax
  801b93:	89 c5                	mov    %eax,%ebp
  801b95:	89 d6                	mov    %edx,%esi
  801b97:	88 d9                	mov    %bl,%cl
  801b99:	d3 ee                	shr    %cl,%esi
  801b9b:	89 f9                	mov    %edi,%ecx
  801b9d:	d3 e2                	shl    %cl,%edx
  801b9f:	8b 44 24 08          	mov    0x8(%esp),%eax
  801ba3:	88 d9                	mov    %bl,%cl
  801ba5:	d3 e8                	shr    %cl,%eax
  801ba7:	09 c2                	or     %eax,%edx
  801ba9:	89 d0                	mov    %edx,%eax
  801bab:	89 f2                	mov    %esi,%edx
  801bad:	f7 74 24 0c          	divl   0xc(%esp)
  801bb1:	89 d6                	mov    %edx,%esi
  801bb3:	89 c3                	mov    %eax,%ebx
  801bb5:	f7 e5                	mul    %ebp
  801bb7:	39 d6                	cmp    %edx,%esi
  801bb9:	72 19                	jb     801bd4 <__udivdi3+0xfc>
  801bbb:	74 0b                	je     801bc8 <__udivdi3+0xf0>
  801bbd:	89 d8                	mov    %ebx,%eax
  801bbf:	31 ff                	xor    %edi,%edi
  801bc1:	e9 58 ff ff ff       	jmp    801b1e <__udivdi3+0x46>
  801bc6:	66 90                	xchg   %ax,%ax
  801bc8:	8b 54 24 08          	mov    0x8(%esp),%edx
  801bcc:	89 f9                	mov    %edi,%ecx
  801bce:	d3 e2                	shl    %cl,%edx
  801bd0:	39 c2                	cmp    %eax,%edx
  801bd2:	73 e9                	jae    801bbd <__udivdi3+0xe5>
  801bd4:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801bd7:	31 ff                	xor    %edi,%edi
  801bd9:	e9 40 ff ff ff       	jmp    801b1e <__udivdi3+0x46>
  801bde:	66 90                	xchg   %ax,%ax
  801be0:	31 c0                	xor    %eax,%eax
  801be2:	e9 37 ff ff ff       	jmp    801b1e <__udivdi3+0x46>
  801be7:	90                   	nop

00801be8 <__umoddi3>:
  801be8:	55                   	push   %ebp
  801be9:	57                   	push   %edi
  801bea:	56                   	push   %esi
  801beb:	53                   	push   %ebx
  801bec:	83 ec 1c             	sub    $0x1c,%esp
  801bef:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801bf3:	8b 74 24 34          	mov    0x34(%esp),%esi
  801bf7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801bfb:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801bff:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801c03:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801c07:	89 f3                	mov    %esi,%ebx
  801c09:	89 fa                	mov    %edi,%edx
  801c0b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801c0f:	89 34 24             	mov    %esi,(%esp)
  801c12:	85 c0                	test   %eax,%eax
  801c14:	75 1a                	jne    801c30 <__umoddi3+0x48>
  801c16:	39 f7                	cmp    %esi,%edi
  801c18:	0f 86 a2 00 00 00    	jbe    801cc0 <__umoddi3+0xd8>
  801c1e:	89 c8                	mov    %ecx,%eax
  801c20:	89 f2                	mov    %esi,%edx
  801c22:	f7 f7                	div    %edi
  801c24:	89 d0                	mov    %edx,%eax
  801c26:	31 d2                	xor    %edx,%edx
  801c28:	83 c4 1c             	add    $0x1c,%esp
  801c2b:	5b                   	pop    %ebx
  801c2c:	5e                   	pop    %esi
  801c2d:	5f                   	pop    %edi
  801c2e:	5d                   	pop    %ebp
  801c2f:	c3                   	ret    
  801c30:	39 f0                	cmp    %esi,%eax
  801c32:	0f 87 ac 00 00 00    	ja     801ce4 <__umoddi3+0xfc>
  801c38:	0f bd e8             	bsr    %eax,%ebp
  801c3b:	83 f5 1f             	xor    $0x1f,%ebp
  801c3e:	0f 84 ac 00 00 00    	je     801cf0 <__umoddi3+0x108>
  801c44:	bf 20 00 00 00       	mov    $0x20,%edi
  801c49:	29 ef                	sub    %ebp,%edi
  801c4b:	89 fe                	mov    %edi,%esi
  801c4d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801c51:	89 e9                	mov    %ebp,%ecx
  801c53:	d3 e0                	shl    %cl,%eax
  801c55:	89 d7                	mov    %edx,%edi
  801c57:	89 f1                	mov    %esi,%ecx
  801c59:	d3 ef                	shr    %cl,%edi
  801c5b:	09 c7                	or     %eax,%edi
  801c5d:	89 e9                	mov    %ebp,%ecx
  801c5f:	d3 e2                	shl    %cl,%edx
  801c61:	89 14 24             	mov    %edx,(%esp)
  801c64:	89 d8                	mov    %ebx,%eax
  801c66:	d3 e0                	shl    %cl,%eax
  801c68:	89 c2                	mov    %eax,%edx
  801c6a:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c6e:	d3 e0                	shl    %cl,%eax
  801c70:	89 44 24 04          	mov    %eax,0x4(%esp)
  801c74:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c78:	89 f1                	mov    %esi,%ecx
  801c7a:	d3 e8                	shr    %cl,%eax
  801c7c:	09 d0                	or     %edx,%eax
  801c7e:	d3 eb                	shr    %cl,%ebx
  801c80:	89 da                	mov    %ebx,%edx
  801c82:	f7 f7                	div    %edi
  801c84:	89 d3                	mov    %edx,%ebx
  801c86:	f7 24 24             	mull   (%esp)
  801c89:	89 c6                	mov    %eax,%esi
  801c8b:	89 d1                	mov    %edx,%ecx
  801c8d:	39 d3                	cmp    %edx,%ebx
  801c8f:	0f 82 87 00 00 00    	jb     801d1c <__umoddi3+0x134>
  801c95:	0f 84 91 00 00 00    	je     801d2c <__umoddi3+0x144>
  801c9b:	8b 54 24 04          	mov    0x4(%esp),%edx
  801c9f:	29 f2                	sub    %esi,%edx
  801ca1:	19 cb                	sbb    %ecx,%ebx
  801ca3:	89 d8                	mov    %ebx,%eax
  801ca5:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801ca9:	d3 e0                	shl    %cl,%eax
  801cab:	89 e9                	mov    %ebp,%ecx
  801cad:	d3 ea                	shr    %cl,%edx
  801caf:	09 d0                	or     %edx,%eax
  801cb1:	89 e9                	mov    %ebp,%ecx
  801cb3:	d3 eb                	shr    %cl,%ebx
  801cb5:	89 da                	mov    %ebx,%edx
  801cb7:	83 c4 1c             	add    $0x1c,%esp
  801cba:	5b                   	pop    %ebx
  801cbb:	5e                   	pop    %esi
  801cbc:	5f                   	pop    %edi
  801cbd:	5d                   	pop    %ebp
  801cbe:	c3                   	ret    
  801cbf:	90                   	nop
  801cc0:	89 fd                	mov    %edi,%ebp
  801cc2:	85 ff                	test   %edi,%edi
  801cc4:	75 0b                	jne    801cd1 <__umoddi3+0xe9>
  801cc6:	b8 01 00 00 00       	mov    $0x1,%eax
  801ccb:	31 d2                	xor    %edx,%edx
  801ccd:	f7 f7                	div    %edi
  801ccf:	89 c5                	mov    %eax,%ebp
  801cd1:	89 f0                	mov    %esi,%eax
  801cd3:	31 d2                	xor    %edx,%edx
  801cd5:	f7 f5                	div    %ebp
  801cd7:	89 c8                	mov    %ecx,%eax
  801cd9:	f7 f5                	div    %ebp
  801cdb:	89 d0                	mov    %edx,%eax
  801cdd:	e9 44 ff ff ff       	jmp    801c26 <__umoddi3+0x3e>
  801ce2:	66 90                	xchg   %ax,%ax
  801ce4:	89 c8                	mov    %ecx,%eax
  801ce6:	89 f2                	mov    %esi,%edx
  801ce8:	83 c4 1c             	add    $0x1c,%esp
  801ceb:	5b                   	pop    %ebx
  801cec:	5e                   	pop    %esi
  801ced:	5f                   	pop    %edi
  801cee:	5d                   	pop    %ebp
  801cef:	c3                   	ret    
  801cf0:	3b 04 24             	cmp    (%esp),%eax
  801cf3:	72 06                	jb     801cfb <__umoddi3+0x113>
  801cf5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801cf9:	77 0f                	ja     801d0a <__umoddi3+0x122>
  801cfb:	89 f2                	mov    %esi,%edx
  801cfd:	29 f9                	sub    %edi,%ecx
  801cff:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801d03:	89 14 24             	mov    %edx,(%esp)
  801d06:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801d0a:	8b 44 24 04          	mov    0x4(%esp),%eax
  801d0e:	8b 14 24             	mov    (%esp),%edx
  801d11:	83 c4 1c             	add    $0x1c,%esp
  801d14:	5b                   	pop    %ebx
  801d15:	5e                   	pop    %esi
  801d16:	5f                   	pop    %edi
  801d17:	5d                   	pop    %ebp
  801d18:	c3                   	ret    
  801d19:	8d 76 00             	lea    0x0(%esi),%esi
  801d1c:	2b 04 24             	sub    (%esp),%eax
  801d1f:	19 fa                	sbb    %edi,%edx
  801d21:	89 d1                	mov    %edx,%ecx
  801d23:	89 c6                	mov    %eax,%esi
  801d25:	e9 71 ff ff ff       	jmp    801c9b <__umoddi3+0xb3>
  801d2a:	66 90                	xchg   %ax,%ax
  801d2c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801d30:	72 ea                	jb     801d1c <__umoddi3+0x134>
  801d32:	89 d9                	mov    %ebx,%ecx
  801d34:	e9 62 ff ff ff       	jmp    801c9b <__umoddi3+0xb3>
