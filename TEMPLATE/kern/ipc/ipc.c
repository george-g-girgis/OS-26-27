/*
 * ipc.c
 *
 *  Created on: Sep 28, 2026
 *      Author: HP
 */
#include <kern/ipc/ipc.h>
#include <kern/mem/kheap.h>
#include <inc/error.h>
#include <kern/proc/user_environment.h>
#include <kern/cpu/cpu.h>
#include <inc/ipc.h>
#include <inc/environment_definitions.h>
static struct kspinlock mblistLock;

//==================================================================================//
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
/******************************************************************************/
//TODO: [PROJECT'26.IM#5] IPC#2 - [0] GIVEN FUNCTIONS
//=============================
// [1] Allocate MailboxHandle:
//=============================
//Allocate MailboxHandle object from the local storage of the given env
//Return:
//	a) if found: new MailboxHandle object
//	b) else: NULL
struct MailboxHandle* allocate_mailbox_handle(struct Env* e)
{
	struct MailboxHandle* handle = LIST_FIRST(&(e->__fmbhl__));
	if (handle == NULL) return NULL;
	LIST_REMOVE(&(e->__fmbhl__), handle);
	return handle;
}
//===========================
// [2] Free MailboxHandle:
//===========================
//Free MailboxHandle object by adding it to the local storage of the given env
void free_mailbox_handle(struct Env* e, struct MailboxHandle* mailboxHandle)
{
	if (mailboxHandle == NULL) return ;
	memset(mailboxHandle, 0, sizeof(struct MailboxHandle));
	LIST_INSERT_HEAD(&(e->__fmbhl__), mailboxHandle);
}
/******************************************************************************/

//=====================================================================================//
//============================== REQUIRED FUNCTIONS ===================================//
//=====================================================================================//

/**********************/
/*Kernel IPC Functions*/
/**********************/
int ipc_create_env_mailbox(struct Env *e,uint32 mailboxSize){
	//TODO: [PROJECT'26.IM#4] IPC#1 - [2] ipc_create_env_mailbox
	//Your code is here
	//Comment the following line
	//warn("Not Implemented Yet!");
	struct Mailbox *cresalaaa;
	cresalaaa =kmalloc(sizeof(* cresalaaa));
	if(cresalaaa ==NULL)return E_NO_MEM;
	cresalaaa->ownerID= e->env_id;

	cresalaaa->msgsMaxCnt=mailboxSize;

	cresalaaa->msgsCnt=0;
	for(int i=0;i<MB_MAX_SENDERS;i++)cresalaaa->senders[i]= 0;
	for(int i= 0;i<MB_MAX_RECEIVERS;i++)cresalaaa->receivers[i] = 0;

	cresalaaa->name[0]='\0';
	LIST_INIT(&cresalaaa->messages);
	init_channel(&cresalaaa->blockedSenders,"block senders");
	init_channel(&cresalaaa->blockedReceivers,"block receivers");
	init_kspinlock(&cresalaaa->lk,"mailbox lock");
	e->myMailBox= cresalaaa;
	//Note: this function already called in initialize_environment(...)
	return 0;

}

int ipc_delete_env_mailbox(struct Env *e) {
	//TODO: [PROJECT'26.IM#4] IPC#1 - [3] ipc_delete_env_mailbox
	//Your code is here
	//Comment the following line
	//panic("ipc_delete_env_mailbox() is not implemented yet...!!");
	if(e== NULL|| e->myMailBox==NULL)return 0;
	struct Mailbox*cresalaa = e->myMailBox;

	struct Message* notificationms =LIST_FIRST(&cresalaa->messages);
	acquire_kspinlock(&cresalaa->lk);
	while (notificationms != NULL){
		LIST_REMOVE(&cresalaa->messages, notificationms);
		kfree(notificationms);
		notificationms = LIST_FIRST(&cresalaa->messages);
	}

	cresalaa->msgsCnt= 0;
	struct Env* biaa;
	biaa =LIST_FIRST(&cresalaa->blockedSenders.queue);
	while (biaa!= NULL) {

		struct Mailbox*sendermess;
		sendermess= biaa->myMailBox;
		if(sendermess!=NULL &&sendermess!=cresalaa){
			acquire_kspinlock( &sendermess->lk);

			if(sendermess->msgsCnt< sendermess->msgsMaxCnt) {
				struct Message *notificationms2;
				notificationms2= kmalloc(sizeof(*notificationms2));
				if (notificationms2 != NULL) {
					notificationms2->type= MSG_SEND_INV_MB;
					notificationms2->senderID= e->env_id;
					notificationms2->receiverID=biaa->env_id;
					notificationms2->length=0;
					LIST_INSERT_TAIL(&sendermess->messages, notificationms2);
					sendermess->msgsCnt++;

					wakeup_one(&sendermess->blockedReceivers);
				}
			}
			release_kspinlock(&sendermess->lk);
		}
		biaa =LIST_NEXT(biaa);
	}
	wakeup_all(&cresalaa->blockedSenders);
	e->myMailBox= NULL;
	cresalaa->ownerID=0;
	cresalaa->name[0]='\0';
	release_kspinlock(&cresalaa->lk);
	kfree(cresalaa);
	return 0;
}

int ipc_get_mailbox(uint32 mailboxHandle, struct Mailbox **mb, uint8 connectType) {
	//TODO: [PROJECT'26.IM#5] IPC#2 - [5] ipc_get_mailbox
	//Your code is here
	//Comment the following line
	//panic("ipc_get_mailbox() is not implemented yet...!!");
	struct Env * e = get_cpu_proc();
	struct MailboxHandle * h;
	struct Mailbox * m = NULL;
	int f = 0;
	acquire_kspinlock(&e->mailboxHandles.handleslock);
	for (h = LIST_FIRST(&e->mailboxHandles.mailbox_handles_list); h != NULL; h = LIST_NEXT(h)) {
		if ((uint32)h == (mailboxHandle | 0x80000000)) {
			m = (struct Mailbox *)h->mailboxVA;
			break;
		}
	}
	release_kspinlock(&e->mailboxHandles.handleslock);
	if (m == NULL) return E_MB_NOT_EXIST;
	if (connectType == MB_OWNER) { if (m->ownerID != e->env_id) return E_MB_INV_OWNER; }
	else if (m->ownerID != e->env_id) {
		acquire_kspinlock(&m->lk);
		for (int i = 0; i < MB_MAX_SENDERS; i++) { if (connectType == MB_SENDER && m->senders[i] == e->env_id) f = 1; }
		for (int j = 0; j < MB_MAX_RECEIVERS; j++) { if (connectType == MB_RECEIVER && m->receivers[j] == e->env_id) f = 1; }
		release_kspinlock(&m->lk);
		if (f == 0) return E_MB_INV_REQUEST;
	}
	*mb = m;
	return 0;
}

/*************************/
/*Kernel IPC System Calls*/
/*************************/
int sys_ipc_send(uint32 destMailboxHandle, struct Message *msg) {
	//TODO: [PROJECT'26.IM#4] IPC#1 - [5] sys_ipc_send
	//Your code is here
	//Comment the following line
	//panic("sys_ipc_send() is not implemented yet...!!");
	struct Mailbox*cresalaa= NULL;
	struct Env *haya=NULL;

	if(msg==NULL)return E_MB_OPER_FAILED;
	if (msg->type==MSG_DATA &&msg->length >MSG_MAX_SIZE)return E_MB_OPER_FAILED;
	if(destMailboxHandle == 0){
		envid2env(msg->receiverID,&haya, 0);

		if (haya == NULL)return E_MB_NOT_EXIST;
		cresalaa= haya->myMailBox;
	} else{
		int elro= ipc_get_mailbox(destMailboxHandle, &cresalaa, MB_SENDER);
		if(elro<0)return elro;
	}
	if(cresalaa == NULL)return E_MB_NOT_EXIST;

	acquire_kspinlock(&cresalaa->lk);
	while (cresalaa->msgsCnt >= cresalaa->msgsMaxCnt){
		sleep(&cresalaa->blockedSenders, &cresalaa->lk);
		if(haya != NULL && haya->myMailBox != cresalaa){
			release_kspinlock(&cresalaa->lk);
			return E_MB_NOT_EXIST;
		}

	}
	struct Message*notif;
	notif= kmalloc(sizeof *notif);
	if (notif==NULL){
		release_kspinlock(&cresalaa->lk);
		return E_NO_MEM;
	}
	notif->senderID = msg->senderID;
	notif->receiverID = msg->receiverID;
	notif->type = msg->type;
	notif->length = msg->length;

	if (notif->type == MSG_DATA){
		for (int i = 0; i < notif->length; i++) notif->data[i] = msg->data[i];
	}
	LIST_INSERT_TAIL(&cresalaa->messages, notif);
	cresalaa->msgsCnt++;
	wakeup_one(&cresalaa->blockedReceivers);
	release_kspinlock(&cresalaa->lk);
	return 0;

}

int sys_ipc_receive(uint32 srcMailboxHandle, struct Message *msg) {
	//TODO: [PROJECT'26.IM#4] IPC#1 - [7] sys_ipc_receive
	//Your code is here
	//Comment the following line
	//panic("sys_ipc_receive() is not implemented yet...!!");
	struct Mailbox*creslaa= NULL;
	if (msg ==NULL)return E_MB_OPER_FAILED;
	if(srcMailboxHandle==0) {
		struct Env *haya =NULL;
		envid2env(msg->receiverID,&haya,0);

		if (haya== NULL)return E_MB_NOT_EXIST;
		creslaa= haya->myMailBox;
	} else{
		int elro= ipc_get_mailbox(srcMailboxHandle, &creslaa, MB_RECEIVER);

		if(elro <0)return elro;
	}
	if (creslaa== NULL)return E_MB_NOT_EXIST;
	acquire_kspinlock(&creslaa->lk);

	while (creslaa->msgsCnt== 0)sleep(&creslaa->blockedReceivers,&creslaa->lk);
	struct Message*notif =LIST_FIRST(&creslaa->messages);

	LIST_REMOVE(&creslaa->messages,notif);
	creslaa->msgsCnt--;
	if(creslaa->msgsCnt== 0)wakeup_all(&creslaa->blockedSenders);
	else wakeup_one(&creslaa->blockedSenders);
	msg->senderID= notif->senderID;
	msg->receiverID=notif->receiverID;
	msg->type = notif->type;
	msg->length=notif->length;
	if (notif->type== MSG_DATA){
		for(int i =0;i<notif->length;i++)msg->data[i]= notif->data[i];
	}
	kfree(notif);
	release_kspinlock(&creslaa->lk);
	return 0;
}

int sys_ipc_create_mailbox(char * mailboxName) {
	//TODO: [PROJECT'26.IM#5] IPC#2 - [1] sys_ipc_create_mailbox
	//Your code is here
	//Comment the following line
	//panic("sys_ipc_create_mailbox() is not implemented yet...!!");
	struct Env * e = get_cpu_proc();
	struct Mailbox *m;
	struct MailboxHandle * h;
	acquire_kspinlock(&mblistLock);
	for (m = LIST_FIRST(&mailbox_list); m != NULL; m = LIST_NEXT(m)) {
		if (m->ownerID == e->env_id && strncmp(m->name, mailboxName, NAMELEN) == 0) {
			release_kspinlock(&mblistLock);
			return E_MB_EXIST;
		}
	}
	if (LIST_SIZE(&mailbox_list) >= MB_MAX_LIST_SIZE) {
		release_kspinlock(&mblistLock);
		return E_MB_LIST_FULL;
	}
	m = kmalloc(sizeof(struct Mailbox));
	if (m == NULL) {
		release_kspinlock(&mblistLock);
		return E_NO_MEM;
	}
	acquire_kspinlock(&e->mailboxHandles.handleslock);
	h = allocate_mailbox_handle(e);
	if (h == NULL) {
		release_kspinlock(&e->mailboxHandles.handleslock);
		kfree(m);
		release_kspinlock(&mblistLock);
		return E_MB_HANDLES_FULL;
	}
	memset(m, 0, sizeof(struct Mailbox));
	m->ownerID = e->env_id;
	strncpy(m->name, mailboxName, NAMELEN - 1);
	m->msgsCnt = 0;
	m->msgsMaxCnt = MB_MAX_MESSAGES;
	init_channel(&m->blockedReceivers, "recivers");
	init_channel(&m->blockedSenders, "senders");
	LIST_INIT(&m->messages);
	init_kspinlock(&m->lk, "mb");
	h->mailboxVA = (uint32)m;
	h->connectionType = MB_OWNER;
	LIST_INSERT_HEAD(&mailbox_list, m);
	LIST_INSERT_HEAD(&e->mailboxHandles.mailbox_handles_list, h);
	release_kspinlock(&e->mailboxHandles.handleslock);
	release_kspinlock(&mblistLock);
	return ((uint32)h) & 0x7FFFFFFF;
}

int sys_ipc_delete_mailbox(uint32 mailboxHandle) {
	//TODO: [PROJECT'26.IM#5] IPC#2 - [2] sys_ipc_delete_mailbox
	//Your code is here
	//Comment the following line
	//panic("sys_ipc_delete_mailbox() is not implemented yet...!!");
	struct Env * c = get_cpu_proc();
	struct Mailbox * mb = NULL;
	int x = ipc_get_mailbox(mailboxHandle, &mb, MB_OWNER);
	if (x != 0) return x;
	struct MailboxHandle * h;
	struct Env * e;
	struct Message * m;
	acquire_kspinlock(&mblistLock);
	acquire_kspinlock(&mb->lk);
	while (!LIST_EMPTY(&mb->messages)) {
		m = LIST_FIRST(&mb->messages);
		LIST_REMOVE(&mb->messages, m);
		kfree(m);
	}
	mb->msgsCnt = 0;
	for (int i = 0; i < MB_MAX_SENDERS; i++) {
		if (mb->senders[i] != 0) {
			e = NULL;
			envid2env(mb->senders[i], &e, 0);
			if (e != NULL) {
				acquire_kspinlock(&e->mailboxHandles.handleslock);
				for (h = LIST_FIRST(&e->mailboxHandles.mailbox_handles_list); h != NULL; h = LIST_NEXT(h)) {
					if (h->mailboxVA == (uint32)mb) {
						LIST_REMOVE(&e->mailboxHandles.mailbox_handles_list, h);
						free_mailbox_handle(e, h);
						break;
					}
				}
				release_kspinlock(&e->mailboxHandles.handleslock);
			}
			mb->senders[i] = 0;
		}
	}
	for (int j = 0; j < MB_MAX_RECEIVERS; j++) {
		if (mb->receivers[j] != 0) {
			e = NULL;
			envid2env(mb->receivers[j], &e, 0);
			if (e != NULL) {
				acquire_kspinlock(&e->mailboxHandles.handleslock);
				for (h = LIST_FIRST(&e->mailboxHandles.mailbox_handles_list); h != NULL; h = LIST_NEXT(h)) {
					if (h->mailboxVA == (uint32)mb) {
						LIST_REMOVE(&e->mailboxHandles.mailbox_handles_list, h);
						free_mailbox_handle(e, h);
						break;
					}
				}
				release_kspinlock(&e->mailboxHandles.handleslock);
			}
			mb->receivers[j] = 0;
		}
	}
	for (e = LIST_FIRST(&mb->blockedSenders.queue); e != NULL; e = LIST_NEXT(e)) {
		if (e->myMailBox != NULL) {
			m = kmalloc(sizeof(struct Message));
			if (m != NULL) {
				memset(m, 0, sizeof(struct Message));
				m->type = MSG_SEND_INV_MB;
				m->senderID = c->env_id;
				m->receiverID = e->env_id;
				acquire_kspinlock(&e->myMailBox->lk);
				LIST_INSERT_TAIL(&e->myMailBox->messages, m);
				e->myMailBox->msgsCnt++;
				release_kspinlock(&e->myMailBox->lk);
			}
		}
	}
	for (e = LIST_FIRST(&mb->blockedReceivers.queue); e != NULL; e = LIST_NEXT(e)) {
		if (e->myMailBox != NULL) {
			m = kmalloc(sizeof(struct Message));
			if (m != NULL) {
				memset(m, 0, sizeof(struct Message));
				m->type = MSG_RCV_INV_MB;
				m->senderID = c->env_id;
				m->receiverID = e->env_id;
				acquire_kspinlock(&e->myMailBox->lk);
				LIST_INSERT_TAIL(&e->myMailBox->messages, m);
				e->myMailBox->msgsCnt++;
				release_kspinlock(&e->myMailBox->lk);
			}
		}
	}
	wakeup_all(&mb->blockedSenders);
	wakeup_all(&mb->blockedReceivers);
	acquire_kspinlock(&c->mailboxHandles.handleslock);
	h = (struct MailboxHandle *)(mailboxHandle | 0x80000000);
	LIST_REMOVE(&c->mailboxHandles.mailbox_handles_list, h);
	free_mailbox_handle(c, h);
	release_kspinlock(&c->mailboxHandles.handleslock);
	LIST_REMOVE(&mailbox_list, mb);
	mb->ownerID = 0;
	memset(mb->name, 0, NAMELEN);
	release_kspinlock(&mb->lk);
	kfree(mb);
	release_kspinlock(&mblistLock);
	return 0;
}

int sys_ipc_connect(uint32 ownerID, char *mailboxName, uint8 connectType) {
	//TODO: [PROJECT'26.IM#5] IPC#2 - [3] sys_ipc_connect
	//Your code is here
	//Comment the following line
	//panic("sys_ipc_connect() is not implemented yet...!!");
	struct Env *e = get_cpu_proc();
	struct Mailbox *m;
	struct MailboxHandle *h;
	int index = -1;
	acquire_kspinlock(&mblistLock);
	for (m = LIST_FIRST(&mailbox_list); m != NULL; m = LIST_NEXT(m)) { if (m->ownerID == ownerID && strncmp(m->name, mailboxName, NAMELEN) == 0) break; }
	if (m == NULL) {
		release_kspinlock(&mblistLock);
		return E_MB_NOT_EXIST;
	}
	if (m->ownerID == e->env_id || (connectType != MB_SENDER && connectType != MB_RECEIVER)) {
		release_kspinlock(&mblistLock);
		return E_MB_INV_REQUEST;
	}
	acquire_kspinlock(&m->lk);
	for (int i = 0; i < MB_MAX_SENDERS; i++) {
		if (m->senders[i] == e->env_id) {
			release_kspinlock(&m->lk);
			release_kspinlock(&mblistLock);
			return E_MB_ENV_CONNECTED;
		}
	}
	for (int i = 0; i < MB_MAX_RECEIVERS; i++) {
		if (m->receivers[i] == e->env_id) {
			release_kspinlock(&m->lk);
			release_kspinlock(&mblistLock);
			return E_MB_ENV_CONNECTED;
		}
	}
	if (connectType == MB_SENDER) {
		for (int i = 0; i < MB_MAX_SENDERS; i++) {
			if (m->senders[i] == 0) {
				index = i;
				break;
			}
		}
	} else {
		for (int i = 0; i < MB_MAX_RECEIVERS; i++) {
			if (m->receivers[i] == 0) {
				index = i;
				break;
			}
		}
	}
	if (index == -1) {
		release_kspinlock(&m->lk);
		release_kspinlock(&mblistLock);
		return E_MB_OPER_FAILED;
	}
	acquire_kspinlock(&e->mailboxHandles.handleslock);
	h = allocate_mailbox_handle(e);
	if (h == NULL) {
		release_kspinlock(&e->mailboxHandles.handleslock);
		release_kspinlock(&m->lk);
		release_kspinlock(&mblistLock);
		return E_MB_HANDLES_FULL;
	}
	if (connectType == MB_SENDER) m->senders[index] = e->env_id;
	else m->receivers[index] = e->env_id;
	h->mailboxVA = (uint32)m;
	h->connectionType = connectType;
	LIST_INSERT_HEAD(&e->mailboxHandles.mailbox_handles_list, h);
	release_kspinlock(&e->mailboxHandles.handleslock);
	release_kspinlock(&m->lk);
	release_kspinlock(&mblistLock);
	return (uint32)h & 0x7FFFFFFF;
}

int sys_ipc_disconnect(uint32 mailboxHandle) {
	//TODO: [PROJECT'26.IM#5] IPC#2 - [4] sys_ipc_disconnect
	//Your code is here
	//Comment the following line
	//panic("sys_ipc_disconnect() is not implemented yet...!!");
	struct Env * e = get_cpu_proc();
	struct MailboxHandle * h;
	struct Mailbox * m = NULL;
	int x;
	acquire_kspinlock(&e->mailboxHandles.handleslock);
	for (h = LIST_FIRST(&e->mailboxHandles.mailbox_handles_list); h != NULL; h = LIST_NEXT(h)) { if ((uint32)h == (mailboxHandle | 0x80000000)) break; }
	if (h == NULL) {
		release_kspinlock(&e->mailboxHandles.handleslock);
		return E_MB_NOT_EXIST;
	}
	release_kspinlock(&e->mailboxHandles.handleslock);
	if (h->connectionType == MB_OWNER) return E_MB_INV_REQUEST;
	x = ipc_get_mailbox(mailboxHandle, &m, h->connectionType);
	if (x != 0) return x;
	acquire_kspinlock(&m->lk);
	if (h->connectionType == MB_SENDER) {
		for (int i = 0; i < MB_MAX_SENDERS; i++) {
			if (m->senders[i] == e->env_id) m->senders[i] = 0;
		}
	} else if (h->connectionType == MB_RECEIVER) {
		for (int j = 0; j < MB_MAX_RECEIVERS; j++) {
			if (m->receivers[j] == e->env_id) m->receivers[j] = 0;
		}
	}
	acquire_kspinlock(&e->mailboxHandles.handleslock);
	LIST_REMOVE(&e->mailboxHandles.mailbox_handles_list, h);
	free_mailbox_handle(e, h);
	release_kspinlock(&e->mailboxHandles.handleslock);
	release_kspinlock(&m->lk);
	return 0;
}

int sys_ipc_broadcast(uint32 destMailboxHandle, struct Message *msg) {
	//TODO: [PROJECT'26.IM#5] IPC#2 - [7] sys_ipc_broadcast
	//Your code is here
	//Comment the following line
	//panic("sys_ipc_broadcast() is not implemented yet...!!");
	struct Mailbox *mb = NULL;
	int x = ipc_get_mailbox(destMailboxHandle, &mb, MB_SENDER);
	if (x != 0) return x;
	int cnt = 0;
	struct Env * e;
	struct Mailbox * b;
	struct Message * m;
	acquire_kspinlock(&mb->lk);
	for (int i = 0; i < MB_MAX_RECEIVERS; i++) {
		if (mb->receivers[i] == 0) continue;
		e = NULL;
		envid2env(mb->receivers[i], &e, 0);
		if (e == NULL || e->myMailBox == NULL) {
			cnt++;
			continue;
		}
		b = e->myMailBox;
		acquire_kspinlock(&b->lk);
		if (b->msgsCnt >= b->msgsMaxCnt) {
			cnt++;
			release_kspinlock(&b->lk);
			continue;
		}
		m = kmalloc(sizeof(struct Message));
		if (m == NULL) {
			cnt++;
			release_kspinlock(&b->lk);
			continue;
		}
		memset(m, 0, sizeof(struct Message));
		m->senderID = msg->senderID;
		m->receiverID = e->env_id;
		m->type = msg->type;
		if (msg->type == MSG_DATA) {
			m->length = msg->length;
			for (int j = 0; j < msg->length; j++) {
				m->data[j] = msg->data[j];
			}
		}
		LIST_INSERT_TAIL(&b->messages, m);
		b->msgsCnt++;
		wakeup_one(&b->blockedReceivers);
		release_kspinlock(&b->lk);
	}
	release_kspinlock(&mb->lk);
	return cnt;
}
