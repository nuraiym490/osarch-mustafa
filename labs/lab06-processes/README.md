# Lab 6 — Live processes and memory pressure

Pair: no pair                    Driver first half:
Machine:DESKTOP-TMR0L2E
Date:22.11.2026

## What I did

Where the tools disagree:
- Task Manager does not show the parent process, Process Explorer does.
- Windows "Working Set" is roughly Linux "RES"; "Private Bytes" is closer to what Linux calls committed virtual memory.
- htop does not show open file descriptors, so I had to read them from `/proc/<PID>/fd`. Windows tools show a Handles count, and handles cover more than files (registry keys, events, mutexes), so 8 FDs and N handles cannot be compared directly.

| | Task Manager | Process Explorer | htop |
|---|---|---|---|
| Process | svchost.exe | svchost.exe | sshd |
| PID | 976 | 976 | 2655 |
| Parent | services.exe (824) | services.exe (824) | 1,  |
| Memory | 8,772 K | Private Bytes 9,236 K / Working Set 36,624 K | RES 7840 / VIRT 10744 |
| Handles | 1137 | 1137 | 8 |

what i did before the test
free -h
swapon --show
after i watched what will happen if i allocate more memory result can be seen in evidence/memory-pressure.txt

## Result
- The same process is reported with different names and different numbers in each tool, so the figures cannot be copied between tools without knowing what each column measures.
- Memory pressure: available memory went from 4.7 Gi to 140 Mi, swap use stayed below 1 MiB, and everything was released after the test.
kernel log:
In the first run the kernel did not kill any process, because the allocation did not exceed RAM plus swap by enough. The log extract contains only unrelated e1000 network link events (`ens33 NIC Link is Down/Up`), not memory events. So in this run the kernel's response to memory pressure was to use less than 1 MiB of swap.

## What did not work the first time

I could not find sshd in ubuntu in a first attempt and only manually activating process found it

## Evidence

- evidence/task-manager.png
- evidence/process-explorer.png
- evidence/htop.png
- evidence/htop_secondpart.png
- evidence/memory-pressure.txt
- evidence/kernel-log-extract.txt
