
obj/user/heap_program:     file format elf32-i386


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
  800031:	e8 12 02 00 00       	call   800248 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
/* *********************************************************** */

#include <inc/lib.h>

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	57                   	push   %edi
  80003c:	56                   	push   %esi
  80003d:	53                   	push   %ebx
  80003e:	83 ec 5c             	sub    $0x5c,%esp
	int kilo = 1024;
  800041:	c7 45 d8 00 04 00 00 	movl   $0x400,-0x28(%ebp)
	int Mega = 1024*1024;
  800048:	c7 45 d4 00 00 10 00 	movl   $0x100000,-0x2c(%ebp)

	/// testing freeHeap()
	{
		uint32 size = 13*Mega;
  80004f:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  800052:	89 d0                	mov    %edx,%eax
  800054:	01 c0                	add    %eax,%eax
  800056:	01 d0                	add    %edx,%eax
  800058:	c1 e0 02             	shl    $0x2,%eax
  80005b:	01 d0                	add    %edx,%eax
  80005d:	89 45 d0             	mov    %eax,-0x30(%ebp)
		char *x = malloc(sizeof( char)*size) ;
  800060:	83 ec 0c             	sub    $0xc,%esp
  800063:	ff 75 d0             	pushl  -0x30(%ebp)
  800066:	e8 c5 16 00 00       	call   801730 <malloc>
  80006b:	83 c4 10             	add    $0x10,%esp
  80006e:	89 45 cc             	mov    %eax,-0x34(%ebp)

		char *y = malloc(sizeof( char)*size) ;
  800071:	83 ec 0c             	sub    $0xc,%esp
  800074:	ff 75 d0             	pushl  -0x30(%ebp)
  800077:	e8 b4 16 00 00       	call   801730 <malloc>
  80007c:	83 c4 10             	add    $0x10,%esp
  80007f:	89 45 c8             	mov    %eax,-0x38(%ebp)


		int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  800082:	e8 b7 23 00 00       	call   80243e <sys_pf_calculate_allocated_pages>
  800087:	89 45 c4             	mov    %eax,-0x3c(%ebp)

		x[1]=-1;
  80008a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80008d:	40                   	inc    %eax
  80008e:	c6 00 ff             	movb   $0xff,(%eax)

		x[5*Mega]=-1;
  800091:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  800094:	89 d0                	mov    %edx,%eax
  800096:	c1 e0 02             	shl    $0x2,%eax
  800099:	01 d0                	add    %edx,%eax
  80009b:	89 c2                	mov    %eax,%edx
  80009d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8000a0:	01 d0                	add    %edx,%eax
  8000a2:	c6 00 ff             	movb   $0xff,(%eax)

		//Access VA 0x200000
		int *p1 = (int *)0x200000 ;
  8000a5:	c7 45 c0 00 00 20 00 	movl   $0x200000,-0x40(%ebp)
		*p1 = -1 ;
  8000ac:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8000af:	c7 00 ff ff ff ff    	movl   $0xffffffff,(%eax)

		y[1*Mega]=-1;
  8000b5:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8000b8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8000bb:	01 d0                	add    %edx,%eax
  8000bd:	c6 00 ff             	movb   $0xff,(%eax)

		x[8*Mega] = -1;
  8000c0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8000c3:	c1 e0 03             	shl    $0x3,%eax
  8000c6:	89 c2                	mov    %eax,%edx
  8000c8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8000cb:	01 d0                	add    %edx,%eax
  8000cd:	c6 00 ff             	movb   $0xff,(%eax)

		x[12*Mega]=-1;
  8000d0:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8000d3:	89 d0                	mov    %edx,%eax
  8000d5:	01 c0                	add    %eax,%eax
  8000d7:	01 d0                	add    %edx,%eax
  8000d9:	c1 e0 02             	shl    $0x2,%eax
  8000dc:	89 c2                	mov    %eax,%edx
  8000de:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8000e1:	01 d0                	add    %edx,%eax
  8000e3:	c6 00 ff             	movb   $0xff,(%eax)


		//int usedDiskPages = sys_pf_calculate_allocated_pages() ;


		free(x);
  8000e6:	83 ec 0c             	sub    $0xc,%esp
  8000e9:	ff 75 cc             	pushl  -0x34(%ebp)
  8000ec:	e8 fb 17 00 00       	call   8018ec <free>
  8000f1:	83 c4 10             	add    $0x10,%esp
		free(y);
  8000f4:	83 ec 0c             	sub    $0xc,%esp
  8000f7:	ff 75 c8             	pushl  -0x38(%ebp)
  8000fa:	e8 ed 17 00 00       	call   8018ec <free>
  8000ff:	83 c4 10             	add    $0x10,%esp

		///		cprintf("%d\n",sys_pf_calculate_allocated_pages() - usedDiskPages);
		///assert((sys_pf_calculate_allocated_pages() - usedDiskPages) == 5 ); //4 pages + 1 table, that was not in WS

		int freePages = sys_calculate_free_frames();
  800102:	e8 ec 22 00 00       	call   8023f3 <sys_calculate_free_frames>
  800107:	89 45 bc             	mov    %eax,-0x44(%ebp)
		x = malloc(sizeof(char)*size) ;
  80010a:	83 ec 0c             	sub    $0xc,%esp
  80010d:	ff 75 d0             	pushl  -0x30(%ebp)
  800110:	e8 1b 16 00 00       	call   801730 <malloc>
  800115:	83 c4 10             	add    $0x10,%esp
  800118:	89 45 cc             	mov    %eax,-0x34(%ebp)

		//Access VA 0x200000
		*p1 = -1 ;
  80011b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80011e:	c7 00 ff ff ff ff    	movl   $0xffffffff,(%eax)


		x[1]=-2;
  800124:	8b 45 cc             	mov    -0x34(%ebp),%eax
  800127:	40                   	inc    %eax
  800128:	c6 00 fe             	movb   $0xfe,(%eax)

		x[5*Mega]=-2;
  80012b:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80012e:	89 d0                	mov    %edx,%eax
  800130:	c1 e0 02             	shl    $0x2,%eax
  800133:	01 d0                	add    %edx,%eax
  800135:	89 c2                	mov    %eax,%edx
  800137:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80013a:	01 d0                	add    %edx,%eax
  80013c:	c6 00 fe             	movb   $0xfe,(%eax)

		x[8*Mega] = -2;
  80013f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800142:	c1 e0 03             	shl    $0x3,%eax
  800145:	89 c2                	mov    %eax,%edx
  800147:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80014a:	01 d0                	add    %edx,%eax
  80014c:	c6 00 fe             	movb   $0xfe,(%eax)

//		x[12*Mega]=-2;

		uint32 pageWSEntries[7] = {0x80000000, 0x80500000, 0x80800000, 0x800000, 0x803000, 0x200000, 0xeebfd000};
  80014f:	8d 45 9c             	lea    -0x64(%ebp),%eax
  800152:	bb 1c 34 80 00       	mov    $0x80341c,%ebx
  800157:	ba 07 00 00 00       	mov    $0x7,%edx
  80015c:	89 c7                	mov    %eax,%edi
  80015e:	89 de                	mov    %ebx,%esi
  800160:	89 d1                	mov    %edx,%ecx
  800162:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)

		int i = 0, j ;
  800164:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
		for (; i < 7; i++)
  80016b:	e9 81 00 00 00       	jmp    8001f1 <_main+0x1b9>
		{
			int found = 0 ;
  800170:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
			for (j=0; j < (myEnv->page_WS_max_size); j++)
  800177:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80017e:	eb 3d                	jmp    8001bd <_main+0x185>
			{
				if (pageWSEntries[i] == ROUNDDOWN(myEnv->__uptr_pws[j].virtual_address,PAGE_SIZE) )
  800180:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800183:	8b 4c 85 9c          	mov    -0x64(%ebp,%eax,4),%ecx
  800187:	a1 20 40 80 00       	mov    0x804020,%eax
  80018c:	8b 98 7c 05 00 00    	mov    0x57c(%eax),%ebx
  800192:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800195:	89 d0                	mov    %edx,%eax
  800197:	01 c0                	add    %eax,%eax
  800199:	01 d0                	add    %edx,%eax
  80019b:	c1 e0 03             	shl    $0x3,%eax
  80019e:	01 d8                	add    %ebx,%eax
  8001a0:	8b 00                	mov    (%eax),%eax
  8001a2:	89 45 b8             	mov    %eax,-0x48(%ebp)
  8001a5:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8001a8:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8001ad:	39 c1                	cmp    %eax,%ecx
  8001af:	75 09                	jne    8001ba <_main+0x182>
				{
					found = 1 ;
  8001b1:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
					break;
  8001b8:	eb 15                	jmp    8001cf <_main+0x197>

		int i = 0, j ;
		for (; i < 7; i++)
		{
			int found = 0 ;
			for (j=0; j < (myEnv->page_WS_max_size); j++)
  8001ba:	ff 45 e0             	incl   -0x20(%ebp)
  8001bd:	a1 20 40 80 00       	mov    0x804020,%eax
  8001c2:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8001c8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8001cb:	39 c2                	cmp    %eax,%edx
  8001cd:	77 b1                	ja     800180 <_main+0x148>
				{
					found = 1 ;
					break;
				}
			}
			if (!found)
  8001cf:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8001d3:	75 19                	jne    8001ee <_main+0x1b6>
				panic("PAGE Placement algorithm failed after applying freeHeap. Page at VA %x is expected but not found", pageWSEntries[i]);
  8001d5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001d8:	8b 44 85 9c          	mov    -0x64(%ebp,%eax,4),%eax
  8001dc:	50                   	push   %eax
  8001dd:	68 20 33 80 00       	push   $0x803320
  8001e2:	6a 4c                	push   $0x4c
  8001e4:	68 81 33 80 00       	push   $0x803381
  8001e9:	e8 d6 02 00 00       	call   8004c4 <_panic>
//		x[12*Mega]=-2;

		uint32 pageWSEntries[7] = {0x80000000, 0x80500000, 0x80800000, 0x800000, 0x803000, 0x200000, 0xeebfd000};

		int i = 0, j ;
		for (; i < 7; i++)
  8001ee:	ff 45 e4             	incl   -0x1c(%ebp)
  8001f1:	83 7d e4 06          	cmpl   $0x6,-0x1c(%ebp)
  8001f5:	0f 8e 75 ff ff ff    	jle    800170 <_main+0x138>
			}
			if (!found)
				panic("PAGE Placement algorithm failed after applying freeHeap. Page at VA %x is expected but not found", pageWSEntries[i]);
		}

		if( (freePages - sys_calculate_free_frames() ) != 6 ) panic("Extra/Less memory are wrongly allocated. diff = %d, expected = %d", freePages - sys_calculate_free_frames(), 8);
  8001fb:	8b 5d bc             	mov    -0x44(%ebp),%ebx
  8001fe:	e8 f0 21 00 00       	call   8023f3 <sys_calculate_free_frames>
  800203:	29 c3                	sub    %eax,%ebx
  800205:	89 d8                	mov    %ebx,%eax
  800207:	83 f8 06             	cmp    $0x6,%eax
  80020a:	74 23                	je     80022f <_main+0x1f7>
  80020c:	8b 5d bc             	mov    -0x44(%ebp),%ebx
  80020f:	e8 df 21 00 00       	call   8023f3 <sys_calculate_free_frames>
  800214:	29 c3                	sub    %eax,%ebx
  800216:	89 d8                	mov    %ebx,%eax
  800218:	83 ec 0c             	sub    $0xc,%esp
  80021b:	6a 08                	push   $0x8
  80021d:	50                   	push   %eax
  80021e:	68 98 33 80 00       	push   $0x803398
  800223:	6a 4f                	push   $0x4f
  800225:	68 81 33 80 00       	push   $0x803381
  80022a:	e8 95 02 00 00       	call   8004c4 <_panic>
	}

	cprintf("Congratulations!! test HEAP_PROGRAM completed successfully.\n");
  80022f:	83 ec 0c             	sub    $0xc,%esp
  800232:	68 dc 33 80 00       	push   $0x8033dc
  800237:	e8 56 05 00 00       	call   800792 <cprintf>
  80023c:	83 c4 10             	add    $0x10,%esp


	return;
  80023f:	90                   	nop
}
  800240:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800243:	5b                   	pop    %ebx
  800244:	5e                   	pop    %esi
  800245:	5f                   	pop    %edi
  800246:	5d                   	pop    %ebp
  800247:	c3                   	ret    

00800248 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800248:	55                   	push   %ebp
  800249:	89 e5                	mov    %esp,%ebp
  80024b:	57                   	push   %edi
  80024c:	56                   	push   %esi
  80024d:	53                   	push   %ebx
  80024e:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800254:	e8 62 23 00 00       	call   8025bb <sys_getenvindex>
  800259:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80025c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80025f:	89 d0                	mov    %edx,%eax
  800261:	c1 e0 03             	shl    $0x3,%eax
  800264:	01 d0                	add    %edx,%eax
  800266:	c1 e0 05             	shl    $0x5,%eax
  800269:	01 d0                	add    %edx,%eax
  80026b:	c1 e0 04             	shl    $0x4,%eax
  80026e:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800273:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800278:	a1 20 40 80 00       	mov    0x804020,%eax
  80027d:	8a 40 10             	mov    0x10(%eax),%al
  800280:	84 c0                	test   %al,%al
  800282:	74 0d                	je     800291 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800284:	a1 20 40 80 00       	mov    0x804020,%eax
  800289:	83 c0 10             	add    $0x10,%eax
  80028c:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800291:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800295:	7e 0a                	jle    8002a1 <libmain+0x59>
		binaryname = argv[0];
  800297:	8b 45 0c             	mov    0xc(%ebp),%eax
  80029a:	8b 00                	mov    (%eax),%eax
  80029c:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  8002a1:	83 ec 08             	sub    $0x8,%esp
  8002a4:	ff 75 0c             	pushl  0xc(%ebp)
  8002a7:	ff 75 08             	pushl  0x8(%ebp)
  8002aa:	e8 89 fd ff ff       	call   800038 <_main>
  8002af:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8002b2:	a1 00 40 80 00       	mov    0x804000,%eax
  8002b7:	85 c0                	test   %eax,%eax
  8002b9:	0f 84 d3 01 00 00    	je     800492 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8002bf:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8002c5:	bb b3 35 80 00       	mov    $0x8035b3,%ebx
  8002ca:	ba 0e 00 00 00       	mov    $0xe,%edx
  8002cf:	89 c7                	mov    %eax,%edi
  8002d1:	89 de                	mov    %ebx,%esi
  8002d3:	89 d1                	mov    %edx,%ecx
  8002d5:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8002d7:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8002dd:	b9 56 00 00 00       	mov    $0x56,%ecx
  8002e2:	b0 00                	mov    $0x0,%al
  8002e4:	89 d7                	mov    %edx,%edi
  8002e6:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8002e8:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8002ef:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8002f2:	83 ec 08             	sub    $0x8,%esp
  8002f5:	50                   	push   %eax
  8002f6:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8002fc:	50                   	push   %eax
  8002fd:	e8 b9 24 00 00       	call   8027bb <sys_utilities>
  800302:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800305:	e8 39 20 00 00       	call   802343 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80030a:	83 ec 0c             	sub    $0xc,%esp
  80030d:	68 50 34 80 00       	push   $0x803450
  800312:	e8 7b 04 00 00       	call   800792 <cprintf>
  800317:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80031a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80031d:	85 c0                	test   %eax,%eax
  80031f:	74 58                	je     800379 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800321:	e8 b3 24 00 00       	call   8027d9 <sys_get_optimal_num_faults>
  800326:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800329:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80032f:	bb 17 36 80 00       	mov    $0x803617,%ebx
  800334:	ba 11 00 00 00       	mov    $0x11,%edx
  800339:	89 c7                	mov    %eax,%edi
  80033b:	89 de                	mov    %ebx,%esi
  80033d:	89 d1                	mov    %edx,%ecx
  80033f:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800341:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800344:	b9 53 00 00 00       	mov    $0x53,%ecx
  800349:	b0 00                	mov    $0x0,%al
  80034b:	89 d7                	mov    %edx,%edi
  80034d:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80034f:	83 ec 08             	sub    $0x8,%esp
  800352:	ff 75 dc             	pushl  -0x24(%ebp)
  800355:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80035b:	50                   	push   %eax
  80035c:	e8 5a 24 00 00       	call   8027bb <sys_utilities>
  800361:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800364:	83 ec 08             	sub    $0x8,%esp
  800367:	ff 75 dc             	pushl  -0x24(%ebp)
  80036a:	68 78 34 80 00       	push   $0x803478
  80036f:	e8 1e 04 00 00       	call   800792 <cprintf>
  800374:	83 c4 10             	add    $0x10,%esp
  800377:	eb 59                	jmp    8003d2 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800379:	a1 20 40 80 00       	mov    0x804020,%eax
  80037e:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800384:	a1 20 40 80 00       	mov    0x804020,%eax
  800389:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80038f:	83 ec 04             	sub    $0x4,%esp
  800392:	52                   	push   %edx
  800393:	50                   	push   %eax
  800394:	68 9c 34 80 00       	push   $0x80349c
  800399:	e8 f4 03 00 00       	call   800792 <cprintf>
  80039e:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8003a1:	a1 20 40 80 00       	mov    0x804020,%eax
  8003a6:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8003ac:	a1 20 40 80 00       	mov    0x804020,%eax
  8003b1:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8003b7:	a1 20 40 80 00       	mov    0x804020,%eax
  8003bc:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8003c2:	51                   	push   %ecx
  8003c3:	52                   	push   %edx
  8003c4:	50                   	push   %eax
  8003c5:	68 c8 34 80 00       	push   $0x8034c8
  8003ca:	e8 c3 03 00 00       	call   800792 <cprintf>
  8003cf:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8003d2:	a1 20 40 80 00       	mov    0x804020,%eax
  8003d7:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8003dd:	83 ec 08             	sub    $0x8,%esp
  8003e0:	50                   	push   %eax
  8003e1:	68 25 35 80 00       	push   $0x803525
  8003e6:	e8 a7 03 00 00       	call   800792 <cprintf>
  8003eb:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8003ee:	83 ec 0c             	sub    $0xc,%esp
  8003f1:	68 3e 35 80 00       	push   $0x80353e
  8003f6:	e8 97 03 00 00       	call   800792 <cprintf>
  8003fb:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8003fe:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800405:	eb 28                	jmp    80042f <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800407:	a1 20 40 80 00       	mov    0x804020,%eax
  80040c:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80040f:	81 c2 74 04 00 00    	add    $0x474,%edx
  800415:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800418:	83 ec 04             	sub    $0x4,%esp
  80041b:	50                   	push   %eax
  80041c:	ff 75 e4             	pushl  -0x1c(%ebp)
  80041f:	68 5a 35 80 00       	push   $0x80355a
  800424:	e8 69 03 00 00       	call   800792 <cprintf>
  800429:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80042c:	ff 45 e4             	incl   -0x1c(%ebp)
  80042f:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800433:	7e d2                	jle    800407 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800435:	83 ec 0c             	sub    $0xc,%esp
  800438:	68 69 35 80 00       	push   $0x803569
  80043d:	e8 50 03 00 00       	call   800792 <cprintf>
  800442:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800445:	a1 20 40 80 00       	mov    0x804020,%eax
  80044a:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800450:	83 ec 08             	sub    $0x8,%esp
  800453:	50                   	push   %eax
  800454:	68 70 35 80 00       	push   $0x803570
  800459:	e8 34 03 00 00       	call   800792 <cprintf>
  80045e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800461:	a1 20 40 80 00       	mov    0x804020,%eax
  800466:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  80046c:	83 ec 08             	sub    $0x8,%esp
  80046f:	50                   	push   %eax
  800470:	68 90 35 80 00       	push   $0x803590
  800475:	e8 18 03 00 00       	call   800792 <cprintf>
  80047a:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80047d:	83 ec 0c             	sub    $0xc,%esp
  800480:	68 50 34 80 00       	push   $0x803450
  800485:	e8 08 03 00 00       	call   800792 <cprintf>
  80048a:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80048d:	e8 cb 1e 00 00       	call   80235d <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800492:	e8 1f 00 00 00       	call   8004b6 <exit>
}
  800497:	90                   	nop
  800498:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80049b:	5b                   	pop    %ebx
  80049c:	5e                   	pop    %esi
  80049d:	5f                   	pop    %edi
  80049e:	5d                   	pop    %ebp
  80049f:	c3                   	ret    

008004a0 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8004a0:	55                   	push   %ebp
  8004a1:	89 e5                	mov    %esp,%ebp
  8004a3:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8004a6:	83 ec 0c             	sub    $0xc,%esp
  8004a9:	6a 00                	push   $0x0
  8004ab:	e8 d7 20 00 00       	call   802587 <sys_destroy_env>
  8004b0:	83 c4 10             	add    $0x10,%esp
}
  8004b3:	90                   	nop
  8004b4:	c9                   	leave  
  8004b5:	c3                   	ret    

008004b6 <exit>:

void
exit(void)
{
  8004b6:	55                   	push   %ebp
  8004b7:	89 e5                	mov    %esp,%ebp
  8004b9:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8004bc:	e8 2c 21 00 00       	call   8025ed <sys_exit_env>
}
  8004c1:	90                   	nop
  8004c2:	c9                   	leave  
  8004c3:	c3                   	ret    

008004c4 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8004c4:	55                   	push   %ebp
  8004c5:	89 e5                	mov    %esp,%ebp
  8004c7:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8004ca:	8d 45 10             	lea    0x10(%ebp),%eax
  8004cd:	83 c0 04             	add    $0x4,%eax
  8004d0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8004d3:	a1 28 41 90 00       	mov    0x904128,%eax
  8004d8:	85 c0                	test   %eax,%eax
  8004da:	74 16                	je     8004f2 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8004dc:	a1 28 41 90 00       	mov    0x904128,%eax
  8004e1:	83 ec 08             	sub    $0x8,%esp
  8004e4:	50                   	push   %eax
  8004e5:	68 7c 36 80 00       	push   $0x80367c
  8004ea:	e8 a3 02 00 00       	call   800792 <cprintf>
  8004ef:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8004f2:	a1 04 40 80 00       	mov    0x804004,%eax
  8004f7:	83 ec 0c             	sub    $0xc,%esp
  8004fa:	ff 75 0c             	pushl  0xc(%ebp)
  8004fd:	ff 75 08             	pushl  0x8(%ebp)
  800500:	50                   	push   %eax
  800501:	68 84 36 80 00       	push   $0x803684
  800506:	6a 74                	push   $0x74
  800508:	e8 b2 02 00 00       	call   8007bf <cprintf_colored>
  80050d:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800510:	8b 45 10             	mov    0x10(%ebp),%eax
  800513:	83 ec 08             	sub    $0x8,%esp
  800516:	ff 75 f4             	pushl  -0xc(%ebp)
  800519:	50                   	push   %eax
  80051a:	e8 04 02 00 00       	call   800723 <vcprintf>
  80051f:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800522:	83 ec 08             	sub    $0x8,%esp
  800525:	6a 00                	push   $0x0
  800527:	68 ac 36 80 00       	push   $0x8036ac
  80052c:	e8 f2 01 00 00       	call   800723 <vcprintf>
  800531:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800534:	e8 7d ff ff ff       	call   8004b6 <exit>

	// should not return here
	while (1) ;
  800539:	eb fe                	jmp    800539 <_panic+0x75>

0080053b <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80053b:	55                   	push   %ebp
  80053c:	89 e5                	mov    %esp,%ebp
  80053e:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800541:	a1 20 40 80 00       	mov    0x804020,%eax
  800546:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80054c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80054f:	39 c2                	cmp    %eax,%edx
  800551:	74 14                	je     800567 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800553:	83 ec 04             	sub    $0x4,%esp
  800556:	68 b0 36 80 00       	push   $0x8036b0
  80055b:	6a 26                	push   $0x26
  80055d:	68 fc 36 80 00       	push   $0x8036fc
  800562:	e8 5d ff ff ff       	call   8004c4 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800567:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80056e:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800575:	e9 c5 00 00 00       	jmp    80063f <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80057a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80057d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800584:	8b 45 08             	mov    0x8(%ebp),%eax
  800587:	01 d0                	add    %edx,%eax
  800589:	8b 00                	mov    (%eax),%eax
  80058b:	85 c0                	test   %eax,%eax
  80058d:	75 08                	jne    800597 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80058f:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800592:	e9 a5 00 00 00       	jmp    80063c <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800597:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80059e:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8005a5:	eb 69                	jmp    800610 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8005a7:	a1 20 40 80 00       	mov    0x804020,%eax
  8005ac:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8005b2:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8005b5:	89 d0                	mov    %edx,%eax
  8005b7:	01 c0                	add    %eax,%eax
  8005b9:	01 d0                	add    %edx,%eax
  8005bb:	c1 e0 03             	shl    $0x3,%eax
  8005be:	01 c8                	add    %ecx,%eax
  8005c0:	8a 40 04             	mov    0x4(%eax),%al
  8005c3:	84 c0                	test   %al,%al
  8005c5:	75 46                	jne    80060d <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8005c7:	a1 20 40 80 00       	mov    0x804020,%eax
  8005cc:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8005d2:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8005d5:	89 d0                	mov    %edx,%eax
  8005d7:	01 c0                	add    %eax,%eax
  8005d9:	01 d0                	add    %edx,%eax
  8005db:	c1 e0 03             	shl    $0x3,%eax
  8005de:	01 c8                	add    %ecx,%eax
  8005e0:	8b 00                	mov    (%eax),%eax
  8005e2:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8005e5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8005e8:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8005ed:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8005ef:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005f2:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8005f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8005fc:	01 c8                	add    %ecx,%eax
  8005fe:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800600:	39 c2                	cmp    %eax,%edx
  800602:	75 09                	jne    80060d <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800604:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80060b:	eb 15                	jmp    800622 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80060d:	ff 45 e8             	incl   -0x18(%ebp)
  800610:	a1 20 40 80 00       	mov    0x804020,%eax
  800615:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80061b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80061e:	39 c2                	cmp    %eax,%edx
  800620:	77 85                	ja     8005a7 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800622:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800626:	75 14                	jne    80063c <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800628:	83 ec 04             	sub    $0x4,%esp
  80062b:	68 08 37 80 00       	push   $0x803708
  800630:	6a 3a                	push   $0x3a
  800632:	68 fc 36 80 00       	push   $0x8036fc
  800637:	e8 88 fe ff ff       	call   8004c4 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80063c:	ff 45 f0             	incl   -0x10(%ebp)
  80063f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800642:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800645:	0f 8c 2f ff ff ff    	jl     80057a <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80064b:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800652:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800659:	eb 26                	jmp    800681 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80065b:	a1 20 40 80 00       	mov    0x804020,%eax
  800660:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800666:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800669:	89 d0                	mov    %edx,%eax
  80066b:	01 c0                	add    %eax,%eax
  80066d:	01 d0                	add    %edx,%eax
  80066f:	c1 e0 03             	shl    $0x3,%eax
  800672:	01 c8                	add    %ecx,%eax
  800674:	8a 40 04             	mov    0x4(%eax),%al
  800677:	3c 01                	cmp    $0x1,%al
  800679:	75 03                	jne    80067e <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80067b:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80067e:	ff 45 e0             	incl   -0x20(%ebp)
  800681:	a1 20 40 80 00       	mov    0x804020,%eax
  800686:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80068c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80068f:	39 c2                	cmp    %eax,%edx
  800691:	77 c8                	ja     80065b <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800693:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800696:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800699:	74 14                	je     8006af <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80069b:	83 ec 04             	sub    $0x4,%esp
  80069e:	68 5c 37 80 00       	push   $0x80375c
  8006a3:	6a 44                	push   $0x44
  8006a5:	68 fc 36 80 00       	push   $0x8036fc
  8006aa:	e8 15 fe ff ff       	call   8004c4 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8006af:	90                   	nop
  8006b0:	c9                   	leave  
  8006b1:	c3                   	ret    

008006b2 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8006b2:	55                   	push   %ebp
  8006b3:	89 e5                	mov    %esp,%ebp
  8006b5:	53                   	push   %ebx
  8006b6:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8006b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006bc:	8b 00                	mov    (%eax),%eax
  8006be:	8d 48 01             	lea    0x1(%eax),%ecx
  8006c1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006c4:	89 0a                	mov    %ecx,(%edx)
  8006c6:	8b 55 08             	mov    0x8(%ebp),%edx
  8006c9:	88 d1                	mov    %dl,%cl
  8006cb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006ce:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8006d2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006d5:	8b 00                	mov    (%eax),%eax
  8006d7:	3d ff 00 00 00       	cmp    $0xff,%eax
  8006dc:	75 30                	jne    80070e <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8006de:	8b 15 2c 41 90 00    	mov    0x90412c,%edx
  8006e4:	a0 40 40 90 00       	mov    0x904040,%al
  8006e9:	0f b6 c0             	movzbl %al,%eax
  8006ec:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8006ef:	8b 09                	mov    (%ecx),%ecx
  8006f1:	89 cb                	mov    %ecx,%ebx
  8006f3:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8006f6:	83 c1 08             	add    $0x8,%ecx
  8006f9:	52                   	push   %edx
  8006fa:	50                   	push   %eax
  8006fb:	53                   	push   %ebx
  8006fc:	51                   	push   %ecx
  8006fd:	e8 fd 1b 00 00       	call   8022ff <sys_cputs>
  800702:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800705:	8b 45 0c             	mov    0xc(%ebp),%eax
  800708:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80070e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800711:	8b 40 04             	mov    0x4(%eax),%eax
  800714:	8d 50 01             	lea    0x1(%eax),%edx
  800717:	8b 45 0c             	mov    0xc(%ebp),%eax
  80071a:	89 50 04             	mov    %edx,0x4(%eax)
}
  80071d:	90                   	nop
  80071e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800721:	c9                   	leave  
  800722:	c3                   	ret    

00800723 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800723:	55                   	push   %ebp
  800724:	89 e5                	mov    %esp,%ebp
  800726:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80072c:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800733:	00 00 00 
	b.cnt = 0;
  800736:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80073d:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800740:	ff 75 0c             	pushl  0xc(%ebp)
  800743:	ff 75 08             	pushl  0x8(%ebp)
  800746:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80074c:	50                   	push   %eax
  80074d:	68 b2 06 80 00       	push   $0x8006b2
  800752:	e8 5a 02 00 00       	call   8009b1 <vprintfmt>
  800757:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80075a:	8b 15 2c 41 90 00    	mov    0x90412c,%edx
  800760:	a0 40 40 90 00       	mov    0x904040,%al
  800765:	0f b6 c0             	movzbl %al,%eax
  800768:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  80076e:	52                   	push   %edx
  80076f:	50                   	push   %eax
  800770:	51                   	push   %ecx
  800771:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800777:	83 c0 08             	add    $0x8,%eax
  80077a:	50                   	push   %eax
  80077b:	e8 7f 1b 00 00       	call   8022ff <sys_cputs>
  800780:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800783:	c6 05 40 40 90 00 00 	movb   $0x0,0x904040
	return b.cnt;
  80078a:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800790:	c9                   	leave  
  800791:	c3                   	ret    

00800792 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800792:	55                   	push   %ebp
  800793:	89 e5                	mov    %esp,%ebp
  800795:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800798:	c6 05 40 40 90 00 01 	movb   $0x1,0x904040
	va_start(ap, fmt);
  80079f:	8d 45 0c             	lea    0xc(%ebp),%eax
  8007a2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8007a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a8:	83 ec 08             	sub    $0x8,%esp
  8007ab:	ff 75 f4             	pushl  -0xc(%ebp)
  8007ae:	50                   	push   %eax
  8007af:	e8 6f ff ff ff       	call   800723 <vcprintf>
  8007b4:	83 c4 10             	add    $0x10,%esp
  8007b7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8007ba:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8007bd:	c9                   	leave  
  8007be:	c3                   	ret    

008007bf <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8007bf:	55                   	push   %ebp
  8007c0:	89 e5                	mov    %esp,%ebp
  8007c2:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8007c5:	c6 05 40 40 90 00 01 	movb   $0x1,0x904040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8007cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8007cf:	c1 e0 08             	shl    $0x8,%eax
  8007d2:	a3 2c 41 90 00       	mov    %eax,0x90412c
	va_start(ap, fmt);
  8007d7:	8d 45 0c             	lea    0xc(%ebp),%eax
  8007da:	83 c0 04             	add    $0x4,%eax
  8007dd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8007e0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007e3:	83 ec 08             	sub    $0x8,%esp
  8007e6:	ff 75 f4             	pushl  -0xc(%ebp)
  8007e9:	50                   	push   %eax
  8007ea:	e8 34 ff ff ff       	call   800723 <vcprintf>
  8007ef:	83 c4 10             	add    $0x10,%esp
  8007f2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8007f5:	c7 05 2c 41 90 00 00 	movl   $0x700,0x90412c
  8007fc:	07 00 00 

	return cnt;
  8007ff:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800802:	c9                   	leave  
  800803:	c3                   	ret    

00800804 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800804:	55                   	push   %ebp
  800805:	89 e5                	mov    %esp,%ebp
  800807:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80080a:	e8 34 1b 00 00       	call   802343 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80080f:	8d 45 0c             	lea    0xc(%ebp),%eax
  800812:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800815:	8b 45 08             	mov    0x8(%ebp),%eax
  800818:	83 ec 08             	sub    $0x8,%esp
  80081b:	ff 75 f4             	pushl  -0xc(%ebp)
  80081e:	50                   	push   %eax
  80081f:	e8 ff fe ff ff       	call   800723 <vcprintf>
  800824:	83 c4 10             	add    $0x10,%esp
  800827:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80082a:	e8 2e 1b 00 00       	call   80235d <sys_unlock_cons>
	return cnt;
  80082f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800832:	c9                   	leave  
  800833:	c3                   	ret    

00800834 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800834:	55                   	push   %ebp
  800835:	89 e5                	mov    %esp,%ebp
  800837:	53                   	push   %ebx
  800838:	83 ec 14             	sub    $0x14,%esp
  80083b:	8b 45 10             	mov    0x10(%ebp),%eax
  80083e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800841:	8b 45 14             	mov    0x14(%ebp),%eax
  800844:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800847:	8b 45 18             	mov    0x18(%ebp),%eax
  80084a:	ba 00 00 00 00       	mov    $0x0,%edx
  80084f:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800852:	77 55                	ja     8008a9 <printnum+0x75>
  800854:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800857:	72 05                	jb     80085e <printnum+0x2a>
  800859:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80085c:	77 4b                	ja     8008a9 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80085e:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800861:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800864:	8b 45 18             	mov    0x18(%ebp),%eax
  800867:	ba 00 00 00 00       	mov    $0x0,%edx
  80086c:	52                   	push   %edx
  80086d:	50                   	push   %eax
  80086e:	ff 75 f4             	pushl  -0xc(%ebp)
  800871:	ff 75 f0             	pushl  -0x10(%ebp)
  800874:	e8 2f 28 00 00       	call   8030a8 <__udivdi3>
  800879:	83 c4 10             	add    $0x10,%esp
  80087c:	83 ec 04             	sub    $0x4,%esp
  80087f:	ff 75 20             	pushl  0x20(%ebp)
  800882:	53                   	push   %ebx
  800883:	ff 75 18             	pushl  0x18(%ebp)
  800886:	52                   	push   %edx
  800887:	50                   	push   %eax
  800888:	ff 75 0c             	pushl  0xc(%ebp)
  80088b:	ff 75 08             	pushl  0x8(%ebp)
  80088e:	e8 a1 ff ff ff       	call   800834 <printnum>
  800893:	83 c4 20             	add    $0x20,%esp
  800896:	eb 1a                	jmp    8008b2 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800898:	83 ec 08             	sub    $0x8,%esp
  80089b:	ff 75 0c             	pushl  0xc(%ebp)
  80089e:	ff 75 20             	pushl  0x20(%ebp)
  8008a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a4:	ff d0                	call   *%eax
  8008a6:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8008a9:	ff 4d 1c             	decl   0x1c(%ebp)
  8008ac:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8008b0:	7f e6                	jg     800898 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8008b2:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8008b5:	bb 00 00 00 00       	mov    $0x0,%ebx
  8008ba:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008bd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008c0:	53                   	push   %ebx
  8008c1:	51                   	push   %ecx
  8008c2:	52                   	push   %edx
  8008c3:	50                   	push   %eax
  8008c4:	e8 ef 28 00 00       	call   8031b8 <__umoddi3>
  8008c9:	83 c4 10             	add    $0x10,%esp
  8008cc:	05 d4 39 80 00       	add    $0x8039d4,%eax
  8008d1:	8a 00                	mov    (%eax),%al
  8008d3:	0f be c0             	movsbl %al,%eax
  8008d6:	83 ec 08             	sub    $0x8,%esp
  8008d9:	ff 75 0c             	pushl  0xc(%ebp)
  8008dc:	50                   	push   %eax
  8008dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e0:	ff d0                	call   *%eax
  8008e2:	83 c4 10             	add    $0x10,%esp
}
  8008e5:	90                   	nop
  8008e6:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8008e9:	c9                   	leave  
  8008ea:	c3                   	ret    

008008eb <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8008eb:	55                   	push   %ebp
  8008ec:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8008ee:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8008f2:	7e 1c                	jle    800910 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8008f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8008f7:	8b 00                	mov    (%eax),%eax
  8008f9:	8d 50 08             	lea    0x8(%eax),%edx
  8008fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ff:	89 10                	mov    %edx,(%eax)
  800901:	8b 45 08             	mov    0x8(%ebp),%eax
  800904:	8b 00                	mov    (%eax),%eax
  800906:	83 e8 08             	sub    $0x8,%eax
  800909:	8b 50 04             	mov    0x4(%eax),%edx
  80090c:	8b 00                	mov    (%eax),%eax
  80090e:	eb 40                	jmp    800950 <getuint+0x65>
	else if (lflag)
  800910:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800914:	74 1e                	je     800934 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800916:	8b 45 08             	mov    0x8(%ebp),%eax
  800919:	8b 00                	mov    (%eax),%eax
  80091b:	8d 50 04             	lea    0x4(%eax),%edx
  80091e:	8b 45 08             	mov    0x8(%ebp),%eax
  800921:	89 10                	mov    %edx,(%eax)
  800923:	8b 45 08             	mov    0x8(%ebp),%eax
  800926:	8b 00                	mov    (%eax),%eax
  800928:	83 e8 04             	sub    $0x4,%eax
  80092b:	8b 00                	mov    (%eax),%eax
  80092d:	ba 00 00 00 00       	mov    $0x0,%edx
  800932:	eb 1c                	jmp    800950 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800934:	8b 45 08             	mov    0x8(%ebp),%eax
  800937:	8b 00                	mov    (%eax),%eax
  800939:	8d 50 04             	lea    0x4(%eax),%edx
  80093c:	8b 45 08             	mov    0x8(%ebp),%eax
  80093f:	89 10                	mov    %edx,(%eax)
  800941:	8b 45 08             	mov    0x8(%ebp),%eax
  800944:	8b 00                	mov    (%eax),%eax
  800946:	83 e8 04             	sub    $0x4,%eax
  800949:	8b 00                	mov    (%eax),%eax
  80094b:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800950:	5d                   	pop    %ebp
  800951:	c3                   	ret    

00800952 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800952:	55                   	push   %ebp
  800953:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800955:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800959:	7e 1c                	jle    800977 <getint+0x25>
		return va_arg(*ap, long long);
  80095b:	8b 45 08             	mov    0x8(%ebp),%eax
  80095e:	8b 00                	mov    (%eax),%eax
  800960:	8d 50 08             	lea    0x8(%eax),%edx
  800963:	8b 45 08             	mov    0x8(%ebp),%eax
  800966:	89 10                	mov    %edx,(%eax)
  800968:	8b 45 08             	mov    0x8(%ebp),%eax
  80096b:	8b 00                	mov    (%eax),%eax
  80096d:	83 e8 08             	sub    $0x8,%eax
  800970:	8b 50 04             	mov    0x4(%eax),%edx
  800973:	8b 00                	mov    (%eax),%eax
  800975:	eb 38                	jmp    8009af <getint+0x5d>
	else if (lflag)
  800977:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80097b:	74 1a                	je     800997 <getint+0x45>
		return va_arg(*ap, long);
  80097d:	8b 45 08             	mov    0x8(%ebp),%eax
  800980:	8b 00                	mov    (%eax),%eax
  800982:	8d 50 04             	lea    0x4(%eax),%edx
  800985:	8b 45 08             	mov    0x8(%ebp),%eax
  800988:	89 10                	mov    %edx,(%eax)
  80098a:	8b 45 08             	mov    0x8(%ebp),%eax
  80098d:	8b 00                	mov    (%eax),%eax
  80098f:	83 e8 04             	sub    $0x4,%eax
  800992:	8b 00                	mov    (%eax),%eax
  800994:	99                   	cltd   
  800995:	eb 18                	jmp    8009af <getint+0x5d>
	else
		return va_arg(*ap, int);
  800997:	8b 45 08             	mov    0x8(%ebp),%eax
  80099a:	8b 00                	mov    (%eax),%eax
  80099c:	8d 50 04             	lea    0x4(%eax),%edx
  80099f:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a2:	89 10                	mov    %edx,(%eax)
  8009a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a7:	8b 00                	mov    (%eax),%eax
  8009a9:	83 e8 04             	sub    $0x4,%eax
  8009ac:	8b 00                	mov    (%eax),%eax
  8009ae:	99                   	cltd   
}
  8009af:	5d                   	pop    %ebp
  8009b0:	c3                   	ret    

008009b1 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8009b1:	55                   	push   %ebp
  8009b2:	89 e5                	mov    %esp,%ebp
  8009b4:	56                   	push   %esi
  8009b5:	53                   	push   %ebx
  8009b6:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8009b9:	eb 17                	jmp    8009d2 <vprintfmt+0x21>
			if (ch == '\0')
  8009bb:	85 db                	test   %ebx,%ebx
  8009bd:	0f 84 c1 03 00 00    	je     800d84 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8009c3:	83 ec 08             	sub    $0x8,%esp
  8009c6:	ff 75 0c             	pushl  0xc(%ebp)
  8009c9:	53                   	push   %ebx
  8009ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8009cd:	ff d0                	call   *%eax
  8009cf:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8009d2:	8b 45 10             	mov    0x10(%ebp),%eax
  8009d5:	8d 50 01             	lea    0x1(%eax),%edx
  8009d8:	89 55 10             	mov    %edx,0x10(%ebp)
  8009db:	8a 00                	mov    (%eax),%al
  8009dd:	0f b6 d8             	movzbl %al,%ebx
  8009e0:	83 fb 25             	cmp    $0x25,%ebx
  8009e3:	75 d6                	jne    8009bb <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8009e5:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8009e9:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8009f0:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8009f7:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8009fe:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800a05:	8b 45 10             	mov    0x10(%ebp),%eax
  800a08:	8d 50 01             	lea    0x1(%eax),%edx
  800a0b:	89 55 10             	mov    %edx,0x10(%ebp)
  800a0e:	8a 00                	mov    (%eax),%al
  800a10:	0f b6 d8             	movzbl %al,%ebx
  800a13:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800a16:	83 f8 5b             	cmp    $0x5b,%eax
  800a19:	0f 87 3d 03 00 00    	ja     800d5c <vprintfmt+0x3ab>
  800a1f:	8b 04 85 f8 39 80 00 	mov    0x8039f8(,%eax,4),%eax
  800a26:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800a28:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800a2c:	eb d7                	jmp    800a05 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800a2e:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800a32:	eb d1                	jmp    800a05 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a34:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800a3b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a3e:	89 d0                	mov    %edx,%eax
  800a40:	c1 e0 02             	shl    $0x2,%eax
  800a43:	01 d0                	add    %edx,%eax
  800a45:	01 c0                	add    %eax,%eax
  800a47:	01 d8                	add    %ebx,%eax
  800a49:	83 e8 30             	sub    $0x30,%eax
  800a4c:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800a4f:	8b 45 10             	mov    0x10(%ebp),%eax
  800a52:	8a 00                	mov    (%eax),%al
  800a54:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800a57:	83 fb 2f             	cmp    $0x2f,%ebx
  800a5a:	7e 3e                	jle    800a9a <vprintfmt+0xe9>
  800a5c:	83 fb 39             	cmp    $0x39,%ebx
  800a5f:	7f 39                	jg     800a9a <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a61:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800a64:	eb d5                	jmp    800a3b <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800a66:	8b 45 14             	mov    0x14(%ebp),%eax
  800a69:	83 c0 04             	add    $0x4,%eax
  800a6c:	89 45 14             	mov    %eax,0x14(%ebp)
  800a6f:	8b 45 14             	mov    0x14(%ebp),%eax
  800a72:	83 e8 04             	sub    $0x4,%eax
  800a75:	8b 00                	mov    (%eax),%eax
  800a77:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800a7a:	eb 1f                	jmp    800a9b <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800a7c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a80:	79 83                	jns    800a05 <vprintfmt+0x54>
				width = 0;
  800a82:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800a89:	e9 77 ff ff ff       	jmp    800a05 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800a8e:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800a95:	e9 6b ff ff ff       	jmp    800a05 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800a9a:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800a9b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a9f:	0f 89 60 ff ff ff    	jns    800a05 <vprintfmt+0x54>
				width = precision, precision = -1;
  800aa5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800aa8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800aab:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800ab2:	e9 4e ff ff ff       	jmp    800a05 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800ab7:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800aba:	e9 46 ff ff ff       	jmp    800a05 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800abf:	8b 45 14             	mov    0x14(%ebp),%eax
  800ac2:	83 c0 04             	add    $0x4,%eax
  800ac5:	89 45 14             	mov    %eax,0x14(%ebp)
  800ac8:	8b 45 14             	mov    0x14(%ebp),%eax
  800acb:	83 e8 04             	sub    $0x4,%eax
  800ace:	8b 00                	mov    (%eax),%eax
  800ad0:	83 ec 08             	sub    $0x8,%esp
  800ad3:	ff 75 0c             	pushl  0xc(%ebp)
  800ad6:	50                   	push   %eax
  800ad7:	8b 45 08             	mov    0x8(%ebp),%eax
  800ada:	ff d0                	call   *%eax
  800adc:	83 c4 10             	add    $0x10,%esp
			break;
  800adf:	e9 9b 02 00 00       	jmp    800d7f <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800ae4:	8b 45 14             	mov    0x14(%ebp),%eax
  800ae7:	83 c0 04             	add    $0x4,%eax
  800aea:	89 45 14             	mov    %eax,0x14(%ebp)
  800aed:	8b 45 14             	mov    0x14(%ebp),%eax
  800af0:	83 e8 04             	sub    $0x4,%eax
  800af3:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800af5:	85 db                	test   %ebx,%ebx
  800af7:	79 02                	jns    800afb <vprintfmt+0x14a>
				err = -err;
  800af9:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800afb:	83 fb 64             	cmp    $0x64,%ebx
  800afe:	7f 0b                	jg     800b0b <vprintfmt+0x15a>
  800b00:	8b 34 9d 40 38 80 00 	mov    0x803840(,%ebx,4),%esi
  800b07:	85 f6                	test   %esi,%esi
  800b09:	75 19                	jne    800b24 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800b0b:	53                   	push   %ebx
  800b0c:	68 e5 39 80 00       	push   $0x8039e5
  800b11:	ff 75 0c             	pushl  0xc(%ebp)
  800b14:	ff 75 08             	pushl  0x8(%ebp)
  800b17:	e8 70 02 00 00       	call   800d8c <printfmt>
  800b1c:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800b1f:	e9 5b 02 00 00       	jmp    800d7f <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800b24:	56                   	push   %esi
  800b25:	68 ee 39 80 00       	push   $0x8039ee
  800b2a:	ff 75 0c             	pushl  0xc(%ebp)
  800b2d:	ff 75 08             	pushl  0x8(%ebp)
  800b30:	e8 57 02 00 00       	call   800d8c <printfmt>
  800b35:	83 c4 10             	add    $0x10,%esp
			break;
  800b38:	e9 42 02 00 00       	jmp    800d7f <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800b3d:	8b 45 14             	mov    0x14(%ebp),%eax
  800b40:	83 c0 04             	add    $0x4,%eax
  800b43:	89 45 14             	mov    %eax,0x14(%ebp)
  800b46:	8b 45 14             	mov    0x14(%ebp),%eax
  800b49:	83 e8 04             	sub    $0x4,%eax
  800b4c:	8b 30                	mov    (%eax),%esi
  800b4e:	85 f6                	test   %esi,%esi
  800b50:	75 05                	jne    800b57 <vprintfmt+0x1a6>
				p = "(null)";
  800b52:	be f1 39 80 00       	mov    $0x8039f1,%esi
			if (width > 0 && padc != '-')
  800b57:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b5b:	7e 6d                	jle    800bca <vprintfmt+0x219>
  800b5d:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800b61:	74 67                	je     800bca <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800b63:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b66:	83 ec 08             	sub    $0x8,%esp
  800b69:	50                   	push   %eax
  800b6a:	56                   	push   %esi
  800b6b:	e8 1e 03 00 00       	call   800e8e <strnlen>
  800b70:	83 c4 10             	add    $0x10,%esp
  800b73:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800b76:	eb 16                	jmp    800b8e <vprintfmt+0x1dd>
					putch(padc, putdat);
  800b78:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800b7c:	83 ec 08             	sub    $0x8,%esp
  800b7f:	ff 75 0c             	pushl  0xc(%ebp)
  800b82:	50                   	push   %eax
  800b83:	8b 45 08             	mov    0x8(%ebp),%eax
  800b86:	ff d0                	call   *%eax
  800b88:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800b8b:	ff 4d e4             	decl   -0x1c(%ebp)
  800b8e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b92:	7f e4                	jg     800b78 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800b94:	eb 34                	jmp    800bca <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800b96:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800b9a:	74 1c                	je     800bb8 <vprintfmt+0x207>
  800b9c:	83 fb 1f             	cmp    $0x1f,%ebx
  800b9f:	7e 05                	jle    800ba6 <vprintfmt+0x1f5>
  800ba1:	83 fb 7e             	cmp    $0x7e,%ebx
  800ba4:	7e 12                	jle    800bb8 <vprintfmt+0x207>
					putch('?', putdat);
  800ba6:	83 ec 08             	sub    $0x8,%esp
  800ba9:	ff 75 0c             	pushl  0xc(%ebp)
  800bac:	6a 3f                	push   $0x3f
  800bae:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb1:	ff d0                	call   *%eax
  800bb3:	83 c4 10             	add    $0x10,%esp
  800bb6:	eb 0f                	jmp    800bc7 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800bb8:	83 ec 08             	sub    $0x8,%esp
  800bbb:	ff 75 0c             	pushl  0xc(%ebp)
  800bbe:	53                   	push   %ebx
  800bbf:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc2:	ff d0                	call   *%eax
  800bc4:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800bc7:	ff 4d e4             	decl   -0x1c(%ebp)
  800bca:	89 f0                	mov    %esi,%eax
  800bcc:	8d 70 01             	lea    0x1(%eax),%esi
  800bcf:	8a 00                	mov    (%eax),%al
  800bd1:	0f be d8             	movsbl %al,%ebx
  800bd4:	85 db                	test   %ebx,%ebx
  800bd6:	74 24                	je     800bfc <vprintfmt+0x24b>
  800bd8:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800bdc:	78 b8                	js     800b96 <vprintfmt+0x1e5>
  800bde:	ff 4d e0             	decl   -0x20(%ebp)
  800be1:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800be5:	79 af                	jns    800b96 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800be7:	eb 13                	jmp    800bfc <vprintfmt+0x24b>
				putch(' ', putdat);
  800be9:	83 ec 08             	sub    $0x8,%esp
  800bec:	ff 75 0c             	pushl  0xc(%ebp)
  800bef:	6a 20                	push   $0x20
  800bf1:	8b 45 08             	mov    0x8(%ebp),%eax
  800bf4:	ff d0                	call   *%eax
  800bf6:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800bf9:	ff 4d e4             	decl   -0x1c(%ebp)
  800bfc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c00:	7f e7                	jg     800be9 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800c02:	e9 78 01 00 00       	jmp    800d7f <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800c07:	83 ec 08             	sub    $0x8,%esp
  800c0a:	ff 75 e8             	pushl  -0x18(%ebp)
  800c0d:	8d 45 14             	lea    0x14(%ebp),%eax
  800c10:	50                   	push   %eax
  800c11:	e8 3c fd ff ff       	call   800952 <getint>
  800c16:	83 c4 10             	add    $0x10,%esp
  800c19:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c1c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800c1f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c22:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c25:	85 d2                	test   %edx,%edx
  800c27:	79 23                	jns    800c4c <vprintfmt+0x29b>
				putch('-', putdat);
  800c29:	83 ec 08             	sub    $0x8,%esp
  800c2c:	ff 75 0c             	pushl  0xc(%ebp)
  800c2f:	6a 2d                	push   $0x2d
  800c31:	8b 45 08             	mov    0x8(%ebp),%eax
  800c34:	ff d0                	call   *%eax
  800c36:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800c39:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c3c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c3f:	f7 d8                	neg    %eax
  800c41:	83 d2 00             	adc    $0x0,%edx
  800c44:	f7 da                	neg    %edx
  800c46:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c49:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800c4c:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800c53:	e9 bc 00 00 00       	jmp    800d14 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800c58:	83 ec 08             	sub    $0x8,%esp
  800c5b:	ff 75 e8             	pushl  -0x18(%ebp)
  800c5e:	8d 45 14             	lea    0x14(%ebp),%eax
  800c61:	50                   	push   %eax
  800c62:	e8 84 fc ff ff       	call   8008eb <getuint>
  800c67:	83 c4 10             	add    $0x10,%esp
  800c6a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c6d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800c70:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800c77:	e9 98 00 00 00       	jmp    800d14 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800c7c:	83 ec 08             	sub    $0x8,%esp
  800c7f:	ff 75 0c             	pushl  0xc(%ebp)
  800c82:	6a 58                	push   $0x58
  800c84:	8b 45 08             	mov    0x8(%ebp),%eax
  800c87:	ff d0                	call   *%eax
  800c89:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800c8c:	83 ec 08             	sub    $0x8,%esp
  800c8f:	ff 75 0c             	pushl  0xc(%ebp)
  800c92:	6a 58                	push   $0x58
  800c94:	8b 45 08             	mov    0x8(%ebp),%eax
  800c97:	ff d0                	call   *%eax
  800c99:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800c9c:	83 ec 08             	sub    $0x8,%esp
  800c9f:	ff 75 0c             	pushl  0xc(%ebp)
  800ca2:	6a 58                	push   $0x58
  800ca4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca7:	ff d0                	call   *%eax
  800ca9:	83 c4 10             	add    $0x10,%esp
			break;
  800cac:	e9 ce 00 00 00       	jmp    800d7f <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800cb1:	83 ec 08             	sub    $0x8,%esp
  800cb4:	ff 75 0c             	pushl  0xc(%ebp)
  800cb7:	6a 30                	push   $0x30
  800cb9:	8b 45 08             	mov    0x8(%ebp),%eax
  800cbc:	ff d0                	call   *%eax
  800cbe:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800cc1:	83 ec 08             	sub    $0x8,%esp
  800cc4:	ff 75 0c             	pushl  0xc(%ebp)
  800cc7:	6a 78                	push   $0x78
  800cc9:	8b 45 08             	mov    0x8(%ebp),%eax
  800ccc:	ff d0                	call   *%eax
  800cce:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800cd1:	8b 45 14             	mov    0x14(%ebp),%eax
  800cd4:	83 c0 04             	add    $0x4,%eax
  800cd7:	89 45 14             	mov    %eax,0x14(%ebp)
  800cda:	8b 45 14             	mov    0x14(%ebp),%eax
  800cdd:	83 e8 04             	sub    $0x4,%eax
  800ce0:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800ce2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ce5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800cec:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800cf3:	eb 1f                	jmp    800d14 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800cf5:	83 ec 08             	sub    $0x8,%esp
  800cf8:	ff 75 e8             	pushl  -0x18(%ebp)
  800cfb:	8d 45 14             	lea    0x14(%ebp),%eax
  800cfe:	50                   	push   %eax
  800cff:	e8 e7 fb ff ff       	call   8008eb <getuint>
  800d04:	83 c4 10             	add    $0x10,%esp
  800d07:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d0a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800d0d:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800d14:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800d18:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d1b:	83 ec 04             	sub    $0x4,%esp
  800d1e:	52                   	push   %edx
  800d1f:	ff 75 e4             	pushl  -0x1c(%ebp)
  800d22:	50                   	push   %eax
  800d23:	ff 75 f4             	pushl  -0xc(%ebp)
  800d26:	ff 75 f0             	pushl  -0x10(%ebp)
  800d29:	ff 75 0c             	pushl  0xc(%ebp)
  800d2c:	ff 75 08             	pushl  0x8(%ebp)
  800d2f:	e8 00 fb ff ff       	call   800834 <printnum>
  800d34:	83 c4 20             	add    $0x20,%esp
			break;
  800d37:	eb 46                	jmp    800d7f <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800d39:	83 ec 08             	sub    $0x8,%esp
  800d3c:	ff 75 0c             	pushl  0xc(%ebp)
  800d3f:	53                   	push   %ebx
  800d40:	8b 45 08             	mov    0x8(%ebp),%eax
  800d43:	ff d0                	call   *%eax
  800d45:	83 c4 10             	add    $0x10,%esp
			break;
  800d48:	eb 35                	jmp    800d7f <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800d4a:	c6 05 40 40 90 00 00 	movb   $0x0,0x904040
			break;
  800d51:	eb 2c                	jmp    800d7f <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800d53:	c6 05 40 40 90 00 01 	movb   $0x1,0x904040
			break;
  800d5a:	eb 23                	jmp    800d7f <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800d5c:	83 ec 08             	sub    $0x8,%esp
  800d5f:	ff 75 0c             	pushl  0xc(%ebp)
  800d62:	6a 25                	push   $0x25
  800d64:	8b 45 08             	mov    0x8(%ebp),%eax
  800d67:	ff d0                	call   *%eax
  800d69:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800d6c:	ff 4d 10             	decl   0x10(%ebp)
  800d6f:	eb 03                	jmp    800d74 <vprintfmt+0x3c3>
  800d71:	ff 4d 10             	decl   0x10(%ebp)
  800d74:	8b 45 10             	mov    0x10(%ebp),%eax
  800d77:	48                   	dec    %eax
  800d78:	8a 00                	mov    (%eax),%al
  800d7a:	3c 25                	cmp    $0x25,%al
  800d7c:	75 f3                	jne    800d71 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800d7e:	90                   	nop
		}
	}
  800d7f:	e9 35 fc ff ff       	jmp    8009b9 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800d84:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800d85:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800d88:	5b                   	pop    %ebx
  800d89:	5e                   	pop    %esi
  800d8a:	5d                   	pop    %ebp
  800d8b:	c3                   	ret    

00800d8c <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800d8c:	55                   	push   %ebp
  800d8d:	89 e5                	mov    %esp,%ebp
  800d8f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800d92:	8d 45 10             	lea    0x10(%ebp),%eax
  800d95:	83 c0 04             	add    $0x4,%eax
  800d98:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800d9b:	8b 45 10             	mov    0x10(%ebp),%eax
  800d9e:	ff 75 f4             	pushl  -0xc(%ebp)
  800da1:	50                   	push   %eax
  800da2:	ff 75 0c             	pushl  0xc(%ebp)
  800da5:	ff 75 08             	pushl  0x8(%ebp)
  800da8:	e8 04 fc ff ff       	call   8009b1 <vprintfmt>
  800dad:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800db0:	90                   	nop
  800db1:	c9                   	leave  
  800db2:	c3                   	ret    

00800db3 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800db3:	55                   	push   %ebp
  800db4:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800db6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800db9:	8b 40 08             	mov    0x8(%eax),%eax
  800dbc:	8d 50 01             	lea    0x1(%eax),%edx
  800dbf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dc2:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800dc5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dc8:	8b 10                	mov    (%eax),%edx
  800dca:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dcd:	8b 40 04             	mov    0x4(%eax),%eax
  800dd0:	39 c2                	cmp    %eax,%edx
  800dd2:	73 12                	jae    800de6 <sprintputch+0x33>
		*b->buf++ = ch;
  800dd4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dd7:	8b 00                	mov    (%eax),%eax
  800dd9:	8d 48 01             	lea    0x1(%eax),%ecx
  800ddc:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ddf:	89 0a                	mov    %ecx,(%edx)
  800de1:	8b 55 08             	mov    0x8(%ebp),%edx
  800de4:	88 10                	mov    %dl,(%eax)
}
  800de6:	90                   	nop
  800de7:	5d                   	pop    %ebp
  800de8:	c3                   	ret    

00800de9 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800de9:	55                   	push   %ebp
  800dea:	89 e5                	mov    %esp,%ebp
  800dec:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800def:	8b 45 08             	mov    0x8(%ebp),%eax
  800df2:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800df5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800df8:	8d 50 ff             	lea    -0x1(%eax),%edx
  800dfb:	8b 45 08             	mov    0x8(%ebp),%eax
  800dfe:	01 d0                	add    %edx,%eax
  800e00:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e03:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800e0a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800e0e:	74 06                	je     800e16 <vsnprintf+0x2d>
  800e10:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e14:	7f 07                	jg     800e1d <vsnprintf+0x34>
		return -E_INVAL;
  800e16:	b8 03 00 00 00       	mov    $0x3,%eax
  800e1b:	eb 20                	jmp    800e3d <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800e1d:	ff 75 14             	pushl  0x14(%ebp)
  800e20:	ff 75 10             	pushl  0x10(%ebp)
  800e23:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800e26:	50                   	push   %eax
  800e27:	68 b3 0d 80 00       	push   $0x800db3
  800e2c:	e8 80 fb ff ff       	call   8009b1 <vprintfmt>
  800e31:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800e34:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800e37:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800e3a:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800e3d:	c9                   	leave  
  800e3e:	c3                   	ret    

00800e3f <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800e3f:	55                   	push   %ebp
  800e40:	89 e5                	mov    %esp,%ebp
  800e42:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800e45:	8d 45 10             	lea    0x10(%ebp),%eax
  800e48:	83 c0 04             	add    $0x4,%eax
  800e4b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800e4e:	8b 45 10             	mov    0x10(%ebp),%eax
  800e51:	ff 75 f4             	pushl  -0xc(%ebp)
  800e54:	50                   	push   %eax
  800e55:	ff 75 0c             	pushl  0xc(%ebp)
  800e58:	ff 75 08             	pushl  0x8(%ebp)
  800e5b:	e8 89 ff ff ff       	call   800de9 <vsnprintf>
  800e60:	83 c4 10             	add    $0x10,%esp
  800e63:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800e66:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800e69:	c9                   	leave  
  800e6a:	c3                   	ret    

00800e6b <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800e6b:	55                   	push   %ebp
  800e6c:	89 e5                	mov    %esp,%ebp
  800e6e:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800e71:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e78:	eb 06                	jmp    800e80 <strlen+0x15>
		n++;
  800e7a:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800e7d:	ff 45 08             	incl   0x8(%ebp)
  800e80:	8b 45 08             	mov    0x8(%ebp),%eax
  800e83:	8a 00                	mov    (%eax),%al
  800e85:	84 c0                	test   %al,%al
  800e87:	75 f1                	jne    800e7a <strlen+0xf>
		n++;
	return n;
  800e89:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e8c:	c9                   	leave  
  800e8d:	c3                   	ret    

00800e8e <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800e8e:	55                   	push   %ebp
  800e8f:	89 e5                	mov    %esp,%ebp
  800e91:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800e94:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e9b:	eb 09                	jmp    800ea6 <strnlen+0x18>
		n++;
  800e9d:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ea0:	ff 45 08             	incl   0x8(%ebp)
  800ea3:	ff 4d 0c             	decl   0xc(%ebp)
  800ea6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800eaa:	74 09                	je     800eb5 <strnlen+0x27>
  800eac:	8b 45 08             	mov    0x8(%ebp),%eax
  800eaf:	8a 00                	mov    (%eax),%al
  800eb1:	84 c0                	test   %al,%al
  800eb3:	75 e8                	jne    800e9d <strnlen+0xf>
		n++;
	return n;
  800eb5:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800eb8:	c9                   	leave  
  800eb9:	c3                   	ret    

00800eba <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800eba:	55                   	push   %ebp
  800ebb:	89 e5                	mov    %esp,%ebp
  800ebd:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800ec0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800ec6:	90                   	nop
  800ec7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eca:	8d 50 01             	lea    0x1(%eax),%edx
  800ecd:	89 55 08             	mov    %edx,0x8(%ebp)
  800ed0:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ed3:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ed6:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800ed9:	8a 12                	mov    (%edx),%dl
  800edb:	88 10                	mov    %dl,(%eax)
  800edd:	8a 00                	mov    (%eax),%al
  800edf:	84 c0                	test   %al,%al
  800ee1:	75 e4                	jne    800ec7 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800ee3:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ee6:	c9                   	leave  
  800ee7:	c3                   	ret    

00800ee8 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800ee8:	55                   	push   %ebp
  800ee9:	89 e5                	mov    %esp,%ebp
  800eeb:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800eee:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef1:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800ef4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800efb:	eb 1f                	jmp    800f1c <strncpy+0x34>
		*dst++ = *src;
  800efd:	8b 45 08             	mov    0x8(%ebp),%eax
  800f00:	8d 50 01             	lea    0x1(%eax),%edx
  800f03:	89 55 08             	mov    %edx,0x8(%ebp)
  800f06:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f09:	8a 12                	mov    (%edx),%dl
  800f0b:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800f0d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f10:	8a 00                	mov    (%eax),%al
  800f12:	84 c0                	test   %al,%al
  800f14:	74 03                	je     800f19 <strncpy+0x31>
			src++;
  800f16:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800f19:	ff 45 fc             	incl   -0x4(%ebp)
  800f1c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f1f:	3b 45 10             	cmp    0x10(%ebp),%eax
  800f22:	72 d9                	jb     800efd <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800f24:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800f27:	c9                   	leave  
  800f28:	c3                   	ret    

00800f29 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800f29:	55                   	push   %ebp
  800f2a:	89 e5                	mov    %esp,%ebp
  800f2c:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800f2f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f32:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800f35:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f39:	74 30                	je     800f6b <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800f3b:	eb 16                	jmp    800f53 <strlcpy+0x2a>
			*dst++ = *src++;
  800f3d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f40:	8d 50 01             	lea    0x1(%eax),%edx
  800f43:	89 55 08             	mov    %edx,0x8(%ebp)
  800f46:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f49:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f4c:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f4f:	8a 12                	mov    (%edx),%dl
  800f51:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800f53:	ff 4d 10             	decl   0x10(%ebp)
  800f56:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f5a:	74 09                	je     800f65 <strlcpy+0x3c>
  800f5c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f5f:	8a 00                	mov    (%eax),%al
  800f61:	84 c0                	test   %al,%al
  800f63:	75 d8                	jne    800f3d <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800f65:	8b 45 08             	mov    0x8(%ebp),%eax
  800f68:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800f6b:	8b 55 08             	mov    0x8(%ebp),%edx
  800f6e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f71:	29 c2                	sub    %eax,%edx
  800f73:	89 d0                	mov    %edx,%eax
}
  800f75:	c9                   	leave  
  800f76:	c3                   	ret    

00800f77 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800f77:	55                   	push   %ebp
  800f78:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800f7a:	eb 06                	jmp    800f82 <strcmp+0xb>
		p++, q++;
  800f7c:	ff 45 08             	incl   0x8(%ebp)
  800f7f:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800f82:	8b 45 08             	mov    0x8(%ebp),%eax
  800f85:	8a 00                	mov    (%eax),%al
  800f87:	84 c0                	test   %al,%al
  800f89:	74 0e                	je     800f99 <strcmp+0x22>
  800f8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8e:	8a 10                	mov    (%eax),%dl
  800f90:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f93:	8a 00                	mov    (%eax),%al
  800f95:	38 c2                	cmp    %al,%dl
  800f97:	74 e3                	je     800f7c <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800f99:	8b 45 08             	mov    0x8(%ebp),%eax
  800f9c:	8a 00                	mov    (%eax),%al
  800f9e:	0f b6 d0             	movzbl %al,%edx
  800fa1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fa4:	8a 00                	mov    (%eax),%al
  800fa6:	0f b6 c0             	movzbl %al,%eax
  800fa9:	29 c2                	sub    %eax,%edx
  800fab:	89 d0                	mov    %edx,%eax
}
  800fad:	5d                   	pop    %ebp
  800fae:	c3                   	ret    

00800faf <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800faf:	55                   	push   %ebp
  800fb0:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800fb2:	eb 09                	jmp    800fbd <strncmp+0xe>
		n--, p++, q++;
  800fb4:	ff 4d 10             	decl   0x10(%ebp)
  800fb7:	ff 45 08             	incl   0x8(%ebp)
  800fba:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800fbd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fc1:	74 17                	je     800fda <strncmp+0x2b>
  800fc3:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc6:	8a 00                	mov    (%eax),%al
  800fc8:	84 c0                	test   %al,%al
  800fca:	74 0e                	je     800fda <strncmp+0x2b>
  800fcc:	8b 45 08             	mov    0x8(%ebp),%eax
  800fcf:	8a 10                	mov    (%eax),%dl
  800fd1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fd4:	8a 00                	mov    (%eax),%al
  800fd6:	38 c2                	cmp    %al,%dl
  800fd8:	74 da                	je     800fb4 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800fda:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fde:	75 07                	jne    800fe7 <strncmp+0x38>
		return 0;
  800fe0:	b8 00 00 00 00       	mov    $0x0,%eax
  800fe5:	eb 14                	jmp    800ffb <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800fe7:	8b 45 08             	mov    0x8(%ebp),%eax
  800fea:	8a 00                	mov    (%eax),%al
  800fec:	0f b6 d0             	movzbl %al,%edx
  800fef:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ff2:	8a 00                	mov    (%eax),%al
  800ff4:	0f b6 c0             	movzbl %al,%eax
  800ff7:	29 c2                	sub    %eax,%edx
  800ff9:	89 d0                	mov    %edx,%eax
}
  800ffb:	5d                   	pop    %ebp
  800ffc:	c3                   	ret    

00800ffd <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800ffd:	55                   	push   %ebp
  800ffe:	89 e5                	mov    %esp,%ebp
  801000:	83 ec 04             	sub    $0x4,%esp
  801003:	8b 45 0c             	mov    0xc(%ebp),%eax
  801006:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801009:	eb 12                	jmp    80101d <strchr+0x20>
		if (*s == c)
  80100b:	8b 45 08             	mov    0x8(%ebp),%eax
  80100e:	8a 00                	mov    (%eax),%al
  801010:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801013:	75 05                	jne    80101a <strchr+0x1d>
			return (char *) s;
  801015:	8b 45 08             	mov    0x8(%ebp),%eax
  801018:	eb 11                	jmp    80102b <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80101a:	ff 45 08             	incl   0x8(%ebp)
  80101d:	8b 45 08             	mov    0x8(%ebp),%eax
  801020:	8a 00                	mov    (%eax),%al
  801022:	84 c0                	test   %al,%al
  801024:	75 e5                	jne    80100b <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801026:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80102b:	c9                   	leave  
  80102c:	c3                   	ret    

0080102d <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  80102d:	55                   	push   %ebp
  80102e:	89 e5                	mov    %esp,%ebp
  801030:	83 ec 04             	sub    $0x4,%esp
  801033:	8b 45 0c             	mov    0xc(%ebp),%eax
  801036:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801039:	eb 0d                	jmp    801048 <strfind+0x1b>
		if (*s == c)
  80103b:	8b 45 08             	mov    0x8(%ebp),%eax
  80103e:	8a 00                	mov    (%eax),%al
  801040:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801043:	74 0e                	je     801053 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801045:	ff 45 08             	incl   0x8(%ebp)
  801048:	8b 45 08             	mov    0x8(%ebp),%eax
  80104b:	8a 00                	mov    (%eax),%al
  80104d:	84 c0                	test   %al,%al
  80104f:	75 ea                	jne    80103b <strfind+0xe>
  801051:	eb 01                	jmp    801054 <strfind+0x27>
		if (*s == c)
			break;
  801053:	90                   	nop
	return (char *) s;
  801054:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801057:	c9                   	leave  
  801058:	c3                   	ret    

00801059 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801059:	55                   	push   %ebp
  80105a:	89 e5                	mov    %esp,%ebp
  80105c:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80105f:	8b 45 08             	mov    0x8(%ebp),%eax
  801062:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801065:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801069:	76 63                	jbe    8010ce <memset+0x75>
		uint64 data_block = c;
  80106b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80106e:	99                   	cltd   
  80106f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801072:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801075:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801078:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80107b:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  80107f:	c1 e0 08             	shl    $0x8,%eax
  801082:	09 45 f0             	or     %eax,-0x10(%ebp)
  801085:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801088:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80108b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80108e:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801092:	c1 e0 10             	shl    $0x10,%eax
  801095:	09 45 f0             	or     %eax,-0x10(%ebp)
  801098:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80109b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80109e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010a1:	89 c2                	mov    %eax,%edx
  8010a3:	b8 00 00 00 00       	mov    $0x0,%eax
  8010a8:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010ab:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8010ae:	eb 18                	jmp    8010c8 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8010b0:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8010b3:	8d 41 08             	lea    0x8(%ecx),%eax
  8010b6:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8010b9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010bc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010bf:	89 01                	mov    %eax,(%ecx)
  8010c1:	89 51 04             	mov    %edx,0x4(%ecx)
  8010c4:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8010c8:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010cc:	77 e2                	ja     8010b0 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8010ce:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010d2:	74 23                	je     8010f7 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8010d4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010d7:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8010da:	eb 0e                	jmp    8010ea <memset+0x91>
			*p8++ = (uint8)c;
  8010dc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010df:	8d 50 01             	lea    0x1(%eax),%edx
  8010e2:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010e5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8010e8:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8010ea:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ed:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010f0:	89 55 10             	mov    %edx,0x10(%ebp)
  8010f3:	85 c0                	test   %eax,%eax
  8010f5:	75 e5                	jne    8010dc <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8010f7:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010fa:	c9                   	leave  
  8010fb:	c3                   	ret    

008010fc <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8010fc:	55                   	push   %ebp
  8010fd:	89 e5                	mov    %esp,%ebp
  8010ff:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801102:	8b 45 0c             	mov    0xc(%ebp),%eax
  801105:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801108:	8b 45 08             	mov    0x8(%ebp),%eax
  80110b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  80110e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801112:	76 24                	jbe    801138 <memcpy+0x3c>
		while(n >= 8){
  801114:	eb 1c                	jmp    801132 <memcpy+0x36>
			*d64 = *s64;
  801116:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801119:	8b 50 04             	mov    0x4(%eax),%edx
  80111c:	8b 00                	mov    (%eax),%eax
  80111e:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801121:	89 01                	mov    %eax,(%ecx)
  801123:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801126:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80112a:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  80112e:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801132:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801136:	77 de                	ja     801116 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801138:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80113c:	74 31                	je     80116f <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80113e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801141:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801144:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801147:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80114a:	eb 16                	jmp    801162 <memcpy+0x66>
			*d8++ = *s8++;
  80114c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80114f:	8d 50 01             	lea    0x1(%eax),%edx
  801152:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801155:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801158:	8d 4a 01             	lea    0x1(%edx),%ecx
  80115b:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80115e:	8a 12                	mov    (%edx),%dl
  801160:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801162:	8b 45 10             	mov    0x10(%ebp),%eax
  801165:	8d 50 ff             	lea    -0x1(%eax),%edx
  801168:	89 55 10             	mov    %edx,0x10(%ebp)
  80116b:	85 c0                	test   %eax,%eax
  80116d:	75 dd                	jne    80114c <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80116f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801172:	c9                   	leave  
  801173:	c3                   	ret    

00801174 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801174:	55                   	push   %ebp
  801175:	89 e5                	mov    %esp,%ebp
  801177:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80117a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80117d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801180:	8b 45 08             	mov    0x8(%ebp),%eax
  801183:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801186:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801189:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80118c:	73 50                	jae    8011de <memmove+0x6a>
  80118e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801191:	8b 45 10             	mov    0x10(%ebp),%eax
  801194:	01 d0                	add    %edx,%eax
  801196:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801199:	76 43                	jbe    8011de <memmove+0x6a>
		s += n;
  80119b:	8b 45 10             	mov    0x10(%ebp),%eax
  80119e:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8011a1:	8b 45 10             	mov    0x10(%ebp),%eax
  8011a4:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8011a7:	eb 10                	jmp    8011b9 <memmove+0x45>
			*--d = *--s;
  8011a9:	ff 4d f8             	decl   -0x8(%ebp)
  8011ac:	ff 4d fc             	decl   -0x4(%ebp)
  8011af:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011b2:	8a 10                	mov    (%eax),%dl
  8011b4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011b7:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8011b9:	8b 45 10             	mov    0x10(%ebp),%eax
  8011bc:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011bf:	89 55 10             	mov    %edx,0x10(%ebp)
  8011c2:	85 c0                	test   %eax,%eax
  8011c4:	75 e3                	jne    8011a9 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8011c6:	eb 23                	jmp    8011eb <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8011c8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011cb:	8d 50 01             	lea    0x1(%eax),%edx
  8011ce:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8011d1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011d4:	8d 4a 01             	lea    0x1(%edx),%ecx
  8011d7:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8011da:	8a 12                	mov    (%edx),%dl
  8011dc:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8011de:	8b 45 10             	mov    0x10(%ebp),%eax
  8011e1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011e4:	89 55 10             	mov    %edx,0x10(%ebp)
  8011e7:	85 c0                	test   %eax,%eax
  8011e9:	75 dd                	jne    8011c8 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8011eb:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011ee:	c9                   	leave  
  8011ef:	c3                   	ret    

008011f0 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8011f0:	55                   	push   %ebp
  8011f1:	89 e5                	mov    %esp,%ebp
  8011f3:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8011f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8011fc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011ff:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801202:	eb 2a                	jmp    80122e <memcmp+0x3e>
		if (*s1 != *s2)
  801204:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801207:	8a 10                	mov    (%eax),%dl
  801209:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80120c:	8a 00                	mov    (%eax),%al
  80120e:	38 c2                	cmp    %al,%dl
  801210:	74 16                	je     801228 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801212:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801215:	8a 00                	mov    (%eax),%al
  801217:	0f b6 d0             	movzbl %al,%edx
  80121a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80121d:	8a 00                	mov    (%eax),%al
  80121f:	0f b6 c0             	movzbl %al,%eax
  801222:	29 c2                	sub    %eax,%edx
  801224:	89 d0                	mov    %edx,%eax
  801226:	eb 18                	jmp    801240 <memcmp+0x50>
		s1++, s2++;
  801228:	ff 45 fc             	incl   -0x4(%ebp)
  80122b:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80122e:	8b 45 10             	mov    0x10(%ebp),%eax
  801231:	8d 50 ff             	lea    -0x1(%eax),%edx
  801234:	89 55 10             	mov    %edx,0x10(%ebp)
  801237:	85 c0                	test   %eax,%eax
  801239:	75 c9                	jne    801204 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80123b:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801240:	c9                   	leave  
  801241:	c3                   	ret    

00801242 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801242:	55                   	push   %ebp
  801243:	89 e5                	mov    %esp,%ebp
  801245:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801248:	8b 55 08             	mov    0x8(%ebp),%edx
  80124b:	8b 45 10             	mov    0x10(%ebp),%eax
  80124e:	01 d0                	add    %edx,%eax
  801250:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801253:	eb 15                	jmp    80126a <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801255:	8b 45 08             	mov    0x8(%ebp),%eax
  801258:	8a 00                	mov    (%eax),%al
  80125a:	0f b6 d0             	movzbl %al,%edx
  80125d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801260:	0f b6 c0             	movzbl %al,%eax
  801263:	39 c2                	cmp    %eax,%edx
  801265:	74 0d                	je     801274 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801267:	ff 45 08             	incl   0x8(%ebp)
  80126a:	8b 45 08             	mov    0x8(%ebp),%eax
  80126d:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801270:	72 e3                	jb     801255 <memfind+0x13>
  801272:	eb 01                	jmp    801275 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801274:	90                   	nop
	return (void *) s;
  801275:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801278:	c9                   	leave  
  801279:	c3                   	ret    

0080127a <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80127a:	55                   	push   %ebp
  80127b:	89 e5                	mov    %esp,%ebp
  80127d:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801280:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801287:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80128e:	eb 03                	jmp    801293 <strtol+0x19>
		s++;
  801290:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801293:	8b 45 08             	mov    0x8(%ebp),%eax
  801296:	8a 00                	mov    (%eax),%al
  801298:	3c 20                	cmp    $0x20,%al
  80129a:	74 f4                	je     801290 <strtol+0x16>
  80129c:	8b 45 08             	mov    0x8(%ebp),%eax
  80129f:	8a 00                	mov    (%eax),%al
  8012a1:	3c 09                	cmp    $0x9,%al
  8012a3:	74 eb                	je     801290 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8012a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a8:	8a 00                	mov    (%eax),%al
  8012aa:	3c 2b                	cmp    $0x2b,%al
  8012ac:	75 05                	jne    8012b3 <strtol+0x39>
		s++;
  8012ae:	ff 45 08             	incl   0x8(%ebp)
  8012b1:	eb 13                	jmp    8012c6 <strtol+0x4c>
	else if (*s == '-')
  8012b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b6:	8a 00                	mov    (%eax),%al
  8012b8:	3c 2d                	cmp    $0x2d,%al
  8012ba:	75 0a                	jne    8012c6 <strtol+0x4c>
		s++, neg = 1;
  8012bc:	ff 45 08             	incl   0x8(%ebp)
  8012bf:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8012c6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012ca:	74 06                	je     8012d2 <strtol+0x58>
  8012cc:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8012d0:	75 20                	jne    8012f2 <strtol+0x78>
  8012d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d5:	8a 00                	mov    (%eax),%al
  8012d7:	3c 30                	cmp    $0x30,%al
  8012d9:	75 17                	jne    8012f2 <strtol+0x78>
  8012db:	8b 45 08             	mov    0x8(%ebp),%eax
  8012de:	40                   	inc    %eax
  8012df:	8a 00                	mov    (%eax),%al
  8012e1:	3c 78                	cmp    $0x78,%al
  8012e3:	75 0d                	jne    8012f2 <strtol+0x78>
		s += 2, base = 16;
  8012e5:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8012e9:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8012f0:	eb 28                	jmp    80131a <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8012f2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012f6:	75 15                	jne    80130d <strtol+0x93>
  8012f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8012fb:	8a 00                	mov    (%eax),%al
  8012fd:	3c 30                	cmp    $0x30,%al
  8012ff:	75 0c                	jne    80130d <strtol+0x93>
		s++, base = 8;
  801301:	ff 45 08             	incl   0x8(%ebp)
  801304:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80130b:	eb 0d                	jmp    80131a <strtol+0xa0>
	else if (base == 0)
  80130d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801311:	75 07                	jne    80131a <strtol+0xa0>
		base = 10;
  801313:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80131a:	8b 45 08             	mov    0x8(%ebp),%eax
  80131d:	8a 00                	mov    (%eax),%al
  80131f:	3c 2f                	cmp    $0x2f,%al
  801321:	7e 19                	jle    80133c <strtol+0xc2>
  801323:	8b 45 08             	mov    0x8(%ebp),%eax
  801326:	8a 00                	mov    (%eax),%al
  801328:	3c 39                	cmp    $0x39,%al
  80132a:	7f 10                	jg     80133c <strtol+0xc2>
			dig = *s - '0';
  80132c:	8b 45 08             	mov    0x8(%ebp),%eax
  80132f:	8a 00                	mov    (%eax),%al
  801331:	0f be c0             	movsbl %al,%eax
  801334:	83 e8 30             	sub    $0x30,%eax
  801337:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80133a:	eb 42                	jmp    80137e <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80133c:	8b 45 08             	mov    0x8(%ebp),%eax
  80133f:	8a 00                	mov    (%eax),%al
  801341:	3c 60                	cmp    $0x60,%al
  801343:	7e 19                	jle    80135e <strtol+0xe4>
  801345:	8b 45 08             	mov    0x8(%ebp),%eax
  801348:	8a 00                	mov    (%eax),%al
  80134a:	3c 7a                	cmp    $0x7a,%al
  80134c:	7f 10                	jg     80135e <strtol+0xe4>
			dig = *s - 'a' + 10;
  80134e:	8b 45 08             	mov    0x8(%ebp),%eax
  801351:	8a 00                	mov    (%eax),%al
  801353:	0f be c0             	movsbl %al,%eax
  801356:	83 e8 57             	sub    $0x57,%eax
  801359:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80135c:	eb 20                	jmp    80137e <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80135e:	8b 45 08             	mov    0x8(%ebp),%eax
  801361:	8a 00                	mov    (%eax),%al
  801363:	3c 40                	cmp    $0x40,%al
  801365:	7e 39                	jle    8013a0 <strtol+0x126>
  801367:	8b 45 08             	mov    0x8(%ebp),%eax
  80136a:	8a 00                	mov    (%eax),%al
  80136c:	3c 5a                	cmp    $0x5a,%al
  80136e:	7f 30                	jg     8013a0 <strtol+0x126>
			dig = *s - 'A' + 10;
  801370:	8b 45 08             	mov    0x8(%ebp),%eax
  801373:	8a 00                	mov    (%eax),%al
  801375:	0f be c0             	movsbl %al,%eax
  801378:	83 e8 37             	sub    $0x37,%eax
  80137b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80137e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801381:	3b 45 10             	cmp    0x10(%ebp),%eax
  801384:	7d 19                	jge    80139f <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801386:	ff 45 08             	incl   0x8(%ebp)
  801389:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80138c:	0f af 45 10          	imul   0x10(%ebp),%eax
  801390:	89 c2                	mov    %eax,%edx
  801392:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801395:	01 d0                	add    %edx,%eax
  801397:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80139a:	e9 7b ff ff ff       	jmp    80131a <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80139f:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8013a0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013a4:	74 08                	je     8013ae <strtol+0x134>
		*endptr = (char *) s;
  8013a6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013a9:	8b 55 08             	mov    0x8(%ebp),%edx
  8013ac:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8013ae:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8013b2:	74 07                	je     8013bb <strtol+0x141>
  8013b4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013b7:	f7 d8                	neg    %eax
  8013b9:	eb 03                	jmp    8013be <strtol+0x144>
  8013bb:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8013be:	c9                   	leave  
  8013bf:	c3                   	ret    

008013c0 <ltostr>:

void
ltostr(long value, char *str)
{
  8013c0:	55                   	push   %ebp
  8013c1:	89 e5                	mov    %esp,%ebp
  8013c3:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8013c6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8013cd:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8013d4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8013d8:	79 13                	jns    8013ed <ltostr+0x2d>
	{
		neg = 1;
  8013da:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8013e1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013e4:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8013e7:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8013ea:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8013ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f0:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8013f5:	99                   	cltd   
  8013f6:	f7 f9                	idiv   %ecx
  8013f8:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8013fb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013fe:	8d 50 01             	lea    0x1(%eax),%edx
  801401:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801404:	89 c2                	mov    %eax,%edx
  801406:	8b 45 0c             	mov    0xc(%ebp),%eax
  801409:	01 d0                	add    %edx,%eax
  80140b:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80140e:	83 c2 30             	add    $0x30,%edx
  801411:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801413:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801416:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80141b:	f7 e9                	imul   %ecx
  80141d:	c1 fa 02             	sar    $0x2,%edx
  801420:	89 c8                	mov    %ecx,%eax
  801422:	c1 f8 1f             	sar    $0x1f,%eax
  801425:	29 c2                	sub    %eax,%edx
  801427:	89 d0                	mov    %edx,%eax
  801429:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80142c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801430:	75 bb                	jne    8013ed <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801432:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801439:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80143c:	48                   	dec    %eax
  80143d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801440:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801444:	74 3d                	je     801483 <ltostr+0xc3>
		start = 1 ;
  801446:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80144d:	eb 34                	jmp    801483 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80144f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801452:	8b 45 0c             	mov    0xc(%ebp),%eax
  801455:	01 d0                	add    %edx,%eax
  801457:	8a 00                	mov    (%eax),%al
  801459:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80145c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80145f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801462:	01 c2                	add    %eax,%edx
  801464:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801467:	8b 45 0c             	mov    0xc(%ebp),%eax
  80146a:	01 c8                	add    %ecx,%eax
  80146c:	8a 00                	mov    (%eax),%al
  80146e:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801470:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801473:	8b 45 0c             	mov    0xc(%ebp),%eax
  801476:	01 c2                	add    %eax,%edx
  801478:	8a 45 eb             	mov    -0x15(%ebp),%al
  80147b:	88 02                	mov    %al,(%edx)
		start++ ;
  80147d:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801480:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801483:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801486:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801489:	7c c4                	jl     80144f <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80148b:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80148e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801491:	01 d0                	add    %edx,%eax
  801493:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801496:	90                   	nop
  801497:	c9                   	leave  
  801498:	c3                   	ret    

00801499 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801499:	55                   	push   %ebp
  80149a:	89 e5                	mov    %esp,%ebp
  80149c:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80149f:	ff 75 08             	pushl  0x8(%ebp)
  8014a2:	e8 c4 f9 ff ff       	call   800e6b <strlen>
  8014a7:	83 c4 04             	add    $0x4,%esp
  8014aa:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8014ad:	ff 75 0c             	pushl  0xc(%ebp)
  8014b0:	e8 b6 f9 ff ff       	call   800e6b <strlen>
  8014b5:	83 c4 04             	add    $0x4,%esp
  8014b8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8014bb:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8014c2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014c9:	eb 17                	jmp    8014e2 <strcconcat+0x49>
		final[s] = str1[s] ;
  8014cb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014ce:	8b 45 10             	mov    0x10(%ebp),%eax
  8014d1:	01 c2                	add    %eax,%edx
  8014d3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d9:	01 c8                	add    %ecx,%eax
  8014db:	8a 00                	mov    (%eax),%al
  8014dd:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8014df:	ff 45 fc             	incl   -0x4(%ebp)
  8014e2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014e5:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8014e8:	7c e1                	jl     8014cb <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8014ea:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8014f1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8014f8:	eb 1f                	jmp    801519 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8014fa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014fd:	8d 50 01             	lea    0x1(%eax),%edx
  801500:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801503:	89 c2                	mov    %eax,%edx
  801505:	8b 45 10             	mov    0x10(%ebp),%eax
  801508:	01 c2                	add    %eax,%edx
  80150a:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80150d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801510:	01 c8                	add    %ecx,%eax
  801512:	8a 00                	mov    (%eax),%al
  801514:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801516:	ff 45 f8             	incl   -0x8(%ebp)
  801519:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80151c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80151f:	7c d9                	jl     8014fa <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801521:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801524:	8b 45 10             	mov    0x10(%ebp),%eax
  801527:	01 d0                	add    %edx,%eax
  801529:	c6 00 00             	movb   $0x0,(%eax)
}
  80152c:	90                   	nop
  80152d:	c9                   	leave  
  80152e:	c3                   	ret    

0080152f <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80152f:	55                   	push   %ebp
  801530:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801532:	8b 45 14             	mov    0x14(%ebp),%eax
  801535:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80153b:	8b 45 14             	mov    0x14(%ebp),%eax
  80153e:	8b 00                	mov    (%eax),%eax
  801540:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801547:	8b 45 10             	mov    0x10(%ebp),%eax
  80154a:	01 d0                	add    %edx,%eax
  80154c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801552:	eb 0c                	jmp    801560 <strsplit+0x31>
			*string++ = 0;
  801554:	8b 45 08             	mov    0x8(%ebp),%eax
  801557:	8d 50 01             	lea    0x1(%eax),%edx
  80155a:	89 55 08             	mov    %edx,0x8(%ebp)
  80155d:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801560:	8b 45 08             	mov    0x8(%ebp),%eax
  801563:	8a 00                	mov    (%eax),%al
  801565:	84 c0                	test   %al,%al
  801567:	74 18                	je     801581 <strsplit+0x52>
  801569:	8b 45 08             	mov    0x8(%ebp),%eax
  80156c:	8a 00                	mov    (%eax),%al
  80156e:	0f be c0             	movsbl %al,%eax
  801571:	50                   	push   %eax
  801572:	ff 75 0c             	pushl  0xc(%ebp)
  801575:	e8 83 fa ff ff       	call   800ffd <strchr>
  80157a:	83 c4 08             	add    $0x8,%esp
  80157d:	85 c0                	test   %eax,%eax
  80157f:	75 d3                	jne    801554 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801581:	8b 45 08             	mov    0x8(%ebp),%eax
  801584:	8a 00                	mov    (%eax),%al
  801586:	84 c0                	test   %al,%al
  801588:	74 5a                	je     8015e4 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80158a:	8b 45 14             	mov    0x14(%ebp),%eax
  80158d:	8b 00                	mov    (%eax),%eax
  80158f:	83 f8 0f             	cmp    $0xf,%eax
  801592:	75 07                	jne    80159b <strsplit+0x6c>
		{
			return 0;
  801594:	b8 00 00 00 00       	mov    $0x0,%eax
  801599:	eb 66                	jmp    801601 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80159b:	8b 45 14             	mov    0x14(%ebp),%eax
  80159e:	8b 00                	mov    (%eax),%eax
  8015a0:	8d 48 01             	lea    0x1(%eax),%ecx
  8015a3:	8b 55 14             	mov    0x14(%ebp),%edx
  8015a6:	89 0a                	mov    %ecx,(%edx)
  8015a8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015af:	8b 45 10             	mov    0x10(%ebp),%eax
  8015b2:	01 c2                	add    %eax,%edx
  8015b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b7:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8015b9:	eb 03                	jmp    8015be <strsplit+0x8f>
			string++;
  8015bb:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8015be:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c1:	8a 00                	mov    (%eax),%al
  8015c3:	84 c0                	test   %al,%al
  8015c5:	74 8b                	je     801552 <strsplit+0x23>
  8015c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ca:	8a 00                	mov    (%eax),%al
  8015cc:	0f be c0             	movsbl %al,%eax
  8015cf:	50                   	push   %eax
  8015d0:	ff 75 0c             	pushl  0xc(%ebp)
  8015d3:	e8 25 fa ff ff       	call   800ffd <strchr>
  8015d8:	83 c4 08             	add    $0x8,%esp
  8015db:	85 c0                	test   %eax,%eax
  8015dd:	74 dc                	je     8015bb <strsplit+0x8c>
			string++;
	}
  8015df:	e9 6e ff ff ff       	jmp    801552 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8015e4:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8015e5:	8b 45 14             	mov    0x14(%ebp),%eax
  8015e8:	8b 00                	mov    (%eax),%eax
  8015ea:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015f1:	8b 45 10             	mov    0x10(%ebp),%eax
  8015f4:	01 d0                	add    %edx,%eax
  8015f6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8015fc:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801601:	c9                   	leave  
  801602:	c3                   	ret    

00801603 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801603:	55                   	push   %ebp
  801604:	89 e5                	mov    %esp,%ebp
  801606:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801609:	8b 45 08             	mov    0x8(%ebp),%eax
  80160c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80160f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801616:	eb 4a                	jmp    801662 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801618:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80161b:	8b 45 08             	mov    0x8(%ebp),%eax
  80161e:	01 c2                	add    %eax,%edx
  801620:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801623:	8b 45 0c             	mov    0xc(%ebp),%eax
  801626:	01 c8                	add    %ecx,%eax
  801628:	8a 00                	mov    (%eax),%al
  80162a:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80162c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80162f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801632:	01 d0                	add    %edx,%eax
  801634:	8a 00                	mov    (%eax),%al
  801636:	3c 40                	cmp    $0x40,%al
  801638:	7e 25                	jle    80165f <str2lower+0x5c>
  80163a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80163d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801640:	01 d0                	add    %edx,%eax
  801642:	8a 00                	mov    (%eax),%al
  801644:	3c 5a                	cmp    $0x5a,%al
  801646:	7f 17                	jg     80165f <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801648:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80164b:	8b 45 08             	mov    0x8(%ebp),%eax
  80164e:	01 d0                	add    %edx,%eax
  801650:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801653:	8b 55 08             	mov    0x8(%ebp),%edx
  801656:	01 ca                	add    %ecx,%edx
  801658:	8a 12                	mov    (%edx),%dl
  80165a:	83 c2 20             	add    $0x20,%edx
  80165d:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80165f:	ff 45 fc             	incl   -0x4(%ebp)
  801662:	ff 75 0c             	pushl  0xc(%ebp)
  801665:	e8 01 f8 ff ff       	call   800e6b <strlen>
  80166a:	83 c4 04             	add    $0x4,%esp
  80166d:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801670:	7f a6                	jg     801618 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801672:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801675:	c9                   	leave  
  801676:	c3                   	ret    

00801677 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801677:	55                   	push   %ebp
  801678:	89 e5                	mov    %esp,%ebp
  80167a:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  80167d:	a1 08 40 80 00       	mov    0x804008,%eax
  801682:	85 c0                	test   %eax,%eax
  801684:	74 2d                	je     8016b3 <uheap_init+0x3c>
	{
		buddy_init();
  801686:	e8 bc 11 00 00       	call   802847 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  80168b:	e8 66 10 00 00       	call   8026f6 <sys_get_uheap_strategy>
  801690:	a3 48 40 90 00       	mov    %eax,0x904048
		uheapPageAllocStart = USER_HEAP_START;
  801695:	c7 05 20 41 90 00 00 	movl   $0x80000000,0x904120
  80169c:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  80169f:	c7 05 4c 40 90 00 00 	movl   $0x80000000,0x90404c
  8016a6:	00 00 80 
		__firstTimeFlag = 0;
  8016a9:	c7 05 08 40 80 00 00 	movl   $0x0,0x804008
  8016b0:	00 00 00 
	}
}
  8016b3:	90                   	nop
  8016b4:	c9                   	leave  
  8016b5:	c3                   	ret    

008016b6 <create_buddy_space>:
/* BLOCK ALLOCATOR */
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space() {
  8016b6:	55                   	push   %ebp
  8016b7:	89 e5                	mov    %esp,%ebp
  8016b9:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	void* va = malloc(PAGE_SIZE);
  8016bc:	83 ec 0c             	sub    $0xc,%esp
  8016bf:	68 00 10 00 00       	push   $0x1000
  8016c4:	e8 67 00 00 00       	call   801730 <malloc>
  8016c9:	83 c4 10             	add    $0x10,%esp
  8016cc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va == NULL) return NULL;
  8016cf:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8016d3:	75 07                	jne    8016dc <create_buddy_space+0x26>
  8016d5:	b8 00 00 00 00       	mov    $0x0,%eax
  8016da:	eb 1f                	jmp    8016fb <create_buddy_space+0x45>
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  8016dc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8016df:	05 00 00 00 80       	add    $0x80000000,%eax
  8016e4:	c1 e8 0c             	shr    $0xc,%eax
  8016e7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[i]=AREA_BUDDY;
  8016ea:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8016ed:	c7 04 85 40 40 88 00 	movl   $0x3,0x884040(,%eax,4)
  8016f4:	03 00 00 00 
	return va;
  8016f8:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8016fb:	c9                   	leave  
  8016fc:	c3                   	ret    

008016fd <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va) {
  8016fd:	55                   	push   %ebp
  8016fe:	89 e5                	mov    %esp,%ebp
  801700:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801703:	8b 45 08             	mov    0x8(%ebp),%eax
  801706:	05 00 00 00 80       	add    $0x80000000,%eax
  80170b:	c1 e8 0c             	shr    $0xc,%eax
  80170e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	areaState[i] = AREA_USED;
  801711:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801714:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  80171b:	01 00 00 00 
	free(va);
  80171f:	83 ec 0c             	sub    $0xc,%esp
  801722:	ff 75 08             	pushl  0x8(%ebp)
  801725:	e8 c2 01 00 00       	call   8018ec <free>
  80172a:	83 c4 10             	add    $0x10,%esp

}
  80172d:	90                   	nop
  80172e:	c9                   	leave  
  80172f:	c3                   	ret    

00801730 <malloc>:
/**************************************************/
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size) {
  801730:	55                   	push   %ebp
  801731:	89 e5                	mov    %esp,%ebp
  801733:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801736:	e8 3c ff ff ff       	call   801677 <uheap_init>
	if (size == 0) return NULL ;
  80173b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80173f:	75 0a                	jne    80174b <malloc+0x1b>
  801741:	b8 00 00 00 00       	mov    $0x0,%eax
  801746:	e9 9f 01 00 00       	jmp    8018ea <malloc+0x1ba>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if (size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  80174b:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801752:	77 13                	ja     801767 <malloc+0x37>
  801754:	83 ec 0c             	sub    $0xc,%esp
  801757:	ff 75 08             	pushl  0x8(%ebp)
  80175a:	e8 a3 11 00 00       	call   802902 <alloc_block>
  80175f:	83 c4 10             	add    $0x10,%esp
  801762:	e9 83 01 00 00       	jmp    8018ea <malloc+0x1ba>
	uint32 needed=ROUNDUP(size,PAGE_SIZE)/PAGE_SIZE;
  801767:	c7 45 e4 00 10 00 00 	movl   $0x1000,-0x1c(%ebp)
  80176e:	8b 55 08             	mov    0x8(%ebp),%edx
  801771:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801774:	01 d0                	add    %edx,%eax
  801776:	48                   	dec    %eax
  801777:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80177a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80177d:	ba 00 00 00 00       	mov    $0x0,%edx
  801782:	f7 75 e4             	divl   -0x1c(%ebp)
  801785:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801788:	29 d0                	sub    %edx,%eax
  80178a:	c1 e8 0c             	shr    $0xc,%eax
  80178d:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
  801790:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801795:	05 00 00 00 80       	add    $0x80000000,%eax
  80179a:	c1 e8 0c             	shr    $0xc,%eax
  80179d:	89 45 d8             	mov    %eax,-0x28(%ebp)
	uint32 start =NO_AREA;
  8017a0:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 worstIndex =NO_AREA;
  8017a7:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 worstSize =0;
  8017ae:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i =0;
  8017b5:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <usedPages) {
  8017bc:	eb 64                	jmp    801822 <malloc+0xf2>
		if (areaState[i] ==AREA_FREE) {
  8017be:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8017c1:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8017c8:	83 f8 02             	cmp    $0x2,%eax
  8017cb:	75 48                	jne    801815 <malloc+0xe5>
			if (areaSize[i] ==needed) {
  8017cd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8017d0:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8017d7:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8017da:	75 08                	jne    8017e4 <malloc+0xb4>
				start=i;
  8017dc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8017df:	89 45 f4             	mov    %eax,-0xc(%ebp)
				break;}
  8017e2:	eb 46                	jmp    80182a <malloc+0xfa>

			if (areaSize[i] > needed && areaSize[i] > worstSize){
  8017e4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8017e7:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8017ee:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8017f1:	76 22                	jbe    801815 <malloc+0xe5>
  8017f3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8017f6:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8017fd:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801800:	76 13                	jbe    801815 <malloc+0xe5>
				worstIndex = i;
  801802:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801805:	89 45 f0             	mov    %eax,-0x10(%ebp)
				worstSize = areaSize[i];}
  801808:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80180b:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801812:	89 45 ec             	mov    %eax,-0x14(%ebp)
		}

		i += areaSize[i];}
  801815:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801818:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  80181f:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
	uint32 start =NO_AREA;
	uint32 worstIndex =NO_AREA;
	uint32 worstSize =0;
	uint32 i =0;
	while (i <usedPages) {
  801822:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801825:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  801828:	72 94                	jb     8017be <malloc+0x8e>
				worstSize = areaSize[i];}
		}

		i += areaSize[i];}

	if (start == NO_AREA && worstIndex != NO_AREA){
  80182a:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  80182e:	75 36                	jne    801866 <malloc+0x136>
  801830:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801834:	74 30                	je     801866 <malloc+0x136>
		start = worstIndex;
  801836:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801839:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[start+needed]=worstSize-needed;
  80183c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80183f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801842:	01 c2                	add    %eax,%edx
  801844:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801847:	2b 45 dc             	sub    -0x24(%ebp),%eax
  80184a:	89 04 95 40 40 80 00 	mov    %eax,0x804040(,%edx,4)
		areaState[start+needed]=AREA_FREE;}
  801851:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801854:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801857:	01 d0                	add    %edx,%eax
  801859:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801860:	02 00 00 00 
  801864:	eb 43                	jmp    8018a9 <malloc+0x179>

	else if (start ==NO_AREA){
  801866:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  80186a:	75 3d                	jne    8018a9 <malloc+0x179>
		uint32 pagesLeft=(USER_HEAP_MAX -uheapPageAllocBreak)/PAGE_SIZE;
  80186c:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801871:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801876:	29 c2                	sub    %eax,%edx
  801878:	89 d0                	mov    %edx,%eax
  80187a:	c1 e8 0c             	shr    $0xc,%eax
  80187d:	89 45 d4             	mov    %eax,-0x2c(%ebp)

		if (needed >pagesLeft)return NULL;
  801880:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801883:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801886:	76 07                	jbe    80188f <malloc+0x15f>
  801888:	b8 00 00 00 00       	mov    $0x0,%eax
  80188d:	eb 5b                	jmp    8018ea <malloc+0x1ba>

		start=usedPages;
  80188f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801892:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak +=(needed * PAGE_SIZE);}
  801895:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801898:	c1 e0 0c             	shl    $0xc,%eax
  80189b:	89 c2                	mov    %eax,%edx
  80189d:	a1 4c 40 90 00       	mov    0x90404c,%eax
  8018a2:	01 d0                	add    %edx,%eax
  8018a4:	a3 4c 40 90 00       	mov    %eax,0x90404c

	areaSize[start]= needed;
  8018a9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018ac:	8b 55 dc             	mov    -0x24(%ebp),%edx
  8018af:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	areaState[start]= AREA_USED;
  8018b6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018b9:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  8018c0:	01 00 00 00 
	uint32 va= USER_HEAP_START+start*PAGE_SIZE;
  8018c4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018c7:	05 00 00 08 00       	add    $0x80000,%eax
  8018cc:	c1 e0 0c             	shl    $0xc,%eax
  8018cf:	89 45 d0             	mov    %eax,-0x30(%ebp)
	sys_allocate_user_mem(va, needed * PAGE_SIZE);
  8018d2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8018d5:	c1 e0 0c             	shl    $0xc,%eax
  8018d8:	83 ec 08             	sub    $0x8,%esp
  8018db:	50                   	push   %eax
  8018dc:	ff 75 d0             	pushl  -0x30(%ebp)
  8018df:	e8 47 0f 00 00       	call   80282b <sys_allocate_user_mem>
  8018e4:	83 c4 10             	add    $0x10,%esp
	return (void*)va;
  8018e7:	8b 45 d0             	mov    -0x30(%ebp),%eax
}
  8018ea:	c9                   	leave  
  8018eb:	c3                   	ret    

008018ec <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address) {
  8018ec:	55                   	push   %ebp
  8018ed:	89 e5                	mov    %esp,%ebp
  8018ef:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  8018f2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018f6:	0f 84 ea 01 00 00    	je     801ae6 <free+0x1fa>

	uint32 va=(uint32)virtual_address;
  8018fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8018ff:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va< USER_HEAP_START || va>=uheapPageAllocBreak) panic("free = invalid address");
  801902:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801905:	85 c0                	test   %eax,%eax
  801907:	79 0a                	jns    801913 <free+0x27>
  801909:	a1 4c 40 90 00       	mov    0x90404c,%eax
  80190e:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  801911:	72 17                	jb     80192a <free+0x3e>
  801913:	83 ec 04             	sub    $0x4,%esp
  801916:	68 68 3b 80 00       	push   $0x803b68
  80191b:	68 86 00 00 00       	push   $0x86
  801920:	68 7f 3b 80 00       	push   $0x803b7f
  801925:	e8 9a eb ff ff       	call   8004c4 <_panic>

	uint32 index = (ROUNDDOWN(va,PAGE_SIZE) -USER_HEAP_START)/PAGE_SIZE;
  80192a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80192d:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801930:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801933:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801938:	05 00 00 00 80       	add    $0x80000000,%eax
  80193d:	c1 e8 0c             	shr    $0xc,%eax
  801940:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (areaState[index] == AREA_BUDDY){
  801943:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801946:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  80194d:	83 f8 03             	cmp    $0x3,%eax
  801950:	75 13                	jne    801965 <free+0x79>
		free_block(virtual_address);
  801952:	83 ec 0c             	sub    $0xc,%esp
  801955:	ff 75 08             	pushl  0x8(%ebp)
  801958:	e8 0b 13 00 00       	call   802c68 <free_block>
  80195d:	83 c4 10             	add    $0x10,%esp
		return;}
  801960:	e9 82 01 00 00       	jmp    801ae7 <free+0x1fb>

	if (va % PAGE_SIZE != 0 || areaState[index] !=AREA_USED) panic("free = invalid address");
  801965:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801968:	25 ff 0f 00 00       	and    $0xfff,%eax
  80196d:	85 c0                	test   %eax,%eax
  80196f:	75 0f                	jne    801980 <free+0x94>
  801971:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801974:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  80197b:	83 f8 01             	cmp    $0x1,%eax
  80197e:	74 17                	je     801997 <free+0xab>
  801980:	83 ec 04             	sub    $0x4,%esp
  801983:	68 68 3b 80 00       	push   $0x803b68
  801988:	68 8e 00 00 00       	push   $0x8e
  80198d:	68 7f 3b 80 00       	push   $0x803b7f
  801992:	e8 2d eb ff ff       	call   8004c4 <_panic>

	uint32 n =areaSize[index];
  801997:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80199a:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8019a1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	sys_free_user_mem(va,n * PAGE_SIZE);
  8019a4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019a7:	c1 e0 0c             	shl    $0xc,%eax
  8019aa:	83 ec 08             	sub    $0x8,%esp
  8019ad:	50                   	push   %eax
  8019ae:	ff 75 e4             	pushl  -0x1c(%ebp)
  8019b1:	e8 59 0e 00 00       	call   80280f <sys_free_user_mem>
  8019b6:	83 c4 10             	add    $0x10,%esp
	areaState[index]= AREA_FREE;
  8019b9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019bc:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  8019c3:	02 00 00 00 
	uint32 usedPages= (uheapPageAllocBreak -USER_HEAP_START)/PAGE_SIZE;
  8019c7:	a1 4c 40 90 00       	mov    0x90404c,%eax
  8019cc:	05 00 00 00 80       	add    $0x80000000,%eax
  8019d1:	c1 e8 0c             	shr    $0xc,%eax
  8019d4:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 next =index+n;
  8019d7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8019da:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019dd:	01 d0                	add    %edx,%eax
  8019df:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if (next<usedPages && areaState[next]==AREA_FREE){
  8019e2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8019e5:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8019e8:	73 45                	jae    801a2f <free+0x143>
  8019ea:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8019ed:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8019f4:	83 f8 02             	cmp    $0x2,%eax
  8019f7:	75 36                	jne    801a2f <free+0x143>
		n +=areaSize[next];
  8019f9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8019fc:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801a03:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[next] =0;
  801a06:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a09:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801a10:	00 00 00 00 
		areaState[next] =AREA_NONE;
  801a14:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a17:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801a1e:	00 00 00 00 
		areaSize[index] =n;}
  801a22:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a25:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801a28:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)

	uint32 prev =NO_AREA;
  801a2f:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 i =0;
  801a36:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <index){
  801a3d:	eb 13                	jmp    801a52 <free+0x166>
		prev =i;
  801a3f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a42:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i +=areaSize[i];
  801a45:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a48:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801a4f:	01 45 e8             	add    %eax,-0x18(%ebp)
		areaState[next] =AREA_NONE;
		areaSize[index] =n;}

	uint32 prev =NO_AREA;
	uint32 i =0;
	while (i <index){
  801a52:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a55:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801a58:	72 e5                	jb     801a3f <free+0x153>
		prev =i;
		i +=areaSize[i];
	}
	if (prev!= NO_AREA && areaState[prev]==AREA_FREE){
  801a5a:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  801a5e:	74 4b                	je     801aab <free+0x1bf>
  801a60:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a63:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801a6a:	83 f8 02             	cmp    $0x2,%eax
  801a6d:	75 3c                	jne    801aab <free+0x1bf>
		n +=areaSize[prev];
  801a6f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a72:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801a79:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[index] =0;
  801a7c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a7f:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801a86:	00 00 00 00 
		areaState[index] =AREA_NONE;
  801a8a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a8d:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801a94:	00 00 00 00 
		areaSize[prev] =n;
  801a98:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a9b:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801a9e:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
		index = prev;}
  801aa5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801aa8:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (index +n == usedPages) {
  801aab:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801aae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ab1:	01 d0                	add    %edx,%eax
  801ab3:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801ab6:	75 2f                	jne    801ae7 <free+0x1fb>
		areaSize[index] =0;
  801ab8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801abb:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801ac2:	00 00 00 00 
		areaState[index] =AREA_NONE;
  801ac6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ac9:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801ad0:	00 00 00 00 
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}
  801ad4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ad7:	05 00 00 08 00       	add    $0x80000,%eax
  801adc:	c1 e0 0c             	shl    $0xc,%eax
  801adf:	a3 4c 40 90 00       	mov    %eax,0x90404c
  801ae4:	eb 01                	jmp    801ae7 <free+0x1fb>
void free(void* virtual_address) {
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  801ae6:	90                   	nop
	if (index +n == usedPages) {
		areaSize[index] =0;
		areaState[index] =AREA_NONE;
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}

}
  801ae7:	c9                   	leave  
  801ae8:	c3                   	ret    

00801ae9 <smalloc>:
//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable) {
  801ae9:	55                   	push   %ebp
  801aea:	89 e5                	mov    %esp,%ebp
  801aec:	83 ec 58             	sub    $0x58,%esp
  801aef:	8b 45 10             	mov    0x10(%ebp),%eax
  801af2:	88 45 b4             	mov    %al,-0x4c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801af5:	e8 7d fb ff ff       	call   801677 <uheap_init>
	if (size == 0) return NULL ;
  801afa:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801afe:	75 0a                	jne    801b0a <smalloc+0x21>
  801b00:	b8 00 00 00 00       	mov    $0x0,%eax
  801b05:	e9 e4 02 00 00       	jmp    801dee <smalloc+0x305>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	//panic("smalloc() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  801b0a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801b0e:	75 0a                	jne    801b1a <smalloc+0x31>
  801b10:	b8 00 00 00 00       	mov    $0x0,%eax
  801b15:	e9 d4 02 00 00       	jmp    801dee <smalloc+0x305>
	uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  801b1a:	c7 45 d8 00 10 00 00 	movl   $0x1000,-0x28(%ebp)
  801b21:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b24:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b27:	01 d0                	add    %edx,%eax
  801b29:	48                   	dec    %eax
  801b2a:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  801b2d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801b30:	ba 00 00 00 00       	mov    $0x0,%edx
  801b35:	f7 75 d8             	divl   -0x28(%ebp)
  801b38:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801b3b:	29 d0                	sub    %edx,%eax
  801b3d:	c1 e8 0c             	shr    $0xc,%eax
  801b40:	89 45 d0             	mov    %eax,-0x30(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801b43:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801b48:	05 00 00 00 80       	add    $0x80000000,%eax
  801b4d:	c1 e8 0c             	shr    $0xc,%eax
  801b50:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 bgin = NO_AREA;
  801b53:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  801b5a:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gSize = 0;
  801b61:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  801b68:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < uPag) {
  801b6f:	eb 64                	jmp    801bd5 <smalloc+0xec>
		if (areaState[i] == AREA_FREE) {
  801b71:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b74:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801b7b:	83 f8 02             	cmp    $0x2,%eax
  801b7e:	75 48                	jne    801bc8 <smalloc+0xdf>
		if (areaSize[i] == need){
  801b80:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b83:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801b8a:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801b8d:	75 08                	jne    801b97 <smalloc+0xae>
		 bgin = i;
  801b8f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b92:	89 45 f4             	mov    %eax,-0xc(%ebp)
		 break;}
  801b95:	eb 46                	jmp    801bdd <smalloc+0xf4>
		if (areaSize[i] > need&&areaSize[i]> gSize){
  801b97:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b9a:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801ba1:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801ba4:	76 22                	jbe    801bc8 <smalloc+0xdf>
  801ba6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ba9:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801bb0:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801bb3:	76 13                	jbe    801bc8 <smalloc+0xdf>
				gindex=i;
  801bb5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801bb8:	89 45 f0             	mov    %eax,-0x10(%ebp)
				gSize=areaSize[i];}  }
  801bbb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801bbe:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801bc5:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i];}
  801bc8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801bcb:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801bd2:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gSize = 0;
	uint32 i = 0;
	while (i < uPag) {
  801bd5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801bd8:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801bdb:	72 94                	jb     801b71 <smalloc+0x88>
		 break;}
		if (areaSize[i] > need&&areaSize[i]> gSize){
				gindex=i;
				gSize=areaSize[i];}  }
		i += areaSize[i];}
	if(bgin == NO_AREA && gindex != NO_AREA) {
  801bdd:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801be1:	75 36                	jne    801c19 <smalloc+0x130>
  801be3:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801be7:	74 30                	je     801c19 <smalloc+0x130>
		bgin = gindex;
  801be9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801bec:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[bgin + need] = gSize - need;
  801bef:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801bf2:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801bf5:	01 c2                	add    %eax,%edx
  801bf7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801bfa:	2b 45 d0             	sub    -0x30(%ebp),%eax
  801bfd:	89 04 95 40 40 80 00 	mov    %eax,0x804040(,%edx,4)
		areaState[bgin + need] = AREA_FREE; }
  801c04:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c07:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801c0a:	01 d0                	add    %edx,%eax
  801c0c:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801c13:	02 00 00 00 
  801c17:	eb 46                	jmp    801c5f <smalloc+0x176>
	else if (bgin==NO_AREA) {
  801c19:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801c1d:	75 40                	jne    801c5f <smalloc+0x176>
	uint32 pagl = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  801c1f:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801c24:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801c29:	29 c2                	sub    %eax,%edx
  801c2b:	89 d0                	mov    %edx,%eax
  801c2d:	c1 e8 0c             	shr    $0xc,%eax
  801c30:	89 45 c8             	mov    %eax,-0x38(%ebp)
	if (need> pagl)return NULL;
  801c33:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801c36:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801c39:	76 0a                	jbe    801c45 <smalloc+0x15c>
  801c3b:	b8 00 00 00 00       	mov    $0x0,%eax
  801c40:	e9 a9 01 00 00       	jmp    801dee <smalloc+0x305>
	bgin = uPag;
  801c45:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801c48:	89 45 f4             	mov    %eax,-0xc(%ebp)
	uheapPageAllocBreak +=need * PAGE_SIZE;
  801c4b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801c4e:	c1 e0 0c             	shl    $0xc,%eax
  801c51:	89 c2                	mov    %eax,%edx
  801c53:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801c58:	01 d0                	add    %edx,%eax
  801c5a:	a3 4c 40 90 00       	mov    %eax,0x90404c
}
	areaSize[bgin]=need;
  801c5f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c62:	8b 55 d0             	mov    -0x30(%ebp),%edx
  801c65:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	areaState[bgin]=AREA_USED;
  801c6c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c6f:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  801c76:	01 00 00 00 
	uint32 address=USER_HEAP_START + bgin * PAGE_SIZE;
  801c7a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c7d:	05 00 00 08 00       	add    $0x80000,%eax
  801c82:	c1 e0 0c             	shl    $0xc,%eax
  801c85:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	int32 id=sys_create_shared_object(sharedVarName, size, isWritable, (void*)address);
  801c88:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  801c8b:	0f b6 45 b4          	movzbl -0x4c(%ebp),%eax
  801c8f:	52                   	push   %edx
  801c90:	50                   	push   %eax
  801c91:	ff 75 0c             	pushl  0xc(%ebp)
  801c94:	ff 75 08             	pushl  0x8(%ebp)
  801c97:	e8 2f 08 00 00       	call   8024cb <sys_create_shared_object>
  801c9c:	83 c4 10             	add    $0x10,%esp
  801c9f:	89 45 c0             	mov    %eax,-0x40(%ebp)
	if (id < 0){
  801ca2:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  801ca6:	0f 89 3f 01 00 00    	jns    801deb <smalloc+0x302>
		 uint32 n= areaSize[bgin];
  801cac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801caf:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801cb6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		 areaState[bgin] = AREA_FREE;
  801cb9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cbc:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801cc3:	02 00 00 00 
		 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801cc7:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801ccc:	05 00 00 00 80       	add    $0x80000000,%eax
  801cd1:	c1 e8 0c             	shr    $0xc,%eax
  801cd4:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 next = bgin + n;
  801cd7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801cda:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801cdd:	01 d0                	add    %edx,%eax
  801cdf:	89 45 bc             	mov    %eax,-0x44(%ebp)
			if(next < uPag && areaState[next] == AREA_FREE) {
  801ce2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801ce5:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801ce8:	73 45                	jae    801d2f <smalloc+0x246>
  801cea:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801ced:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801cf4:	83 f8 02             	cmp    $0x2,%eax
  801cf7:	75 36                	jne    801d2f <smalloc+0x246>
				n +=areaSize[next];
  801cf9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801cfc:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801d03:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[next] = 0;
  801d06:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801d09:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801d10:	00 00 00 00 
				areaState[next] = AREA_NONE;
  801d14:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801d17:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801d1e:	00 00 00 00 
                areaSize[bgin] = n; }
  801d22:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d25:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801d28:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
			    uint32 pre = NO_AREA;
  801d2f:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			    uint32 scann = 0;
  801d36:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
			 while (scann < bgin)  {
  801d3d:	eb 13                	jmp    801d52 <smalloc+0x269>
				pre = scann;
  801d3f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801d42:	89 45 e0             	mov    %eax,-0x20(%ebp)
				scann +=areaSize[scann];}
  801d45:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801d48:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801d4f:	01 45 dc             	add    %eax,-0x24(%ebp)
				areaSize[next] = 0;
				areaState[next] = AREA_NONE;
                areaSize[bgin] = n; }
			    uint32 pre = NO_AREA;
			    uint32 scann = 0;
			 while (scann < bgin)  {
  801d52:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801d55:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801d58:	72 e5                	jb     801d3f <smalloc+0x256>
				pre = scann;
				scann +=areaSize[scann];}
			if (pre!=NO_AREA && areaState[pre]==AREA_FREE){
  801d5a:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  801d5e:	74 4b                	je     801dab <smalloc+0x2c2>
  801d60:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d63:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801d6a:	83 f8 02             	cmp    $0x2,%eax
  801d6d:	75 3c                	jne    801dab <smalloc+0x2c2>
				n+=areaSize[pre];
  801d6f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d72:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801d79:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[bgin] = 0;
  801d7c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d7f:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801d86:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  801d8a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d8d:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801d94:	00 00 00 00 
				areaSize[pre] = n;
  801d98:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d9b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801d9e:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
				bgin = pre;
  801da5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801da8:	89 45 f4             	mov    %eax,-0xc(%ebp)
			}
		if(bgin+n==uPag){
  801dab:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801dae:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801db1:	01 d0                	add    %edx,%eax
  801db3:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801db6:	75 2c                	jne    801de4 <smalloc+0x2fb>
				areaSize[bgin]= 0;
  801db8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801dbb:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801dc2:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  801dc6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801dc9:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801dd0:	00 00 00 00 
				uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  801dd4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801dd7:	05 00 00 08 00       	add    $0x80000,%eax
  801ddc:	c1 e0 0c             	shl    $0xc,%eax
  801ddf:	a3 4c 40 90 00       	mov    %eax,0x90404c
			return NULL; }
  801de4:	b8 00 00 00 00       	mov    $0x0,%eax
  801de9:	eb 03                	jmp    801dee <smalloc+0x305>
	return (void*)address;
  801deb:	8b 45 c4             	mov    -0x3c(%ebp),%eax
 }
  801dee:	c9                   	leave  
  801def:	c3                   	ret    

00801df0 <sget>:
//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName) {
  801df0:	55                   	push   %ebp
  801df1:	89 e5                	mov    %esp,%ebp
  801df3:	83 ec 58             	sub    $0x58,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801df6:	e8 7c f8 ff ff       	call   801677 <uheap_init>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	//panic("sget() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  801dfb:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801dff:	75 0a                	jne    801e0b <sget+0x1b>
  801e01:	b8 00 00 00 00       	mov    $0x0,%eax
  801e06:	e9 08 03 00 00       	jmp    802113 <sget+0x323>
	int size = 0;
  801e0b:	c7 45 b4 00 00 00 00 	movl   $0x0,-0x4c(%ebp)
	int32 objid = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801e12:	8b 45 08             	mov    0x8(%ebp),%eax
  801e15:	83 ec 04             	sub    $0x4,%esp
  801e18:	8d 55 b4             	lea    -0x4c(%ebp),%edx
  801e1b:	52                   	push   %edx
  801e1c:	ff 75 0c             	pushl  0xc(%ebp)
  801e1f:	50                   	push   %eax
  801e20:	e8 d0 06 00 00       	call   8024f5 <sys_get_share_info>
  801e25:	83 c4 10             	add    $0x10,%esp
  801e28:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(objid < 0 || size <= 0) return NULL;
  801e2b:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  801e2f:	78 07                	js     801e38 <sget+0x48>
  801e31:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  801e34:	85 c0                	test   %eax,%eax
  801e36:	7f 0a                	jg     801e42 <sget+0x52>
  801e38:	b8 00 00 00 00       	mov    $0x0,%eax
  801e3d:	e9 d1 02 00 00       	jmp    802113 <sget+0x323>
	uint32 need = ROUNDUP((uint32)size, PAGE_SIZE) / PAGE_SIZE;
  801e42:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  801e49:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  801e4c:	89 c2                	mov    %eax,%edx
  801e4e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801e51:	01 d0                	add    %edx,%eax
  801e53:	48                   	dec    %eax
  801e54:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801e57:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801e5a:	ba 00 00 00 00       	mov    $0x0,%edx
  801e5f:	f7 75 d4             	divl   -0x2c(%ebp)
  801e62:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801e65:	29 d0                	sub    %edx,%eax
  801e67:	c1 e8 0c             	shr    $0xc,%eax
  801e6a:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801e6d:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801e72:	05 00 00 00 80       	add    $0x80000000,%eax
  801e77:	c1 e8 0c             	shr    $0xc,%eax
  801e7a:	89 45 c8             	mov    %eax,-0x38(%ebp)
	uint32 bgin = NO_AREA;
  801e7d:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  801e84:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gsize = 0;
  801e8b:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  801e92:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < usPag) {
  801e99:	eb 64                	jmp    801eff <sget+0x10f>
		if (areaState[i]==AREA_FREE) {
  801e9b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e9e:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801ea5:	83 f8 02             	cmp    $0x2,%eax
  801ea8:	75 48                	jne    801ef2 <sget+0x102>
		if (areaSize[i]==need) {
  801eaa:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ead:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801eb4:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801eb7:	75 08                	jne    801ec1 <sget+0xd1>
			bgin =i;
  801eb9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ebc:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;}
  801ebf:	eb 46                	jmp    801f07 <sget+0x117>
		if(areaSize[i] > need && areaSize[i] > gsize)  {
  801ec1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ec4:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801ecb:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801ece:	76 22                	jbe    801ef2 <sget+0x102>
  801ed0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ed3:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801eda:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801edd:	76 13                	jbe    801ef2 <sget+0x102>
			gindex = i;
  801edf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ee2:	89 45 f0             	mov    %eax,-0x10(%ebp)
			gsize = areaSize[i];}  }
  801ee5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ee8:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801eef:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i]; }
  801ef2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ef5:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801efc:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gsize = 0;
	uint32 i = 0;
	while (i < usPag) {
  801eff:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f02:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801f05:	72 94                	jb     801e9b <sget+0xab>
			break;}
		if(areaSize[i] > need && areaSize[i] > gsize)  {
			gindex = i;
			gsize = areaSize[i];}  }
		i += areaSize[i]; }
	if (bgin == NO_AREA && gindex != NO_AREA) {
  801f07:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801f0b:	75 36                	jne    801f43 <sget+0x153>
  801f0d:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801f11:	74 30                	je     801f43 <sget+0x153>
	 bgin = gindex;
  801f13:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f16:	89 45 f4             	mov    %eax,-0xc(%ebp)
	 areaSize[bgin + need] = gsize - need;
  801f19:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801f1c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801f1f:	01 c2                	add    %eax,%edx
  801f21:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f24:	2b 45 cc             	sub    -0x34(%ebp),%eax
  801f27:	89 04 95 40 40 80 00 	mov    %eax,0x804040(,%edx,4)
	 areaState[bgin + need] = AREA_FREE;} else if(bgin== NO_AREA) {
  801f2e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801f31:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801f34:	01 d0                	add    %edx,%eax
  801f36:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801f3d:	02 00 00 00 
  801f41:	eb 46                	jmp    801f89 <sget+0x199>
  801f43:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801f47:	75 40                	jne    801f89 <sget+0x199>
		uint32 pagL = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  801f49:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801f4e:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801f53:	29 c2                	sub    %eax,%edx
  801f55:	89 d0                	mov    %edx,%eax
  801f57:	c1 e8 0c             	shr    $0xc,%eax
  801f5a:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		if (need > pagL)return NULL;
  801f5d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801f60:	3b 45 c4             	cmp    -0x3c(%ebp),%eax
  801f63:	76 0a                	jbe    801f6f <sget+0x17f>
  801f65:	b8 00 00 00 00       	mov    $0x0,%eax
  801f6a:	e9 a4 01 00 00       	jmp    802113 <sget+0x323>
		bgin = usPag;
  801f6f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801f72:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak += need * PAGE_SIZE;
  801f75:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801f78:	c1 e0 0c             	shl    $0xc,%eax
  801f7b:	89 c2                	mov    %eax,%edx
  801f7d:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801f82:	01 d0                	add    %edx,%eax
  801f84:	a3 4c 40 90 00       	mov    %eax,0x90404c
	}
	areaSize[bgin] = need;
  801f89:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f8c:	8b 55 cc             	mov    -0x34(%ebp),%edx
  801f8f:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	areaState[bgin] = AREA_USED;
  801f96:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f99:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  801fa0:	01 00 00 00 
	uint32 address = USER_HEAP_START + bgin * PAGE_SIZE;
  801fa4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fa7:	05 00 00 08 00       	add    $0x80000,%eax
  801fac:	c1 e0 0c             	shl    $0xc,%eax
  801faf:	89 45 c0             	mov    %eax,-0x40(%ebp)
	int stat = sys_get_shared_object(objid, (void*)address);
  801fb2:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801fb5:	83 ec 08             	sub    $0x8,%esp
  801fb8:	50                   	push   %eax
  801fb9:	ff 75 d8             	pushl  -0x28(%ebp)
  801fbc:	e8 52 05 00 00       	call   802513 <sys_get_shared_object>
  801fc1:	83 c4 10             	add    $0x10,%esp
  801fc4:	89 45 bc             	mov    %eax,-0x44(%ebp)
	if(stat< 0){
  801fc7:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  801fcb:	0f 89 3f 01 00 00    	jns    802110 <sget+0x320>
		uint32 n = areaSize[bgin];
  801fd1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fd4:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801fdb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		areaState[bgin]=AREA_FREE;
  801fde:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fe1:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801fe8:	02 00 00 00 
		usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801fec:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801ff1:	05 00 00 00 80       	add    $0x80000000,%eax
  801ff6:	c1 e8 0c             	shr    $0xc,%eax
  801ff9:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 next = bgin+ n;
  801ffc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801fff:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802002:	01 d0                	add    %edx,%eax
  802004:	89 45 b8             	mov    %eax,-0x48(%ebp)
		if (next < usPag && areaState[next] == AREA_FREE) {
  802007:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80200a:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  80200d:	73 45                	jae    802054 <sget+0x264>
  80200f:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802012:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  802019:	83 f8 02             	cmp    $0x2,%eax
  80201c:	75 36                	jne    802054 <sget+0x264>
		n += areaSize[next];
  80201e:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802021:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  802028:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[next] = 0;
  80202b:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80202e:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  802035:	00 00 00 00 
			areaState[next] = AREA_NONE;
  802039:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80203c:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  802043:	00 00 00 00 
			areaSize[bgin] = n;}
  802047:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80204a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80204d:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
		uint32 pre = NO_AREA;
  802054:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		uint32 scann = 0;
  80205b:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
		while (scann < bgin){
  802062:	eb 13                	jmp    802077 <sget+0x287>
			 pre=scann;
  802064:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802067:	89 45 e0             	mov    %eax,-0x20(%ebp)
			scann+=areaSize[scann];
  80206a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80206d:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  802074:	01 45 dc             	add    %eax,-0x24(%ebp)
			areaSize[next] = 0;
			areaState[next] = AREA_NONE;
			areaSize[bgin] = n;}
		uint32 pre = NO_AREA;
		uint32 scann = 0;
		while (scann < bgin){
  802077:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80207a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80207d:	72 e5                	jb     802064 <sget+0x274>
			 pre=scann;
			scann+=areaSize[scann];
		}
		if (pre != NO_AREA && areaState[pre] == AREA_FREE) {
  80207f:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  802083:	74 4b                	je     8020d0 <sget+0x2e0>
  802085:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802088:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  80208f:	83 f8 02             	cmp    $0x2,%eax
  802092:	75 3c                	jne    8020d0 <sget+0x2e0>
			n += areaSize[pre];
  802094:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802097:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  80209e:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[bgin]=0;
  8020a1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020a4:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  8020ab:	00 00 00 00 
			areaState[bgin]= AREA_NONE;
  8020af:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020b2:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  8020b9:	00 00 00 00 
			areaSize[pre]=n;
  8020bd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020c0:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8020c3:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
			bgin = pre;}
  8020ca:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020cd:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if(bgin + n==usPag) {
  8020d0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8020d3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8020d6:	01 d0                	add    %edx,%eax
  8020d8:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8020db:	75 2c                	jne    802109 <sget+0x319>
			areaSize[bgin] = 0;
  8020dd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020e0:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  8020e7:	00 00 00 00 
			areaState[bgin] = AREA_NONE;
  8020eb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020ee:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  8020f5:	00 00 00 00 
			uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  8020f9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020fc:	05 00 00 08 00       	add    $0x80000,%eax
  802101:	c1 e0 0c             	shl    $0xc,%eax
  802104:	a3 4c 40 90 00       	mov    %eax,0x90404c
		return NULL;
  802109:	b8 00 00 00 00       	mov    $0x0,%eax
  80210e:	eb 03                	jmp    802113 <sget+0x323>
	}
	    return (void*)address;
  802110:	8b 45 c0             	mov    -0x40(%ebp),%eax
}
  802113:	c9                   	leave  
  802114:	c3                   	ret    

00802115 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802115:	55                   	push   %ebp
  802116:	89 e5                	mov    %esp,%ebp
  802118:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  80211b:	8b 45 08             	mov    0x8(%ebp),%eax
  80211e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va < USER_HEAP_START || va >= uheapPageAllocBreak || va % PAGE_SIZE != 0) panic("sfree = invalid address");
  802121:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802124:	85 c0                	test   %eax,%eax
  802126:	79 16                	jns    80213e <sfree+0x29>
  802128:	a1 4c 40 90 00       	mov    0x90404c,%eax
  80212d:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  802130:	73 0c                	jae    80213e <sfree+0x29>
  802132:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802135:	25 ff 0f 00 00       	and    $0xfff,%eax
  80213a:	85 c0                	test   %eax,%eax
  80213c:	74 17                	je     802155 <sfree+0x40>
  80213e:	83 ec 04             	sub    $0x4,%esp
  802141:	68 8b 3b 80 00       	push   $0x803b8b
  802146:	68 4e 01 00 00       	push   $0x14e
  80214b:	68 7f 3b 80 00       	push   $0x803b7f
  802150:	e8 6f e3 ff ff       	call   8004c4 <_panic>
	uint32 start = (va - USER_HEAP_START) / PAGE_SIZE;
  802155:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802158:	05 00 00 00 80       	add    $0x80000000,%eax
  80215d:	c1 e8 0c             	shr    $0xc,%eax
  802160:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (areaState[start] != AREA_USED) panic("sfree = invalid address");
  802163:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802166:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  80216d:	83 f8 01             	cmp    $0x1,%eax
  802170:	74 17                	je     802189 <sfree+0x74>
  802172:	83 ec 04             	sub    $0x4,%esp
  802175:	68 8b 3b 80 00       	push   $0x803b8b
  80217a:	68 50 01 00 00       	push   $0x150
  80217f:	68 7f 3b 80 00       	push   $0x803b7f
  802184:	e8 3b e3 ff ff       	call   8004c4 <_panic>
	sys_delete_shared_object(0, virtual_address);
  802189:	83 ec 08             	sub    $0x8,%esp
  80218c:	ff 75 08             	pushl  0x8(%ebp)
  80218f:	6a 00                	push   $0x0
  802191:	e8 9a 03 00 00       	call   802530 <sys_delete_shared_object>
  802196:	83 c4 10             	add    $0x10,%esp
	uint32 n = areaSize[start];
  802199:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80219c:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8021a3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[start] = AREA_FREE;
  8021a6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021a9:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  8021b0:	02 00 00 00 
	uint32 usedPages = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  8021b4:	a1 4c 40 90 00       	mov    0x90404c,%eax
  8021b9:	05 00 00 00 80       	add    $0x80000000,%eax
  8021be:	c1 e8 0c             	shr    $0xc,%eax
  8021c1:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 next = start + n;
  8021c4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8021c7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021ca:	01 d0                	add    %edx,%eax
  8021cc:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (next < usedPages && areaState[next] == AREA_FREE) {
  8021cf:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8021d2:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8021d5:	73 45                	jae    80221c <sfree+0x107>
  8021d7:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8021da:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8021e1:	83 f8 02             	cmp    $0x2,%eax
  8021e4:	75 36                	jne    80221c <sfree+0x107>
			n += areaSize[next];
  8021e6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8021e9:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8021f0:	01 45 f0             	add    %eax,-0x10(%ebp)
			areaSize[next] = 0;
  8021f3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8021f6:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  8021fd:	00 00 00 00 
			areaState[next] = AREA_NONE;
  802201:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802204:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  80220b:	00 00 00 00 
			areaSize[start] = n;
  80220f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802212:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802215:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	}
	uint32 prev = NO_AREA;
  80221c:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 k = 0;
  802223:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (k < start) {
  80222a:	eb 13                	jmp    80223f <sfree+0x12a>
		prev = k;
  80222c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80222f:	89 45 ec             	mov    %eax,-0x14(%ebp)
		k += areaSize[k];
  802232:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802235:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  80223c:	01 45 e8             	add    %eax,-0x18(%ebp)
			areaState[next] = AREA_NONE;
			areaSize[start] = n;
	}
	uint32 prev = NO_AREA;
	uint32 k = 0;
	while (k < start) {
  80223f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802242:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802245:	72 e5                	jb     80222c <sfree+0x117>
		prev = k;
		k += areaSize[k];
	}
	if (prev != NO_AREA && areaState[prev] == AREA_FREE) {
  802247:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  80224b:	74 4b                	je     802298 <sfree+0x183>
  80224d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802250:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  802257:	83 f8 02             	cmp    $0x2,%eax
  80225a:	75 3c                	jne    802298 <sfree+0x183>
		n += areaSize[prev];
  80225c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80225f:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  802266:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[start] = 0;
  802269:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80226c:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  802273:	00 00 00 00 
		areaState[start] = AREA_NONE;
  802277:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80227a:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  802281:	00 00 00 00 
		areaSize[prev] = n;
  802285:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802288:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80228b:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
		start = prev;
  802292:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802295:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}
	if (start + n == usedPages) {
  802298:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80229b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80229e:	01 d0                	add    %edx,%eax
  8022a0:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8022a3:	75 2c                	jne    8022d1 <sfree+0x1bc>
		areaSize[start] = 0;
  8022a5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022a8:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  8022af:	00 00 00 00 
		areaState[start] = AREA_NONE;
  8022b3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022b6:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  8022bd:	00 00 00 00 
		uheapPageAllocBreak = USER_HEAP_START + start * PAGE_SIZE;
  8022c1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022c4:	05 00 00 08 00       	add    $0x80000,%eax
  8022c9:	c1 e0 0c             	shl    $0xc,%eax
  8022cc:	a3 4c 40 90 00       	mov    %eax,0x90404c
	}
}
  8022d1:	90                   	nop
  8022d2:	c9                   	leave  
  8022d3:	c3                   	ret    

008022d4 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8022d4:	55                   	push   %ebp
  8022d5:	89 e5                	mov    %esp,%ebp
  8022d7:	57                   	push   %edi
  8022d8:	56                   	push   %esi
  8022d9:	53                   	push   %ebx
  8022da:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8022dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8022e0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022e3:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8022e6:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8022e9:	8b 7d 18             	mov    0x18(%ebp),%edi
  8022ec:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8022ef:	cd 30                	int    $0x30
  8022f1:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8022f4:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8022f7:	83 c4 10             	add    $0x10,%esp
  8022fa:	5b                   	pop    %ebx
  8022fb:	5e                   	pop    %esi
  8022fc:	5f                   	pop    %edi
  8022fd:	5d                   	pop    %ebp
  8022fe:	c3                   	ret    

008022ff <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8022ff:	55                   	push   %ebp
  802300:	89 e5                	mov    %esp,%ebp
  802302:	83 ec 04             	sub    $0x4,%esp
  802305:	8b 45 10             	mov    0x10(%ebp),%eax
  802308:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80230b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80230e:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802312:	8b 45 08             	mov    0x8(%ebp),%eax
  802315:	6a 00                	push   $0x0
  802317:	51                   	push   %ecx
  802318:	52                   	push   %edx
  802319:	ff 75 0c             	pushl  0xc(%ebp)
  80231c:	50                   	push   %eax
  80231d:	6a 00                	push   $0x0
  80231f:	e8 b0 ff ff ff       	call   8022d4 <syscall>
  802324:	83 c4 18             	add    $0x18,%esp
}
  802327:	90                   	nop
  802328:	c9                   	leave  
  802329:	c3                   	ret    

0080232a <sys_cgetc>:

int
sys_cgetc(void)
{
  80232a:	55                   	push   %ebp
  80232b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80232d:	6a 00                	push   $0x0
  80232f:	6a 00                	push   $0x0
  802331:	6a 00                	push   $0x0
  802333:	6a 00                	push   $0x0
  802335:	6a 00                	push   $0x0
  802337:	6a 02                	push   $0x2
  802339:	e8 96 ff ff ff       	call   8022d4 <syscall>
  80233e:	83 c4 18             	add    $0x18,%esp
}
  802341:	c9                   	leave  
  802342:	c3                   	ret    

00802343 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802343:	55                   	push   %ebp
  802344:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802346:	6a 00                	push   $0x0
  802348:	6a 00                	push   $0x0
  80234a:	6a 00                	push   $0x0
  80234c:	6a 00                	push   $0x0
  80234e:	6a 00                	push   $0x0
  802350:	6a 03                	push   $0x3
  802352:	e8 7d ff ff ff       	call   8022d4 <syscall>
  802357:	83 c4 18             	add    $0x18,%esp
}
  80235a:	90                   	nop
  80235b:	c9                   	leave  
  80235c:	c3                   	ret    

0080235d <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80235d:	55                   	push   %ebp
  80235e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802360:	6a 00                	push   $0x0
  802362:	6a 00                	push   $0x0
  802364:	6a 00                	push   $0x0
  802366:	6a 00                	push   $0x0
  802368:	6a 00                	push   $0x0
  80236a:	6a 04                	push   $0x4
  80236c:	e8 63 ff ff ff       	call   8022d4 <syscall>
  802371:	83 c4 18             	add    $0x18,%esp
}
  802374:	90                   	nop
  802375:	c9                   	leave  
  802376:	c3                   	ret    

00802377 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802377:	55                   	push   %ebp
  802378:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80237a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80237d:	8b 45 08             	mov    0x8(%ebp),%eax
  802380:	6a 00                	push   $0x0
  802382:	6a 00                	push   $0x0
  802384:	6a 00                	push   $0x0
  802386:	52                   	push   %edx
  802387:	50                   	push   %eax
  802388:	6a 08                	push   $0x8
  80238a:	e8 45 ff ff ff       	call   8022d4 <syscall>
  80238f:	83 c4 18             	add    $0x18,%esp
}
  802392:	c9                   	leave  
  802393:	c3                   	ret    

00802394 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802394:	55                   	push   %ebp
  802395:	89 e5                	mov    %esp,%ebp
  802397:	56                   	push   %esi
  802398:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  802399:	8b 75 18             	mov    0x18(%ebp),%esi
  80239c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80239f:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8023a2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8023a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8023a8:	56                   	push   %esi
  8023a9:	53                   	push   %ebx
  8023aa:	51                   	push   %ecx
  8023ab:	52                   	push   %edx
  8023ac:	50                   	push   %eax
  8023ad:	6a 09                	push   $0x9
  8023af:	e8 20 ff ff ff       	call   8022d4 <syscall>
  8023b4:	83 c4 18             	add    $0x18,%esp
}
  8023b7:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8023ba:	5b                   	pop    %ebx
  8023bb:	5e                   	pop    %esi
  8023bc:	5d                   	pop    %ebp
  8023bd:	c3                   	ret    

008023be <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8023be:	55                   	push   %ebp
  8023bf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8023c1:	6a 00                	push   $0x0
  8023c3:	6a 00                	push   $0x0
  8023c5:	6a 00                	push   $0x0
  8023c7:	6a 00                	push   $0x0
  8023c9:	ff 75 08             	pushl  0x8(%ebp)
  8023cc:	6a 0a                	push   $0xa
  8023ce:	e8 01 ff ff ff       	call   8022d4 <syscall>
  8023d3:	83 c4 18             	add    $0x18,%esp
}
  8023d6:	c9                   	leave  
  8023d7:	c3                   	ret    

008023d8 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8023d8:	55                   	push   %ebp
  8023d9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8023db:	6a 00                	push   $0x0
  8023dd:	6a 00                	push   $0x0
  8023df:	6a 00                	push   $0x0
  8023e1:	ff 75 0c             	pushl  0xc(%ebp)
  8023e4:	ff 75 08             	pushl  0x8(%ebp)
  8023e7:	6a 0b                	push   $0xb
  8023e9:	e8 e6 fe ff ff       	call   8022d4 <syscall>
  8023ee:	83 c4 18             	add    $0x18,%esp
}
  8023f1:	c9                   	leave  
  8023f2:	c3                   	ret    

008023f3 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8023f3:	55                   	push   %ebp
  8023f4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8023f6:	6a 00                	push   $0x0
  8023f8:	6a 00                	push   $0x0
  8023fa:	6a 00                	push   $0x0
  8023fc:	6a 00                	push   $0x0
  8023fe:	6a 00                	push   $0x0
  802400:	6a 0c                	push   $0xc
  802402:	e8 cd fe ff ff       	call   8022d4 <syscall>
  802407:	83 c4 18             	add    $0x18,%esp
}
  80240a:	c9                   	leave  
  80240b:	c3                   	ret    

0080240c <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80240c:	55                   	push   %ebp
  80240d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80240f:	6a 00                	push   $0x0
  802411:	6a 00                	push   $0x0
  802413:	6a 00                	push   $0x0
  802415:	6a 00                	push   $0x0
  802417:	6a 00                	push   $0x0
  802419:	6a 0d                	push   $0xd
  80241b:	e8 b4 fe ff ff       	call   8022d4 <syscall>
  802420:	83 c4 18             	add    $0x18,%esp
}
  802423:	c9                   	leave  
  802424:	c3                   	ret    

00802425 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802425:	55                   	push   %ebp
  802426:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802428:	6a 00                	push   $0x0
  80242a:	6a 00                	push   $0x0
  80242c:	6a 00                	push   $0x0
  80242e:	6a 00                	push   $0x0
  802430:	6a 00                	push   $0x0
  802432:	6a 0e                	push   $0xe
  802434:	e8 9b fe ff ff       	call   8022d4 <syscall>
  802439:	83 c4 18             	add    $0x18,%esp
}
  80243c:	c9                   	leave  
  80243d:	c3                   	ret    

0080243e <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80243e:	55                   	push   %ebp
  80243f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802441:	6a 00                	push   $0x0
  802443:	6a 00                	push   $0x0
  802445:	6a 00                	push   $0x0
  802447:	6a 00                	push   $0x0
  802449:	6a 00                	push   $0x0
  80244b:	6a 0f                	push   $0xf
  80244d:	e8 82 fe ff ff       	call   8022d4 <syscall>
  802452:	83 c4 18             	add    $0x18,%esp
}
  802455:	c9                   	leave  
  802456:	c3                   	ret    

00802457 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802457:	55                   	push   %ebp
  802458:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80245a:	6a 00                	push   $0x0
  80245c:	6a 00                	push   $0x0
  80245e:	6a 00                	push   $0x0
  802460:	6a 00                	push   $0x0
  802462:	ff 75 08             	pushl  0x8(%ebp)
  802465:	6a 10                	push   $0x10
  802467:	e8 68 fe ff ff       	call   8022d4 <syscall>
  80246c:	83 c4 18             	add    $0x18,%esp
}
  80246f:	c9                   	leave  
  802470:	c3                   	ret    

00802471 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802471:	55                   	push   %ebp
  802472:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802474:	6a 00                	push   $0x0
  802476:	6a 00                	push   $0x0
  802478:	6a 00                	push   $0x0
  80247a:	6a 00                	push   $0x0
  80247c:	6a 00                	push   $0x0
  80247e:	6a 11                	push   $0x11
  802480:	e8 4f fe ff ff       	call   8022d4 <syscall>
  802485:	83 c4 18             	add    $0x18,%esp
}
  802488:	90                   	nop
  802489:	c9                   	leave  
  80248a:	c3                   	ret    

0080248b <sys_cputc>:

void
sys_cputc(const char c)
{
  80248b:	55                   	push   %ebp
  80248c:	89 e5                	mov    %esp,%ebp
  80248e:	83 ec 04             	sub    $0x4,%esp
  802491:	8b 45 08             	mov    0x8(%ebp),%eax
  802494:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802497:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80249b:	6a 00                	push   $0x0
  80249d:	6a 00                	push   $0x0
  80249f:	6a 00                	push   $0x0
  8024a1:	6a 00                	push   $0x0
  8024a3:	50                   	push   %eax
  8024a4:	6a 01                	push   $0x1
  8024a6:	e8 29 fe ff ff       	call   8022d4 <syscall>
  8024ab:	83 c4 18             	add    $0x18,%esp
}
  8024ae:	90                   	nop
  8024af:	c9                   	leave  
  8024b0:	c3                   	ret    

008024b1 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8024b1:	55                   	push   %ebp
  8024b2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8024b4:	6a 00                	push   $0x0
  8024b6:	6a 00                	push   $0x0
  8024b8:	6a 00                	push   $0x0
  8024ba:	6a 00                	push   $0x0
  8024bc:	6a 00                	push   $0x0
  8024be:	6a 14                	push   $0x14
  8024c0:	e8 0f fe ff ff       	call   8022d4 <syscall>
  8024c5:	83 c4 18             	add    $0x18,%esp
}
  8024c8:	90                   	nop
  8024c9:	c9                   	leave  
  8024ca:	c3                   	ret    

008024cb <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8024cb:	55                   	push   %ebp
  8024cc:	89 e5                	mov    %esp,%ebp
  8024ce:	83 ec 04             	sub    $0x4,%esp
  8024d1:	8b 45 10             	mov    0x10(%ebp),%eax
  8024d4:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8024d7:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8024da:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8024de:	8b 45 08             	mov    0x8(%ebp),%eax
  8024e1:	6a 00                	push   $0x0
  8024e3:	51                   	push   %ecx
  8024e4:	52                   	push   %edx
  8024e5:	ff 75 0c             	pushl  0xc(%ebp)
  8024e8:	50                   	push   %eax
  8024e9:	6a 15                	push   $0x15
  8024eb:	e8 e4 fd ff ff       	call   8022d4 <syscall>
  8024f0:	83 c4 18             	add    $0x18,%esp
}
  8024f3:	c9                   	leave  
  8024f4:	c3                   	ret    

008024f5 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8024f5:	55                   	push   %ebp
  8024f6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8024f8:	8b 55 10             	mov    0x10(%ebp),%edx
  8024fb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024fe:	6a 00                	push   $0x0
  802500:	6a 00                	push   $0x0
  802502:	52                   	push   %edx
  802503:	50                   	push   %eax
  802504:	ff 75 08             	pushl  0x8(%ebp)
  802507:	6a 16                	push   $0x16
  802509:	e8 c6 fd ff ff       	call   8022d4 <syscall>
  80250e:	83 c4 18             	add    $0x18,%esp
}
  802511:	c9                   	leave  
  802512:	c3                   	ret    

00802513 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802513:	55                   	push   %ebp
  802514:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802516:	8b 55 0c             	mov    0xc(%ebp),%edx
  802519:	8b 45 08             	mov    0x8(%ebp),%eax
  80251c:	6a 00                	push   $0x0
  80251e:	6a 00                	push   $0x0
  802520:	6a 00                	push   $0x0
  802522:	52                   	push   %edx
  802523:	50                   	push   %eax
  802524:	6a 17                	push   $0x17
  802526:	e8 a9 fd ff ff       	call   8022d4 <syscall>
  80252b:	83 c4 18             	add    $0x18,%esp
}
  80252e:	c9                   	leave  
  80252f:	c3                   	ret    

00802530 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802530:	55                   	push   %ebp
  802531:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802533:	8b 55 0c             	mov    0xc(%ebp),%edx
  802536:	8b 45 08             	mov    0x8(%ebp),%eax
  802539:	6a 00                	push   $0x0
  80253b:	6a 00                	push   $0x0
  80253d:	6a 00                	push   $0x0
  80253f:	52                   	push   %edx
  802540:	50                   	push   %eax
  802541:	6a 18                	push   $0x18
  802543:	e8 8c fd ff ff       	call   8022d4 <syscall>
  802548:	83 c4 18             	add    $0x18,%esp
}
  80254b:	c9                   	leave  
  80254c:	c3                   	ret    

0080254d <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80254d:	55                   	push   %ebp
  80254e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802550:	8b 45 08             	mov    0x8(%ebp),%eax
  802553:	6a 00                	push   $0x0
  802555:	ff 75 14             	pushl  0x14(%ebp)
  802558:	ff 75 10             	pushl  0x10(%ebp)
  80255b:	ff 75 0c             	pushl  0xc(%ebp)
  80255e:	50                   	push   %eax
  80255f:	6a 19                	push   $0x19
  802561:	e8 6e fd ff ff       	call   8022d4 <syscall>
  802566:	83 c4 18             	add    $0x18,%esp
}
  802569:	c9                   	leave  
  80256a:	c3                   	ret    

0080256b <sys_run_env>:

void sys_run_env(int32 envId)
{
  80256b:	55                   	push   %ebp
  80256c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80256e:	8b 45 08             	mov    0x8(%ebp),%eax
  802571:	6a 00                	push   $0x0
  802573:	6a 00                	push   $0x0
  802575:	6a 00                	push   $0x0
  802577:	6a 00                	push   $0x0
  802579:	50                   	push   %eax
  80257a:	6a 1a                	push   $0x1a
  80257c:	e8 53 fd ff ff       	call   8022d4 <syscall>
  802581:	83 c4 18             	add    $0x18,%esp
}
  802584:	90                   	nop
  802585:	c9                   	leave  
  802586:	c3                   	ret    

00802587 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802587:	55                   	push   %ebp
  802588:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80258a:	8b 45 08             	mov    0x8(%ebp),%eax
  80258d:	6a 00                	push   $0x0
  80258f:	6a 00                	push   $0x0
  802591:	6a 00                	push   $0x0
  802593:	6a 00                	push   $0x0
  802595:	50                   	push   %eax
  802596:	6a 1b                	push   $0x1b
  802598:	e8 37 fd ff ff       	call   8022d4 <syscall>
  80259d:	83 c4 18             	add    $0x18,%esp
}
  8025a0:	c9                   	leave  
  8025a1:	c3                   	ret    

008025a2 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8025a2:	55                   	push   %ebp
  8025a3:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8025a5:	6a 00                	push   $0x0
  8025a7:	6a 00                	push   $0x0
  8025a9:	6a 00                	push   $0x0
  8025ab:	6a 00                	push   $0x0
  8025ad:	6a 00                	push   $0x0
  8025af:	6a 05                	push   $0x5
  8025b1:	e8 1e fd ff ff       	call   8022d4 <syscall>
  8025b6:	83 c4 18             	add    $0x18,%esp
}
  8025b9:	c9                   	leave  
  8025ba:	c3                   	ret    

008025bb <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8025bb:	55                   	push   %ebp
  8025bc:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8025be:	6a 00                	push   $0x0
  8025c0:	6a 00                	push   $0x0
  8025c2:	6a 00                	push   $0x0
  8025c4:	6a 00                	push   $0x0
  8025c6:	6a 00                	push   $0x0
  8025c8:	6a 06                	push   $0x6
  8025ca:	e8 05 fd ff ff       	call   8022d4 <syscall>
  8025cf:	83 c4 18             	add    $0x18,%esp
}
  8025d2:	c9                   	leave  
  8025d3:	c3                   	ret    

008025d4 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8025d4:	55                   	push   %ebp
  8025d5:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8025d7:	6a 00                	push   $0x0
  8025d9:	6a 00                	push   $0x0
  8025db:	6a 00                	push   $0x0
  8025dd:	6a 00                	push   $0x0
  8025df:	6a 00                	push   $0x0
  8025e1:	6a 07                	push   $0x7
  8025e3:	e8 ec fc ff ff       	call   8022d4 <syscall>
  8025e8:	83 c4 18             	add    $0x18,%esp
}
  8025eb:	c9                   	leave  
  8025ec:	c3                   	ret    

008025ed <sys_exit_env>:


void sys_exit_env(void)
{
  8025ed:	55                   	push   %ebp
  8025ee:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8025f0:	6a 00                	push   $0x0
  8025f2:	6a 00                	push   $0x0
  8025f4:	6a 00                	push   $0x0
  8025f6:	6a 00                	push   $0x0
  8025f8:	6a 00                	push   $0x0
  8025fa:	6a 1c                	push   $0x1c
  8025fc:	e8 d3 fc ff ff       	call   8022d4 <syscall>
  802601:	83 c4 18             	add    $0x18,%esp
}
  802604:	90                   	nop
  802605:	c9                   	leave  
  802606:	c3                   	ret    

00802607 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802607:	55                   	push   %ebp
  802608:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80260a:	6a 00                	push   $0x0
  80260c:	6a 00                	push   $0x0
  80260e:	ff 75 10             	pushl  0x10(%ebp)
  802611:	ff 75 0c             	pushl  0xc(%ebp)
  802614:	ff 75 08             	pushl  0x8(%ebp)
  802617:	6a 13                	push   $0x13
  802619:	e8 b6 fc ff ff       	call   8022d4 <syscall>
  80261e:	83 c4 18             	add    $0x18,%esp
	return ;
  802621:	90                   	nop
}
  802622:	c9                   	leave  
  802623:	c3                   	ret    

00802624 <sys_rcr2>:
uint32 sys_rcr2()
{
  802624:	55                   	push   %ebp
  802625:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802627:	6a 00                	push   $0x0
  802629:	6a 00                	push   $0x0
  80262b:	6a 00                	push   $0x0
  80262d:	6a 00                	push   $0x0
  80262f:	6a 00                	push   $0x0
  802631:	6a 1e                	push   $0x1e
  802633:	e8 9c fc ff ff       	call   8022d4 <syscall>
  802638:	83 c4 18             	add    $0x18,%esp
}
  80263b:	c9                   	leave  
  80263c:	c3                   	ret    

0080263d <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80263d:	55                   	push   %ebp
  80263e:	89 e5                	mov    %esp,%ebp
  802640:	83 ec 04             	sub    $0x4,%esp
  802643:	8b 45 08             	mov    0x8(%ebp),%eax
  802646:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802649:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80264d:	6a 00                	push   $0x0
  80264f:	6a 00                	push   $0x0
  802651:	6a 00                	push   $0x0
  802653:	6a 00                	push   $0x0
  802655:	50                   	push   %eax
  802656:	6a 1f                	push   $0x1f
  802658:	e8 77 fc ff ff       	call   8022d4 <syscall>
  80265d:	83 c4 18             	add    $0x18,%esp
	return ;
  802660:	90                   	nop
}
  802661:	c9                   	leave  
  802662:	c3                   	ret    

00802663 <rsttst>:
void rsttst()
{
  802663:	55                   	push   %ebp
  802664:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802666:	6a 00                	push   $0x0
  802668:	6a 00                	push   $0x0
  80266a:	6a 00                	push   $0x0
  80266c:	6a 00                	push   $0x0
  80266e:	6a 00                	push   $0x0
  802670:	6a 21                	push   $0x21
  802672:	e8 5d fc ff ff       	call   8022d4 <syscall>
  802677:	83 c4 18             	add    $0x18,%esp
	return ;
  80267a:	90                   	nop
}
  80267b:	c9                   	leave  
  80267c:	c3                   	ret    

0080267d <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80267d:	55                   	push   %ebp
  80267e:	89 e5                	mov    %esp,%ebp
  802680:	83 ec 04             	sub    $0x4,%esp
  802683:	8b 45 14             	mov    0x14(%ebp),%eax
  802686:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802689:	8b 55 18             	mov    0x18(%ebp),%edx
  80268c:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802690:	52                   	push   %edx
  802691:	50                   	push   %eax
  802692:	ff 75 10             	pushl  0x10(%ebp)
  802695:	ff 75 0c             	pushl  0xc(%ebp)
  802698:	ff 75 08             	pushl  0x8(%ebp)
  80269b:	6a 20                	push   $0x20
  80269d:	e8 32 fc ff ff       	call   8022d4 <syscall>
  8026a2:	83 c4 18             	add    $0x18,%esp
	return ;
  8026a5:	90                   	nop
}
  8026a6:	c9                   	leave  
  8026a7:	c3                   	ret    

008026a8 <chktst>:
void chktst(uint32 n)
{
  8026a8:	55                   	push   %ebp
  8026a9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8026ab:	6a 00                	push   $0x0
  8026ad:	6a 00                	push   $0x0
  8026af:	6a 00                	push   $0x0
  8026b1:	6a 00                	push   $0x0
  8026b3:	ff 75 08             	pushl  0x8(%ebp)
  8026b6:	6a 22                	push   $0x22
  8026b8:	e8 17 fc ff ff       	call   8022d4 <syscall>
  8026bd:	83 c4 18             	add    $0x18,%esp
	return ;
  8026c0:	90                   	nop
}
  8026c1:	c9                   	leave  
  8026c2:	c3                   	ret    

008026c3 <inctst>:

void inctst()
{
  8026c3:	55                   	push   %ebp
  8026c4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8026c6:	6a 00                	push   $0x0
  8026c8:	6a 00                	push   $0x0
  8026ca:	6a 00                	push   $0x0
  8026cc:	6a 00                	push   $0x0
  8026ce:	6a 00                	push   $0x0
  8026d0:	6a 23                	push   $0x23
  8026d2:	e8 fd fb ff ff       	call   8022d4 <syscall>
  8026d7:	83 c4 18             	add    $0x18,%esp
	return ;
  8026da:	90                   	nop
}
  8026db:	c9                   	leave  
  8026dc:	c3                   	ret    

008026dd <gettst>:
uint32 gettst()
{
  8026dd:	55                   	push   %ebp
  8026de:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8026e0:	6a 00                	push   $0x0
  8026e2:	6a 00                	push   $0x0
  8026e4:	6a 00                	push   $0x0
  8026e6:	6a 00                	push   $0x0
  8026e8:	6a 00                	push   $0x0
  8026ea:	6a 24                	push   $0x24
  8026ec:	e8 e3 fb ff ff       	call   8022d4 <syscall>
  8026f1:	83 c4 18             	add    $0x18,%esp
}
  8026f4:	c9                   	leave  
  8026f5:	c3                   	ret    

008026f6 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8026f6:	55                   	push   %ebp
  8026f7:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8026f9:	6a 00                	push   $0x0
  8026fb:	6a 00                	push   $0x0
  8026fd:	6a 00                	push   $0x0
  8026ff:	6a 00                	push   $0x0
  802701:	6a 00                	push   $0x0
  802703:	6a 25                	push   $0x25
  802705:	e8 ca fb ff ff       	call   8022d4 <syscall>
  80270a:	83 c4 18             	add    $0x18,%esp
  80270d:	a3 48 40 90 00       	mov    %eax,0x904048
	return uheapPlaceStrategy ;
  802712:	a1 48 40 90 00       	mov    0x904048,%eax
}
  802717:	c9                   	leave  
  802718:	c3                   	ret    

00802719 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802719:	55                   	push   %ebp
  80271a:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80271c:	8b 45 08             	mov    0x8(%ebp),%eax
  80271f:	a3 48 40 90 00       	mov    %eax,0x904048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802724:	6a 00                	push   $0x0
  802726:	6a 00                	push   $0x0
  802728:	6a 00                	push   $0x0
  80272a:	6a 00                	push   $0x0
  80272c:	ff 75 08             	pushl  0x8(%ebp)
  80272f:	6a 26                	push   $0x26
  802731:	e8 9e fb ff ff       	call   8022d4 <syscall>
  802736:	83 c4 18             	add    $0x18,%esp
	return ;
  802739:	90                   	nop
}
  80273a:	c9                   	leave  
  80273b:	c3                   	ret    

0080273c <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80273c:	55                   	push   %ebp
  80273d:	89 e5                	mov    %esp,%ebp
  80273f:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802740:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802743:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802746:	8b 55 0c             	mov    0xc(%ebp),%edx
  802749:	8b 45 08             	mov    0x8(%ebp),%eax
  80274c:	6a 00                	push   $0x0
  80274e:	53                   	push   %ebx
  80274f:	51                   	push   %ecx
  802750:	52                   	push   %edx
  802751:	50                   	push   %eax
  802752:	6a 27                	push   $0x27
  802754:	e8 7b fb ff ff       	call   8022d4 <syscall>
  802759:	83 c4 18             	add    $0x18,%esp
}
  80275c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80275f:	c9                   	leave  
  802760:	c3                   	ret    

00802761 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802761:	55                   	push   %ebp
  802762:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802764:	8b 55 0c             	mov    0xc(%ebp),%edx
  802767:	8b 45 08             	mov    0x8(%ebp),%eax
  80276a:	6a 00                	push   $0x0
  80276c:	6a 00                	push   $0x0
  80276e:	6a 00                	push   $0x0
  802770:	52                   	push   %edx
  802771:	50                   	push   %eax
  802772:	6a 28                	push   $0x28
  802774:	e8 5b fb ff ff       	call   8022d4 <syscall>
  802779:	83 c4 18             	add    $0x18,%esp
}
  80277c:	c9                   	leave  
  80277d:	c3                   	ret    

0080277e <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80277e:	55                   	push   %ebp
  80277f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802781:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802784:	8b 55 0c             	mov    0xc(%ebp),%edx
  802787:	8b 45 08             	mov    0x8(%ebp),%eax
  80278a:	6a 00                	push   $0x0
  80278c:	51                   	push   %ecx
  80278d:	ff 75 10             	pushl  0x10(%ebp)
  802790:	52                   	push   %edx
  802791:	50                   	push   %eax
  802792:	6a 29                	push   $0x29
  802794:	e8 3b fb ff ff       	call   8022d4 <syscall>
  802799:	83 c4 18             	add    $0x18,%esp
}
  80279c:	c9                   	leave  
  80279d:	c3                   	ret    

0080279e <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80279e:	55                   	push   %ebp
  80279f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8027a1:	6a 00                	push   $0x0
  8027a3:	6a 00                	push   $0x0
  8027a5:	ff 75 10             	pushl  0x10(%ebp)
  8027a8:	ff 75 0c             	pushl  0xc(%ebp)
  8027ab:	ff 75 08             	pushl  0x8(%ebp)
  8027ae:	6a 12                	push   $0x12
  8027b0:	e8 1f fb ff ff       	call   8022d4 <syscall>
  8027b5:	83 c4 18             	add    $0x18,%esp
	return ;
  8027b8:	90                   	nop
}
  8027b9:	c9                   	leave  
  8027ba:	c3                   	ret    

008027bb <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8027bb:	55                   	push   %ebp
  8027bc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8027be:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8027c4:	6a 00                	push   $0x0
  8027c6:	6a 00                	push   $0x0
  8027c8:	6a 00                	push   $0x0
  8027ca:	52                   	push   %edx
  8027cb:	50                   	push   %eax
  8027cc:	6a 2a                	push   $0x2a
  8027ce:	e8 01 fb ff ff       	call   8022d4 <syscall>
  8027d3:	83 c4 18             	add    $0x18,%esp
	return;
  8027d6:	90                   	nop
}
  8027d7:	c9                   	leave  
  8027d8:	c3                   	ret    

008027d9 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8027d9:	55                   	push   %ebp
  8027da:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8027dc:	6a 00                	push   $0x0
  8027de:	6a 00                	push   $0x0
  8027e0:	6a 00                	push   $0x0
  8027e2:	6a 00                	push   $0x0
  8027e4:	6a 00                	push   $0x0
  8027e6:	6a 2b                	push   $0x2b
  8027e8:	e8 e7 fa ff ff       	call   8022d4 <syscall>
  8027ed:	83 c4 18             	add    $0x18,%esp
}
  8027f0:	c9                   	leave  
  8027f1:	c3                   	ret    

008027f2 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8027f2:	55                   	push   %ebp
  8027f3:	89 e5                	mov    %esp,%ebp
  8027f5:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8027f8:	83 ec 04             	sub    $0x4,%esp
  8027fb:	68 a3 3b 80 00       	push   $0x803ba3
  802800:	68 0a 01 00 00       	push   $0x10a
  802805:	68 b3 3b 80 00       	push   $0x803bb3
  80280a:	e8 b5 dc ff ff       	call   8004c4 <_panic>

0080280f <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80280f:	55                   	push   %ebp
  802810:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802812:	6a 00                	push   $0x0
  802814:	6a 00                	push   $0x0
  802816:	6a 00                	push   $0x0
  802818:	ff 75 0c             	pushl  0xc(%ebp)
  80281b:	ff 75 08             	pushl  0x8(%ebp)
  80281e:	6a 33                	push   $0x33
  802820:	e8 af fa ff ff       	call   8022d4 <syscall>
  802825:	83 c4 18             	add    $0x18,%esp
	return;
  802828:	90                   	nop
}
  802829:	c9                   	leave  
  80282a:	c3                   	ret    

0080282b <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80282b:	55                   	push   %ebp
  80282c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80282e:	6a 00                	push   $0x0
  802830:	6a 00                	push   $0x0
  802832:	6a 00                	push   $0x0
  802834:	ff 75 0c             	pushl  0xc(%ebp)
  802837:	ff 75 08             	pushl  0x8(%ebp)
  80283a:	6a 34                	push   $0x34
  80283c:	e8 93 fa ff ff       	call   8022d4 <syscall>
  802841:	83 c4 18             	add    $0x18,%esp
	return ;
  802844:	90                   	nop
}
  802845:	c9                   	leave  
  802846:	c3                   	ret    

00802847 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802847:	55                   	push   %ebp
  802848:	89 e5                	mov    %esp,%ebp
  80284a:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80284d:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802854:	eb 36                	jmp    80288c <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802856:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802859:	c1 e0 04             	shl    $0x4,%eax
  80285c:	05 60 40 90 00       	add    $0x904060,%eax
  802861:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802867:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80286a:	c1 e0 04             	shl    $0x4,%eax
  80286d:	05 64 40 90 00       	add    $0x904064,%eax
  802872:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802878:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80287b:	c1 e0 04             	shl    $0x4,%eax
  80287e:	05 6c 40 90 00       	add    $0x90406c,%eax
  802883:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802889:	ff 45 fc             	incl   -0x4(%ebp)
  80288c:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802890:	7e c4                	jle    802856 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802892:	90                   	nop
  802893:	c9                   	leave  
  802894:	c3                   	ret    

00802895 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802895:	55                   	push   %ebp
  802896:	89 e5                	mov    %esp,%ebp
  802898:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80289b:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8028a2:	eb 24                	jmp    8028c8 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8028a4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028a7:	c1 e0 04             	shl    $0x4,%eax
  8028aa:	05 6c 40 90 00       	add    $0x90406c,%eax
  8028af:	8b 00                	mov    (%eax),%eax
  8028b1:	83 ec 04             	sub    $0x4,%esp
  8028b4:	50                   	push   %eax
  8028b5:	ff 75 f4             	pushl  -0xc(%ebp)
  8028b8:	68 c4 3b 80 00       	push   $0x803bc4
  8028bd:	e8 d0 de ff ff       	call   800792 <cprintf>
  8028c2:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8028c5:	ff 45 f4             	incl   -0xc(%ebp)
  8028c8:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8028cc:	7e d6                	jle    8028a4 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8028ce:	90                   	nop
  8028cf:	c9                   	leave  
  8028d0:	c3                   	ret    

008028d1 <get_block_size>:
//============================ REQUIRED FUNCTIONS ==================================//
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va) {
  8028d1:	55                   	push   %ebp
  8028d2:	89 e5                	mov    %esp,%ebp
  8028d4:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	//panic("get_block_size() not implemented");
    if (va == NULL) return 0;
  8028d7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8028db:	75 07                	jne    8028e4 <get_block_size+0x13>
  8028dd:	b8 00 00 00 00       	mov    $0x0,%eax
  8028e2:	eb 1c                	jmp    802900 <get_block_size+0x2f>
    struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  8028e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8028e7:	83 e8 0a             	sub    $0xa,%eax
  8028ea:	89 45 fc             	mov    %eax,-0x4(%ebp)
    return BLOCK_SIZE(block->level);
  8028ed:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028f0:	8a 00                	mov    (%eax),%al
  8028f2:	0f b6 c0             	movzbl %al,%eax
  8028f5:	ba 01 00 00 00       	mov    $0x1,%edx
  8028fa:	88 c1                	mov    %al,%cl
  8028fc:	d3 e2                	shl    %cl,%edx
  8028fe:	89 d0                	mov    %edx,%eax
}
  802900:	c9                   	leave  
  802901:	c3                   	ret    

00802902 <alloc_block>:

//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize) {
  802902:	55                   	push   %ebp
  802903:	89 e5                	mov    %esp,%ebp
  802905:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
  802908:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80290c:	74 09                	je     802917 <alloc_block+0x15>
  80290e:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  802915:	76 0a                	jbe    802921 <alloc_block+0x1f>
  802917:	b8 00 00 00 00       	mov    $0x0,%eax
  80291c:	e9 45 03 00 00       	jmp    802c66 <alloc_block+0x364>
	uint32 totalSize =requiredSize +META_DATA_SIZE;
  802921:	8b 45 08             	mov    0x8(%ebp),%eax
  802924:	83 c0 0a             	add    $0xa,%eax
  802927:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  80292a:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
  80292e:	eb 1b                	jmp    80294b <alloc_block+0x49>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  802930:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  802934:	ba 01 00 00 00       	mov    $0x1,%edx
  802939:	88 c1                	mov    %al,%cl
  80293b:	d3 e2                	shl    %cl,%edx
  80293d:	89 d0                	mov    %edx,%eax
  80293f:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802942:	73 0f                	jae    802953 <alloc_block+0x51>
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
	uint32 totalSize =requiredSize +META_DATA_SIZE;
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  802944:	8a 45 f7             	mov    -0x9(%ebp),%al
  802947:	40                   	inc    %eax
  802948:	88 45 f7             	mov    %al,-0x9(%ebp)
  80294b:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  80294f:	76 df                	jbe    802930 <alloc_block+0x2e>
  802951:	eb 01                	jmp    802954 <alloc_block+0x52>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  802953:	90                   	nop
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
  802954:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  802958:	76 0a                	jbe    802964 <alloc_block+0x62>
  80295a:	b8 00 00 00 00       	mov    $0x0,%eax
  80295f:	e9 02 03 00 00       	jmp    802c66 <alloc_block+0x364>
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  802964:	8a 45 f7             	mov    -0x9(%ebp),%al
  802967:	88 45 f6             	mov    %al,-0xa(%ebp)
  80296a:	eb 19                	jmp    802985 <alloc_block+0x83>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  80296c:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802970:	c1 e0 04             	shl    $0x4,%eax
  802973:	05 60 40 90 00       	add    $0x904060,%eax
  802978:	8b 00                	mov    (%eax),%eax
  80297a:	85 c0                	test   %eax,%eax
  80297c:	75 0f                	jne    80298d <alloc_block+0x8b>
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  80297e:	8a 45 f6             	mov    -0xa(%ebp),%al
  802981:	40                   	inc    %eax
  802982:	88 45 f6             	mov    %al,-0xa(%ebp)
  802985:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  802989:	76 e1                	jbe    80296c <alloc_block+0x6a>
  80298b:	eb 01                	jmp    80298e <alloc_block+0x8c>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  80298d:	90                   	nop

	if (foundLevel >BUDDY_UPPER_LEVEL) {
  80298e:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  802992:	0f 86 0b 01 00 00    	jbe    802aa3 <alloc_block+0x1a1>
		void *page =create_buddy_space();
  802998:	e8 19 ed ff ff       	call   8016b6 <create_buddy_space>
  80299d:	89 45 e8             	mov    %eax,-0x18(%ebp)

	    if (page ==NULL) return NULL;
  8029a0:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8029a4:	75 0a                	jne    8029b0 <alloc_block+0xae>
  8029a6:	b8 00 00 00 00       	mov    $0x0,%eax
  8029ab:	e9 b6 02 00 00       	jmp    802c66 <alloc_block+0x364>

	    struct BlockMetaData *left =(struct BlockMetaData *)page;
  8029b0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8029b3:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8*)page+BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  8029b6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8029b9:	05 00 08 00 00       	add    $0x800,%eax
  8029be:	89 45 e0             	mov    %eax,-0x20(%ebp)
	    left->level =BUDDY_UPPER_LEVEL;
  8029c1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029c4:	c6 00 0b             	movb   $0xb,(%eax)
	    left->is_free =1;
  8029c7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029ca:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =BUDDY_UPPER_LEVEL;
  8029ce:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8029d1:	c6 00 0b             	movb   $0xb,(%eax)
	    right->is_free =1;
  8029d4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8029d7:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],left);
  8029db:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8029df:	75 14                	jne    8029f5 <alloc_block+0xf3>
  8029e1:	83 ec 04             	sub    $0x4,%esp
  8029e4:	68 d4 3b 80 00       	push   $0x803bd4
  8029e9:	6a 55                	push   $0x55
  8029eb:	68 f7 3b 80 00       	push   $0x803bf7
  8029f0:	e8 cf da ff ff       	call   8004c4 <_panic>
  8029f5:	8b 15 10 41 90 00    	mov    0x904110,%edx
  8029fb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029fe:	89 50 02             	mov    %edx,0x2(%eax)
  802a01:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a04:	8b 40 02             	mov    0x2(%eax),%eax
  802a07:	85 c0                	test   %eax,%eax
  802a09:	74 0d                	je     802a18 <alloc_block+0x116>
  802a0b:	a1 10 41 90 00       	mov    0x904110,%eax
  802a10:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802a13:	89 50 06             	mov    %edx,0x6(%eax)
  802a16:	eb 08                	jmp    802a20 <alloc_block+0x11e>
  802a18:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a1b:	a3 14 41 90 00       	mov    %eax,0x904114
  802a20:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a23:	a3 10 41 90 00       	mov    %eax,0x904110
  802a28:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a2b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a32:	a1 1c 41 90 00       	mov    0x90411c,%eax
  802a37:	40                   	inc    %eax
  802a38:	a3 1c 41 90 00       	mov    %eax,0x90411c
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
  802a3d:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802a41:	75 14                	jne    802a57 <alloc_block+0x155>
  802a43:	83 ec 04             	sub    $0x4,%esp
  802a46:	68 d4 3b 80 00       	push   $0x803bd4
  802a4b:	6a 56                	push   $0x56
  802a4d:	68 f7 3b 80 00       	push   $0x803bf7
  802a52:	e8 6d da ff ff       	call   8004c4 <_panic>
  802a57:	8b 15 10 41 90 00    	mov    0x904110,%edx
  802a5d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a60:	89 50 02             	mov    %edx,0x2(%eax)
  802a63:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a66:	8b 40 02             	mov    0x2(%eax),%eax
  802a69:	85 c0                	test   %eax,%eax
  802a6b:	74 0d                	je     802a7a <alloc_block+0x178>
  802a6d:	a1 10 41 90 00       	mov    0x904110,%eax
  802a72:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802a75:	89 50 06             	mov    %edx,0x6(%eax)
  802a78:	eb 08                	jmp    802a82 <alloc_block+0x180>
  802a7a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a7d:	a3 14 41 90 00       	mov    %eax,0x904114
  802a82:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a85:	a3 10 41 90 00       	mov    %eax,0x904110
  802a8a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a8d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a94:	a1 1c 41 90 00       	mov    0x90411c,%eax
  802a99:	40                   	inc    %eax
  802a9a:	a3 1c 41 90 00       	mov    %eax,0x90411c
	    foundLevel =BUDDY_UPPER_LEVEL;}
  802a9f:	c6 45 f6 0b          	movb   $0xb,-0xa(%ebp)

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
  802aa3:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802aa7:	c1 e0 04             	shl    $0x4,%eax
  802aaa:	05 60 40 90 00       	add    $0x904060,%eax
  802aaf:	8b 00                	mov    (%eax),%eax
  802ab1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
  802ab4:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802ab8:	75 14                	jne    802ace <alloc_block+0x1cc>
  802aba:	83 ec 04             	sub    $0x4,%esp
  802abd:	68 0f 3c 80 00       	push   $0x803c0f
  802ac2:	6a 5a                	push   $0x5a
  802ac4:	68 f7 3b 80 00       	push   $0x803bf7
  802ac9:	e8 f6 d9 ff ff       	call   8004c4 <_panic>
  802ace:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ad1:	8b 40 02             	mov    0x2(%eax),%eax
  802ad4:	85 c0                	test   %eax,%eax
  802ad6:	74 11                	je     802ae9 <alloc_block+0x1e7>
  802ad8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802adb:	8b 40 02             	mov    0x2(%eax),%eax
  802ade:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802ae1:	8b 52 06             	mov    0x6(%edx),%edx
  802ae4:	89 50 06             	mov    %edx,0x6(%eax)
  802ae7:	eb 15                	jmp    802afe <alloc_block+0x1fc>
  802ae9:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  802aed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802af0:	8b 40 06             	mov    0x6(%eax),%eax
  802af3:	c1 e2 04             	shl    $0x4,%edx
  802af6:	81 c2 64 40 90 00    	add    $0x904064,%edx
  802afc:	89 02                	mov    %eax,(%edx)
  802afe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b01:	8b 40 06             	mov    0x6(%eax),%eax
  802b04:	85 c0                	test   %eax,%eax
  802b06:	74 11                	je     802b19 <alloc_block+0x217>
  802b08:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b0b:	8b 40 06             	mov    0x6(%eax),%eax
  802b0e:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802b11:	8b 52 02             	mov    0x2(%edx),%edx
  802b14:	89 50 02             	mov    %edx,0x2(%eax)
  802b17:	eb 15                	jmp    802b2e <alloc_block+0x22c>
  802b19:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  802b1d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b20:	8b 40 02             	mov    0x2(%eax),%eax
  802b23:	c1 e2 04             	shl    $0x4,%edx
  802b26:	81 c2 60 40 90 00    	add    $0x904060,%edx
  802b2c:	89 02                	mov    %eax,(%edx)
  802b2e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b31:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802b38:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b3b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b42:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802b46:	89 c2                	mov    %eax,%edx
  802b48:	c1 e2 04             	shl    $0x4,%edx
  802b4b:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802b51:	8b 12                	mov    (%edx),%edx
  802b53:	4a                   	dec    %edx
  802b54:	c1 e0 04             	shl    $0x4,%eax
  802b57:	05 6c 40 90 00       	add    $0x90406c,%eax
  802b5c:	89 10                	mov    %edx,(%eax)
	while (foundLevel > wanted_level) {
  802b5e:	e9 e2 00 00 00       	jmp    802c45 <alloc_block+0x343>
		foundLevel--;
  802b63:	8a 45 f6             	mov    -0xa(%ebp),%al
  802b66:	48                   	dec    %eax
  802b67:	88 45 f6             	mov    %al,-0xa(%ebp)
	    struct BlockMetaData *left = block;
  802b6a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b6d:	89 45 dc             	mov    %eax,-0x24(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8 *)block +BLOCK_SIZE(foundLevel));
  802b70:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802b74:	ba 01 00 00 00       	mov    $0x1,%edx
  802b79:	88 c1                	mov    %al,%cl
  802b7b:	d3 e2                	shl    %cl,%edx
  802b7d:	89 d0                	mov    %edx,%eax
  802b7f:	89 c2                	mov    %eax,%edx
  802b81:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b84:	01 d0                	add    %edx,%eax
  802b86:	89 45 d8             	mov    %eax,-0x28(%ebp)
	    left->level =foundLevel;
  802b89:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802b8c:	8a 55 f6             	mov    -0xa(%ebp),%dl
  802b8f:	88 10                	mov    %dl,(%eax)
	    left->is_free=1;
  802b91:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802b94:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =foundLevel;
  802b98:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b9b:	8a 55 f6             	mov    -0xa(%ebp),%dl
  802b9e:	88 10                	mov    %dl,(%eax)
	    right->is_free =1;
  802ba0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802ba3:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
  802ba7:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  802bab:	75 14                	jne    802bc1 <alloc_block+0x2bf>
  802bad:	83 ec 04             	sub    $0x4,%esp
  802bb0:	68 d4 3b 80 00       	push   $0x803bd4
  802bb5:	6a 63                	push   $0x63
  802bb7:	68 f7 3b 80 00       	push   $0x803bf7
  802bbc:	e8 03 d9 ff ff       	call   8004c4 <_panic>
  802bc1:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802bc5:	c1 e0 04             	shl    $0x4,%eax
  802bc8:	05 60 40 90 00       	add    $0x904060,%eax
  802bcd:	8b 10                	mov    (%eax),%edx
  802bcf:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802bd2:	89 50 02             	mov    %edx,0x2(%eax)
  802bd5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802bd8:	8b 40 02             	mov    0x2(%eax),%eax
  802bdb:	85 c0                	test   %eax,%eax
  802bdd:	74 16                	je     802bf5 <alloc_block+0x2f3>
  802bdf:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802be3:	c1 e0 04             	shl    $0x4,%eax
  802be6:	05 60 40 90 00       	add    $0x904060,%eax
  802beb:	8b 00                	mov    (%eax),%eax
  802bed:	8b 55 d8             	mov    -0x28(%ebp),%edx
  802bf0:	89 50 06             	mov    %edx,0x6(%eax)
  802bf3:	eb 12                	jmp    802c07 <alloc_block+0x305>
  802bf5:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802bf9:	c1 e0 04             	shl    $0x4,%eax
  802bfc:	8d 90 64 40 90 00    	lea    0x904064(%eax),%edx
  802c02:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802c05:	89 02                	mov    %eax,(%edx)
  802c07:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802c0b:	c1 e0 04             	shl    $0x4,%eax
  802c0e:	8d 90 60 40 90 00    	lea    0x904060(%eax),%edx
  802c14:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802c17:	89 02                	mov    %eax,(%edx)
  802c19:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802c1c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c23:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802c27:	89 c2                	mov    %eax,%edx
  802c29:	c1 e2 04             	shl    $0x4,%edx
  802c2c:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802c32:	8b 12                	mov    (%edx),%edx
  802c34:	42                   	inc    %edx
  802c35:	c1 e0 04             	shl    $0x4,%eax
  802c38:	05 6c 40 90 00       	add    $0x90406c,%eax
  802c3d:	89 10                	mov    %edx,(%eax)
	    block =left;
  802c3f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802c42:	89 45 f0             	mov    %eax,-0x10(%ebp)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
	    foundLevel =BUDDY_UPPER_LEVEL;}

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
	while (foundLevel > wanted_level) {
  802c45:	8a 45 f6             	mov    -0xa(%ebp),%al
  802c48:	3a 45 f7             	cmp    -0x9(%ebp),%al
  802c4b:	0f 87 12 ff ff ff    	ja     802b63 <alloc_block+0x261>
	    right->level =foundLevel;
	    right->is_free =1;
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
	    block =left;
	}
	block->level =wanted_level;
  802c51:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c54:	8a 55 f7             	mov    -0x9(%ebp),%dl
  802c57:	88 10                	mov    %dl,(%eax)
	block->is_free =0;
  802c59:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c5c:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	return (void*)((uint8*)block +META_DATA_SIZE);
  802c60:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c63:	83 c0 0a             	add    $0xa,%eax
}
  802c66:	c9                   	leave  
  802c67:	c3                   	ret    

00802c68 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va) {
  802c68:	55                   	push   %ebp
  802c69:	89 e5                	mov    %esp,%ebp
  802c6b:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  802c6e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802c72:	0f 84 3c 02 00 00    	je     802eb4 <free_block+0x24c>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
  802c78:	8b 45 08             	mov    0x8(%ebp),%eax
  802c7b:	83 e8 0a             	sub    $0xa,%eax
  802c7e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(block->is_free ==1) return;
  802c81:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c84:	8a 40 01             	mov    0x1(%eax),%al
  802c87:	3c 01                	cmp    $0x1,%al
  802c89:	0f 84 28 02 00 00    	je     802eb7 <free_block+0x24f>
	while(block->level <=BUDDY_UPPER_LEVEL){
  802c8f:	e9 5b 01 00 00       	jmp    802def <free_block+0x187>
		uint32 buddy_addr=(uint32)block ^BLOCK_SIZE(block->level);
  802c94:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c97:	8a 00                	mov    (%eax),%al
  802c99:	0f b6 c0             	movzbl %al,%eax
  802c9c:	ba 01 00 00 00       	mov    $0x1,%edx
  802ca1:	88 c1                	mov    %al,%cl
  802ca3:	d3 e2                	shl    %cl,%edx
  802ca5:	89 d0                	mov    %edx,%eax
  802ca7:	89 c2                	mov    %eax,%edx
  802ca9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cac:	31 d0                	xor    %edx,%eax
  802cae:	89 45 f0             	mov    %eax,-0x10(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_addr;
  802cb1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802cb4:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if(!buddy->is_free || buddy->level !=block->level) break;
  802cb7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cba:	8a 40 01             	mov    0x1(%eax),%al
  802cbd:	84 c0                	test   %al,%al
  802cbf:	0f 84 37 01 00 00    	je     802dfc <free_block+0x194>
  802cc5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cc8:	8a 10                	mov    (%eax),%dl
  802cca:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ccd:	8a 00                	mov    (%eax),%al
  802ccf:	38 c2                	cmp    %al,%dl
  802cd1:	0f 85 25 01 00 00    	jne    802dfc <free_block+0x194>
		LIST_REMOVE(&(freeBlockLists[buddy->level]),buddy);
  802cd7:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802cdb:	75 14                	jne    802cf1 <free_block+0x89>
  802cdd:	83 ec 04             	sub    $0x4,%esp
  802ce0:	68 0f 3c 80 00       	push   $0x803c0f
  802ce5:	6a 7a                	push   $0x7a
  802ce7:	68 f7 3b 80 00       	push   $0x803bf7
  802cec:	e8 d3 d7 ff ff       	call   8004c4 <_panic>
  802cf1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cf4:	8b 40 02             	mov    0x2(%eax),%eax
  802cf7:	85 c0                	test   %eax,%eax
  802cf9:	74 11                	je     802d0c <free_block+0xa4>
  802cfb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cfe:	8b 40 02             	mov    0x2(%eax),%eax
  802d01:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802d04:	8b 52 06             	mov    0x6(%edx),%edx
  802d07:	89 50 06             	mov    %edx,0x6(%eax)
  802d0a:	eb 19                	jmp    802d25 <free_block+0xbd>
  802d0c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d0f:	8a 00                	mov    (%eax),%al
  802d11:	0f b6 d0             	movzbl %al,%edx
  802d14:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d17:	8b 40 06             	mov    0x6(%eax),%eax
  802d1a:	c1 e2 04             	shl    $0x4,%edx
  802d1d:	81 c2 64 40 90 00    	add    $0x904064,%edx
  802d23:	89 02                	mov    %eax,(%edx)
  802d25:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d28:	8b 40 06             	mov    0x6(%eax),%eax
  802d2b:	85 c0                	test   %eax,%eax
  802d2d:	74 11                	je     802d40 <free_block+0xd8>
  802d2f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d32:	8b 40 06             	mov    0x6(%eax),%eax
  802d35:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802d38:	8b 52 02             	mov    0x2(%edx),%edx
  802d3b:	89 50 02             	mov    %edx,0x2(%eax)
  802d3e:	eb 19                	jmp    802d59 <free_block+0xf1>
  802d40:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d43:	8a 00                	mov    (%eax),%al
  802d45:	0f b6 d0             	movzbl %al,%edx
  802d48:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d4b:	8b 40 02             	mov    0x2(%eax),%eax
  802d4e:	c1 e2 04             	shl    $0x4,%edx
  802d51:	81 c2 60 40 90 00    	add    $0x904060,%edx
  802d57:	89 02                	mov    %eax,(%edx)
  802d59:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d5c:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802d63:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d66:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d6d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d70:	8a 00                	mov    (%eax),%al
  802d72:	0f b6 c0             	movzbl %al,%eax
  802d75:	89 c2                	mov    %eax,%edx
  802d77:	c1 e2 04             	shl    $0x4,%edx
  802d7a:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802d80:	8b 12                	mov    (%edx),%edx
  802d82:	4a                   	dec    %edx
  802d83:	c1 e0 04             	shl    $0x4,%eax
  802d86:	05 6c 40 90 00       	add    $0x90406c,%eax
  802d8b:	89 10                	mov    %edx,(%eax)
		if ((uint32)buddy <(uint32)block){
  802d8d:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802d90:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d93:	39 c2                	cmp    %eax,%edx
  802d95:	73 15                	jae    802dac <free_block+0x144>
			block->level =0;
  802d97:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d9a:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  802d9d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802da0:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			block =buddy;
  802da4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802da7:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802daa:	eb 0d                	jmp    802db9 <free_block+0x151>
		} else {
			buddy->level =0;
  802dac:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802daf:	c6 00 00             	movb   $0x0,(%eax)
			buddy->is_free =0;
  802db2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802db5:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		}
		if (block->level ==BUDDY_UPPER_LEVEL){
  802db9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dbc:	8a 00                	mov    (%eax),%al
  802dbe:	3c 0b                	cmp    $0xb,%al
  802dc0:	75 20                	jne    802de2 <free_block+0x17a>
			block->level =0;
  802dc2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dc5:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  802dc8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dcb:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			delete_buddy_space((void*)block);
  802dcf:	83 ec 0c             	sub    $0xc,%esp
  802dd2:	ff 75 f4             	pushl  -0xc(%ebp)
  802dd5:	e8 23 e9 ff ff       	call   8016fd <delete_buddy_space>
  802dda:	83 c4 10             	add    $0x10,%esp
			return;
  802ddd:	e9 d6 00 00 00       	jmp    802eb8 <free_block+0x250>
		}
		block->level++;
  802de2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802de5:	8a 00                	mov    (%eax),%al
  802de7:	8d 50 01             	lea    0x1(%eax),%edx
  802dea:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ded:	88 10                	mov    %dl,(%eax)
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
	while(block->level <=BUDDY_UPPER_LEVEL){
  802def:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802df2:	8a 00                	mov    (%eax),%al
  802df4:	3c 0b                	cmp    $0xb,%al
  802df6:	0f 86 98 fe ff ff    	jbe    802c94 <free_block+0x2c>
			delete_buddy_space((void*)block);
			return;
		}
		block->level++;
	}
	block->is_free =1;
  802dfc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dff:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
  802e03:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802e07:	75 17                	jne    802e20 <free_block+0x1b8>
  802e09:	83 ec 04             	sub    $0x4,%esp
  802e0c:	68 30 3c 80 00       	push   $0x803c30
  802e11:	68 8c 00 00 00       	push   $0x8c
  802e16:	68 f7 3b 80 00       	push   $0x803bf7
  802e1b:	e8 a4 d6 ff ff       	call   8004c4 <_panic>
  802e20:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e23:	8a 00                	mov    (%eax),%al
  802e25:	0f b6 c0             	movzbl %al,%eax
  802e28:	c1 e0 04             	shl    $0x4,%eax
  802e2b:	05 64 40 90 00       	add    $0x904064,%eax
  802e30:	8b 10                	mov    (%eax),%edx
  802e32:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e35:	89 50 06             	mov    %edx,0x6(%eax)
  802e38:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e3b:	8b 40 06             	mov    0x6(%eax),%eax
  802e3e:	85 c0                	test   %eax,%eax
  802e40:	74 1a                	je     802e5c <free_block+0x1f4>
  802e42:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e45:	8a 00                	mov    (%eax),%al
  802e47:	0f b6 c0             	movzbl %al,%eax
  802e4a:	c1 e0 04             	shl    $0x4,%eax
  802e4d:	05 64 40 90 00       	add    $0x904064,%eax
  802e52:	8b 00                	mov    (%eax),%eax
  802e54:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e57:	89 50 02             	mov    %edx,0x2(%eax)
  802e5a:	eb 16                	jmp    802e72 <free_block+0x20a>
  802e5c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e5f:	8a 00                	mov    (%eax),%al
  802e61:	0f b6 c0             	movzbl %al,%eax
  802e64:	c1 e0 04             	shl    $0x4,%eax
  802e67:	8d 90 60 40 90 00    	lea    0x904060(%eax),%edx
  802e6d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e70:	89 02                	mov    %eax,(%edx)
  802e72:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e75:	8a 00                	mov    (%eax),%al
  802e77:	0f b6 c0             	movzbl %al,%eax
  802e7a:	c1 e0 04             	shl    $0x4,%eax
  802e7d:	8d 90 64 40 90 00    	lea    0x904064(%eax),%edx
  802e83:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e86:	89 02                	mov    %eax,(%edx)
  802e88:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e8b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802e92:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e95:	8a 00                	mov    (%eax),%al
  802e97:	0f b6 c0             	movzbl %al,%eax
  802e9a:	89 c2                	mov    %eax,%edx
  802e9c:	c1 e2 04             	shl    $0x4,%edx
  802e9f:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802ea5:	8b 12                	mov    (%edx),%edx
  802ea7:	42                   	inc    %edx
  802ea8:	c1 e0 04             	shl    $0x4,%eax
  802eab:	05 6c 40 90 00       	add    $0x90406c,%eax
  802eb0:	89 10                	mov    %edx,(%eax)
  802eb2:	eb 04                	jmp    802eb8 <free_block+0x250>
void free_block(void *va) {
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  802eb4:	90                   	nop
  802eb5:	eb 01                	jmp    802eb8 <free_block+0x250>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
  802eb7:	90                   	nop
		}
		block->level++;
	}
	block->is_free =1;
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
}
  802eb8:	c9                   	leave  
  802eb9:	c3                   	ret    

00802eba <realloc_block>:
//=================================================================================//

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize) {
  802eba:	55                   	push   %ebp
  802ebb:	89 e5                	mov    %esp,%ebp
  802ebd:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if (va == NULL) return alloc_block(newSize);
  802ec0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802ec4:	75 13                	jne    802ed9 <realloc_block+0x1f>
  802ec6:	83 ec 0c             	sub    $0xc,%esp
  802ec9:	ff 75 0c             	pushl  0xc(%ebp)
  802ecc:	e8 31 fa ff ff       	call   802902 <alloc_block>
  802ed1:	83 c4 10             	add    $0x10,%esp
  802ed4:	e9 cb 01 00 00       	jmp    8030a4 <realloc_block+0x1ea>
	if (newSize == 0) {
  802ed9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802edd:	75 18                	jne    802ef7 <realloc_block+0x3d>
		free_block(va);
  802edf:	83 ec 0c             	sub    $0xc,%esp
  802ee2:	ff 75 08             	pushl  0x8(%ebp)
  802ee5:	e8 7e fd ff ff       	call   802c68 <free_block>
  802eea:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802eed:	b8 00 00 00 00       	mov    $0x0,%eax
  802ef2:	e9 ad 01 00 00       	jmp    8030a4 <realloc_block+0x1ea>
	}
	if (newSize > DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE) return NULL;
  802ef7:	81 7d 0c f6 07 00 00 	cmpl   $0x7f6,0xc(%ebp)
  802efe:	76 0a                	jbe    802f0a <realloc_block+0x50>
  802f00:	b8 00 00 00 00       	mov    $0x0,%eax
  802f05:	e9 9a 01 00 00       	jmp    8030a4 <realloc_block+0x1ea>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  802f0a:	8b 45 08             	mov    0x8(%ebp),%eax
  802f0d:	83 e8 0a             	sub    $0xa,%eax
  802f10:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 totalSize = newSize + META_DATA_SIZE;
  802f13:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f16:	83 c0 0a             	add    $0xa,%eax
  802f19:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 newLevel = BUDDY_LOWER_LEVEL;
  802f1c:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
  802f20:	eb 07                	jmp    802f29 <realloc_block+0x6f>
  802f22:	8a 45 f7             	mov    -0x9(%ebp),%al
  802f25:	40                   	inc    %eax
  802f26:	88 45 f7             	mov    %al,-0x9(%ebp)
  802f29:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  802f2d:	ba 01 00 00 00       	mov    $0x1,%edx
  802f32:	88 c1                	mov    %al,%cl
  802f34:	d3 e2                	shl    %cl,%edx
  802f36:	89 d0                	mov    %edx,%eax
  802f38:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802f3b:	72 e5                	jb     802f22 <realloc_block+0x68>
	if (newLevel <= block->level) {
  802f3d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f40:	8a 00                	mov    (%eax),%al
  802f42:	3a 45 f7             	cmp    -0x9(%ebp),%al
  802f45:	0f 82 02 01 00 00    	jb     80304d <realloc_block+0x193>
		while (block->level > newLevel) {
  802f4b:	e9 ea 00 00 00       	jmp    80303a <realloc_block+0x180>
			block->level--;
  802f50:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f53:	8a 00                	mov    (%eax),%al
  802f55:	8d 50 ff             	lea    -0x1(%eax),%edx
  802f58:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f5b:	88 10                	mov    %dl,(%eax)
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
  802f5d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f60:	8a 00                	mov    (%eax),%al
  802f62:	0f b6 c0             	movzbl %al,%eax
  802f65:	ba 01 00 00 00       	mov    $0x1,%edx
  802f6a:	88 c1                	mov    %al,%cl
  802f6c:	d3 e2                	shl    %cl,%edx
  802f6e:	89 d0                	mov    %edx,%eax
  802f70:	89 c2                	mov    %eax,%edx
  802f72:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f75:	01 d0                	add    %edx,%eax
  802f77:	89 45 e8             	mov    %eax,-0x18(%ebp)
			right->level = block->level;
  802f7a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f7d:	8a 10                	mov    (%eax),%dl
  802f7f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f82:	88 10                	mov    %dl,(%eax)
			right->is_free = 1;
  802f84:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f87:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
  802f8b:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802f8f:	75 17                	jne    802fa8 <realloc_block+0xee>
  802f91:	83 ec 04             	sub    $0x4,%esp
  802f94:	68 d4 3b 80 00       	push   $0x803bd4
  802f99:	68 ab 00 00 00       	push   $0xab
  802f9e:	68 f7 3b 80 00       	push   $0x803bf7
  802fa3:	e8 1c d5 ff ff       	call   8004c4 <_panic>
  802fa8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802fab:	8a 00                	mov    (%eax),%al
  802fad:	0f b6 c0             	movzbl %al,%eax
  802fb0:	c1 e0 04             	shl    $0x4,%eax
  802fb3:	05 60 40 90 00       	add    $0x904060,%eax
  802fb8:	8b 10                	mov    (%eax),%edx
  802fba:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802fbd:	89 50 02             	mov    %edx,0x2(%eax)
  802fc0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802fc3:	8b 40 02             	mov    0x2(%eax),%eax
  802fc6:	85 c0                	test   %eax,%eax
  802fc8:	74 1a                	je     802fe4 <realloc_block+0x12a>
  802fca:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802fcd:	8a 00                	mov    (%eax),%al
  802fcf:	0f b6 c0             	movzbl %al,%eax
  802fd2:	c1 e0 04             	shl    $0x4,%eax
  802fd5:	05 60 40 90 00       	add    $0x904060,%eax
  802fda:	8b 00                	mov    (%eax),%eax
  802fdc:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802fdf:	89 50 06             	mov    %edx,0x6(%eax)
  802fe2:	eb 16                	jmp    802ffa <realloc_block+0x140>
  802fe4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802fe7:	8a 00                	mov    (%eax),%al
  802fe9:	0f b6 c0             	movzbl %al,%eax
  802fec:	c1 e0 04             	shl    $0x4,%eax
  802fef:	8d 90 64 40 90 00    	lea    0x904064(%eax),%edx
  802ff5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ff8:	89 02                	mov    %eax,(%edx)
  802ffa:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ffd:	8a 00                	mov    (%eax),%al
  802fff:	0f b6 c0             	movzbl %al,%eax
  803002:	c1 e0 04             	shl    $0x4,%eax
  803005:	8d 90 60 40 90 00    	lea    0x904060(%eax),%edx
  80300b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80300e:	89 02                	mov    %eax,(%edx)
  803010:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803013:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80301a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80301d:	8a 00                	mov    (%eax),%al
  80301f:	0f b6 c0             	movzbl %al,%eax
  803022:	89 c2                	mov    %eax,%edx
  803024:	c1 e2 04             	shl    $0x4,%edx
  803027:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  80302d:	8b 12                	mov    (%edx),%edx
  80302f:	42                   	inc    %edx
  803030:	c1 e0 04             	shl    $0x4,%eax
  803033:	05 6c 40 90 00       	add    $0x90406c,%eax
  803038:	89 10                	mov    %edx,(%eax)
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
	uint32 totalSize = newSize + META_DATA_SIZE;
	uint8 newLevel = BUDDY_LOWER_LEVEL;
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
	if (newLevel <= block->level) {
		while (block->level > newLevel) {
  80303a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80303d:	8a 00                	mov    (%eax),%al
  80303f:	3a 45 f7             	cmp    -0x9(%ebp),%al
  803042:	0f 87 08 ff ff ff    	ja     802f50 <realloc_block+0x96>
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
			right->level = block->level;
			right->is_free = 1;
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
		}
		return va;
  803048:	8b 45 08             	mov    0x8(%ebp),%eax
  80304b:	eb 57                	jmp    8030a4 <realloc_block+0x1ea>
	}
	void *newVA = alloc_block(newSize);
  80304d:	83 ec 0c             	sub    $0xc,%esp
  803050:	ff 75 0c             	pushl  0xc(%ebp)
  803053:	e8 aa f8 ff ff       	call   802902 <alloc_block>
  803058:	83 c4 10             	add    $0x10,%esp
  80305b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (newVA == NULL) return NULL;
  80305e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803062:	75 07                	jne    80306b <realloc_block+0x1b1>
  803064:	b8 00 00 00 00       	mov    $0x0,%eax
  803069:	eb 39                	jmp    8030a4 <realloc_block+0x1ea>
	memcpy(newVA, va, BLOCK_SIZE(block->level) - META_DATA_SIZE);
  80306b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80306e:	8a 00                	mov    (%eax),%al
  803070:	0f b6 c0             	movzbl %al,%eax
  803073:	ba 01 00 00 00       	mov    $0x1,%edx
  803078:	88 c1                	mov    %al,%cl
  80307a:	d3 e2                	shl    %cl,%edx
  80307c:	89 d0                	mov    %edx,%eax
  80307e:	83 e8 0a             	sub    $0xa,%eax
  803081:	83 ec 04             	sub    $0x4,%esp
  803084:	50                   	push   %eax
  803085:	ff 75 08             	pushl  0x8(%ebp)
  803088:	ff 75 e4             	pushl  -0x1c(%ebp)
  80308b:	e8 6c e0 ff ff       	call   8010fc <memcpy>
  803090:	83 c4 10             	add    $0x10,%esp
	free_block(va);
  803093:	83 ec 0c             	sub    $0xc,%esp
  803096:	ff 75 08             	pushl  0x8(%ebp)
  803099:	e8 ca fb ff ff       	call   802c68 <free_block>
  80309e:	83 c4 10             	add    $0x10,%esp
	return newVA;
  8030a1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
}
  8030a4:	c9                   	leave  
  8030a5:	c3                   	ret    
  8030a6:	66 90                	xchg   %ax,%ax

008030a8 <__udivdi3>:
  8030a8:	55                   	push   %ebp
  8030a9:	57                   	push   %edi
  8030aa:	56                   	push   %esi
  8030ab:	53                   	push   %ebx
  8030ac:	83 ec 1c             	sub    $0x1c,%esp
  8030af:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8030b3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8030b7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8030bb:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8030bf:	89 ca                	mov    %ecx,%edx
  8030c1:	89 f8                	mov    %edi,%eax
  8030c3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8030c7:	85 f6                	test   %esi,%esi
  8030c9:	75 2d                	jne    8030f8 <__udivdi3+0x50>
  8030cb:	39 cf                	cmp    %ecx,%edi
  8030cd:	77 65                	ja     803134 <__udivdi3+0x8c>
  8030cf:	89 fd                	mov    %edi,%ebp
  8030d1:	85 ff                	test   %edi,%edi
  8030d3:	75 0b                	jne    8030e0 <__udivdi3+0x38>
  8030d5:	b8 01 00 00 00       	mov    $0x1,%eax
  8030da:	31 d2                	xor    %edx,%edx
  8030dc:	f7 f7                	div    %edi
  8030de:	89 c5                	mov    %eax,%ebp
  8030e0:	31 d2                	xor    %edx,%edx
  8030e2:	89 c8                	mov    %ecx,%eax
  8030e4:	f7 f5                	div    %ebp
  8030e6:	89 c1                	mov    %eax,%ecx
  8030e8:	89 d8                	mov    %ebx,%eax
  8030ea:	f7 f5                	div    %ebp
  8030ec:	89 cf                	mov    %ecx,%edi
  8030ee:	89 fa                	mov    %edi,%edx
  8030f0:	83 c4 1c             	add    $0x1c,%esp
  8030f3:	5b                   	pop    %ebx
  8030f4:	5e                   	pop    %esi
  8030f5:	5f                   	pop    %edi
  8030f6:	5d                   	pop    %ebp
  8030f7:	c3                   	ret    
  8030f8:	39 ce                	cmp    %ecx,%esi
  8030fa:	77 28                	ja     803124 <__udivdi3+0x7c>
  8030fc:	0f bd fe             	bsr    %esi,%edi
  8030ff:	83 f7 1f             	xor    $0x1f,%edi
  803102:	75 40                	jne    803144 <__udivdi3+0x9c>
  803104:	39 ce                	cmp    %ecx,%esi
  803106:	72 0a                	jb     803112 <__udivdi3+0x6a>
  803108:	3b 44 24 08          	cmp    0x8(%esp),%eax
  80310c:	0f 87 9e 00 00 00    	ja     8031b0 <__udivdi3+0x108>
  803112:	b8 01 00 00 00       	mov    $0x1,%eax
  803117:	89 fa                	mov    %edi,%edx
  803119:	83 c4 1c             	add    $0x1c,%esp
  80311c:	5b                   	pop    %ebx
  80311d:	5e                   	pop    %esi
  80311e:	5f                   	pop    %edi
  80311f:	5d                   	pop    %ebp
  803120:	c3                   	ret    
  803121:	8d 76 00             	lea    0x0(%esi),%esi
  803124:	31 ff                	xor    %edi,%edi
  803126:	31 c0                	xor    %eax,%eax
  803128:	89 fa                	mov    %edi,%edx
  80312a:	83 c4 1c             	add    $0x1c,%esp
  80312d:	5b                   	pop    %ebx
  80312e:	5e                   	pop    %esi
  80312f:	5f                   	pop    %edi
  803130:	5d                   	pop    %ebp
  803131:	c3                   	ret    
  803132:	66 90                	xchg   %ax,%ax
  803134:	89 d8                	mov    %ebx,%eax
  803136:	f7 f7                	div    %edi
  803138:	31 ff                	xor    %edi,%edi
  80313a:	89 fa                	mov    %edi,%edx
  80313c:	83 c4 1c             	add    $0x1c,%esp
  80313f:	5b                   	pop    %ebx
  803140:	5e                   	pop    %esi
  803141:	5f                   	pop    %edi
  803142:	5d                   	pop    %ebp
  803143:	c3                   	ret    
  803144:	bd 20 00 00 00       	mov    $0x20,%ebp
  803149:	89 eb                	mov    %ebp,%ebx
  80314b:	29 fb                	sub    %edi,%ebx
  80314d:	89 f9                	mov    %edi,%ecx
  80314f:	d3 e6                	shl    %cl,%esi
  803151:	89 c5                	mov    %eax,%ebp
  803153:	88 d9                	mov    %bl,%cl
  803155:	d3 ed                	shr    %cl,%ebp
  803157:	89 e9                	mov    %ebp,%ecx
  803159:	09 f1                	or     %esi,%ecx
  80315b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80315f:	89 f9                	mov    %edi,%ecx
  803161:	d3 e0                	shl    %cl,%eax
  803163:	89 c5                	mov    %eax,%ebp
  803165:	89 d6                	mov    %edx,%esi
  803167:	88 d9                	mov    %bl,%cl
  803169:	d3 ee                	shr    %cl,%esi
  80316b:	89 f9                	mov    %edi,%ecx
  80316d:	d3 e2                	shl    %cl,%edx
  80316f:	8b 44 24 08          	mov    0x8(%esp),%eax
  803173:	88 d9                	mov    %bl,%cl
  803175:	d3 e8                	shr    %cl,%eax
  803177:	09 c2                	or     %eax,%edx
  803179:	89 d0                	mov    %edx,%eax
  80317b:	89 f2                	mov    %esi,%edx
  80317d:	f7 74 24 0c          	divl   0xc(%esp)
  803181:	89 d6                	mov    %edx,%esi
  803183:	89 c3                	mov    %eax,%ebx
  803185:	f7 e5                	mul    %ebp
  803187:	39 d6                	cmp    %edx,%esi
  803189:	72 19                	jb     8031a4 <__udivdi3+0xfc>
  80318b:	74 0b                	je     803198 <__udivdi3+0xf0>
  80318d:	89 d8                	mov    %ebx,%eax
  80318f:	31 ff                	xor    %edi,%edi
  803191:	e9 58 ff ff ff       	jmp    8030ee <__udivdi3+0x46>
  803196:	66 90                	xchg   %ax,%ax
  803198:	8b 54 24 08          	mov    0x8(%esp),%edx
  80319c:	89 f9                	mov    %edi,%ecx
  80319e:	d3 e2                	shl    %cl,%edx
  8031a0:	39 c2                	cmp    %eax,%edx
  8031a2:	73 e9                	jae    80318d <__udivdi3+0xe5>
  8031a4:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8031a7:	31 ff                	xor    %edi,%edi
  8031a9:	e9 40 ff ff ff       	jmp    8030ee <__udivdi3+0x46>
  8031ae:	66 90                	xchg   %ax,%ax
  8031b0:	31 c0                	xor    %eax,%eax
  8031b2:	e9 37 ff ff ff       	jmp    8030ee <__udivdi3+0x46>
  8031b7:	90                   	nop

008031b8 <__umoddi3>:
  8031b8:	55                   	push   %ebp
  8031b9:	57                   	push   %edi
  8031ba:	56                   	push   %esi
  8031bb:	53                   	push   %ebx
  8031bc:	83 ec 1c             	sub    $0x1c,%esp
  8031bf:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8031c3:	8b 74 24 34          	mov    0x34(%esp),%esi
  8031c7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8031cb:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8031cf:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8031d3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8031d7:	89 f3                	mov    %esi,%ebx
  8031d9:	89 fa                	mov    %edi,%edx
  8031db:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8031df:	89 34 24             	mov    %esi,(%esp)
  8031e2:	85 c0                	test   %eax,%eax
  8031e4:	75 1a                	jne    803200 <__umoddi3+0x48>
  8031e6:	39 f7                	cmp    %esi,%edi
  8031e8:	0f 86 a2 00 00 00    	jbe    803290 <__umoddi3+0xd8>
  8031ee:	89 c8                	mov    %ecx,%eax
  8031f0:	89 f2                	mov    %esi,%edx
  8031f2:	f7 f7                	div    %edi
  8031f4:	89 d0                	mov    %edx,%eax
  8031f6:	31 d2                	xor    %edx,%edx
  8031f8:	83 c4 1c             	add    $0x1c,%esp
  8031fb:	5b                   	pop    %ebx
  8031fc:	5e                   	pop    %esi
  8031fd:	5f                   	pop    %edi
  8031fe:	5d                   	pop    %ebp
  8031ff:	c3                   	ret    
  803200:	39 f0                	cmp    %esi,%eax
  803202:	0f 87 ac 00 00 00    	ja     8032b4 <__umoddi3+0xfc>
  803208:	0f bd e8             	bsr    %eax,%ebp
  80320b:	83 f5 1f             	xor    $0x1f,%ebp
  80320e:	0f 84 ac 00 00 00    	je     8032c0 <__umoddi3+0x108>
  803214:	bf 20 00 00 00       	mov    $0x20,%edi
  803219:	29 ef                	sub    %ebp,%edi
  80321b:	89 fe                	mov    %edi,%esi
  80321d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803221:	89 e9                	mov    %ebp,%ecx
  803223:	d3 e0                	shl    %cl,%eax
  803225:	89 d7                	mov    %edx,%edi
  803227:	89 f1                	mov    %esi,%ecx
  803229:	d3 ef                	shr    %cl,%edi
  80322b:	09 c7                	or     %eax,%edi
  80322d:	89 e9                	mov    %ebp,%ecx
  80322f:	d3 e2                	shl    %cl,%edx
  803231:	89 14 24             	mov    %edx,(%esp)
  803234:	89 d8                	mov    %ebx,%eax
  803236:	d3 e0                	shl    %cl,%eax
  803238:	89 c2                	mov    %eax,%edx
  80323a:	8b 44 24 08          	mov    0x8(%esp),%eax
  80323e:	d3 e0                	shl    %cl,%eax
  803240:	89 44 24 04          	mov    %eax,0x4(%esp)
  803244:	8b 44 24 08          	mov    0x8(%esp),%eax
  803248:	89 f1                	mov    %esi,%ecx
  80324a:	d3 e8                	shr    %cl,%eax
  80324c:	09 d0                	or     %edx,%eax
  80324e:	d3 eb                	shr    %cl,%ebx
  803250:	89 da                	mov    %ebx,%edx
  803252:	f7 f7                	div    %edi
  803254:	89 d3                	mov    %edx,%ebx
  803256:	f7 24 24             	mull   (%esp)
  803259:	89 c6                	mov    %eax,%esi
  80325b:	89 d1                	mov    %edx,%ecx
  80325d:	39 d3                	cmp    %edx,%ebx
  80325f:	0f 82 87 00 00 00    	jb     8032ec <__umoddi3+0x134>
  803265:	0f 84 91 00 00 00    	je     8032fc <__umoddi3+0x144>
  80326b:	8b 54 24 04          	mov    0x4(%esp),%edx
  80326f:	29 f2                	sub    %esi,%edx
  803271:	19 cb                	sbb    %ecx,%ebx
  803273:	89 d8                	mov    %ebx,%eax
  803275:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803279:	d3 e0                	shl    %cl,%eax
  80327b:	89 e9                	mov    %ebp,%ecx
  80327d:	d3 ea                	shr    %cl,%edx
  80327f:	09 d0                	or     %edx,%eax
  803281:	89 e9                	mov    %ebp,%ecx
  803283:	d3 eb                	shr    %cl,%ebx
  803285:	89 da                	mov    %ebx,%edx
  803287:	83 c4 1c             	add    $0x1c,%esp
  80328a:	5b                   	pop    %ebx
  80328b:	5e                   	pop    %esi
  80328c:	5f                   	pop    %edi
  80328d:	5d                   	pop    %ebp
  80328e:	c3                   	ret    
  80328f:	90                   	nop
  803290:	89 fd                	mov    %edi,%ebp
  803292:	85 ff                	test   %edi,%edi
  803294:	75 0b                	jne    8032a1 <__umoddi3+0xe9>
  803296:	b8 01 00 00 00       	mov    $0x1,%eax
  80329b:	31 d2                	xor    %edx,%edx
  80329d:	f7 f7                	div    %edi
  80329f:	89 c5                	mov    %eax,%ebp
  8032a1:	89 f0                	mov    %esi,%eax
  8032a3:	31 d2                	xor    %edx,%edx
  8032a5:	f7 f5                	div    %ebp
  8032a7:	89 c8                	mov    %ecx,%eax
  8032a9:	f7 f5                	div    %ebp
  8032ab:	89 d0                	mov    %edx,%eax
  8032ad:	e9 44 ff ff ff       	jmp    8031f6 <__umoddi3+0x3e>
  8032b2:	66 90                	xchg   %ax,%ax
  8032b4:	89 c8                	mov    %ecx,%eax
  8032b6:	89 f2                	mov    %esi,%edx
  8032b8:	83 c4 1c             	add    $0x1c,%esp
  8032bb:	5b                   	pop    %ebx
  8032bc:	5e                   	pop    %esi
  8032bd:	5f                   	pop    %edi
  8032be:	5d                   	pop    %ebp
  8032bf:	c3                   	ret    
  8032c0:	3b 04 24             	cmp    (%esp),%eax
  8032c3:	72 06                	jb     8032cb <__umoddi3+0x113>
  8032c5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8032c9:	77 0f                	ja     8032da <__umoddi3+0x122>
  8032cb:	89 f2                	mov    %esi,%edx
  8032cd:	29 f9                	sub    %edi,%ecx
  8032cf:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8032d3:	89 14 24             	mov    %edx,(%esp)
  8032d6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8032da:	8b 44 24 04          	mov    0x4(%esp),%eax
  8032de:	8b 14 24             	mov    (%esp),%edx
  8032e1:	83 c4 1c             	add    $0x1c,%esp
  8032e4:	5b                   	pop    %ebx
  8032e5:	5e                   	pop    %esi
  8032e6:	5f                   	pop    %edi
  8032e7:	5d                   	pop    %ebp
  8032e8:	c3                   	ret    
  8032e9:	8d 76 00             	lea    0x0(%esi),%esi
  8032ec:	2b 04 24             	sub    (%esp),%eax
  8032ef:	19 fa                	sbb    %edi,%edx
  8032f1:	89 d1                	mov    %edx,%ecx
  8032f3:	89 c6                	mov    %eax,%esi
  8032f5:	e9 71 ff ff ff       	jmp    80326b <__umoddi3+0xb3>
  8032fa:	66 90                	xchg   %ax,%ax
  8032fc:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803300:	72 ea                	jb     8032ec <__umoddi3+0x134>
  803302:	89 d9                	mov    %ebx,%ecx
  803304:	e9 62 ff ff ff       	jmp    80326b <__umoddi3+0xb3>
