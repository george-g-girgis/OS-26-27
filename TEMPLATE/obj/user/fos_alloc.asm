
obj/user/fos_alloc:     file format elf32-i386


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
  800031:	e8 02 01 00 00       	call   800138 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#include <inc/lib.h>


void _main(void)
{	
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	83 ec 18             	sub    $0x18,%esp
	//uint32 size = 2*1024*1024 +120*4096+1;
	//uint32 size = 1*1024*1024 + 256*1024;
	//uint32 size = 1*1024*1024;
	uint32 size = 100;
  80003e:	c7 45 f0 64 00 00 00 	movl   $0x64,-0x10(%ebp)

	unsigned char *x = malloc(sizeof(unsigned char)*size) ;
  800045:	83 ec 0c             	sub    $0xc,%esp
  800048:	ff 75 f0             	pushl  -0x10(%ebp)
  80004b:	e8 e2 13 00 00       	call   801432 <malloc>
  800050:	83 c4 10             	add    $0x10,%esp
  800053:	89 45 ec             	mov    %eax,-0x14(%ebp)
	atomic_cprintf("x allocated at %x\n",x);
  800056:	83 ec 08             	sub    $0x8,%esp
  800059:	ff 75 ec             	pushl  -0x14(%ebp)
  80005c:	68 00 32 80 00       	push   $0x803200
  800061:	e8 a0 04 00 00       	call   800506 <atomic_cprintf>
  800066:	83 c4 10             	add    $0x10,%esp

	//unsigned char *z = malloc(sizeof(unsigned char)*size) ;
	//cprintf("z allocated at %x\n",z);
	
	int i ;
	for (i = 0 ; i < size ; i++)
  800069:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800070:	eb 20                	jmp    800092 <_main+0x5a>
	{
		x[i] = i%256 ;
  800072:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800075:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800078:	01 c2                	add    %eax,%edx
  80007a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80007d:	25 ff 00 00 80       	and    $0x800000ff,%eax
  800082:	85 c0                	test   %eax,%eax
  800084:	79 07                	jns    80008d <_main+0x55>
  800086:	48                   	dec    %eax
  800087:	0d 00 ff ff ff       	or     $0xffffff00,%eax
  80008c:	40                   	inc    %eax
  80008d:	88 02                	mov    %al,(%edx)

	//unsigned char *z = malloc(sizeof(unsigned char)*size) ;
	//cprintf("z allocated at %x\n",z);
	
	int i ;
	for (i = 0 ; i < size ; i++)
  80008f:	ff 45 f4             	incl   -0xc(%ebp)
  800092:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800095:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800098:	72 d8                	jb     800072 <_main+0x3a>
		////z[i] = (int)(x[i]  * y[i]);
		////z[i] = i%256;
	}

	
	for (i = size-7 ; i < size ; i++)
  80009a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80009d:	83 e8 07             	sub    $0x7,%eax
  8000a0:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8000a3:	eb 24                	jmp    8000c9 <_main+0x91>
		atomic_cprintf("x[%d] = %d\n",i, x[i]);
  8000a5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8000a8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8000ab:	01 d0                	add    %edx,%eax
  8000ad:	8a 00                	mov    (%eax),%al
  8000af:	0f b6 c0             	movzbl %al,%eax
  8000b2:	83 ec 04             	sub    $0x4,%esp
  8000b5:	50                   	push   %eax
  8000b6:	ff 75 f4             	pushl  -0xc(%ebp)
  8000b9:	68 13 32 80 00       	push   $0x803213
  8000be:	e8 43 04 00 00       	call   800506 <atomic_cprintf>
  8000c3:	83 c4 10             	add    $0x10,%esp
		////z[i] = (int)(x[i]  * y[i]);
		////z[i] = i%256;
	}

	
	for (i = size-7 ; i < size ; i++)
  8000c6:	ff 45 f4             	incl   -0xc(%ebp)
  8000c9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8000cc:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8000cf:	72 d4                	jb     8000a5 <_main+0x6d>
		atomic_cprintf("x[%d] = %d\n",i, x[i]);
	
	free(x);
  8000d1:	83 ec 0c             	sub    $0xc,%esp
  8000d4:	ff 75 ec             	pushl  -0x14(%ebp)
  8000d7:	e8 12 15 00 00       	call   8015ee <free>
  8000dc:	83 c4 10             	add    $0x10,%esp

	x = malloc(sizeof(unsigned char)*size) ;
  8000df:	83 ec 0c             	sub    $0xc,%esp
  8000e2:	ff 75 f0             	pushl  -0x10(%ebp)
  8000e5:	e8 48 13 00 00       	call   801432 <malloc>
  8000ea:	83 c4 10             	add    $0x10,%esp
  8000ed:	89 45 ec             	mov    %eax,-0x14(%ebp)
	
	for (i = size-7 ; i < size ; i++)
  8000f0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8000f3:	83 e8 07             	sub    $0x7,%eax
  8000f6:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8000f9:	eb 24                	jmp    80011f <_main+0xe7>
	{
		atomic_cprintf("x[%d] = %d\n",i,x[i]);
  8000fb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8000fe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800101:	01 d0                	add    %edx,%eax
  800103:	8a 00                	mov    (%eax),%al
  800105:	0f b6 c0             	movzbl %al,%eax
  800108:	83 ec 04             	sub    $0x4,%esp
  80010b:	50                   	push   %eax
  80010c:	ff 75 f4             	pushl  -0xc(%ebp)
  80010f:	68 13 32 80 00       	push   $0x803213
  800114:	e8 ed 03 00 00       	call   800506 <atomic_cprintf>
  800119:	83 c4 10             	add    $0x10,%esp
	
	free(x);

	x = malloc(sizeof(unsigned char)*size) ;
	
	for (i = size-7 ; i < size ; i++)
  80011c:	ff 45 f4             	incl   -0xc(%ebp)
  80011f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800122:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800125:	72 d4                	jb     8000fb <_main+0xc3>
	{
		atomic_cprintf("x[%d] = %d\n",i,x[i]);
	}

	free(x);
  800127:	83 ec 0c             	sub    $0xc,%esp
  80012a:	ff 75 ec             	pushl  -0x14(%ebp)
  80012d:	e8 bc 14 00 00       	call   8015ee <free>
  800132:	83 c4 10             	add    $0x10,%esp
	
	return;	
  800135:	90                   	nop
}
  800136:	c9                   	leave  
  800137:	c3                   	ret    

00800138 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800138:	55                   	push   %ebp
  800139:	89 e5                	mov    %esp,%ebp
  80013b:	57                   	push   %edi
  80013c:	56                   	push   %esi
  80013d:	53                   	push   %ebx
  80013e:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800144:	e8 74 21 00 00       	call   8022bd <sys_getenvindex>
  800149:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80014c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80014f:	89 d0                	mov    %edx,%eax
  800151:	c1 e0 03             	shl    $0x3,%eax
  800154:	01 d0                	add    %edx,%eax
  800156:	c1 e0 05             	shl    $0x5,%eax
  800159:	01 d0                	add    %edx,%eax
  80015b:	c1 e0 04             	shl    $0x4,%eax
  80015e:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800163:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800168:	a1 20 40 80 00       	mov    0x804020,%eax
  80016d:	8a 40 10             	mov    0x10(%eax),%al
  800170:	84 c0                	test   %al,%al
  800172:	74 0d                	je     800181 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800174:	a1 20 40 80 00       	mov    0x804020,%eax
  800179:	83 c0 10             	add    $0x10,%eax
  80017c:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800181:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800185:	7e 0a                	jle    800191 <libmain+0x59>
		binaryname = argv[0];
  800187:	8b 45 0c             	mov    0xc(%ebp),%eax
  80018a:	8b 00                	mov    (%eax),%eax
  80018c:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  800191:	83 ec 08             	sub    $0x8,%esp
  800194:	ff 75 0c             	pushl  0xc(%ebp)
  800197:	ff 75 08             	pushl  0x8(%ebp)
  80019a:	e8 99 fe ff ff       	call   800038 <_main>
  80019f:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8001a2:	a1 00 40 80 00       	mov    0x804000,%eax
  8001a7:	85 c0                	test   %eax,%eax
  8001a9:	0f 84 d3 01 00 00    	je     800382 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8001af:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001b5:	bb 9b 33 80 00       	mov    $0x80339b,%ebx
  8001ba:	ba 0e 00 00 00       	mov    $0xe,%edx
  8001bf:	89 c7                	mov    %eax,%edi
  8001c1:	89 de                	mov    %ebx,%esi
  8001c3:	89 d1                	mov    %edx,%ecx
  8001c5:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001c7:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8001cd:	b9 56 00 00 00       	mov    $0x56,%ecx
  8001d2:	b0 00                	mov    $0x0,%al
  8001d4:	89 d7                	mov    %edx,%edi
  8001d6:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8001d8:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8001df:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8001e2:	83 ec 08             	sub    $0x8,%esp
  8001e5:	50                   	push   %eax
  8001e6:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001ec:	50                   	push   %eax
  8001ed:	e8 cb 22 00 00       	call   8024bd <sys_utilities>
  8001f2:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001f5:	e8 4b 1e 00 00       	call   802045 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8001fa:	83 ec 0c             	sub    $0xc,%esp
  8001fd:	68 38 32 80 00       	push   $0x803238
  800202:	e8 8d 02 00 00       	call   800494 <cprintf>
  800207:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80020a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80020d:	85 c0                	test   %eax,%eax
  80020f:	74 58                	je     800269 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800211:	e8 c5 22 00 00       	call   8024db <sys_get_optimal_num_faults>
  800216:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800219:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80021f:	bb ff 33 80 00       	mov    $0x8033ff,%ebx
  800224:	ba 11 00 00 00       	mov    $0x11,%edx
  800229:	89 c7                	mov    %eax,%edi
  80022b:	89 de                	mov    %ebx,%esi
  80022d:	89 d1                	mov    %edx,%ecx
  80022f:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800231:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800234:	b9 53 00 00 00       	mov    $0x53,%ecx
  800239:	b0 00                	mov    $0x0,%al
  80023b:	89 d7                	mov    %edx,%edi
  80023d:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80023f:	83 ec 08             	sub    $0x8,%esp
  800242:	ff 75 dc             	pushl  -0x24(%ebp)
  800245:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80024b:	50                   	push   %eax
  80024c:	e8 6c 22 00 00       	call   8024bd <sys_utilities>
  800251:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800254:	83 ec 08             	sub    $0x8,%esp
  800257:	ff 75 dc             	pushl  -0x24(%ebp)
  80025a:	68 60 32 80 00       	push   $0x803260
  80025f:	e8 30 02 00 00       	call   800494 <cprintf>
  800264:	83 c4 10             	add    $0x10,%esp
  800267:	eb 59                	jmp    8002c2 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800269:	a1 20 40 80 00       	mov    0x804020,%eax
  80026e:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800274:	a1 20 40 80 00       	mov    0x804020,%eax
  800279:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80027f:	83 ec 04             	sub    $0x4,%esp
  800282:	52                   	push   %edx
  800283:	50                   	push   %eax
  800284:	68 84 32 80 00       	push   $0x803284
  800289:	e8 06 02 00 00       	call   800494 <cprintf>
  80028e:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800291:	a1 20 40 80 00       	mov    0x804020,%eax
  800296:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  80029c:	a1 20 40 80 00       	mov    0x804020,%eax
  8002a1:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8002a7:	a1 20 40 80 00       	mov    0x804020,%eax
  8002ac:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8002b2:	51                   	push   %ecx
  8002b3:	52                   	push   %edx
  8002b4:	50                   	push   %eax
  8002b5:	68 b0 32 80 00       	push   $0x8032b0
  8002ba:	e8 d5 01 00 00       	call   800494 <cprintf>
  8002bf:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8002c2:	a1 20 40 80 00       	mov    0x804020,%eax
  8002c7:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8002cd:	83 ec 08             	sub    $0x8,%esp
  8002d0:	50                   	push   %eax
  8002d1:	68 0d 33 80 00       	push   $0x80330d
  8002d6:	e8 b9 01 00 00       	call   800494 <cprintf>
  8002db:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8002de:	83 ec 0c             	sub    $0xc,%esp
  8002e1:	68 26 33 80 00       	push   $0x803326
  8002e6:	e8 a9 01 00 00       	call   800494 <cprintf>
  8002eb:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002ee:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8002f5:	eb 28                	jmp    80031f <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8002f7:	a1 20 40 80 00       	mov    0x804020,%eax
  8002fc:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8002ff:	81 c2 74 04 00 00    	add    $0x474,%edx
  800305:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800308:	83 ec 04             	sub    $0x4,%esp
  80030b:	50                   	push   %eax
  80030c:	ff 75 e4             	pushl  -0x1c(%ebp)
  80030f:	68 42 33 80 00       	push   $0x803342
  800314:	e8 7b 01 00 00       	call   800494 <cprintf>
  800319:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80031c:	ff 45 e4             	incl   -0x1c(%ebp)
  80031f:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800323:	7e d2                	jle    8002f7 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800325:	83 ec 0c             	sub    $0xc,%esp
  800328:	68 51 33 80 00       	push   $0x803351
  80032d:	e8 62 01 00 00       	call   800494 <cprintf>
  800332:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800335:	a1 20 40 80 00       	mov    0x804020,%eax
  80033a:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800340:	83 ec 08             	sub    $0x8,%esp
  800343:	50                   	push   %eax
  800344:	68 58 33 80 00       	push   $0x803358
  800349:	e8 46 01 00 00       	call   800494 <cprintf>
  80034e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800351:	a1 20 40 80 00       	mov    0x804020,%eax
  800356:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  80035c:	83 ec 08             	sub    $0x8,%esp
  80035f:	50                   	push   %eax
  800360:	68 78 33 80 00       	push   $0x803378
  800365:	e8 2a 01 00 00       	call   800494 <cprintf>
  80036a:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80036d:	83 ec 0c             	sub    $0xc,%esp
  800370:	68 38 32 80 00       	push   $0x803238
  800375:	e8 1a 01 00 00       	call   800494 <cprintf>
  80037a:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80037d:	e8 dd 1c 00 00       	call   80205f <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800382:	e8 1f 00 00 00       	call   8003a6 <exit>
}
  800387:	90                   	nop
  800388:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80038b:	5b                   	pop    %ebx
  80038c:	5e                   	pop    %esi
  80038d:	5f                   	pop    %edi
  80038e:	5d                   	pop    %ebp
  80038f:	c3                   	ret    

00800390 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800390:	55                   	push   %ebp
  800391:	89 e5                	mov    %esp,%ebp
  800393:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800396:	83 ec 0c             	sub    $0xc,%esp
  800399:	6a 00                	push   $0x0
  80039b:	e8 e9 1e 00 00       	call   802289 <sys_destroy_env>
  8003a0:	83 c4 10             	add    $0x10,%esp
}
  8003a3:	90                   	nop
  8003a4:	c9                   	leave  
  8003a5:	c3                   	ret    

008003a6 <exit>:

void
exit(void)
{
  8003a6:	55                   	push   %ebp
  8003a7:	89 e5                	mov    %esp,%ebp
  8003a9:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8003ac:	e8 3e 1f 00 00       	call   8022ef <sys_exit_env>
}
  8003b1:	90                   	nop
  8003b2:	c9                   	leave  
  8003b3:	c3                   	ret    

008003b4 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8003b4:	55                   	push   %ebp
  8003b5:	89 e5                	mov    %esp,%ebp
  8003b7:	53                   	push   %ebx
  8003b8:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8003bb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003be:	8b 00                	mov    (%eax),%eax
  8003c0:	8d 48 01             	lea    0x1(%eax),%ecx
  8003c3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8003c6:	89 0a                	mov    %ecx,(%edx)
  8003c8:	8b 55 08             	mov    0x8(%ebp),%edx
  8003cb:	88 d1                	mov    %dl,%cl
  8003cd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8003d0:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8003d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003d7:	8b 00                	mov    (%eax),%eax
  8003d9:	3d ff 00 00 00       	cmp    $0xff,%eax
  8003de:	75 30                	jne    800410 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8003e0:	8b 15 28 41 90 00    	mov    0x904128,%edx
  8003e6:	a0 40 40 90 00       	mov    0x904040,%al
  8003eb:	0f b6 c0             	movzbl %al,%eax
  8003ee:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003f1:	8b 09                	mov    (%ecx),%ecx
  8003f3:	89 cb                	mov    %ecx,%ebx
  8003f5:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003f8:	83 c1 08             	add    $0x8,%ecx
  8003fb:	52                   	push   %edx
  8003fc:	50                   	push   %eax
  8003fd:	53                   	push   %ebx
  8003fe:	51                   	push   %ecx
  8003ff:	e8 fd 1b 00 00       	call   802001 <sys_cputs>
  800404:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800407:	8b 45 0c             	mov    0xc(%ebp),%eax
  80040a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800410:	8b 45 0c             	mov    0xc(%ebp),%eax
  800413:	8b 40 04             	mov    0x4(%eax),%eax
  800416:	8d 50 01             	lea    0x1(%eax),%edx
  800419:	8b 45 0c             	mov    0xc(%ebp),%eax
  80041c:	89 50 04             	mov    %edx,0x4(%eax)
}
  80041f:	90                   	nop
  800420:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800423:	c9                   	leave  
  800424:	c3                   	ret    

00800425 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800425:	55                   	push   %ebp
  800426:	89 e5                	mov    %esp,%ebp
  800428:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80042e:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800435:	00 00 00 
	b.cnt = 0;
  800438:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80043f:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800442:	ff 75 0c             	pushl  0xc(%ebp)
  800445:	ff 75 08             	pushl  0x8(%ebp)
  800448:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80044e:	50                   	push   %eax
  80044f:	68 b4 03 80 00       	push   $0x8003b4
  800454:	e8 5a 02 00 00       	call   8006b3 <vprintfmt>
  800459:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80045c:	8b 15 28 41 90 00    	mov    0x904128,%edx
  800462:	a0 40 40 90 00       	mov    0x904040,%al
  800467:	0f b6 c0             	movzbl %al,%eax
  80046a:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800470:	52                   	push   %edx
  800471:	50                   	push   %eax
  800472:	51                   	push   %ecx
  800473:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800479:	83 c0 08             	add    $0x8,%eax
  80047c:	50                   	push   %eax
  80047d:	e8 7f 1b 00 00       	call   802001 <sys_cputs>
  800482:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800485:	c6 05 40 40 90 00 00 	movb   $0x0,0x904040
	return b.cnt;
  80048c:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800492:	c9                   	leave  
  800493:	c3                   	ret    

00800494 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800494:	55                   	push   %ebp
  800495:	89 e5                	mov    %esp,%ebp
  800497:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80049a:	c6 05 40 40 90 00 01 	movb   $0x1,0x904040
	va_start(ap, fmt);
  8004a1:	8d 45 0c             	lea    0xc(%ebp),%eax
  8004a4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8004a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8004aa:	83 ec 08             	sub    $0x8,%esp
  8004ad:	ff 75 f4             	pushl  -0xc(%ebp)
  8004b0:	50                   	push   %eax
  8004b1:	e8 6f ff ff ff       	call   800425 <vcprintf>
  8004b6:	83 c4 10             	add    $0x10,%esp
  8004b9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8004bc:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004bf:	c9                   	leave  
  8004c0:	c3                   	ret    

008004c1 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8004c1:	55                   	push   %ebp
  8004c2:	89 e5                	mov    %esp,%ebp
  8004c4:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8004c7:	c6 05 40 40 90 00 01 	movb   $0x1,0x904040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8004ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8004d1:	c1 e0 08             	shl    $0x8,%eax
  8004d4:	a3 28 41 90 00       	mov    %eax,0x904128
	va_start(ap, fmt);
  8004d9:	8d 45 0c             	lea    0xc(%ebp),%eax
  8004dc:	83 c0 04             	add    $0x4,%eax
  8004df:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8004e2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004e5:	83 ec 08             	sub    $0x8,%esp
  8004e8:	ff 75 f4             	pushl  -0xc(%ebp)
  8004eb:	50                   	push   %eax
  8004ec:	e8 34 ff ff ff       	call   800425 <vcprintf>
  8004f1:	83 c4 10             	add    $0x10,%esp
  8004f4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8004f7:	c7 05 28 41 90 00 00 	movl   $0x700,0x904128
  8004fe:	07 00 00 

	return cnt;
  800501:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800504:	c9                   	leave  
  800505:	c3                   	ret    

00800506 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800506:	55                   	push   %ebp
  800507:	89 e5                	mov    %esp,%ebp
  800509:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80050c:	e8 34 1b 00 00       	call   802045 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800511:	8d 45 0c             	lea    0xc(%ebp),%eax
  800514:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800517:	8b 45 08             	mov    0x8(%ebp),%eax
  80051a:	83 ec 08             	sub    $0x8,%esp
  80051d:	ff 75 f4             	pushl  -0xc(%ebp)
  800520:	50                   	push   %eax
  800521:	e8 ff fe ff ff       	call   800425 <vcprintf>
  800526:	83 c4 10             	add    $0x10,%esp
  800529:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80052c:	e8 2e 1b 00 00       	call   80205f <sys_unlock_cons>
	return cnt;
  800531:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800534:	c9                   	leave  
  800535:	c3                   	ret    

00800536 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800536:	55                   	push   %ebp
  800537:	89 e5                	mov    %esp,%ebp
  800539:	53                   	push   %ebx
  80053a:	83 ec 14             	sub    $0x14,%esp
  80053d:	8b 45 10             	mov    0x10(%ebp),%eax
  800540:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800543:	8b 45 14             	mov    0x14(%ebp),%eax
  800546:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800549:	8b 45 18             	mov    0x18(%ebp),%eax
  80054c:	ba 00 00 00 00       	mov    $0x0,%edx
  800551:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800554:	77 55                	ja     8005ab <printnum+0x75>
  800556:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800559:	72 05                	jb     800560 <printnum+0x2a>
  80055b:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80055e:	77 4b                	ja     8005ab <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800560:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800563:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800566:	8b 45 18             	mov    0x18(%ebp),%eax
  800569:	ba 00 00 00 00       	mov    $0x0,%edx
  80056e:	52                   	push   %edx
  80056f:	50                   	push   %eax
  800570:	ff 75 f4             	pushl  -0xc(%ebp)
  800573:	ff 75 f0             	pushl  -0x10(%ebp)
  800576:	e8 1d 2a 00 00       	call   802f98 <__udivdi3>
  80057b:	83 c4 10             	add    $0x10,%esp
  80057e:	83 ec 04             	sub    $0x4,%esp
  800581:	ff 75 20             	pushl  0x20(%ebp)
  800584:	53                   	push   %ebx
  800585:	ff 75 18             	pushl  0x18(%ebp)
  800588:	52                   	push   %edx
  800589:	50                   	push   %eax
  80058a:	ff 75 0c             	pushl  0xc(%ebp)
  80058d:	ff 75 08             	pushl  0x8(%ebp)
  800590:	e8 a1 ff ff ff       	call   800536 <printnum>
  800595:	83 c4 20             	add    $0x20,%esp
  800598:	eb 1a                	jmp    8005b4 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80059a:	83 ec 08             	sub    $0x8,%esp
  80059d:	ff 75 0c             	pushl  0xc(%ebp)
  8005a0:	ff 75 20             	pushl  0x20(%ebp)
  8005a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a6:	ff d0                	call   *%eax
  8005a8:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8005ab:	ff 4d 1c             	decl   0x1c(%ebp)
  8005ae:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8005b2:	7f e6                	jg     80059a <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8005b4:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8005b7:	bb 00 00 00 00       	mov    $0x0,%ebx
  8005bc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005bf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8005c2:	53                   	push   %ebx
  8005c3:	51                   	push   %ecx
  8005c4:	52                   	push   %edx
  8005c5:	50                   	push   %eax
  8005c6:	e8 dd 2a 00 00       	call   8030a8 <__umoddi3>
  8005cb:	83 c4 10             	add    $0x10,%esp
  8005ce:	05 94 36 80 00       	add    $0x803694,%eax
  8005d3:	8a 00                	mov    (%eax),%al
  8005d5:	0f be c0             	movsbl %al,%eax
  8005d8:	83 ec 08             	sub    $0x8,%esp
  8005db:	ff 75 0c             	pushl  0xc(%ebp)
  8005de:	50                   	push   %eax
  8005df:	8b 45 08             	mov    0x8(%ebp),%eax
  8005e2:	ff d0                	call   *%eax
  8005e4:	83 c4 10             	add    $0x10,%esp
}
  8005e7:	90                   	nop
  8005e8:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8005eb:	c9                   	leave  
  8005ec:	c3                   	ret    

008005ed <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8005ed:	55                   	push   %ebp
  8005ee:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8005f0:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8005f4:	7e 1c                	jle    800612 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8005f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8005f9:	8b 00                	mov    (%eax),%eax
  8005fb:	8d 50 08             	lea    0x8(%eax),%edx
  8005fe:	8b 45 08             	mov    0x8(%ebp),%eax
  800601:	89 10                	mov    %edx,(%eax)
  800603:	8b 45 08             	mov    0x8(%ebp),%eax
  800606:	8b 00                	mov    (%eax),%eax
  800608:	83 e8 08             	sub    $0x8,%eax
  80060b:	8b 50 04             	mov    0x4(%eax),%edx
  80060e:	8b 00                	mov    (%eax),%eax
  800610:	eb 40                	jmp    800652 <getuint+0x65>
	else if (lflag)
  800612:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800616:	74 1e                	je     800636 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800618:	8b 45 08             	mov    0x8(%ebp),%eax
  80061b:	8b 00                	mov    (%eax),%eax
  80061d:	8d 50 04             	lea    0x4(%eax),%edx
  800620:	8b 45 08             	mov    0x8(%ebp),%eax
  800623:	89 10                	mov    %edx,(%eax)
  800625:	8b 45 08             	mov    0x8(%ebp),%eax
  800628:	8b 00                	mov    (%eax),%eax
  80062a:	83 e8 04             	sub    $0x4,%eax
  80062d:	8b 00                	mov    (%eax),%eax
  80062f:	ba 00 00 00 00       	mov    $0x0,%edx
  800634:	eb 1c                	jmp    800652 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800636:	8b 45 08             	mov    0x8(%ebp),%eax
  800639:	8b 00                	mov    (%eax),%eax
  80063b:	8d 50 04             	lea    0x4(%eax),%edx
  80063e:	8b 45 08             	mov    0x8(%ebp),%eax
  800641:	89 10                	mov    %edx,(%eax)
  800643:	8b 45 08             	mov    0x8(%ebp),%eax
  800646:	8b 00                	mov    (%eax),%eax
  800648:	83 e8 04             	sub    $0x4,%eax
  80064b:	8b 00                	mov    (%eax),%eax
  80064d:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800652:	5d                   	pop    %ebp
  800653:	c3                   	ret    

00800654 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800654:	55                   	push   %ebp
  800655:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800657:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80065b:	7e 1c                	jle    800679 <getint+0x25>
		return va_arg(*ap, long long);
  80065d:	8b 45 08             	mov    0x8(%ebp),%eax
  800660:	8b 00                	mov    (%eax),%eax
  800662:	8d 50 08             	lea    0x8(%eax),%edx
  800665:	8b 45 08             	mov    0x8(%ebp),%eax
  800668:	89 10                	mov    %edx,(%eax)
  80066a:	8b 45 08             	mov    0x8(%ebp),%eax
  80066d:	8b 00                	mov    (%eax),%eax
  80066f:	83 e8 08             	sub    $0x8,%eax
  800672:	8b 50 04             	mov    0x4(%eax),%edx
  800675:	8b 00                	mov    (%eax),%eax
  800677:	eb 38                	jmp    8006b1 <getint+0x5d>
	else if (lflag)
  800679:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80067d:	74 1a                	je     800699 <getint+0x45>
		return va_arg(*ap, long);
  80067f:	8b 45 08             	mov    0x8(%ebp),%eax
  800682:	8b 00                	mov    (%eax),%eax
  800684:	8d 50 04             	lea    0x4(%eax),%edx
  800687:	8b 45 08             	mov    0x8(%ebp),%eax
  80068a:	89 10                	mov    %edx,(%eax)
  80068c:	8b 45 08             	mov    0x8(%ebp),%eax
  80068f:	8b 00                	mov    (%eax),%eax
  800691:	83 e8 04             	sub    $0x4,%eax
  800694:	8b 00                	mov    (%eax),%eax
  800696:	99                   	cltd   
  800697:	eb 18                	jmp    8006b1 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800699:	8b 45 08             	mov    0x8(%ebp),%eax
  80069c:	8b 00                	mov    (%eax),%eax
  80069e:	8d 50 04             	lea    0x4(%eax),%edx
  8006a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8006a4:	89 10                	mov    %edx,(%eax)
  8006a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8006a9:	8b 00                	mov    (%eax),%eax
  8006ab:	83 e8 04             	sub    $0x4,%eax
  8006ae:	8b 00                	mov    (%eax),%eax
  8006b0:	99                   	cltd   
}
  8006b1:	5d                   	pop    %ebp
  8006b2:	c3                   	ret    

008006b3 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8006b3:	55                   	push   %ebp
  8006b4:	89 e5                	mov    %esp,%ebp
  8006b6:	56                   	push   %esi
  8006b7:	53                   	push   %ebx
  8006b8:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8006bb:	eb 17                	jmp    8006d4 <vprintfmt+0x21>
			if (ch == '\0')
  8006bd:	85 db                	test   %ebx,%ebx
  8006bf:	0f 84 c1 03 00 00    	je     800a86 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8006c5:	83 ec 08             	sub    $0x8,%esp
  8006c8:	ff 75 0c             	pushl  0xc(%ebp)
  8006cb:	53                   	push   %ebx
  8006cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8006cf:	ff d0                	call   *%eax
  8006d1:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8006d4:	8b 45 10             	mov    0x10(%ebp),%eax
  8006d7:	8d 50 01             	lea    0x1(%eax),%edx
  8006da:	89 55 10             	mov    %edx,0x10(%ebp)
  8006dd:	8a 00                	mov    (%eax),%al
  8006df:	0f b6 d8             	movzbl %al,%ebx
  8006e2:	83 fb 25             	cmp    $0x25,%ebx
  8006e5:	75 d6                	jne    8006bd <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8006e7:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8006eb:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8006f2:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8006f9:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800700:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800707:	8b 45 10             	mov    0x10(%ebp),%eax
  80070a:	8d 50 01             	lea    0x1(%eax),%edx
  80070d:	89 55 10             	mov    %edx,0x10(%ebp)
  800710:	8a 00                	mov    (%eax),%al
  800712:	0f b6 d8             	movzbl %al,%ebx
  800715:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800718:	83 f8 5b             	cmp    $0x5b,%eax
  80071b:	0f 87 3d 03 00 00    	ja     800a5e <vprintfmt+0x3ab>
  800721:	8b 04 85 b8 36 80 00 	mov    0x8036b8(,%eax,4),%eax
  800728:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80072a:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80072e:	eb d7                	jmp    800707 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800730:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800734:	eb d1                	jmp    800707 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800736:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80073d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800740:	89 d0                	mov    %edx,%eax
  800742:	c1 e0 02             	shl    $0x2,%eax
  800745:	01 d0                	add    %edx,%eax
  800747:	01 c0                	add    %eax,%eax
  800749:	01 d8                	add    %ebx,%eax
  80074b:	83 e8 30             	sub    $0x30,%eax
  80074e:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800751:	8b 45 10             	mov    0x10(%ebp),%eax
  800754:	8a 00                	mov    (%eax),%al
  800756:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800759:	83 fb 2f             	cmp    $0x2f,%ebx
  80075c:	7e 3e                	jle    80079c <vprintfmt+0xe9>
  80075e:	83 fb 39             	cmp    $0x39,%ebx
  800761:	7f 39                	jg     80079c <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800763:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800766:	eb d5                	jmp    80073d <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800768:	8b 45 14             	mov    0x14(%ebp),%eax
  80076b:	83 c0 04             	add    $0x4,%eax
  80076e:	89 45 14             	mov    %eax,0x14(%ebp)
  800771:	8b 45 14             	mov    0x14(%ebp),%eax
  800774:	83 e8 04             	sub    $0x4,%eax
  800777:	8b 00                	mov    (%eax),%eax
  800779:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80077c:	eb 1f                	jmp    80079d <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80077e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800782:	79 83                	jns    800707 <vprintfmt+0x54>
				width = 0;
  800784:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80078b:	e9 77 ff ff ff       	jmp    800707 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800790:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800797:	e9 6b ff ff ff       	jmp    800707 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80079c:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80079d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007a1:	0f 89 60 ff ff ff    	jns    800707 <vprintfmt+0x54>
				width = precision, precision = -1;
  8007a7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8007aa:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8007ad:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8007b4:	e9 4e ff ff ff       	jmp    800707 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8007b9:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8007bc:	e9 46 ff ff ff       	jmp    800707 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8007c1:	8b 45 14             	mov    0x14(%ebp),%eax
  8007c4:	83 c0 04             	add    $0x4,%eax
  8007c7:	89 45 14             	mov    %eax,0x14(%ebp)
  8007ca:	8b 45 14             	mov    0x14(%ebp),%eax
  8007cd:	83 e8 04             	sub    $0x4,%eax
  8007d0:	8b 00                	mov    (%eax),%eax
  8007d2:	83 ec 08             	sub    $0x8,%esp
  8007d5:	ff 75 0c             	pushl  0xc(%ebp)
  8007d8:	50                   	push   %eax
  8007d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8007dc:	ff d0                	call   *%eax
  8007de:	83 c4 10             	add    $0x10,%esp
			break;
  8007e1:	e9 9b 02 00 00       	jmp    800a81 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8007e6:	8b 45 14             	mov    0x14(%ebp),%eax
  8007e9:	83 c0 04             	add    $0x4,%eax
  8007ec:	89 45 14             	mov    %eax,0x14(%ebp)
  8007ef:	8b 45 14             	mov    0x14(%ebp),%eax
  8007f2:	83 e8 04             	sub    $0x4,%eax
  8007f5:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8007f7:	85 db                	test   %ebx,%ebx
  8007f9:	79 02                	jns    8007fd <vprintfmt+0x14a>
				err = -err;
  8007fb:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8007fd:	83 fb 64             	cmp    $0x64,%ebx
  800800:	7f 0b                	jg     80080d <vprintfmt+0x15a>
  800802:	8b 34 9d 00 35 80 00 	mov    0x803500(,%ebx,4),%esi
  800809:	85 f6                	test   %esi,%esi
  80080b:	75 19                	jne    800826 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80080d:	53                   	push   %ebx
  80080e:	68 a5 36 80 00       	push   $0x8036a5
  800813:	ff 75 0c             	pushl  0xc(%ebp)
  800816:	ff 75 08             	pushl  0x8(%ebp)
  800819:	e8 70 02 00 00       	call   800a8e <printfmt>
  80081e:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800821:	e9 5b 02 00 00       	jmp    800a81 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800826:	56                   	push   %esi
  800827:	68 ae 36 80 00       	push   $0x8036ae
  80082c:	ff 75 0c             	pushl  0xc(%ebp)
  80082f:	ff 75 08             	pushl  0x8(%ebp)
  800832:	e8 57 02 00 00       	call   800a8e <printfmt>
  800837:	83 c4 10             	add    $0x10,%esp
			break;
  80083a:	e9 42 02 00 00       	jmp    800a81 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80083f:	8b 45 14             	mov    0x14(%ebp),%eax
  800842:	83 c0 04             	add    $0x4,%eax
  800845:	89 45 14             	mov    %eax,0x14(%ebp)
  800848:	8b 45 14             	mov    0x14(%ebp),%eax
  80084b:	83 e8 04             	sub    $0x4,%eax
  80084e:	8b 30                	mov    (%eax),%esi
  800850:	85 f6                	test   %esi,%esi
  800852:	75 05                	jne    800859 <vprintfmt+0x1a6>
				p = "(null)";
  800854:	be b1 36 80 00       	mov    $0x8036b1,%esi
			if (width > 0 && padc != '-')
  800859:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80085d:	7e 6d                	jle    8008cc <vprintfmt+0x219>
  80085f:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800863:	74 67                	je     8008cc <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800865:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800868:	83 ec 08             	sub    $0x8,%esp
  80086b:	50                   	push   %eax
  80086c:	56                   	push   %esi
  80086d:	e8 1e 03 00 00       	call   800b90 <strnlen>
  800872:	83 c4 10             	add    $0x10,%esp
  800875:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800878:	eb 16                	jmp    800890 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80087a:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80087e:	83 ec 08             	sub    $0x8,%esp
  800881:	ff 75 0c             	pushl  0xc(%ebp)
  800884:	50                   	push   %eax
  800885:	8b 45 08             	mov    0x8(%ebp),%eax
  800888:	ff d0                	call   *%eax
  80088a:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  80088d:	ff 4d e4             	decl   -0x1c(%ebp)
  800890:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800894:	7f e4                	jg     80087a <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800896:	eb 34                	jmp    8008cc <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800898:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80089c:	74 1c                	je     8008ba <vprintfmt+0x207>
  80089e:	83 fb 1f             	cmp    $0x1f,%ebx
  8008a1:	7e 05                	jle    8008a8 <vprintfmt+0x1f5>
  8008a3:	83 fb 7e             	cmp    $0x7e,%ebx
  8008a6:	7e 12                	jle    8008ba <vprintfmt+0x207>
					putch('?', putdat);
  8008a8:	83 ec 08             	sub    $0x8,%esp
  8008ab:	ff 75 0c             	pushl  0xc(%ebp)
  8008ae:	6a 3f                	push   $0x3f
  8008b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8008b3:	ff d0                	call   *%eax
  8008b5:	83 c4 10             	add    $0x10,%esp
  8008b8:	eb 0f                	jmp    8008c9 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8008ba:	83 ec 08             	sub    $0x8,%esp
  8008bd:	ff 75 0c             	pushl  0xc(%ebp)
  8008c0:	53                   	push   %ebx
  8008c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c4:	ff d0                	call   *%eax
  8008c6:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8008c9:	ff 4d e4             	decl   -0x1c(%ebp)
  8008cc:	89 f0                	mov    %esi,%eax
  8008ce:	8d 70 01             	lea    0x1(%eax),%esi
  8008d1:	8a 00                	mov    (%eax),%al
  8008d3:	0f be d8             	movsbl %al,%ebx
  8008d6:	85 db                	test   %ebx,%ebx
  8008d8:	74 24                	je     8008fe <vprintfmt+0x24b>
  8008da:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8008de:	78 b8                	js     800898 <vprintfmt+0x1e5>
  8008e0:	ff 4d e0             	decl   -0x20(%ebp)
  8008e3:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8008e7:	79 af                	jns    800898 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8008e9:	eb 13                	jmp    8008fe <vprintfmt+0x24b>
				putch(' ', putdat);
  8008eb:	83 ec 08             	sub    $0x8,%esp
  8008ee:	ff 75 0c             	pushl  0xc(%ebp)
  8008f1:	6a 20                	push   $0x20
  8008f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8008f6:	ff d0                	call   *%eax
  8008f8:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8008fb:	ff 4d e4             	decl   -0x1c(%ebp)
  8008fe:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800902:	7f e7                	jg     8008eb <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800904:	e9 78 01 00 00       	jmp    800a81 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800909:	83 ec 08             	sub    $0x8,%esp
  80090c:	ff 75 e8             	pushl  -0x18(%ebp)
  80090f:	8d 45 14             	lea    0x14(%ebp),%eax
  800912:	50                   	push   %eax
  800913:	e8 3c fd ff ff       	call   800654 <getint>
  800918:	83 c4 10             	add    $0x10,%esp
  80091b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80091e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800921:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800924:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800927:	85 d2                	test   %edx,%edx
  800929:	79 23                	jns    80094e <vprintfmt+0x29b>
				putch('-', putdat);
  80092b:	83 ec 08             	sub    $0x8,%esp
  80092e:	ff 75 0c             	pushl  0xc(%ebp)
  800931:	6a 2d                	push   $0x2d
  800933:	8b 45 08             	mov    0x8(%ebp),%eax
  800936:	ff d0                	call   *%eax
  800938:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80093b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80093e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800941:	f7 d8                	neg    %eax
  800943:	83 d2 00             	adc    $0x0,%edx
  800946:	f7 da                	neg    %edx
  800948:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80094b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80094e:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800955:	e9 bc 00 00 00       	jmp    800a16 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80095a:	83 ec 08             	sub    $0x8,%esp
  80095d:	ff 75 e8             	pushl  -0x18(%ebp)
  800960:	8d 45 14             	lea    0x14(%ebp),%eax
  800963:	50                   	push   %eax
  800964:	e8 84 fc ff ff       	call   8005ed <getuint>
  800969:	83 c4 10             	add    $0x10,%esp
  80096c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80096f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800972:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800979:	e9 98 00 00 00       	jmp    800a16 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80097e:	83 ec 08             	sub    $0x8,%esp
  800981:	ff 75 0c             	pushl  0xc(%ebp)
  800984:	6a 58                	push   $0x58
  800986:	8b 45 08             	mov    0x8(%ebp),%eax
  800989:	ff d0                	call   *%eax
  80098b:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80098e:	83 ec 08             	sub    $0x8,%esp
  800991:	ff 75 0c             	pushl  0xc(%ebp)
  800994:	6a 58                	push   $0x58
  800996:	8b 45 08             	mov    0x8(%ebp),%eax
  800999:	ff d0                	call   *%eax
  80099b:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80099e:	83 ec 08             	sub    $0x8,%esp
  8009a1:	ff 75 0c             	pushl  0xc(%ebp)
  8009a4:	6a 58                	push   $0x58
  8009a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a9:	ff d0                	call   *%eax
  8009ab:	83 c4 10             	add    $0x10,%esp
			break;
  8009ae:	e9 ce 00 00 00       	jmp    800a81 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8009b3:	83 ec 08             	sub    $0x8,%esp
  8009b6:	ff 75 0c             	pushl  0xc(%ebp)
  8009b9:	6a 30                	push   $0x30
  8009bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8009be:	ff d0                	call   *%eax
  8009c0:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8009c3:	83 ec 08             	sub    $0x8,%esp
  8009c6:	ff 75 0c             	pushl  0xc(%ebp)
  8009c9:	6a 78                	push   $0x78
  8009cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ce:	ff d0                	call   *%eax
  8009d0:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8009d3:	8b 45 14             	mov    0x14(%ebp),%eax
  8009d6:	83 c0 04             	add    $0x4,%eax
  8009d9:	89 45 14             	mov    %eax,0x14(%ebp)
  8009dc:	8b 45 14             	mov    0x14(%ebp),%eax
  8009df:	83 e8 04             	sub    $0x4,%eax
  8009e2:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8009e4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009e7:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8009ee:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8009f5:	eb 1f                	jmp    800a16 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8009f7:	83 ec 08             	sub    $0x8,%esp
  8009fa:	ff 75 e8             	pushl  -0x18(%ebp)
  8009fd:	8d 45 14             	lea    0x14(%ebp),%eax
  800a00:	50                   	push   %eax
  800a01:	e8 e7 fb ff ff       	call   8005ed <getuint>
  800a06:	83 c4 10             	add    $0x10,%esp
  800a09:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a0c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800a0f:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800a16:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800a1a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800a1d:	83 ec 04             	sub    $0x4,%esp
  800a20:	52                   	push   %edx
  800a21:	ff 75 e4             	pushl  -0x1c(%ebp)
  800a24:	50                   	push   %eax
  800a25:	ff 75 f4             	pushl  -0xc(%ebp)
  800a28:	ff 75 f0             	pushl  -0x10(%ebp)
  800a2b:	ff 75 0c             	pushl  0xc(%ebp)
  800a2e:	ff 75 08             	pushl  0x8(%ebp)
  800a31:	e8 00 fb ff ff       	call   800536 <printnum>
  800a36:	83 c4 20             	add    $0x20,%esp
			break;
  800a39:	eb 46                	jmp    800a81 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800a3b:	83 ec 08             	sub    $0x8,%esp
  800a3e:	ff 75 0c             	pushl  0xc(%ebp)
  800a41:	53                   	push   %ebx
  800a42:	8b 45 08             	mov    0x8(%ebp),%eax
  800a45:	ff d0                	call   *%eax
  800a47:	83 c4 10             	add    $0x10,%esp
			break;
  800a4a:	eb 35                	jmp    800a81 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800a4c:	c6 05 40 40 90 00 00 	movb   $0x0,0x904040
			break;
  800a53:	eb 2c                	jmp    800a81 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800a55:	c6 05 40 40 90 00 01 	movb   $0x1,0x904040
			break;
  800a5c:	eb 23                	jmp    800a81 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800a5e:	83 ec 08             	sub    $0x8,%esp
  800a61:	ff 75 0c             	pushl  0xc(%ebp)
  800a64:	6a 25                	push   $0x25
  800a66:	8b 45 08             	mov    0x8(%ebp),%eax
  800a69:	ff d0                	call   *%eax
  800a6b:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800a6e:	ff 4d 10             	decl   0x10(%ebp)
  800a71:	eb 03                	jmp    800a76 <vprintfmt+0x3c3>
  800a73:	ff 4d 10             	decl   0x10(%ebp)
  800a76:	8b 45 10             	mov    0x10(%ebp),%eax
  800a79:	48                   	dec    %eax
  800a7a:	8a 00                	mov    (%eax),%al
  800a7c:	3c 25                	cmp    $0x25,%al
  800a7e:	75 f3                	jne    800a73 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800a80:	90                   	nop
		}
	}
  800a81:	e9 35 fc ff ff       	jmp    8006bb <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800a86:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800a87:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800a8a:	5b                   	pop    %ebx
  800a8b:	5e                   	pop    %esi
  800a8c:	5d                   	pop    %ebp
  800a8d:	c3                   	ret    

00800a8e <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800a8e:	55                   	push   %ebp
  800a8f:	89 e5                	mov    %esp,%ebp
  800a91:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800a94:	8d 45 10             	lea    0x10(%ebp),%eax
  800a97:	83 c0 04             	add    $0x4,%eax
  800a9a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800a9d:	8b 45 10             	mov    0x10(%ebp),%eax
  800aa0:	ff 75 f4             	pushl  -0xc(%ebp)
  800aa3:	50                   	push   %eax
  800aa4:	ff 75 0c             	pushl  0xc(%ebp)
  800aa7:	ff 75 08             	pushl  0x8(%ebp)
  800aaa:	e8 04 fc ff ff       	call   8006b3 <vprintfmt>
  800aaf:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800ab2:	90                   	nop
  800ab3:	c9                   	leave  
  800ab4:	c3                   	ret    

00800ab5 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800ab5:	55                   	push   %ebp
  800ab6:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800ab8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800abb:	8b 40 08             	mov    0x8(%eax),%eax
  800abe:	8d 50 01             	lea    0x1(%eax),%edx
  800ac1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ac4:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800ac7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800aca:	8b 10                	mov    (%eax),%edx
  800acc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800acf:	8b 40 04             	mov    0x4(%eax),%eax
  800ad2:	39 c2                	cmp    %eax,%edx
  800ad4:	73 12                	jae    800ae8 <sprintputch+0x33>
		*b->buf++ = ch;
  800ad6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ad9:	8b 00                	mov    (%eax),%eax
  800adb:	8d 48 01             	lea    0x1(%eax),%ecx
  800ade:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ae1:	89 0a                	mov    %ecx,(%edx)
  800ae3:	8b 55 08             	mov    0x8(%ebp),%edx
  800ae6:	88 10                	mov    %dl,(%eax)
}
  800ae8:	90                   	nop
  800ae9:	5d                   	pop    %ebp
  800aea:	c3                   	ret    

00800aeb <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800aeb:	55                   	push   %ebp
  800aec:	89 e5                	mov    %esp,%ebp
  800aee:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800af1:	8b 45 08             	mov    0x8(%ebp),%eax
  800af4:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800af7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800afa:	8d 50 ff             	lea    -0x1(%eax),%edx
  800afd:	8b 45 08             	mov    0x8(%ebp),%eax
  800b00:	01 d0                	add    %edx,%eax
  800b02:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b05:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800b0c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800b10:	74 06                	je     800b18 <vsnprintf+0x2d>
  800b12:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800b16:	7f 07                	jg     800b1f <vsnprintf+0x34>
		return -E_INVAL;
  800b18:	b8 03 00 00 00       	mov    $0x3,%eax
  800b1d:	eb 20                	jmp    800b3f <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800b1f:	ff 75 14             	pushl  0x14(%ebp)
  800b22:	ff 75 10             	pushl  0x10(%ebp)
  800b25:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800b28:	50                   	push   %eax
  800b29:	68 b5 0a 80 00       	push   $0x800ab5
  800b2e:	e8 80 fb ff ff       	call   8006b3 <vprintfmt>
  800b33:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800b36:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800b39:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800b3c:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800b3f:	c9                   	leave  
  800b40:	c3                   	ret    

00800b41 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800b41:	55                   	push   %ebp
  800b42:	89 e5                	mov    %esp,%ebp
  800b44:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800b47:	8d 45 10             	lea    0x10(%ebp),%eax
  800b4a:	83 c0 04             	add    $0x4,%eax
  800b4d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800b50:	8b 45 10             	mov    0x10(%ebp),%eax
  800b53:	ff 75 f4             	pushl  -0xc(%ebp)
  800b56:	50                   	push   %eax
  800b57:	ff 75 0c             	pushl  0xc(%ebp)
  800b5a:	ff 75 08             	pushl  0x8(%ebp)
  800b5d:	e8 89 ff ff ff       	call   800aeb <vsnprintf>
  800b62:	83 c4 10             	add    $0x10,%esp
  800b65:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800b68:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b6b:	c9                   	leave  
  800b6c:	c3                   	ret    

00800b6d <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800b6d:	55                   	push   %ebp
  800b6e:	89 e5                	mov    %esp,%ebp
  800b70:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800b73:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b7a:	eb 06                	jmp    800b82 <strlen+0x15>
		n++;
  800b7c:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800b7f:	ff 45 08             	incl   0x8(%ebp)
  800b82:	8b 45 08             	mov    0x8(%ebp),%eax
  800b85:	8a 00                	mov    (%eax),%al
  800b87:	84 c0                	test   %al,%al
  800b89:	75 f1                	jne    800b7c <strlen+0xf>
		n++;
	return n;
  800b8b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b8e:	c9                   	leave  
  800b8f:	c3                   	ret    

00800b90 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800b90:	55                   	push   %ebp
  800b91:	89 e5                	mov    %esp,%ebp
  800b93:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b96:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b9d:	eb 09                	jmp    800ba8 <strnlen+0x18>
		n++;
  800b9f:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ba2:	ff 45 08             	incl   0x8(%ebp)
  800ba5:	ff 4d 0c             	decl   0xc(%ebp)
  800ba8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800bac:	74 09                	je     800bb7 <strnlen+0x27>
  800bae:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb1:	8a 00                	mov    (%eax),%al
  800bb3:	84 c0                	test   %al,%al
  800bb5:	75 e8                	jne    800b9f <strnlen+0xf>
		n++;
	return n;
  800bb7:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800bba:	c9                   	leave  
  800bbb:	c3                   	ret    

00800bbc <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800bbc:	55                   	push   %ebp
  800bbd:	89 e5                	mov    %esp,%ebp
  800bbf:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800bc2:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800bc8:	90                   	nop
  800bc9:	8b 45 08             	mov    0x8(%ebp),%eax
  800bcc:	8d 50 01             	lea    0x1(%eax),%edx
  800bcf:	89 55 08             	mov    %edx,0x8(%ebp)
  800bd2:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bd5:	8d 4a 01             	lea    0x1(%edx),%ecx
  800bd8:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800bdb:	8a 12                	mov    (%edx),%dl
  800bdd:	88 10                	mov    %dl,(%eax)
  800bdf:	8a 00                	mov    (%eax),%al
  800be1:	84 c0                	test   %al,%al
  800be3:	75 e4                	jne    800bc9 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800be5:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800be8:	c9                   	leave  
  800be9:	c3                   	ret    

00800bea <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800bea:	55                   	push   %ebp
  800beb:	89 e5                	mov    %esp,%ebp
  800bed:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800bf0:	8b 45 08             	mov    0x8(%ebp),%eax
  800bf3:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800bf6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800bfd:	eb 1f                	jmp    800c1e <strncpy+0x34>
		*dst++ = *src;
  800bff:	8b 45 08             	mov    0x8(%ebp),%eax
  800c02:	8d 50 01             	lea    0x1(%eax),%edx
  800c05:	89 55 08             	mov    %edx,0x8(%ebp)
  800c08:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c0b:	8a 12                	mov    (%edx),%dl
  800c0d:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800c0f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c12:	8a 00                	mov    (%eax),%al
  800c14:	84 c0                	test   %al,%al
  800c16:	74 03                	je     800c1b <strncpy+0x31>
			src++;
  800c18:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800c1b:	ff 45 fc             	incl   -0x4(%ebp)
  800c1e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800c21:	3b 45 10             	cmp    0x10(%ebp),%eax
  800c24:	72 d9                	jb     800bff <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800c26:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800c29:	c9                   	leave  
  800c2a:	c3                   	ret    

00800c2b <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800c2b:	55                   	push   %ebp
  800c2c:	89 e5                	mov    %esp,%ebp
  800c2e:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800c31:	8b 45 08             	mov    0x8(%ebp),%eax
  800c34:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800c37:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c3b:	74 30                	je     800c6d <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800c3d:	eb 16                	jmp    800c55 <strlcpy+0x2a>
			*dst++ = *src++;
  800c3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c42:	8d 50 01             	lea    0x1(%eax),%edx
  800c45:	89 55 08             	mov    %edx,0x8(%ebp)
  800c48:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c4b:	8d 4a 01             	lea    0x1(%edx),%ecx
  800c4e:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800c51:	8a 12                	mov    (%edx),%dl
  800c53:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800c55:	ff 4d 10             	decl   0x10(%ebp)
  800c58:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c5c:	74 09                	je     800c67 <strlcpy+0x3c>
  800c5e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c61:	8a 00                	mov    (%eax),%al
  800c63:	84 c0                	test   %al,%al
  800c65:	75 d8                	jne    800c3f <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800c67:	8b 45 08             	mov    0x8(%ebp),%eax
  800c6a:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800c6d:	8b 55 08             	mov    0x8(%ebp),%edx
  800c70:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800c73:	29 c2                	sub    %eax,%edx
  800c75:	89 d0                	mov    %edx,%eax
}
  800c77:	c9                   	leave  
  800c78:	c3                   	ret    

00800c79 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800c79:	55                   	push   %ebp
  800c7a:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800c7c:	eb 06                	jmp    800c84 <strcmp+0xb>
		p++, q++;
  800c7e:	ff 45 08             	incl   0x8(%ebp)
  800c81:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800c84:	8b 45 08             	mov    0x8(%ebp),%eax
  800c87:	8a 00                	mov    (%eax),%al
  800c89:	84 c0                	test   %al,%al
  800c8b:	74 0e                	je     800c9b <strcmp+0x22>
  800c8d:	8b 45 08             	mov    0x8(%ebp),%eax
  800c90:	8a 10                	mov    (%eax),%dl
  800c92:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c95:	8a 00                	mov    (%eax),%al
  800c97:	38 c2                	cmp    %al,%dl
  800c99:	74 e3                	je     800c7e <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800c9b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c9e:	8a 00                	mov    (%eax),%al
  800ca0:	0f b6 d0             	movzbl %al,%edx
  800ca3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ca6:	8a 00                	mov    (%eax),%al
  800ca8:	0f b6 c0             	movzbl %al,%eax
  800cab:	29 c2                	sub    %eax,%edx
  800cad:	89 d0                	mov    %edx,%eax
}
  800caf:	5d                   	pop    %ebp
  800cb0:	c3                   	ret    

00800cb1 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800cb1:	55                   	push   %ebp
  800cb2:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800cb4:	eb 09                	jmp    800cbf <strncmp+0xe>
		n--, p++, q++;
  800cb6:	ff 4d 10             	decl   0x10(%ebp)
  800cb9:	ff 45 08             	incl   0x8(%ebp)
  800cbc:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800cbf:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800cc3:	74 17                	je     800cdc <strncmp+0x2b>
  800cc5:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc8:	8a 00                	mov    (%eax),%al
  800cca:	84 c0                	test   %al,%al
  800ccc:	74 0e                	je     800cdc <strncmp+0x2b>
  800cce:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd1:	8a 10                	mov    (%eax),%dl
  800cd3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cd6:	8a 00                	mov    (%eax),%al
  800cd8:	38 c2                	cmp    %al,%dl
  800cda:	74 da                	je     800cb6 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800cdc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ce0:	75 07                	jne    800ce9 <strncmp+0x38>
		return 0;
  800ce2:	b8 00 00 00 00       	mov    $0x0,%eax
  800ce7:	eb 14                	jmp    800cfd <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800ce9:	8b 45 08             	mov    0x8(%ebp),%eax
  800cec:	8a 00                	mov    (%eax),%al
  800cee:	0f b6 d0             	movzbl %al,%edx
  800cf1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cf4:	8a 00                	mov    (%eax),%al
  800cf6:	0f b6 c0             	movzbl %al,%eax
  800cf9:	29 c2                	sub    %eax,%edx
  800cfb:	89 d0                	mov    %edx,%eax
}
  800cfd:	5d                   	pop    %ebp
  800cfe:	c3                   	ret    

00800cff <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800cff:	55                   	push   %ebp
  800d00:	89 e5                	mov    %esp,%ebp
  800d02:	83 ec 04             	sub    $0x4,%esp
  800d05:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d08:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800d0b:	eb 12                	jmp    800d1f <strchr+0x20>
		if (*s == c)
  800d0d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d10:	8a 00                	mov    (%eax),%al
  800d12:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800d15:	75 05                	jne    800d1c <strchr+0x1d>
			return (char *) s;
  800d17:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1a:	eb 11                	jmp    800d2d <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800d1c:	ff 45 08             	incl   0x8(%ebp)
  800d1f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d22:	8a 00                	mov    (%eax),%al
  800d24:	84 c0                	test   %al,%al
  800d26:	75 e5                	jne    800d0d <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800d28:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800d2d:	c9                   	leave  
  800d2e:	c3                   	ret    

00800d2f <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800d2f:	55                   	push   %ebp
  800d30:	89 e5                	mov    %esp,%ebp
  800d32:	83 ec 04             	sub    $0x4,%esp
  800d35:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d38:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800d3b:	eb 0d                	jmp    800d4a <strfind+0x1b>
		if (*s == c)
  800d3d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d40:	8a 00                	mov    (%eax),%al
  800d42:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800d45:	74 0e                	je     800d55 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800d47:	ff 45 08             	incl   0x8(%ebp)
  800d4a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d4d:	8a 00                	mov    (%eax),%al
  800d4f:	84 c0                	test   %al,%al
  800d51:	75 ea                	jne    800d3d <strfind+0xe>
  800d53:	eb 01                	jmp    800d56 <strfind+0x27>
		if (*s == c)
			break;
  800d55:	90                   	nop
	return (char *) s;
  800d56:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d59:	c9                   	leave  
  800d5a:	c3                   	ret    

00800d5b <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800d5b:	55                   	push   %ebp
  800d5c:	89 e5                	mov    %esp,%ebp
  800d5e:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800d61:	8b 45 08             	mov    0x8(%ebp),%eax
  800d64:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800d67:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d6b:	76 63                	jbe    800dd0 <memset+0x75>
		uint64 data_block = c;
  800d6d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d70:	99                   	cltd   
  800d71:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d74:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800d77:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d7a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d7d:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800d81:	c1 e0 08             	shl    $0x8,%eax
  800d84:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d87:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800d8a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d8d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d90:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800d94:	c1 e0 10             	shl    $0x10,%eax
  800d97:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d9a:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800d9d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800da0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800da3:	89 c2                	mov    %eax,%edx
  800da5:	b8 00 00 00 00       	mov    $0x0,%eax
  800daa:	09 45 f0             	or     %eax,-0x10(%ebp)
  800dad:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800db0:	eb 18                	jmp    800dca <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800db2:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800db5:	8d 41 08             	lea    0x8(%ecx),%eax
  800db8:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800dbb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800dbe:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800dc1:	89 01                	mov    %eax,(%ecx)
  800dc3:	89 51 04             	mov    %edx,0x4(%ecx)
  800dc6:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800dca:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800dce:	77 e2                	ja     800db2 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800dd0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dd4:	74 23                	je     800df9 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800dd6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dd9:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800ddc:	eb 0e                	jmp    800dec <memset+0x91>
			*p8++ = (uint8)c;
  800dde:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800de1:	8d 50 01             	lea    0x1(%eax),%edx
  800de4:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800de7:	8b 55 0c             	mov    0xc(%ebp),%edx
  800dea:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800dec:	8b 45 10             	mov    0x10(%ebp),%eax
  800def:	8d 50 ff             	lea    -0x1(%eax),%edx
  800df2:	89 55 10             	mov    %edx,0x10(%ebp)
  800df5:	85 c0                	test   %eax,%eax
  800df7:	75 e5                	jne    800dde <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800df9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800dfc:	c9                   	leave  
  800dfd:	c3                   	ret    

00800dfe <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800dfe:	55                   	push   %ebp
  800dff:	89 e5                	mov    %esp,%ebp
  800e01:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800e04:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e07:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800e0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800e10:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800e14:	76 24                	jbe    800e3a <memcpy+0x3c>
		while(n >= 8){
  800e16:	eb 1c                	jmp    800e34 <memcpy+0x36>
			*d64 = *s64;
  800e18:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e1b:	8b 50 04             	mov    0x4(%eax),%edx
  800e1e:	8b 00                	mov    (%eax),%eax
  800e20:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800e23:	89 01                	mov    %eax,(%ecx)
  800e25:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800e28:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800e2c:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800e30:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800e34:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800e38:	77 de                	ja     800e18 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800e3a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e3e:	74 31                	je     800e71 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800e40:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e43:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800e46:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e49:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800e4c:	eb 16                	jmp    800e64 <memcpy+0x66>
			*d8++ = *s8++;
  800e4e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800e51:	8d 50 01             	lea    0x1(%eax),%edx
  800e54:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800e57:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800e5a:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e5d:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800e60:	8a 12                	mov    (%edx),%dl
  800e62:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800e64:	8b 45 10             	mov    0x10(%ebp),%eax
  800e67:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e6a:	89 55 10             	mov    %edx,0x10(%ebp)
  800e6d:	85 c0                	test   %eax,%eax
  800e6f:	75 dd                	jne    800e4e <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800e71:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e74:	c9                   	leave  
  800e75:	c3                   	ret    

00800e76 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800e76:	55                   	push   %ebp
  800e77:	89 e5                	mov    %esp,%ebp
  800e79:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800e7c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e7f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800e82:	8b 45 08             	mov    0x8(%ebp),%eax
  800e85:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800e88:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e8b:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e8e:	73 50                	jae    800ee0 <memmove+0x6a>
  800e90:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e93:	8b 45 10             	mov    0x10(%ebp),%eax
  800e96:	01 d0                	add    %edx,%eax
  800e98:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e9b:	76 43                	jbe    800ee0 <memmove+0x6a>
		s += n;
  800e9d:	8b 45 10             	mov    0x10(%ebp),%eax
  800ea0:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800ea3:	8b 45 10             	mov    0x10(%ebp),%eax
  800ea6:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800ea9:	eb 10                	jmp    800ebb <memmove+0x45>
			*--d = *--s;
  800eab:	ff 4d f8             	decl   -0x8(%ebp)
  800eae:	ff 4d fc             	decl   -0x4(%ebp)
  800eb1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800eb4:	8a 10                	mov    (%eax),%dl
  800eb6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800eb9:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800ebb:	8b 45 10             	mov    0x10(%ebp),%eax
  800ebe:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ec1:	89 55 10             	mov    %edx,0x10(%ebp)
  800ec4:	85 c0                	test   %eax,%eax
  800ec6:	75 e3                	jne    800eab <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800ec8:	eb 23                	jmp    800eed <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800eca:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800ecd:	8d 50 01             	lea    0x1(%eax),%edx
  800ed0:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800ed3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800ed6:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ed9:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800edc:	8a 12                	mov    (%edx),%dl
  800ede:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800ee0:	8b 45 10             	mov    0x10(%ebp),%eax
  800ee3:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ee6:	89 55 10             	mov    %edx,0x10(%ebp)
  800ee9:	85 c0                	test   %eax,%eax
  800eeb:	75 dd                	jne    800eca <memmove+0x54>
			*d++ = *s++;

	return dst;
  800eed:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ef0:	c9                   	leave  
  800ef1:	c3                   	ret    

00800ef2 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800ef2:	55                   	push   %ebp
  800ef3:	89 e5                	mov    %esp,%ebp
  800ef5:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800ef8:	8b 45 08             	mov    0x8(%ebp),%eax
  800efb:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800efe:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f01:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800f04:	eb 2a                	jmp    800f30 <memcmp+0x3e>
		if (*s1 != *s2)
  800f06:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f09:	8a 10                	mov    (%eax),%dl
  800f0b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f0e:	8a 00                	mov    (%eax),%al
  800f10:	38 c2                	cmp    %al,%dl
  800f12:	74 16                	je     800f2a <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800f14:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f17:	8a 00                	mov    (%eax),%al
  800f19:	0f b6 d0             	movzbl %al,%edx
  800f1c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f1f:	8a 00                	mov    (%eax),%al
  800f21:	0f b6 c0             	movzbl %al,%eax
  800f24:	29 c2                	sub    %eax,%edx
  800f26:	89 d0                	mov    %edx,%eax
  800f28:	eb 18                	jmp    800f42 <memcmp+0x50>
		s1++, s2++;
  800f2a:	ff 45 fc             	incl   -0x4(%ebp)
  800f2d:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800f30:	8b 45 10             	mov    0x10(%ebp),%eax
  800f33:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f36:	89 55 10             	mov    %edx,0x10(%ebp)
  800f39:	85 c0                	test   %eax,%eax
  800f3b:	75 c9                	jne    800f06 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800f3d:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f42:	c9                   	leave  
  800f43:	c3                   	ret    

00800f44 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800f44:	55                   	push   %ebp
  800f45:	89 e5                	mov    %esp,%ebp
  800f47:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800f4a:	8b 55 08             	mov    0x8(%ebp),%edx
  800f4d:	8b 45 10             	mov    0x10(%ebp),%eax
  800f50:	01 d0                	add    %edx,%eax
  800f52:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800f55:	eb 15                	jmp    800f6c <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800f57:	8b 45 08             	mov    0x8(%ebp),%eax
  800f5a:	8a 00                	mov    (%eax),%al
  800f5c:	0f b6 d0             	movzbl %al,%edx
  800f5f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f62:	0f b6 c0             	movzbl %al,%eax
  800f65:	39 c2                	cmp    %eax,%edx
  800f67:	74 0d                	je     800f76 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800f69:	ff 45 08             	incl   0x8(%ebp)
  800f6c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6f:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800f72:	72 e3                	jb     800f57 <memfind+0x13>
  800f74:	eb 01                	jmp    800f77 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800f76:	90                   	nop
	return (void *) s;
  800f77:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f7a:	c9                   	leave  
  800f7b:	c3                   	ret    

00800f7c <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800f7c:	55                   	push   %ebp
  800f7d:	89 e5                	mov    %esp,%ebp
  800f7f:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800f82:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800f89:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f90:	eb 03                	jmp    800f95 <strtol+0x19>
		s++;
  800f92:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f95:	8b 45 08             	mov    0x8(%ebp),%eax
  800f98:	8a 00                	mov    (%eax),%al
  800f9a:	3c 20                	cmp    $0x20,%al
  800f9c:	74 f4                	je     800f92 <strtol+0x16>
  800f9e:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa1:	8a 00                	mov    (%eax),%al
  800fa3:	3c 09                	cmp    $0x9,%al
  800fa5:	74 eb                	je     800f92 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800fa7:	8b 45 08             	mov    0x8(%ebp),%eax
  800faa:	8a 00                	mov    (%eax),%al
  800fac:	3c 2b                	cmp    $0x2b,%al
  800fae:	75 05                	jne    800fb5 <strtol+0x39>
		s++;
  800fb0:	ff 45 08             	incl   0x8(%ebp)
  800fb3:	eb 13                	jmp    800fc8 <strtol+0x4c>
	else if (*s == '-')
  800fb5:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb8:	8a 00                	mov    (%eax),%al
  800fba:	3c 2d                	cmp    $0x2d,%al
  800fbc:	75 0a                	jne    800fc8 <strtol+0x4c>
		s++, neg = 1;
  800fbe:	ff 45 08             	incl   0x8(%ebp)
  800fc1:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800fc8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fcc:	74 06                	je     800fd4 <strtol+0x58>
  800fce:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800fd2:	75 20                	jne    800ff4 <strtol+0x78>
  800fd4:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd7:	8a 00                	mov    (%eax),%al
  800fd9:	3c 30                	cmp    $0x30,%al
  800fdb:	75 17                	jne    800ff4 <strtol+0x78>
  800fdd:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe0:	40                   	inc    %eax
  800fe1:	8a 00                	mov    (%eax),%al
  800fe3:	3c 78                	cmp    $0x78,%al
  800fe5:	75 0d                	jne    800ff4 <strtol+0x78>
		s += 2, base = 16;
  800fe7:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800feb:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800ff2:	eb 28                	jmp    80101c <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800ff4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ff8:	75 15                	jne    80100f <strtol+0x93>
  800ffa:	8b 45 08             	mov    0x8(%ebp),%eax
  800ffd:	8a 00                	mov    (%eax),%al
  800fff:	3c 30                	cmp    $0x30,%al
  801001:	75 0c                	jne    80100f <strtol+0x93>
		s++, base = 8;
  801003:	ff 45 08             	incl   0x8(%ebp)
  801006:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80100d:	eb 0d                	jmp    80101c <strtol+0xa0>
	else if (base == 0)
  80100f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801013:	75 07                	jne    80101c <strtol+0xa0>
		base = 10;
  801015:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80101c:	8b 45 08             	mov    0x8(%ebp),%eax
  80101f:	8a 00                	mov    (%eax),%al
  801021:	3c 2f                	cmp    $0x2f,%al
  801023:	7e 19                	jle    80103e <strtol+0xc2>
  801025:	8b 45 08             	mov    0x8(%ebp),%eax
  801028:	8a 00                	mov    (%eax),%al
  80102a:	3c 39                	cmp    $0x39,%al
  80102c:	7f 10                	jg     80103e <strtol+0xc2>
			dig = *s - '0';
  80102e:	8b 45 08             	mov    0x8(%ebp),%eax
  801031:	8a 00                	mov    (%eax),%al
  801033:	0f be c0             	movsbl %al,%eax
  801036:	83 e8 30             	sub    $0x30,%eax
  801039:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80103c:	eb 42                	jmp    801080 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80103e:	8b 45 08             	mov    0x8(%ebp),%eax
  801041:	8a 00                	mov    (%eax),%al
  801043:	3c 60                	cmp    $0x60,%al
  801045:	7e 19                	jle    801060 <strtol+0xe4>
  801047:	8b 45 08             	mov    0x8(%ebp),%eax
  80104a:	8a 00                	mov    (%eax),%al
  80104c:	3c 7a                	cmp    $0x7a,%al
  80104e:	7f 10                	jg     801060 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801050:	8b 45 08             	mov    0x8(%ebp),%eax
  801053:	8a 00                	mov    (%eax),%al
  801055:	0f be c0             	movsbl %al,%eax
  801058:	83 e8 57             	sub    $0x57,%eax
  80105b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80105e:	eb 20                	jmp    801080 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801060:	8b 45 08             	mov    0x8(%ebp),%eax
  801063:	8a 00                	mov    (%eax),%al
  801065:	3c 40                	cmp    $0x40,%al
  801067:	7e 39                	jle    8010a2 <strtol+0x126>
  801069:	8b 45 08             	mov    0x8(%ebp),%eax
  80106c:	8a 00                	mov    (%eax),%al
  80106e:	3c 5a                	cmp    $0x5a,%al
  801070:	7f 30                	jg     8010a2 <strtol+0x126>
			dig = *s - 'A' + 10;
  801072:	8b 45 08             	mov    0x8(%ebp),%eax
  801075:	8a 00                	mov    (%eax),%al
  801077:	0f be c0             	movsbl %al,%eax
  80107a:	83 e8 37             	sub    $0x37,%eax
  80107d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801080:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801083:	3b 45 10             	cmp    0x10(%ebp),%eax
  801086:	7d 19                	jge    8010a1 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801088:	ff 45 08             	incl   0x8(%ebp)
  80108b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80108e:	0f af 45 10          	imul   0x10(%ebp),%eax
  801092:	89 c2                	mov    %eax,%edx
  801094:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801097:	01 d0                	add    %edx,%eax
  801099:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80109c:	e9 7b ff ff ff       	jmp    80101c <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8010a1:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8010a2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8010a6:	74 08                	je     8010b0 <strtol+0x134>
		*endptr = (char *) s;
  8010a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ab:	8b 55 08             	mov    0x8(%ebp),%edx
  8010ae:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8010b0:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8010b4:	74 07                	je     8010bd <strtol+0x141>
  8010b6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010b9:	f7 d8                	neg    %eax
  8010bb:	eb 03                	jmp    8010c0 <strtol+0x144>
  8010bd:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8010c0:	c9                   	leave  
  8010c1:	c3                   	ret    

008010c2 <ltostr>:

void
ltostr(long value, char *str)
{
  8010c2:	55                   	push   %ebp
  8010c3:	89 e5                	mov    %esp,%ebp
  8010c5:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8010c8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8010cf:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8010d6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8010da:	79 13                	jns    8010ef <ltostr+0x2d>
	{
		neg = 1;
  8010dc:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8010e3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010e6:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8010e9:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8010ec:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8010ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f2:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8010f7:	99                   	cltd   
  8010f8:	f7 f9                	idiv   %ecx
  8010fa:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8010fd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801100:	8d 50 01             	lea    0x1(%eax),%edx
  801103:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801106:	89 c2                	mov    %eax,%edx
  801108:	8b 45 0c             	mov    0xc(%ebp),%eax
  80110b:	01 d0                	add    %edx,%eax
  80110d:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801110:	83 c2 30             	add    $0x30,%edx
  801113:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801115:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801118:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80111d:	f7 e9                	imul   %ecx
  80111f:	c1 fa 02             	sar    $0x2,%edx
  801122:	89 c8                	mov    %ecx,%eax
  801124:	c1 f8 1f             	sar    $0x1f,%eax
  801127:	29 c2                	sub    %eax,%edx
  801129:	89 d0                	mov    %edx,%eax
  80112b:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80112e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801132:	75 bb                	jne    8010ef <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801134:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80113b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80113e:	48                   	dec    %eax
  80113f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801142:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801146:	74 3d                	je     801185 <ltostr+0xc3>
		start = 1 ;
  801148:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80114f:	eb 34                	jmp    801185 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801151:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801154:	8b 45 0c             	mov    0xc(%ebp),%eax
  801157:	01 d0                	add    %edx,%eax
  801159:	8a 00                	mov    (%eax),%al
  80115b:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80115e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801161:	8b 45 0c             	mov    0xc(%ebp),%eax
  801164:	01 c2                	add    %eax,%edx
  801166:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801169:	8b 45 0c             	mov    0xc(%ebp),%eax
  80116c:	01 c8                	add    %ecx,%eax
  80116e:	8a 00                	mov    (%eax),%al
  801170:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801172:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801175:	8b 45 0c             	mov    0xc(%ebp),%eax
  801178:	01 c2                	add    %eax,%edx
  80117a:	8a 45 eb             	mov    -0x15(%ebp),%al
  80117d:	88 02                	mov    %al,(%edx)
		start++ ;
  80117f:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801182:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801185:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801188:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80118b:	7c c4                	jl     801151 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80118d:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801190:	8b 45 0c             	mov    0xc(%ebp),%eax
  801193:	01 d0                	add    %edx,%eax
  801195:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801198:	90                   	nop
  801199:	c9                   	leave  
  80119a:	c3                   	ret    

0080119b <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80119b:	55                   	push   %ebp
  80119c:	89 e5                	mov    %esp,%ebp
  80119e:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8011a1:	ff 75 08             	pushl  0x8(%ebp)
  8011a4:	e8 c4 f9 ff ff       	call   800b6d <strlen>
  8011a9:	83 c4 04             	add    $0x4,%esp
  8011ac:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8011af:	ff 75 0c             	pushl  0xc(%ebp)
  8011b2:	e8 b6 f9 ff ff       	call   800b6d <strlen>
  8011b7:	83 c4 04             	add    $0x4,%esp
  8011ba:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8011bd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8011c4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8011cb:	eb 17                	jmp    8011e4 <strcconcat+0x49>
		final[s] = str1[s] ;
  8011cd:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011d0:	8b 45 10             	mov    0x10(%ebp),%eax
  8011d3:	01 c2                	add    %eax,%edx
  8011d5:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8011d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011db:	01 c8                	add    %ecx,%eax
  8011dd:	8a 00                	mov    (%eax),%al
  8011df:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8011e1:	ff 45 fc             	incl   -0x4(%ebp)
  8011e4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011e7:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8011ea:	7c e1                	jl     8011cd <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8011ec:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8011f3:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8011fa:	eb 1f                	jmp    80121b <strcconcat+0x80>
		final[s++] = str2[i] ;
  8011fc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011ff:	8d 50 01             	lea    0x1(%eax),%edx
  801202:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801205:	89 c2                	mov    %eax,%edx
  801207:	8b 45 10             	mov    0x10(%ebp),%eax
  80120a:	01 c2                	add    %eax,%edx
  80120c:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80120f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801212:	01 c8                	add    %ecx,%eax
  801214:	8a 00                	mov    (%eax),%al
  801216:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801218:	ff 45 f8             	incl   -0x8(%ebp)
  80121b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80121e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801221:	7c d9                	jl     8011fc <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801223:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801226:	8b 45 10             	mov    0x10(%ebp),%eax
  801229:	01 d0                	add    %edx,%eax
  80122b:	c6 00 00             	movb   $0x0,(%eax)
}
  80122e:	90                   	nop
  80122f:	c9                   	leave  
  801230:	c3                   	ret    

00801231 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801231:	55                   	push   %ebp
  801232:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801234:	8b 45 14             	mov    0x14(%ebp),%eax
  801237:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80123d:	8b 45 14             	mov    0x14(%ebp),%eax
  801240:	8b 00                	mov    (%eax),%eax
  801242:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801249:	8b 45 10             	mov    0x10(%ebp),%eax
  80124c:	01 d0                	add    %edx,%eax
  80124e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801254:	eb 0c                	jmp    801262 <strsplit+0x31>
			*string++ = 0;
  801256:	8b 45 08             	mov    0x8(%ebp),%eax
  801259:	8d 50 01             	lea    0x1(%eax),%edx
  80125c:	89 55 08             	mov    %edx,0x8(%ebp)
  80125f:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801262:	8b 45 08             	mov    0x8(%ebp),%eax
  801265:	8a 00                	mov    (%eax),%al
  801267:	84 c0                	test   %al,%al
  801269:	74 18                	je     801283 <strsplit+0x52>
  80126b:	8b 45 08             	mov    0x8(%ebp),%eax
  80126e:	8a 00                	mov    (%eax),%al
  801270:	0f be c0             	movsbl %al,%eax
  801273:	50                   	push   %eax
  801274:	ff 75 0c             	pushl  0xc(%ebp)
  801277:	e8 83 fa ff ff       	call   800cff <strchr>
  80127c:	83 c4 08             	add    $0x8,%esp
  80127f:	85 c0                	test   %eax,%eax
  801281:	75 d3                	jne    801256 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801283:	8b 45 08             	mov    0x8(%ebp),%eax
  801286:	8a 00                	mov    (%eax),%al
  801288:	84 c0                	test   %al,%al
  80128a:	74 5a                	je     8012e6 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80128c:	8b 45 14             	mov    0x14(%ebp),%eax
  80128f:	8b 00                	mov    (%eax),%eax
  801291:	83 f8 0f             	cmp    $0xf,%eax
  801294:	75 07                	jne    80129d <strsplit+0x6c>
		{
			return 0;
  801296:	b8 00 00 00 00       	mov    $0x0,%eax
  80129b:	eb 66                	jmp    801303 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80129d:	8b 45 14             	mov    0x14(%ebp),%eax
  8012a0:	8b 00                	mov    (%eax),%eax
  8012a2:	8d 48 01             	lea    0x1(%eax),%ecx
  8012a5:	8b 55 14             	mov    0x14(%ebp),%edx
  8012a8:	89 0a                	mov    %ecx,(%edx)
  8012aa:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8012b1:	8b 45 10             	mov    0x10(%ebp),%eax
  8012b4:	01 c2                	add    %eax,%edx
  8012b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b9:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8012bb:	eb 03                	jmp    8012c0 <strsplit+0x8f>
			string++;
  8012bd:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8012c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c3:	8a 00                	mov    (%eax),%al
  8012c5:	84 c0                	test   %al,%al
  8012c7:	74 8b                	je     801254 <strsplit+0x23>
  8012c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012cc:	8a 00                	mov    (%eax),%al
  8012ce:	0f be c0             	movsbl %al,%eax
  8012d1:	50                   	push   %eax
  8012d2:	ff 75 0c             	pushl  0xc(%ebp)
  8012d5:	e8 25 fa ff ff       	call   800cff <strchr>
  8012da:	83 c4 08             	add    $0x8,%esp
  8012dd:	85 c0                	test   %eax,%eax
  8012df:	74 dc                	je     8012bd <strsplit+0x8c>
			string++;
	}
  8012e1:	e9 6e ff ff ff       	jmp    801254 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8012e6:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8012e7:	8b 45 14             	mov    0x14(%ebp),%eax
  8012ea:	8b 00                	mov    (%eax),%eax
  8012ec:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8012f3:	8b 45 10             	mov    0x10(%ebp),%eax
  8012f6:	01 d0                	add    %edx,%eax
  8012f8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8012fe:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801303:	c9                   	leave  
  801304:	c3                   	ret    

00801305 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801305:	55                   	push   %ebp
  801306:	89 e5                	mov    %esp,%ebp
  801308:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80130b:	8b 45 08             	mov    0x8(%ebp),%eax
  80130e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801311:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801318:	eb 4a                	jmp    801364 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80131a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80131d:	8b 45 08             	mov    0x8(%ebp),%eax
  801320:	01 c2                	add    %eax,%edx
  801322:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801325:	8b 45 0c             	mov    0xc(%ebp),%eax
  801328:	01 c8                	add    %ecx,%eax
  80132a:	8a 00                	mov    (%eax),%al
  80132c:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80132e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801331:	8b 45 0c             	mov    0xc(%ebp),%eax
  801334:	01 d0                	add    %edx,%eax
  801336:	8a 00                	mov    (%eax),%al
  801338:	3c 40                	cmp    $0x40,%al
  80133a:	7e 25                	jle    801361 <str2lower+0x5c>
  80133c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80133f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801342:	01 d0                	add    %edx,%eax
  801344:	8a 00                	mov    (%eax),%al
  801346:	3c 5a                	cmp    $0x5a,%al
  801348:	7f 17                	jg     801361 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80134a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80134d:	8b 45 08             	mov    0x8(%ebp),%eax
  801350:	01 d0                	add    %edx,%eax
  801352:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801355:	8b 55 08             	mov    0x8(%ebp),%edx
  801358:	01 ca                	add    %ecx,%edx
  80135a:	8a 12                	mov    (%edx),%dl
  80135c:	83 c2 20             	add    $0x20,%edx
  80135f:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801361:	ff 45 fc             	incl   -0x4(%ebp)
  801364:	ff 75 0c             	pushl  0xc(%ebp)
  801367:	e8 01 f8 ff ff       	call   800b6d <strlen>
  80136c:	83 c4 04             	add    $0x4,%esp
  80136f:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801372:	7f a6                	jg     80131a <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801374:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801377:	c9                   	leave  
  801378:	c3                   	ret    

00801379 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801379:	55                   	push   %ebp
  80137a:	89 e5                	mov    %esp,%ebp
  80137c:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  80137f:	a1 08 40 80 00       	mov    0x804008,%eax
  801384:	85 c0                	test   %eax,%eax
  801386:	74 2d                	je     8013b5 <uheap_init+0x3c>
	{
		buddy_init();
  801388:	e8 bc 11 00 00       	call   802549 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  80138d:	e8 66 10 00 00       	call   8023f8 <sys_get_uheap_strategy>
  801392:	a3 48 40 90 00       	mov    %eax,0x904048
		uheapPageAllocStart = USER_HEAP_START;
  801397:	c7 05 20 41 90 00 00 	movl   $0x80000000,0x904120
  80139e:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  8013a1:	c7 05 4c 40 90 00 00 	movl   $0x80000000,0x90404c
  8013a8:	00 00 80 
		__firstTimeFlag = 0;
  8013ab:	c7 05 08 40 80 00 00 	movl   $0x0,0x804008
  8013b2:	00 00 00 
	}
}
  8013b5:	90                   	nop
  8013b6:	c9                   	leave  
  8013b7:	c3                   	ret    

008013b8 <create_buddy_space>:
/* BLOCK ALLOCATOR */
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space() {
  8013b8:	55                   	push   %ebp
  8013b9:	89 e5                	mov    %esp,%ebp
  8013bb:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	void* va = malloc(PAGE_SIZE);
  8013be:	83 ec 0c             	sub    $0xc,%esp
  8013c1:	68 00 10 00 00       	push   $0x1000
  8013c6:	e8 67 00 00 00       	call   801432 <malloc>
  8013cb:	83 c4 10             	add    $0x10,%esp
  8013ce:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va == NULL) return NULL;
  8013d1:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8013d5:	75 07                	jne    8013de <create_buddy_space+0x26>
  8013d7:	b8 00 00 00 00       	mov    $0x0,%eax
  8013dc:	eb 1f                	jmp    8013fd <create_buddy_space+0x45>
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  8013de:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013e1:	05 00 00 00 80       	add    $0x80000000,%eax
  8013e6:	c1 e8 0c             	shr    $0xc,%eax
  8013e9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[i]=AREA_BUDDY;
  8013ec:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8013ef:	c7 04 85 40 40 88 00 	movl   $0x3,0x884040(,%eax,4)
  8013f6:	03 00 00 00 
	return va;
  8013fa:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8013fd:	c9                   	leave  
  8013fe:	c3                   	ret    

008013ff <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va) {
  8013ff:	55                   	push   %ebp
  801400:	89 e5                	mov    %esp,%ebp
  801402:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801405:	8b 45 08             	mov    0x8(%ebp),%eax
  801408:	05 00 00 00 80       	add    $0x80000000,%eax
  80140d:	c1 e8 0c             	shr    $0xc,%eax
  801410:	89 45 f4             	mov    %eax,-0xc(%ebp)
	areaState[i] = AREA_USED;
  801413:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801416:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  80141d:	01 00 00 00 
	free(va);
  801421:	83 ec 0c             	sub    $0xc,%esp
  801424:	ff 75 08             	pushl  0x8(%ebp)
  801427:	e8 c2 01 00 00       	call   8015ee <free>
  80142c:	83 c4 10             	add    $0x10,%esp

}
  80142f:	90                   	nop
  801430:	c9                   	leave  
  801431:	c3                   	ret    

00801432 <malloc>:
/**************************************************/
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size) {
  801432:	55                   	push   %ebp
  801433:	89 e5                	mov    %esp,%ebp
  801435:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801438:	e8 3c ff ff ff       	call   801379 <uheap_init>
	if (size == 0) return NULL ;
  80143d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801441:	75 0a                	jne    80144d <malloc+0x1b>
  801443:	b8 00 00 00 00       	mov    $0x0,%eax
  801448:	e9 9f 01 00 00       	jmp    8015ec <malloc+0x1ba>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if (size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  80144d:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801454:	77 13                	ja     801469 <malloc+0x37>
  801456:	83 ec 0c             	sub    $0xc,%esp
  801459:	ff 75 08             	pushl  0x8(%ebp)
  80145c:	e8 a3 11 00 00       	call   802604 <alloc_block>
  801461:	83 c4 10             	add    $0x10,%esp
  801464:	e9 83 01 00 00       	jmp    8015ec <malloc+0x1ba>
	uint32 needed=ROUNDUP(size,PAGE_SIZE)/PAGE_SIZE;
  801469:	c7 45 e4 00 10 00 00 	movl   $0x1000,-0x1c(%ebp)
  801470:	8b 55 08             	mov    0x8(%ebp),%edx
  801473:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801476:	01 d0                	add    %edx,%eax
  801478:	48                   	dec    %eax
  801479:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80147c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80147f:	ba 00 00 00 00       	mov    $0x0,%edx
  801484:	f7 75 e4             	divl   -0x1c(%ebp)
  801487:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80148a:	29 d0                	sub    %edx,%eax
  80148c:	c1 e8 0c             	shr    $0xc,%eax
  80148f:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
  801492:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801497:	05 00 00 00 80       	add    $0x80000000,%eax
  80149c:	c1 e8 0c             	shr    $0xc,%eax
  80149f:	89 45 d8             	mov    %eax,-0x28(%ebp)
	uint32 start =NO_AREA;
  8014a2:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 worstIndex =NO_AREA;
  8014a9:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 worstSize =0;
  8014b0:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i =0;
  8014b7:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <usedPages) {
  8014be:	eb 64                	jmp    801524 <malloc+0xf2>
		if (areaState[i] ==AREA_FREE) {
  8014c0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8014c3:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8014ca:	83 f8 02             	cmp    $0x2,%eax
  8014cd:	75 48                	jne    801517 <malloc+0xe5>
			if (areaSize[i] ==needed) {
  8014cf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8014d2:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8014d9:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8014dc:	75 08                	jne    8014e6 <malloc+0xb4>
				start=i;
  8014de:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8014e1:	89 45 f4             	mov    %eax,-0xc(%ebp)
				break;}
  8014e4:	eb 46                	jmp    80152c <malloc+0xfa>

			if (areaSize[i] > needed && areaSize[i] > worstSize){
  8014e6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8014e9:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8014f0:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8014f3:	76 22                	jbe    801517 <malloc+0xe5>
  8014f5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8014f8:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8014ff:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801502:	76 13                	jbe    801517 <malloc+0xe5>
				worstIndex = i;
  801504:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801507:	89 45 f0             	mov    %eax,-0x10(%ebp)
				worstSize = areaSize[i];}
  80150a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80150d:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801514:	89 45 ec             	mov    %eax,-0x14(%ebp)
		}

		i += areaSize[i];}
  801517:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80151a:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801521:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
	uint32 start =NO_AREA;
	uint32 worstIndex =NO_AREA;
	uint32 worstSize =0;
	uint32 i =0;
	while (i <usedPages) {
  801524:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801527:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  80152a:	72 94                	jb     8014c0 <malloc+0x8e>
				worstSize = areaSize[i];}
		}

		i += areaSize[i];}

	if (start == NO_AREA && worstIndex != NO_AREA){
  80152c:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801530:	75 36                	jne    801568 <malloc+0x136>
  801532:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801536:	74 30                	je     801568 <malloc+0x136>
		start = worstIndex;
  801538:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80153b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[start+needed]=worstSize-needed;
  80153e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801541:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801544:	01 c2                	add    %eax,%edx
  801546:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801549:	2b 45 dc             	sub    -0x24(%ebp),%eax
  80154c:	89 04 95 40 40 80 00 	mov    %eax,0x804040(,%edx,4)
		areaState[start+needed]=AREA_FREE;}
  801553:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801556:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801559:	01 d0                	add    %edx,%eax
  80155b:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801562:	02 00 00 00 
  801566:	eb 43                	jmp    8015ab <malloc+0x179>

	else if (start ==NO_AREA){
  801568:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  80156c:	75 3d                	jne    8015ab <malloc+0x179>
		uint32 pagesLeft=(USER_HEAP_MAX -uheapPageAllocBreak)/PAGE_SIZE;
  80156e:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801573:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801578:	29 c2                	sub    %eax,%edx
  80157a:	89 d0                	mov    %edx,%eax
  80157c:	c1 e8 0c             	shr    $0xc,%eax
  80157f:	89 45 d4             	mov    %eax,-0x2c(%ebp)

		if (needed >pagesLeft)return NULL;
  801582:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801585:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801588:	76 07                	jbe    801591 <malloc+0x15f>
  80158a:	b8 00 00 00 00       	mov    $0x0,%eax
  80158f:	eb 5b                	jmp    8015ec <malloc+0x1ba>

		start=usedPages;
  801591:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801594:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak +=(needed * PAGE_SIZE);}
  801597:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80159a:	c1 e0 0c             	shl    $0xc,%eax
  80159d:	89 c2                	mov    %eax,%edx
  80159f:	a1 4c 40 90 00       	mov    0x90404c,%eax
  8015a4:	01 d0                	add    %edx,%eax
  8015a6:	a3 4c 40 90 00       	mov    %eax,0x90404c

	areaSize[start]= needed;
  8015ab:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8015ae:	8b 55 dc             	mov    -0x24(%ebp),%edx
  8015b1:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	areaState[start]= AREA_USED;
  8015b8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8015bb:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  8015c2:	01 00 00 00 
	uint32 va= USER_HEAP_START+start*PAGE_SIZE;
  8015c6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8015c9:	05 00 00 08 00       	add    $0x80000,%eax
  8015ce:	c1 e0 0c             	shl    $0xc,%eax
  8015d1:	89 45 d0             	mov    %eax,-0x30(%ebp)
	sys_allocate_user_mem(va, needed * PAGE_SIZE);
  8015d4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8015d7:	c1 e0 0c             	shl    $0xc,%eax
  8015da:	83 ec 08             	sub    $0x8,%esp
  8015dd:	50                   	push   %eax
  8015de:	ff 75 d0             	pushl  -0x30(%ebp)
  8015e1:	e8 47 0f 00 00       	call   80252d <sys_allocate_user_mem>
  8015e6:	83 c4 10             	add    $0x10,%esp
	return (void*)va;
  8015e9:	8b 45 d0             	mov    -0x30(%ebp),%eax
}
  8015ec:	c9                   	leave  
  8015ed:	c3                   	ret    

008015ee <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address) {
  8015ee:	55                   	push   %ebp
  8015ef:	89 e5                	mov    %esp,%ebp
  8015f1:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  8015f4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8015f8:	0f 84 ea 01 00 00    	je     8017e8 <free+0x1fa>

	uint32 va=(uint32)virtual_address;
  8015fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801601:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va< USER_HEAP_START || va>=uheapPageAllocBreak) panic("free = invalid address");
  801604:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801607:	85 c0                	test   %eax,%eax
  801609:	79 0a                	jns    801615 <free+0x27>
  80160b:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801610:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  801613:	72 17                	jb     80162c <free+0x3e>
  801615:	83 ec 04             	sub    $0x4,%esp
  801618:	68 28 38 80 00       	push   $0x803828
  80161d:	68 86 00 00 00       	push   $0x86
  801622:	68 3f 38 80 00       	push   $0x80383f
  801627:	e8 7c 17 00 00       	call   802da8 <_panic>

	uint32 index = (ROUNDDOWN(va,PAGE_SIZE) -USER_HEAP_START)/PAGE_SIZE;
  80162c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80162f:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801632:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801635:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80163a:	05 00 00 00 80       	add    $0x80000000,%eax
  80163f:	c1 e8 0c             	shr    $0xc,%eax
  801642:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (areaState[index] == AREA_BUDDY){
  801645:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801648:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  80164f:	83 f8 03             	cmp    $0x3,%eax
  801652:	75 13                	jne    801667 <free+0x79>
		free_block(virtual_address);
  801654:	83 ec 0c             	sub    $0xc,%esp
  801657:	ff 75 08             	pushl  0x8(%ebp)
  80165a:	e8 0b 13 00 00       	call   80296a <free_block>
  80165f:	83 c4 10             	add    $0x10,%esp
		return;}
  801662:	e9 82 01 00 00       	jmp    8017e9 <free+0x1fb>

	if (va % PAGE_SIZE != 0 || areaState[index] !=AREA_USED) panic("free = invalid address");
  801667:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80166a:	25 ff 0f 00 00       	and    $0xfff,%eax
  80166f:	85 c0                	test   %eax,%eax
  801671:	75 0f                	jne    801682 <free+0x94>
  801673:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801676:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  80167d:	83 f8 01             	cmp    $0x1,%eax
  801680:	74 17                	je     801699 <free+0xab>
  801682:	83 ec 04             	sub    $0x4,%esp
  801685:	68 28 38 80 00       	push   $0x803828
  80168a:	68 8e 00 00 00       	push   $0x8e
  80168f:	68 3f 38 80 00       	push   $0x80383f
  801694:	e8 0f 17 00 00       	call   802da8 <_panic>

	uint32 n =areaSize[index];
  801699:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80169c:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8016a3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	sys_free_user_mem(va,n * PAGE_SIZE);
  8016a6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8016a9:	c1 e0 0c             	shl    $0xc,%eax
  8016ac:	83 ec 08             	sub    $0x8,%esp
  8016af:	50                   	push   %eax
  8016b0:	ff 75 e4             	pushl  -0x1c(%ebp)
  8016b3:	e8 59 0e 00 00       	call   802511 <sys_free_user_mem>
  8016b8:	83 c4 10             	add    $0x10,%esp
	areaState[index]= AREA_FREE;
  8016bb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8016be:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  8016c5:	02 00 00 00 
	uint32 usedPages= (uheapPageAllocBreak -USER_HEAP_START)/PAGE_SIZE;
  8016c9:	a1 4c 40 90 00       	mov    0x90404c,%eax
  8016ce:	05 00 00 00 80       	add    $0x80000000,%eax
  8016d3:	c1 e8 0c             	shr    $0xc,%eax
  8016d6:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 next =index+n;
  8016d9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8016dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8016df:	01 d0                	add    %edx,%eax
  8016e1:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if (next<usedPages && areaState[next]==AREA_FREE){
  8016e4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8016e7:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8016ea:	73 45                	jae    801731 <free+0x143>
  8016ec:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8016ef:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8016f6:	83 f8 02             	cmp    $0x2,%eax
  8016f9:	75 36                	jne    801731 <free+0x143>
		n +=areaSize[next];
  8016fb:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8016fe:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801705:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[next] =0;
  801708:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80170b:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801712:	00 00 00 00 
		areaState[next] =AREA_NONE;
  801716:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801719:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801720:	00 00 00 00 
		areaSize[index] =n;}
  801724:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801727:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80172a:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)

	uint32 prev =NO_AREA;
  801731:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 i =0;
  801738:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <index){
  80173f:	eb 13                	jmp    801754 <free+0x166>
		prev =i;
  801741:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801744:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i +=areaSize[i];
  801747:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80174a:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801751:	01 45 e8             	add    %eax,-0x18(%ebp)
		areaState[next] =AREA_NONE;
		areaSize[index] =n;}

	uint32 prev =NO_AREA;
	uint32 i =0;
	while (i <index){
  801754:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801757:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80175a:	72 e5                	jb     801741 <free+0x153>
		prev =i;
		i +=areaSize[i];
	}
	if (prev!= NO_AREA && areaState[prev]==AREA_FREE){
  80175c:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  801760:	74 4b                	je     8017ad <free+0x1bf>
  801762:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801765:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  80176c:	83 f8 02             	cmp    $0x2,%eax
  80176f:	75 3c                	jne    8017ad <free+0x1bf>
		n +=areaSize[prev];
  801771:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801774:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  80177b:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[index] =0;
  80177e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801781:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801788:	00 00 00 00 
		areaState[index] =AREA_NONE;
  80178c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80178f:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801796:	00 00 00 00 
		areaSize[prev] =n;
  80179a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80179d:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8017a0:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
		index = prev;}
  8017a7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8017aa:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (index +n == usedPages) {
  8017ad:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8017b0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017b3:	01 d0                	add    %edx,%eax
  8017b5:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8017b8:	75 2f                	jne    8017e9 <free+0x1fb>
		areaSize[index] =0;
  8017ba:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017bd:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  8017c4:	00 00 00 00 
		areaState[index] =AREA_NONE;
  8017c8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017cb:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  8017d2:	00 00 00 00 
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}
  8017d6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017d9:	05 00 00 08 00       	add    $0x80000,%eax
  8017de:	c1 e0 0c             	shl    $0xc,%eax
  8017e1:	a3 4c 40 90 00       	mov    %eax,0x90404c
  8017e6:	eb 01                	jmp    8017e9 <free+0x1fb>
void free(void* virtual_address) {
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  8017e8:	90                   	nop
	if (index +n == usedPages) {
		areaSize[index] =0;
		areaState[index] =AREA_NONE;
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}

}
  8017e9:	c9                   	leave  
  8017ea:	c3                   	ret    

008017eb <smalloc>:
//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable) {
  8017eb:	55                   	push   %ebp
  8017ec:	89 e5                	mov    %esp,%ebp
  8017ee:	83 ec 58             	sub    $0x58,%esp
  8017f1:	8b 45 10             	mov    0x10(%ebp),%eax
  8017f4:	88 45 b4             	mov    %al,-0x4c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8017f7:	e8 7d fb ff ff       	call   801379 <uheap_init>
	if (size == 0) return NULL ;
  8017fc:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801800:	75 0a                	jne    80180c <smalloc+0x21>
  801802:	b8 00 00 00 00       	mov    $0x0,%eax
  801807:	e9 e4 02 00 00       	jmp    801af0 <smalloc+0x305>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	//panic("smalloc() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  80180c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801810:	75 0a                	jne    80181c <smalloc+0x31>
  801812:	b8 00 00 00 00       	mov    $0x0,%eax
  801817:	e9 d4 02 00 00       	jmp    801af0 <smalloc+0x305>
	uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  80181c:	c7 45 d8 00 10 00 00 	movl   $0x1000,-0x28(%ebp)
  801823:	8b 55 0c             	mov    0xc(%ebp),%edx
  801826:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801829:	01 d0                	add    %edx,%eax
  80182b:	48                   	dec    %eax
  80182c:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  80182f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801832:	ba 00 00 00 00       	mov    $0x0,%edx
  801837:	f7 75 d8             	divl   -0x28(%ebp)
  80183a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80183d:	29 d0                	sub    %edx,%eax
  80183f:	c1 e8 0c             	shr    $0xc,%eax
  801842:	89 45 d0             	mov    %eax,-0x30(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801845:	a1 4c 40 90 00       	mov    0x90404c,%eax
  80184a:	05 00 00 00 80       	add    $0x80000000,%eax
  80184f:	c1 e8 0c             	shr    $0xc,%eax
  801852:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 bgin = NO_AREA;
  801855:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  80185c:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gSize = 0;
  801863:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  80186a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < uPag) {
  801871:	eb 64                	jmp    8018d7 <smalloc+0xec>
		if (areaState[i] == AREA_FREE) {
  801873:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801876:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  80187d:	83 f8 02             	cmp    $0x2,%eax
  801880:	75 48                	jne    8018ca <smalloc+0xdf>
		if (areaSize[i] == need){
  801882:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801885:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  80188c:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  80188f:	75 08                	jne    801899 <smalloc+0xae>
		 bgin = i;
  801891:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801894:	89 45 f4             	mov    %eax,-0xc(%ebp)
		 break;}
  801897:	eb 46                	jmp    8018df <smalloc+0xf4>
		if (areaSize[i] > need&&areaSize[i]> gSize){
  801899:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80189c:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8018a3:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  8018a6:	76 22                	jbe    8018ca <smalloc+0xdf>
  8018a8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8018ab:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8018b2:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8018b5:	76 13                	jbe    8018ca <smalloc+0xdf>
				gindex=i;
  8018b7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8018ba:	89 45 f0             	mov    %eax,-0x10(%ebp)
				gSize=areaSize[i];}  }
  8018bd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8018c0:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8018c7:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i];}
  8018ca:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8018cd:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8018d4:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gSize = 0;
	uint32 i = 0;
	while (i < uPag) {
  8018d7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8018da:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8018dd:	72 94                	jb     801873 <smalloc+0x88>
		 break;}
		if (areaSize[i] > need&&areaSize[i]> gSize){
				gindex=i;
				gSize=areaSize[i];}  }
		i += areaSize[i];}
	if(bgin == NO_AREA && gindex != NO_AREA) {
  8018df:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8018e3:	75 36                	jne    80191b <smalloc+0x130>
  8018e5:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  8018e9:	74 30                	je     80191b <smalloc+0x130>
		bgin = gindex;
  8018eb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018ee:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[bgin + need] = gSize - need;
  8018f1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8018f4:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8018f7:	01 c2                	add    %eax,%edx
  8018f9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8018fc:	2b 45 d0             	sub    -0x30(%ebp),%eax
  8018ff:	89 04 95 40 40 80 00 	mov    %eax,0x804040(,%edx,4)
		areaState[bgin + need] = AREA_FREE; }
  801906:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801909:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80190c:	01 d0                	add    %edx,%eax
  80190e:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801915:	02 00 00 00 
  801919:	eb 46                	jmp    801961 <smalloc+0x176>
	else if (bgin==NO_AREA) {
  80191b:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  80191f:	75 40                	jne    801961 <smalloc+0x176>
	uint32 pagl = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  801921:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801926:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  80192b:	29 c2                	sub    %eax,%edx
  80192d:	89 d0                	mov    %edx,%eax
  80192f:	c1 e8 0c             	shr    $0xc,%eax
  801932:	89 45 c8             	mov    %eax,-0x38(%ebp)
	if (need> pagl)return NULL;
  801935:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801938:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  80193b:	76 0a                	jbe    801947 <smalloc+0x15c>
  80193d:	b8 00 00 00 00       	mov    $0x0,%eax
  801942:	e9 a9 01 00 00       	jmp    801af0 <smalloc+0x305>
	bgin = uPag;
  801947:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80194a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	uheapPageAllocBreak +=need * PAGE_SIZE;
  80194d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801950:	c1 e0 0c             	shl    $0xc,%eax
  801953:	89 c2                	mov    %eax,%edx
  801955:	a1 4c 40 90 00       	mov    0x90404c,%eax
  80195a:	01 d0                	add    %edx,%eax
  80195c:	a3 4c 40 90 00       	mov    %eax,0x90404c
}
	areaSize[bgin]=need;
  801961:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801964:	8b 55 d0             	mov    -0x30(%ebp),%edx
  801967:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	areaState[bgin]=AREA_USED;
  80196e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801971:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  801978:	01 00 00 00 
	uint32 address=USER_HEAP_START + bgin * PAGE_SIZE;
  80197c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80197f:	05 00 00 08 00       	add    $0x80000,%eax
  801984:	c1 e0 0c             	shl    $0xc,%eax
  801987:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	int32 id=sys_create_shared_object(sharedVarName, size, isWritable, (void*)address);
  80198a:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80198d:	0f b6 45 b4          	movzbl -0x4c(%ebp),%eax
  801991:	52                   	push   %edx
  801992:	50                   	push   %eax
  801993:	ff 75 0c             	pushl  0xc(%ebp)
  801996:	ff 75 08             	pushl  0x8(%ebp)
  801999:	e8 2f 08 00 00       	call   8021cd <sys_create_shared_object>
  80199e:	83 c4 10             	add    $0x10,%esp
  8019a1:	89 45 c0             	mov    %eax,-0x40(%ebp)
	if (id < 0){
  8019a4:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  8019a8:	0f 89 3f 01 00 00    	jns    801aed <smalloc+0x302>
		 uint32 n= areaSize[bgin];
  8019ae:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019b1:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8019b8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		 areaState[bgin] = AREA_FREE;
  8019bb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019be:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  8019c5:	02 00 00 00 
		 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  8019c9:	a1 4c 40 90 00       	mov    0x90404c,%eax
  8019ce:	05 00 00 00 80       	add    $0x80000000,%eax
  8019d3:	c1 e8 0c             	shr    $0xc,%eax
  8019d6:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 next = bgin + n;
  8019d9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8019dc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8019df:	01 d0                	add    %edx,%eax
  8019e1:	89 45 bc             	mov    %eax,-0x44(%ebp)
			if(next < uPag && areaState[next] == AREA_FREE) {
  8019e4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8019e7:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8019ea:	73 45                	jae    801a31 <smalloc+0x246>
  8019ec:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8019ef:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8019f6:	83 f8 02             	cmp    $0x2,%eax
  8019f9:	75 36                	jne    801a31 <smalloc+0x246>
				n +=areaSize[next];
  8019fb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8019fe:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801a05:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[next] = 0;
  801a08:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801a0b:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801a12:	00 00 00 00 
				areaState[next] = AREA_NONE;
  801a16:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801a19:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801a20:	00 00 00 00 
                areaSize[bgin] = n; }
  801a24:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a27:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801a2a:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
			    uint32 pre = NO_AREA;
  801a31:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			    uint32 scann = 0;
  801a38:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
			 while (scann < bgin)  {
  801a3f:	eb 13                	jmp    801a54 <smalloc+0x269>
				pre = scann;
  801a41:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801a44:	89 45 e0             	mov    %eax,-0x20(%ebp)
				scann +=areaSize[scann];}
  801a47:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801a4a:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801a51:	01 45 dc             	add    %eax,-0x24(%ebp)
				areaSize[next] = 0;
				areaState[next] = AREA_NONE;
                areaSize[bgin] = n; }
			    uint32 pre = NO_AREA;
			    uint32 scann = 0;
			 while (scann < bgin)  {
  801a54:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801a57:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801a5a:	72 e5                	jb     801a41 <smalloc+0x256>
				pre = scann;
				scann +=areaSize[scann];}
			if (pre!=NO_AREA && areaState[pre]==AREA_FREE){
  801a5c:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  801a60:	74 4b                	je     801aad <smalloc+0x2c2>
  801a62:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a65:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801a6c:	83 f8 02             	cmp    $0x2,%eax
  801a6f:	75 3c                	jne    801aad <smalloc+0x2c2>
				n+=areaSize[pre];
  801a71:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a74:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801a7b:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[bgin] = 0;
  801a7e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a81:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801a88:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  801a8c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a8f:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801a96:	00 00 00 00 
				areaSize[pre] = n;
  801a9a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a9d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801aa0:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
				bgin = pre;
  801aa7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801aaa:	89 45 f4             	mov    %eax,-0xc(%ebp)
			}
		if(bgin+n==uPag){
  801aad:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801ab0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801ab3:	01 d0                	add    %edx,%eax
  801ab5:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801ab8:	75 2c                	jne    801ae6 <smalloc+0x2fb>
				areaSize[bgin]= 0;
  801aba:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801abd:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801ac4:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  801ac8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801acb:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801ad2:	00 00 00 00 
				uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  801ad6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ad9:	05 00 00 08 00       	add    $0x80000,%eax
  801ade:	c1 e0 0c             	shl    $0xc,%eax
  801ae1:	a3 4c 40 90 00       	mov    %eax,0x90404c
			return NULL; }
  801ae6:	b8 00 00 00 00       	mov    $0x0,%eax
  801aeb:	eb 03                	jmp    801af0 <smalloc+0x305>
	return (void*)address;
  801aed:	8b 45 c4             	mov    -0x3c(%ebp),%eax
 }
  801af0:	c9                   	leave  
  801af1:	c3                   	ret    

00801af2 <sget>:
//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName) {
  801af2:	55                   	push   %ebp
  801af3:	89 e5                	mov    %esp,%ebp
  801af5:	83 ec 58             	sub    $0x58,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801af8:	e8 7c f8 ff ff       	call   801379 <uheap_init>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	//panic("sget() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  801afd:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801b01:	75 0a                	jne    801b0d <sget+0x1b>
  801b03:	b8 00 00 00 00       	mov    $0x0,%eax
  801b08:	e9 08 03 00 00       	jmp    801e15 <sget+0x323>
	int size = 0;
  801b0d:	c7 45 b4 00 00 00 00 	movl   $0x0,-0x4c(%ebp)
	int32 objid = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801b14:	8b 45 08             	mov    0x8(%ebp),%eax
  801b17:	83 ec 04             	sub    $0x4,%esp
  801b1a:	8d 55 b4             	lea    -0x4c(%ebp),%edx
  801b1d:	52                   	push   %edx
  801b1e:	ff 75 0c             	pushl  0xc(%ebp)
  801b21:	50                   	push   %eax
  801b22:	e8 d0 06 00 00       	call   8021f7 <sys_get_share_info>
  801b27:	83 c4 10             	add    $0x10,%esp
  801b2a:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(objid < 0 || size <= 0) return NULL;
  801b2d:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  801b31:	78 07                	js     801b3a <sget+0x48>
  801b33:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  801b36:	85 c0                	test   %eax,%eax
  801b38:	7f 0a                	jg     801b44 <sget+0x52>
  801b3a:	b8 00 00 00 00       	mov    $0x0,%eax
  801b3f:	e9 d1 02 00 00       	jmp    801e15 <sget+0x323>
	uint32 need = ROUNDUP((uint32)size, PAGE_SIZE) / PAGE_SIZE;
  801b44:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  801b4b:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  801b4e:	89 c2                	mov    %eax,%edx
  801b50:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801b53:	01 d0                	add    %edx,%eax
  801b55:	48                   	dec    %eax
  801b56:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801b59:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801b5c:	ba 00 00 00 00       	mov    $0x0,%edx
  801b61:	f7 75 d4             	divl   -0x2c(%ebp)
  801b64:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801b67:	29 d0                	sub    %edx,%eax
  801b69:	c1 e8 0c             	shr    $0xc,%eax
  801b6c:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801b6f:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801b74:	05 00 00 00 80       	add    $0x80000000,%eax
  801b79:	c1 e8 0c             	shr    $0xc,%eax
  801b7c:	89 45 c8             	mov    %eax,-0x38(%ebp)
	uint32 bgin = NO_AREA;
  801b7f:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  801b86:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gsize = 0;
  801b8d:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  801b94:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < usPag) {
  801b9b:	eb 64                	jmp    801c01 <sget+0x10f>
		if (areaState[i]==AREA_FREE) {
  801b9d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ba0:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801ba7:	83 f8 02             	cmp    $0x2,%eax
  801baa:	75 48                	jne    801bf4 <sget+0x102>
		if (areaSize[i]==need) {
  801bac:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801baf:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801bb6:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801bb9:	75 08                	jne    801bc3 <sget+0xd1>
			bgin =i;
  801bbb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801bbe:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;}
  801bc1:	eb 46                	jmp    801c09 <sget+0x117>
		if(areaSize[i] > need && areaSize[i] > gsize)  {
  801bc3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801bc6:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801bcd:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801bd0:	76 22                	jbe    801bf4 <sget+0x102>
  801bd2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801bd5:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801bdc:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801bdf:	76 13                	jbe    801bf4 <sget+0x102>
			gindex = i;
  801be1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801be4:	89 45 f0             	mov    %eax,-0x10(%ebp)
			gsize = areaSize[i];}  }
  801be7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801bea:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801bf1:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i]; }
  801bf4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801bf7:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801bfe:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gsize = 0;
	uint32 i = 0;
	while (i < usPag) {
  801c01:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c04:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801c07:	72 94                	jb     801b9d <sget+0xab>
			break;}
		if(areaSize[i] > need && areaSize[i] > gsize)  {
			gindex = i;
			gsize = areaSize[i];}  }
		i += areaSize[i]; }
	if (bgin == NO_AREA && gindex != NO_AREA) {
  801c09:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801c0d:	75 36                	jne    801c45 <sget+0x153>
  801c0f:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801c13:	74 30                	je     801c45 <sget+0x153>
	 bgin = gindex;
  801c15:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c18:	89 45 f4             	mov    %eax,-0xc(%ebp)
	 areaSize[bgin + need] = gsize - need;
  801c1b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c1e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801c21:	01 c2                	add    %eax,%edx
  801c23:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c26:	2b 45 cc             	sub    -0x34(%ebp),%eax
  801c29:	89 04 95 40 40 80 00 	mov    %eax,0x804040(,%edx,4)
	 areaState[bgin + need] = AREA_FREE;} else if(bgin== NO_AREA) {
  801c30:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c33:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801c36:	01 d0                	add    %edx,%eax
  801c38:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801c3f:	02 00 00 00 
  801c43:	eb 46                	jmp    801c8b <sget+0x199>
  801c45:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801c49:	75 40                	jne    801c8b <sget+0x199>
		uint32 pagL = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  801c4b:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801c50:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801c55:	29 c2                	sub    %eax,%edx
  801c57:	89 d0                	mov    %edx,%eax
  801c59:	c1 e8 0c             	shr    $0xc,%eax
  801c5c:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		if (need > pagL)return NULL;
  801c5f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801c62:	3b 45 c4             	cmp    -0x3c(%ebp),%eax
  801c65:	76 0a                	jbe    801c71 <sget+0x17f>
  801c67:	b8 00 00 00 00       	mov    $0x0,%eax
  801c6c:	e9 a4 01 00 00       	jmp    801e15 <sget+0x323>
		bgin = usPag;
  801c71:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801c74:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak += need * PAGE_SIZE;
  801c77:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801c7a:	c1 e0 0c             	shl    $0xc,%eax
  801c7d:	89 c2                	mov    %eax,%edx
  801c7f:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801c84:	01 d0                	add    %edx,%eax
  801c86:	a3 4c 40 90 00       	mov    %eax,0x90404c
	}
	areaSize[bgin] = need;
  801c8b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c8e:	8b 55 cc             	mov    -0x34(%ebp),%edx
  801c91:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	areaState[bgin] = AREA_USED;
  801c98:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c9b:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  801ca2:	01 00 00 00 
	uint32 address = USER_HEAP_START + bgin * PAGE_SIZE;
  801ca6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ca9:	05 00 00 08 00       	add    $0x80000,%eax
  801cae:	c1 e0 0c             	shl    $0xc,%eax
  801cb1:	89 45 c0             	mov    %eax,-0x40(%ebp)
	int stat = sys_get_shared_object(objid, (void*)address);
  801cb4:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801cb7:	83 ec 08             	sub    $0x8,%esp
  801cba:	50                   	push   %eax
  801cbb:	ff 75 d8             	pushl  -0x28(%ebp)
  801cbe:	e8 52 05 00 00       	call   802215 <sys_get_shared_object>
  801cc3:	83 c4 10             	add    $0x10,%esp
  801cc6:	89 45 bc             	mov    %eax,-0x44(%ebp)
	if(stat< 0){
  801cc9:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  801ccd:	0f 89 3f 01 00 00    	jns    801e12 <sget+0x320>
		uint32 n = areaSize[bgin];
  801cd3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cd6:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801cdd:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		areaState[bgin]=AREA_FREE;
  801ce0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ce3:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801cea:	02 00 00 00 
		usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801cee:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801cf3:	05 00 00 00 80       	add    $0x80000000,%eax
  801cf8:	c1 e8 0c             	shr    $0xc,%eax
  801cfb:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 next = bgin+ n;
  801cfe:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801d01:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801d04:	01 d0                	add    %edx,%eax
  801d06:	89 45 b8             	mov    %eax,-0x48(%ebp)
		if (next < usPag && areaState[next] == AREA_FREE) {
  801d09:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801d0c:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801d0f:	73 45                	jae    801d56 <sget+0x264>
  801d11:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801d14:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801d1b:	83 f8 02             	cmp    $0x2,%eax
  801d1e:	75 36                	jne    801d56 <sget+0x264>
		n += areaSize[next];
  801d20:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801d23:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801d2a:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[next] = 0;
  801d2d:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801d30:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801d37:	00 00 00 00 
			areaState[next] = AREA_NONE;
  801d3b:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801d3e:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801d45:	00 00 00 00 
			areaSize[bgin] = n;}
  801d49:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d4c:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801d4f:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
		uint32 pre = NO_AREA;
  801d56:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		uint32 scann = 0;
  801d5d:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
		while (scann < bgin){
  801d64:	eb 13                	jmp    801d79 <sget+0x287>
			 pre=scann;
  801d66:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801d69:	89 45 e0             	mov    %eax,-0x20(%ebp)
			scann+=areaSize[scann];
  801d6c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801d6f:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801d76:	01 45 dc             	add    %eax,-0x24(%ebp)
			areaSize[next] = 0;
			areaState[next] = AREA_NONE;
			areaSize[bgin] = n;}
		uint32 pre = NO_AREA;
		uint32 scann = 0;
		while (scann < bgin){
  801d79:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801d7c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801d7f:	72 e5                	jb     801d66 <sget+0x274>
			 pre=scann;
			scann+=areaSize[scann];
		}
		if (pre != NO_AREA && areaState[pre] == AREA_FREE) {
  801d81:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  801d85:	74 4b                	je     801dd2 <sget+0x2e0>
  801d87:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d8a:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801d91:	83 f8 02             	cmp    $0x2,%eax
  801d94:	75 3c                	jne    801dd2 <sget+0x2e0>
			n += areaSize[pre];
  801d96:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d99:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801da0:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[bgin]=0;
  801da3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801da6:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801dad:	00 00 00 00 
			areaState[bgin]= AREA_NONE;
  801db1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801db4:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801dbb:	00 00 00 00 
			areaSize[pre]=n;
  801dbf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801dc2:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801dc5:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
			bgin = pre;}
  801dcc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801dcf:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if(bgin + n==usPag) {
  801dd2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801dd5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801dd8:	01 d0                	add    %edx,%eax
  801dda:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801ddd:	75 2c                	jne    801e0b <sget+0x319>
			areaSize[bgin] = 0;
  801ddf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801de2:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801de9:	00 00 00 00 
			areaState[bgin] = AREA_NONE;
  801ded:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801df0:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801df7:	00 00 00 00 
			uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  801dfb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801dfe:	05 00 00 08 00       	add    $0x80000,%eax
  801e03:	c1 e0 0c             	shl    $0xc,%eax
  801e06:	a3 4c 40 90 00       	mov    %eax,0x90404c
		return NULL;
  801e0b:	b8 00 00 00 00       	mov    $0x0,%eax
  801e10:	eb 03                	jmp    801e15 <sget+0x323>
	}
	    return (void*)address;
  801e12:	8b 45 c0             	mov    -0x40(%ebp),%eax
}
  801e15:	c9                   	leave  
  801e16:	c3                   	ret    

00801e17 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801e17:	55                   	push   %ebp
  801e18:	89 e5                	mov    %esp,%ebp
  801e1a:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801e1d:	8b 45 08             	mov    0x8(%ebp),%eax
  801e20:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va < USER_HEAP_START || va >= uheapPageAllocBreak || va % PAGE_SIZE != 0) panic("sfree = invalid address");
  801e23:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801e26:	85 c0                	test   %eax,%eax
  801e28:	79 16                	jns    801e40 <sfree+0x29>
  801e2a:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801e2f:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  801e32:	73 0c                	jae    801e40 <sfree+0x29>
  801e34:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801e37:	25 ff 0f 00 00       	and    $0xfff,%eax
  801e3c:	85 c0                	test   %eax,%eax
  801e3e:	74 17                	je     801e57 <sfree+0x40>
  801e40:	83 ec 04             	sub    $0x4,%esp
  801e43:	68 4b 38 80 00       	push   $0x80384b
  801e48:	68 4e 01 00 00       	push   $0x14e
  801e4d:	68 3f 38 80 00       	push   $0x80383f
  801e52:	e8 51 0f 00 00       	call   802da8 <_panic>
	uint32 start = (va - USER_HEAP_START) / PAGE_SIZE;
  801e57:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801e5a:	05 00 00 00 80       	add    $0x80000000,%eax
  801e5f:	c1 e8 0c             	shr    $0xc,%eax
  801e62:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (areaState[start] != AREA_USED) panic("sfree = invalid address");
  801e65:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e68:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801e6f:	83 f8 01             	cmp    $0x1,%eax
  801e72:	74 17                	je     801e8b <sfree+0x74>
  801e74:	83 ec 04             	sub    $0x4,%esp
  801e77:	68 4b 38 80 00       	push   $0x80384b
  801e7c:	68 50 01 00 00       	push   $0x150
  801e81:	68 3f 38 80 00       	push   $0x80383f
  801e86:	e8 1d 0f 00 00       	call   802da8 <_panic>
	sys_delete_shared_object(0, virtual_address);
  801e8b:	83 ec 08             	sub    $0x8,%esp
  801e8e:	ff 75 08             	pushl  0x8(%ebp)
  801e91:	6a 00                	push   $0x0
  801e93:	e8 9a 03 00 00       	call   802232 <sys_delete_shared_object>
  801e98:	83 c4 10             	add    $0x10,%esp
	uint32 n = areaSize[start];
  801e9b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e9e:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801ea5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[start] = AREA_FREE;
  801ea8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801eab:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801eb2:	02 00 00 00 
	uint32 usedPages = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801eb6:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801ebb:	05 00 00 00 80       	add    $0x80000000,%eax
  801ec0:	c1 e8 0c             	shr    $0xc,%eax
  801ec3:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 next = start + n;
  801ec6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801ec9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ecc:	01 d0                	add    %edx,%eax
  801ece:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (next < usedPages && areaState[next] == AREA_FREE) {
  801ed1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801ed4:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801ed7:	73 45                	jae    801f1e <sfree+0x107>
  801ed9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801edc:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801ee3:	83 f8 02             	cmp    $0x2,%eax
  801ee6:	75 36                	jne    801f1e <sfree+0x107>
			n += areaSize[next];
  801ee8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801eeb:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801ef2:	01 45 f0             	add    %eax,-0x10(%ebp)
			areaSize[next] = 0;
  801ef5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801ef8:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801eff:	00 00 00 00 
			areaState[next] = AREA_NONE;
  801f03:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f06:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801f0d:	00 00 00 00 
			areaSize[start] = n;
  801f11:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f14:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801f17:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	}
	uint32 prev = NO_AREA;
  801f1e:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 k = 0;
  801f25:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (k < start) {
  801f2c:	eb 13                	jmp    801f41 <sfree+0x12a>
		prev = k;
  801f2e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f31:	89 45 ec             	mov    %eax,-0x14(%ebp)
		k += areaSize[k];
  801f34:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f37:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801f3e:	01 45 e8             	add    %eax,-0x18(%ebp)
			areaState[next] = AREA_NONE;
			areaSize[start] = n;
	}
	uint32 prev = NO_AREA;
	uint32 k = 0;
	while (k < start) {
  801f41:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f44:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801f47:	72 e5                	jb     801f2e <sfree+0x117>
		prev = k;
		k += areaSize[k];
	}
	if (prev != NO_AREA && areaState[prev] == AREA_FREE) {
  801f49:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  801f4d:	74 4b                	je     801f9a <sfree+0x183>
  801f4f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f52:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801f59:	83 f8 02             	cmp    $0x2,%eax
  801f5c:	75 3c                	jne    801f9a <sfree+0x183>
		n += areaSize[prev];
  801f5e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f61:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801f68:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[start] = 0;
  801f6b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f6e:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801f75:	00 00 00 00 
		areaState[start] = AREA_NONE;
  801f79:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f7c:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801f83:	00 00 00 00 
		areaSize[prev] = n;
  801f87:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f8a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801f8d:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
		start = prev;
  801f94:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f97:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}
	if (start + n == usedPages) {
  801f9a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801f9d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fa0:	01 d0                	add    %edx,%eax
  801fa2:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801fa5:	75 2c                	jne    801fd3 <sfree+0x1bc>
		areaSize[start] = 0;
  801fa7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801faa:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801fb1:	00 00 00 00 
		areaState[start] = AREA_NONE;
  801fb5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fb8:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801fbf:	00 00 00 00 
		uheapPageAllocBreak = USER_HEAP_START + start * PAGE_SIZE;
  801fc3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fc6:	05 00 00 08 00       	add    $0x80000,%eax
  801fcb:	c1 e0 0c             	shl    $0xc,%eax
  801fce:	a3 4c 40 90 00       	mov    %eax,0x90404c
	}
}
  801fd3:	90                   	nop
  801fd4:	c9                   	leave  
  801fd5:	c3                   	ret    

00801fd6 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801fd6:	55                   	push   %ebp
  801fd7:	89 e5                	mov    %esp,%ebp
  801fd9:	57                   	push   %edi
  801fda:	56                   	push   %esi
  801fdb:	53                   	push   %ebx
  801fdc:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801fdf:	8b 45 08             	mov    0x8(%ebp),%eax
  801fe2:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fe5:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801fe8:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801feb:	8b 7d 18             	mov    0x18(%ebp),%edi
  801fee:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801ff1:	cd 30                	int    $0x30
  801ff3:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801ff6:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801ff9:	83 c4 10             	add    $0x10,%esp
  801ffc:	5b                   	pop    %ebx
  801ffd:	5e                   	pop    %esi
  801ffe:	5f                   	pop    %edi
  801fff:	5d                   	pop    %ebp
  802000:	c3                   	ret    

00802001 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802001:	55                   	push   %ebp
  802002:	89 e5                	mov    %esp,%ebp
  802004:	83 ec 04             	sub    $0x4,%esp
  802007:	8b 45 10             	mov    0x10(%ebp),%eax
  80200a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80200d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802010:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802014:	8b 45 08             	mov    0x8(%ebp),%eax
  802017:	6a 00                	push   $0x0
  802019:	51                   	push   %ecx
  80201a:	52                   	push   %edx
  80201b:	ff 75 0c             	pushl  0xc(%ebp)
  80201e:	50                   	push   %eax
  80201f:	6a 00                	push   $0x0
  802021:	e8 b0 ff ff ff       	call   801fd6 <syscall>
  802026:	83 c4 18             	add    $0x18,%esp
}
  802029:	90                   	nop
  80202a:	c9                   	leave  
  80202b:	c3                   	ret    

0080202c <sys_cgetc>:

int
sys_cgetc(void)
{
  80202c:	55                   	push   %ebp
  80202d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80202f:	6a 00                	push   $0x0
  802031:	6a 00                	push   $0x0
  802033:	6a 00                	push   $0x0
  802035:	6a 00                	push   $0x0
  802037:	6a 00                	push   $0x0
  802039:	6a 02                	push   $0x2
  80203b:	e8 96 ff ff ff       	call   801fd6 <syscall>
  802040:	83 c4 18             	add    $0x18,%esp
}
  802043:	c9                   	leave  
  802044:	c3                   	ret    

00802045 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802045:	55                   	push   %ebp
  802046:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802048:	6a 00                	push   $0x0
  80204a:	6a 00                	push   $0x0
  80204c:	6a 00                	push   $0x0
  80204e:	6a 00                	push   $0x0
  802050:	6a 00                	push   $0x0
  802052:	6a 03                	push   $0x3
  802054:	e8 7d ff ff ff       	call   801fd6 <syscall>
  802059:	83 c4 18             	add    $0x18,%esp
}
  80205c:	90                   	nop
  80205d:	c9                   	leave  
  80205e:	c3                   	ret    

0080205f <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80205f:	55                   	push   %ebp
  802060:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802062:	6a 00                	push   $0x0
  802064:	6a 00                	push   $0x0
  802066:	6a 00                	push   $0x0
  802068:	6a 00                	push   $0x0
  80206a:	6a 00                	push   $0x0
  80206c:	6a 04                	push   $0x4
  80206e:	e8 63 ff ff ff       	call   801fd6 <syscall>
  802073:	83 c4 18             	add    $0x18,%esp
}
  802076:	90                   	nop
  802077:	c9                   	leave  
  802078:	c3                   	ret    

00802079 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802079:	55                   	push   %ebp
  80207a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80207c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80207f:	8b 45 08             	mov    0x8(%ebp),%eax
  802082:	6a 00                	push   $0x0
  802084:	6a 00                	push   $0x0
  802086:	6a 00                	push   $0x0
  802088:	52                   	push   %edx
  802089:	50                   	push   %eax
  80208a:	6a 08                	push   $0x8
  80208c:	e8 45 ff ff ff       	call   801fd6 <syscall>
  802091:	83 c4 18             	add    $0x18,%esp
}
  802094:	c9                   	leave  
  802095:	c3                   	ret    

00802096 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802096:	55                   	push   %ebp
  802097:	89 e5                	mov    %esp,%ebp
  802099:	56                   	push   %esi
  80209a:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80209b:	8b 75 18             	mov    0x18(%ebp),%esi
  80209e:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8020a1:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8020a4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8020a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8020aa:	56                   	push   %esi
  8020ab:	53                   	push   %ebx
  8020ac:	51                   	push   %ecx
  8020ad:	52                   	push   %edx
  8020ae:	50                   	push   %eax
  8020af:	6a 09                	push   $0x9
  8020b1:	e8 20 ff ff ff       	call   801fd6 <syscall>
  8020b6:	83 c4 18             	add    $0x18,%esp
}
  8020b9:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8020bc:	5b                   	pop    %ebx
  8020bd:	5e                   	pop    %esi
  8020be:	5d                   	pop    %ebp
  8020bf:	c3                   	ret    

008020c0 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8020c0:	55                   	push   %ebp
  8020c1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8020c3:	6a 00                	push   $0x0
  8020c5:	6a 00                	push   $0x0
  8020c7:	6a 00                	push   $0x0
  8020c9:	6a 00                	push   $0x0
  8020cb:	ff 75 08             	pushl  0x8(%ebp)
  8020ce:	6a 0a                	push   $0xa
  8020d0:	e8 01 ff ff ff       	call   801fd6 <syscall>
  8020d5:	83 c4 18             	add    $0x18,%esp
}
  8020d8:	c9                   	leave  
  8020d9:	c3                   	ret    

008020da <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8020da:	55                   	push   %ebp
  8020db:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8020dd:	6a 00                	push   $0x0
  8020df:	6a 00                	push   $0x0
  8020e1:	6a 00                	push   $0x0
  8020e3:	ff 75 0c             	pushl  0xc(%ebp)
  8020e6:	ff 75 08             	pushl  0x8(%ebp)
  8020e9:	6a 0b                	push   $0xb
  8020eb:	e8 e6 fe ff ff       	call   801fd6 <syscall>
  8020f0:	83 c4 18             	add    $0x18,%esp
}
  8020f3:	c9                   	leave  
  8020f4:	c3                   	ret    

008020f5 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8020f5:	55                   	push   %ebp
  8020f6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8020f8:	6a 00                	push   $0x0
  8020fa:	6a 00                	push   $0x0
  8020fc:	6a 00                	push   $0x0
  8020fe:	6a 00                	push   $0x0
  802100:	6a 00                	push   $0x0
  802102:	6a 0c                	push   $0xc
  802104:	e8 cd fe ff ff       	call   801fd6 <syscall>
  802109:	83 c4 18             	add    $0x18,%esp
}
  80210c:	c9                   	leave  
  80210d:	c3                   	ret    

0080210e <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80210e:	55                   	push   %ebp
  80210f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802111:	6a 00                	push   $0x0
  802113:	6a 00                	push   $0x0
  802115:	6a 00                	push   $0x0
  802117:	6a 00                	push   $0x0
  802119:	6a 00                	push   $0x0
  80211b:	6a 0d                	push   $0xd
  80211d:	e8 b4 fe ff ff       	call   801fd6 <syscall>
  802122:	83 c4 18             	add    $0x18,%esp
}
  802125:	c9                   	leave  
  802126:	c3                   	ret    

00802127 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802127:	55                   	push   %ebp
  802128:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80212a:	6a 00                	push   $0x0
  80212c:	6a 00                	push   $0x0
  80212e:	6a 00                	push   $0x0
  802130:	6a 00                	push   $0x0
  802132:	6a 00                	push   $0x0
  802134:	6a 0e                	push   $0xe
  802136:	e8 9b fe ff ff       	call   801fd6 <syscall>
  80213b:	83 c4 18             	add    $0x18,%esp
}
  80213e:	c9                   	leave  
  80213f:	c3                   	ret    

00802140 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802140:	55                   	push   %ebp
  802141:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802143:	6a 00                	push   $0x0
  802145:	6a 00                	push   $0x0
  802147:	6a 00                	push   $0x0
  802149:	6a 00                	push   $0x0
  80214b:	6a 00                	push   $0x0
  80214d:	6a 0f                	push   $0xf
  80214f:	e8 82 fe ff ff       	call   801fd6 <syscall>
  802154:	83 c4 18             	add    $0x18,%esp
}
  802157:	c9                   	leave  
  802158:	c3                   	ret    

00802159 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802159:	55                   	push   %ebp
  80215a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80215c:	6a 00                	push   $0x0
  80215e:	6a 00                	push   $0x0
  802160:	6a 00                	push   $0x0
  802162:	6a 00                	push   $0x0
  802164:	ff 75 08             	pushl  0x8(%ebp)
  802167:	6a 10                	push   $0x10
  802169:	e8 68 fe ff ff       	call   801fd6 <syscall>
  80216e:	83 c4 18             	add    $0x18,%esp
}
  802171:	c9                   	leave  
  802172:	c3                   	ret    

00802173 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802173:	55                   	push   %ebp
  802174:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802176:	6a 00                	push   $0x0
  802178:	6a 00                	push   $0x0
  80217a:	6a 00                	push   $0x0
  80217c:	6a 00                	push   $0x0
  80217e:	6a 00                	push   $0x0
  802180:	6a 11                	push   $0x11
  802182:	e8 4f fe ff ff       	call   801fd6 <syscall>
  802187:	83 c4 18             	add    $0x18,%esp
}
  80218a:	90                   	nop
  80218b:	c9                   	leave  
  80218c:	c3                   	ret    

0080218d <sys_cputc>:

void
sys_cputc(const char c)
{
  80218d:	55                   	push   %ebp
  80218e:	89 e5                	mov    %esp,%ebp
  802190:	83 ec 04             	sub    $0x4,%esp
  802193:	8b 45 08             	mov    0x8(%ebp),%eax
  802196:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802199:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80219d:	6a 00                	push   $0x0
  80219f:	6a 00                	push   $0x0
  8021a1:	6a 00                	push   $0x0
  8021a3:	6a 00                	push   $0x0
  8021a5:	50                   	push   %eax
  8021a6:	6a 01                	push   $0x1
  8021a8:	e8 29 fe ff ff       	call   801fd6 <syscall>
  8021ad:	83 c4 18             	add    $0x18,%esp
}
  8021b0:	90                   	nop
  8021b1:	c9                   	leave  
  8021b2:	c3                   	ret    

008021b3 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8021b3:	55                   	push   %ebp
  8021b4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8021b6:	6a 00                	push   $0x0
  8021b8:	6a 00                	push   $0x0
  8021ba:	6a 00                	push   $0x0
  8021bc:	6a 00                	push   $0x0
  8021be:	6a 00                	push   $0x0
  8021c0:	6a 14                	push   $0x14
  8021c2:	e8 0f fe ff ff       	call   801fd6 <syscall>
  8021c7:	83 c4 18             	add    $0x18,%esp
}
  8021ca:	90                   	nop
  8021cb:	c9                   	leave  
  8021cc:	c3                   	ret    

008021cd <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8021cd:	55                   	push   %ebp
  8021ce:	89 e5                	mov    %esp,%ebp
  8021d0:	83 ec 04             	sub    $0x4,%esp
  8021d3:	8b 45 10             	mov    0x10(%ebp),%eax
  8021d6:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8021d9:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8021dc:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8021e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8021e3:	6a 00                	push   $0x0
  8021e5:	51                   	push   %ecx
  8021e6:	52                   	push   %edx
  8021e7:	ff 75 0c             	pushl  0xc(%ebp)
  8021ea:	50                   	push   %eax
  8021eb:	6a 15                	push   $0x15
  8021ed:	e8 e4 fd ff ff       	call   801fd6 <syscall>
  8021f2:	83 c4 18             	add    $0x18,%esp
}
  8021f5:	c9                   	leave  
  8021f6:	c3                   	ret    

008021f7 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8021f7:	55                   	push   %ebp
  8021f8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8021fa:	8b 55 10             	mov    0x10(%ebp),%edx
  8021fd:	8b 45 0c             	mov    0xc(%ebp),%eax
  802200:	6a 00                	push   $0x0
  802202:	6a 00                	push   $0x0
  802204:	52                   	push   %edx
  802205:	50                   	push   %eax
  802206:	ff 75 08             	pushl  0x8(%ebp)
  802209:	6a 16                	push   $0x16
  80220b:	e8 c6 fd ff ff       	call   801fd6 <syscall>
  802210:	83 c4 18             	add    $0x18,%esp
}
  802213:	c9                   	leave  
  802214:	c3                   	ret    

00802215 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802215:	55                   	push   %ebp
  802216:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802218:	8b 55 0c             	mov    0xc(%ebp),%edx
  80221b:	8b 45 08             	mov    0x8(%ebp),%eax
  80221e:	6a 00                	push   $0x0
  802220:	6a 00                	push   $0x0
  802222:	6a 00                	push   $0x0
  802224:	52                   	push   %edx
  802225:	50                   	push   %eax
  802226:	6a 17                	push   $0x17
  802228:	e8 a9 fd ff ff       	call   801fd6 <syscall>
  80222d:	83 c4 18             	add    $0x18,%esp
}
  802230:	c9                   	leave  
  802231:	c3                   	ret    

00802232 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802232:	55                   	push   %ebp
  802233:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802235:	8b 55 0c             	mov    0xc(%ebp),%edx
  802238:	8b 45 08             	mov    0x8(%ebp),%eax
  80223b:	6a 00                	push   $0x0
  80223d:	6a 00                	push   $0x0
  80223f:	6a 00                	push   $0x0
  802241:	52                   	push   %edx
  802242:	50                   	push   %eax
  802243:	6a 18                	push   $0x18
  802245:	e8 8c fd ff ff       	call   801fd6 <syscall>
  80224a:	83 c4 18             	add    $0x18,%esp
}
  80224d:	c9                   	leave  
  80224e:	c3                   	ret    

0080224f <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80224f:	55                   	push   %ebp
  802250:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802252:	8b 45 08             	mov    0x8(%ebp),%eax
  802255:	6a 00                	push   $0x0
  802257:	ff 75 14             	pushl  0x14(%ebp)
  80225a:	ff 75 10             	pushl  0x10(%ebp)
  80225d:	ff 75 0c             	pushl  0xc(%ebp)
  802260:	50                   	push   %eax
  802261:	6a 19                	push   $0x19
  802263:	e8 6e fd ff ff       	call   801fd6 <syscall>
  802268:	83 c4 18             	add    $0x18,%esp
}
  80226b:	c9                   	leave  
  80226c:	c3                   	ret    

0080226d <sys_run_env>:

void sys_run_env(int32 envId)
{
  80226d:	55                   	push   %ebp
  80226e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802270:	8b 45 08             	mov    0x8(%ebp),%eax
  802273:	6a 00                	push   $0x0
  802275:	6a 00                	push   $0x0
  802277:	6a 00                	push   $0x0
  802279:	6a 00                	push   $0x0
  80227b:	50                   	push   %eax
  80227c:	6a 1a                	push   $0x1a
  80227e:	e8 53 fd ff ff       	call   801fd6 <syscall>
  802283:	83 c4 18             	add    $0x18,%esp
}
  802286:	90                   	nop
  802287:	c9                   	leave  
  802288:	c3                   	ret    

00802289 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802289:	55                   	push   %ebp
  80228a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80228c:	8b 45 08             	mov    0x8(%ebp),%eax
  80228f:	6a 00                	push   $0x0
  802291:	6a 00                	push   $0x0
  802293:	6a 00                	push   $0x0
  802295:	6a 00                	push   $0x0
  802297:	50                   	push   %eax
  802298:	6a 1b                	push   $0x1b
  80229a:	e8 37 fd ff ff       	call   801fd6 <syscall>
  80229f:	83 c4 18             	add    $0x18,%esp
}
  8022a2:	c9                   	leave  
  8022a3:	c3                   	ret    

008022a4 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8022a4:	55                   	push   %ebp
  8022a5:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8022a7:	6a 00                	push   $0x0
  8022a9:	6a 00                	push   $0x0
  8022ab:	6a 00                	push   $0x0
  8022ad:	6a 00                	push   $0x0
  8022af:	6a 00                	push   $0x0
  8022b1:	6a 05                	push   $0x5
  8022b3:	e8 1e fd ff ff       	call   801fd6 <syscall>
  8022b8:	83 c4 18             	add    $0x18,%esp
}
  8022bb:	c9                   	leave  
  8022bc:	c3                   	ret    

008022bd <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8022bd:	55                   	push   %ebp
  8022be:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8022c0:	6a 00                	push   $0x0
  8022c2:	6a 00                	push   $0x0
  8022c4:	6a 00                	push   $0x0
  8022c6:	6a 00                	push   $0x0
  8022c8:	6a 00                	push   $0x0
  8022ca:	6a 06                	push   $0x6
  8022cc:	e8 05 fd ff ff       	call   801fd6 <syscall>
  8022d1:	83 c4 18             	add    $0x18,%esp
}
  8022d4:	c9                   	leave  
  8022d5:	c3                   	ret    

008022d6 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8022d6:	55                   	push   %ebp
  8022d7:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8022d9:	6a 00                	push   $0x0
  8022db:	6a 00                	push   $0x0
  8022dd:	6a 00                	push   $0x0
  8022df:	6a 00                	push   $0x0
  8022e1:	6a 00                	push   $0x0
  8022e3:	6a 07                	push   $0x7
  8022e5:	e8 ec fc ff ff       	call   801fd6 <syscall>
  8022ea:	83 c4 18             	add    $0x18,%esp
}
  8022ed:	c9                   	leave  
  8022ee:	c3                   	ret    

008022ef <sys_exit_env>:


void sys_exit_env(void)
{
  8022ef:	55                   	push   %ebp
  8022f0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8022f2:	6a 00                	push   $0x0
  8022f4:	6a 00                	push   $0x0
  8022f6:	6a 00                	push   $0x0
  8022f8:	6a 00                	push   $0x0
  8022fa:	6a 00                	push   $0x0
  8022fc:	6a 1c                	push   $0x1c
  8022fe:	e8 d3 fc ff ff       	call   801fd6 <syscall>
  802303:	83 c4 18             	add    $0x18,%esp
}
  802306:	90                   	nop
  802307:	c9                   	leave  
  802308:	c3                   	ret    

00802309 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802309:	55                   	push   %ebp
  80230a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80230c:	6a 00                	push   $0x0
  80230e:	6a 00                	push   $0x0
  802310:	ff 75 10             	pushl  0x10(%ebp)
  802313:	ff 75 0c             	pushl  0xc(%ebp)
  802316:	ff 75 08             	pushl  0x8(%ebp)
  802319:	6a 13                	push   $0x13
  80231b:	e8 b6 fc ff ff       	call   801fd6 <syscall>
  802320:	83 c4 18             	add    $0x18,%esp
	return ;
  802323:	90                   	nop
}
  802324:	c9                   	leave  
  802325:	c3                   	ret    

00802326 <sys_rcr2>:
uint32 sys_rcr2()
{
  802326:	55                   	push   %ebp
  802327:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802329:	6a 00                	push   $0x0
  80232b:	6a 00                	push   $0x0
  80232d:	6a 00                	push   $0x0
  80232f:	6a 00                	push   $0x0
  802331:	6a 00                	push   $0x0
  802333:	6a 1e                	push   $0x1e
  802335:	e8 9c fc ff ff       	call   801fd6 <syscall>
  80233a:	83 c4 18             	add    $0x18,%esp
}
  80233d:	c9                   	leave  
  80233e:	c3                   	ret    

0080233f <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80233f:	55                   	push   %ebp
  802340:	89 e5                	mov    %esp,%ebp
  802342:	83 ec 04             	sub    $0x4,%esp
  802345:	8b 45 08             	mov    0x8(%ebp),%eax
  802348:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80234b:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80234f:	6a 00                	push   $0x0
  802351:	6a 00                	push   $0x0
  802353:	6a 00                	push   $0x0
  802355:	6a 00                	push   $0x0
  802357:	50                   	push   %eax
  802358:	6a 1f                	push   $0x1f
  80235a:	e8 77 fc ff ff       	call   801fd6 <syscall>
  80235f:	83 c4 18             	add    $0x18,%esp
	return ;
  802362:	90                   	nop
}
  802363:	c9                   	leave  
  802364:	c3                   	ret    

00802365 <rsttst>:
void rsttst()
{
  802365:	55                   	push   %ebp
  802366:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802368:	6a 00                	push   $0x0
  80236a:	6a 00                	push   $0x0
  80236c:	6a 00                	push   $0x0
  80236e:	6a 00                	push   $0x0
  802370:	6a 00                	push   $0x0
  802372:	6a 21                	push   $0x21
  802374:	e8 5d fc ff ff       	call   801fd6 <syscall>
  802379:	83 c4 18             	add    $0x18,%esp
	return ;
  80237c:	90                   	nop
}
  80237d:	c9                   	leave  
  80237e:	c3                   	ret    

0080237f <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80237f:	55                   	push   %ebp
  802380:	89 e5                	mov    %esp,%ebp
  802382:	83 ec 04             	sub    $0x4,%esp
  802385:	8b 45 14             	mov    0x14(%ebp),%eax
  802388:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80238b:	8b 55 18             	mov    0x18(%ebp),%edx
  80238e:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802392:	52                   	push   %edx
  802393:	50                   	push   %eax
  802394:	ff 75 10             	pushl  0x10(%ebp)
  802397:	ff 75 0c             	pushl  0xc(%ebp)
  80239a:	ff 75 08             	pushl  0x8(%ebp)
  80239d:	6a 20                	push   $0x20
  80239f:	e8 32 fc ff ff       	call   801fd6 <syscall>
  8023a4:	83 c4 18             	add    $0x18,%esp
	return ;
  8023a7:	90                   	nop
}
  8023a8:	c9                   	leave  
  8023a9:	c3                   	ret    

008023aa <chktst>:
void chktst(uint32 n)
{
  8023aa:	55                   	push   %ebp
  8023ab:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8023ad:	6a 00                	push   $0x0
  8023af:	6a 00                	push   $0x0
  8023b1:	6a 00                	push   $0x0
  8023b3:	6a 00                	push   $0x0
  8023b5:	ff 75 08             	pushl  0x8(%ebp)
  8023b8:	6a 22                	push   $0x22
  8023ba:	e8 17 fc ff ff       	call   801fd6 <syscall>
  8023bf:	83 c4 18             	add    $0x18,%esp
	return ;
  8023c2:	90                   	nop
}
  8023c3:	c9                   	leave  
  8023c4:	c3                   	ret    

008023c5 <inctst>:

void inctst()
{
  8023c5:	55                   	push   %ebp
  8023c6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8023c8:	6a 00                	push   $0x0
  8023ca:	6a 00                	push   $0x0
  8023cc:	6a 00                	push   $0x0
  8023ce:	6a 00                	push   $0x0
  8023d0:	6a 00                	push   $0x0
  8023d2:	6a 23                	push   $0x23
  8023d4:	e8 fd fb ff ff       	call   801fd6 <syscall>
  8023d9:	83 c4 18             	add    $0x18,%esp
	return ;
  8023dc:	90                   	nop
}
  8023dd:	c9                   	leave  
  8023de:	c3                   	ret    

008023df <gettst>:
uint32 gettst()
{
  8023df:	55                   	push   %ebp
  8023e0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8023e2:	6a 00                	push   $0x0
  8023e4:	6a 00                	push   $0x0
  8023e6:	6a 00                	push   $0x0
  8023e8:	6a 00                	push   $0x0
  8023ea:	6a 00                	push   $0x0
  8023ec:	6a 24                	push   $0x24
  8023ee:	e8 e3 fb ff ff       	call   801fd6 <syscall>
  8023f3:	83 c4 18             	add    $0x18,%esp
}
  8023f6:	c9                   	leave  
  8023f7:	c3                   	ret    

008023f8 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8023f8:	55                   	push   %ebp
  8023f9:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8023fb:	6a 00                	push   $0x0
  8023fd:	6a 00                	push   $0x0
  8023ff:	6a 00                	push   $0x0
  802401:	6a 00                	push   $0x0
  802403:	6a 00                	push   $0x0
  802405:	6a 25                	push   $0x25
  802407:	e8 ca fb ff ff       	call   801fd6 <syscall>
  80240c:	83 c4 18             	add    $0x18,%esp
  80240f:	a3 48 40 90 00       	mov    %eax,0x904048
	return uheapPlaceStrategy ;
  802414:	a1 48 40 90 00       	mov    0x904048,%eax
}
  802419:	c9                   	leave  
  80241a:	c3                   	ret    

0080241b <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80241b:	55                   	push   %ebp
  80241c:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80241e:	8b 45 08             	mov    0x8(%ebp),%eax
  802421:	a3 48 40 90 00       	mov    %eax,0x904048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802426:	6a 00                	push   $0x0
  802428:	6a 00                	push   $0x0
  80242a:	6a 00                	push   $0x0
  80242c:	6a 00                	push   $0x0
  80242e:	ff 75 08             	pushl  0x8(%ebp)
  802431:	6a 26                	push   $0x26
  802433:	e8 9e fb ff ff       	call   801fd6 <syscall>
  802438:	83 c4 18             	add    $0x18,%esp
	return ;
  80243b:	90                   	nop
}
  80243c:	c9                   	leave  
  80243d:	c3                   	ret    

0080243e <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80243e:	55                   	push   %ebp
  80243f:	89 e5                	mov    %esp,%ebp
  802441:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802442:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802445:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802448:	8b 55 0c             	mov    0xc(%ebp),%edx
  80244b:	8b 45 08             	mov    0x8(%ebp),%eax
  80244e:	6a 00                	push   $0x0
  802450:	53                   	push   %ebx
  802451:	51                   	push   %ecx
  802452:	52                   	push   %edx
  802453:	50                   	push   %eax
  802454:	6a 27                	push   $0x27
  802456:	e8 7b fb ff ff       	call   801fd6 <syscall>
  80245b:	83 c4 18             	add    $0x18,%esp
}
  80245e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802461:	c9                   	leave  
  802462:	c3                   	ret    

00802463 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802463:	55                   	push   %ebp
  802464:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802466:	8b 55 0c             	mov    0xc(%ebp),%edx
  802469:	8b 45 08             	mov    0x8(%ebp),%eax
  80246c:	6a 00                	push   $0x0
  80246e:	6a 00                	push   $0x0
  802470:	6a 00                	push   $0x0
  802472:	52                   	push   %edx
  802473:	50                   	push   %eax
  802474:	6a 28                	push   $0x28
  802476:	e8 5b fb ff ff       	call   801fd6 <syscall>
  80247b:	83 c4 18             	add    $0x18,%esp
}
  80247e:	c9                   	leave  
  80247f:	c3                   	ret    

00802480 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802480:	55                   	push   %ebp
  802481:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802483:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802486:	8b 55 0c             	mov    0xc(%ebp),%edx
  802489:	8b 45 08             	mov    0x8(%ebp),%eax
  80248c:	6a 00                	push   $0x0
  80248e:	51                   	push   %ecx
  80248f:	ff 75 10             	pushl  0x10(%ebp)
  802492:	52                   	push   %edx
  802493:	50                   	push   %eax
  802494:	6a 29                	push   $0x29
  802496:	e8 3b fb ff ff       	call   801fd6 <syscall>
  80249b:	83 c4 18             	add    $0x18,%esp
}
  80249e:	c9                   	leave  
  80249f:	c3                   	ret    

008024a0 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8024a0:	55                   	push   %ebp
  8024a1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8024a3:	6a 00                	push   $0x0
  8024a5:	6a 00                	push   $0x0
  8024a7:	ff 75 10             	pushl  0x10(%ebp)
  8024aa:	ff 75 0c             	pushl  0xc(%ebp)
  8024ad:	ff 75 08             	pushl  0x8(%ebp)
  8024b0:	6a 12                	push   $0x12
  8024b2:	e8 1f fb ff ff       	call   801fd6 <syscall>
  8024b7:	83 c4 18             	add    $0x18,%esp
	return ;
  8024ba:	90                   	nop
}
  8024bb:	c9                   	leave  
  8024bc:	c3                   	ret    

008024bd <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8024bd:	55                   	push   %ebp
  8024be:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8024c0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8024c6:	6a 00                	push   $0x0
  8024c8:	6a 00                	push   $0x0
  8024ca:	6a 00                	push   $0x0
  8024cc:	52                   	push   %edx
  8024cd:	50                   	push   %eax
  8024ce:	6a 2a                	push   $0x2a
  8024d0:	e8 01 fb ff ff       	call   801fd6 <syscall>
  8024d5:	83 c4 18             	add    $0x18,%esp
	return;
  8024d8:	90                   	nop
}
  8024d9:	c9                   	leave  
  8024da:	c3                   	ret    

008024db <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8024db:	55                   	push   %ebp
  8024dc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8024de:	6a 00                	push   $0x0
  8024e0:	6a 00                	push   $0x0
  8024e2:	6a 00                	push   $0x0
  8024e4:	6a 00                	push   $0x0
  8024e6:	6a 00                	push   $0x0
  8024e8:	6a 2b                	push   $0x2b
  8024ea:	e8 e7 fa ff ff       	call   801fd6 <syscall>
  8024ef:	83 c4 18             	add    $0x18,%esp
}
  8024f2:	c9                   	leave  
  8024f3:	c3                   	ret    

008024f4 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8024f4:	55                   	push   %ebp
  8024f5:	89 e5                	mov    %esp,%ebp
  8024f7:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8024fa:	83 ec 04             	sub    $0x4,%esp
  8024fd:	68 63 38 80 00       	push   $0x803863
  802502:	68 0a 01 00 00       	push   $0x10a
  802507:	68 73 38 80 00       	push   $0x803873
  80250c:	e8 97 08 00 00       	call   802da8 <_panic>

00802511 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802511:	55                   	push   %ebp
  802512:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802514:	6a 00                	push   $0x0
  802516:	6a 00                	push   $0x0
  802518:	6a 00                	push   $0x0
  80251a:	ff 75 0c             	pushl  0xc(%ebp)
  80251d:	ff 75 08             	pushl  0x8(%ebp)
  802520:	6a 33                	push   $0x33
  802522:	e8 af fa ff ff       	call   801fd6 <syscall>
  802527:	83 c4 18             	add    $0x18,%esp
	return;
  80252a:	90                   	nop
}
  80252b:	c9                   	leave  
  80252c:	c3                   	ret    

0080252d <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80252d:	55                   	push   %ebp
  80252e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802530:	6a 00                	push   $0x0
  802532:	6a 00                	push   $0x0
  802534:	6a 00                	push   $0x0
  802536:	ff 75 0c             	pushl  0xc(%ebp)
  802539:	ff 75 08             	pushl  0x8(%ebp)
  80253c:	6a 34                	push   $0x34
  80253e:	e8 93 fa ff ff       	call   801fd6 <syscall>
  802543:	83 c4 18             	add    $0x18,%esp
	return ;
  802546:	90                   	nop
}
  802547:	c9                   	leave  
  802548:	c3                   	ret    

00802549 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802549:	55                   	push   %ebp
  80254a:	89 e5                	mov    %esp,%ebp
  80254c:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80254f:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802556:	eb 36                	jmp    80258e <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802558:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80255b:	c1 e0 04             	shl    $0x4,%eax
  80255e:	05 60 40 90 00       	add    $0x904060,%eax
  802563:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802569:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80256c:	c1 e0 04             	shl    $0x4,%eax
  80256f:	05 64 40 90 00       	add    $0x904064,%eax
  802574:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80257a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80257d:	c1 e0 04             	shl    $0x4,%eax
  802580:	05 6c 40 90 00       	add    $0x90406c,%eax
  802585:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80258b:	ff 45 fc             	incl   -0x4(%ebp)
  80258e:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802592:	7e c4                	jle    802558 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802594:	90                   	nop
  802595:	c9                   	leave  
  802596:	c3                   	ret    

00802597 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802597:	55                   	push   %ebp
  802598:	89 e5                	mov    %esp,%ebp
  80259a:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80259d:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8025a4:	eb 24                	jmp    8025ca <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8025a6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025a9:	c1 e0 04             	shl    $0x4,%eax
  8025ac:	05 6c 40 90 00       	add    $0x90406c,%eax
  8025b1:	8b 00                	mov    (%eax),%eax
  8025b3:	83 ec 04             	sub    $0x4,%esp
  8025b6:	50                   	push   %eax
  8025b7:	ff 75 f4             	pushl  -0xc(%ebp)
  8025ba:	68 84 38 80 00       	push   $0x803884
  8025bf:	e8 d0 de ff ff       	call   800494 <cprintf>
  8025c4:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8025c7:	ff 45 f4             	incl   -0xc(%ebp)
  8025ca:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8025ce:	7e d6                	jle    8025a6 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8025d0:	90                   	nop
  8025d1:	c9                   	leave  
  8025d2:	c3                   	ret    

008025d3 <get_block_size>:
//============================ REQUIRED FUNCTIONS ==================================//
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va) {
  8025d3:	55                   	push   %ebp
  8025d4:	89 e5                	mov    %esp,%ebp
  8025d6:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	//panic("get_block_size() not implemented");
    if (va == NULL) return 0;
  8025d9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8025dd:	75 07                	jne    8025e6 <get_block_size+0x13>
  8025df:	b8 00 00 00 00       	mov    $0x0,%eax
  8025e4:	eb 1c                	jmp    802602 <get_block_size+0x2f>
    struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  8025e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8025e9:	83 e8 0a             	sub    $0xa,%eax
  8025ec:	89 45 fc             	mov    %eax,-0x4(%ebp)
    return BLOCK_SIZE(block->level);
  8025ef:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8025f2:	8a 00                	mov    (%eax),%al
  8025f4:	0f b6 c0             	movzbl %al,%eax
  8025f7:	ba 01 00 00 00       	mov    $0x1,%edx
  8025fc:	88 c1                	mov    %al,%cl
  8025fe:	d3 e2                	shl    %cl,%edx
  802600:	89 d0                	mov    %edx,%eax
}
  802602:	c9                   	leave  
  802603:	c3                   	ret    

00802604 <alloc_block>:

//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize) {
  802604:	55                   	push   %ebp
  802605:	89 e5                	mov    %esp,%ebp
  802607:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
  80260a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80260e:	74 09                	je     802619 <alloc_block+0x15>
  802610:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  802617:	76 0a                	jbe    802623 <alloc_block+0x1f>
  802619:	b8 00 00 00 00       	mov    $0x0,%eax
  80261e:	e9 45 03 00 00       	jmp    802968 <alloc_block+0x364>
	uint32 totalSize =requiredSize +META_DATA_SIZE;
  802623:	8b 45 08             	mov    0x8(%ebp),%eax
  802626:	83 c0 0a             	add    $0xa,%eax
  802629:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  80262c:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
  802630:	eb 1b                	jmp    80264d <alloc_block+0x49>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  802632:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  802636:	ba 01 00 00 00       	mov    $0x1,%edx
  80263b:	88 c1                	mov    %al,%cl
  80263d:	d3 e2                	shl    %cl,%edx
  80263f:	89 d0                	mov    %edx,%eax
  802641:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802644:	73 0f                	jae    802655 <alloc_block+0x51>
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
	uint32 totalSize =requiredSize +META_DATA_SIZE;
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  802646:	8a 45 f7             	mov    -0x9(%ebp),%al
  802649:	40                   	inc    %eax
  80264a:	88 45 f7             	mov    %al,-0x9(%ebp)
  80264d:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  802651:	76 df                	jbe    802632 <alloc_block+0x2e>
  802653:	eb 01                	jmp    802656 <alloc_block+0x52>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  802655:	90                   	nop
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
  802656:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  80265a:	76 0a                	jbe    802666 <alloc_block+0x62>
  80265c:	b8 00 00 00 00       	mov    $0x0,%eax
  802661:	e9 02 03 00 00       	jmp    802968 <alloc_block+0x364>
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  802666:	8a 45 f7             	mov    -0x9(%ebp),%al
  802669:	88 45 f6             	mov    %al,-0xa(%ebp)
  80266c:	eb 19                	jmp    802687 <alloc_block+0x83>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  80266e:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802672:	c1 e0 04             	shl    $0x4,%eax
  802675:	05 60 40 90 00       	add    $0x904060,%eax
  80267a:	8b 00                	mov    (%eax),%eax
  80267c:	85 c0                	test   %eax,%eax
  80267e:	75 0f                	jne    80268f <alloc_block+0x8b>
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  802680:	8a 45 f6             	mov    -0xa(%ebp),%al
  802683:	40                   	inc    %eax
  802684:	88 45 f6             	mov    %al,-0xa(%ebp)
  802687:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  80268b:	76 e1                	jbe    80266e <alloc_block+0x6a>
  80268d:	eb 01                	jmp    802690 <alloc_block+0x8c>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  80268f:	90                   	nop

	if (foundLevel >BUDDY_UPPER_LEVEL) {
  802690:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  802694:	0f 86 0b 01 00 00    	jbe    8027a5 <alloc_block+0x1a1>
		void *page =create_buddy_space();
  80269a:	e8 19 ed ff ff       	call   8013b8 <create_buddy_space>
  80269f:	89 45 e8             	mov    %eax,-0x18(%ebp)

	    if (page ==NULL) return NULL;
  8026a2:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8026a6:	75 0a                	jne    8026b2 <alloc_block+0xae>
  8026a8:	b8 00 00 00 00       	mov    $0x0,%eax
  8026ad:	e9 b6 02 00 00       	jmp    802968 <alloc_block+0x364>

	    struct BlockMetaData *left =(struct BlockMetaData *)page;
  8026b2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8026b5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8*)page+BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  8026b8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8026bb:	05 00 08 00 00       	add    $0x800,%eax
  8026c0:	89 45 e0             	mov    %eax,-0x20(%ebp)
	    left->level =BUDDY_UPPER_LEVEL;
  8026c3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026c6:	c6 00 0b             	movb   $0xb,(%eax)
	    left->is_free =1;
  8026c9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026cc:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =BUDDY_UPPER_LEVEL;
  8026d0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8026d3:	c6 00 0b             	movb   $0xb,(%eax)
	    right->is_free =1;
  8026d6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8026d9:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],left);
  8026dd:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8026e1:	75 14                	jne    8026f7 <alloc_block+0xf3>
  8026e3:	83 ec 04             	sub    $0x4,%esp
  8026e6:	68 94 38 80 00       	push   $0x803894
  8026eb:	6a 55                	push   $0x55
  8026ed:	68 b7 38 80 00       	push   $0x8038b7
  8026f2:	e8 b1 06 00 00       	call   802da8 <_panic>
  8026f7:	8b 15 10 41 90 00    	mov    0x904110,%edx
  8026fd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802700:	89 50 02             	mov    %edx,0x2(%eax)
  802703:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802706:	8b 40 02             	mov    0x2(%eax),%eax
  802709:	85 c0                	test   %eax,%eax
  80270b:	74 0d                	je     80271a <alloc_block+0x116>
  80270d:	a1 10 41 90 00       	mov    0x904110,%eax
  802712:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802715:	89 50 06             	mov    %edx,0x6(%eax)
  802718:	eb 08                	jmp    802722 <alloc_block+0x11e>
  80271a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80271d:	a3 14 41 90 00       	mov    %eax,0x904114
  802722:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802725:	a3 10 41 90 00       	mov    %eax,0x904110
  80272a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80272d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802734:	a1 1c 41 90 00       	mov    0x90411c,%eax
  802739:	40                   	inc    %eax
  80273a:	a3 1c 41 90 00       	mov    %eax,0x90411c
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
  80273f:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802743:	75 14                	jne    802759 <alloc_block+0x155>
  802745:	83 ec 04             	sub    $0x4,%esp
  802748:	68 94 38 80 00       	push   $0x803894
  80274d:	6a 56                	push   $0x56
  80274f:	68 b7 38 80 00       	push   $0x8038b7
  802754:	e8 4f 06 00 00       	call   802da8 <_panic>
  802759:	8b 15 10 41 90 00    	mov    0x904110,%edx
  80275f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802762:	89 50 02             	mov    %edx,0x2(%eax)
  802765:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802768:	8b 40 02             	mov    0x2(%eax),%eax
  80276b:	85 c0                	test   %eax,%eax
  80276d:	74 0d                	je     80277c <alloc_block+0x178>
  80276f:	a1 10 41 90 00       	mov    0x904110,%eax
  802774:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802777:	89 50 06             	mov    %edx,0x6(%eax)
  80277a:	eb 08                	jmp    802784 <alloc_block+0x180>
  80277c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80277f:	a3 14 41 90 00       	mov    %eax,0x904114
  802784:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802787:	a3 10 41 90 00       	mov    %eax,0x904110
  80278c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80278f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802796:	a1 1c 41 90 00       	mov    0x90411c,%eax
  80279b:	40                   	inc    %eax
  80279c:	a3 1c 41 90 00       	mov    %eax,0x90411c
	    foundLevel =BUDDY_UPPER_LEVEL;}
  8027a1:	c6 45 f6 0b          	movb   $0xb,-0xa(%ebp)

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
  8027a5:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8027a9:	c1 e0 04             	shl    $0x4,%eax
  8027ac:	05 60 40 90 00       	add    $0x904060,%eax
  8027b1:	8b 00                	mov    (%eax),%eax
  8027b3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
  8027b6:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8027ba:	75 14                	jne    8027d0 <alloc_block+0x1cc>
  8027bc:	83 ec 04             	sub    $0x4,%esp
  8027bf:	68 cf 38 80 00       	push   $0x8038cf
  8027c4:	6a 5a                	push   $0x5a
  8027c6:	68 b7 38 80 00       	push   $0x8038b7
  8027cb:	e8 d8 05 00 00       	call   802da8 <_panic>
  8027d0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027d3:	8b 40 02             	mov    0x2(%eax),%eax
  8027d6:	85 c0                	test   %eax,%eax
  8027d8:	74 11                	je     8027eb <alloc_block+0x1e7>
  8027da:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027dd:	8b 40 02             	mov    0x2(%eax),%eax
  8027e0:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8027e3:	8b 52 06             	mov    0x6(%edx),%edx
  8027e6:	89 50 06             	mov    %edx,0x6(%eax)
  8027e9:	eb 15                	jmp    802800 <alloc_block+0x1fc>
  8027eb:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  8027ef:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027f2:	8b 40 06             	mov    0x6(%eax),%eax
  8027f5:	c1 e2 04             	shl    $0x4,%edx
  8027f8:	81 c2 64 40 90 00    	add    $0x904064,%edx
  8027fe:	89 02                	mov    %eax,(%edx)
  802800:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802803:	8b 40 06             	mov    0x6(%eax),%eax
  802806:	85 c0                	test   %eax,%eax
  802808:	74 11                	je     80281b <alloc_block+0x217>
  80280a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80280d:	8b 40 06             	mov    0x6(%eax),%eax
  802810:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802813:	8b 52 02             	mov    0x2(%edx),%edx
  802816:	89 50 02             	mov    %edx,0x2(%eax)
  802819:	eb 15                	jmp    802830 <alloc_block+0x22c>
  80281b:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  80281f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802822:	8b 40 02             	mov    0x2(%eax),%eax
  802825:	c1 e2 04             	shl    $0x4,%edx
  802828:	81 c2 60 40 90 00    	add    $0x904060,%edx
  80282e:	89 02                	mov    %eax,(%edx)
  802830:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802833:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80283a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80283d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802844:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802848:	89 c2                	mov    %eax,%edx
  80284a:	c1 e2 04             	shl    $0x4,%edx
  80284d:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802853:	8b 12                	mov    (%edx),%edx
  802855:	4a                   	dec    %edx
  802856:	c1 e0 04             	shl    $0x4,%eax
  802859:	05 6c 40 90 00       	add    $0x90406c,%eax
  80285e:	89 10                	mov    %edx,(%eax)
	while (foundLevel > wanted_level) {
  802860:	e9 e2 00 00 00       	jmp    802947 <alloc_block+0x343>
		foundLevel--;
  802865:	8a 45 f6             	mov    -0xa(%ebp),%al
  802868:	48                   	dec    %eax
  802869:	88 45 f6             	mov    %al,-0xa(%ebp)
	    struct BlockMetaData *left = block;
  80286c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80286f:	89 45 dc             	mov    %eax,-0x24(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8 *)block +BLOCK_SIZE(foundLevel));
  802872:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802876:	ba 01 00 00 00       	mov    $0x1,%edx
  80287b:	88 c1                	mov    %al,%cl
  80287d:	d3 e2                	shl    %cl,%edx
  80287f:	89 d0                	mov    %edx,%eax
  802881:	89 c2                	mov    %eax,%edx
  802883:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802886:	01 d0                	add    %edx,%eax
  802888:	89 45 d8             	mov    %eax,-0x28(%ebp)
	    left->level =foundLevel;
  80288b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80288e:	8a 55 f6             	mov    -0xa(%ebp),%dl
  802891:	88 10                	mov    %dl,(%eax)
	    left->is_free=1;
  802893:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802896:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =foundLevel;
  80289a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80289d:	8a 55 f6             	mov    -0xa(%ebp),%dl
  8028a0:	88 10                	mov    %dl,(%eax)
	    right->is_free =1;
  8028a2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8028a5:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
  8028a9:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  8028ad:	75 14                	jne    8028c3 <alloc_block+0x2bf>
  8028af:	83 ec 04             	sub    $0x4,%esp
  8028b2:	68 94 38 80 00       	push   $0x803894
  8028b7:	6a 63                	push   $0x63
  8028b9:	68 b7 38 80 00       	push   $0x8038b7
  8028be:	e8 e5 04 00 00       	call   802da8 <_panic>
  8028c3:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8028c7:	c1 e0 04             	shl    $0x4,%eax
  8028ca:	05 60 40 90 00       	add    $0x904060,%eax
  8028cf:	8b 10                	mov    (%eax),%edx
  8028d1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8028d4:	89 50 02             	mov    %edx,0x2(%eax)
  8028d7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8028da:	8b 40 02             	mov    0x2(%eax),%eax
  8028dd:	85 c0                	test   %eax,%eax
  8028df:	74 16                	je     8028f7 <alloc_block+0x2f3>
  8028e1:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8028e5:	c1 e0 04             	shl    $0x4,%eax
  8028e8:	05 60 40 90 00       	add    $0x904060,%eax
  8028ed:	8b 00                	mov    (%eax),%eax
  8028ef:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8028f2:	89 50 06             	mov    %edx,0x6(%eax)
  8028f5:	eb 12                	jmp    802909 <alloc_block+0x305>
  8028f7:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8028fb:	c1 e0 04             	shl    $0x4,%eax
  8028fe:	8d 90 64 40 90 00    	lea    0x904064(%eax),%edx
  802904:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802907:	89 02                	mov    %eax,(%edx)
  802909:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  80290d:	c1 e0 04             	shl    $0x4,%eax
  802910:	8d 90 60 40 90 00    	lea    0x904060(%eax),%edx
  802916:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802919:	89 02                	mov    %eax,(%edx)
  80291b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80291e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802925:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802929:	89 c2                	mov    %eax,%edx
  80292b:	c1 e2 04             	shl    $0x4,%edx
  80292e:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802934:	8b 12                	mov    (%edx),%edx
  802936:	42                   	inc    %edx
  802937:	c1 e0 04             	shl    $0x4,%eax
  80293a:	05 6c 40 90 00       	add    $0x90406c,%eax
  80293f:	89 10                	mov    %edx,(%eax)
	    block =left;
  802941:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802944:	89 45 f0             	mov    %eax,-0x10(%ebp)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
	    foundLevel =BUDDY_UPPER_LEVEL;}

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
	while (foundLevel > wanted_level) {
  802947:	8a 45 f6             	mov    -0xa(%ebp),%al
  80294a:	3a 45 f7             	cmp    -0x9(%ebp),%al
  80294d:	0f 87 12 ff ff ff    	ja     802865 <alloc_block+0x261>
	    right->level =foundLevel;
	    right->is_free =1;
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
	    block =left;
	}
	block->level =wanted_level;
  802953:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802956:	8a 55 f7             	mov    -0x9(%ebp),%dl
  802959:	88 10                	mov    %dl,(%eax)
	block->is_free =0;
  80295b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80295e:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	return (void*)((uint8*)block +META_DATA_SIZE);
  802962:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802965:	83 c0 0a             	add    $0xa,%eax
}
  802968:	c9                   	leave  
  802969:	c3                   	ret    

0080296a <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va) {
  80296a:	55                   	push   %ebp
  80296b:	89 e5                	mov    %esp,%ebp
  80296d:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  802970:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802974:	0f 84 3c 02 00 00    	je     802bb6 <free_block+0x24c>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
  80297a:	8b 45 08             	mov    0x8(%ebp),%eax
  80297d:	83 e8 0a             	sub    $0xa,%eax
  802980:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(block->is_free ==1) return;
  802983:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802986:	8a 40 01             	mov    0x1(%eax),%al
  802989:	3c 01                	cmp    $0x1,%al
  80298b:	0f 84 28 02 00 00    	je     802bb9 <free_block+0x24f>
	while(block->level <=BUDDY_UPPER_LEVEL){
  802991:	e9 5b 01 00 00       	jmp    802af1 <free_block+0x187>
		uint32 buddy_addr=(uint32)block ^BLOCK_SIZE(block->level);
  802996:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802999:	8a 00                	mov    (%eax),%al
  80299b:	0f b6 c0             	movzbl %al,%eax
  80299e:	ba 01 00 00 00       	mov    $0x1,%edx
  8029a3:	88 c1                	mov    %al,%cl
  8029a5:	d3 e2                	shl    %cl,%edx
  8029a7:	89 d0                	mov    %edx,%eax
  8029a9:	89 c2                	mov    %eax,%edx
  8029ab:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029ae:	31 d0                	xor    %edx,%eax
  8029b0:	89 45 f0             	mov    %eax,-0x10(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_addr;
  8029b3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029b6:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if(!buddy->is_free || buddy->level !=block->level) break;
  8029b9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8029bc:	8a 40 01             	mov    0x1(%eax),%al
  8029bf:	84 c0                	test   %al,%al
  8029c1:	0f 84 37 01 00 00    	je     802afe <free_block+0x194>
  8029c7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8029ca:	8a 10                	mov    (%eax),%dl
  8029cc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029cf:	8a 00                	mov    (%eax),%al
  8029d1:	38 c2                	cmp    %al,%dl
  8029d3:	0f 85 25 01 00 00    	jne    802afe <free_block+0x194>
		LIST_REMOVE(&(freeBlockLists[buddy->level]),buddy);
  8029d9:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8029dd:	75 14                	jne    8029f3 <free_block+0x89>
  8029df:	83 ec 04             	sub    $0x4,%esp
  8029e2:	68 cf 38 80 00       	push   $0x8038cf
  8029e7:	6a 7a                	push   $0x7a
  8029e9:	68 b7 38 80 00       	push   $0x8038b7
  8029ee:	e8 b5 03 00 00       	call   802da8 <_panic>
  8029f3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8029f6:	8b 40 02             	mov    0x2(%eax),%eax
  8029f9:	85 c0                	test   %eax,%eax
  8029fb:	74 11                	je     802a0e <free_block+0xa4>
  8029fd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a00:	8b 40 02             	mov    0x2(%eax),%eax
  802a03:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802a06:	8b 52 06             	mov    0x6(%edx),%edx
  802a09:	89 50 06             	mov    %edx,0x6(%eax)
  802a0c:	eb 19                	jmp    802a27 <free_block+0xbd>
  802a0e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a11:	8a 00                	mov    (%eax),%al
  802a13:	0f b6 d0             	movzbl %al,%edx
  802a16:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a19:	8b 40 06             	mov    0x6(%eax),%eax
  802a1c:	c1 e2 04             	shl    $0x4,%edx
  802a1f:	81 c2 64 40 90 00    	add    $0x904064,%edx
  802a25:	89 02                	mov    %eax,(%edx)
  802a27:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a2a:	8b 40 06             	mov    0x6(%eax),%eax
  802a2d:	85 c0                	test   %eax,%eax
  802a2f:	74 11                	je     802a42 <free_block+0xd8>
  802a31:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a34:	8b 40 06             	mov    0x6(%eax),%eax
  802a37:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802a3a:	8b 52 02             	mov    0x2(%edx),%edx
  802a3d:	89 50 02             	mov    %edx,0x2(%eax)
  802a40:	eb 19                	jmp    802a5b <free_block+0xf1>
  802a42:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a45:	8a 00                	mov    (%eax),%al
  802a47:	0f b6 d0             	movzbl %al,%edx
  802a4a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a4d:	8b 40 02             	mov    0x2(%eax),%eax
  802a50:	c1 e2 04             	shl    $0x4,%edx
  802a53:	81 c2 60 40 90 00    	add    $0x904060,%edx
  802a59:	89 02                	mov    %eax,(%edx)
  802a5b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a5e:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802a65:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a68:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a6f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a72:	8a 00                	mov    (%eax),%al
  802a74:	0f b6 c0             	movzbl %al,%eax
  802a77:	89 c2                	mov    %eax,%edx
  802a79:	c1 e2 04             	shl    $0x4,%edx
  802a7c:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802a82:	8b 12                	mov    (%edx),%edx
  802a84:	4a                   	dec    %edx
  802a85:	c1 e0 04             	shl    $0x4,%eax
  802a88:	05 6c 40 90 00       	add    $0x90406c,%eax
  802a8d:	89 10                	mov    %edx,(%eax)
		if ((uint32)buddy <(uint32)block){
  802a8f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802a92:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a95:	39 c2                	cmp    %eax,%edx
  802a97:	73 15                	jae    802aae <free_block+0x144>
			block->level =0;
  802a99:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a9c:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  802a9f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802aa2:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			block =buddy;
  802aa6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802aa9:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802aac:	eb 0d                	jmp    802abb <free_block+0x151>
		} else {
			buddy->level =0;
  802aae:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ab1:	c6 00 00             	movb   $0x0,(%eax)
			buddy->is_free =0;
  802ab4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ab7:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		}
		if (block->level ==BUDDY_UPPER_LEVEL){
  802abb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802abe:	8a 00                	mov    (%eax),%al
  802ac0:	3c 0b                	cmp    $0xb,%al
  802ac2:	75 20                	jne    802ae4 <free_block+0x17a>
			block->level =0;
  802ac4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ac7:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  802aca:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802acd:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			delete_buddy_space((void*)block);
  802ad1:	83 ec 0c             	sub    $0xc,%esp
  802ad4:	ff 75 f4             	pushl  -0xc(%ebp)
  802ad7:	e8 23 e9 ff ff       	call   8013ff <delete_buddy_space>
  802adc:	83 c4 10             	add    $0x10,%esp
			return;
  802adf:	e9 d6 00 00 00       	jmp    802bba <free_block+0x250>
		}
		block->level++;
  802ae4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ae7:	8a 00                	mov    (%eax),%al
  802ae9:	8d 50 01             	lea    0x1(%eax),%edx
  802aec:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802aef:	88 10                	mov    %dl,(%eax)
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
	while(block->level <=BUDDY_UPPER_LEVEL){
  802af1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802af4:	8a 00                	mov    (%eax),%al
  802af6:	3c 0b                	cmp    $0xb,%al
  802af8:	0f 86 98 fe ff ff    	jbe    802996 <free_block+0x2c>
			delete_buddy_space((void*)block);
			return;
		}
		block->level++;
	}
	block->is_free =1;
  802afe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b01:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
  802b05:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802b09:	75 17                	jne    802b22 <free_block+0x1b8>
  802b0b:	83 ec 04             	sub    $0x4,%esp
  802b0e:	68 f0 38 80 00       	push   $0x8038f0
  802b13:	68 8c 00 00 00       	push   $0x8c
  802b18:	68 b7 38 80 00       	push   $0x8038b7
  802b1d:	e8 86 02 00 00       	call   802da8 <_panic>
  802b22:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b25:	8a 00                	mov    (%eax),%al
  802b27:	0f b6 c0             	movzbl %al,%eax
  802b2a:	c1 e0 04             	shl    $0x4,%eax
  802b2d:	05 64 40 90 00       	add    $0x904064,%eax
  802b32:	8b 10                	mov    (%eax),%edx
  802b34:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b37:	89 50 06             	mov    %edx,0x6(%eax)
  802b3a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b3d:	8b 40 06             	mov    0x6(%eax),%eax
  802b40:	85 c0                	test   %eax,%eax
  802b42:	74 1a                	je     802b5e <free_block+0x1f4>
  802b44:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b47:	8a 00                	mov    (%eax),%al
  802b49:	0f b6 c0             	movzbl %al,%eax
  802b4c:	c1 e0 04             	shl    $0x4,%eax
  802b4f:	05 64 40 90 00       	add    $0x904064,%eax
  802b54:	8b 00                	mov    (%eax),%eax
  802b56:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802b59:	89 50 02             	mov    %edx,0x2(%eax)
  802b5c:	eb 16                	jmp    802b74 <free_block+0x20a>
  802b5e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b61:	8a 00                	mov    (%eax),%al
  802b63:	0f b6 c0             	movzbl %al,%eax
  802b66:	c1 e0 04             	shl    $0x4,%eax
  802b69:	8d 90 60 40 90 00    	lea    0x904060(%eax),%edx
  802b6f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b72:	89 02                	mov    %eax,(%edx)
  802b74:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b77:	8a 00                	mov    (%eax),%al
  802b79:	0f b6 c0             	movzbl %al,%eax
  802b7c:	c1 e0 04             	shl    $0x4,%eax
  802b7f:	8d 90 64 40 90 00    	lea    0x904064(%eax),%edx
  802b85:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b88:	89 02                	mov    %eax,(%edx)
  802b8a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b8d:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802b94:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b97:	8a 00                	mov    (%eax),%al
  802b99:	0f b6 c0             	movzbl %al,%eax
  802b9c:	89 c2                	mov    %eax,%edx
  802b9e:	c1 e2 04             	shl    $0x4,%edx
  802ba1:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802ba7:	8b 12                	mov    (%edx),%edx
  802ba9:	42                   	inc    %edx
  802baa:	c1 e0 04             	shl    $0x4,%eax
  802bad:	05 6c 40 90 00       	add    $0x90406c,%eax
  802bb2:	89 10                	mov    %edx,(%eax)
  802bb4:	eb 04                	jmp    802bba <free_block+0x250>
void free_block(void *va) {
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  802bb6:	90                   	nop
  802bb7:	eb 01                	jmp    802bba <free_block+0x250>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
  802bb9:	90                   	nop
		}
		block->level++;
	}
	block->is_free =1;
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
}
  802bba:	c9                   	leave  
  802bbb:	c3                   	ret    

00802bbc <realloc_block>:
//=================================================================================//

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize) {
  802bbc:	55                   	push   %ebp
  802bbd:	89 e5                	mov    %esp,%ebp
  802bbf:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if (va == NULL) return alloc_block(newSize);
  802bc2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802bc6:	75 13                	jne    802bdb <realloc_block+0x1f>
  802bc8:	83 ec 0c             	sub    $0xc,%esp
  802bcb:	ff 75 0c             	pushl  0xc(%ebp)
  802bce:	e8 31 fa ff ff       	call   802604 <alloc_block>
  802bd3:	83 c4 10             	add    $0x10,%esp
  802bd6:	e9 cb 01 00 00       	jmp    802da6 <realloc_block+0x1ea>
	if (newSize == 0) {
  802bdb:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802bdf:	75 18                	jne    802bf9 <realloc_block+0x3d>
		free_block(va);
  802be1:	83 ec 0c             	sub    $0xc,%esp
  802be4:	ff 75 08             	pushl  0x8(%ebp)
  802be7:	e8 7e fd ff ff       	call   80296a <free_block>
  802bec:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802bef:	b8 00 00 00 00       	mov    $0x0,%eax
  802bf4:	e9 ad 01 00 00       	jmp    802da6 <realloc_block+0x1ea>
	}
	if (newSize > DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE) return NULL;
  802bf9:	81 7d 0c f6 07 00 00 	cmpl   $0x7f6,0xc(%ebp)
  802c00:	76 0a                	jbe    802c0c <realloc_block+0x50>
  802c02:	b8 00 00 00 00       	mov    $0x0,%eax
  802c07:	e9 9a 01 00 00       	jmp    802da6 <realloc_block+0x1ea>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  802c0c:	8b 45 08             	mov    0x8(%ebp),%eax
  802c0f:	83 e8 0a             	sub    $0xa,%eax
  802c12:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 totalSize = newSize + META_DATA_SIZE;
  802c15:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c18:	83 c0 0a             	add    $0xa,%eax
  802c1b:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 newLevel = BUDDY_LOWER_LEVEL;
  802c1e:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
  802c22:	eb 07                	jmp    802c2b <realloc_block+0x6f>
  802c24:	8a 45 f7             	mov    -0x9(%ebp),%al
  802c27:	40                   	inc    %eax
  802c28:	88 45 f7             	mov    %al,-0x9(%ebp)
  802c2b:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  802c2f:	ba 01 00 00 00       	mov    $0x1,%edx
  802c34:	88 c1                	mov    %al,%cl
  802c36:	d3 e2                	shl    %cl,%edx
  802c38:	89 d0                	mov    %edx,%eax
  802c3a:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802c3d:	72 e5                	jb     802c24 <realloc_block+0x68>
	if (newLevel <= block->level) {
  802c3f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c42:	8a 00                	mov    (%eax),%al
  802c44:	3a 45 f7             	cmp    -0x9(%ebp),%al
  802c47:	0f 82 02 01 00 00    	jb     802d4f <realloc_block+0x193>
		while (block->level > newLevel) {
  802c4d:	e9 ea 00 00 00       	jmp    802d3c <realloc_block+0x180>
			block->level--;
  802c52:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c55:	8a 00                	mov    (%eax),%al
  802c57:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c5a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c5d:	88 10                	mov    %dl,(%eax)
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
  802c5f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c62:	8a 00                	mov    (%eax),%al
  802c64:	0f b6 c0             	movzbl %al,%eax
  802c67:	ba 01 00 00 00       	mov    $0x1,%edx
  802c6c:	88 c1                	mov    %al,%cl
  802c6e:	d3 e2                	shl    %cl,%edx
  802c70:	89 d0                	mov    %edx,%eax
  802c72:	89 c2                	mov    %eax,%edx
  802c74:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c77:	01 d0                	add    %edx,%eax
  802c79:	89 45 e8             	mov    %eax,-0x18(%ebp)
			right->level = block->level;
  802c7c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c7f:	8a 10                	mov    (%eax),%dl
  802c81:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c84:	88 10                	mov    %dl,(%eax)
			right->is_free = 1;
  802c86:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c89:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
  802c8d:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802c91:	75 17                	jne    802caa <realloc_block+0xee>
  802c93:	83 ec 04             	sub    $0x4,%esp
  802c96:	68 94 38 80 00       	push   $0x803894
  802c9b:	68 ab 00 00 00       	push   $0xab
  802ca0:	68 b7 38 80 00       	push   $0x8038b7
  802ca5:	e8 fe 00 00 00       	call   802da8 <_panic>
  802caa:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802cad:	8a 00                	mov    (%eax),%al
  802caf:	0f b6 c0             	movzbl %al,%eax
  802cb2:	c1 e0 04             	shl    $0x4,%eax
  802cb5:	05 60 40 90 00       	add    $0x904060,%eax
  802cba:	8b 10                	mov    (%eax),%edx
  802cbc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802cbf:	89 50 02             	mov    %edx,0x2(%eax)
  802cc2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802cc5:	8b 40 02             	mov    0x2(%eax),%eax
  802cc8:	85 c0                	test   %eax,%eax
  802cca:	74 1a                	je     802ce6 <realloc_block+0x12a>
  802ccc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ccf:	8a 00                	mov    (%eax),%al
  802cd1:	0f b6 c0             	movzbl %al,%eax
  802cd4:	c1 e0 04             	shl    $0x4,%eax
  802cd7:	05 60 40 90 00       	add    $0x904060,%eax
  802cdc:	8b 00                	mov    (%eax),%eax
  802cde:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802ce1:	89 50 06             	mov    %edx,0x6(%eax)
  802ce4:	eb 16                	jmp    802cfc <realloc_block+0x140>
  802ce6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ce9:	8a 00                	mov    (%eax),%al
  802ceb:	0f b6 c0             	movzbl %al,%eax
  802cee:	c1 e0 04             	shl    $0x4,%eax
  802cf1:	8d 90 64 40 90 00    	lea    0x904064(%eax),%edx
  802cf7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802cfa:	89 02                	mov    %eax,(%edx)
  802cfc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802cff:	8a 00                	mov    (%eax),%al
  802d01:	0f b6 c0             	movzbl %al,%eax
  802d04:	c1 e0 04             	shl    $0x4,%eax
  802d07:	8d 90 60 40 90 00    	lea    0x904060(%eax),%edx
  802d0d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d10:	89 02                	mov    %eax,(%edx)
  802d12:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d15:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d1c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d1f:	8a 00                	mov    (%eax),%al
  802d21:	0f b6 c0             	movzbl %al,%eax
  802d24:	89 c2                	mov    %eax,%edx
  802d26:	c1 e2 04             	shl    $0x4,%edx
  802d29:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802d2f:	8b 12                	mov    (%edx),%edx
  802d31:	42                   	inc    %edx
  802d32:	c1 e0 04             	shl    $0x4,%eax
  802d35:	05 6c 40 90 00       	add    $0x90406c,%eax
  802d3a:	89 10                	mov    %edx,(%eax)
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
	uint32 totalSize = newSize + META_DATA_SIZE;
	uint8 newLevel = BUDDY_LOWER_LEVEL;
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
	if (newLevel <= block->level) {
		while (block->level > newLevel) {
  802d3c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d3f:	8a 00                	mov    (%eax),%al
  802d41:	3a 45 f7             	cmp    -0x9(%ebp),%al
  802d44:	0f 87 08 ff ff ff    	ja     802c52 <realloc_block+0x96>
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
			right->level = block->level;
			right->is_free = 1;
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
		}
		return va;
  802d4a:	8b 45 08             	mov    0x8(%ebp),%eax
  802d4d:	eb 57                	jmp    802da6 <realloc_block+0x1ea>
	}
	void *newVA = alloc_block(newSize);
  802d4f:	83 ec 0c             	sub    $0xc,%esp
  802d52:	ff 75 0c             	pushl  0xc(%ebp)
  802d55:	e8 aa f8 ff ff       	call   802604 <alloc_block>
  802d5a:	83 c4 10             	add    $0x10,%esp
  802d5d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (newVA == NULL) return NULL;
  802d60:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802d64:	75 07                	jne    802d6d <realloc_block+0x1b1>
  802d66:	b8 00 00 00 00       	mov    $0x0,%eax
  802d6b:	eb 39                	jmp    802da6 <realloc_block+0x1ea>
	memcpy(newVA, va, BLOCK_SIZE(block->level) - META_DATA_SIZE);
  802d6d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d70:	8a 00                	mov    (%eax),%al
  802d72:	0f b6 c0             	movzbl %al,%eax
  802d75:	ba 01 00 00 00       	mov    $0x1,%edx
  802d7a:	88 c1                	mov    %al,%cl
  802d7c:	d3 e2                	shl    %cl,%edx
  802d7e:	89 d0                	mov    %edx,%eax
  802d80:	83 e8 0a             	sub    $0xa,%eax
  802d83:	83 ec 04             	sub    $0x4,%esp
  802d86:	50                   	push   %eax
  802d87:	ff 75 08             	pushl  0x8(%ebp)
  802d8a:	ff 75 e4             	pushl  -0x1c(%ebp)
  802d8d:	e8 6c e0 ff ff       	call   800dfe <memcpy>
  802d92:	83 c4 10             	add    $0x10,%esp
	free_block(va);
  802d95:	83 ec 0c             	sub    $0xc,%esp
  802d98:	ff 75 08             	pushl  0x8(%ebp)
  802d9b:	e8 ca fb ff ff       	call   80296a <free_block>
  802da0:	83 c4 10             	add    $0x10,%esp
	return newVA;
  802da3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
}
  802da6:	c9                   	leave  
  802da7:	c3                   	ret    

00802da8 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  802da8:	55                   	push   %ebp
  802da9:	89 e5                	mov    %esp,%ebp
  802dab:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  802dae:	8d 45 10             	lea    0x10(%ebp),%eax
  802db1:	83 c0 04             	add    $0x4,%eax
  802db4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  802db7:	a1 2c 41 90 00       	mov    0x90412c,%eax
  802dbc:	85 c0                	test   %eax,%eax
  802dbe:	74 16                	je     802dd6 <_panic+0x2e>
		cprintf("%s: ", argv0);
  802dc0:	a1 2c 41 90 00       	mov    0x90412c,%eax
  802dc5:	83 ec 08             	sub    $0x8,%esp
  802dc8:	50                   	push   %eax
  802dc9:	68 14 39 80 00       	push   $0x803914
  802dce:	e8 c1 d6 ff ff       	call   800494 <cprintf>
  802dd3:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  802dd6:	a1 04 40 80 00       	mov    0x804004,%eax
  802ddb:	83 ec 0c             	sub    $0xc,%esp
  802dde:	ff 75 0c             	pushl  0xc(%ebp)
  802de1:	ff 75 08             	pushl  0x8(%ebp)
  802de4:	50                   	push   %eax
  802de5:	68 1c 39 80 00       	push   $0x80391c
  802dea:	6a 74                	push   $0x74
  802dec:	e8 d0 d6 ff ff       	call   8004c1 <cprintf_colored>
  802df1:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802df4:	8b 45 10             	mov    0x10(%ebp),%eax
  802df7:	83 ec 08             	sub    $0x8,%esp
  802dfa:	ff 75 f4             	pushl  -0xc(%ebp)
  802dfd:	50                   	push   %eax
  802dfe:	e8 22 d6 ff ff       	call   800425 <vcprintf>
  802e03:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802e06:	83 ec 08             	sub    $0x8,%esp
  802e09:	6a 00                	push   $0x0
  802e0b:	68 44 39 80 00       	push   $0x803944
  802e10:	e8 10 d6 ff ff       	call   800425 <vcprintf>
  802e15:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802e18:	e8 89 d5 ff ff       	call   8003a6 <exit>

	// should not return here
	while (1) ;
  802e1d:	eb fe                	jmp    802e1d <_panic+0x75>

00802e1f <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802e1f:	55                   	push   %ebp
  802e20:	89 e5                	mov    %esp,%ebp
  802e22:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802e25:	a1 20 40 80 00       	mov    0x804020,%eax
  802e2a:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802e30:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e33:	39 c2                	cmp    %eax,%edx
  802e35:	74 14                	je     802e4b <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802e37:	83 ec 04             	sub    $0x4,%esp
  802e3a:	68 48 39 80 00       	push   $0x803948
  802e3f:	6a 26                	push   $0x26
  802e41:	68 94 39 80 00       	push   $0x803994
  802e46:	e8 5d ff ff ff       	call   802da8 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802e4b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802e52:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802e59:	e9 c5 00 00 00       	jmp    802f23 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  802e5e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e61:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802e68:	8b 45 08             	mov    0x8(%ebp),%eax
  802e6b:	01 d0                	add    %edx,%eax
  802e6d:	8b 00                	mov    (%eax),%eax
  802e6f:	85 c0                	test   %eax,%eax
  802e71:	75 08                	jne    802e7b <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802e73:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802e76:	e9 a5 00 00 00       	jmp    802f20 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  802e7b:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802e82:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  802e89:	eb 69                	jmp    802ef4 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  802e8b:	a1 20 40 80 00       	mov    0x804020,%eax
  802e90:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802e96:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802e99:	89 d0                	mov    %edx,%eax
  802e9b:	01 c0                	add    %eax,%eax
  802e9d:	01 d0                	add    %edx,%eax
  802e9f:	c1 e0 03             	shl    $0x3,%eax
  802ea2:	01 c8                	add    %ecx,%eax
  802ea4:	8a 40 04             	mov    0x4(%eax),%al
  802ea7:	84 c0                	test   %al,%al
  802ea9:	75 46                	jne    802ef1 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802eab:	a1 20 40 80 00       	mov    0x804020,%eax
  802eb0:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802eb6:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802eb9:	89 d0                	mov    %edx,%eax
  802ebb:	01 c0                	add    %eax,%eax
  802ebd:	01 d0                	add    %edx,%eax
  802ebf:	c1 e0 03             	shl    $0x3,%eax
  802ec2:	01 c8                	add    %ecx,%eax
  802ec4:	8b 00                	mov    (%eax),%eax
  802ec6:	89 45 dc             	mov    %eax,-0x24(%ebp)
  802ec9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802ecc:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802ed1:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  802ed3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ed6:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  802edd:	8b 45 08             	mov    0x8(%ebp),%eax
  802ee0:	01 c8                	add    %ecx,%eax
  802ee2:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802ee4:	39 c2                	cmp    %eax,%edx
  802ee6:	75 09                	jne    802ef1 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  802ee8:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  802eef:	eb 15                	jmp    802f06 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802ef1:	ff 45 e8             	incl   -0x18(%ebp)
  802ef4:	a1 20 40 80 00       	mov    0x804020,%eax
  802ef9:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802eff:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f02:	39 c2                	cmp    %eax,%edx
  802f04:	77 85                	ja     802e8b <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  802f06:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802f0a:	75 14                	jne    802f20 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  802f0c:	83 ec 04             	sub    $0x4,%esp
  802f0f:	68 a0 39 80 00       	push   $0x8039a0
  802f14:	6a 3a                	push   $0x3a
  802f16:	68 94 39 80 00       	push   $0x803994
  802f1b:	e8 88 fe ff ff       	call   802da8 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  802f20:	ff 45 f0             	incl   -0x10(%ebp)
  802f23:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f26:	3b 45 0c             	cmp    0xc(%ebp),%eax
  802f29:	0f 8c 2f ff ff ff    	jl     802e5e <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  802f2f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802f36:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  802f3d:	eb 26                	jmp    802f65 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  802f3f:	a1 20 40 80 00       	mov    0x804020,%eax
  802f44:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802f4a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802f4d:	89 d0                	mov    %edx,%eax
  802f4f:	01 c0                	add    %eax,%eax
  802f51:	01 d0                	add    %edx,%eax
  802f53:	c1 e0 03             	shl    $0x3,%eax
  802f56:	01 c8                	add    %ecx,%eax
  802f58:	8a 40 04             	mov    0x4(%eax),%al
  802f5b:	3c 01                	cmp    $0x1,%al
  802f5d:	75 03                	jne    802f62 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  802f5f:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802f62:	ff 45 e0             	incl   -0x20(%ebp)
  802f65:	a1 20 40 80 00       	mov    0x804020,%eax
  802f6a:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802f70:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802f73:	39 c2                	cmp    %eax,%edx
  802f75:	77 c8                	ja     802f3f <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  802f77:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f7a:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  802f7d:	74 14                	je     802f93 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  802f7f:	83 ec 04             	sub    $0x4,%esp
  802f82:	68 f4 39 80 00       	push   $0x8039f4
  802f87:	6a 44                	push   $0x44
  802f89:	68 94 39 80 00       	push   $0x803994
  802f8e:	e8 15 fe ff ff       	call   802da8 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  802f93:	90                   	nop
  802f94:	c9                   	leave  
  802f95:	c3                   	ret    
  802f96:	66 90                	xchg   %ax,%ax

00802f98 <__udivdi3>:
  802f98:	55                   	push   %ebp
  802f99:	57                   	push   %edi
  802f9a:	56                   	push   %esi
  802f9b:	53                   	push   %ebx
  802f9c:	83 ec 1c             	sub    $0x1c,%esp
  802f9f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802fa3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802fa7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802fab:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802faf:	89 ca                	mov    %ecx,%edx
  802fb1:	89 f8                	mov    %edi,%eax
  802fb3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802fb7:	85 f6                	test   %esi,%esi
  802fb9:	75 2d                	jne    802fe8 <__udivdi3+0x50>
  802fbb:	39 cf                	cmp    %ecx,%edi
  802fbd:	77 65                	ja     803024 <__udivdi3+0x8c>
  802fbf:	89 fd                	mov    %edi,%ebp
  802fc1:	85 ff                	test   %edi,%edi
  802fc3:	75 0b                	jne    802fd0 <__udivdi3+0x38>
  802fc5:	b8 01 00 00 00       	mov    $0x1,%eax
  802fca:	31 d2                	xor    %edx,%edx
  802fcc:	f7 f7                	div    %edi
  802fce:	89 c5                	mov    %eax,%ebp
  802fd0:	31 d2                	xor    %edx,%edx
  802fd2:	89 c8                	mov    %ecx,%eax
  802fd4:	f7 f5                	div    %ebp
  802fd6:	89 c1                	mov    %eax,%ecx
  802fd8:	89 d8                	mov    %ebx,%eax
  802fda:	f7 f5                	div    %ebp
  802fdc:	89 cf                	mov    %ecx,%edi
  802fde:	89 fa                	mov    %edi,%edx
  802fe0:	83 c4 1c             	add    $0x1c,%esp
  802fe3:	5b                   	pop    %ebx
  802fe4:	5e                   	pop    %esi
  802fe5:	5f                   	pop    %edi
  802fe6:	5d                   	pop    %ebp
  802fe7:	c3                   	ret    
  802fe8:	39 ce                	cmp    %ecx,%esi
  802fea:	77 28                	ja     803014 <__udivdi3+0x7c>
  802fec:	0f bd fe             	bsr    %esi,%edi
  802fef:	83 f7 1f             	xor    $0x1f,%edi
  802ff2:	75 40                	jne    803034 <__udivdi3+0x9c>
  802ff4:	39 ce                	cmp    %ecx,%esi
  802ff6:	72 0a                	jb     803002 <__udivdi3+0x6a>
  802ff8:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802ffc:	0f 87 9e 00 00 00    	ja     8030a0 <__udivdi3+0x108>
  803002:	b8 01 00 00 00       	mov    $0x1,%eax
  803007:	89 fa                	mov    %edi,%edx
  803009:	83 c4 1c             	add    $0x1c,%esp
  80300c:	5b                   	pop    %ebx
  80300d:	5e                   	pop    %esi
  80300e:	5f                   	pop    %edi
  80300f:	5d                   	pop    %ebp
  803010:	c3                   	ret    
  803011:	8d 76 00             	lea    0x0(%esi),%esi
  803014:	31 ff                	xor    %edi,%edi
  803016:	31 c0                	xor    %eax,%eax
  803018:	89 fa                	mov    %edi,%edx
  80301a:	83 c4 1c             	add    $0x1c,%esp
  80301d:	5b                   	pop    %ebx
  80301e:	5e                   	pop    %esi
  80301f:	5f                   	pop    %edi
  803020:	5d                   	pop    %ebp
  803021:	c3                   	ret    
  803022:	66 90                	xchg   %ax,%ax
  803024:	89 d8                	mov    %ebx,%eax
  803026:	f7 f7                	div    %edi
  803028:	31 ff                	xor    %edi,%edi
  80302a:	89 fa                	mov    %edi,%edx
  80302c:	83 c4 1c             	add    $0x1c,%esp
  80302f:	5b                   	pop    %ebx
  803030:	5e                   	pop    %esi
  803031:	5f                   	pop    %edi
  803032:	5d                   	pop    %ebp
  803033:	c3                   	ret    
  803034:	bd 20 00 00 00       	mov    $0x20,%ebp
  803039:	89 eb                	mov    %ebp,%ebx
  80303b:	29 fb                	sub    %edi,%ebx
  80303d:	89 f9                	mov    %edi,%ecx
  80303f:	d3 e6                	shl    %cl,%esi
  803041:	89 c5                	mov    %eax,%ebp
  803043:	88 d9                	mov    %bl,%cl
  803045:	d3 ed                	shr    %cl,%ebp
  803047:	89 e9                	mov    %ebp,%ecx
  803049:	09 f1                	or     %esi,%ecx
  80304b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80304f:	89 f9                	mov    %edi,%ecx
  803051:	d3 e0                	shl    %cl,%eax
  803053:	89 c5                	mov    %eax,%ebp
  803055:	89 d6                	mov    %edx,%esi
  803057:	88 d9                	mov    %bl,%cl
  803059:	d3 ee                	shr    %cl,%esi
  80305b:	89 f9                	mov    %edi,%ecx
  80305d:	d3 e2                	shl    %cl,%edx
  80305f:	8b 44 24 08          	mov    0x8(%esp),%eax
  803063:	88 d9                	mov    %bl,%cl
  803065:	d3 e8                	shr    %cl,%eax
  803067:	09 c2                	or     %eax,%edx
  803069:	89 d0                	mov    %edx,%eax
  80306b:	89 f2                	mov    %esi,%edx
  80306d:	f7 74 24 0c          	divl   0xc(%esp)
  803071:	89 d6                	mov    %edx,%esi
  803073:	89 c3                	mov    %eax,%ebx
  803075:	f7 e5                	mul    %ebp
  803077:	39 d6                	cmp    %edx,%esi
  803079:	72 19                	jb     803094 <__udivdi3+0xfc>
  80307b:	74 0b                	je     803088 <__udivdi3+0xf0>
  80307d:	89 d8                	mov    %ebx,%eax
  80307f:	31 ff                	xor    %edi,%edi
  803081:	e9 58 ff ff ff       	jmp    802fde <__udivdi3+0x46>
  803086:	66 90                	xchg   %ax,%ax
  803088:	8b 54 24 08          	mov    0x8(%esp),%edx
  80308c:	89 f9                	mov    %edi,%ecx
  80308e:	d3 e2                	shl    %cl,%edx
  803090:	39 c2                	cmp    %eax,%edx
  803092:	73 e9                	jae    80307d <__udivdi3+0xe5>
  803094:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803097:	31 ff                	xor    %edi,%edi
  803099:	e9 40 ff ff ff       	jmp    802fde <__udivdi3+0x46>
  80309e:	66 90                	xchg   %ax,%ax
  8030a0:	31 c0                	xor    %eax,%eax
  8030a2:	e9 37 ff ff ff       	jmp    802fde <__udivdi3+0x46>
  8030a7:	90                   	nop

008030a8 <__umoddi3>:
  8030a8:	55                   	push   %ebp
  8030a9:	57                   	push   %edi
  8030aa:	56                   	push   %esi
  8030ab:	53                   	push   %ebx
  8030ac:	83 ec 1c             	sub    $0x1c,%esp
  8030af:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8030b3:	8b 74 24 34          	mov    0x34(%esp),%esi
  8030b7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8030bb:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8030bf:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8030c3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8030c7:	89 f3                	mov    %esi,%ebx
  8030c9:	89 fa                	mov    %edi,%edx
  8030cb:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8030cf:	89 34 24             	mov    %esi,(%esp)
  8030d2:	85 c0                	test   %eax,%eax
  8030d4:	75 1a                	jne    8030f0 <__umoddi3+0x48>
  8030d6:	39 f7                	cmp    %esi,%edi
  8030d8:	0f 86 a2 00 00 00    	jbe    803180 <__umoddi3+0xd8>
  8030de:	89 c8                	mov    %ecx,%eax
  8030e0:	89 f2                	mov    %esi,%edx
  8030e2:	f7 f7                	div    %edi
  8030e4:	89 d0                	mov    %edx,%eax
  8030e6:	31 d2                	xor    %edx,%edx
  8030e8:	83 c4 1c             	add    $0x1c,%esp
  8030eb:	5b                   	pop    %ebx
  8030ec:	5e                   	pop    %esi
  8030ed:	5f                   	pop    %edi
  8030ee:	5d                   	pop    %ebp
  8030ef:	c3                   	ret    
  8030f0:	39 f0                	cmp    %esi,%eax
  8030f2:	0f 87 ac 00 00 00    	ja     8031a4 <__umoddi3+0xfc>
  8030f8:	0f bd e8             	bsr    %eax,%ebp
  8030fb:	83 f5 1f             	xor    $0x1f,%ebp
  8030fe:	0f 84 ac 00 00 00    	je     8031b0 <__umoddi3+0x108>
  803104:	bf 20 00 00 00       	mov    $0x20,%edi
  803109:	29 ef                	sub    %ebp,%edi
  80310b:	89 fe                	mov    %edi,%esi
  80310d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803111:	89 e9                	mov    %ebp,%ecx
  803113:	d3 e0                	shl    %cl,%eax
  803115:	89 d7                	mov    %edx,%edi
  803117:	89 f1                	mov    %esi,%ecx
  803119:	d3 ef                	shr    %cl,%edi
  80311b:	09 c7                	or     %eax,%edi
  80311d:	89 e9                	mov    %ebp,%ecx
  80311f:	d3 e2                	shl    %cl,%edx
  803121:	89 14 24             	mov    %edx,(%esp)
  803124:	89 d8                	mov    %ebx,%eax
  803126:	d3 e0                	shl    %cl,%eax
  803128:	89 c2                	mov    %eax,%edx
  80312a:	8b 44 24 08          	mov    0x8(%esp),%eax
  80312e:	d3 e0                	shl    %cl,%eax
  803130:	89 44 24 04          	mov    %eax,0x4(%esp)
  803134:	8b 44 24 08          	mov    0x8(%esp),%eax
  803138:	89 f1                	mov    %esi,%ecx
  80313a:	d3 e8                	shr    %cl,%eax
  80313c:	09 d0                	or     %edx,%eax
  80313e:	d3 eb                	shr    %cl,%ebx
  803140:	89 da                	mov    %ebx,%edx
  803142:	f7 f7                	div    %edi
  803144:	89 d3                	mov    %edx,%ebx
  803146:	f7 24 24             	mull   (%esp)
  803149:	89 c6                	mov    %eax,%esi
  80314b:	89 d1                	mov    %edx,%ecx
  80314d:	39 d3                	cmp    %edx,%ebx
  80314f:	0f 82 87 00 00 00    	jb     8031dc <__umoddi3+0x134>
  803155:	0f 84 91 00 00 00    	je     8031ec <__umoddi3+0x144>
  80315b:	8b 54 24 04          	mov    0x4(%esp),%edx
  80315f:	29 f2                	sub    %esi,%edx
  803161:	19 cb                	sbb    %ecx,%ebx
  803163:	89 d8                	mov    %ebx,%eax
  803165:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803169:	d3 e0                	shl    %cl,%eax
  80316b:	89 e9                	mov    %ebp,%ecx
  80316d:	d3 ea                	shr    %cl,%edx
  80316f:	09 d0                	or     %edx,%eax
  803171:	89 e9                	mov    %ebp,%ecx
  803173:	d3 eb                	shr    %cl,%ebx
  803175:	89 da                	mov    %ebx,%edx
  803177:	83 c4 1c             	add    $0x1c,%esp
  80317a:	5b                   	pop    %ebx
  80317b:	5e                   	pop    %esi
  80317c:	5f                   	pop    %edi
  80317d:	5d                   	pop    %ebp
  80317e:	c3                   	ret    
  80317f:	90                   	nop
  803180:	89 fd                	mov    %edi,%ebp
  803182:	85 ff                	test   %edi,%edi
  803184:	75 0b                	jne    803191 <__umoddi3+0xe9>
  803186:	b8 01 00 00 00       	mov    $0x1,%eax
  80318b:	31 d2                	xor    %edx,%edx
  80318d:	f7 f7                	div    %edi
  80318f:	89 c5                	mov    %eax,%ebp
  803191:	89 f0                	mov    %esi,%eax
  803193:	31 d2                	xor    %edx,%edx
  803195:	f7 f5                	div    %ebp
  803197:	89 c8                	mov    %ecx,%eax
  803199:	f7 f5                	div    %ebp
  80319b:	89 d0                	mov    %edx,%eax
  80319d:	e9 44 ff ff ff       	jmp    8030e6 <__umoddi3+0x3e>
  8031a2:	66 90                	xchg   %ax,%ax
  8031a4:	89 c8                	mov    %ecx,%eax
  8031a6:	89 f2                	mov    %esi,%edx
  8031a8:	83 c4 1c             	add    $0x1c,%esp
  8031ab:	5b                   	pop    %ebx
  8031ac:	5e                   	pop    %esi
  8031ad:	5f                   	pop    %edi
  8031ae:	5d                   	pop    %ebp
  8031af:	c3                   	ret    
  8031b0:	3b 04 24             	cmp    (%esp),%eax
  8031b3:	72 06                	jb     8031bb <__umoddi3+0x113>
  8031b5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8031b9:	77 0f                	ja     8031ca <__umoddi3+0x122>
  8031bb:	89 f2                	mov    %esi,%edx
  8031bd:	29 f9                	sub    %edi,%ecx
  8031bf:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8031c3:	89 14 24             	mov    %edx,(%esp)
  8031c6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8031ca:	8b 44 24 04          	mov    0x4(%esp),%eax
  8031ce:	8b 14 24             	mov    (%esp),%edx
  8031d1:	83 c4 1c             	add    $0x1c,%esp
  8031d4:	5b                   	pop    %ebx
  8031d5:	5e                   	pop    %esi
  8031d6:	5f                   	pop    %edi
  8031d7:	5d                   	pop    %ebp
  8031d8:	c3                   	ret    
  8031d9:	8d 76 00             	lea    0x0(%esi),%esi
  8031dc:	2b 04 24             	sub    (%esp),%eax
  8031df:	19 fa                	sbb    %edi,%edx
  8031e1:	89 d1                	mov    %edx,%ecx
  8031e3:	89 c6                	mov    %eax,%esi
  8031e5:	e9 71 ff ff ff       	jmp    80315b <__umoddi3+0xb3>
  8031ea:	66 90                	xchg   %ax,%ax
  8031ec:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8031f0:	72 ea                	jb     8031dc <__umoddi3+0x134>
  8031f2:	89 d9                	mov    %ebx,%ecx
  8031f4:	e9 62 ff ff ff       	jmp    80315b <__umoddi3+0xb3>
