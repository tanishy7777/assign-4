#include "types.h"
#include "arm.h"
#include "defs.h"
#include "param.h"
#include "memlayout.h"
#include "mmu.h"
#include "proc.h"
#include "pstat.h"

int sys_fork(void)
{
    return fork();
}

int sys_exit(void)
{
    exit();
    return 0;  // not reached
}

int sys_wait(void)
{
    return wait();
}

int sys_kill(void)
{
    int pid;

    if(argint(0, &pid) < 0) {
        return -1;
    }

    return kill(pid);
}

int sys_getpid(void)
{
    return proc->pid;
}

int sys_sbrk(void)
{
    int addr;
    int n;

    if(argint(0, &n) < 0) {
        return -1;
    }

    addr = proc->sz;

    if(growproc(n) < 0) {
        return -1;
    }

    return addr;
}

int sys_sleep(void)
{
    int n;
    uint ticks0;

    if(argint(0, &n) < 0) {
        return -1;
    }

    acquire(&tickslock);

    ticks0 = ticks;
    proc -> sleepTime = n;
    sleep(&ticks, &tickslock);
    
    while(ticks - ticks0 < n){
        if(proc->killed){
            release(&tickslock);
            return -1;
        }
    }

    release(&tickslock);
    return 0;
}

// return how many clock tick interrupts have occurred
// since start.
int sys_uptime(void)
{
    uint xticks;

    acquire(&tickslock);
    xticks = ticks;
    release(&tickslock);

    return xticks;
}


int sys_disproc(void) {
    disproc();
    return 0;
}

int sys_srand(void) {
    uint seed;
    if(argint(0, (int*)&seed) < 0) {
        return -1;
    }
    srand(seed);
    return 0;
}

int sys_setticket(void) {
    int tickets;
    int pid;
    if(argint(0, &tickets) < 0) {
        return -1;
    }
    if(argint(1, &pid) < 0) {
        return -1;
    }

    if(tickets < 0) {
        cprintf("Number of tickets must be greater than 0\n");
        return -1;
    }

    return setticket(tickets,pid);
}

int sys_getpinfo(void) {
    struct pstat *ps;
    if (argptr(0, (char**) &ps, sizeof(*ps)) < 0)
        return -1;
    
    int ret = getpinfo(&ps);
//    cprintf("Inuse\tPID\t\tTickets\t\tScheduled\tBoosts Left\n");
//    for(int i=0; i<NPROC; i++){
//        if(ps->inuse[i] == 0) {
//            continue;
//        }
//        cprintf("%d\t%d\t\t%d\t\t%d\t\t%d\n", ps->inuse[i], ps->pid[i], ps->tickets[i], ps->runticks[i], ps->boostsleft[i]);
//
//    }


    return ret;
}


//// New code goes here
int sys_thread_create(void){
  return -1;
}

int sys_thread_exit(void){
  return -1;
}

int sys_thread_join(void){
  return -1;
}

int sys_barrier_init(void)
{
  return -1;
}

int sys_barrier_check(void)
{
  return -1;
}

int sys_waitpid(void)
{
  return -1;
}

int sys_sleepChan(void) {
  return -1;
}

int sys_getChannel(void) {
  return -1;
}

int sys_sigChan(void) {
  return -1;
}

int sys_sigOneChan(void) {
  return -1;
}