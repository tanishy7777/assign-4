// user/fairness_test.c
#include "types.h"
#include "stat.h"
#include "user.h"
#include "pstat.h"

#define TICKS 100   // let them run long enough for fair ratio

int
main(int argc, char *argv[])
{
    int pidA = fork();
    if(pidA == 0){
        printf(1, "Child A starting\n");
        while (1) {
        }
    }
    else if (pidA < 0) {
        printf(1, "Fork failed!\n");
        exit();
    }
    else {
        setticket(16, pidA);
    }

    int pidB = fork();
    if(pidB == 0){
        printf(1, "Child B starting\n");
        while (1) {
        }
    }
    else if (pidB < 0) {
        printf(1, "Fork failed!\n");
        exit();
    }
    else {
        setticket(4, pidB);
    }

    // Let them run for some ticks
    sleep(TICKS);

    struct pstat ps;
    if (getpinfo(&ps) < 0) {
        printf(1, "getpinfo failed\n");
        exit();
    }
    int a_runt = 0, b_runt = 0;
    printf(1, "Inuse\tPID\tTickets\tScheduled\tBoosts Left\n");
    for(int i=0; i<NPROC; i++){
        if(ps.inuse[i] == 0) continue;
        if (ps.pid[i] == pidA) a_runt = ps.runticks[i];
        if (ps.pid[i] == pidB) b_runt = ps.runticks[i];
        printf(1, "%d\t%d\t%d\t%d\t%d\n",
               ps.inuse[i], ps.pid[i], ps.tickets[i],
               ps.runticks[i], ps.boostsleft[i]);
    }

    if (a_runt > 0) {
        float ratio = (float)a_runt / (float)b_runt;
        printf(1, "observed ratio A/B = %d.%d (expected ~4.0)\n",
               (int)ratio, (int)((ratio - (int)ratio) * 100));
    } else {
        printf(1, "A ran 0 ticks (something wrong)\n");
    }

    // forcibly kill children
    kill(pidA);
    kill(pidB);
    wait();
    wait();

    exit();
}
