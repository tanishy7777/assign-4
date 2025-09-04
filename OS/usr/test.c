// user/fairness_test.c
#include "types.h"
#include "stat.h"
#include "user.h"
#include "pstat.h"

#define TICKS 20   // increase for better convergence

int
main(int argc, char *argv[])
{
    int pidA = fork();
    if(pidA == 0){
        printf(1, "Child A\n");
        wait() ;
        for (int i = 0; i < 1e8; i++);
        exit();
    }
    else if (pidA < 0) {
        printf(1, "Fork failed!\n");
    }
    else {
        printf(1, "Parent A\n");
        setticket(16, pidA);
    }

    int pidB = fork();
    if(pidB == 0){
        printf(1, "Child B\n");
        wait();
        for (int i = 0; i < 1e8; i++);
        exit();
    }
    else if (pidB < 0) {
        printf(1, "Fork failed!\n");
    }
    else {
        printf(1, "Parent B\n");
        setticket(4, pidB);
    }

    // let them run for a while
    sleep(TICKS);

    struct pstat ps;
    if (getpinfo(&ps) < 0) {
        printf(1, "getpinfo failed\n");
        exit();
    }
    printf(1, "getpinfo executed\n");
    int a_runt = 0, b_runt = 0;
    printf(1, "Inuse\tPID\t\tTickets\t\tScheduled\tBoosts Left\n");
    for(int i=0; i<NPROC; i++){
        if(ps.inuse[i] == 0) {
            continue;
        }
        if (ps.pid[i] == pidA) a_runt = ps.runticks[i];
        if (ps.pid[i] == pidB) b_runt = ps.runticks[i];
        printf(1, "%d\t%d\t\t%d\t\t%d\t\t%d\n", ps.inuse[i], ps.pid[i], ps.tickets[i], ps.runticks[i], ps.boostsleft[i]);

    }

    if (a_runt > 0) {
        float ratio = (float)b_runt / (float)a_runt;
        int whole = (int)ratio;
        int fraction = (int)((ratio - whole) * 100);
        printf(1, "observed ratio B/A = %d %d (expected ~4.0)\n", whole, fraction);
    } else {
        printf(1, "A ran 0 ticks (something wrong)\n");
    }
//    disproc();

    kill(pidA);
    kill(pidB);
    wait();
    wait();
    exit();
}