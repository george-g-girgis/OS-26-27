
obj/user/tst_protection_slave1:     file format elf32-i386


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
  800031:	e8 34 01 00 00       	call   80016a <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#include <inc/lib.h>

void
_main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	81 ec 58 4e 00 00    	sub    $0x4e58,%esp

	/*=================================================*/
	//Initial test to ensure it works on "PLACEMENT" not "REPLACEMENT"
#if USE_KHEAP
	{
		if (LIST_SIZE(&(myEnv->page_WS_active_list)) >= myEnv->page_WS_max_size)
  800041:	a1 20 40 80 00       	mov    0x804020,%eax
  800046:	8b 90 90 00 00 00    	mov    0x90(%eax),%edx
  80004c:	a1 20 40 80 00       	mov    0x804020,%eax
  800051:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  800057:	39 c2                	cmp    %eax,%edx
  800059:	72 14                	jb     80006f <_main+0x37>
			panic("Please increase the WS size");
  80005b:	83 ec 04             	sub    $0x4,%esp
  80005e:	68 40 32 80 00       	push   $0x803240
  800063:	6a 0c                	push   $0xc
  800065:	68 5c 32 80 00       	push   $0x80325c
  80006a:	e8 77 03 00 00       	call   8003e6 <_panic>
	panic("make sure to enable the kernel heap: USE_KHEAP=1");
#endif
	/*=================================================*/

	{
		char initname[10] = "x";
  80006f:	c7 45 e6 78 00 00 00 	movl   $0x78,-0x1a(%ebp)
  800076:	c7 45 ea 00 00 00 00 	movl   $0x0,-0x16(%ebp)
  80007d:	66 c7 45 ee 00 00    	movw   $0x0,-0x12(%ebp)
		char name[10] ;
#define NUM_OF_OBJS 5000
		uint32* vars[NUM_OF_OBJS];
		for (int s = 0; s < NUM_OF_OBJS; ++s)
  800083:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80008a:	e9 88 00 00 00       	jmp    800117 <_main+0xdf>
		{
			char index[10];
			ltostr(s, index);
  80008f:	83 ec 08             	sub    $0x8,%esp
  800092:	8d 45 d2             	lea    -0x2e(%ebp),%eax
  800095:	50                   	push   %eax
  800096:	ff 75 f4             	pushl  -0xc(%ebp)
  800099:	e8 44 12 00 00       	call   8012e2 <ltostr>
  80009e:	83 c4 10             	add    $0x10,%esp
			strcconcat(initname, index, name);
  8000a1:	83 ec 04             	sub    $0x4,%esp
  8000a4:	8d 45 dc             	lea    -0x24(%ebp),%eax
  8000a7:	50                   	push   %eax
  8000a8:	8d 45 d2             	lea    -0x2e(%ebp),%eax
  8000ab:	50                   	push   %eax
  8000ac:	8d 45 e6             	lea    -0x1a(%ebp),%eax
  8000af:	50                   	push   %eax
  8000b0:	e8 06 13 00 00       	call   8013bb <strcconcat>
  8000b5:	83 c4 10             	add    $0x10,%esp
			vars[s] = smalloc(name, PAGE_SIZE, 1);
  8000b8:	83 ec 04             	sub    $0x4,%esp
  8000bb:	6a 01                	push   $0x1
  8000bd:	68 00 10 00 00       	push   $0x1000
  8000c2:	8d 45 dc             	lea    -0x24(%ebp),%eax
  8000c5:	50                   	push   %eax
  8000c6:	e8 40 19 00 00       	call   801a0b <smalloc>
  8000cb:	83 c4 10             	add    $0x10,%esp
  8000ce:	89 c2                	mov    %eax,%edx
  8000d0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8000d3:	89 94 85 b0 b1 ff ff 	mov    %edx,-0x4e50(%ebp,%eax,4)
			*vars[s] = s;
  8000da:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8000dd:	8b 84 85 b0 b1 ff ff 	mov    -0x4e50(%ebp,%eax,4),%eax
  8000e4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8000e7:	89 10                	mov    %edx,(%eax)
			if (s % 1000 == 0)
  8000e9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8000ec:	b9 e8 03 00 00       	mov    $0x3e8,%ecx
  8000f1:	99                   	cltd   
  8000f2:	f7 f9                	idiv   %ecx
  8000f4:	89 d0                	mov    %edx,%eax
  8000f6:	85 c0                	test   %eax,%eax
  8000f8:	75 1a                	jne    800114 <_main+0xdc>
				cprintf_colored(TEXT_light_cyan, "%d creates %d shared objects\n", myEnv->env_id, s);
  8000fa:	a1 20 40 80 00       	mov    0x804020,%eax
  8000ff:	8b 00                	mov    (%eax),%eax
  800101:	ff 75 f4             	pushl  -0xc(%ebp)
  800104:	50                   	push   %eax
  800105:	68 79 32 80 00       	push   $0x803279
  80010a:	6a 0b                	push   $0xb
  80010c:	e8 d0 05 00 00       	call   8006e1 <cprintf_colored>
  800111:	83 c4 10             	add    $0x10,%esp
	{
		char initname[10] = "x";
		char name[10] ;
#define NUM_OF_OBJS 5000
		uint32* vars[NUM_OF_OBJS];
		for (int s = 0; s < NUM_OF_OBJS; ++s)
  800114:	ff 45 f4             	incl   -0xc(%ebp)
  800117:	81 7d f4 87 13 00 00 	cmpl   $0x1387,-0xc(%ebp)
  80011e:	0f 8e 6b ff ff ff    	jle    80008f <_main+0x57>
			vars[s] = smalloc(name, PAGE_SIZE, 1);
			*vars[s] = s;
			if (s % 1000 == 0)
				cprintf_colored(TEXT_light_cyan, "%d creates %d shared objects\n", myEnv->env_id, s);
		}
		for (int s = 0; s < NUM_OF_OBJS; ++s)
  800124:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80012b:	eb 2c                	jmp    800159 <_main+0x121>
		{
			assert(*vars[s] == s);
  80012d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800130:	8b 84 85 b0 b1 ff ff 	mov    -0x4e50(%ebp,%eax,4),%eax
  800137:	8b 10                	mov    (%eax),%edx
  800139:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80013c:	39 c2                	cmp    %eax,%edx
  80013e:	74 16                	je     800156 <_main+0x11e>
  800140:	68 97 32 80 00       	push   $0x803297
  800145:	68 a5 32 80 00       	push   $0x8032a5
  80014a:	6a 24                	push   $0x24
  80014c:	68 5c 32 80 00       	push   $0x80325c
  800151:	e8 90 02 00 00       	call   8003e6 <_panic>
			vars[s] = smalloc(name, PAGE_SIZE, 1);
			*vars[s] = s;
			if (s % 1000 == 0)
				cprintf_colored(TEXT_light_cyan, "%d creates %d shared objects\n", myEnv->env_id, s);
		}
		for (int s = 0; s < NUM_OF_OBJS; ++s)
  800156:	ff 45 f0             	incl   -0x10(%ebp)
  800159:	81 7d f0 87 13 00 00 	cmpl   $0x1387,-0x10(%ebp)
  800160:	7e cb                	jle    80012d <_main+0xf5>
		{
			assert(*vars[s] == s);
		}
	}

	inctst();
  800162:	e8 7e 24 00 00       	call   8025e5 <inctst>
}
  800167:	90                   	nop
  800168:	c9                   	leave  
  800169:	c3                   	ret    

0080016a <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80016a:	55                   	push   %ebp
  80016b:	89 e5                	mov    %esp,%ebp
  80016d:	57                   	push   %edi
  80016e:	56                   	push   %esi
  80016f:	53                   	push   %ebx
  800170:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800176:	e8 62 23 00 00       	call   8024dd <sys_getenvindex>
  80017b:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80017e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800181:	89 d0                	mov    %edx,%eax
  800183:	c1 e0 03             	shl    $0x3,%eax
  800186:	01 d0                	add    %edx,%eax
  800188:	c1 e0 05             	shl    $0x5,%eax
  80018b:	01 d0                	add    %edx,%eax
  80018d:	c1 e0 04             	shl    $0x4,%eax
  800190:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800195:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80019a:	a1 20 40 80 00       	mov    0x804020,%eax
  80019f:	8a 40 10             	mov    0x10(%eax),%al
  8001a2:	84 c0                	test   %al,%al
  8001a4:	74 0d                	je     8001b3 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8001a6:	a1 20 40 80 00       	mov    0x804020,%eax
  8001ab:	83 c0 10             	add    $0x10,%eax
  8001ae:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8001b3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8001b7:	7e 0a                	jle    8001c3 <libmain+0x59>
		binaryname = argv[0];
  8001b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8001bc:	8b 00                	mov    (%eax),%eax
  8001be:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  8001c3:	83 ec 08             	sub    $0x8,%esp
  8001c6:	ff 75 0c             	pushl  0xc(%ebp)
  8001c9:	ff 75 08             	pushl  0x8(%ebp)
  8001cc:	e8 67 fe ff ff       	call   800038 <_main>
  8001d1:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8001d4:	a1 00 40 80 00       	mov    0x804000,%eax
  8001d9:	85 c0                	test   %eax,%eax
  8001db:	0f 84 d3 01 00 00    	je     8003b4 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8001e1:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001e7:	bb 37 34 80 00       	mov    $0x803437,%ebx
  8001ec:	ba 0e 00 00 00       	mov    $0xe,%edx
  8001f1:	89 c7                	mov    %eax,%edi
  8001f3:	89 de                	mov    %ebx,%esi
  8001f5:	89 d1                	mov    %edx,%ecx
  8001f7:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001f9:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8001ff:	b9 56 00 00 00       	mov    $0x56,%ecx
  800204:	b0 00                	mov    $0x0,%al
  800206:	89 d7                	mov    %edx,%edi
  800208:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80020a:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800211:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800214:	83 ec 08             	sub    $0x8,%esp
  800217:	50                   	push   %eax
  800218:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80021e:	50                   	push   %eax
  80021f:	e8 b9 24 00 00       	call   8026dd <sys_utilities>
  800224:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800227:	e8 39 20 00 00       	call   802265 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80022c:	83 ec 0c             	sub    $0xc,%esp
  80022f:	68 d4 32 80 00       	push   $0x8032d4
  800234:	e8 7b 04 00 00       	call   8006b4 <cprintf>
  800239:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80023c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80023f:	85 c0                	test   %eax,%eax
  800241:	74 58                	je     80029b <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800243:	e8 b3 24 00 00       	call   8026fb <sys_get_optimal_num_faults>
  800248:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80024b:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800251:	bb 9b 34 80 00       	mov    $0x80349b,%ebx
  800256:	ba 11 00 00 00       	mov    $0x11,%edx
  80025b:	89 c7                	mov    %eax,%edi
  80025d:	89 de                	mov    %ebx,%esi
  80025f:	89 d1                	mov    %edx,%ecx
  800261:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800263:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800266:	b9 53 00 00 00       	mov    $0x53,%ecx
  80026b:	b0 00                	mov    $0x0,%al
  80026d:	89 d7                	mov    %edx,%edi
  80026f:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800271:	83 ec 08             	sub    $0x8,%esp
  800274:	ff 75 dc             	pushl  -0x24(%ebp)
  800277:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80027d:	50                   	push   %eax
  80027e:	e8 5a 24 00 00       	call   8026dd <sys_utilities>
  800283:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800286:	83 ec 08             	sub    $0x8,%esp
  800289:	ff 75 dc             	pushl  -0x24(%ebp)
  80028c:	68 fc 32 80 00       	push   $0x8032fc
  800291:	e8 1e 04 00 00       	call   8006b4 <cprintf>
  800296:	83 c4 10             	add    $0x10,%esp
  800299:	eb 59                	jmp    8002f4 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80029b:	a1 20 40 80 00       	mov    0x804020,%eax
  8002a0:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8002a6:	a1 20 40 80 00       	mov    0x804020,%eax
  8002ab:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8002b1:	83 ec 04             	sub    $0x4,%esp
  8002b4:	52                   	push   %edx
  8002b5:	50                   	push   %eax
  8002b6:	68 20 33 80 00       	push   $0x803320
  8002bb:	e8 f4 03 00 00       	call   8006b4 <cprintf>
  8002c0:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8002c3:	a1 20 40 80 00       	mov    0x804020,%eax
  8002c8:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8002ce:	a1 20 40 80 00       	mov    0x804020,%eax
  8002d3:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8002d9:	a1 20 40 80 00       	mov    0x804020,%eax
  8002de:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8002e4:	51                   	push   %ecx
  8002e5:	52                   	push   %edx
  8002e6:	50                   	push   %eax
  8002e7:	68 4c 33 80 00       	push   $0x80334c
  8002ec:	e8 c3 03 00 00       	call   8006b4 <cprintf>
  8002f1:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8002f4:	a1 20 40 80 00       	mov    0x804020,%eax
  8002f9:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8002ff:	83 ec 08             	sub    $0x8,%esp
  800302:	50                   	push   %eax
  800303:	68 a9 33 80 00       	push   $0x8033a9
  800308:	e8 a7 03 00 00       	call   8006b4 <cprintf>
  80030d:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800310:	83 ec 0c             	sub    $0xc,%esp
  800313:	68 c2 33 80 00       	push   $0x8033c2
  800318:	e8 97 03 00 00       	call   8006b4 <cprintf>
  80031d:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800320:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800327:	eb 28                	jmp    800351 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800329:	a1 20 40 80 00       	mov    0x804020,%eax
  80032e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800331:	81 c2 74 04 00 00    	add    $0x474,%edx
  800337:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80033a:	83 ec 04             	sub    $0x4,%esp
  80033d:	50                   	push   %eax
  80033e:	ff 75 e4             	pushl  -0x1c(%ebp)
  800341:	68 de 33 80 00       	push   $0x8033de
  800346:	e8 69 03 00 00       	call   8006b4 <cprintf>
  80034b:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80034e:	ff 45 e4             	incl   -0x1c(%ebp)
  800351:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800355:	7e d2                	jle    800329 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800357:	83 ec 0c             	sub    $0xc,%esp
  80035a:	68 ed 33 80 00       	push   $0x8033ed
  80035f:	e8 50 03 00 00       	call   8006b4 <cprintf>
  800364:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800367:	a1 20 40 80 00       	mov    0x804020,%eax
  80036c:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800372:	83 ec 08             	sub    $0x8,%esp
  800375:	50                   	push   %eax
  800376:	68 f4 33 80 00       	push   $0x8033f4
  80037b:	e8 34 03 00 00       	call   8006b4 <cprintf>
  800380:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800383:	a1 20 40 80 00       	mov    0x804020,%eax
  800388:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  80038e:	83 ec 08             	sub    $0x8,%esp
  800391:	50                   	push   %eax
  800392:	68 14 34 80 00       	push   $0x803414
  800397:	e8 18 03 00 00       	call   8006b4 <cprintf>
  80039c:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80039f:	83 ec 0c             	sub    $0xc,%esp
  8003a2:	68 d4 32 80 00       	push   $0x8032d4
  8003a7:	e8 08 03 00 00       	call   8006b4 <cprintf>
  8003ac:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003af:	e8 cb 1e 00 00       	call   80227f <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8003b4:	e8 1f 00 00 00       	call   8003d8 <exit>
}
  8003b9:	90                   	nop
  8003ba:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8003bd:	5b                   	pop    %ebx
  8003be:	5e                   	pop    %esi
  8003bf:	5f                   	pop    %edi
  8003c0:	5d                   	pop    %ebp
  8003c1:	c3                   	ret    

008003c2 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8003c2:	55                   	push   %ebp
  8003c3:	89 e5                	mov    %esp,%ebp
  8003c5:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8003c8:	83 ec 0c             	sub    $0xc,%esp
  8003cb:	6a 00                	push   $0x0
  8003cd:	e8 d7 20 00 00       	call   8024a9 <sys_destroy_env>
  8003d2:	83 c4 10             	add    $0x10,%esp
}
  8003d5:	90                   	nop
  8003d6:	c9                   	leave  
  8003d7:	c3                   	ret    

008003d8 <exit>:

void
exit(void)
{
  8003d8:	55                   	push   %ebp
  8003d9:	89 e5                	mov    %esp,%ebp
  8003db:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8003de:	e8 2c 21 00 00       	call   80250f <sys_exit_env>
}
  8003e3:	90                   	nop
  8003e4:	c9                   	leave  
  8003e5:	c3                   	ret    

008003e6 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8003e6:	55                   	push   %ebp
  8003e7:	89 e5                	mov    %esp,%ebp
  8003e9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8003ec:	8d 45 10             	lea    0x10(%ebp),%eax
  8003ef:	83 c0 04             	add    $0x4,%eax
  8003f2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8003f5:	a1 28 41 90 00       	mov    0x904128,%eax
  8003fa:	85 c0                	test   %eax,%eax
  8003fc:	74 16                	je     800414 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8003fe:	a1 28 41 90 00       	mov    0x904128,%eax
  800403:	83 ec 08             	sub    $0x8,%esp
  800406:	50                   	push   %eax
  800407:	68 00 35 80 00       	push   $0x803500
  80040c:	e8 a3 02 00 00       	call   8006b4 <cprintf>
  800411:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800414:	a1 04 40 80 00       	mov    0x804004,%eax
  800419:	83 ec 0c             	sub    $0xc,%esp
  80041c:	ff 75 0c             	pushl  0xc(%ebp)
  80041f:	ff 75 08             	pushl  0x8(%ebp)
  800422:	50                   	push   %eax
  800423:	68 08 35 80 00       	push   $0x803508
  800428:	6a 74                	push   $0x74
  80042a:	e8 b2 02 00 00       	call   8006e1 <cprintf_colored>
  80042f:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800432:	8b 45 10             	mov    0x10(%ebp),%eax
  800435:	83 ec 08             	sub    $0x8,%esp
  800438:	ff 75 f4             	pushl  -0xc(%ebp)
  80043b:	50                   	push   %eax
  80043c:	e8 04 02 00 00       	call   800645 <vcprintf>
  800441:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800444:	83 ec 08             	sub    $0x8,%esp
  800447:	6a 00                	push   $0x0
  800449:	68 30 35 80 00       	push   $0x803530
  80044e:	e8 f2 01 00 00       	call   800645 <vcprintf>
  800453:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800456:	e8 7d ff ff ff       	call   8003d8 <exit>

	// should not return here
	while (1) ;
  80045b:	eb fe                	jmp    80045b <_panic+0x75>

0080045d <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80045d:	55                   	push   %ebp
  80045e:	89 e5                	mov    %esp,%ebp
  800460:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800463:	a1 20 40 80 00       	mov    0x804020,%eax
  800468:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80046e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800471:	39 c2                	cmp    %eax,%edx
  800473:	74 14                	je     800489 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800475:	83 ec 04             	sub    $0x4,%esp
  800478:	68 34 35 80 00       	push   $0x803534
  80047d:	6a 26                	push   $0x26
  80047f:	68 80 35 80 00       	push   $0x803580
  800484:	e8 5d ff ff ff       	call   8003e6 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800489:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800490:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800497:	e9 c5 00 00 00       	jmp    800561 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80049c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80049f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8004a9:	01 d0                	add    %edx,%eax
  8004ab:	8b 00                	mov    (%eax),%eax
  8004ad:	85 c0                	test   %eax,%eax
  8004af:	75 08                	jne    8004b9 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8004b1:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8004b4:	e9 a5 00 00 00       	jmp    80055e <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8004b9:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004c0:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8004c7:	eb 69                	jmp    800532 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8004c9:	a1 20 40 80 00       	mov    0x804020,%eax
  8004ce:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8004d4:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004d7:	89 d0                	mov    %edx,%eax
  8004d9:	01 c0                	add    %eax,%eax
  8004db:	01 d0                	add    %edx,%eax
  8004dd:	c1 e0 03             	shl    $0x3,%eax
  8004e0:	01 c8                	add    %ecx,%eax
  8004e2:	8a 40 04             	mov    0x4(%eax),%al
  8004e5:	84 c0                	test   %al,%al
  8004e7:	75 46                	jne    80052f <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8004e9:	a1 20 40 80 00       	mov    0x804020,%eax
  8004ee:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8004f4:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004f7:	89 d0                	mov    %edx,%eax
  8004f9:	01 c0                	add    %eax,%eax
  8004fb:	01 d0                	add    %edx,%eax
  8004fd:	c1 e0 03             	shl    $0x3,%eax
  800500:	01 c8                	add    %ecx,%eax
  800502:	8b 00                	mov    (%eax),%eax
  800504:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800507:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80050a:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80050f:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800511:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800514:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80051b:	8b 45 08             	mov    0x8(%ebp),%eax
  80051e:	01 c8                	add    %ecx,%eax
  800520:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800522:	39 c2                	cmp    %eax,%edx
  800524:	75 09                	jne    80052f <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800526:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80052d:	eb 15                	jmp    800544 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80052f:	ff 45 e8             	incl   -0x18(%ebp)
  800532:	a1 20 40 80 00       	mov    0x804020,%eax
  800537:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80053d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800540:	39 c2                	cmp    %eax,%edx
  800542:	77 85                	ja     8004c9 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800544:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800548:	75 14                	jne    80055e <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80054a:	83 ec 04             	sub    $0x4,%esp
  80054d:	68 8c 35 80 00       	push   $0x80358c
  800552:	6a 3a                	push   $0x3a
  800554:	68 80 35 80 00       	push   $0x803580
  800559:	e8 88 fe ff ff       	call   8003e6 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80055e:	ff 45 f0             	incl   -0x10(%ebp)
  800561:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800564:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800567:	0f 8c 2f ff ff ff    	jl     80049c <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80056d:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800574:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80057b:	eb 26                	jmp    8005a3 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80057d:	a1 20 40 80 00       	mov    0x804020,%eax
  800582:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800588:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80058b:	89 d0                	mov    %edx,%eax
  80058d:	01 c0                	add    %eax,%eax
  80058f:	01 d0                	add    %edx,%eax
  800591:	c1 e0 03             	shl    $0x3,%eax
  800594:	01 c8                	add    %ecx,%eax
  800596:	8a 40 04             	mov    0x4(%eax),%al
  800599:	3c 01                	cmp    $0x1,%al
  80059b:	75 03                	jne    8005a0 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80059d:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005a0:	ff 45 e0             	incl   -0x20(%ebp)
  8005a3:	a1 20 40 80 00       	mov    0x804020,%eax
  8005a8:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8005ae:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005b1:	39 c2                	cmp    %eax,%edx
  8005b3:	77 c8                	ja     80057d <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8005b5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005b8:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8005bb:	74 14                	je     8005d1 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8005bd:	83 ec 04             	sub    $0x4,%esp
  8005c0:	68 e0 35 80 00       	push   $0x8035e0
  8005c5:	6a 44                	push   $0x44
  8005c7:	68 80 35 80 00       	push   $0x803580
  8005cc:	e8 15 fe ff ff       	call   8003e6 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8005d1:	90                   	nop
  8005d2:	c9                   	leave  
  8005d3:	c3                   	ret    

008005d4 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8005d4:	55                   	push   %ebp
  8005d5:	89 e5                	mov    %esp,%ebp
  8005d7:	53                   	push   %ebx
  8005d8:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8005db:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005de:	8b 00                	mov    (%eax),%eax
  8005e0:	8d 48 01             	lea    0x1(%eax),%ecx
  8005e3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005e6:	89 0a                	mov    %ecx,(%edx)
  8005e8:	8b 55 08             	mov    0x8(%ebp),%edx
  8005eb:	88 d1                	mov    %dl,%cl
  8005ed:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005f0:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8005f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005f7:	8b 00                	mov    (%eax),%eax
  8005f9:	3d ff 00 00 00       	cmp    $0xff,%eax
  8005fe:	75 30                	jne    800630 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800600:	8b 15 2c 41 90 00    	mov    0x90412c,%edx
  800606:	a0 40 40 90 00       	mov    0x904040,%al
  80060b:	0f b6 c0             	movzbl %al,%eax
  80060e:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800611:	8b 09                	mov    (%ecx),%ecx
  800613:	89 cb                	mov    %ecx,%ebx
  800615:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800618:	83 c1 08             	add    $0x8,%ecx
  80061b:	52                   	push   %edx
  80061c:	50                   	push   %eax
  80061d:	53                   	push   %ebx
  80061e:	51                   	push   %ecx
  80061f:	e8 fd 1b 00 00       	call   802221 <sys_cputs>
  800624:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800627:	8b 45 0c             	mov    0xc(%ebp),%eax
  80062a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800630:	8b 45 0c             	mov    0xc(%ebp),%eax
  800633:	8b 40 04             	mov    0x4(%eax),%eax
  800636:	8d 50 01             	lea    0x1(%eax),%edx
  800639:	8b 45 0c             	mov    0xc(%ebp),%eax
  80063c:	89 50 04             	mov    %edx,0x4(%eax)
}
  80063f:	90                   	nop
  800640:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800643:	c9                   	leave  
  800644:	c3                   	ret    

00800645 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800645:	55                   	push   %ebp
  800646:	89 e5                	mov    %esp,%ebp
  800648:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80064e:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800655:	00 00 00 
	b.cnt = 0;
  800658:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80065f:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800662:	ff 75 0c             	pushl  0xc(%ebp)
  800665:	ff 75 08             	pushl  0x8(%ebp)
  800668:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80066e:	50                   	push   %eax
  80066f:	68 d4 05 80 00       	push   $0x8005d4
  800674:	e8 5a 02 00 00       	call   8008d3 <vprintfmt>
  800679:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80067c:	8b 15 2c 41 90 00    	mov    0x90412c,%edx
  800682:	a0 40 40 90 00       	mov    0x904040,%al
  800687:	0f b6 c0             	movzbl %al,%eax
  80068a:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800690:	52                   	push   %edx
  800691:	50                   	push   %eax
  800692:	51                   	push   %ecx
  800693:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800699:	83 c0 08             	add    $0x8,%eax
  80069c:	50                   	push   %eax
  80069d:	e8 7f 1b 00 00       	call   802221 <sys_cputs>
  8006a2:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8006a5:	c6 05 40 40 90 00 00 	movb   $0x0,0x904040
	return b.cnt;
  8006ac:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8006b2:	c9                   	leave  
  8006b3:	c3                   	ret    

008006b4 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8006b4:	55                   	push   %ebp
  8006b5:	89 e5                	mov    %esp,%ebp
  8006b7:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006ba:	c6 05 40 40 90 00 01 	movb   $0x1,0x904040
	va_start(ap, fmt);
  8006c1:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006c4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8006c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ca:	83 ec 08             	sub    $0x8,%esp
  8006cd:	ff 75 f4             	pushl  -0xc(%ebp)
  8006d0:	50                   	push   %eax
  8006d1:	e8 6f ff ff ff       	call   800645 <vcprintf>
  8006d6:	83 c4 10             	add    $0x10,%esp
  8006d9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8006dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006df:	c9                   	leave  
  8006e0:	c3                   	ret    

008006e1 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8006e1:	55                   	push   %ebp
  8006e2:	89 e5                	mov    %esp,%ebp
  8006e4:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006e7:	c6 05 40 40 90 00 01 	movb   $0x1,0x904040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8006ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8006f1:	c1 e0 08             	shl    $0x8,%eax
  8006f4:	a3 2c 41 90 00       	mov    %eax,0x90412c
	va_start(ap, fmt);
  8006f9:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006fc:	83 c0 04             	add    $0x4,%eax
  8006ff:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800702:	8b 45 0c             	mov    0xc(%ebp),%eax
  800705:	83 ec 08             	sub    $0x8,%esp
  800708:	ff 75 f4             	pushl  -0xc(%ebp)
  80070b:	50                   	push   %eax
  80070c:	e8 34 ff ff ff       	call   800645 <vcprintf>
  800711:	83 c4 10             	add    $0x10,%esp
  800714:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800717:	c7 05 2c 41 90 00 00 	movl   $0x700,0x90412c
  80071e:	07 00 00 

	return cnt;
  800721:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800724:	c9                   	leave  
  800725:	c3                   	ret    

00800726 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800726:	55                   	push   %ebp
  800727:	89 e5                	mov    %esp,%ebp
  800729:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80072c:	e8 34 1b 00 00       	call   802265 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800731:	8d 45 0c             	lea    0xc(%ebp),%eax
  800734:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800737:	8b 45 08             	mov    0x8(%ebp),%eax
  80073a:	83 ec 08             	sub    $0x8,%esp
  80073d:	ff 75 f4             	pushl  -0xc(%ebp)
  800740:	50                   	push   %eax
  800741:	e8 ff fe ff ff       	call   800645 <vcprintf>
  800746:	83 c4 10             	add    $0x10,%esp
  800749:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80074c:	e8 2e 1b 00 00       	call   80227f <sys_unlock_cons>
	return cnt;
  800751:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800754:	c9                   	leave  
  800755:	c3                   	ret    

00800756 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800756:	55                   	push   %ebp
  800757:	89 e5                	mov    %esp,%ebp
  800759:	53                   	push   %ebx
  80075a:	83 ec 14             	sub    $0x14,%esp
  80075d:	8b 45 10             	mov    0x10(%ebp),%eax
  800760:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800763:	8b 45 14             	mov    0x14(%ebp),%eax
  800766:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800769:	8b 45 18             	mov    0x18(%ebp),%eax
  80076c:	ba 00 00 00 00       	mov    $0x0,%edx
  800771:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800774:	77 55                	ja     8007cb <printnum+0x75>
  800776:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800779:	72 05                	jb     800780 <printnum+0x2a>
  80077b:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80077e:	77 4b                	ja     8007cb <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800780:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800783:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800786:	8b 45 18             	mov    0x18(%ebp),%eax
  800789:	ba 00 00 00 00       	mov    $0x0,%edx
  80078e:	52                   	push   %edx
  80078f:	50                   	push   %eax
  800790:	ff 75 f4             	pushl  -0xc(%ebp)
  800793:	ff 75 f0             	pushl  -0x10(%ebp)
  800796:	e8 2d 28 00 00       	call   802fc8 <__udivdi3>
  80079b:	83 c4 10             	add    $0x10,%esp
  80079e:	83 ec 04             	sub    $0x4,%esp
  8007a1:	ff 75 20             	pushl  0x20(%ebp)
  8007a4:	53                   	push   %ebx
  8007a5:	ff 75 18             	pushl  0x18(%ebp)
  8007a8:	52                   	push   %edx
  8007a9:	50                   	push   %eax
  8007aa:	ff 75 0c             	pushl  0xc(%ebp)
  8007ad:	ff 75 08             	pushl  0x8(%ebp)
  8007b0:	e8 a1 ff ff ff       	call   800756 <printnum>
  8007b5:	83 c4 20             	add    $0x20,%esp
  8007b8:	eb 1a                	jmp    8007d4 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8007ba:	83 ec 08             	sub    $0x8,%esp
  8007bd:	ff 75 0c             	pushl  0xc(%ebp)
  8007c0:	ff 75 20             	pushl  0x20(%ebp)
  8007c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8007c6:	ff d0                	call   *%eax
  8007c8:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8007cb:	ff 4d 1c             	decl   0x1c(%ebp)
  8007ce:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8007d2:	7f e6                	jg     8007ba <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8007d4:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8007d7:	bb 00 00 00 00       	mov    $0x0,%ebx
  8007dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007df:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8007e2:	53                   	push   %ebx
  8007e3:	51                   	push   %ecx
  8007e4:	52                   	push   %edx
  8007e5:	50                   	push   %eax
  8007e6:	e8 ed 28 00 00       	call   8030d8 <__umoddi3>
  8007eb:	83 c4 10             	add    $0x10,%esp
  8007ee:	05 54 38 80 00       	add    $0x803854,%eax
  8007f3:	8a 00                	mov    (%eax),%al
  8007f5:	0f be c0             	movsbl %al,%eax
  8007f8:	83 ec 08             	sub    $0x8,%esp
  8007fb:	ff 75 0c             	pushl  0xc(%ebp)
  8007fe:	50                   	push   %eax
  8007ff:	8b 45 08             	mov    0x8(%ebp),%eax
  800802:	ff d0                	call   *%eax
  800804:	83 c4 10             	add    $0x10,%esp
}
  800807:	90                   	nop
  800808:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80080b:	c9                   	leave  
  80080c:	c3                   	ret    

0080080d <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80080d:	55                   	push   %ebp
  80080e:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800810:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800814:	7e 1c                	jle    800832 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800816:	8b 45 08             	mov    0x8(%ebp),%eax
  800819:	8b 00                	mov    (%eax),%eax
  80081b:	8d 50 08             	lea    0x8(%eax),%edx
  80081e:	8b 45 08             	mov    0x8(%ebp),%eax
  800821:	89 10                	mov    %edx,(%eax)
  800823:	8b 45 08             	mov    0x8(%ebp),%eax
  800826:	8b 00                	mov    (%eax),%eax
  800828:	83 e8 08             	sub    $0x8,%eax
  80082b:	8b 50 04             	mov    0x4(%eax),%edx
  80082e:	8b 00                	mov    (%eax),%eax
  800830:	eb 40                	jmp    800872 <getuint+0x65>
	else if (lflag)
  800832:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800836:	74 1e                	je     800856 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800838:	8b 45 08             	mov    0x8(%ebp),%eax
  80083b:	8b 00                	mov    (%eax),%eax
  80083d:	8d 50 04             	lea    0x4(%eax),%edx
  800840:	8b 45 08             	mov    0x8(%ebp),%eax
  800843:	89 10                	mov    %edx,(%eax)
  800845:	8b 45 08             	mov    0x8(%ebp),%eax
  800848:	8b 00                	mov    (%eax),%eax
  80084a:	83 e8 04             	sub    $0x4,%eax
  80084d:	8b 00                	mov    (%eax),%eax
  80084f:	ba 00 00 00 00       	mov    $0x0,%edx
  800854:	eb 1c                	jmp    800872 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800856:	8b 45 08             	mov    0x8(%ebp),%eax
  800859:	8b 00                	mov    (%eax),%eax
  80085b:	8d 50 04             	lea    0x4(%eax),%edx
  80085e:	8b 45 08             	mov    0x8(%ebp),%eax
  800861:	89 10                	mov    %edx,(%eax)
  800863:	8b 45 08             	mov    0x8(%ebp),%eax
  800866:	8b 00                	mov    (%eax),%eax
  800868:	83 e8 04             	sub    $0x4,%eax
  80086b:	8b 00                	mov    (%eax),%eax
  80086d:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800872:	5d                   	pop    %ebp
  800873:	c3                   	ret    

00800874 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800874:	55                   	push   %ebp
  800875:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800877:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80087b:	7e 1c                	jle    800899 <getint+0x25>
		return va_arg(*ap, long long);
  80087d:	8b 45 08             	mov    0x8(%ebp),%eax
  800880:	8b 00                	mov    (%eax),%eax
  800882:	8d 50 08             	lea    0x8(%eax),%edx
  800885:	8b 45 08             	mov    0x8(%ebp),%eax
  800888:	89 10                	mov    %edx,(%eax)
  80088a:	8b 45 08             	mov    0x8(%ebp),%eax
  80088d:	8b 00                	mov    (%eax),%eax
  80088f:	83 e8 08             	sub    $0x8,%eax
  800892:	8b 50 04             	mov    0x4(%eax),%edx
  800895:	8b 00                	mov    (%eax),%eax
  800897:	eb 38                	jmp    8008d1 <getint+0x5d>
	else if (lflag)
  800899:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80089d:	74 1a                	je     8008b9 <getint+0x45>
		return va_arg(*ap, long);
  80089f:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a2:	8b 00                	mov    (%eax),%eax
  8008a4:	8d 50 04             	lea    0x4(%eax),%edx
  8008a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8008aa:	89 10                	mov    %edx,(%eax)
  8008ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8008af:	8b 00                	mov    (%eax),%eax
  8008b1:	83 e8 04             	sub    $0x4,%eax
  8008b4:	8b 00                	mov    (%eax),%eax
  8008b6:	99                   	cltd   
  8008b7:	eb 18                	jmp    8008d1 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8008b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8008bc:	8b 00                	mov    (%eax),%eax
  8008be:	8d 50 04             	lea    0x4(%eax),%edx
  8008c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c4:	89 10                	mov    %edx,(%eax)
  8008c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c9:	8b 00                	mov    (%eax),%eax
  8008cb:	83 e8 04             	sub    $0x4,%eax
  8008ce:	8b 00                	mov    (%eax),%eax
  8008d0:	99                   	cltd   
}
  8008d1:	5d                   	pop    %ebp
  8008d2:	c3                   	ret    

008008d3 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8008d3:	55                   	push   %ebp
  8008d4:	89 e5                	mov    %esp,%ebp
  8008d6:	56                   	push   %esi
  8008d7:	53                   	push   %ebx
  8008d8:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008db:	eb 17                	jmp    8008f4 <vprintfmt+0x21>
			if (ch == '\0')
  8008dd:	85 db                	test   %ebx,%ebx
  8008df:	0f 84 c1 03 00 00    	je     800ca6 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8008e5:	83 ec 08             	sub    $0x8,%esp
  8008e8:	ff 75 0c             	pushl  0xc(%ebp)
  8008eb:	53                   	push   %ebx
  8008ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ef:	ff d0                	call   *%eax
  8008f1:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8008f7:	8d 50 01             	lea    0x1(%eax),%edx
  8008fa:	89 55 10             	mov    %edx,0x10(%ebp)
  8008fd:	8a 00                	mov    (%eax),%al
  8008ff:	0f b6 d8             	movzbl %al,%ebx
  800902:	83 fb 25             	cmp    $0x25,%ebx
  800905:	75 d6                	jne    8008dd <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800907:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80090b:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800912:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800919:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800920:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800927:	8b 45 10             	mov    0x10(%ebp),%eax
  80092a:	8d 50 01             	lea    0x1(%eax),%edx
  80092d:	89 55 10             	mov    %edx,0x10(%ebp)
  800930:	8a 00                	mov    (%eax),%al
  800932:	0f b6 d8             	movzbl %al,%ebx
  800935:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800938:	83 f8 5b             	cmp    $0x5b,%eax
  80093b:	0f 87 3d 03 00 00    	ja     800c7e <vprintfmt+0x3ab>
  800941:	8b 04 85 78 38 80 00 	mov    0x803878(,%eax,4),%eax
  800948:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80094a:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80094e:	eb d7                	jmp    800927 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800950:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800954:	eb d1                	jmp    800927 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800956:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80095d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800960:	89 d0                	mov    %edx,%eax
  800962:	c1 e0 02             	shl    $0x2,%eax
  800965:	01 d0                	add    %edx,%eax
  800967:	01 c0                	add    %eax,%eax
  800969:	01 d8                	add    %ebx,%eax
  80096b:	83 e8 30             	sub    $0x30,%eax
  80096e:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800971:	8b 45 10             	mov    0x10(%ebp),%eax
  800974:	8a 00                	mov    (%eax),%al
  800976:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800979:	83 fb 2f             	cmp    $0x2f,%ebx
  80097c:	7e 3e                	jle    8009bc <vprintfmt+0xe9>
  80097e:	83 fb 39             	cmp    $0x39,%ebx
  800981:	7f 39                	jg     8009bc <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800983:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800986:	eb d5                	jmp    80095d <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800988:	8b 45 14             	mov    0x14(%ebp),%eax
  80098b:	83 c0 04             	add    $0x4,%eax
  80098e:	89 45 14             	mov    %eax,0x14(%ebp)
  800991:	8b 45 14             	mov    0x14(%ebp),%eax
  800994:	83 e8 04             	sub    $0x4,%eax
  800997:	8b 00                	mov    (%eax),%eax
  800999:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80099c:	eb 1f                	jmp    8009bd <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80099e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009a2:	79 83                	jns    800927 <vprintfmt+0x54>
				width = 0;
  8009a4:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8009ab:	e9 77 ff ff ff       	jmp    800927 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8009b0:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8009b7:	e9 6b ff ff ff       	jmp    800927 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8009bc:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8009bd:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009c1:	0f 89 60 ff ff ff    	jns    800927 <vprintfmt+0x54>
				width = precision, precision = -1;
  8009c7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8009ca:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8009cd:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8009d4:	e9 4e ff ff ff       	jmp    800927 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8009d9:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8009dc:	e9 46 ff ff ff       	jmp    800927 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8009e1:	8b 45 14             	mov    0x14(%ebp),%eax
  8009e4:	83 c0 04             	add    $0x4,%eax
  8009e7:	89 45 14             	mov    %eax,0x14(%ebp)
  8009ea:	8b 45 14             	mov    0x14(%ebp),%eax
  8009ed:	83 e8 04             	sub    $0x4,%eax
  8009f0:	8b 00                	mov    (%eax),%eax
  8009f2:	83 ec 08             	sub    $0x8,%esp
  8009f5:	ff 75 0c             	pushl  0xc(%ebp)
  8009f8:	50                   	push   %eax
  8009f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8009fc:	ff d0                	call   *%eax
  8009fe:	83 c4 10             	add    $0x10,%esp
			break;
  800a01:	e9 9b 02 00 00       	jmp    800ca1 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800a06:	8b 45 14             	mov    0x14(%ebp),%eax
  800a09:	83 c0 04             	add    $0x4,%eax
  800a0c:	89 45 14             	mov    %eax,0x14(%ebp)
  800a0f:	8b 45 14             	mov    0x14(%ebp),%eax
  800a12:	83 e8 04             	sub    $0x4,%eax
  800a15:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800a17:	85 db                	test   %ebx,%ebx
  800a19:	79 02                	jns    800a1d <vprintfmt+0x14a>
				err = -err;
  800a1b:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800a1d:	83 fb 64             	cmp    $0x64,%ebx
  800a20:	7f 0b                	jg     800a2d <vprintfmt+0x15a>
  800a22:	8b 34 9d c0 36 80 00 	mov    0x8036c0(,%ebx,4),%esi
  800a29:	85 f6                	test   %esi,%esi
  800a2b:	75 19                	jne    800a46 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800a2d:	53                   	push   %ebx
  800a2e:	68 65 38 80 00       	push   $0x803865
  800a33:	ff 75 0c             	pushl  0xc(%ebp)
  800a36:	ff 75 08             	pushl  0x8(%ebp)
  800a39:	e8 70 02 00 00       	call   800cae <printfmt>
  800a3e:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800a41:	e9 5b 02 00 00       	jmp    800ca1 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800a46:	56                   	push   %esi
  800a47:	68 6e 38 80 00       	push   $0x80386e
  800a4c:	ff 75 0c             	pushl  0xc(%ebp)
  800a4f:	ff 75 08             	pushl  0x8(%ebp)
  800a52:	e8 57 02 00 00       	call   800cae <printfmt>
  800a57:	83 c4 10             	add    $0x10,%esp
			break;
  800a5a:	e9 42 02 00 00       	jmp    800ca1 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800a5f:	8b 45 14             	mov    0x14(%ebp),%eax
  800a62:	83 c0 04             	add    $0x4,%eax
  800a65:	89 45 14             	mov    %eax,0x14(%ebp)
  800a68:	8b 45 14             	mov    0x14(%ebp),%eax
  800a6b:	83 e8 04             	sub    $0x4,%eax
  800a6e:	8b 30                	mov    (%eax),%esi
  800a70:	85 f6                	test   %esi,%esi
  800a72:	75 05                	jne    800a79 <vprintfmt+0x1a6>
				p = "(null)";
  800a74:	be 71 38 80 00       	mov    $0x803871,%esi
			if (width > 0 && padc != '-')
  800a79:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a7d:	7e 6d                	jle    800aec <vprintfmt+0x219>
  800a7f:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800a83:	74 67                	je     800aec <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800a85:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a88:	83 ec 08             	sub    $0x8,%esp
  800a8b:	50                   	push   %eax
  800a8c:	56                   	push   %esi
  800a8d:	e8 1e 03 00 00       	call   800db0 <strnlen>
  800a92:	83 c4 10             	add    $0x10,%esp
  800a95:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800a98:	eb 16                	jmp    800ab0 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800a9a:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800a9e:	83 ec 08             	sub    $0x8,%esp
  800aa1:	ff 75 0c             	pushl  0xc(%ebp)
  800aa4:	50                   	push   %eax
  800aa5:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa8:	ff d0                	call   *%eax
  800aaa:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800aad:	ff 4d e4             	decl   -0x1c(%ebp)
  800ab0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ab4:	7f e4                	jg     800a9a <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800ab6:	eb 34                	jmp    800aec <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800ab8:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800abc:	74 1c                	je     800ada <vprintfmt+0x207>
  800abe:	83 fb 1f             	cmp    $0x1f,%ebx
  800ac1:	7e 05                	jle    800ac8 <vprintfmt+0x1f5>
  800ac3:	83 fb 7e             	cmp    $0x7e,%ebx
  800ac6:	7e 12                	jle    800ada <vprintfmt+0x207>
					putch('?', putdat);
  800ac8:	83 ec 08             	sub    $0x8,%esp
  800acb:	ff 75 0c             	pushl  0xc(%ebp)
  800ace:	6a 3f                	push   $0x3f
  800ad0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ad3:	ff d0                	call   *%eax
  800ad5:	83 c4 10             	add    $0x10,%esp
  800ad8:	eb 0f                	jmp    800ae9 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800ada:	83 ec 08             	sub    $0x8,%esp
  800add:	ff 75 0c             	pushl  0xc(%ebp)
  800ae0:	53                   	push   %ebx
  800ae1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae4:	ff d0                	call   *%eax
  800ae6:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800ae9:	ff 4d e4             	decl   -0x1c(%ebp)
  800aec:	89 f0                	mov    %esi,%eax
  800aee:	8d 70 01             	lea    0x1(%eax),%esi
  800af1:	8a 00                	mov    (%eax),%al
  800af3:	0f be d8             	movsbl %al,%ebx
  800af6:	85 db                	test   %ebx,%ebx
  800af8:	74 24                	je     800b1e <vprintfmt+0x24b>
  800afa:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800afe:	78 b8                	js     800ab8 <vprintfmt+0x1e5>
  800b00:	ff 4d e0             	decl   -0x20(%ebp)
  800b03:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800b07:	79 af                	jns    800ab8 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b09:	eb 13                	jmp    800b1e <vprintfmt+0x24b>
				putch(' ', putdat);
  800b0b:	83 ec 08             	sub    $0x8,%esp
  800b0e:	ff 75 0c             	pushl  0xc(%ebp)
  800b11:	6a 20                	push   $0x20
  800b13:	8b 45 08             	mov    0x8(%ebp),%eax
  800b16:	ff d0                	call   *%eax
  800b18:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b1b:	ff 4d e4             	decl   -0x1c(%ebp)
  800b1e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b22:	7f e7                	jg     800b0b <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800b24:	e9 78 01 00 00       	jmp    800ca1 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800b29:	83 ec 08             	sub    $0x8,%esp
  800b2c:	ff 75 e8             	pushl  -0x18(%ebp)
  800b2f:	8d 45 14             	lea    0x14(%ebp),%eax
  800b32:	50                   	push   %eax
  800b33:	e8 3c fd ff ff       	call   800874 <getint>
  800b38:	83 c4 10             	add    $0x10,%esp
  800b3b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b3e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800b41:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b44:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b47:	85 d2                	test   %edx,%edx
  800b49:	79 23                	jns    800b6e <vprintfmt+0x29b>
				putch('-', putdat);
  800b4b:	83 ec 08             	sub    $0x8,%esp
  800b4e:	ff 75 0c             	pushl  0xc(%ebp)
  800b51:	6a 2d                	push   $0x2d
  800b53:	8b 45 08             	mov    0x8(%ebp),%eax
  800b56:	ff d0                	call   *%eax
  800b58:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800b5b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b5e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b61:	f7 d8                	neg    %eax
  800b63:	83 d2 00             	adc    $0x0,%edx
  800b66:	f7 da                	neg    %edx
  800b68:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b6b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800b6e:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b75:	e9 bc 00 00 00       	jmp    800c36 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800b7a:	83 ec 08             	sub    $0x8,%esp
  800b7d:	ff 75 e8             	pushl  -0x18(%ebp)
  800b80:	8d 45 14             	lea    0x14(%ebp),%eax
  800b83:	50                   	push   %eax
  800b84:	e8 84 fc ff ff       	call   80080d <getuint>
  800b89:	83 c4 10             	add    $0x10,%esp
  800b8c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b8f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800b92:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b99:	e9 98 00 00 00       	jmp    800c36 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800b9e:	83 ec 08             	sub    $0x8,%esp
  800ba1:	ff 75 0c             	pushl  0xc(%ebp)
  800ba4:	6a 58                	push   $0x58
  800ba6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ba9:	ff d0                	call   *%eax
  800bab:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800bae:	83 ec 08             	sub    $0x8,%esp
  800bb1:	ff 75 0c             	pushl  0xc(%ebp)
  800bb4:	6a 58                	push   $0x58
  800bb6:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb9:	ff d0                	call   *%eax
  800bbb:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800bbe:	83 ec 08             	sub    $0x8,%esp
  800bc1:	ff 75 0c             	pushl  0xc(%ebp)
  800bc4:	6a 58                	push   $0x58
  800bc6:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc9:	ff d0                	call   *%eax
  800bcb:	83 c4 10             	add    $0x10,%esp
			break;
  800bce:	e9 ce 00 00 00       	jmp    800ca1 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800bd3:	83 ec 08             	sub    $0x8,%esp
  800bd6:	ff 75 0c             	pushl  0xc(%ebp)
  800bd9:	6a 30                	push   $0x30
  800bdb:	8b 45 08             	mov    0x8(%ebp),%eax
  800bde:	ff d0                	call   *%eax
  800be0:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800be3:	83 ec 08             	sub    $0x8,%esp
  800be6:	ff 75 0c             	pushl  0xc(%ebp)
  800be9:	6a 78                	push   $0x78
  800beb:	8b 45 08             	mov    0x8(%ebp),%eax
  800bee:	ff d0                	call   *%eax
  800bf0:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800bf3:	8b 45 14             	mov    0x14(%ebp),%eax
  800bf6:	83 c0 04             	add    $0x4,%eax
  800bf9:	89 45 14             	mov    %eax,0x14(%ebp)
  800bfc:	8b 45 14             	mov    0x14(%ebp),%eax
  800bff:	83 e8 04             	sub    $0x4,%eax
  800c02:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800c04:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c07:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800c0e:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800c15:	eb 1f                	jmp    800c36 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800c17:	83 ec 08             	sub    $0x8,%esp
  800c1a:	ff 75 e8             	pushl  -0x18(%ebp)
  800c1d:	8d 45 14             	lea    0x14(%ebp),%eax
  800c20:	50                   	push   %eax
  800c21:	e8 e7 fb ff ff       	call   80080d <getuint>
  800c26:	83 c4 10             	add    $0x10,%esp
  800c29:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c2c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800c2f:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800c36:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800c3a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800c3d:	83 ec 04             	sub    $0x4,%esp
  800c40:	52                   	push   %edx
  800c41:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c44:	50                   	push   %eax
  800c45:	ff 75 f4             	pushl  -0xc(%ebp)
  800c48:	ff 75 f0             	pushl  -0x10(%ebp)
  800c4b:	ff 75 0c             	pushl  0xc(%ebp)
  800c4e:	ff 75 08             	pushl  0x8(%ebp)
  800c51:	e8 00 fb ff ff       	call   800756 <printnum>
  800c56:	83 c4 20             	add    $0x20,%esp
			break;
  800c59:	eb 46                	jmp    800ca1 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800c5b:	83 ec 08             	sub    $0x8,%esp
  800c5e:	ff 75 0c             	pushl  0xc(%ebp)
  800c61:	53                   	push   %ebx
  800c62:	8b 45 08             	mov    0x8(%ebp),%eax
  800c65:	ff d0                	call   *%eax
  800c67:	83 c4 10             	add    $0x10,%esp
			break;
  800c6a:	eb 35                	jmp    800ca1 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800c6c:	c6 05 40 40 90 00 00 	movb   $0x0,0x904040
			break;
  800c73:	eb 2c                	jmp    800ca1 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800c75:	c6 05 40 40 90 00 01 	movb   $0x1,0x904040
			break;
  800c7c:	eb 23                	jmp    800ca1 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800c7e:	83 ec 08             	sub    $0x8,%esp
  800c81:	ff 75 0c             	pushl  0xc(%ebp)
  800c84:	6a 25                	push   $0x25
  800c86:	8b 45 08             	mov    0x8(%ebp),%eax
  800c89:	ff d0                	call   *%eax
  800c8b:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800c8e:	ff 4d 10             	decl   0x10(%ebp)
  800c91:	eb 03                	jmp    800c96 <vprintfmt+0x3c3>
  800c93:	ff 4d 10             	decl   0x10(%ebp)
  800c96:	8b 45 10             	mov    0x10(%ebp),%eax
  800c99:	48                   	dec    %eax
  800c9a:	8a 00                	mov    (%eax),%al
  800c9c:	3c 25                	cmp    $0x25,%al
  800c9e:	75 f3                	jne    800c93 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800ca0:	90                   	nop
		}
	}
  800ca1:	e9 35 fc ff ff       	jmp    8008db <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800ca6:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800ca7:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800caa:	5b                   	pop    %ebx
  800cab:	5e                   	pop    %esi
  800cac:	5d                   	pop    %ebp
  800cad:	c3                   	ret    

00800cae <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800cae:	55                   	push   %ebp
  800caf:	89 e5                	mov    %esp,%ebp
  800cb1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800cb4:	8d 45 10             	lea    0x10(%ebp),%eax
  800cb7:	83 c0 04             	add    $0x4,%eax
  800cba:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800cbd:	8b 45 10             	mov    0x10(%ebp),%eax
  800cc0:	ff 75 f4             	pushl  -0xc(%ebp)
  800cc3:	50                   	push   %eax
  800cc4:	ff 75 0c             	pushl  0xc(%ebp)
  800cc7:	ff 75 08             	pushl  0x8(%ebp)
  800cca:	e8 04 fc ff ff       	call   8008d3 <vprintfmt>
  800ccf:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800cd2:	90                   	nop
  800cd3:	c9                   	leave  
  800cd4:	c3                   	ret    

00800cd5 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800cd5:	55                   	push   %ebp
  800cd6:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800cd8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cdb:	8b 40 08             	mov    0x8(%eax),%eax
  800cde:	8d 50 01             	lea    0x1(%eax),%edx
  800ce1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ce4:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800ce7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cea:	8b 10                	mov    (%eax),%edx
  800cec:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cef:	8b 40 04             	mov    0x4(%eax),%eax
  800cf2:	39 c2                	cmp    %eax,%edx
  800cf4:	73 12                	jae    800d08 <sprintputch+0x33>
		*b->buf++ = ch;
  800cf6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cf9:	8b 00                	mov    (%eax),%eax
  800cfb:	8d 48 01             	lea    0x1(%eax),%ecx
  800cfe:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d01:	89 0a                	mov    %ecx,(%edx)
  800d03:	8b 55 08             	mov    0x8(%ebp),%edx
  800d06:	88 10                	mov    %dl,(%eax)
}
  800d08:	90                   	nop
  800d09:	5d                   	pop    %ebp
  800d0a:	c3                   	ret    

00800d0b <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800d0b:	55                   	push   %ebp
  800d0c:	89 e5                	mov    %esp,%ebp
  800d0e:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800d11:	8b 45 08             	mov    0x8(%ebp),%eax
  800d14:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800d17:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d1a:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d1d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d20:	01 d0                	add    %edx,%eax
  800d22:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d25:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800d2c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800d30:	74 06                	je     800d38 <vsnprintf+0x2d>
  800d32:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d36:	7f 07                	jg     800d3f <vsnprintf+0x34>
		return -E_INVAL;
  800d38:	b8 03 00 00 00       	mov    $0x3,%eax
  800d3d:	eb 20                	jmp    800d5f <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800d3f:	ff 75 14             	pushl  0x14(%ebp)
  800d42:	ff 75 10             	pushl  0x10(%ebp)
  800d45:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800d48:	50                   	push   %eax
  800d49:	68 d5 0c 80 00       	push   $0x800cd5
  800d4e:	e8 80 fb ff ff       	call   8008d3 <vprintfmt>
  800d53:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800d56:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d59:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800d5c:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800d5f:	c9                   	leave  
  800d60:	c3                   	ret    

00800d61 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800d61:	55                   	push   %ebp
  800d62:	89 e5                	mov    %esp,%ebp
  800d64:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800d67:	8d 45 10             	lea    0x10(%ebp),%eax
  800d6a:	83 c0 04             	add    $0x4,%eax
  800d6d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800d70:	8b 45 10             	mov    0x10(%ebp),%eax
  800d73:	ff 75 f4             	pushl  -0xc(%ebp)
  800d76:	50                   	push   %eax
  800d77:	ff 75 0c             	pushl  0xc(%ebp)
  800d7a:	ff 75 08             	pushl  0x8(%ebp)
  800d7d:	e8 89 ff ff ff       	call   800d0b <vsnprintf>
  800d82:	83 c4 10             	add    $0x10,%esp
  800d85:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800d88:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d8b:	c9                   	leave  
  800d8c:	c3                   	ret    

00800d8d <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d8d:	55                   	push   %ebp
  800d8e:	89 e5                	mov    %esp,%ebp
  800d90:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d93:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d9a:	eb 06                	jmp    800da2 <strlen+0x15>
		n++;
  800d9c:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800d9f:	ff 45 08             	incl   0x8(%ebp)
  800da2:	8b 45 08             	mov    0x8(%ebp),%eax
  800da5:	8a 00                	mov    (%eax),%al
  800da7:	84 c0                	test   %al,%al
  800da9:	75 f1                	jne    800d9c <strlen+0xf>
		n++;
	return n;
  800dab:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800dae:	c9                   	leave  
  800daf:	c3                   	ret    

00800db0 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800db0:	55                   	push   %ebp
  800db1:	89 e5                	mov    %esp,%ebp
  800db3:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800db6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800dbd:	eb 09                	jmp    800dc8 <strnlen+0x18>
		n++;
  800dbf:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800dc2:	ff 45 08             	incl   0x8(%ebp)
  800dc5:	ff 4d 0c             	decl   0xc(%ebp)
  800dc8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800dcc:	74 09                	je     800dd7 <strnlen+0x27>
  800dce:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd1:	8a 00                	mov    (%eax),%al
  800dd3:	84 c0                	test   %al,%al
  800dd5:	75 e8                	jne    800dbf <strnlen+0xf>
		n++;
	return n;
  800dd7:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800dda:	c9                   	leave  
  800ddb:	c3                   	ret    

00800ddc <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800ddc:	55                   	push   %ebp
  800ddd:	89 e5                	mov    %esp,%ebp
  800ddf:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800de2:	8b 45 08             	mov    0x8(%ebp),%eax
  800de5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800de8:	90                   	nop
  800de9:	8b 45 08             	mov    0x8(%ebp),%eax
  800dec:	8d 50 01             	lea    0x1(%eax),%edx
  800def:	89 55 08             	mov    %edx,0x8(%ebp)
  800df2:	8b 55 0c             	mov    0xc(%ebp),%edx
  800df5:	8d 4a 01             	lea    0x1(%edx),%ecx
  800df8:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800dfb:	8a 12                	mov    (%edx),%dl
  800dfd:	88 10                	mov    %dl,(%eax)
  800dff:	8a 00                	mov    (%eax),%al
  800e01:	84 c0                	test   %al,%al
  800e03:	75 e4                	jne    800de9 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800e05:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e08:	c9                   	leave  
  800e09:	c3                   	ret    

00800e0a <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800e0a:	55                   	push   %ebp
  800e0b:	89 e5                	mov    %esp,%ebp
  800e0d:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800e10:	8b 45 08             	mov    0x8(%ebp),%eax
  800e13:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800e16:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e1d:	eb 1f                	jmp    800e3e <strncpy+0x34>
		*dst++ = *src;
  800e1f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e22:	8d 50 01             	lea    0x1(%eax),%edx
  800e25:	89 55 08             	mov    %edx,0x8(%ebp)
  800e28:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e2b:	8a 12                	mov    (%edx),%dl
  800e2d:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800e2f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e32:	8a 00                	mov    (%eax),%al
  800e34:	84 c0                	test   %al,%al
  800e36:	74 03                	je     800e3b <strncpy+0x31>
			src++;
  800e38:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800e3b:	ff 45 fc             	incl   -0x4(%ebp)
  800e3e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e41:	3b 45 10             	cmp    0x10(%ebp),%eax
  800e44:	72 d9                	jb     800e1f <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800e46:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800e49:	c9                   	leave  
  800e4a:	c3                   	ret    

00800e4b <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800e4b:	55                   	push   %ebp
  800e4c:	89 e5                	mov    %esp,%ebp
  800e4e:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800e51:	8b 45 08             	mov    0x8(%ebp),%eax
  800e54:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800e57:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e5b:	74 30                	je     800e8d <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800e5d:	eb 16                	jmp    800e75 <strlcpy+0x2a>
			*dst++ = *src++;
  800e5f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e62:	8d 50 01             	lea    0x1(%eax),%edx
  800e65:	89 55 08             	mov    %edx,0x8(%ebp)
  800e68:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e6b:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e6e:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e71:	8a 12                	mov    (%edx),%dl
  800e73:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e75:	ff 4d 10             	decl   0x10(%ebp)
  800e78:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e7c:	74 09                	je     800e87 <strlcpy+0x3c>
  800e7e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e81:	8a 00                	mov    (%eax),%al
  800e83:	84 c0                	test   %al,%al
  800e85:	75 d8                	jne    800e5f <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e87:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8a:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e8d:	8b 55 08             	mov    0x8(%ebp),%edx
  800e90:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e93:	29 c2                	sub    %eax,%edx
  800e95:	89 d0                	mov    %edx,%eax
}
  800e97:	c9                   	leave  
  800e98:	c3                   	ret    

00800e99 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e99:	55                   	push   %ebp
  800e9a:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e9c:	eb 06                	jmp    800ea4 <strcmp+0xb>
		p++, q++;
  800e9e:	ff 45 08             	incl   0x8(%ebp)
  800ea1:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800ea4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea7:	8a 00                	mov    (%eax),%al
  800ea9:	84 c0                	test   %al,%al
  800eab:	74 0e                	je     800ebb <strcmp+0x22>
  800ead:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb0:	8a 10                	mov    (%eax),%dl
  800eb2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eb5:	8a 00                	mov    (%eax),%al
  800eb7:	38 c2                	cmp    %al,%dl
  800eb9:	74 e3                	je     800e9e <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800ebb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebe:	8a 00                	mov    (%eax),%al
  800ec0:	0f b6 d0             	movzbl %al,%edx
  800ec3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ec6:	8a 00                	mov    (%eax),%al
  800ec8:	0f b6 c0             	movzbl %al,%eax
  800ecb:	29 c2                	sub    %eax,%edx
  800ecd:	89 d0                	mov    %edx,%eax
}
  800ecf:	5d                   	pop    %ebp
  800ed0:	c3                   	ret    

00800ed1 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800ed1:	55                   	push   %ebp
  800ed2:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800ed4:	eb 09                	jmp    800edf <strncmp+0xe>
		n--, p++, q++;
  800ed6:	ff 4d 10             	decl   0x10(%ebp)
  800ed9:	ff 45 08             	incl   0x8(%ebp)
  800edc:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800edf:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ee3:	74 17                	je     800efc <strncmp+0x2b>
  800ee5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee8:	8a 00                	mov    (%eax),%al
  800eea:	84 c0                	test   %al,%al
  800eec:	74 0e                	je     800efc <strncmp+0x2b>
  800eee:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef1:	8a 10                	mov    (%eax),%dl
  800ef3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ef6:	8a 00                	mov    (%eax),%al
  800ef8:	38 c2                	cmp    %al,%dl
  800efa:	74 da                	je     800ed6 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800efc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f00:	75 07                	jne    800f09 <strncmp+0x38>
		return 0;
  800f02:	b8 00 00 00 00       	mov    $0x0,%eax
  800f07:	eb 14                	jmp    800f1d <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800f09:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0c:	8a 00                	mov    (%eax),%al
  800f0e:	0f b6 d0             	movzbl %al,%edx
  800f11:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f14:	8a 00                	mov    (%eax),%al
  800f16:	0f b6 c0             	movzbl %al,%eax
  800f19:	29 c2                	sub    %eax,%edx
  800f1b:	89 d0                	mov    %edx,%eax
}
  800f1d:	5d                   	pop    %ebp
  800f1e:	c3                   	ret    

00800f1f <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800f1f:	55                   	push   %ebp
  800f20:	89 e5                	mov    %esp,%ebp
  800f22:	83 ec 04             	sub    $0x4,%esp
  800f25:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f28:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f2b:	eb 12                	jmp    800f3f <strchr+0x20>
		if (*s == c)
  800f2d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f30:	8a 00                	mov    (%eax),%al
  800f32:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f35:	75 05                	jne    800f3c <strchr+0x1d>
			return (char *) s;
  800f37:	8b 45 08             	mov    0x8(%ebp),%eax
  800f3a:	eb 11                	jmp    800f4d <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800f3c:	ff 45 08             	incl   0x8(%ebp)
  800f3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f42:	8a 00                	mov    (%eax),%al
  800f44:	84 c0                	test   %al,%al
  800f46:	75 e5                	jne    800f2d <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800f48:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f4d:	c9                   	leave  
  800f4e:	c3                   	ret    

00800f4f <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800f4f:	55                   	push   %ebp
  800f50:	89 e5                	mov    %esp,%ebp
  800f52:	83 ec 04             	sub    $0x4,%esp
  800f55:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f58:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f5b:	eb 0d                	jmp    800f6a <strfind+0x1b>
		if (*s == c)
  800f5d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f60:	8a 00                	mov    (%eax),%al
  800f62:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f65:	74 0e                	je     800f75 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f67:	ff 45 08             	incl   0x8(%ebp)
  800f6a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6d:	8a 00                	mov    (%eax),%al
  800f6f:	84 c0                	test   %al,%al
  800f71:	75 ea                	jne    800f5d <strfind+0xe>
  800f73:	eb 01                	jmp    800f76 <strfind+0x27>
		if (*s == c)
			break;
  800f75:	90                   	nop
	return (char *) s;
  800f76:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f79:	c9                   	leave  
  800f7a:	c3                   	ret    

00800f7b <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f7b:	55                   	push   %ebp
  800f7c:	89 e5                	mov    %esp,%ebp
  800f7e:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f81:	8b 45 08             	mov    0x8(%ebp),%eax
  800f84:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f87:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f8b:	76 63                	jbe    800ff0 <memset+0x75>
		uint64 data_block = c;
  800f8d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f90:	99                   	cltd   
  800f91:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f94:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f97:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f9a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f9d:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800fa1:	c1 e0 08             	shl    $0x8,%eax
  800fa4:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fa7:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800faa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fad:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fb0:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800fb4:	c1 e0 10             	shl    $0x10,%eax
  800fb7:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fba:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800fbd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fc0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fc3:	89 c2                	mov    %eax,%edx
  800fc5:	b8 00 00 00 00       	mov    $0x0,%eax
  800fca:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fcd:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800fd0:	eb 18                	jmp    800fea <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800fd2:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800fd5:	8d 41 08             	lea    0x8(%ecx),%eax
  800fd8:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800fdb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fde:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fe1:	89 01                	mov    %eax,(%ecx)
  800fe3:	89 51 04             	mov    %edx,0x4(%ecx)
  800fe6:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800fea:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fee:	77 e2                	ja     800fd2 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800ff0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ff4:	74 23                	je     801019 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800ff6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ff9:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800ffc:	eb 0e                	jmp    80100c <memset+0x91>
			*p8++ = (uint8)c;
  800ffe:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801001:	8d 50 01             	lea    0x1(%eax),%edx
  801004:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801007:	8b 55 0c             	mov    0xc(%ebp),%edx
  80100a:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80100c:	8b 45 10             	mov    0x10(%ebp),%eax
  80100f:	8d 50 ff             	lea    -0x1(%eax),%edx
  801012:	89 55 10             	mov    %edx,0x10(%ebp)
  801015:	85 c0                	test   %eax,%eax
  801017:	75 e5                	jne    800ffe <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801019:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80101c:	c9                   	leave  
  80101d:	c3                   	ret    

0080101e <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80101e:	55                   	push   %ebp
  80101f:	89 e5                	mov    %esp,%ebp
  801021:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801024:	8b 45 0c             	mov    0xc(%ebp),%eax
  801027:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80102a:	8b 45 08             	mov    0x8(%ebp),%eax
  80102d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801030:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801034:	76 24                	jbe    80105a <memcpy+0x3c>
		while(n >= 8){
  801036:	eb 1c                	jmp    801054 <memcpy+0x36>
			*d64 = *s64;
  801038:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80103b:	8b 50 04             	mov    0x4(%eax),%edx
  80103e:	8b 00                	mov    (%eax),%eax
  801040:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801043:	89 01                	mov    %eax,(%ecx)
  801045:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801048:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80104c:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801050:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801054:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801058:	77 de                	ja     801038 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80105a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80105e:	74 31                	je     801091 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801060:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801063:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801066:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801069:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80106c:	eb 16                	jmp    801084 <memcpy+0x66>
			*d8++ = *s8++;
  80106e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801071:	8d 50 01             	lea    0x1(%eax),%edx
  801074:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801077:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80107a:	8d 4a 01             	lea    0x1(%edx),%ecx
  80107d:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801080:	8a 12                	mov    (%edx),%dl
  801082:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801084:	8b 45 10             	mov    0x10(%ebp),%eax
  801087:	8d 50 ff             	lea    -0x1(%eax),%edx
  80108a:	89 55 10             	mov    %edx,0x10(%ebp)
  80108d:	85 c0                	test   %eax,%eax
  80108f:	75 dd                	jne    80106e <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801091:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801094:	c9                   	leave  
  801095:	c3                   	ret    

00801096 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801096:	55                   	push   %ebp
  801097:	89 e5                	mov    %esp,%ebp
  801099:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80109c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80109f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8010a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8010a8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010ab:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010ae:	73 50                	jae    801100 <memmove+0x6a>
  8010b0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010b3:	8b 45 10             	mov    0x10(%ebp),%eax
  8010b6:	01 d0                	add    %edx,%eax
  8010b8:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010bb:	76 43                	jbe    801100 <memmove+0x6a>
		s += n;
  8010bd:	8b 45 10             	mov    0x10(%ebp),%eax
  8010c0:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8010c3:	8b 45 10             	mov    0x10(%ebp),%eax
  8010c6:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8010c9:	eb 10                	jmp    8010db <memmove+0x45>
			*--d = *--s;
  8010cb:	ff 4d f8             	decl   -0x8(%ebp)
  8010ce:	ff 4d fc             	decl   -0x4(%ebp)
  8010d1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010d4:	8a 10                	mov    (%eax),%dl
  8010d6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010d9:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8010db:	8b 45 10             	mov    0x10(%ebp),%eax
  8010de:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010e1:	89 55 10             	mov    %edx,0x10(%ebp)
  8010e4:	85 c0                	test   %eax,%eax
  8010e6:	75 e3                	jne    8010cb <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8010e8:	eb 23                	jmp    80110d <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8010ea:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010ed:	8d 50 01             	lea    0x1(%eax),%edx
  8010f0:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010f3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010f6:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010f9:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8010fc:	8a 12                	mov    (%edx),%dl
  8010fe:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801100:	8b 45 10             	mov    0x10(%ebp),%eax
  801103:	8d 50 ff             	lea    -0x1(%eax),%edx
  801106:	89 55 10             	mov    %edx,0x10(%ebp)
  801109:	85 c0                	test   %eax,%eax
  80110b:	75 dd                	jne    8010ea <memmove+0x54>
			*d++ = *s++;

	return dst;
  80110d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801110:	c9                   	leave  
  801111:	c3                   	ret    

00801112 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801112:	55                   	push   %ebp
  801113:	89 e5                	mov    %esp,%ebp
  801115:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801118:	8b 45 08             	mov    0x8(%ebp),%eax
  80111b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80111e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801121:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801124:	eb 2a                	jmp    801150 <memcmp+0x3e>
		if (*s1 != *s2)
  801126:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801129:	8a 10                	mov    (%eax),%dl
  80112b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80112e:	8a 00                	mov    (%eax),%al
  801130:	38 c2                	cmp    %al,%dl
  801132:	74 16                	je     80114a <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801134:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801137:	8a 00                	mov    (%eax),%al
  801139:	0f b6 d0             	movzbl %al,%edx
  80113c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80113f:	8a 00                	mov    (%eax),%al
  801141:	0f b6 c0             	movzbl %al,%eax
  801144:	29 c2                	sub    %eax,%edx
  801146:	89 d0                	mov    %edx,%eax
  801148:	eb 18                	jmp    801162 <memcmp+0x50>
		s1++, s2++;
  80114a:	ff 45 fc             	incl   -0x4(%ebp)
  80114d:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801150:	8b 45 10             	mov    0x10(%ebp),%eax
  801153:	8d 50 ff             	lea    -0x1(%eax),%edx
  801156:	89 55 10             	mov    %edx,0x10(%ebp)
  801159:	85 c0                	test   %eax,%eax
  80115b:	75 c9                	jne    801126 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80115d:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801162:	c9                   	leave  
  801163:	c3                   	ret    

00801164 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801164:	55                   	push   %ebp
  801165:	89 e5                	mov    %esp,%ebp
  801167:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80116a:	8b 55 08             	mov    0x8(%ebp),%edx
  80116d:	8b 45 10             	mov    0x10(%ebp),%eax
  801170:	01 d0                	add    %edx,%eax
  801172:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801175:	eb 15                	jmp    80118c <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801177:	8b 45 08             	mov    0x8(%ebp),%eax
  80117a:	8a 00                	mov    (%eax),%al
  80117c:	0f b6 d0             	movzbl %al,%edx
  80117f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801182:	0f b6 c0             	movzbl %al,%eax
  801185:	39 c2                	cmp    %eax,%edx
  801187:	74 0d                	je     801196 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801189:	ff 45 08             	incl   0x8(%ebp)
  80118c:	8b 45 08             	mov    0x8(%ebp),%eax
  80118f:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801192:	72 e3                	jb     801177 <memfind+0x13>
  801194:	eb 01                	jmp    801197 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801196:	90                   	nop
	return (void *) s;
  801197:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80119a:	c9                   	leave  
  80119b:	c3                   	ret    

0080119c <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80119c:	55                   	push   %ebp
  80119d:	89 e5                	mov    %esp,%ebp
  80119f:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8011a2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8011a9:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011b0:	eb 03                	jmp    8011b5 <strtol+0x19>
		s++;
  8011b2:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b8:	8a 00                	mov    (%eax),%al
  8011ba:	3c 20                	cmp    $0x20,%al
  8011bc:	74 f4                	je     8011b2 <strtol+0x16>
  8011be:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c1:	8a 00                	mov    (%eax),%al
  8011c3:	3c 09                	cmp    $0x9,%al
  8011c5:	74 eb                	je     8011b2 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8011c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ca:	8a 00                	mov    (%eax),%al
  8011cc:	3c 2b                	cmp    $0x2b,%al
  8011ce:	75 05                	jne    8011d5 <strtol+0x39>
		s++;
  8011d0:	ff 45 08             	incl   0x8(%ebp)
  8011d3:	eb 13                	jmp    8011e8 <strtol+0x4c>
	else if (*s == '-')
  8011d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d8:	8a 00                	mov    (%eax),%al
  8011da:	3c 2d                	cmp    $0x2d,%al
  8011dc:	75 0a                	jne    8011e8 <strtol+0x4c>
		s++, neg = 1;
  8011de:	ff 45 08             	incl   0x8(%ebp)
  8011e1:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8011e8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011ec:	74 06                	je     8011f4 <strtol+0x58>
  8011ee:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8011f2:	75 20                	jne    801214 <strtol+0x78>
  8011f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f7:	8a 00                	mov    (%eax),%al
  8011f9:	3c 30                	cmp    $0x30,%al
  8011fb:	75 17                	jne    801214 <strtol+0x78>
  8011fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801200:	40                   	inc    %eax
  801201:	8a 00                	mov    (%eax),%al
  801203:	3c 78                	cmp    $0x78,%al
  801205:	75 0d                	jne    801214 <strtol+0x78>
		s += 2, base = 16;
  801207:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80120b:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801212:	eb 28                	jmp    80123c <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801214:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801218:	75 15                	jne    80122f <strtol+0x93>
  80121a:	8b 45 08             	mov    0x8(%ebp),%eax
  80121d:	8a 00                	mov    (%eax),%al
  80121f:	3c 30                	cmp    $0x30,%al
  801221:	75 0c                	jne    80122f <strtol+0x93>
		s++, base = 8;
  801223:	ff 45 08             	incl   0x8(%ebp)
  801226:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80122d:	eb 0d                	jmp    80123c <strtol+0xa0>
	else if (base == 0)
  80122f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801233:	75 07                	jne    80123c <strtol+0xa0>
		base = 10;
  801235:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80123c:	8b 45 08             	mov    0x8(%ebp),%eax
  80123f:	8a 00                	mov    (%eax),%al
  801241:	3c 2f                	cmp    $0x2f,%al
  801243:	7e 19                	jle    80125e <strtol+0xc2>
  801245:	8b 45 08             	mov    0x8(%ebp),%eax
  801248:	8a 00                	mov    (%eax),%al
  80124a:	3c 39                	cmp    $0x39,%al
  80124c:	7f 10                	jg     80125e <strtol+0xc2>
			dig = *s - '0';
  80124e:	8b 45 08             	mov    0x8(%ebp),%eax
  801251:	8a 00                	mov    (%eax),%al
  801253:	0f be c0             	movsbl %al,%eax
  801256:	83 e8 30             	sub    $0x30,%eax
  801259:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80125c:	eb 42                	jmp    8012a0 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80125e:	8b 45 08             	mov    0x8(%ebp),%eax
  801261:	8a 00                	mov    (%eax),%al
  801263:	3c 60                	cmp    $0x60,%al
  801265:	7e 19                	jle    801280 <strtol+0xe4>
  801267:	8b 45 08             	mov    0x8(%ebp),%eax
  80126a:	8a 00                	mov    (%eax),%al
  80126c:	3c 7a                	cmp    $0x7a,%al
  80126e:	7f 10                	jg     801280 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801270:	8b 45 08             	mov    0x8(%ebp),%eax
  801273:	8a 00                	mov    (%eax),%al
  801275:	0f be c0             	movsbl %al,%eax
  801278:	83 e8 57             	sub    $0x57,%eax
  80127b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80127e:	eb 20                	jmp    8012a0 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801280:	8b 45 08             	mov    0x8(%ebp),%eax
  801283:	8a 00                	mov    (%eax),%al
  801285:	3c 40                	cmp    $0x40,%al
  801287:	7e 39                	jle    8012c2 <strtol+0x126>
  801289:	8b 45 08             	mov    0x8(%ebp),%eax
  80128c:	8a 00                	mov    (%eax),%al
  80128e:	3c 5a                	cmp    $0x5a,%al
  801290:	7f 30                	jg     8012c2 <strtol+0x126>
			dig = *s - 'A' + 10;
  801292:	8b 45 08             	mov    0x8(%ebp),%eax
  801295:	8a 00                	mov    (%eax),%al
  801297:	0f be c0             	movsbl %al,%eax
  80129a:	83 e8 37             	sub    $0x37,%eax
  80129d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8012a0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012a3:	3b 45 10             	cmp    0x10(%ebp),%eax
  8012a6:	7d 19                	jge    8012c1 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8012a8:	ff 45 08             	incl   0x8(%ebp)
  8012ab:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012ae:	0f af 45 10          	imul   0x10(%ebp),%eax
  8012b2:	89 c2                	mov    %eax,%edx
  8012b4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012b7:	01 d0                	add    %edx,%eax
  8012b9:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8012bc:	e9 7b ff ff ff       	jmp    80123c <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8012c1:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8012c2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8012c6:	74 08                	je     8012d0 <strtol+0x134>
		*endptr = (char *) s;
  8012c8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012cb:	8b 55 08             	mov    0x8(%ebp),%edx
  8012ce:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8012d0:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012d4:	74 07                	je     8012dd <strtol+0x141>
  8012d6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012d9:	f7 d8                	neg    %eax
  8012db:	eb 03                	jmp    8012e0 <strtol+0x144>
  8012dd:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012e0:	c9                   	leave  
  8012e1:	c3                   	ret    

008012e2 <ltostr>:

void
ltostr(long value, char *str)
{
  8012e2:	55                   	push   %ebp
  8012e3:	89 e5                	mov    %esp,%ebp
  8012e5:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8012e8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8012ef:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8012f6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012fa:	79 13                	jns    80130f <ltostr+0x2d>
	{
		neg = 1;
  8012fc:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801303:	8b 45 0c             	mov    0xc(%ebp),%eax
  801306:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801309:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80130c:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80130f:	8b 45 08             	mov    0x8(%ebp),%eax
  801312:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801317:	99                   	cltd   
  801318:	f7 f9                	idiv   %ecx
  80131a:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80131d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801320:	8d 50 01             	lea    0x1(%eax),%edx
  801323:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801326:	89 c2                	mov    %eax,%edx
  801328:	8b 45 0c             	mov    0xc(%ebp),%eax
  80132b:	01 d0                	add    %edx,%eax
  80132d:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801330:	83 c2 30             	add    $0x30,%edx
  801333:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801335:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801338:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80133d:	f7 e9                	imul   %ecx
  80133f:	c1 fa 02             	sar    $0x2,%edx
  801342:	89 c8                	mov    %ecx,%eax
  801344:	c1 f8 1f             	sar    $0x1f,%eax
  801347:	29 c2                	sub    %eax,%edx
  801349:	89 d0                	mov    %edx,%eax
  80134b:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80134e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801352:	75 bb                	jne    80130f <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801354:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80135b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80135e:	48                   	dec    %eax
  80135f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801362:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801366:	74 3d                	je     8013a5 <ltostr+0xc3>
		start = 1 ;
  801368:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80136f:	eb 34                	jmp    8013a5 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801371:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801374:	8b 45 0c             	mov    0xc(%ebp),%eax
  801377:	01 d0                	add    %edx,%eax
  801379:	8a 00                	mov    (%eax),%al
  80137b:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80137e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801381:	8b 45 0c             	mov    0xc(%ebp),%eax
  801384:	01 c2                	add    %eax,%edx
  801386:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801389:	8b 45 0c             	mov    0xc(%ebp),%eax
  80138c:	01 c8                	add    %ecx,%eax
  80138e:	8a 00                	mov    (%eax),%al
  801390:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801392:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801395:	8b 45 0c             	mov    0xc(%ebp),%eax
  801398:	01 c2                	add    %eax,%edx
  80139a:	8a 45 eb             	mov    -0x15(%ebp),%al
  80139d:	88 02                	mov    %al,(%edx)
		start++ ;
  80139f:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8013a2:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8013a5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013a8:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013ab:	7c c4                	jl     801371 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8013ad:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8013b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013b3:	01 d0                	add    %edx,%eax
  8013b5:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8013b8:	90                   	nop
  8013b9:	c9                   	leave  
  8013ba:	c3                   	ret    

008013bb <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8013bb:	55                   	push   %ebp
  8013bc:	89 e5                	mov    %esp,%ebp
  8013be:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8013c1:	ff 75 08             	pushl  0x8(%ebp)
  8013c4:	e8 c4 f9 ff ff       	call   800d8d <strlen>
  8013c9:	83 c4 04             	add    $0x4,%esp
  8013cc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8013cf:	ff 75 0c             	pushl  0xc(%ebp)
  8013d2:	e8 b6 f9 ff ff       	call   800d8d <strlen>
  8013d7:	83 c4 04             	add    $0x4,%esp
  8013da:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8013dd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8013e4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013eb:	eb 17                	jmp    801404 <strcconcat+0x49>
		final[s] = str1[s] ;
  8013ed:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013f0:	8b 45 10             	mov    0x10(%ebp),%eax
  8013f3:	01 c2                	add    %eax,%edx
  8013f5:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8013f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013fb:	01 c8                	add    %ecx,%eax
  8013fd:	8a 00                	mov    (%eax),%al
  8013ff:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801401:	ff 45 fc             	incl   -0x4(%ebp)
  801404:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801407:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80140a:	7c e1                	jl     8013ed <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80140c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801413:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80141a:	eb 1f                	jmp    80143b <strcconcat+0x80>
		final[s++] = str2[i] ;
  80141c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80141f:	8d 50 01             	lea    0x1(%eax),%edx
  801422:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801425:	89 c2                	mov    %eax,%edx
  801427:	8b 45 10             	mov    0x10(%ebp),%eax
  80142a:	01 c2                	add    %eax,%edx
  80142c:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80142f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801432:	01 c8                	add    %ecx,%eax
  801434:	8a 00                	mov    (%eax),%al
  801436:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801438:	ff 45 f8             	incl   -0x8(%ebp)
  80143b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80143e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801441:	7c d9                	jl     80141c <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801443:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801446:	8b 45 10             	mov    0x10(%ebp),%eax
  801449:	01 d0                	add    %edx,%eax
  80144b:	c6 00 00             	movb   $0x0,(%eax)
}
  80144e:	90                   	nop
  80144f:	c9                   	leave  
  801450:	c3                   	ret    

00801451 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801451:	55                   	push   %ebp
  801452:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801454:	8b 45 14             	mov    0x14(%ebp),%eax
  801457:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80145d:	8b 45 14             	mov    0x14(%ebp),%eax
  801460:	8b 00                	mov    (%eax),%eax
  801462:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801469:	8b 45 10             	mov    0x10(%ebp),%eax
  80146c:	01 d0                	add    %edx,%eax
  80146e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801474:	eb 0c                	jmp    801482 <strsplit+0x31>
			*string++ = 0;
  801476:	8b 45 08             	mov    0x8(%ebp),%eax
  801479:	8d 50 01             	lea    0x1(%eax),%edx
  80147c:	89 55 08             	mov    %edx,0x8(%ebp)
  80147f:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801482:	8b 45 08             	mov    0x8(%ebp),%eax
  801485:	8a 00                	mov    (%eax),%al
  801487:	84 c0                	test   %al,%al
  801489:	74 18                	je     8014a3 <strsplit+0x52>
  80148b:	8b 45 08             	mov    0x8(%ebp),%eax
  80148e:	8a 00                	mov    (%eax),%al
  801490:	0f be c0             	movsbl %al,%eax
  801493:	50                   	push   %eax
  801494:	ff 75 0c             	pushl  0xc(%ebp)
  801497:	e8 83 fa ff ff       	call   800f1f <strchr>
  80149c:	83 c4 08             	add    $0x8,%esp
  80149f:	85 c0                	test   %eax,%eax
  8014a1:	75 d3                	jne    801476 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8014a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a6:	8a 00                	mov    (%eax),%al
  8014a8:	84 c0                	test   %al,%al
  8014aa:	74 5a                	je     801506 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8014ac:	8b 45 14             	mov    0x14(%ebp),%eax
  8014af:	8b 00                	mov    (%eax),%eax
  8014b1:	83 f8 0f             	cmp    $0xf,%eax
  8014b4:	75 07                	jne    8014bd <strsplit+0x6c>
		{
			return 0;
  8014b6:	b8 00 00 00 00       	mov    $0x0,%eax
  8014bb:	eb 66                	jmp    801523 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8014bd:	8b 45 14             	mov    0x14(%ebp),%eax
  8014c0:	8b 00                	mov    (%eax),%eax
  8014c2:	8d 48 01             	lea    0x1(%eax),%ecx
  8014c5:	8b 55 14             	mov    0x14(%ebp),%edx
  8014c8:	89 0a                	mov    %ecx,(%edx)
  8014ca:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014d1:	8b 45 10             	mov    0x10(%ebp),%eax
  8014d4:	01 c2                	add    %eax,%edx
  8014d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d9:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014db:	eb 03                	jmp    8014e0 <strsplit+0x8f>
			string++;
  8014dd:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e3:	8a 00                	mov    (%eax),%al
  8014e5:	84 c0                	test   %al,%al
  8014e7:	74 8b                	je     801474 <strsplit+0x23>
  8014e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ec:	8a 00                	mov    (%eax),%al
  8014ee:	0f be c0             	movsbl %al,%eax
  8014f1:	50                   	push   %eax
  8014f2:	ff 75 0c             	pushl  0xc(%ebp)
  8014f5:	e8 25 fa ff ff       	call   800f1f <strchr>
  8014fa:	83 c4 08             	add    $0x8,%esp
  8014fd:	85 c0                	test   %eax,%eax
  8014ff:	74 dc                	je     8014dd <strsplit+0x8c>
			string++;
	}
  801501:	e9 6e ff ff ff       	jmp    801474 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801506:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801507:	8b 45 14             	mov    0x14(%ebp),%eax
  80150a:	8b 00                	mov    (%eax),%eax
  80150c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801513:	8b 45 10             	mov    0x10(%ebp),%eax
  801516:	01 d0                	add    %edx,%eax
  801518:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80151e:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801523:	c9                   	leave  
  801524:	c3                   	ret    

00801525 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801525:	55                   	push   %ebp
  801526:	89 e5                	mov    %esp,%ebp
  801528:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80152b:	8b 45 08             	mov    0x8(%ebp),%eax
  80152e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801531:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801538:	eb 4a                	jmp    801584 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80153a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80153d:	8b 45 08             	mov    0x8(%ebp),%eax
  801540:	01 c2                	add    %eax,%edx
  801542:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801545:	8b 45 0c             	mov    0xc(%ebp),%eax
  801548:	01 c8                	add    %ecx,%eax
  80154a:	8a 00                	mov    (%eax),%al
  80154c:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80154e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801551:	8b 45 0c             	mov    0xc(%ebp),%eax
  801554:	01 d0                	add    %edx,%eax
  801556:	8a 00                	mov    (%eax),%al
  801558:	3c 40                	cmp    $0x40,%al
  80155a:	7e 25                	jle    801581 <str2lower+0x5c>
  80155c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80155f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801562:	01 d0                	add    %edx,%eax
  801564:	8a 00                	mov    (%eax),%al
  801566:	3c 5a                	cmp    $0x5a,%al
  801568:	7f 17                	jg     801581 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80156a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80156d:	8b 45 08             	mov    0x8(%ebp),%eax
  801570:	01 d0                	add    %edx,%eax
  801572:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801575:	8b 55 08             	mov    0x8(%ebp),%edx
  801578:	01 ca                	add    %ecx,%edx
  80157a:	8a 12                	mov    (%edx),%dl
  80157c:	83 c2 20             	add    $0x20,%edx
  80157f:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801581:	ff 45 fc             	incl   -0x4(%ebp)
  801584:	ff 75 0c             	pushl  0xc(%ebp)
  801587:	e8 01 f8 ff ff       	call   800d8d <strlen>
  80158c:	83 c4 04             	add    $0x4,%esp
  80158f:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801592:	7f a6                	jg     80153a <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801594:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801597:	c9                   	leave  
  801598:	c3                   	ret    

00801599 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801599:	55                   	push   %ebp
  80159a:	89 e5                	mov    %esp,%ebp
  80159c:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  80159f:	a1 08 40 80 00       	mov    0x804008,%eax
  8015a4:	85 c0                	test   %eax,%eax
  8015a6:	74 2d                	je     8015d5 <uheap_init+0x3c>
	{
		buddy_init();
  8015a8:	e8 bc 11 00 00       	call   802769 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8015ad:	e8 66 10 00 00       	call   802618 <sys_get_uheap_strategy>
  8015b2:	a3 48 40 90 00       	mov    %eax,0x904048
		uheapPageAllocStart = USER_HEAP_START;
  8015b7:	c7 05 20 41 90 00 00 	movl   $0x80000000,0x904120
  8015be:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  8015c1:	c7 05 4c 40 90 00 00 	movl   $0x80000000,0x90404c
  8015c8:	00 00 80 
		__firstTimeFlag = 0;
  8015cb:	c7 05 08 40 80 00 00 	movl   $0x0,0x804008
  8015d2:	00 00 00 
	}
}
  8015d5:	90                   	nop
  8015d6:	c9                   	leave  
  8015d7:	c3                   	ret    

008015d8 <create_buddy_space>:
/* BLOCK ALLOCATOR */
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space() {
  8015d8:	55                   	push   %ebp
  8015d9:	89 e5                	mov    %esp,%ebp
  8015db:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	void* va = malloc(PAGE_SIZE);
  8015de:	83 ec 0c             	sub    $0xc,%esp
  8015e1:	68 00 10 00 00       	push   $0x1000
  8015e6:	e8 67 00 00 00       	call   801652 <malloc>
  8015eb:	83 c4 10             	add    $0x10,%esp
  8015ee:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va == NULL) return NULL;
  8015f1:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8015f5:	75 07                	jne    8015fe <create_buddy_space+0x26>
  8015f7:	b8 00 00 00 00       	mov    $0x0,%eax
  8015fc:	eb 1f                	jmp    80161d <create_buddy_space+0x45>
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  8015fe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801601:	05 00 00 00 80       	add    $0x80000000,%eax
  801606:	c1 e8 0c             	shr    $0xc,%eax
  801609:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[i]=AREA_BUDDY;
  80160c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80160f:	c7 04 85 40 40 88 00 	movl   $0x3,0x884040(,%eax,4)
  801616:	03 00 00 00 
	return va;
  80161a:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80161d:	c9                   	leave  
  80161e:	c3                   	ret    

0080161f <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va) {
  80161f:	55                   	push   %ebp
  801620:	89 e5                	mov    %esp,%ebp
  801622:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801625:	8b 45 08             	mov    0x8(%ebp),%eax
  801628:	05 00 00 00 80       	add    $0x80000000,%eax
  80162d:	c1 e8 0c             	shr    $0xc,%eax
  801630:	89 45 f4             	mov    %eax,-0xc(%ebp)
	areaState[i] = AREA_USED;
  801633:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801636:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  80163d:	01 00 00 00 
	free(va);
  801641:	83 ec 0c             	sub    $0xc,%esp
  801644:	ff 75 08             	pushl  0x8(%ebp)
  801647:	e8 c2 01 00 00       	call   80180e <free>
  80164c:	83 c4 10             	add    $0x10,%esp

}
  80164f:	90                   	nop
  801650:	c9                   	leave  
  801651:	c3                   	ret    

00801652 <malloc>:
/**************************************************/
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size) {
  801652:	55                   	push   %ebp
  801653:	89 e5                	mov    %esp,%ebp
  801655:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801658:	e8 3c ff ff ff       	call   801599 <uheap_init>
	if (size == 0) return NULL ;
  80165d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801661:	75 0a                	jne    80166d <malloc+0x1b>
  801663:	b8 00 00 00 00       	mov    $0x0,%eax
  801668:	e9 9f 01 00 00       	jmp    80180c <malloc+0x1ba>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if (size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  80166d:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801674:	77 13                	ja     801689 <malloc+0x37>
  801676:	83 ec 0c             	sub    $0xc,%esp
  801679:	ff 75 08             	pushl  0x8(%ebp)
  80167c:	e8 a3 11 00 00       	call   802824 <alloc_block>
  801681:	83 c4 10             	add    $0x10,%esp
  801684:	e9 83 01 00 00       	jmp    80180c <malloc+0x1ba>
	uint32 needed=ROUNDUP(size,PAGE_SIZE)/PAGE_SIZE;
  801689:	c7 45 e4 00 10 00 00 	movl   $0x1000,-0x1c(%ebp)
  801690:	8b 55 08             	mov    0x8(%ebp),%edx
  801693:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801696:	01 d0                	add    %edx,%eax
  801698:	48                   	dec    %eax
  801699:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80169c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80169f:	ba 00 00 00 00       	mov    $0x0,%edx
  8016a4:	f7 75 e4             	divl   -0x1c(%ebp)
  8016a7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8016aa:	29 d0                	sub    %edx,%eax
  8016ac:	c1 e8 0c             	shr    $0xc,%eax
  8016af:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
  8016b2:	a1 4c 40 90 00       	mov    0x90404c,%eax
  8016b7:	05 00 00 00 80       	add    $0x80000000,%eax
  8016bc:	c1 e8 0c             	shr    $0xc,%eax
  8016bf:	89 45 d8             	mov    %eax,-0x28(%ebp)
	uint32 start =NO_AREA;
  8016c2:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 worstIndex =NO_AREA;
  8016c9:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 worstSize =0;
  8016d0:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i =0;
  8016d7:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <usedPages) {
  8016de:	eb 64                	jmp    801744 <malloc+0xf2>
		if (areaState[i] ==AREA_FREE) {
  8016e0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8016e3:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8016ea:	83 f8 02             	cmp    $0x2,%eax
  8016ed:	75 48                	jne    801737 <malloc+0xe5>
			if (areaSize[i] ==needed) {
  8016ef:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8016f2:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8016f9:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8016fc:	75 08                	jne    801706 <malloc+0xb4>
				start=i;
  8016fe:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801701:	89 45 f4             	mov    %eax,-0xc(%ebp)
				break;}
  801704:	eb 46                	jmp    80174c <malloc+0xfa>

			if (areaSize[i] > needed && areaSize[i] > worstSize){
  801706:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801709:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801710:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801713:	76 22                	jbe    801737 <malloc+0xe5>
  801715:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801718:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  80171f:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801722:	76 13                	jbe    801737 <malloc+0xe5>
				worstIndex = i;
  801724:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801727:	89 45 f0             	mov    %eax,-0x10(%ebp)
				worstSize = areaSize[i];}
  80172a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80172d:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801734:	89 45 ec             	mov    %eax,-0x14(%ebp)
		}

		i += areaSize[i];}
  801737:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80173a:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801741:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
	uint32 start =NO_AREA;
	uint32 worstIndex =NO_AREA;
	uint32 worstSize =0;
	uint32 i =0;
	while (i <usedPages) {
  801744:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801747:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  80174a:	72 94                	jb     8016e0 <malloc+0x8e>
				worstSize = areaSize[i];}
		}

		i += areaSize[i];}

	if (start == NO_AREA && worstIndex != NO_AREA){
  80174c:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801750:	75 36                	jne    801788 <malloc+0x136>
  801752:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801756:	74 30                	je     801788 <malloc+0x136>
		start = worstIndex;
  801758:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80175b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[start+needed]=worstSize-needed;
  80175e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801761:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801764:	01 c2                	add    %eax,%edx
  801766:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801769:	2b 45 dc             	sub    -0x24(%ebp),%eax
  80176c:	89 04 95 40 40 80 00 	mov    %eax,0x804040(,%edx,4)
		areaState[start+needed]=AREA_FREE;}
  801773:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801776:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801779:	01 d0                	add    %edx,%eax
  80177b:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801782:	02 00 00 00 
  801786:	eb 43                	jmp    8017cb <malloc+0x179>

	else if (start ==NO_AREA){
  801788:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  80178c:	75 3d                	jne    8017cb <malloc+0x179>
		uint32 pagesLeft=(USER_HEAP_MAX -uheapPageAllocBreak)/PAGE_SIZE;
  80178e:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801793:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801798:	29 c2                	sub    %eax,%edx
  80179a:	89 d0                	mov    %edx,%eax
  80179c:	c1 e8 0c             	shr    $0xc,%eax
  80179f:	89 45 d4             	mov    %eax,-0x2c(%ebp)

		if (needed >pagesLeft)return NULL;
  8017a2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8017a5:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  8017a8:	76 07                	jbe    8017b1 <malloc+0x15f>
  8017aa:	b8 00 00 00 00       	mov    $0x0,%eax
  8017af:	eb 5b                	jmp    80180c <malloc+0x1ba>

		start=usedPages;
  8017b1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8017b4:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak +=(needed * PAGE_SIZE);}
  8017b7:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8017ba:	c1 e0 0c             	shl    $0xc,%eax
  8017bd:	89 c2                	mov    %eax,%edx
  8017bf:	a1 4c 40 90 00       	mov    0x90404c,%eax
  8017c4:	01 d0                	add    %edx,%eax
  8017c6:	a3 4c 40 90 00       	mov    %eax,0x90404c

	areaSize[start]= needed;
  8017cb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017ce:	8b 55 dc             	mov    -0x24(%ebp),%edx
  8017d1:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	areaState[start]= AREA_USED;
  8017d8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017db:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  8017e2:	01 00 00 00 
	uint32 va= USER_HEAP_START+start*PAGE_SIZE;
  8017e6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017e9:	05 00 00 08 00       	add    $0x80000,%eax
  8017ee:	c1 e0 0c             	shl    $0xc,%eax
  8017f1:	89 45 d0             	mov    %eax,-0x30(%ebp)
	sys_allocate_user_mem(va, needed * PAGE_SIZE);
  8017f4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8017f7:	c1 e0 0c             	shl    $0xc,%eax
  8017fa:	83 ec 08             	sub    $0x8,%esp
  8017fd:	50                   	push   %eax
  8017fe:	ff 75 d0             	pushl  -0x30(%ebp)
  801801:	e8 47 0f 00 00       	call   80274d <sys_allocate_user_mem>
  801806:	83 c4 10             	add    $0x10,%esp
	return (void*)va;
  801809:	8b 45 d0             	mov    -0x30(%ebp),%eax
}
  80180c:	c9                   	leave  
  80180d:	c3                   	ret    

0080180e <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address) {
  80180e:	55                   	push   %ebp
  80180f:	89 e5                	mov    %esp,%ebp
  801811:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  801814:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801818:	0f 84 ea 01 00 00    	je     801a08 <free+0x1fa>

	uint32 va=(uint32)virtual_address;
  80181e:	8b 45 08             	mov    0x8(%ebp),%eax
  801821:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va< USER_HEAP_START || va>=uheapPageAllocBreak) panic("free = invalid address");
  801824:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801827:	85 c0                	test   %eax,%eax
  801829:	79 0a                	jns    801835 <free+0x27>
  80182b:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801830:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  801833:	72 17                	jb     80184c <free+0x3e>
  801835:	83 ec 04             	sub    $0x4,%esp
  801838:	68 e8 39 80 00       	push   $0x8039e8
  80183d:	68 86 00 00 00       	push   $0x86
  801842:	68 ff 39 80 00       	push   $0x8039ff
  801847:	e8 9a eb ff ff       	call   8003e6 <_panic>

	uint32 index = (ROUNDDOWN(va,PAGE_SIZE) -USER_HEAP_START)/PAGE_SIZE;
  80184c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80184f:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801852:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801855:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80185a:	05 00 00 00 80       	add    $0x80000000,%eax
  80185f:	c1 e8 0c             	shr    $0xc,%eax
  801862:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (areaState[index] == AREA_BUDDY){
  801865:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801868:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  80186f:	83 f8 03             	cmp    $0x3,%eax
  801872:	75 13                	jne    801887 <free+0x79>
		free_block(virtual_address);
  801874:	83 ec 0c             	sub    $0xc,%esp
  801877:	ff 75 08             	pushl  0x8(%ebp)
  80187a:	e8 0b 13 00 00       	call   802b8a <free_block>
  80187f:	83 c4 10             	add    $0x10,%esp
		return;}
  801882:	e9 82 01 00 00       	jmp    801a09 <free+0x1fb>

	if (va % PAGE_SIZE != 0 || areaState[index] !=AREA_USED) panic("free = invalid address");
  801887:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80188a:	25 ff 0f 00 00       	and    $0xfff,%eax
  80188f:	85 c0                	test   %eax,%eax
  801891:	75 0f                	jne    8018a2 <free+0x94>
  801893:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801896:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  80189d:	83 f8 01             	cmp    $0x1,%eax
  8018a0:	74 17                	je     8018b9 <free+0xab>
  8018a2:	83 ec 04             	sub    $0x4,%esp
  8018a5:	68 e8 39 80 00       	push   $0x8039e8
  8018aa:	68 8e 00 00 00       	push   $0x8e
  8018af:	68 ff 39 80 00       	push   $0x8039ff
  8018b4:	e8 2d eb ff ff       	call   8003e6 <_panic>

	uint32 n =areaSize[index];
  8018b9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018bc:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8018c3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	sys_free_user_mem(va,n * PAGE_SIZE);
  8018c6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018c9:	c1 e0 0c             	shl    $0xc,%eax
  8018cc:	83 ec 08             	sub    $0x8,%esp
  8018cf:	50                   	push   %eax
  8018d0:	ff 75 e4             	pushl  -0x1c(%ebp)
  8018d3:	e8 59 0e 00 00       	call   802731 <sys_free_user_mem>
  8018d8:	83 c4 10             	add    $0x10,%esp
	areaState[index]= AREA_FREE;
  8018db:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018de:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  8018e5:	02 00 00 00 
	uint32 usedPages= (uheapPageAllocBreak -USER_HEAP_START)/PAGE_SIZE;
  8018e9:	a1 4c 40 90 00       	mov    0x90404c,%eax
  8018ee:	05 00 00 00 80       	add    $0x80000000,%eax
  8018f3:	c1 e8 0c             	shr    $0xc,%eax
  8018f6:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 next =index+n;
  8018f9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8018fc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018ff:	01 d0                	add    %edx,%eax
  801901:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if (next<usedPages && areaState[next]==AREA_FREE){
  801904:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801907:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80190a:	73 45                	jae    801951 <free+0x143>
  80190c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80190f:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801916:	83 f8 02             	cmp    $0x2,%eax
  801919:	75 36                	jne    801951 <free+0x143>
		n +=areaSize[next];
  80191b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80191e:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801925:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[next] =0;
  801928:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80192b:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801932:	00 00 00 00 
		areaState[next] =AREA_NONE;
  801936:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801939:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801940:	00 00 00 00 
		areaSize[index] =n;}
  801944:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801947:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80194a:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)

	uint32 prev =NO_AREA;
  801951:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 i =0;
  801958:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <index){
  80195f:	eb 13                	jmp    801974 <free+0x166>
		prev =i;
  801961:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801964:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i +=areaSize[i];
  801967:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80196a:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801971:	01 45 e8             	add    %eax,-0x18(%ebp)
		areaState[next] =AREA_NONE;
		areaSize[index] =n;}

	uint32 prev =NO_AREA;
	uint32 i =0;
	while (i <index){
  801974:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801977:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80197a:	72 e5                	jb     801961 <free+0x153>
		prev =i;
		i +=areaSize[i];
	}
	if (prev!= NO_AREA && areaState[prev]==AREA_FREE){
  80197c:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  801980:	74 4b                	je     8019cd <free+0x1bf>
  801982:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801985:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  80198c:	83 f8 02             	cmp    $0x2,%eax
  80198f:	75 3c                	jne    8019cd <free+0x1bf>
		n +=areaSize[prev];
  801991:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801994:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  80199b:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[index] =0;
  80199e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019a1:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  8019a8:	00 00 00 00 
		areaState[index] =AREA_NONE;
  8019ac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019af:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  8019b6:	00 00 00 00 
		areaSize[prev] =n;
  8019ba:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8019bd:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8019c0:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
		index = prev;}
  8019c7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8019ca:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (index +n == usedPages) {
  8019cd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8019d0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019d3:	01 d0                	add    %edx,%eax
  8019d5:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8019d8:	75 2f                	jne    801a09 <free+0x1fb>
		areaSize[index] =0;
  8019da:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019dd:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  8019e4:	00 00 00 00 
		areaState[index] =AREA_NONE;
  8019e8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019eb:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  8019f2:	00 00 00 00 
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}
  8019f6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019f9:	05 00 00 08 00       	add    $0x80000,%eax
  8019fe:	c1 e0 0c             	shl    $0xc,%eax
  801a01:	a3 4c 40 90 00       	mov    %eax,0x90404c
  801a06:	eb 01                	jmp    801a09 <free+0x1fb>
void free(void* virtual_address) {
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  801a08:	90                   	nop
	if (index +n == usedPages) {
		areaSize[index] =0;
		areaState[index] =AREA_NONE;
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}

}
  801a09:	c9                   	leave  
  801a0a:	c3                   	ret    

00801a0b <smalloc>:
//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable) {
  801a0b:	55                   	push   %ebp
  801a0c:	89 e5                	mov    %esp,%ebp
  801a0e:	83 ec 58             	sub    $0x58,%esp
  801a11:	8b 45 10             	mov    0x10(%ebp),%eax
  801a14:	88 45 b4             	mov    %al,-0x4c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801a17:	e8 7d fb ff ff       	call   801599 <uheap_init>
	if (size == 0) return NULL ;
  801a1c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801a20:	75 0a                	jne    801a2c <smalloc+0x21>
  801a22:	b8 00 00 00 00       	mov    $0x0,%eax
  801a27:	e9 e4 02 00 00       	jmp    801d10 <smalloc+0x305>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	//panic("smalloc() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  801a2c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801a30:	75 0a                	jne    801a3c <smalloc+0x31>
  801a32:	b8 00 00 00 00       	mov    $0x0,%eax
  801a37:	e9 d4 02 00 00       	jmp    801d10 <smalloc+0x305>
	uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  801a3c:	c7 45 d8 00 10 00 00 	movl   $0x1000,-0x28(%ebp)
  801a43:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a46:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a49:	01 d0                	add    %edx,%eax
  801a4b:	48                   	dec    %eax
  801a4c:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  801a4f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801a52:	ba 00 00 00 00       	mov    $0x0,%edx
  801a57:	f7 75 d8             	divl   -0x28(%ebp)
  801a5a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801a5d:	29 d0                	sub    %edx,%eax
  801a5f:	c1 e8 0c             	shr    $0xc,%eax
  801a62:	89 45 d0             	mov    %eax,-0x30(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801a65:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801a6a:	05 00 00 00 80       	add    $0x80000000,%eax
  801a6f:	c1 e8 0c             	shr    $0xc,%eax
  801a72:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 bgin = NO_AREA;
  801a75:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  801a7c:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gSize = 0;
  801a83:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  801a8a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < uPag) {
  801a91:	eb 64                	jmp    801af7 <smalloc+0xec>
		if (areaState[i] == AREA_FREE) {
  801a93:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a96:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801a9d:	83 f8 02             	cmp    $0x2,%eax
  801aa0:	75 48                	jne    801aea <smalloc+0xdf>
		if (areaSize[i] == need){
  801aa2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801aa5:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801aac:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801aaf:	75 08                	jne    801ab9 <smalloc+0xae>
		 bgin = i;
  801ab1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ab4:	89 45 f4             	mov    %eax,-0xc(%ebp)
		 break;}
  801ab7:	eb 46                	jmp    801aff <smalloc+0xf4>
		if (areaSize[i] > need&&areaSize[i]> gSize){
  801ab9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801abc:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801ac3:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801ac6:	76 22                	jbe    801aea <smalloc+0xdf>
  801ac8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801acb:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801ad2:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801ad5:	76 13                	jbe    801aea <smalloc+0xdf>
				gindex=i;
  801ad7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ada:	89 45 f0             	mov    %eax,-0x10(%ebp)
				gSize=areaSize[i];}  }
  801add:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ae0:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801ae7:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i];}
  801aea:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801aed:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801af4:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gSize = 0;
	uint32 i = 0;
	while (i < uPag) {
  801af7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801afa:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801afd:	72 94                	jb     801a93 <smalloc+0x88>
		 break;}
		if (areaSize[i] > need&&areaSize[i]> gSize){
				gindex=i;
				gSize=areaSize[i];}  }
		i += areaSize[i];}
	if(bgin == NO_AREA && gindex != NO_AREA) {
  801aff:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801b03:	75 36                	jne    801b3b <smalloc+0x130>
  801b05:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801b09:	74 30                	je     801b3b <smalloc+0x130>
		bgin = gindex;
  801b0b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b0e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[bgin + need] = gSize - need;
  801b11:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801b14:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801b17:	01 c2                	add    %eax,%edx
  801b19:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b1c:	2b 45 d0             	sub    -0x30(%ebp),%eax
  801b1f:	89 04 95 40 40 80 00 	mov    %eax,0x804040(,%edx,4)
		areaState[bgin + need] = AREA_FREE; }
  801b26:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801b29:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801b2c:	01 d0                	add    %edx,%eax
  801b2e:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801b35:	02 00 00 00 
  801b39:	eb 46                	jmp    801b81 <smalloc+0x176>
	else if (bgin==NO_AREA) {
  801b3b:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801b3f:	75 40                	jne    801b81 <smalloc+0x176>
	uint32 pagl = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  801b41:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801b46:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801b4b:	29 c2                	sub    %eax,%edx
  801b4d:	89 d0                	mov    %edx,%eax
  801b4f:	c1 e8 0c             	shr    $0xc,%eax
  801b52:	89 45 c8             	mov    %eax,-0x38(%ebp)
	if (need> pagl)return NULL;
  801b55:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801b58:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801b5b:	76 0a                	jbe    801b67 <smalloc+0x15c>
  801b5d:	b8 00 00 00 00       	mov    $0x0,%eax
  801b62:	e9 a9 01 00 00       	jmp    801d10 <smalloc+0x305>
	bgin = uPag;
  801b67:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801b6a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	uheapPageAllocBreak +=need * PAGE_SIZE;
  801b6d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801b70:	c1 e0 0c             	shl    $0xc,%eax
  801b73:	89 c2                	mov    %eax,%edx
  801b75:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801b7a:	01 d0                	add    %edx,%eax
  801b7c:	a3 4c 40 90 00       	mov    %eax,0x90404c
}
	areaSize[bgin]=need;
  801b81:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b84:	8b 55 d0             	mov    -0x30(%ebp),%edx
  801b87:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	areaState[bgin]=AREA_USED;
  801b8e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b91:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  801b98:	01 00 00 00 
	uint32 address=USER_HEAP_START + bgin * PAGE_SIZE;
  801b9c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b9f:	05 00 00 08 00       	add    $0x80000,%eax
  801ba4:	c1 e0 0c             	shl    $0xc,%eax
  801ba7:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	int32 id=sys_create_shared_object(sharedVarName, size, isWritable, (void*)address);
  801baa:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  801bad:	0f b6 45 b4          	movzbl -0x4c(%ebp),%eax
  801bb1:	52                   	push   %edx
  801bb2:	50                   	push   %eax
  801bb3:	ff 75 0c             	pushl  0xc(%ebp)
  801bb6:	ff 75 08             	pushl  0x8(%ebp)
  801bb9:	e8 2f 08 00 00       	call   8023ed <sys_create_shared_object>
  801bbe:	83 c4 10             	add    $0x10,%esp
  801bc1:	89 45 c0             	mov    %eax,-0x40(%ebp)
	if (id < 0){
  801bc4:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  801bc8:	0f 89 3f 01 00 00    	jns    801d0d <smalloc+0x302>
		 uint32 n= areaSize[bgin];
  801bce:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801bd1:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801bd8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		 areaState[bgin] = AREA_FREE;
  801bdb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801bde:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801be5:	02 00 00 00 
		 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801be9:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801bee:	05 00 00 00 80       	add    $0x80000000,%eax
  801bf3:	c1 e8 0c             	shr    $0xc,%eax
  801bf6:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 next = bgin + n;
  801bf9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801bfc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801bff:	01 d0                	add    %edx,%eax
  801c01:	89 45 bc             	mov    %eax,-0x44(%ebp)
			if(next < uPag && areaState[next] == AREA_FREE) {
  801c04:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801c07:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801c0a:	73 45                	jae    801c51 <smalloc+0x246>
  801c0c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801c0f:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801c16:	83 f8 02             	cmp    $0x2,%eax
  801c19:	75 36                	jne    801c51 <smalloc+0x246>
				n +=areaSize[next];
  801c1b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801c1e:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801c25:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[next] = 0;
  801c28:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801c2b:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801c32:	00 00 00 00 
				areaState[next] = AREA_NONE;
  801c36:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801c39:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801c40:	00 00 00 00 
                areaSize[bgin] = n; }
  801c44:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c47:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801c4a:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
			    uint32 pre = NO_AREA;
  801c51:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			    uint32 scann = 0;
  801c58:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
			 while (scann < bgin)  {
  801c5f:	eb 13                	jmp    801c74 <smalloc+0x269>
				pre = scann;
  801c61:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c64:	89 45 e0             	mov    %eax,-0x20(%ebp)
				scann +=areaSize[scann];}
  801c67:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c6a:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801c71:	01 45 dc             	add    %eax,-0x24(%ebp)
				areaSize[next] = 0;
				areaState[next] = AREA_NONE;
                areaSize[bgin] = n; }
			    uint32 pre = NO_AREA;
			    uint32 scann = 0;
			 while (scann < bgin)  {
  801c74:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c77:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801c7a:	72 e5                	jb     801c61 <smalloc+0x256>
				pre = scann;
				scann +=areaSize[scann];}
			if (pre!=NO_AREA && areaState[pre]==AREA_FREE){
  801c7c:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  801c80:	74 4b                	je     801ccd <smalloc+0x2c2>
  801c82:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c85:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801c8c:	83 f8 02             	cmp    $0x2,%eax
  801c8f:	75 3c                	jne    801ccd <smalloc+0x2c2>
				n+=areaSize[pre];
  801c91:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c94:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801c9b:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[bgin] = 0;
  801c9e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ca1:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801ca8:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  801cac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801caf:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801cb6:	00 00 00 00 
				areaSize[pre] = n;
  801cba:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cbd:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801cc0:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
				bgin = pre;
  801cc7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cca:	89 45 f4             	mov    %eax,-0xc(%ebp)
			}
		if(bgin+n==uPag){
  801ccd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801cd0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801cd3:	01 d0                	add    %edx,%eax
  801cd5:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801cd8:	75 2c                	jne    801d06 <smalloc+0x2fb>
				areaSize[bgin]= 0;
  801cda:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cdd:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801ce4:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  801ce8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ceb:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801cf2:	00 00 00 00 
				uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  801cf6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cf9:	05 00 00 08 00       	add    $0x80000,%eax
  801cfe:	c1 e0 0c             	shl    $0xc,%eax
  801d01:	a3 4c 40 90 00       	mov    %eax,0x90404c
			return NULL; }
  801d06:	b8 00 00 00 00       	mov    $0x0,%eax
  801d0b:	eb 03                	jmp    801d10 <smalloc+0x305>
	return (void*)address;
  801d0d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
 }
  801d10:	c9                   	leave  
  801d11:	c3                   	ret    

00801d12 <sget>:
//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName) {
  801d12:	55                   	push   %ebp
  801d13:	89 e5                	mov    %esp,%ebp
  801d15:	83 ec 58             	sub    $0x58,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d18:	e8 7c f8 ff ff       	call   801599 <uheap_init>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	//panic("sget() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  801d1d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801d21:	75 0a                	jne    801d2d <sget+0x1b>
  801d23:	b8 00 00 00 00       	mov    $0x0,%eax
  801d28:	e9 08 03 00 00       	jmp    802035 <sget+0x323>
	int size = 0;
  801d2d:	c7 45 b4 00 00 00 00 	movl   $0x0,-0x4c(%ebp)
	int32 objid = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801d34:	8b 45 08             	mov    0x8(%ebp),%eax
  801d37:	83 ec 04             	sub    $0x4,%esp
  801d3a:	8d 55 b4             	lea    -0x4c(%ebp),%edx
  801d3d:	52                   	push   %edx
  801d3e:	ff 75 0c             	pushl  0xc(%ebp)
  801d41:	50                   	push   %eax
  801d42:	e8 d0 06 00 00       	call   802417 <sys_get_share_info>
  801d47:	83 c4 10             	add    $0x10,%esp
  801d4a:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(objid < 0 || size <= 0) return NULL;
  801d4d:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  801d51:	78 07                	js     801d5a <sget+0x48>
  801d53:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  801d56:	85 c0                	test   %eax,%eax
  801d58:	7f 0a                	jg     801d64 <sget+0x52>
  801d5a:	b8 00 00 00 00       	mov    $0x0,%eax
  801d5f:	e9 d1 02 00 00       	jmp    802035 <sget+0x323>
	uint32 need = ROUNDUP((uint32)size, PAGE_SIZE) / PAGE_SIZE;
  801d64:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  801d6b:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  801d6e:	89 c2                	mov    %eax,%edx
  801d70:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801d73:	01 d0                	add    %edx,%eax
  801d75:	48                   	dec    %eax
  801d76:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801d79:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801d7c:	ba 00 00 00 00       	mov    $0x0,%edx
  801d81:	f7 75 d4             	divl   -0x2c(%ebp)
  801d84:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801d87:	29 d0                	sub    %edx,%eax
  801d89:	c1 e8 0c             	shr    $0xc,%eax
  801d8c:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801d8f:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801d94:	05 00 00 00 80       	add    $0x80000000,%eax
  801d99:	c1 e8 0c             	shr    $0xc,%eax
  801d9c:	89 45 c8             	mov    %eax,-0x38(%ebp)
	uint32 bgin = NO_AREA;
  801d9f:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  801da6:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gsize = 0;
  801dad:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  801db4:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < usPag) {
  801dbb:	eb 64                	jmp    801e21 <sget+0x10f>
		if (areaState[i]==AREA_FREE) {
  801dbd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dc0:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801dc7:	83 f8 02             	cmp    $0x2,%eax
  801dca:	75 48                	jne    801e14 <sget+0x102>
		if (areaSize[i]==need) {
  801dcc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dcf:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801dd6:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801dd9:	75 08                	jne    801de3 <sget+0xd1>
			bgin =i;
  801ddb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dde:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;}
  801de1:	eb 46                	jmp    801e29 <sget+0x117>
		if(areaSize[i] > need && areaSize[i] > gsize)  {
  801de3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801de6:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801ded:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801df0:	76 22                	jbe    801e14 <sget+0x102>
  801df2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801df5:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801dfc:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801dff:	76 13                	jbe    801e14 <sget+0x102>
			gindex = i;
  801e01:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e04:	89 45 f0             	mov    %eax,-0x10(%ebp)
			gsize = areaSize[i];}  }
  801e07:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e0a:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801e11:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i]; }
  801e14:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e17:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801e1e:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gsize = 0;
	uint32 i = 0;
	while (i < usPag) {
  801e21:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e24:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801e27:	72 94                	jb     801dbd <sget+0xab>
			break;}
		if(areaSize[i] > need && areaSize[i] > gsize)  {
			gindex = i;
			gsize = areaSize[i];}  }
		i += areaSize[i]; }
	if (bgin == NO_AREA && gindex != NO_AREA) {
  801e29:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801e2d:	75 36                	jne    801e65 <sget+0x153>
  801e2f:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801e33:	74 30                	je     801e65 <sget+0x153>
	 bgin = gindex;
  801e35:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e38:	89 45 f4             	mov    %eax,-0xc(%ebp)
	 areaSize[bgin + need] = gsize - need;
  801e3b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801e3e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801e41:	01 c2                	add    %eax,%edx
  801e43:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e46:	2b 45 cc             	sub    -0x34(%ebp),%eax
  801e49:	89 04 95 40 40 80 00 	mov    %eax,0x804040(,%edx,4)
	 areaState[bgin + need] = AREA_FREE;} else if(bgin== NO_AREA) {
  801e50:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801e53:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801e56:	01 d0                	add    %edx,%eax
  801e58:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801e5f:	02 00 00 00 
  801e63:	eb 46                	jmp    801eab <sget+0x199>
  801e65:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801e69:	75 40                	jne    801eab <sget+0x199>
		uint32 pagL = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  801e6b:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801e70:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801e75:	29 c2                	sub    %eax,%edx
  801e77:	89 d0                	mov    %edx,%eax
  801e79:	c1 e8 0c             	shr    $0xc,%eax
  801e7c:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		if (need > pagL)return NULL;
  801e7f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801e82:	3b 45 c4             	cmp    -0x3c(%ebp),%eax
  801e85:	76 0a                	jbe    801e91 <sget+0x17f>
  801e87:	b8 00 00 00 00       	mov    $0x0,%eax
  801e8c:	e9 a4 01 00 00       	jmp    802035 <sget+0x323>
		bgin = usPag;
  801e91:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801e94:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak += need * PAGE_SIZE;
  801e97:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801e9a:	c1 e0 0c             	shl    $0xc,%eax
  801e9d:	89 c2                	mov    %eax,%edx
  801e9f:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801ea4:	01 d0                	add    %edx,%eax
  801ea6:	a3 4c 40 90 00       	mov    %eax,0x90404c
	}
	areaSize[bgin] = need;
  801eab:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801eae:	8b 55 cc             	mov    -0x34(%ebp),%edx
  801eb1:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	areaState[bgin] = AREA_USED;
  801eb8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ebb:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  801ec2:	01 00 00 00 
	uint32 address = USER_HEAP_START + bgin * PAGE_SIZE;
  801ec6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ec9:	05 00 00 08 00       	add    $0x80000,%eax
  801ece:	c1 e0 0c             	shl    $0xc,%eax
  801ed1:	89 45 c0             	mov    %eax,-0x40(%ebp)
	int stat = sys_get_shared_object(objid, (void*)address);
  801ed4:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801ed7:	83 ec 08             	sub    $0x8,%esp
  801eda:	50                   	push   %eax
  801edb:	ff 75 d8             	pushl  -0x28(%ebp)
  801ede:	e8 52 05 00 00       	call   802435 <sys_get_shared_object>
  801ee3:	83 c4 10             	add    $0x10,%esp
  801ee6:	89 45 bc             	mov    %eax,-0x44(%ebp)
	if(stat< 0){
  801ee9:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  801eed:	0f 89 3f 01 00 00    	jns    802032 <sget+0x320>
		uint32 n = areaSize[bgin];
  801ef3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ef6:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801efd:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		areaState[bgin]=AREA_FREE;
  801f00:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f03:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801f0a:	02 00 00 00 
		usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801f0e:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801f13:	05 00 00 00 80       	add    $0x80000000,%eax
  801f18:	c1 e8 0c             	shr    $0xc,%eax
  801f1b:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 next = bgin+ n;
  801f1e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801f21:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801f24:	01 d0                	add    %edx,%eax
  801f26:	89 45 b8             	mov    %eax,-0x48(%ebp)
		if (next < usPag && areaState[next] == AREA_FREE) {
  801f29:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801f2c:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801f2f:	73 45                	jae    801f76 <sget+0x264>
  801f31:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801f34:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801f3b:	83 f8 02             	cmp    $0x2,%eax
  801f3e:	75 36                	jne    801f76 <sget+0x264>
		n += areaSize[next];
  801f40:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801f43:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801f4a:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[next] = 0;
  801f4d:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801f50:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801f57:	00 00 00 00 
			areaState[next] = AREA_NONE;
  801f5b:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801f5e:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801f65:	00 00 00 00 
			areaSize[bgin] = n;}
  801f69:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f6c:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801f6f:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
		uint32 pre = NO_AREA;
  801f76:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		uint32 scann = 0;
  801f7d:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
		while (scann < bgin){
  801f84:	eb 13                	jmp    801f99 <sget+0x287>
			 pre=scann;
  801f86:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f89:	89 45 e0             	mov    %eax,-0x20(%ebp)
			scann+=areaSize[scann];
  801f8c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f8f:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801f96:	01 45 dc             	add    %eax,-0x24(%ebp)
			areaSize[next] = 0;
			areaState[next] = AREA_NONE;
			areaSize[bgin] = n;}
		uint32 pre = NO_AREA;
		uint32 scann = 0;
		while (scann < bgin){
  801f99:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f9c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801f9f:	72 e5                	jb     801f86 <sget+0x274>
			 pre=scann;
			scann+=areaSize[scann];
		}
		if (pre != NO_AREA && areaState[pre] == AREA_FREE) {
  801fa1:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  801fa5:	74 4b                	je     801ff2 <sget+0x2e0>
  801fa7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801faa:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801fb1:	83 f8 02             	cmp    $0x2,%eax
  801fb4:	75 3c                	jne    801ff2 <sget+0x2e0>
			n += areaSize[pre];
  801fb6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fb9:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801fc0:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[bgin]=0;
  801fc3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fc6:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801fcd:	00 00 00 00 
			areaState[bgin]= AREA_NONE;
  801fd1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fd4:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801fdb:	00 00 00 00 
			areaSize[pre]=n;
  801fdf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fe2:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801fe5:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
			bgin = pre;}
  801fec:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fef:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if(bgin + n==usPag) {
  801ff2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801ff5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801ff8:	01 d0                	add    %edx,%eax
  801ffa:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801ffd:	75 2c                	jne    80202b <sget+0x319>
			areaSize[bgin] = 0;
  801fff:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802002:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  802009:	00 00 00 00 
			areaState[bgin] = AREA_NONE;
  80200d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802010:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  802017:	00 00 00 00 
			uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  80201b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80201e:	05 00 00 08 00       	add    $0x80000,%eax
  802023:	c1 e0 0c             	shl    $0xc,%eax
  802026:	a3 4c 40 90 00       	mov    %eax,0x90404c
		return NULL;
  80202b:	b8 00 00 00 00       	mov    $0x0,%eax
  802030:	eb 03                	jmp    802035 <sget+0x323>
	}
	    return (void*)address;
  802032:	8b 45 c0             	mov    -0x40(%ebp),%eax
}
  802035:	c9                   	leave  
  802036:	c3                   	ret    

00802037 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802037:	55                   	push   %ebp
  802038:	89 e5                	mov    %esp,%ebp
  80203a:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  80203d:	8b 45 08             	mov    0x8(%ebp),%eax
  802040:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va < USER_HEAP_START || va >= uheapPageAllocBreak || va % PAGE_SIZE != 0) panic("sfree = invalid address");
  802043:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802046:	85 c0                	test   %eax,%eax
  802048:	79 16                	jns    802060 <sfree+0x29>
  80204a:	a1 4c 40 90 00       	mov    0x90404c,%eax
  80204f:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  802052:	73 0c                	jae    802060 <sfree+0x29>
  802054:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802057:	25 ff 0f 00 00       	and    $0xfff,%eax
  80205c:	85 c0                	test   %eax,%eax
  80205e:	74 17                	je     802077 <sfree+0x40>
  802060:	83 ec 04             	sub    $0x4,%esp
  802063:	68 0b 3a 80 00       	push   $0x803a0b
  802068:	68 4e 01 00 00       	push   $0x14e
  80206d:	68 ff 39 80 00       	push   $0x8039ff
  802072:	e8 6f e3 ff ff       	call   8003e6 <_panic>
	uint32 start = (va - USER_HEAP_START) / PAGE_SIZE;
  802077:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80207a:	05 00 00 00 80       	add    $0x80000000,%eax
  80207f:	c1 e8 0c             	shr    $0xc,%eax
  802082:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (areaState[start] != AREA_USED) panic("sfree = invalid address");
  802085:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802088:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  80208f:	83 f8 01             	cmp    $0x1,%eax
  802092:	74 17                	je     8020ab <sfree+0x74>
  802094:	83 ec 04             	sub    $0x4,%esp
  802097:	68 0b 3a 80 00       	push   $0x803a0b
  80209c:	68 50 01 00 00       	push   $0x150
  8020a1:	68 ff 39 80 00       	push   $0x8039ff
  8020a6:	e8 3b e3 ff ff       	call   8003e6 <_panic>
	sys_delete_shared_object(0, virtual_address);
  8020ab:	83 ec 08             	sub    $0x8,%esp
  8020ae:	ff 75 08             	pushl  0x8(%ebp)
  8020b1:	6a 00                	push   $0x0
  8020b3:	e8 9a 03 00 00       	call   802452 <sys_delete_shared_object>
  8020b8:	83 c4 10             	add    $0x10,%esp
	uint32 n = areaSize[start];
  8020bb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020be:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8020c5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[start] = AREA_FREE;
  8020c8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020cb:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  8020d2:	02 00 00 00 
	uint32 usedPages = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  8020d6:	a1 4c 40 90 00       	mov    0x90404c,%eax
  8020db:	05 00 00 00 80       	add    $0x80000000,%eax
  8020e0:	c1 e8 0c             	shr    $0xc,%eax
  8020e3:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 next = start + n;
  8020e6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8020e9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020ec:	01 d0                	add    %edx,%eax
  8020ee:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (next < usedPages && areaState[next] == AREA_FREE) {
  8020f1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020f4:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8020f7:	73 45                	jae    80213e <sfree+0x107>
  8020f9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020fc:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  802103:	83 f8 02             	cmp    $0x2,%eax
  802106:	75 36                	jne    80213e <sfree+0x107>
			n += areaSize[next];
  802108:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80210b:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  802112:	01 45 f0             	add    %eax,-0x10(%ebp)
			areaSize[next] = 0;
  802115:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802118:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  80211f:	00 00 00 00 
			areaState[next] = AREA_NONE;
  802123:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802126:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  80212d:	00 00 00 00 
			areaSize[start] = n;
  802131:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802134:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802137:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	}
	uint32 prev = NO_AREA;
  80213e:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 k = 0;
  802145:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (k < start) {
  80214c:	eb 13                	jmp    802161 <sfree+0x12a>
		prev = k;
  80214e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802151:	89 45 ec             	mov    %eax,-0x14(%ebp)
		k += areaSize[k];
  802154:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802157:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  80215e:	01 45 e8             	add    %eax,-0x18(%ebp)
			areaState[next] = AREA_NONE;
			areaSize[start] = n;
	}
	uint32 prev = NO_AREA;
	uint32 k = 0;
	while (k < start) {
  802161:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802164:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802167:	72 e5                	jb     80214e <sfree+0x117>
		prev = k;
		k += areaSize[k];
	}
	if (prev != NO_AREA && areaState[prev] == AREA_FREE) {
  802169:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  80216d:	74 4b                	je     8021ba <sfree+0x183>
  80216f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802172:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  802179:	83 f8 02             	cmp    $0x2,%eax
  80217c:	75 3c                	jne    8021ba <sfree+0x183>
		n += areaSize[prev];
  80217e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802181:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  802188:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[start] = 0;
  80218b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80218e:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  802195:	00 00 00 00 
		areaState[start] = AREA_NONE;
  802199:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80219c:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  8021a3:	00 00 00 00 
		areaSize[prev] = n;
  8021a7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8021aa:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8021ad:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
		start = prev;
  8021b4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8021b7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}
	if (start + n == usedPages) {
  8021ba:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8021bd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021c0:	01 d0                	add    %edx,%eax
  8021c2:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8021c5:	75 2c                	jne    8021f3 <sfree+0x1bc>
		areaSize[start] = 0;
  8021c7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021ca:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  8021d1:	00 00 00 00 
		areaState[start] = AREA_NONE;
  8021d5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021d8:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  8021df:	00 00 00 00 
		uheapPageAllocBreak = USER_HEAP_START + start * PAGE_SIZE;
  8021e3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021e6:	05 00 00 08 00       	add    $0x80000,%eax
  8021eb:	c1 e0 0c             	shl    $0xc,%eax
  8021ee:	a3 4c 40 90 00       	mov    %eax,0x90404c
	}
}
  8021f3:	90                   	nop
  8021f4:	c9                   	leave  
  8021f5:	c3                   	ret    

008021f6 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8021f6:	55                   	push   %ebp
  8021f7:	89 e5                	mov    %esp,%ebp
  8021f9:	57                   	push   %edi
  8021fa:	56                   	push   %esi
  8021fb:	53                   	push   %ebx
  8021fc:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8021ff:	8b 45 08             	mov    0x8(%ebp),%eax
  802202:	8b 55 0c             	mov    0xc(%ebp),%edx
  802205:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802208:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80220b:	8b 7d 18             	mov    0x18(%ebp),%edi
  80220e:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802211:	cd 30                	int    $0x30
  802213:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802216:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802219:	83 c4 10             	add    $0x10,%esp
  80221c:	5b                   	pop    %ebx
  80221d:	5e                   	pop    %esi
  80221e:	5f                   	pop    %edi
  80221f:	5d                   	pop    %ebp
  802220:	c3                   	ret    

00802221 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802221:	55                   	push   %ebp
  802222:	89 e5                	mov    %esp,%ebp
  802224:	83 ec 04             	sub    $0x4,%esp
  802227:	8b 45 10             	mov    0x10(%ebp),%eax
  80222a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80222d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802230:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802234:	8b 45 08             	mov    0x8(%ebp),%eax
  802237:	6a 00                	push   $0x0
  802239:	51                   	push   %ecx
  80223a:	52                   	push   %edx
  80223b:	ff 75 0c             	pushl  0xc(%ebp)
  80223e:	50                   	push   %eax
  80223f:	6a 00                	push   $0x0
  802241:	e8 b0 ff ff ff       	call   8021f6 <syscall>
  802246:	83 c4 18             	add    $0x18,%esp
}
  802249:	90                   	nop
  80224a:	c9                   	leave  
  80224b:	c3                   	ret    

0080224c <sys_cgetc>:

int
sys_cgetc(void)
{
  80224c:	55                   	push   %ebp
  80224d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80224f:	6a 00                	push   $0x0
  802251:	6a 00                	push   $0x0
  802253:	6a 00                	push   $0x0
  802255:	6a 00                	push   $0x0
  802257:	6a 00                	push   $0x0
  802259:	6a 02                	push   $0x2
  80225b:	e8 96 ff ff ff       	call   8021f6 <syscall>
  802260:	83 c4 18             	add    $0x18,%esp
}
  802263:	c9                   	leave  
  802264:	c3                   	ret    

00802265 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802265:	55                   	push   %ebp
  802266:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802268:	6a 00                	push   $0x0
  80226a:	6a 00                	push   $0x0
  80226c:	6a 00                	push   $0x0
  80226e:	6a 00                	push   $0x0
  802270:	6a 00                	push   $0x0
  802272:	6a 03                	push   $0x3
  802274:	e8 7d ff ff ff       	call   8021f6 <syscall>
  802279:	83 c4 18             	add    $0x18,%esp
}
  80227c:	90                   	nop
  80227d:	c9                   	leave  
  80227e:	c3                   	ret    

0080227f <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80227f:	55                   	push   %ebp
  802280:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802282:	6a 00                	push   $0x0
  802284:	6a 00                	push   $0x0
  802286:	6a 00                	push   $0x0
  802288:	6a 00                	push   $0x0
  80228a:	6a 00                	push   $0x0
  80228c:	6a 04                	push   $0x4
  80228e:	e8 63 ff ff ff       	call   8021f6 <syscall>
  802293:	83 c4 18             	add    $0x18,%esp
}
  802296:	90                   	nop
  802297:	c9                   	leave  
  802298:	c3                   	ret    

00802299 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802299:	55                   	push   %ebp
  80229a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80229c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80229f:	8b 45 08             	mov    0x8(%ebp),%eax
  8022a2:	6a 00                	push   $0x0
  8022a4:	6a 00                	push   $0x0
  8022a6:	6a 00                	push   $0x0
  8022a8:	52                   	push   %edx
  8022a9:	50                   	push   %eax
  8022aa:	6a 08                	push   $0x8
  8022ac:	e8 45 ff ff ff       	call   8021f6 <syscall>
  8022b1:	83 c4 18             	add    $0x18,%esp
}
  8022b4:	c9                   	leave  
  8022b5:	c3                   	ret    

008022b6 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8022b6:	55                   	push   %ebp
  8022b7:	89 e5                	mov    %esp,%ebp
  8022b9:	56                   	push   %esi
  8022ba:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8022bb:	8b 75 18             	mov    0x18(%ebp),%esi
  8022be:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8022c1:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8022c4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8022ca:	56                   	push   %esi
  8022cb:	53                   	push   %ebx
  8022cc:	51                   	push   %ecx
  8022cd:	52                   	push   %edx
  8022ce:	50                   	push   %eax
  8022cf:	6a 09                	push   $0x9
  8022d1:	e8 20 ff ff ff       	call   8021f6 <syscall>
  8022d6:	83 c4 18             	add    $0x18,%esp
}
  8022d9:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8022dc:	5b                   	pop    %ebx
  8022dd:	5e                   	pop    %esi
  8022de:	5d                   	pop    %ebp
  8022df:	c3                   	ret    

008022e0 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8022e0:	55                   	push   %ebp
  8022e1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8022e3:	6a 00                	push   $0x0
  8022e5:	6a 00                	push   $0x0
  8022e7:	6a 00                	push   $0x0
  8022e9:	6a 00                	push   $0x0
  8022eb:	ff 75 08             	pushl  0x8(%ebp)
  8022ee:	6a 0a                	push   $0xa
  8022f0:	e8 01 ff ff ff       	call   8021f6 <syscall>
  8022f5:	83 c4 18             	add    $0x18,%esp
}
  8022f8:	c9                   	leave  
  8022f9:	c3                   	ret    

008022fa <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8022fa:	55                   	push   %ebp
  8022fb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8022fd:	6a 00                	push   $0x0
  8022ff:	6a 00                	push   $0x0
  802301:	6a 00                	push   $0x0
  802303:	ff 75 0c             	pushl  0xc(%ebp)
  802306:	ff 75 08             	pushl  0x8(%ebp)
  802309:	6a 0b                	push   $0xb
  80230b:	e8 e6 fe ff ff       	call   8021f6 <syscall>
  802310:	83 c4 18             	add    $0x18,%esp
}
  802313:	c9                   	leave  
  802314:	c3                   	ret    

00802315 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802315:	55                   	push   %ebp
  802316:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802318:	6a 00                	push   $0x0
  80231a:	6a 00                	push   $0x0
  80231c:	6a 00                	push   $0x0
  80231e:	6a 00                	push   $0x0
  802320:	6a 00                	push   $0x0
  802322:	6a 0c                	push   $0xc
  802324:	e8 cd fe ff ff       	call   8021f6 <syscall>
  802329:	83 c4 18             	add    $0x18,%esp
}
  80232c:	c9                   	leave  
  80232d:	c3                   	ret    

0080232e <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80232e:	55                   	push   %ebp
  80232f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802331:	6a 00                	push   $0x0
  802333:	6a 00                	push   $0x0
  802335:	6a 00                	push   $0x0
  802337:	6a 00                	push   $0x0
  802339:	6a 00                	push   $0x0
  80233b:	6a 0d                	push   $0xd
  80233d:	e8 b4 fe ff ff       	call   8021f6 <syscall>
  802342:	83 c4 18             	add    $0x18,%esp
}
  802345:	c9                   	leave  
  802346:	c3                   	ret    

00802347 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802347:	55                   	push   %ebp
  802348:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80234a:	6a 00                	push   $0x0
  80234c:	6a 00                	push   $0x0
  80234e:	6a 00                	push   $0x0
  802350:	6a 00                	push   $0x0
  802352:	6a 00                	push   $0x0
  802354:	6a 0e                	push   $0xe
  802356:	e8 9b fe ff ff       	call   8021f6 <syscall>
  80235b:	83 c4 18             	add    $0x18,%esp
}
  80235e:	c9                   	leave  
  80235f:	c3                   	ret    

00802360 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802360:	55                   	push   %ebp
  802361:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802363:	6a 00                	push   $0x0
  802365:	6a 00                	push   $0x0
  802367:	6a 00                	push   $0x0
  802369:	6a 00                	push   $0x0
  80236b:	6a 00                	push   $0x0
  80236d:	6a 0f                	push   $0xf
  80236f:	e8 82 fe ff ff       	call   8021f6 <syscall>
  802374:	83 c4 18             	add    $0x18,%esp
}
  802377:	c9                   	leave  
  802378:	c3                   	ret    

00802379 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802379:	55                   	push   %ebp
  80237a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80237c:	6a 00                	push   $0x0
  80237e:	6a 00                	push   $0x0
  802380:	6a 00                	push   $0x0
  802382:	6a 00                	push   $0x0
  802384:	ff 75 08             	pushl  0x8(%ebp)
  802387:	6a 10                	push   $0x10
  802389:	e8 68 fe ff ff       	call   8021f6 <syscall>
  80238e:	83 c4 18             	add    $0x18,%esp
}
  802391:	c9                   	leave  
  802392:	c3                   	ret    

00802393 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802393:	55                   	push   %ebp
  802394:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802396:	6a 00                	push   $0x0
  802398:	6a 00                	push   $0x0
  80239a:	6a 00                	push   $0x0
  80239c:	6a 00                	push   $0x0
  80239e:	6a 00                	push   $0x0
  8023a0:	6a 11                	push   $0x11
  8023a2:	e8 4f fe ff ff       	call   8021f6 <syscall>
  8023a7:	83 c4 18             	add    $0x18,%esp
}
  8023aa:	90                   	nop
  8023ab:	c9                   	leave  
  8023ac:	c3                   	ret    

008023ad <sys_cputc>:

void
sys_cputc(const char c)
{
  8023ad:	55                   	push   %ebp
  8023ae:	89 e5                	mov    %esp,%ebp
  8023b0:	83 ec 04             	sub    $0x4,%esp
  8023b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8023b6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8023b9:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8023bd:	6a 00                	push   $0x0
  8023bf:	6a 00                	push   $0x0
  8023c1:	6a 00                	push   $0x0
  8023c3:	6a 00                	push   $0x0
  8023c5:	50                   	push   %eax
  8023c6:	6a 01                	push   $0x1
  8023c8:	e8 29 fe ff ff       	call   8021f6 <syscall>
  8023cd:	83 c4 18             	add    $0x18,%esp
}
  8023d0:	90                   	nop
  8023d1:	c9                   	leave  
  8023d2:	c3                   	ret    

008023d3 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8023d3:	55                   	push   %ebp
  8023d4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8023d6:	6a 00                	push   $0x0
  8023d8:	6a 00                	push   $0x0
  8023da:	6a 00                	push   $0x0
  8023dc:	6a 00                	push   $0x0
  8023de:	6a 00                	push   $0x0
  8023e0:	6a 14                	push   $0x14
  8023e2:	e8 0f fe ff ff       	call   8021f6 <syscall>
  8023e7:	83 c4 18             	add    $0x18,%esp
}
  8023ea:	90                   	nop
  8023eb:	c9                   	leave  
  8023ec:	c3                   	ret    

008023ed <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8023ed:	55                   	push   %ebp
  8023ee:	89 e5                	mov    %esp,%ebp
  8023f0:	83 ec 04             	sub    $0x4,%esp
  8023f3:	8b 45 10             	mov    0x10(%ebp),%eax
  8023f6:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8023f9:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8023fc:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802400:	8b 45 08             	mov    0x8(%ebp),%eax
  802403:	6a 00                	push   $0x0
  802405:	51                   	push   %ecx
  802406:	52                   	push   %edx
  802407:	ff 75 0c             	pushl  0xc(%ebp)
  80240a:	50                   	push   %eax
  80240b:	6a 15                	push   $0x15
  80240d:	e8 e4 fd ff ff       	call   8021f6 <syscall>
  802412:	83 c4 18             	add    $0x18,%esp
}
  802415:	c9                   	leave  
  802416:	c3                   	ret    

00802417 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802417:	55                   	push   %ebp
  802418:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80241a:	8b 55 10             	mov    0x10(%ebp),%edx
  80241d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802420:	6a 00                	push   $0x0
  802422:	6a 00                	push   $0x0
  802424:	52                   	push   %edx
  802425:	50                   	push   %eax
  802426:	ff 75 08             	pushl  0x8(%ebp)
  802429:	6a 16                	push   $0x16
  80242b:	e8 c6 fd ff ff       	call   8021f6 <syscall>
  802430:	83 c4 18             	add    $0x18,%esp
}
  802433:	c9                   	leave  
  802434:	c3                   	ret    

00802435 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802435:	55                   	push   %ebp
  802436:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802438:	8b 55 0c             	mov    0xc(%ebp),%edx
  80243b:	8b 45 08             	mov    0x8(%ebp),%eax
  80243e:	6a 00                	push   $0x0
  802440:	6a 00                	push   $0x0
  802442:	6a 00                	push   $0x0
  802444:	52                   	push   %edx
  802445:	50                   	push   %eax
  802446:	6a 17                	push   $0x17
  802448:	e8 a9 fd ff ff       	call   8021f6 <syscall>
  80244d:	83 c4 18             	add    $0x18,%esp
}
  802450:	c9                   	leave  
  802451:	c3                   	ret    

00802452 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802452:	55                   	push   %ebp
  802453:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802455:	8b 55 0c             	mov    0xc(%ebp),%edx
  802458:	8b 45 08             	mov    0x8(%ebp),%eax
  80245b:	6a 00                	push   $0x0
  80245d:	6a 00                	push   $0x0
  80245f:	6a 00                	push   $0x0
  802461:	52                   	push   %edx
  802462:	50                   	push   %eax
  802463:	6a 18                	push   $0x18
  802465:	e8 8c fd ff ff       	call   8021f6 <syscall>
  80246a:	83 c4 18             	add    $0x18,%esp
}
  80246d:	c9                   	leave  
  80246e:	c3                   	ret    

0080246f <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80246f:	55                   	push   %ebp
  802470:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802472:	8b 45 08             	mov    0x8(%ebp),%eax
  802475:	6a 00                	push   $0x0
  802477:	ff 75 14             	pushl  0x14(%ebp)
  80247a:	ff 75 10             	pushl  0x10(%ebp)
  80247d:	ff 75 0c             	pushl  0xc(%ebp)
  802480:	50                   	push   %eax
  802481:	6a 19                	push   $0x19
  802483:	e8 6e fd ff ff       	call   8021f6 <syscall>
  802488:	83 c4 18             	add    $0x18,%esp
}
  80248b:	c9                   	leave  
  80248c:	c3                   	ret    

0080248d <sys_run_env>:

void sys_run_env(int32 envId)
{
  80248d:	55                   	push   %ebp
  80248e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802490:	8b 45 08             	mov    0x8(%ebp),%eax
  802493:	6a 00                	push   $0x0
  802495:	6a 00                	push   $0x0
  802497:	6a 00                	push   $0x0
  802499:	6a 00                	push   $0x0
  80249b:	50                   	push   %eax
  80249c:	6a 1a                	push   $0x1a
  80249e:	e8 53 fd ff ff       	call   8021f6 <syscall>
  8024a3:	83 c4 18             	add    $0x18,%esp
}
  8024a6:	90                   	nop
  8024a7:	c9                   	leave  
  8024a8:	c3                   	ret    

008024a9 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8024a9:	55                   	push   %ebp
  8024aa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8024ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8024af:	6a 00                	push   $0x0
  8024b1:	6a 00                	push   $0x0
  8024b3:	6a 00                	push   $0x0
  8024b5:	6a 00                	push   $0x0
  8024b7:	50                   	push   %eax
  8024b8:	6a 1b                	push   $0x1b
  8024ba:	e8 37 fd ff ff       	call   8021f6 <syscall>
  8024bf:	83 c4 18             	add    $0x18,%esp
}
  8024c2:	c9                   	leave  
  8024c3:	c3                   	ret    

008024c4 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8024c4:	55                   	push   %ebp
  8024c5:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8024c7:	6a 00                	push   $0x0
  8024c9:	6a 00                	push   $0x0
  8024cb:	6a 00                	push   $0x0
  8024cd:	6a 00                	push   $0x0
  8024cf:	6a 00                	push   $0x0
  8024d1:	6a 05                	push   $0x5
  8024d3:	e8 1e fd ff ff       	call   8021f6 <syscall>
  8024d8:	83 c4 18             	add    $0x18,%esp
}
  8024db:	c9                   	leave  
  8024dc:	c3                   	ret    

008024dd <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8024dd:	55                   	push   %ebp
  8024de:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8024e0:	6a 00                	push   $0x0
  8024e2:	6a 00                	push   $0x0
  8024e4:	6a 00                	push   $0x0
  8024e6:	6a 00                	push   $0x0
  8024e8:	6a 00                	push   $0x0
  8024ea:	6a 06                	push   $0x6
  8024ec:	e8 05 fd ff ff       	call   8021f6 <syscall>
  8024f1:	83 c4 18             	add    $0x18,%esp
}
  8024f4:	c9                   	leave  
  8024f5:	c3                   	ret    

008024f6 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8024f6:	55                   	push   %ebp
  8024f7:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8024f9:	6a 00                	push   $0x0
  8024fb:	6a 00                	push   $0x0
  8024fd:	6a 00                	push   $0x0
  8024ff:	6a 00                	push   $0x0
  802501:	6a 00                	push   $0x0
  802503:	6a 07                	push   $0x7
  802505:	e8 ec fc ff ff       	call   8021f6 <syscall>
  80250a:	83 c4 18             	add    $0x18,%esp
}
  80250d:	c9                   	leave  
  80250e:	c3                   	ret    

0080250f <sys_exit_env>:


void sys_exit_env(void)
{
  80250f:	55                   	push   %ebp
  802510:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802512:	6a 00                	push   $0x0
  802514:	6a 00                	push   $0x0
  802516:	6a 00                	push   $0x0
  802518:	6a 00                	push   $0x0
  80251a:	6a 00                	push   $0x0
  80251c:	6a 1c                	push   $0x1c
  80251e:	e8 d3 fc ff ff       	call   8021f6 <syscall>
  802523:	83 c4 18             	add    $0x18,%esp
}
  802526:	90                   	nop
  802527:	c9                   	leave  
  802528:	c3                   	ret    

00802529 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802529:	55                   	push   %ebp
  80252a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80252c:	6a 00                	push   $0x0
  80252e:	6a 00                	push   $0x0
  802530:	ff 75 10             	pushl  0x10(%ebp)
  802533:	ff 75 0c             	pushl  0xc(%ebp)
  802536:	ff 75 08             	pushl  0x8(%ebp)
  802539:	6a 13                	push   $0x13
  80253b:	e8 b6 fc ff ff       	call   8021f6 <syscall>
  802540:	83 c4 18             	add    $0x18,%esp
	return ;
  802543:	90                   	nop
}
  802544:	c9                   	leave  
  802545:	c3                   	ret    

00802546 <sys_rcr2>:
uint32 sys_rcr2()
{
  802546:	55                   	push   %ebp
  802547:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802549:	6a 00                	push   $0x0
  80254b:	6a 00                	push   $0x0
  80254d:	6a 00                	push   $0x0
  80254f:	6a 00                	push   $0x0
  802551:	6a 00                	push   $0x0
  802553:	6a 1e                	push   $0x1e
  802555:	e8 9c fc ff ff       	call   8021f6 <syscall>
  80255a:	83 c4 18             	add    $0x18,%esp
}
  80255d:	c9                   	leave  
  80255e:	c3                   	ret    

0080255f <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80255f:	55                   	push   %ebp
  802560:	89 e5                	mov    %esp,%ebp
  802562:	83 ec 04             	sub    $0x4,%esp
  802565:	8b 45 08             	mov    0x8(%ebp),%eax
  802568:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80256b:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80256f:	6a 00                	push   $0x0
  802571:	6a 00                	push   $0x0
  802573:	6a 00                	push   $0x0
  802575:	6a 00                	push   $0x0
  802577:	50                   	push   %eax
  802578:	6a 1f                	push   $0x1f
  80257a:	e8 77 fc ff ff       	call   8021f6 <syscall>
  80257f:	83 c4 18             	add    $0x18,%esp
	return ;
  802582:	90                   	nop
}
  802583:	c9                   	leave  
  802584:	c3                   	ret    

00802585 <rsttst>:
void rsttst()
{
  802585:	55                   	push   %ebp
  802586:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802588:	6a 00                	push   $0x0
  80258a:	6a 00                	push   $0x0
  80258c:	6a 00                	push   $0x0
  80258e:	6a 00                	push   $0x0
  802590:	6a 00                	push   $0x0
  802592:	6a 21                	push   $0x21
  802594:	e8 5d fc ff ff       	call   8021f6 <syscall>
  802599:	83 c4 18             	add    $0x18,%esp
	return ;
  80259c:	90                   	nop
}
  80259d:	c9                   	leave  
  80259e:	c3                   	ret    

0080259f <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80259f:	55                   	push   %ebp
  8025a0:	89 e5                	mov    %esp,%ebp
  8025a2:	83 ec 04             	sub    $0x4,%esp
  8025a5:	8b 45 14             	mov    0x14(%ebp),%eax
  8025a8:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8025ab:	8b 55 18             	mov    0x18(%ebp),%edx
  8025ae:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8025b2:	52                   	push   %edx
  8025b3:	50                   	push   %eax
  8025b4:	ff 75 10             	pushl  0x10(%ebp)
  8025b7:	ff 75 0c             	pushl  0xc(%ebp)
  8025ba:	ff 75 08             	pushl  0x8(%ebp)
  8025bd:	6a 20                	push   $0x20
  8025bf:	e8 32 fc ff ff       	call   8021f6 <syscall>
  8025c4:	83 c4 18             	add    $0x18,%esp
	return ;
  8025c7:	90                   	nop
}
  8025c8:	c9                   	leave  
  8025c9:	c3                   	ret    

008025ca <chktst>:
void chktst(uint32 n)
{
  8025ca:	55                   	push   %ebp
  8025cb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8025cd:	6a 00                	push   $0x0
  8025cf:	6a 00                	push   $0x0
  8025d1:	6a 00                	push   $0x0
  8025d3:	6a 00                	push   $0x0
  8025d5:	ff 75 08             	pushl  0x8(%ebp)
  8025d8:	6a 22                	push   $0x22
  8025da:	e8 17 fc ff ff       	call   8021f6 <syscall>
  8025df:	83 c4 18             	add    $0x18,%esp
	return ;
  8025e2:	90                   	nop
}
  8025e3:	c9                   	leave  
  8025e4:	c3                   	ret    

008025e5 <inctst>:

void inctst()
{
  8025e5:	55                   	push   %ebp
  8025e6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8025e8:	6a 00                	push   $0x0
  8025ea:	6a 00                	push   $0x0
  8025ec:	6a 00                	push   $0x0
  8025ee:	6a 00                	push   $0x0
  8025f0:	6a 00                	push   $0x0
  8025f2:	6a 23                	push   $0x23
  8025f4:	e8 fd fb ff ff       	call   8021f6 <syscall>
  8025f9:	83 c4 18             	add    $0x18,%esp
	return ;
  8025fc:	90                   	nop
}
  8025fd:	c9                   	leave  
  8025fe:	c3                   	ret    

008025ff <gettst>:
uint32 gettst()
{
  8025ff:	55                   	push   %ebp
  802600:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802602:	6a 00                	push   $0x0
  802604:	6a 00                	push   $0x0
  802606:	6a 00                	push   $0x0
  802608:	6a 00                	push   $0x0
  80260a:	6a 00                	push   $0x0
  80260c:	6a 24                	push   $0x24
  80260e:	e8 e3 fb ff ff       	call   8021f6 <syscall>
  802613:	83 c4 18             	add    $0x18,%esp
}
  802616:	c9                   	leave  
  802617:	c3                   	ret    

00802618 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802618:	55                   	push   %ebp
  802619:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80261b:	6a 00                	push   $0x0
  80261d:	6a 00                	push   $0x0
  80261f:	6a 00                	push   $0x0
  802621:	6a 00                	push   $0x0
  802623:	6a 00                	push   $0x0
  802625:	6a 25                	push   $0x25
  802627:	e8 ca fb ff ff       	call   8021f6 <syscall>
  80262c:	83 c4 18             	add    $0x18,%esp
  80262f:	a3 48 40 90 00       	mov    %eax,0x904048
	return uheapPlaceStrategy ;
  802634:	a1 48 40 90 00       	mov    0x904048,%eax
}
  802639:	c9                   	leave  
  80263a:	c3                   	ret    

0080263b <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80263b:	55                   	push   %ebp
  80263c:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80263e:	8b 45 08             	mov    0x8(%ebp),%eax
  802641:	a3 48 40 90 00       	mov    %eax,0x904048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802646:	6a 00                	push   $0x0
  802648:	6a 00                	push   $0x0
  80264a:	6a 00                	push   $0x0
  80264c:	6a 00                	push   $0x0
  80264e:	ff 75 08             	pushl  0x8(%ebp)
  802651:	6a 26                	push   $0x26
  802653:	e8 9e fb ff ff       	call   8021f6 <syscall>
  802658:	83 c4 18             	add    $0x18,%esp
	return ;
  80265b:	90                   	nop
}
  80265c:	c9                   	leave  
  80265d:	c3                   	ret    

0080265e <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80265e:	55                   	push   %ebp
  80265f:	89 e5                	mov    %esp,%ebp
  802661:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802662:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802665:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802668:	8b 55 0c             	mov    0xc(%ebp),%edx
  80266b:	8b 45 08             	mov    0x8(%ebp),%eax
  80266e:	6a 00                	push   $0x0
  802670:	53                   	push   %ebx
  802671:	51                   	push   %ecx
  802672:	52                   	push   %edx
  802673:	50                   	push   %eax
  802674:	6a 27                	push   $0x27
  802676:	e8 7b fb ff ff       	call   8021f6 <syscall>
  80267b:	83 c4 18             	add    $0x18,%esp
}
  80267e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802681:	c9                   	leave  
  802682:	c3                   	ret    

00802683 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802683:	55                   	push   %ebp
  802684:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802686:	8b 55 0c             	mov    0xc(%ebp),%edx
  802689:	8b 45 08             	mov    0x8(%ebp),%eax
  80268c:	6a 00                	push   $0x0
  80268e:	6a 00                	push   $0x0
  802690:	6a 00                	push   $0x0
  802692:	52                   	push   %edx
  802693:	50                   	push   %eax
  802694:	6a 28                	push   $0x28
  802696:	e8 5b fb ff ff       	call   8021f6 <syscall>
  80269b:	83 c4 18             	add    $0x18,%esp
}
  80269e:	c9                   	leave  
  80269f:	c3                   	ret    

008026a0 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8026a0:	55                   	push   %ebp
  8026a1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8026a3:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8026a6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8026ac:	6a 00                	push   $0x0
  8026ae:	51                   	push   %ecx
  8026af:	ff 75 10             	pushl  0x10(%ebp)
  8026b2:	52                   	push   %edx
  8026b3:	50                   	push   %eax
  8026b4:	6a 29                	push   $0x29
  8026b6:	e8 3b fb ff ff       	call   8021f6 <syscall>
  8026bb:	83 c4 18             	add    $0x18,%esp
}
  8026be:	c9                   	leave  
  8026bf:	c3                   	ret    

008026c0 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8026c0:	55                   	push   %ebp
  8026c1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8026c3:	6a 00                	push   $0x0
  8026c5:	6a 00                	push   $0x0
  8026c7:	ff 75 10             	pushl  0x10(%ebp)
  8026ca:	ff 75 0c             	pushl  0xc(%ebp)
  8026cd:	ff 75 08             	pushl  0x8(%ebp)
  8026d0:	6a 12                	push   $0x12
  8026d2:	e8 1f fb ff ff       	call   8021f6 <syscall>
  8026d7:	83 c4 18             	add    $0x18,%esp
	return ;
  8026da:	90                   	nop
}
  8026db:	c9                   	leave  
  8026dc:	c3                   	ret    

008026dd <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8026dd:	55                   	push   %ebp
  8026de:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8026e0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8026e6:	6a 00                	push   $0x0
  8026e8:	6a 00                	push   $0x0
  8026ea:	6a 00                	push   $0x0
  8026ec:	52                   	push   %edx
  8026ed:	50                   	push   %eax
  8026ee:	6a 2a                	push   $0x2a
  8026f0:	e8 01 fb ff ff       	call   8021f6 <syscall>
  8026f5:	83 c4 18             	add    $0x18,%esp
	return;
  8026f8:	90                   	nop
}
  8026f9:	c9                   	leave  
  8026fa:	c3                   	ret    

008026fb <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8026fb:	55                   	push   %ebp
  8026fc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8026fe:	6a 00                	push   $0x0
  802700:	6a 00                	push   $0x0
  802702:	6a 00                	push   $0x0
  802704:	6a 00                	push   $0x0
  802706:	6a 00                	push   $0x0
  802708:	6a 2b                	push   $0x2b
  80270a:	e8 e7 fa ff ff       	call   8021f6 <syscall>
  80270f:	83 c4 18             	add    $0x18,%esp
}
  802712:	c9                   	leave  
  802713:	c3                   	ret    

00802714 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802714:	55                   	push   %ebp
  802715:	89 e5                	mov    %esp,%ebp
  802717:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80271a:	83 ec 04             	sub    $0x4,%esp
  80271d:	68 23 3a 80 00       	push   $0x803a23
  802722:	68 0a 01 00 00       	push   $0x10a
  802727:	68 33 3a 80 00       	push   $0x803a33
  80272c:	e8 b5 dc ff ff       	call   8003e6 <_panic>

00802731 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802731:	55                   	push   %ebp
  802732:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802734:	6a 00                	push   $0x0
  802736:	6a 00                	push   $0x0
  802738:	6a 00                	push   $0x0
  80273a:	ff 75 0c             	pushl  0xc(%ebp)
  80273d:	ff 75 08             	pushl  0x8(%ebp)
  802740:	6a 33                	push   $0x33
  802742:	e8 af fa ff ff       	call   8021f6 <syscall>
  802747:	83 c4 18             	add    $0x18,%esp
	return;
  80274a:	90                   	nop
}
  80274b:	c9                   	leave  
  80274c:	c3                   	ret    

0080274d <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80274d:	55                   	push   %ebp
  80274e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802750:	6a 00                	push   $0x0
  802752:	6a 00                	push   $0x0
  802754:	6a 00                	push   $0x0
  802756:	ff 75 0c             	pushl  0xc(%ebp)
  802759:	ff 75 08             	pushl  0x8(%ebp)
  80275c:	6a 34                	push   $0x34
  80275e:	e8 93 fa ff ff       	call   8021f6 <syscall>
  802763:	83 c4 18             	add    $0x18,%esp
	return ;
  802766:	90                   	nop
}
  802767:	c9                   	leave  
  802768:	c3                   	ret    

00802769 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802769:	55                   	push   %ebp
  80276a:	89 e5                	mov    %esp,%ebp
  80276c:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80276f:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802776:	eb 36                	jmp    8027ae <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802778:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80277b:	c1 e0 04             	shl    $0x4,%eax
  80277e:	05 60 40 90 00       	add    $0x904060,%eax
  802783:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802789:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80278c:	c1 e0 04             	shl    $0x4,%eax
  80278f:	05 64 40 90 00       	add    $0x904064,%eax
  802794:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80279a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80279d:	c1 e0 04             	shl    $0x4,%eax
  8027a0:	05 6c 40 90 00       	add    $0x90406c,%eax
  8027a5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8027ab:	ff 45 fc             	incl   -0x4(%ebp)
  8027ae:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8027b2:	7e c4                	jle    802778 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8027b4:	90                   	nop
  8027b5:	c9                   	leave  
  8027b6:	c3                   	ret    

008027b7 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8027b7:	55                   	push   %ebp
  8027b8:	89 e5                	mov    %esp,%ebp
  8027ba:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8027bd:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8027c4:	eb 24                	jmp    8027ea <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8027c6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027c9:	c1 e0 04             	shl    $0x4,%eax
  8027cc:	05 6c 40 90 00       	add    $0x90406c,%eax
  8027d1:	8b 00                	mov    (%eax),%eax
  8027d3:	83 ec 04             	sub    $0x4,%esp
  8027d6:	50                   	push   %eax
  8027d7:	ff 75 f4             	pushl  -0xc(%ebp)
  8027da:	68 44 3a 80 00       	push   $0x803a44
  8027df:	e8 d0 de ff ff       	call   8006b4 <cprintf>
  8027e4:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8027e7:	ff 45 f4             	incl   -0xc(%ebp)
  8027ea:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8027ee:	7e d6                	jle    8027c6 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8027f0:	90                   	nop
  8027f1:	c9                   	leave  
  8027f2:	c3                   	ret    

008027f3 <get_block_size>:
//============================ REQUIRED FUNCTIONS ==================================//
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va) {
  8027f3:	55                   	push   %ebp
  8027f4:	89 e5                	mov    %esp,%ebp
  8027f6:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	//panic("get_block_size() not implemented");
    if (va == NULL) return 0;
  8027f9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8027fd:	75 07                	jne    802806 <get_block_size+0x13>
  8027ff:	b8 00 00 00 00       	mov    $0x0,%eax
  802804:	eb 1c                	jmp    802822 <get_block_size+0x2f>
    struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  802806:	8b 45 08             	mov    0x8(%ebp),%eax
  802809:	83 e8 0a             	sub    $0xa,%eax
  80280c:	89 45 fc             	mov    %eax,-0x4(%ebp)
    return BLOCK_SIZE(block->level);
  80280f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802812:	8a 00                	mov    (%eax),%al
  802814:	0f b6 c0             	movzbl %al,%eax
  802817:	ba 01 00 00 00       	mov    $0x1,%edx
  80281c:	88 c1                	mov    %al,%cl
  80281e:	d3 e2                	shl    %cl,%edx
  802820:	89 d0                	mov    %edx,%eax
}
  802822:	c9                   	leave  
  802823:	c3                   	ret    

00802824 <alloc_block>:

//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize) {
  802824:	55                   	push   %ebp
  802825:	89 e5                	mov    %esp,%ebp
  802827:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
  80282a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80282e:	74 09                	je     802839 <alloc_block+0x15>
  802830:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  802837:	76 0a                	jbe    802843 <alloc_block+0x1f>
  802839:	b8 00 00 00 00       	mov    $0x0,%eax
  80283e:	e9 45 03 00 00       	jmp    802b88 <alloc_block+0x364>
	uint32 totalSize =requiredSize +META_DATA_SIZE;
  802843:	8b 45 08             	mov    0x8(%ebp),%eax
  802846:	83 c0 0a             	add    $0xa,%eax
  802849:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  80284c:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
  802850:	eb 1b                	jmp    80286d <alloc_block+0x49>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  802852:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  802856:	ba 01 00 00 00       	mov    $0x1,%edx
  80285b:	88 c1                	mov    %al,%cl
  80285d:	d3 e2                	shl    %cl,%edx
  80285f:	89 d0                	mov    %edx,%eax
  802861:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802864:	73 0f                	jae    802875 <alloc_block+0x51>
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
	uint32 totalSize =requiredSize +META_DATA_SIZE;
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  802866:	8a 45 f7             	mov    -0x9(%ebp),%al
  802869:	40                   	inc    %eax
  80286a:	88 45 f7             	mov    %al,-0x9(%ebp)
  80286d:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  802871:	76 df                	jbe    802852 <alloc_block+0x2e>
  802873:	eb 01                	jmp    802876 <alloc_block+0x52>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  802875:	90                   	nop
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
  802876:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  80287a:	76 0a                	jbe    802886 <alloc_block+0x62>
  80287c:	b8 00 00 00 00       	mov    $0x0,%eax
  802881:	e9 02 03 00 00       	jmp    802b88 <alloc_block+0x364>
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  802886:	8a 45 f7             	mov    -0x9(%ebp),%al
  802889:	88 45 f6             	mov    %al,-0xa(%ebp)
  80288c:	eb 19                	jmp    8028a7 <alloc_block+0x83>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  80288e:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802892:	c1 e0 04             	shl    $0x4,%eax
  802895:	05 60 40 90 00       	add    $0x904060,%eax
  80289a:	8b 00                	mov    (%eax),%eax
  80289c:	85 c0                	test   %eax,%eax
  80289e:	75 0f                	jne    8028af <alloc_block+0x8b>
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  8028a0:	8a 45 f6             	mov    -0xa(%ebp),%al
  8028a3:	40                   	inc    %eax
  8028a4:	88 45 f6             	mov    %al,-0xa(%ebp)
  8028a7:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  8028ab:	76 e1                	jbe    80288e <alloc_block+0x6a>
  8028ad:	eb 01                	jmp    8028b0 <alloc_block+0x8c>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  8028af:	90                   	nop

	if (foundLevel >BUDDY_UPPER_LEVEL) {
  8028b0:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  8028b4:	0f 86 0b 01 00 00    	jbe    8029c5 <alloc_block+0x1a1>
		void *page =create_buddy_space();
  8028ba:	e8 19 ed ff ff       	call   8015d8 <create_buddy_space>
  8028bf:	89 45 e8             	mov    %eax,-0x18(%ebp)

	    if (page ==NULL) return NULL;
  8028c2:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8028c6:	75 0a                	jne    8028d2 <alloc_block+0xae>
  8028c8:	b8 00 00 00 00       	mov    $0x0,%eax
  8028cd:	e9 b6 02 00 00       	jmp    802b88 <alloc_block+0x364>

	    struct BlockMetaData *left =(struct BlockMetaData *)page;
  8028d2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028d5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8*)page+BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  8028d8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028db:	05 00 08 00 00       	add    $0x800,%eax
  8028e0:	89 45 e0             	mov    %eax,-0x20(%ebp)
	    left->level =BUDDY_UPPER_LEVEL;
  8028e3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028e6:	c6 00 0b             	movb   $0xb,(%eax)
	    left->is_free =1;
  8028e9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028ec:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =BUDDY_UPPER_LEVEL;
  8028f0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8028f3:	c6 00 0b             	movb   $0xb,(%eax)
	    right->is_free =1;
  8028f6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8028f9:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],left);
  8028fd:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802901:	75 14                	jne    802917 <alloc_block+0xf3>
  802903:	83 ec 04             	sub    $0x4,%esp
  802906:	68 54 3a 80 00       	push   $0x803a54
  80290b:	6a 55                	push   $0x55
  80290d:	68 77 3a 80 00       	push   $0x803a77
  802912:	e8 cf da ff ff       	call   8003e6 <_panic>
  802917:	8b 15 10 41 90 00    	mov    0x904110,%edx
  80291d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802920:	89 50 02             	mov    %edx,0x2(%eax)
  802923:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802926:	8b 40 02             	mov    0x2(%eax),%eax
  802929:	85 c0                	test   %eax,%eax
  80292b:	74 0d                	je     80293a <alloc_block+0x116>
  80292d:	a1 10 41 90 00       	mov    0x904110,%eax
  802932:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802935:	89 50 06             	mov    %edx,0x6(%eax)
  802938:	eb 08                	jmp    802942 <alloc_block+0x11e>
  80293a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80293d:	a3 14 41 90 00       	mov    %eax,0x904114
  802942:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802945:	a3 10 41 90 00       	mov    %eax,0x904110
  80294a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80294d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802954:	a1 1c 41 90 00       	mov    0x90411c,%eax
  802959:	40                   	inc    %eax
  80295a:	a3 1c 41 90 00       	mov    %eax,0x90411c
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
  80295f:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802963:	75 14                	jne    802979 <alloc_block+0x155>
  802965:	83 ec 04             	sub    $0x4,%esp
  802968:	68 54 3a 80 00       	push   $0x803a54
  80296d:	6a 56                	push   $0x56
  80296f:	68 77 3a 80 00       	push   $0x803a77
  802974:	e8 6d da ff ff       	call   8003e6 <_panic>
  802979:	8b 15 10 41 90 00    	mov    0x904110,%edx
  80297f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802982:	89 50 02             	mov    %edx,0x2(%eax)
  802985:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802988:	8b 40 02             	mov    0x2(%eax),%eax
  80298b:	85 c0                	test   %eax,%eax
  80298d:	74 0d                	je     80299c <alloc_block+0x178>
  80298f:	a1 10 41 90 00       	mov    0x904110,%eax
  802994:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802997:	89 50 06             	mov    %edx,0x6(%eax)
  80299a:	eb 08                	jmp    8029a4 <alloc_block+0x180>
  80299c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80299f:	a3 14 41 90 00       	mov    %eax,0x904114
  8029a4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8029a7:	a3 10 41 90 00       	mov    %eax,0x904110
  8029ac:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8029af:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8029b6:	a1 1c 41 90 00       	mov    0x90411c,%eax
  8029bb:	40                   	inc    %eax
  8029bc:	a3 1c 41 90 00       	mov    %eax,0x90411c
	    foundLevel =BUDDY_UPPER_LEVEL;}
  8029c1:	c6 45 f6 0b          	movb   $0xb,-0xa(%ebp)

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
  8029c5:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8029c9:	c1 e0 04             	shl    $0x4,%eax
  8029cc:	05 60 40 90 00       	add    $0x904060,%eax
  8029d1:	8b 00                	mov    (%eax),%eax
  8029d3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
  8029d6:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8029da:	75 14                	jne    8029f0 <alloc_block+0x1cc>
  8029dc:	83 ec 04             	sub    $0x4,%esp
  8029df:	68 8f 3a 80 00       	push   $0x803a8f
  8029e4:	6a 5a                	push   $0x5a
  8029e6:	68 77 3a 80 00       	push   $0x803a77
  8029eb:	e8 f6 d9 ff ff       	call   8003e6 <_panic>
  8029f0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029f3:	8b 40 02             	mov    0x2(%eax),%eax
  8029f6:	85 c0                	test   %eax,%eax
  8029f8:	74 11                	je     802a0b <alloc_block+0x1e7>
  8029fa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029fd:	8b 40 02             	mov    0x2(%eax),%eax
  802a00:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802a03:	8b 52 06             	mov    0x6(%edx),%edx
  802a06:	89 50 06             	mov    %edx,0x6(%eax)
  802a09:	eb 15                	jmp    802a20 <alloc_block+0x1fc>
  802a0b:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  802a0f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a12:	8b 40 06             	mov    0x6(%eax),%eax
  802a15:	c1 e2 04             	shl    $0x4,%edx
  802a18:	81 c2 64 40 90 00    	add    $0x904064,%edx
  802a1e:	89 02                	mov    %eax,(%edx)
  802a20:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a23:	8b 40 06             	mov    0x6(%eax),%eax
  802a26:	85 c0                	test   %eax,%eax
  802a28:	74 11                	je     802a3b <alloc_block+0x217>
  802a2a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a2d:	8b 40 06             	mov    0x6(%eax),%eax
  802a30:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802a33:	8b 52 02             	mov    0x2(%edx),%edx
  802a36:	89 50 02             	mov    %edx,0x2(%eax)
  802a39:	eb 15                	jmp    802a50 <alloc_block+0x22c>
  802a3b:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  802a3f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a42:	8b 40 02             	mov    0x2(%eax),%eax
  802a45:	c1 e2 04             	shl    $0x4,%edx
  802a48:	81 c2 60 40 90 00    	add    $0x904060,%edx
  802a4e:	89 02                	mov    %eax,(%edx)
  802a50:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a53:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802a5a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a5d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a64:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802a68:	89 c2                	mov    %eax,%edx
  802a6a:	c1 e2 04             	shl    $0x4,%edx
  802a6d:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802a73:	8b 12                	mov    (%edx),%edx
  802a75:	4a                   	dec    %edx
  802a76:	c1 e0 04             	shl    $0x4,%eax
  802a79:	05 6c 40 90 00       	add    $0x90406c,%eax
  802a7e:	89 10                	mov    %edx,(%eax)
	while (foundLevel > wanted_level) {
  802a80:	e9 e2 00 00 00       	jmp    802b67 <alloc_block+0x343>
		foundLevel--;
  802a85:	8a 45 f6             	mov    -0xa(%ebp),%al
  802a88:	48                   	dec    %eax
  802a89:	88 45 f6             	mov    %al,-0xa(%ebp)
	    struct BlockMetaData *left = block;
  802a8c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a8f:	89 45 dc             	mov    %eax,-0x24(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8 *)block +BLOCK_SIZE(foundLevel));
  802a92:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802a96:	ba 01 00 00 00       	mov    $0x1,%edx
  802a9b:	88 c1                	mov    %al,%cl
  802a9d:	d3 e2                	shl    %cl,%edx
  802a9f:	89 d0                	mov    %edx,%eax
  802aa1:	89 c2                	mov    %eax,%edx
  802aa3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802aa6:	01 d0                	add    %edx,%eax
  802aa8:	89 45 d8             	mov    %eax,-0x28(%ebp)
	    left->level =foundLevel;
  802aab:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802aae:	8a 55 f6             	mov    -0xa(%ebp),%dl
  802ab1:	88 10                	mov    %dl,(%eax)
	    left->is_free=1;
  802ab3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802ab6:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =foundLevel;
  802aba:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802abd:	8a 55 f6             	mov    -0xa(%ebp),%dl
  802ac0:	88 10                	mov    %dl,(%eax)
	    right->is_free =1;
  802ac2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802ac5:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
  802ac9:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  802acd:	75 14                	jne    802ae3 <alloc_block+0x2bf>
  802acf:	83 ec 04             	sub    $0x4,%esp
  802ad2:	68 54 3a 80 00       	push   $0x803a54
  802ad7:	6a 63                	push   $0x63
  802ad9:	68 77 3a 80 00       	push   $0x803a77
  802ade:	e8 03 d9 ff ff       	call   8003e6 <_panic>
  802ae3:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802ae7:	c1 e0 04             	shl    $0x4,%eax
  802aea:	05 60 40 90 00       	add    $0x904060,%eax
  802aef:	8b 10                	mov    (%eax),%edx
  802af1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802af4:	89 50 02             	mov    %edx,0x2(%eax)
  802af7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802afa:	8b 40 02             	mov    0x2(%eax),%eax
  802afd:	85 c0                	test   %eax,%eax
  802aff:	74 16                	je     802b17 <alloc_block+0x2f3>
  802b01:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802b05:	c1 e0 04             	shl    $0x4,%eax
  802b08:	05 60 40 90 00       	add    $0x904060,%eax
  802b0d:	8b 00                	mov    (%eax),%eax
  802b0f:	8b 55 d8             	mov    -0x28(%ebp),%edx
  802b12:	89 50 06             	mov    %edx,0x6(%eax)
  802b15:	eb 12                	jmp    802b29 <alloc_block+0x305>
  802b17:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802b1b:	c1 e0 04             	shl    $0x4,%eax
  802b1e:	8d 90 64 40 90 00    	lea    0x904064(%eax),%edx
  802b24:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b27:	89 02                	mov    %eax,(%edx)
  802b29:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802b2d:	c1 e0 04             	shl    $0x4,%eax
  802b30:	8d 90 60 40 90 00    	lea    0x904060(%eax),%edx
  802b36:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b39:	89 02                	mov    %eax,(%edx)
  802b3b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b3e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b45:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802b49:	89 c2                	mov    %eax,%edx
  802b4b:	c1 e2 04             	shl    $0x4,%edx
  802b4e:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802b54:	8b 12                	mov    (%edx),%edx
  802b56:	42                   	inc    %edx
  802b57:	c1 e0 04             	shl    $0x4,%eax
  802b5a:	05 6c 40 90 00       	add    $0x90406c,%eax
  802b5f:	89 10                	mov    %edx,(%eax)
	    block =left;
  802b61:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802b64:	89 45 f0             	mov    %eax,-0x10(%ebp)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
	    foundLevel =BUDDY_UPPER_LEVEL;}

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
	while (foundLevel > wanted_level) {
  802b67:	8a 45 f6             	mov    -0xa(%ebp),%al
  802b6a:	3a 45 f7             	cmp    -0x9(%ebp),%al
  802b6d:	0f 87 12 ff ff ff    	ja     802a85 <alloc_block+0x261>
	    right->level =foundLevel;
	    right->is_free =1;
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
	    block =left;
	}
	block->level =wanted_level;
  802b73:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b76:	8a 55 f7             	mov    -0x9(%ebp),%dl
  802b79:	88 10                	mov    %dl,(%eax)
	block->is_free =0;
  802b7b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b7e:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	return (void*)((uint8*)block +META_DATA_SIZE);
  802b82:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b85:	83 c0 0a             	add    $0xa,%eax
}
  802b88:	c9                   	leave  
  802b89:	c3                   	ret    

00802b8a <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va) {
  802b8a:	55                   	push   %ebp
  802b8b:	89 e5                	mov    %esp,%ebp
  802b8d:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  802b90:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802b94:	0f 84 3c 02 00 00    	je     802dd6 <free_block+0x24c>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
  802b9a:	8b 45 08             	mov    0x8(%ebp),%eax
  802b9d:	83 e8 0a             	sub    $0xa,%eax
  802ba0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(block->is_free ==1) return;
  802ba3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ba6:	8a 40 01             	mov    0x1(%eax),%al
  802ba9:	3c 01                	cmp    $0x1,%al
  802bab:	0f 84 28 02 00 00    	je     802dd9 <free_block+0x24f>
	while(block->level <=BUDDY_UPPER_LEVEL){
  802bb1:	e9 5b 01 00 00       	jmp    802d11 <free_block+0x187>
		uint32 buddy_addr=(uint32)block ^BLOCK_SIZE(block->level);
  802bb6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bb9:	8a 00                	mov    (%eax),%al
  802bbb:	0f b6 c0             	movzbl %al,%eax
  802bbe:	ba 01 00 00 00       	mov    $0x1,%edx
  802bc3:	88 c1                	mov    %al,%cl
  802bc5:	d3 e2                	shl    %cl,%edx
  802bc7:	89 d0                	mov    %edx,%eax
  802bc9:	89 c2                	mov    %eax,%edx
  802bcb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bce:	31 d0                	xor    %edx,%eax
  802bd0:	89 45 f0             	mov    %eax,-0x10(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_addr;
  802bd3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bd6:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if(!buddy->is_free || buddy->level !=block->level) break;
  802bd9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bdc:	8a 40 01             	mov    0x1(%eax),%al
  802bdf:	84 c0                	test   %al,%al
  802be1:	0f 84 37 01 00 00    	je     802d1e <free_block+0x194>
  802be7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bea:	8a 10                	mov    (%eax),%dl
  802bec:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bef:	8a 00                	mov    (%eax),%al
  802bf1:	38 c2                	cmp    %al,%dl
  802bf3:	0f 85 25 01 00 00    	jne    802d1e <free_block+0x194>
		LIST_REMOVE(&(freeBlockLists[buddy->level]),buddy);
  802bf9:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802bfd:	75 14                	jne    802c13 <free_block+0x89>
  802bff:	83 ec 04             	sub    $0x4,%esp
  802c02:	68 8f 3a 80 00       	push   $0x803a8f
  802c07:	6a 7a                	push   $0x7a
  802c09:	68 77 3a 80 00       	push   $0x803a77
  802c0e:	e8 d3 d7 ff ff       	call   8003e6 <_panic>
  802c13:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c16:	8b 40 02             	mov    0x2(%eax),%eax
  802c19:	85 c0                	test   %eax,%eax
  802c1b:	74 11                	je     802c2e <free_block+0xa4>
  802c1d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c20:	8b 40 02             	mov    0x2(%eax),%eax
  802c23:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c26:	8b 52 06             	mov    0x6(%edx),%edx
  802c29:	89 50 06             	mov    %edx,0x6(%eax)
  802c2c:	eb 19                	jmp    802c47 <free_block+0xbd>
  802c2e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c31:	8a 00                	mov    (%eax),%al
  802c33:	0f b6 d0             	movzbl %al,%edx
  802c36:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c39:	8b 40 06             	mov    0x6(%eax),%eax
  802c3c:	c1 e2 04             	shl    $0x4,%edx
  802c3f:	81 c2 64 40 90 00    	add    $0x904064,%edx
  802c45:	89 02                	mov    %eax,(%edx)
  802c47:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c4a:	8b 40 06             	mov    0x6(%eax),%eax
  802c4d:	85 c0                	test   %eax,%eax
  802c4f:	74 11                	je     802c62 <free_block+0xd8>
  802c51:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c54:	8b 40 06             	mov    0x6(%eax),%eax
  802c57:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c5a:	8b 52 02             	mov    0x2(%edx),%edx
  802c5d:	89 50 02             	mov    %edx,0x2(%eax)
  802c60:	eb 19                	jmp    802c7b <free_block+0xf1>
  802c62:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c65:	8a 00                	mov    (%eax),%al
  802c67:	0f b6 d0             	movzbl %al,%edx
  802c6a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c6d:	8b 40 02             	mov    0x2(%eax),%eax
  802c70:	c1 e2 04             	shl    $0x4,%edx
  802c73:	81 c2 60 40 90 00    	add    $0x904060,%edx
  802c79:	89 02                	mov    %eax,(%edx)
  802c7b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c7e:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802c85:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c88:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c8f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c92:	8a 00                	mov    (%eax),%al
  802c94:	0f b6 c0             	movzbl %al,%eax
  802c97:	89 c2                	mov    %eax,%edx
  802c99:	c1 e2 04             	shl    $0x4,%edx
  802c9c:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802ca2:	8b 12                	mov    (%edx),%edx
  802ca4:	4a                   	dec    %edx
  802ca5:	c1 e0 04             	shl    $0x4,%eax
  802ca8:	05 6c 40 90 00       	add    $0x90406c,%eax
  802cad:	89 10                	mov    %edx,(%eax)
		if ((uint32)buddy <(uint32)block){
  802caf:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802cb2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cb5:	39 c2                	cmp    %eax,%edx
  802cb7:	73 15                	jae    802cce <free_block+0x144>
			block->level =0;
  802cb9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cbc:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  802cbf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cc2:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			block =buddy;
  802cc6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cc9:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802ccc:	eb 0d                	jmp    802cdb <free_block+0x151>
		} else {
			buddy->level =0;
  802cce:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cd1:	c6 00 00             	movb   $0x0,(%eax)
			buddy->is_free =0;
  802cd4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cd7:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		}
		if (block->level ==BUDDY_UPPER_LEVEL){
  802cdb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cde:	8a 00                	mov    (%eax),%al
  802ce0:	3c 0b                	cmp    $0xb,%al
  802ce2:	75 20                	jne    802d04 <free_block+0x17a>
			block->level =0;
  802ce4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ce7:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  802cea:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ced:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			delete_buddy_space((void*)block);
  802cf1:	83 ec 0c             	sub    $0xc,%esp
  802cf4:	ff 75 f4             	pushl  -0xc(%ebp)
  802cf7:	e8 23 e9 ff ff       	call   80161f <delete_buddy_space>
  802cfc:	83 c4 10             	add    $0x10,%esp
			return;
  802cff:	e9 d6 00 00 00       	jmp    802dda <free_block+0x250>
		}
		block->level++;
  802d04:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d07:	8a 00                	mov    (%eax),%al
  802d09:	8d 50 01             	lea    0x1(%eax),%edx
  802d0c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d0f:	88 10                	mov    %dl,(%eax)
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
	while(block->level <=BUDDY_UPPER_LEVEL){
  802d11:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d14:	8a 00                	mov    (%eax),%al
  802d16:	3c 0b                	cmp    $0xb,%al
  802d18:	0f 86 98 fe ff ff    	jbe    802bb6 <free_block+0x2c>
			delete_buddy_space((void*)block);
			return;
		}
		block->level++;
	}
	block->is_free =1;
  802d1e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d21:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
  802d25:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802d29:	75 17                	jne    802d42 <free_block+0x1b8>
  802d2b:	83 ec 04             	sub    $0x4,%esp
  802d2e:	68 b0 3a 80 00       	push   $0x803ab0
  802d33:	68 8c 00 00 00       	push   $0x8c
  802d38:	68 77 3a 80 00       	push   $0x803a77
  802d3d:	e8 a4 d6 ff ff       	call   8003e6 <_panic>
  802d42:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d45:	8a 00                	mov    (%eax),%al
  802d47:	0f b6 c0             	movzbl %al,%eax
  802d4a:	c1 e0 04             	shl    $0x4,%eax
  802d4d:	05 64 40 90 00       	add    $0x904064,%eax
  802d52:	8b 10                	mov    (%eax),%edx
  802d54:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d57:	89 50 06             	mov    %edx,0x6(%eax)
  802d5a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d5d:	8b 40 06             	mov    0x6(%eax),%eax
  802d60:	85 c0                	test   %eax,%eax
  802d62:	74 1a                	je     802d7e <free_block+0x1f4>
  802d64:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d67:	8a 00                	mov    (%eax),%al
  802d69:	0f b6 c0             	movzbl %al,%eax
  802d6c:	c1 e0 04             	shl    $0x4,%eax
  802d6f:	05 64 40 90 00       	add    $0x904064,%eax
  802d74:	8b 00                	mov    (%eax),%eax
  802d76:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802d79:	89 50 02             	mov    %edx,0x2(%eax)
  802d7c:	eb 16                	jmp    802d94 <free_block+0x20a>
  802d7e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d81:	8a 00                	mov    (%eax),%al
  802d83:	0f b6 c0             	movzbl %al,%eax
  802d86:	c1 e0 04             	shl    $0x4,%eax
  802d89:	8d 90 60 40 90 00    	lea    0x904060(%eax),%edx
  802d8f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d92:	89 02                	mov    %eax,(%edx)
  802d94:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d97:	8a 00                	mov    (%eax),%al
  802d99:	0f b6 c0             	movzbl %al,%eax
  802d9c:	c1 e0 04             	shl    $0x4,%eax
  802d9f:	8d 90 64 40 90 00    	lea    0x904064(%eax),%edx
  802da5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802da8:	89 02                	mov    %eax,(%edx)
  802daa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dad:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802db4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802db7:	8a 00                	mov    (%eax),%al
  802db9:	0f b6 c0             	movzbl %al,%eax
  802dbc:	89 c2                	mov    %eax,%edx
  802dbe:	c1 e2 04             	shl    $0x4,%edx
  802dc1:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802dc7:	8b 12                	mov    (%edx),%edx
  802dc9:	42                   	inc    %edx
  802dca:	c1 e0 04             	shl    $0x4,%eax
  802dcd:	05 6c 40 90 00       	add    $0x90406c,%eax
  802dd2:	89 10                	mov    %edx,(%eax)
  802dd4:	eb 04                	jmp    802dda <free_block+0x250>
void free_block(void *va) {
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  802dd6:	90                   	nop
  802dd7:	eb 01                	jmp    802dda <free_block+0x250>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
  802dd9:	90                   	nop
		}
		block->level++;
	}
	block->is_free =1;
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
}
  802dda:	c9                   	leave  
  802ddb:	c3                   	ret    

00802ddc <realloc_block>:
//=================================================================================//

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize) {
  802ddc:	55                   	push   %ebp
  802ddd:	89 e5                	mov    %esp,%ebp
  802ddf:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if (va == NULL) return alloc_block(newSize);
  802de2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802de6:	75 13                	jne    802dfb <realloc_block+0x1f>
  802de8:	83 ec 0c             	sub    $0xc,%esp
  802deb:	ff 75 0c             	pushl  0xc(%ebp)
  802dee:	e8 31 fa ff ff       	call   802824 <alloc_block>
  802df3:	83 c4 10             	add    $0x10,%esp
  802df6:	e9 cb 01 00 00       	jmp    802fc6 <realloc_block+0x1ea>
	if (newSize == 0) {
  802dfb:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802dff:	75 18                	jne    802e19 <realloc_block+0x3d>
		free_block(va);
  802e01:	83 ec 0c             	sub    $0xc,%esp
  802e04:	ff 75 08             	pushl  0x8(%ebp)
  802e07:	e8 7e fd ff ff       	call   802b8a <free_block>
  802e0c:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802e0f:	b8 00 00 00 00       	mov    $0x0,%eax
  802e14:	e9 ad 01 00 00       	jmp    802fc6 <realloc_block+0x1ea>
	}
	if (newSize > DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE) return NULL;
  802e19:	81 7d 0c f6 07 00 00 	cmpl   $0x7f6,0xc(%ebp)
  802e20:	76 0a                	jbe    802e2c <realloc_block+0x50>
  802e22:	b8 00 00 00 00       	mov    $0x0,%eax
  802e27:	e9 9a 01 00 00       	jmp    802fc6 <realloc_block+0x1ea>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  802e2c:	8b 45 08             	mov    0x8(%ebp),%eax
  802e2f:	83 e8 0a             	sub    $0xa,%eax
  802e32:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 totalSize = newSize + META_DATA_SIZE;
  802e35:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e38:	83 c0 0a             	add    $0xa,%eax
  802e3b:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 newLevel = BUDDY_LOWER_LEVEL;
  802e3e:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
  802e42:	eb 07                	jmp    802e4b <realloc_block+0x6f>
  802e44:	8a 45 f7             	mov    -0x9(%ebp),%al
  802e47:	40                   	inc    %eax
  802e48:	88 45 f7             	mov    %al,-0x9(%ebp)
  802e4b:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  802e4f:	ba 01 00 00 00       	mov    $0x1,%edx
  802e54:	88 c1                	mov    %al,%cl
  802e56:	d3 e2                	shl    %cl,%edx
  802e58:	89 d0                	mov    %edx,%eax
  802e5a:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802e5d:	72 e5                	jb     802e44 <realloc_block+0x68>
	if (newLevel <= block->level) {
  802e5f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e62:	8a 00                	mov    (%eax),%al
  802e64:	3a 45 f7             	cmp    -0x9(%ebp),%al
  802e67:	0f 82 02 01 00 00    	jb     802f6f <realloc_block+0x193>
		while (block->level > newLevel) {
  802e6d:	e9 ea 00 00 00       	jmp    802f5c <realloc_block+0x180>
			block->level--;
  802e72:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e75:	8a 00                	mov    (%eax),%al
  802e77:	8d 50 ff             	lea    -0x1(%eax),%edx
  802e7a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e7d:	88 10                	mov    %dl,(%eax)
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
  802e7f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e82:	8a 00                	mov    (%eax),%al
  802e84:	0f b6 c0             	movzbl %al,%eax
  802e87:	ba 01 00 00 00       	mov    $0x1,%edx
  802e8c:	88 c1                	mov    %al,%cl
  802e8e:	d3 e2                	shl    %cl,%edx
  802e90:	89 d0                	mov    %edx,%eax
  802e92:	89 c2                	mov    %eax,%edx
  802e94:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e97:	01 d0                	add    %edx,%eax
  802e99:	89 45 e8             	mov    %eax,-0x18(%ebp)
			right->level = block->level;
  802e9c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e9f:	8a 10                	mov    (%eax),%dl
  802ea1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ea4:	88 10                	mov    %dl,(%eax)
			right->is_free = 1;
  802ea6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ea9:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
  802ead:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802eb1:	75 17                	jne    802eca <realloc_block+0xee>
  802eb3:	83 ec 04             	sub    $0x4,%esp
  802eb6:	68 54 3a 80 00       	push   $0x803a54
  802ebb:	68 ab 00 00 00       	push   $0xab
  802ec0:	68 77 3a 80 00       	push   $0x803a77
  802ec5:	e8 1c d5 ff ff       	call   8003e6 <_panic>
  802eca:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ecd:	8a 00                	mov    (%eax),%al
  802ecf:	0f b6 c0             	movzbl %al,%eax
  802ed2:	c1 e0 04             	shl    $0x4,%eax
  802ed5:	05 60 40 90 00       	add    $0x904060,%eax
  802eda:	8b 10                	mov    (%eax),%edx
  802edc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802edf:	89 50 02             	mov    %edx,0x2(%eax)
  802ee2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ee5:	8b 40 02             	mov    0x2(%eax),%eax
  802ee8:	85 c0                	test   %eax,%eax
  802eea:	74 1a                	je     802f06 <realloc_block+0x12a>
  802eec:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802eef:	8a 00                	mov    (%eax),%al
  802ef1:	0f b6 c0             	movzbl %al,%eax
  802ef4:	c1 e0 04             	shl    $0x4,%eax
  802ef7:	05 60 40 90 00       	add    $0x904060,%eax
  802efc:	8b 00                	mov    (%eax),%eax
  802efe:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802f01:	89 50 06             	mov    %edx,0x6(%eax)
  802f04:	eb 16                	jmp    802f1c <realloc_block+0x140>
  802f06:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f09:	8a 00                	mov    (%eax),%al
  802f0b:	0f b6 c0             	movzbl %al,%eax
  802f0e:	c1 e0 04             	shl    $0x4,%eax
  802f11:	8d 90 64 40 90 00    	lea    0x904064(%eax),%edx
  802f17:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f1a:	89 02                	mov    %eax,(%edx)
  802f1c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f1f:	8a 00                	mov    (%eax),%al
  802f21:	0f b6 c0             	movzbl %al,%eax
  802f24:	c1 e0 04             	shl    $0x4,%eax
  802f27:	8d 90 60 40 90 00    	lea    0x904060(%eax),%edx
  802f2d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f30:	89 02                	mov    %eax,(%edx)
  802f32:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f35:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f3c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f3f:	8a 00                	mov    (%eax),%al
  802f41:	0f b6 c0             	movzbl %al,%eax
  802f44:	89 c2                	mov    %eax,%edx
  802f46:	c1 e2 04             	shl    $0x4,%edx
  802f49:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802f4f:	8b 12                	mov    (%edx),%edx
  802f51:	42                   	inc    %edx
  802f52:	c1 e0 04             	shl    $0x4,%eax
  802f55:	05 6c 40 90 00       	add    $0x90406c,%eax
  802f5a:	89 10                	mov    %edx,(%eax)
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
	uint32 totalSize = newSize + META_DATA_SIZE;
	uint8 newLevel = BUDDY_LOWER_LEVEL;
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
	if (newLevel <= block->level) {
		while (block->level > newLevel) {
  802f5c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f5f:	8a 00                	mov    (%eax),%al
  802f61:	3a 45 f7             	cmp    -0x9(%ebp),%al
  802f64:	0f 87 08 ff ff ff    	ja     802e72 <realloc_block+0x96>
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
			right->level = block->level;
			right->is_free = 1;
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
		}
		return va;
  802f6a:	8b 45 08             	mov    0x8(%ebp),%eax
  802f6d:	eb 57                	jmp    802fc6 <realloc_block+0x1ea>
	}
	void *newVA = alloc_block(newSize);
  802f6f:	83 ec 0c             	sub    $0xc,%esp
  802f72:	ff 75 0c             	pushl  0xc(%ebp)
  802f75:	e8 aa f8 ff ff       	call   802824 <alloc_block>
  802f7a:	83 c4 10             	add    $0x10,%esp
  802f7d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (newVA == NULL) return NULL;
  802f80:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802f84:	75 07                	jne    802f8d <realloc_block+0x1b1>
  802f86:	b8 00 00 00 00       	mov    $0x0,%eax
  802f8b:	eb 39                	jmp    802fc6 <realloc_block+0x1ea>
	memcpy(newVA, va, BLOCK_SIZE(block->level) - META_DATA_SIZE);
  802f8d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f90:	8a 00                	mov    (%eax),%al
  802f92:	0f b6 c0             	movzbl %al,%eax
  802f95:	ba 01 00 00 00       	mov    $0x1,%edx
  802f9a:	88 c1                	mov    %al,%cl
  802f9c:	d3 e2                	shl    %cl,%edx
  802f9e:	89 d0                	mov    %edx,%eax
  802fa0:	83 e8 0a             	sub    $0xa,%eax
  802fa3:	83 ec 04             	sub    $0x4,%esp
  802fa6:	50                   	push   %eax
  802fa7:	ff 75 08             	pushl  0x8(%ebp)
  802faa:	ff 75 e4             	pushl  -0x1c(%ebp)
  802fad:	e8 6c e0 ff ff       	call   80101e <memcpy>
  802fb2:	83 c4 10             	add    $0x10,%esp
	free_block(va);
  802fb5:	83 ec 0c             	sub    $0xc,%esp
  802fb8:	ff 75 08             	pushl  0x8(%ebp)
  802fbb:	e8 ca fb ff ff       	call   802b8a <free_block>
  802fc0:	83 c4 10             	add    $0x10,%esp
	return newVA;
  802fc3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
}
  802fc6:	c9                   	leave  
  802fc7:	c3                   	ret    

00802fc8 <__udivdi3>:
  802fc8:	55                   	push   %ebp
  802fc9:	57                   	push   %edi
  802fca:	56                   	push   %esi
  802fcb:	53                   	push   %ebx
  802fcc:	83 ec 1c             	sub    $0x1c,%esp
  802fcf:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802fd3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802fd7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802fdb:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802fdf:	89 ca                	mov    %ecx,%edx
  802fe1:	89 f8                	mov    %edi,%eax
  802fe3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802fe7:	85 f6                	test   %esi,%esi
  802fe9:	75 2d                	jne    803018 <__udivdi3+0x50>
  802feb:	39 cf                	cmp    %ecx,%edi
  802fed:	77 65                	ja     803054 <__udivdi3+0x8c>
  802fef:	89 fd                	mov    %edi,%ebp
  802ff1:	85 ff                	test   %edi,%edi
  802ff3:	75 0b                	jne    803000 <__udivdi3+0x38>
  802ff5:	b8 01 00 00 00       	mov    $0x1,%eax
  802ffa:	31 d2                	xor    %edx,%edx
  802ffc:	f7 f7                	div    %edi
  802ffe:	89 c5                	mov    %eax,%ebp
  803000:	31 d2                	xor    %edx,%edx
  803002:	89 c8                	mov    %ecx,%eax
  803004:	f7 f5                	div    %ebp
  803006:	89 c1                	mov    %eax,%ecx
  803008:	89 d8                	mov    %ebx,%eax
  80300a:	f7 f5                	div    %ebp
  80300c:	89 cf                	mov    %ecx,%edi
  80300e:	89 fa                	mov    %edi,%edx
  803010:	83 c4 1c             	add    $0x1c,%esp
  803013:	5b                   	pop    %ebx
  803014:	5e                   	pop    %esi
  803015:	5f                   	pop    %edi
  803016:	5d                   	pop    %ebp
  803017:	c3                   	ret    
  803018:	39 ce                	cmp    %ecx,%esi
  80301a:	77 28                	ja     803044 <__udivdi3+0x7c>
  80301c:	0f bd fe             	bsr    %esi,%edi
  80301f:	83 f7 1f             	xor    $0x1f,%edi
  803022:	75 40                	jne    803064 <__udivdi3+0x9c>
  803024:	39 ce                	cmp    %ecx,%esi
  803026:	72 0a                	jb     803032 <__udivdi3+0x6a>
  803028:	3b 44 24 08          	cmp    0x8(%esp),%eax
  80302c:	0f 87 9e 00 00 00    	ja     8030d0 <__udivdi3+0x108>
  803032:	b8 01 00 00 00       	mov    $0x1,%eax
  803037:	89 fa                	mov    %edi,%edx
  803039:	83 c4 1c             	add    $0x1c,%esp
  80303c:	5b                   	pop    %ebx
  80303d:	5e                   	pop    %esi
  80303e:	5f                   	pop    %edi
  80303f:	5d                   	pop    %ebp
  803040:	c3                   	ret    
  803041:	8d 76 00             	lea    0x0(%esi),%esi
  803044:	31 ff                	xor    %edi,%edi
  803046:	31 c0                	xor    %eax,%eax
  803048:	89 fa                	mov    %edi,%edx
  80304a:	83 c4 1c             	add    $0x1c,%esp
  80304d:	5b                   	pop    %ebx
  80304e:	5e                   	pop    %esi
  80304f:	5f                   	pop    %edi
  803050:	5d                   	pop    %ebp
  803051:	c3                   	ret    
  803052:	66 90                	xchg   %ax,%ax
  803054:	89 d8                	mov    %ebx,%eax
  803056:	f7 f7                	div    %edi
  803058:	31 ff                	xor    %edi,%edi
  80305a:	89 fa                	mov    %edi,%edx
  80305c:	83 c4 1c             	add    $0x1c,%esp
  80305f:	5b                   	pop    %ebx
  803060:	5e                   	pop    %esi
  803061:	5f                   	pop    %edi
  803062:	5d                   	pop    %ebp
  803063:	c3                   	ret    
  803064:	bd 20 00 00 00       	mov    $0x20,%ebp
  803069:	89 eb                	mov    %ebp,%ebx
  80306b:	29 fb                	sub    %edi,%ebx
  80306d:	89 f9                	mov    %edi,%ecx
  80306f:	d3 e6                	shl    %cl,%esi
  803071:	89 c5                	mov    %eax,%ebp
  803073:	88 d9                	mov    %bl,%cl
  803075:	d3 ed                	shr    %cl,%ebp
  803077:	89 e9                	mov    %ebp,%ecx
  803079:	09 f1                	or     %esi,%ecx
  80307b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80307f:	89 f9                	mov    %edi,%ecx
  803081:	d3 e0                	shl    %cl,%eax
  803083:	89 c5                	mov    %eax,%ebp
  803085:	89 d6                	mov    %edx,%esi
  803087:	88 d9                	mov    %bl,%cl
  803089:	d3 ee                	shr    %cl,%esi
  80308b:	89 f9                	mov    %edi,%ecx
  80308d:	d3 e2                	shl    %cl,%edx
  80308f:	8b 44 24 08          	mov    0x8(%esp),%eax
  803093:	88 d9                	mov    %bl,%cl
  803095:	d3 e8                	shr    %cl,%eax
  803097:	09 c2                	or     %eax,%edx
  803099:	89 d0                	mov    %edx,%eax
  80309b:	89 f2                	mov    %esi,%edx
  80309d:	f7 74 24 0c          	divl   0xc(%esp)
  8030a1:	89 d6                	mov    %edx,%esi
  8030a3:	89 c3                	mov    %eax,%ebx
  8030a5:	f7 e5                	mul    %ebp
  8030a7:	39 d6                	cmp    %edx,%esi
  8030a9:	72 19                	jb     8030c4 <__udivdi3+0xfc>
  8030ab:	74 0b                	je     8030b8 <__udivdi3+0xf0>
  8030ad:	89 d8                	mov    %ebx,%eax
  8030af:	31 ff                	xor    %edi,%edi
  8030b1:	e9 58 ff ff ff       	jmp    80300e <__udivdi3+0x46>
  8030b6:	66 90                	xchg   %ax,%ax
  8030b8:	8b 54 24 08          	mov    0x8(%esp),%edx
  8030bc:	89 f9                	mov    %edi,%ecx
  8030be:	d3 e2                	shl    %cl,%edx
  8030c0:	39 c2                	cmp    %eax,%edx
  8030c2:	73 e9                	jae    8030ad <__udivdi3+0xe5>
  8030c4:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8030c7:	31 ff                	xor    %edi,%edi
  8030c9:	e9 40 ff ff ff       	jmp    80300e <__udivdi3+0x46>
  8030ce:	66 90                	xchg   %ax,%ax
  8030d0:	31 c0                	xor    %eax,%eax
  8030d2:	e9 37 ff ff ff       	jmp    80300e <__udivdi3+0x46>
  8030d7:	90                   	nop

008030d8 <__umoddi3>:
  8030d8:	55                   	push   %ebp
  8030d9:	57                   	push   %edi
  8030da:	56                   	push   %esi
  8030db:	53                   	push   %ebx
  8030dc:	83 ec 1c             	sub    $0x1c,%esp
  8030df:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8030e3:	8b 74 24 34          	mov    0x34(%esp),%esi
  8030e7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8030eb:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8030ef:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8030f3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8030f7:	89 f3                	mov    %esi,%ebx
  8030f9:	89 fa                	mov    %edi,%edx
  8030fb:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8030ff:	89 34 24             	mov    %esi,(%esp)
  803102:	85 c0                	test   %eax,%eax
  803104:	75 1a                	jne    803120 <__umoddi3+0x48>
  803106:	39 f7                	cmp    %esi,%edi
  803108:	0f 86 a2 00 00 00    	jbe    8031b0 <__umoddi3+0xd8>
  80310e:	89 c8                	mov    %ecx,%eax
  803110:	89 f2                	mov    %esi,%edx
  803112:	f7 f7                	div    %edi
  803114:	89 d0                	mov    %edx,%eax
  803116:	31 d2                	xor    %edx,%edx
  803118:	83 c4 1c             	add    $0x1c,%esp
  80311b:	5b                   	pop    %ebx
  80311c:	5e                   	pop    %esi
  80311d:	5f                   	pop    %edi
  80311e:	5d                   	pop    %ebp
  80311f:	c3                   	ret    
  803120:	39 f0                	cmp    %esi,%eax
  803122:	0f 87 ac 00 00 00    	ja     8031d4 <__umoddi3+0xfc>
  803128:	0f bd e8             	bsr    %eax,%ebp
  80312b:	83 f5 1f             	xor    $0x1f,%ebp
  80312e:	0f 84 ac 00 00 00    	je     8031e0 <__umoddi3+0x108>
  803134:	bf 20 00 00 00       	mov    $0x20,%edi
  803139:	29 ef                	sub    %ebp,%edi
  80313b:	89 fe                	mov    %edi,%esi
  80313d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803141:	89 e9                	mov    %ebp,%ecx
  803143:	d3 e0                	shl    %cl,%eax
  803145:	89 d7                	mov    %edx,%edi
  803147:	89 f1                	mov    %esi,%ecx
  803149:	d3 ef                	shr    %cl,%edi
  80314b:	09 c7                	or     %eax,%edi
  80314d:	89 e9                	mov    %ebp,%ecx
  80314f:	d3 e2                	shl    %cl,%edx
  803151:	89 14 24             	mov    %edx,(%esp)
  803154:	89 d8                	mov    %ebx,%eax
  803156:	d3 e0                	shl    %cl,%eax
  803158:	89 c2                	mov    %eax,%edx
  80315a:	8b 44 24 08          	mov    0x8(%esp),%eax
  80315e:	d3 e0                	shl    %cl,%eax
  803160:	89 44 24 04          	mov    %eax,0x4(%esp)
  803164:	8b 44 24 08          	mov    0x8(%esp),%eax
  803168:	89 f1                	mov    %esi,%ecx
  80316a:	d3 e8                	shr    %cl,%eax
  80316c:	09 d0                	or     %edx,%eax
  80316e:	d3 eb                	shr    %cl,%ebx
  803170:	89 da                	mov    %ebx,%edx
  803172:	f7 f7                	div    %edi
  803174:	89 d3                	mov    %edx,%ebx
  803176:	f7 24 24             	mull   (%esp)
  803179:	89 c6                	mov    %eax,%esi
  80317b:	89 d1                	mov    %edx,%ecx
  80317d:	39 d3                	cmp    %edx,%ebx
  80317f:	0f 82 87 00 00 00    	jb     80320c <__umoddi3+0x134>
  803185:	0f 84 91 00 00 00    	je     80321c <__umoddi3+0x144>
  80318b:	8b 54 24 04          	mov    0x4(%esp),%edx
  80318f:	29 f2                	sub    %esi,%edx
  803191:	19 cb                	sbb    %ecx,%ebx
  803193:	89 d8                	mov    %ebx,%eax
  803195:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803199:	d3 e0                	shl    %cl,%eax
  80319b:	89 e9                	mov    %ebp,%ecx
  80319d:	d3 ea                	shr    %cl,%edx
  80319f:	09 d0                	or     %edx,%eax
  8031a1:	89 e9                	mov    %ebp,%ecx
  8031a3:	d3 eb                	shr    %cl,%ebx
  8031a5:	89 da                	mov    %ebx,%edx
  8031a7:	83 c4 1c             	add    $0x1c,%esp
  8031aa:	5b                   	pop    %ebx
  8031ab:	5e                   	pop    %esi
  8031ac:	5f                   	pop    %edi
  8031ad:	5d                   	pop    %ebp
  8031ae:	c3                   	ret    
  8031af:	90                   	nop
  8031b0:	89 fd                	mov    %edi,%ebp
  8031b2:	85 ff                	test   %edi,%edi
  8031b4:	75 0b                	jne    8031c1 <__umoddi3+0xe9>
  8031b6:	b8 01 00 00 00       	mov    $0x1,%eax
  8031bb:	31 d2                	xor    %edx,%edx
  8031bd:	f7 f7                	div    %edi
  8031bf:	89 c5                	mov    %eax,%ebp
  8031c1:	89 f0                	mov    %esi,%eax
  8031c3:	31 d2                	xor    %edx,%edx
  8031c5:	f7 f5                	div    %ebp
  8031c7:	89 c8                	mov    %ecx,%eax
  8031c9:	f7 f5                	div    %ebp
  8031cb:	89 d0                	mov    %edx,%eax
  8031cd:	e9 44 ff ff ff       	jmp    803116 <__umoddi3+0x3e>
  8031d2:	66 90                	xchg   %ax,%ax
  8031d4:	89 c8                	mov    %ecx,%eax
  8031d6:	89 f2                	mov    %esi,%edx
  8031d8:	83 c4 1c             	add    $0x1c,%esp
  8031db:	5b                   	pop    %ebx
  8031dc:	5e                   	pop    %esi
  8031dd:	5f                   	pop    %edi
  8031de:	5d                   	pop    %ebp
  8031df:	c3                   	ret    
  8031e0:	3b 04 24             	cmp    (%esp),%eax
  8031e3:	72 06                	jb     8031eb <__umoddi3+0x113>
  8031e5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8031e9:	77 0f                	ja     8031fa <__umoddi3+0x122>
  8031eb:	89 f2                	mov    %esi,%edx
  8031ed:	29 f9                	sub    %edi,%ecx
  8031ef:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8031f3:	89 14 24             	mov    %edx,(%esp)
  8031f6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8031fa:	8b 44 24 04          	mov    0x4(%esp),%eax
  8031fe:	8b 14 24             	mov    (%esp),%edx
  803201:	83 c4 1c             	add    $0x1c,%esp
  803204:	5b                   	pop    %ebx
  803205:	5e                   	pop    %esi
  803206:	5f                   	pop    %edi
  803207:	5d                   	pop    %ebp
  803208:	c3                   	ret    
  803209:	8d 76 00             	lea    0x0(%esi),%esi
  80320c:	2b 04 24             	sub    (%esp),%eax
  80320f:	19 fa                	sbb    %edi,%edx
  803211:	89 d1                	mov    %edx,%ecx
  803213:	89 c6                	mov    %eax,%esi
  803215:	e9 71 ff ff ff       	jmp    80318b <__umoddi3+0xb3>
  80321a:	66 90                	xchg   %ax,%ax
  80321c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803220:	72 ea                	jb     80320c <__umoddi3+0x134>
  803222:	89 d9                	mov    %ebx,%ecx
  803224:	e9 62 ff ff ff       	jmp    80318b <__umoddi3+0xb3>
