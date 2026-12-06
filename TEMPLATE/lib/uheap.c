#include <inc/lib.h>

/************************************************************************************/
//==================================================================================//
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
	if(__firstTimeFlag)
	{
		buddy_init();
		uheapPlaceStrategy = sys_get_uheap_strategy();
		uheapPageAllocStart = USER_HEAP_START;
		uheapPageAllocBreak = USER_HEAP_START;
		__firstTimeFlag = 0;
	}
}
/************************************************************************************/

#define AREA_NONE   0
#define AREA_USED   1
#define AREA_FREE   2
#define AREA_BUDDY  3
#define NO_AREA     0xFFFFFFFF

static uint32 areaSize[NUM_OF_UHEAP_PAGES];
static uint32 areaState[NUM_OF_UHEAP_PAGES];

//==================================================================================//
//============================ REQUIRED FUNCTIONS ==================================//
//==================================================================================//

/**************************************************/
/* BLOCK ALLOCATOR */
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space() {
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	void* va = malloc(PAGE_SIZE);
	if (va == NULL) return NULL;
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
	areaState[i]=AREA_BUDDY;
	return va;
}
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va) {
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
	areaState[i] = AREA_USED;
	free(va);

}

/**************************************************/
/* PAGE ALLOCATOR */
/**************************************************/
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size) {
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
	if (size == 0) return NULL ;
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if (size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	uint32 needed=ROUNDUP(size,PAGE_SIZE)/PAGE_SIZE;
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
	uint32 start =NO_AREA;
	uint32 worstIndex =NO_AREA;
	uint32 worstSize =0;
	uint32 i =0;
	while (i <usedPages) {
		if (areaState[i] ==AREA_FREE) {
			if (areaSize[i] ==needed) {
				start=i;
				break;}

			if (areaSize[i] > needed && areaSize[i] > worstSize){
				worstIndex = i;
				worstSize = areaSize[i];}
		}

		i += areaSize[i];}

	if (start == NO_AREA && worstIndex != NO_AREA){
		start = worstIndex;
		areaSize[start+needed]=worstSize-needed;
		areaState[start+needed]=AREA_FREE;}

	else if (start ==NO_AREA){
		uint32 pagesLeft=(USER_HEAP_MAX -uheapPageAllocBreak)/PAGE_SIZE;

		if (needed >pagesLeft)return NULL;

		start=usedPages;
		uheapPageAllocBreak +=(needed * PAGE_SIZE);}

	areaSize[start]= needed;
	areaState[start]= AREA_USED;
	uint32 va= USER_HEAP_START+start*PAGE_SIZE;
	sys_allocate_user_mem(va, needed * PAGE_SIZE);
	return (void*)va;
}

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address) {
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;

	uint32 va=(uint32)virtual_address;
	if (va< USER_HEAP_START || va>=uheapPageAllocBreak) panic("free = invalid address");

	uint32 index = (ROUNDDOWN(va,PAGE_SIZE) -USER_HEAP_START)/PAGE_SIZE;

	if (areaState[index] == AREA_BUDDY){
		free_block(virtual_address);
		return;}

	if (va % PAGE_SIZE != 0 || areaState[index] !=AREA_USED) panic("free = invalid address");

	uint32 n =areaSize[index];
	sys_free_user_mem(va,n * PAGE_SIZE);
	areaState[index]= AREA_FREE;
	uint32 usedPages= (uheapPageAllocBreak -USER_HEAP_START)/PAGE_SIZE;
	uint32 next =index+n;
	if (next<usedPages && areaState[next]==AREA_FREE){
		n +=areaSize[next];
		areaSize[next] =0;
		areaState[next] =AREA_NONE;
		areaSize[index] =n;}

	uint32 prev =NO_AREA;
	uint32 i =0;
	while (i <index){
		prev =i;
		i +=areaSize[i];
	}
	if (prev!= NO_AREA && areaState[prev]==AREA_FREE){
		n +=areaSize[prev];
		areaSize[index] =0;
		areaState[index] =AREA_NONE;
		areaSize[prev] =n;
		index = prev;}

	if (index +n == usedPages) {
		areaSize[index] =0;
		areaState[index] =AREA_NONE;
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}

}
//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable) {
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
	if (size == 0) return NULL ;
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	//panic("smalloc() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
	uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gSize = 0;
	uint32 i = 0;
	while (i < uPag) {
		if (areaState[i] == AREA_FREE) {
		if (areaSize[i] == need){
		 bgin = i;
		 break;}
		if (areaSize[i] > need&&areaSize[i]> gSize){
				gindex=i;
				gSize=areaSize[i];}  }
		i += areaSize[i];}
	if(bgin == NO_AREA && gindex != NO_AREA) {
		bgin = gindex;
		areaSize[bgin + need] = gSize - need;
		areaState[bgin + need] = AREA_FREE; }
	else if (bgin==NO_AREA) {
	uint32 pagl = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
	if (need> pagl)return NULL;
	bgin = uPag;
	uheapPageAllocBreak +=need * PAGE_SIZE;
}
	areaSize[bgin]=need;
	areaState[bgin]=AREA_USED;
	uint32 address=USER_HEAP_START + bgin * PAGE_SIZE;
	int32 id=sys_create_shared_object(sharedVarName, size, isWritable, (void*)address);
	if (id < 0){
		 uint32 n= areaSize[bgin];
		 areaState[bgin] = AREA_FREE;
		 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
			uint32 next = bgin + n;
			if(next < uPag && areaState[next] == AREA_FREE) {
				n +=areaSize[next];
				areaSize[next] = 0;
				areaState[next] = AREA_NONE;
                areaSize[bgin] = n; }
			    uint32 pre = NO_AREA;
			    uint32 scann = 0;
			 while (scann < bgin)  {
				pre = scann;
				scann +=areaSize[scann];}
			if (pre!=NO_AREA && areaState[pre]==AREA_FREE){
				n+=areaSize[pre];
				areaSize[bgin] = 0;
				areaState[bgin] = AREA_NONE;
				areaSize[pre] = n;
				bgin = pre;
			}
		if(bgin+n==uPag){
				areaSize[bgin]= 0;
				areaState[bgin] = AREA_NONE;
				uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
			return NULL; }
	return (void*)address;
 }
//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName) {
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	//panic("sget() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
	int size = 0;
	int32 objid = sys_get_share_info(ownerEnvID, sharedVarName, &size);
	if(objid < 0 || size <= 0) return NULL;
	uint32 need = ROUNDUP((uint32)size, PAGE_SIZE) / PAGE_SIZE;
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gsize = 0;
	uint32 i = 0;
	while (i < usPag) {
		if (areaState[i]==AREA_FREE) {
		if (areaSize[i]==need) {
			bgin =i;
			break;}
		if(areaSize[i] > need && areaSize[i] > gsize)  {
			gindex = i;
			gsize = areaSize[i];}  }
		i += areaSize[i]; }
	if (bgin == NO_AREA && gindex != NO_AREA) {
	 bgin = gindex;
	 areaSize[bgin + need] = gsize - need;
	 areaState[bgin + need] = AREA_FREE;} else if(bgin== NO_AREA) {
		uint32 pagL = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
		if (need > pagL)return NULL;
		bgin = usPag;
		uheapPageAllocBreak += need * PAGE_SIZE;
	}
	areaSize[bgin] = need;
	areaState[bgin] = AREA_USED;
	uint32 address = USER_HEAP_START + bgin * PAGE_SIZE;
	int stat = sys_get_shared_object(objid, (void*)address);
	if(stat< 0){
		uint32 n = areaSize[bgin];
		areaState[bgin]=AREA_FREE;
		usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
		uint32 next = bgin+ n;
		if (next < usPag && areaState[next] == AREA_FREE) {
		n += areaSize[next];
			areaSize[next] = 0;
			areaState[next] = AREA_NONE;
			areaSize[bgin] = n;}
		uint32 pre = NO_AREA;
		uint32 scann = 0;
		while (scann < bgin){
			 pre=scann;
			scann+=areaSize[scann];
		}
		if (pre != NO_AREA && areaState[pre] == AREA_FREE) {
			n += areaSize[pre];
			areaSize[bgin]=0;
			areaState[bgin]= AREA_NONE;
			areaSize[pre]=n;
			bgin = pre;}

		if(bgin + n==usPag) {
			areaSize[bgin] = 0;
			areaState[bgin] = AREA_NONE;
			uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
		return NULL;
	}
	    return (void*)address;
}
//==================================================================================//
//============================== BONUS FUNCTIONS ===================================//
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if (va < USER_HEAP_START || va >= uheapPageAllocBreak || va % PAGE_SIZE != 0) panic("sfree = invalid address");
	uint32 start = (va - USER_HEAP_START) / PAGE_SIZE;
	if (areaState[start] != AREA_USED) panic("sfree = invalid address");
	sys_delete_shared_object(0, virtual_address);
	uint32 n = areaSize[start];
	areaState[start] = AREA_FREE;
	uint32 usedPages = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 next = start + n;
	if (next < usedPages && areaState[next] == AREA_FREE) {
			n += areaSize[next];
			areaSize[next] = 0;
			areaState[next] = AREA_NONE;
			areaSize[start] = n;
	}
	uint32 prev = NO_AREA;
	uint32 k = 0;
	while (k < start) {
		prev = k;
		k += areaSize[k];
	}
	if (prev != NO_AREA && areaState[prev] == AREA_FREE) {
		n += areaSize[prev];
		areaSize[start] = 0;
		areaState[start] = AREA_NONE;
		areaSize[prev] = n;
		start = prev;
	}
	if (start + n == usedPages) {
		areaSize[start] = 0;
		areaState[start] = AREA_NONE;
		uheapPageAllocBreak = USER_HEAP_START + start * PAGE_SIZE;
	}
}
