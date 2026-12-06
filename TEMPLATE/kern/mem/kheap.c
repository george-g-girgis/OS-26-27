#include "kheap.h"

#include <inc/memlayout.h>
#include <inc/dynamic_allocator.h>
#include <kern/conc/sleeplock.h>
#include <kern/proc/user_environment.h>
#include <kern/mem/memory_manager.h>
#include "../conc/kspinlock.h"
#include "../conc/ksemaphore.h"
#include <kern/cpu/cpu.h>
static struct kspinlock khl;
/************************************************************************************/
//==================================================================================//
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.GM#2] KERNEL HEAP - [0] GIVEN FUNCTIONS
//==============================================
// [1] INITIALIZE KERNEL HEAP:
//==============================================
void kheap_init()
{init_kspinlock(&khl, "kheap lock");
	//==================================================================================
	//DON'T CHANGE THESE LINES==========================================================
	//==================================================================================
	{
		buddy_init();
		set_kheap_strategy(KHP_PLACE_CUSTOMFIT);
		kheapPageAllocStart = KERNEL_HEAP_START;
		kheapPageAllocBreak = KERNEL_HEAP_START;
	}
	//==================================================================================
	//==================================================================================
}
/************************************************************************************/

//==================================================================================//
//============================ REQUIRED FUNCTIONS ==================================//
//==================================================================================//
/**************************************************/
/* BLOCK ALLOCATOR */
/**************************************************/
#define KHEAP_MAX_FRAMES 65536

static uint32 frameToVA[KHEAP_MAX_FRAMES];

static void kheap_record_mapping(uint32 va, struct FrameInfo *fi){
	uint32 ppn=PPN(to_physical_address(fi));
	if (ppn<KHEAP_MAX_FRAMES){
	    acquire_kspinlock(&khl);
        frameToVA[ppn]=va;
        release_kspinlock(&khl);}}

static void kheap_clear_mapping(struct FrameInfo *fi){
	uint32 ppn=PPN(to_physical_address(fi));
	if (ppn<KHEAP_MAX_FRAMES){
        acquire_kspinlock(&khl);
        frameToVA[ppn]=0;
        release_kspinlock(&khl);}}

#define KHEAP_PAGES ((KERNEL_HEAP_MAX - KERNEL_HEAP_START) / PAGE_SIZE)

#define PG_NONE   0
#define PG_USED   1
#define PG_BUDDY  2
#define PG_FREE   3
#define NO_AREA   0xFFFF

struct PageInfo
{
	uint16 numPages;
	uint16 type;
	uint16 next;
};

static struct PageInfo pageInfo[KHEAP_PAGES];
static uint16 freeHead = NO_AREA;

static inline uint32 va_to_index(uint32 va)
{
	return (va - KERNEL_HEAP_START) / PAGE_SIZE;
}

static inline uint32 index_to_va(uint32 index)
{
	return KERNEL_HEAP_START + index * PAGE_SIZE;
}
static void add_free_area(uint32 start, uint32 n)
{
	pageInfo[start].numPages = 0;
	pageInfo[start].type = PG_NONE;
	pageInfo[start].next = NO_AREA;

	uint32 pp = NO_AREA;
	uint32 prev = NO_AREA;
	uint32 cur = freeHead;

	while (cur != NO_AREA && cur < start)
	{
		pp = prev;
		prev = cur;
		cur = pageInfo[cur].next;
	}

	if (cur != NO_AREA && start + n == cur)
	{
		n += pageInfo[cur].numPages;
		uint32 after = pageInfo[cur].next;
		pageInfo[cur].numPages = 0;
		pageInfo[cur].type = PG_NONE;
		pageInfo[cur].next = NO_AREA;
		cur = after;
	}

	int mergePrev = (prev != NO_AREA && prev + pageInfo[prev].numPages == start);

	if (index_to_va(start + n) == kheapPageAllocBreak)
	{
		if (mergePrev)
		{
			kheapPageAllocBreak = index_to_va(prev);
			if (pp == NO_AREA)
				freeHead = NO_AREA;
			else
				pageInfo[pp].next = NO_AREA;
			pageInfo[prev].numPages = 0;
			pageInfo[prev].type = PG_NONE;
			pageInfo[prev].next = NO_AREA;
		}
		else
		{
			kheapPageAllocBreak = index_to_va(start);
		}
		return;
	}

	if (mergePrev)
	{
		pageInfo[prev].numPages += n;
		pageInfo[prev].next = cur;
	}
	else
	{
		pageInfo[start].numPages = n;
		pageInfo[start].type = PG_FREE;
		pageInfo[start].next = cur;
		if (prev == NO_AREA)
			freeHead = start;
		else
			pageInfo[prev].next = start;
	}
}
void* create_buddy_space() {
	//TODO: [PROJECT'26.GM#2] KERNEL HEAP - [4] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() not implemented");
	    void* addr=kmalloc(PAGE_SIZE);
	    if (addr==NULL)
	        return NULL;
	    uint32 pageIdx=va_to_index((uint32)addr);
	    acquire_kspinlock(&khl);
	    pageInfo[pageIdx].type=PG_BUDDY;
	    release_kspinlock(&khl);
	    return addr;}

void  delete_buddy_space(void *va) {
	//TODO: [PROJECT'26.GM#2] KERNEL HEAP - [5] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() not implemented");
	    if (va == NULL)
	        return;
	    uint32 pageVA = (uint32)va;
	    acquire_kspinlock(&khl);
	    if (pageVA<KERNEL_HEAP_START||pageVA>=kheapPageAllocBreak||pageVA%PAGE_SIZE!=0){
	        release_kspinlock(&khl);
	        panic("delete_buddy_space: invalid address");}
	    uint32 pageIdx = va_to_index(pageVA);
	    if (pageInfo[pageIdx].type != PG_BUDDY){
	        release_kspinlock(&khl);
	        panic("delete_buddy_space: not a buddy page");}
	    pageInfo[pageIdx].type = PG_USED;
        release_kspinlock(&khl);
	    kfree(va);}
/**************************************************/
/* PAGE ALLOCATOR */
/**************************************************/
void* kmalloc(unsigned int size) {
	//TODO: [PROJECT'26.GM#2] KERNEL HEAP - [6] kmalloc
	//Your code is here
    if (size==0) return NULL;
    if (size<=DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
    uint32 pNeed=size/PAGE_SIZE;
    if (size%PAGE_SIZE!=0) pNeed++;
    acquire_kspinlock(&khl);
    uint32 sel=NO_AREA;
    uint32 selPrev=NO_AREA;
    uint32 selSize=0;
    uint32 wIdx=NO_AREA;
    uint32 wPrev=NO_AREA;
    uint32 wSize=0;
    uint32 prev=NO_AREA;
    uint32 cur=freeHead;
    while (cur!=NO_AREA) {uint32 areaPg=pageInfo[cur].numPages;
        if (areaPg==pNeed){
            sel=cur;
            selPrev=prev;
            selSize=areaPg;
            break;}
        if (areaPg>pNeed && areaPg>wSize) {
        	wIdx=cur;
        	wPrev=prev;
        	wSize=areaPg;}
        prev=cur;
        cur=pageInfo[cur].next;}
    if (sel==NO_AREA && wIdx!=NO_AREA) {
        sel=wIdx;
        selPrev=wPrev;
        selSize=wSize;}
    uint32 allocIdx;
    if (sel!=NO_AREA) {
        allocIdx=sel;
        uint32 nFree=pageInfo[sel].next;
        uint32 rem=selSize-pNeed;
        if (rem==0) {
            if (selPrev==NO_AREA) freeHead=nFree;
            else pageInfo[selPrev].next=nFree;}
        else {
            uint32 rStart=sel+pNeed;
            pageInfo[rStart].numPages=rem;
            pageInfo[rStart].type=PG_FREE;
            pageInfo[rStart].next=nFree;
            if (selPrev==NO_AREA) freeHead=rStart;
            else pageInfo[selPrev].next=rStart;}}
    else {
        uint32 fPages=(KERNEL_HEAP_MAX-kheapPageAllocBreak) / PAGE_SIZE;
        if (pNeed > fPages){
            release_kspinlock(&khl);
            return NULL;}
        allocIdx=va_to_index(kheapPageAllocBreak);
        kheapPageAllocBreak +=pNeed* PAGE_SIZE;}
    pageInfo[allocIdx].numPages=pNeed;
    pageInfo[allocIdx].type =PG_USED;
    pageInfo[allocIdx].next= NO_AREA;
    uint32 va =index_to_va(allocIdx);
    release_kspinlock(&khl);
    for (uint32 i =0; i< pNeed; i++)  {
        uint32 pVa =va + i * PAGE_SIZE;
        struct FrameInfo *fi =NULL;
        allocate_frame(&fi);
        map_frame(ptr_page_directory, fi, pVa, PERM_WRITEABLE);
        kheap_record_mapping(pVa, fi);}
    return (void*)va;}

void kfree(void* virtual_address) {
	//TODO: [PROJECT'26.GM#2] KERNEL HEAP - [7] kfree
	//Your code is here
    uint32 va = (uint32)virtual_address;
    acquire_kspinlock(&khl);
    if (va<KERNEL_HEAP_START||va>=kheapPageAllocBreak) {
    	release_kspinlock(&khl);
    	panic("kfree: invalid address");}
    uint32 pIdx=va_to_index(ROUNDDOWN(va,PAGE_SIZE));
    if (pageInfo[pIdx].type==PG_BUDDY) {
    	release_kspinlock(&khl);
        free_block(virtual_address);
        return;}
    if (va%PAGE_SIZE!=0||pageInfo[pIdx].type!=PG_USED){
    	 release_kspinlock(&khl);
        panic("kfree: invalid address");}
    uint32 n=pageInfo[pIdx].numPages;
    pageInfo[pIdx].type = PG_NONE;
    release_kspinlock(&khl);
    for (uint32 i=0; i<n; i++) {
        uint32 pVa=index_to_va(pIdx+i);
        uint32 *ptr_table=NULL;
        struct FrameInfo *fi=get_frame_info(ptr_page_directory, pVa, &ptr_table);
        if (fi != NULL)  kheap_clear_mapping(fi);
        unmap_frame(ptr_page_directory, pVa);}
        acquire_kspinlock(&khl);
        add_free_area(pIdx, n);
        release_kspinlock(&khl);}

unsigned int kheap_physical_address(unsigned int virtual_address) {
	//TODO: [PROJECT'26.GM#2] KERNEL HEAP - [8] kheap_physical_address
	//Your code is here
	uint32 *pt=NULL;
	struct FrameInfo *fi=get_frame_info(ptr_page_directory,virtual_address,&pt);
	if (fi==NULL) return 0;
	return to_physical_address(fi)+PGOFF(virtual_address);}

unsigned int kheap_virtual_address(unsigned int physical_address) {
	//TODO: [PROJECT'26.GM#2] KERNEL HEAP - [9] kheap_virtual_address
	//Your code is here
	uint32 ppn=PPN(physical_address);
	if (ppn>=number_of_frames||ppn>=KHEAP_MAX_FRAMES) return 0;
	acquire_kspinlock(&khl);
	uint32 va=frameToVA[ppn];
	release_kspinlock(&khl);
	if (va==0) return 0;
	return va+PGOFF(physical_address);}

//=================================================================================//
//============================== BONUS FUNCTION ===================================//
//=================================================================================//
// krealloc():

//	Attempts to resize the allocated space at "virtual_address" to "new_size" bytes,
//	possibly moving it in the heap.
//	If successful, returns the new virtual_address, in which case the old virtual_address must no longer be accessed.
//	On failure, returns a null pointer, and the old virtual_address remains valid.

//	A call with virtual_address = null is equivalent to kmalloc().
//	A call with new_size = zero is equivalent to kfree().
void *krealloc(void *virtual_address, uint32 new_size) {
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - krealloc
	//Your code is here
	//Comment the following line
	//panic("krealloc() is not implemented yet...!!");
	if (virtual_address==NULL)  return kmalloc(new_size);
	if (new_size==0) {
		kfree(virtual_address);
		return NULL;
	}
	uint32 old= (uint32)virtual_address;
	uint32 oldS=0;
	uint32 pg=ROUNDDOWN(old, PAGE_SIZE);
	uint32 idx;
	uint16 type;
	acquire_kspinlock(&khl);
	if (old<KERNEL_HEAP_START||old>=kheapPageAllocBreak) {
		release_kspinlock(&khl);
		panic("krealloc: invalid address");
	}
	idx= va_to_index(pg);
	type =pageInfo[idx].type;
	if (type== PG_USED) {
		if (old!=pg||pageInfo[idx].numPages==0||idx+pageInfo[idx].numPages>KHEAP_PAGES) {
			release_kspinlock(&khl);
		    panic("krealloc: invalid page allocation");
		}
		oldS =pageInfo[idx].numPages * PAGE_SIZE;
		release_kspinlock(&khl);
	} else if (type ==PG_BUDDY) {
		release_kspinlock(&khl);
		if (old<pg+META_DATA_SIZE) panic("krealloc: invalid buddy block");
		uint32 bVa= old-META_DATA_SIZE;
		struct BlockMetaData *b = (struct BlockMetaData *)bVa;
		if (b->is_free!= 0||b->level <BUDDY_LOWER_LEVEL||b->level> BUDDY_UPPER_LEVEL) panic("krealloc: invalid buddy block");
		uint32 bSz = BLOCK_SIZE(b->level);
		if (bSz<=META_DATA_SIZE||bVa+bSz > pg +PAGE_SIZE||(bVa-pg)%bSz!= 0) panic("krealloc: invalid buddy block boundaries");
		oldS=bSz-META_DATA_SIZE;
	} else {
		release_kspinlock(&khl);
		panic("krealloc: address is not allocated");
	}
	int oldb =(type==PG_BUDDY);
	int newb= (new_size <=DYN_ALLOC_MAX_BLOCK_SIZE);
	if (oldb==newb&&new_size<= oldS) return virtual_address;
	void *n=kmalloc(new_size);
	if (n==NULL) return NULL;
	uint32 copy=(oldS<new_size)?oldS:new_size;
	memcpy(n,virtual_address,copy);
	kfree(virtual_address);
	return n;
}
