#include <inc/memlayout.h>
#include "shared_memory_manager.h"

#include <inc/mmu.h>
#include <inc/error.h>
#include <inc/string.h>
#include <inc/assert.h>
#include <inc/queue.h>
#include <inc/syscall.h>
#include <inc/environment_definitions.h>
#include <kern/cpu/cpu.h>
#include <kern/proc/user_environment.h>
#include "kheap.h"
#include "memory_manager.h"

void free_share(struct Share* ptrShare);
struct Share* alloc_share(int32 ownerID, char* shareName, uint32 size, uint8 isWritable);

/************************************************************************************/
//==================================================================================//
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [0] GIVEN FUNCTIONS
//===========================
// [1] INITIALIZE SHARES:
//===========================
//Initialize the list and the corresponding lock
void sharing_init()
{
#if USE_KHEAP
	LIST_INIT(&AllShares.shares_list) ;
	init_kspinlock(&AllShares.shareslock, "shares lock");
	//init_sleeplock(&AllShares.sharessleeplock, "shares sleep lock");
#else
	panic("not handled when KERN HEAP is disabled");
#endif
}
//===========================
// [2] Allocate ShareHandle:
//===========================
//Allocate ShareHandle object from the local storage of the given env
//Return:
//	a) if found: new ShareHandle object
//	b) else: NULL
struct ShareHandle* allocate_share_handle(struct Env* e)
{
	struct ShareHandle* handle = LIST_FIRST(&(e->__fshl__));
	if (handle == NULL) return NULL;
	LIST_REMOVE(&(e->__fshl__), handle);
	return handle;
}
//===========================
// [3] Free ShareHandle:
//===========================
//Free ShareHandle object by adding it to the local storage of the given env
void free_share_handle(struct Env* e, struct ShareHandle* shareHandle)
{
	if (shareHandle == NULL) return ;
	memset(shareHandle, 0, sizeof(struct ShareHandle));
	LIST_INSERT_HEAD(&(e->__fshl__), shareHandle);
}
//=========================
// [4] Find Share Object:
//=========================
//Search for the given shared object in the "shareHandles" of the owner env
//Return:
//	a) if found: ID of the shared object
//	b) else: E_SHARED_MEM_NOT_EXISTS
int find_share(int32 ownerID, char* name)
{
#if USE_KHEAP
	struct Env* ownerEnv;
	envid2env(ownerID, &ownerEnv, 0);

	int ret = E_SHARED_MEM_NOT_EXISTS;
	struct ShareHandle* shrHandle = NULL;
	acquire_kspinlock(&(ownerEnv->shareHandles.handleslock));
	{
		LIST_FOREACH(shrHandle, &(ownerEnv->shareHandles.share_handles_list), ShareHandle)
		{
			//cprintf("shared var name = %s compared with %s\n", name, shr->name);
			if(strcmp(name, shrHandle->name)==0)
			{
				//cprintf("%s found\n", name);
				ret = shrHandle->ID;
				break;
			}
		}
	}
	release_kspinlock(&(ownerEnv->shareHandles.handleslock));
	return ret;
#else
	panic("not handled when KERN HEAP is disabled");
#endif
}
/************************************************************************************/


//==================================================================================//
//============================ REQUIRED FUNCTIONS ==================================//
//==================================================================================//

//=====================================
// [1] Alloc & Initialize Share Object:
//=====================================
//Allocates a new shared object and initialize its member
//It dynamically creates the "framesStorage"
//Return: allocatedObject (pointer to struct Share) passed by reference
struct Share* alloc_share(int32 ownerID, char* shareName, uint32 size, uint8 isWritable) {
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [1] alloc_share
	//Your code is here
	//Comment the following line
	//panic("alloc_share() is not implemented yet...!!");
	struct Share* alloc_share(int32 ownerID,char* shareName,uint32 size,uint8 isWritable);
	struct Share* gshare=(struct Share*)kmalloc(sizeof(struct Share) );
	if(gshare==NULL) return NULL;
	memset(gshare,0,sizeof(struct Share));
 gshare->ownerID=ownerID;
 strncpy(gshare->name,shareName,NAMELEN-1);
    gshare->name[NAMELEN-1]='\0' ;
	gshare->size=size;
	gshare->isWritable=isWritable;
	gshare->references=1;
	gshare->ID=(int32)((uint32)gshare & 0x7FFFFFFF);
	uint32 gppages=ROUNDUP (size,PAGE_SIZE)/PAGE_SIZE;
	gshare->framesStorage=(struct FrameInfo**)kmalloc(gppages*sizeof(struct FrameInfo*));
	  if(gshare->framesStorage==NULL){
		kfree(gshare);
		return NULL;
	}
	memset(gshare->framesStorage,0,gppages*sizeof(struct FrameInfo*) );

	 return gshare;
}
//=========================
// [2] Create Share Object:
//=========================
int create_shared_object(int32 ownerID, char* shareName, uint32 size, uint8 isWritable, void* virtual_address) {
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [4] create_shared_object
	//Your code is here
	//Comment the following line
	//panic("create_shared_object() is not implemented yet...!!");
	struct Env* Ggenv = get_cpu_proc();
	if (get_share_info(ownerID,shareName, NULL) != E_SHARED_MEM_NOT_EXISTS) return E_SHARED_MEM_EXISTS;
	struct Share* geoshare = alloc_share(ownerID, shareName, size,isWritable);
	if (geoshare == NULL) return E_NO_SHARE;
	struct ShareHandle* gohandle = allocate_share_handle(Ggenv);
	if(gohandle == NULL) {
		kfree(geoshare->framesStorage);
		kfree(geoshare);
		return E_NO_SHARE;}
	strncpy(gohandle->name, shareName, NAMELEN - 1);
	gohandle->name[NAMELEN - 1] = '\0';
	gohandle->ID = geoshare->ID;
	geoshare->handle = gohandle;
	acquire_kspinlock(&(Ggenv->shareHandles.handleslock));
	LIST_INSERT_HEAD(&(Ggenv->shareHandles.share_handles_list), gohandle);
	release_kspinlock(&(Ggenv->shareHandles.handleslock));
	uint32 numPages = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
	uint32 vaddrress = (uint32)virtual_address;
	for (uint32 i = 0; i < numPages; i++) {
		  struct FrameInfo* frame = NULL;
		  int stat = allocate_frame(&frame);
		  if (stat != 0 || frame == NULL) {
			for (uint32 j = 0; j < i; j++) unmap_frame(Ggenv->env_page_directory, (uint32)virtual_address + j * PAGE_SIZE);
			acquire_kspinlock(&(Ggenv->shareHandles.handleslock));
			LIST_REMOVE(&(Ggenv->shareHandles.share_handles_list), gohandle);
			release_kspinlock(&(Ggenv->shareHandles.handleslock));
			free_share_handle(Ggenv, gohandle);
			kfree(geoshare->framesStorage);
			kfree(geoshare);
			return E_NO_SHARE;}
	map_frame(Ggenv->env_page_directory, frame, vaddrress, PERM_USER | PERM_WRITEABLE);
	geoshare->framesStorage[i] = frame;
	vaddrress += PAGE_SIZE;
	}
	acquire_kspinlock(&(AllShares.shareslock));
	LIST_INSERT_HEAD(&(AllShares.shares_list), geoshare);
	release_kspinlock(&(AllShares.shareslock));

	return geoshare->ID;
}
//==============================
// [3] Get Info of Share Object:
//==============================
int get_share_info(int32 ownerID, char* shareName, int *size) {
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [2] get_share_info
	//Your code is here
	//Comment the following line
	//panic("get_share_info() is not implemented yet...!!");
	struct Env*  en=NULL;
	int stat=envid2env(ownerID,&en,0);
	 if(stat!=0 || en==NULL) {
	 if(size!=NULL)  *size=0;
	  return E_SHARED_MEM_NOT_EXISTS;}
	acquire_kspinlock (&(en->shareHandles.handleslock));
	struct ShareHandle* phandle=NULL;
	int32 id=E_SHARED_MEM_NOT_EXISTS;
	LIST_FOREACH(phandle, &(en->shareHandles.share_handles_list), ShareHandle) {
		if(strcmp(phandle->name,shareName)==0){
	    id=phandle->ID;
	    break;}}
	release_kspinlock(&(en->shareHandles.handleslock) );
	if(id==E_SHARED_MEM_NOT_EXISTS) {
    if(size!=NULL) *size=0;
		return E_SHARED_MEM_NOT_EXISTS;}
	struct Share* ppshare=(struct Share*)  ((uint32)id|0x80000000);
	if(size!=NULL) *size=ppshare->size;

	return id;
}
//======================
// [4] Get Share Object:
//======================
int get_shared_object(int shareID, void* virtual_address) {
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [6] get_shared_object
	//Your code is here
	//Comment the following line
	//panic("get_shared_object() is not implemented yet...!!");
	struct Env* env=get_cpu_proc();
	struct Share* gsh=(struct Share*)((uint32)shareID | 0x80000000);
	acquire_kspinlock(&(AllShares.shareslock));
	struct Share* ite=NULL;
	bool f=0;
	LIST_FOREACH(ite,&(AllShares.shares_list), Share) {
		if(ite==gsh && ite->ID==shareID){
			f=1;
			break;}}
	if(!f || gsh->ID!=shareID){
	release_kspinlock(&(AllShares.shareslock));
	return E_SHARED_MEM_NOT_EXISTS;}

	uint32 npag=ROUNDUP(gsh->size,PAGE_SIZE)/PAGE_SIZE;
	uint32 vaddress=(uint32)virtual_address;
	uint32 perm=PERM_USER;
	if(gsh->isWritable) perm |= PERM_WRITEABLE;
	for(uint32 i=0;i<npag;i++) {
		struct FrameInfo* frame=gsh->framesStorage[i];
		if(frame!=NULL){
		map_frame(env->env_page_directory,frame,vaddress,perm);}
		vaddress+=PAGE_SIZE;
	}
	gsh->references++;
	release_kspinlock(&(AllShares.shareslock));

	return 0;
	//struct Env* myenv = get_cpu_proc(); //The calling environment
}
//==================================================================================//
//============================== BONUS FUNCTIONS ===================================//
//==================================================================================//
//=========================
// [1] Delete Share Object:
//=========================
//delete the given shared object from the "shares_list"
//it should free its framesStorage and the share object itself
void free_share(struct Share* ptrShare)
{
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [4] free_share
	//Your code is here
	//Comment the following line
	panic("free_share() is not implemented yet...!!");
}

//=========================
// [2] Free Share Object:
//=========================
int delete_shared_object(struct Env* e, int shareID, void *startVA)
{
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [5] delete_shared_object
	//Your code is here
	//Comment the following line
	panic("delete_shared_object() is not implemented yet...!!");
}
