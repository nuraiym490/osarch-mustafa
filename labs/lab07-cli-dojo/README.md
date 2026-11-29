# Lab 7 — CLI dojo

Pair:  no pair                   Driver first half:
Machine:DESKTOP-TMR0L2E
Date:29.11.2026

## What I did
first of all i changed text file name to just output(temporarely) to work with it more comfortable. And then twenty timed challenges step by step. Total time 58:44

## Result
| # | Challenge | Command | Time |
|---|-----------|---------|------|
| 1 | Print the full path of the current directory | cd | 00:11 |
| 2 | Show the computer name and the logged-in account | hostname & whoami| 01:10 |
| 3 | Create C:\dojo\logs\old and C:\dojo\backup with one command | mkdir C:\dojo\logs\old C:\dojo\backup | 02:30 |
| 4 | Create notes.txt with "dojo started" and the current time, one line |(echo dojo started & echo %time%) > C:\dojo\notes.txt | 04:10 |
| 5 | Show the full path of the ping program | where ping | 05:01 |
| 6 | Show only IPv4 address, default gateway and DNS from ipconfig | `ipconfig | findstr /c:"IPv4" /c:"Default Gateway" /c:"DNS Servers"` | 08:30 |
| 7 | Save the process list to procs.txt, print its line count |tasklist > C:\dojo\procs.txt
find /c /v "" C:\dojo\procs.txt | 11:03 |
| 8 | Start Notepad, find its PID, end it by PID |`start notepad tasklist | findstr /i notepad taskkill /f /pid 10536 `| 14:38 |
| 9 | Print only the ERROR lines of app.log | findstr "ERROR" C:\dojo\logs\app.lo | 16:03 |
| 10 | Print how many lines of app.log are not INFO lines | findstr /v "INFO" C:\dojo\logs\app.log | find /c /v ""| 18:34 |
| 11 | Copy app.log to backup, show the size of both copies with one dir | copy C:\dojo\logs\app.log C:\dojo\backup
dir C:\dojo\logs\app.log C:\dojo\backup | 20:48 |
| 12 | Run dir C:\nothing-here so nothing shows on screen and the error goes to errors.txt |type dir C:\nothing-here 2> C:\dojo\errors.txt
type C:\dojo\errors.txt | 23:30 |
| 13 | Ping the gateway once, print "gateway OK" or "gateway DOWN" | ping -n 1 192.168.254.1 | findstr TTL= > nul && echo gateway OK || echo gateway DOWN | 27:30 |
| 14 | Print lines mentioning user1, case-insensitive, with line numbers; explain why more than one |findstr /i /n "user1" C:\dojo\logs\app.log | 30:38|
| 15 | Print scores.txt sorted from highest to lowest |sort /r C:\dojo\scores.txt | 32:00 |
| 16 | List only processes using more than 50 MB of memory | tasklist /FI "memusage gt 51200" | 36:30 |
| 17 | Find the process listening on TCP port 135 (name, not just PID) | netstat -ano | findstr ":135" | findstr LISTENING
tasklist /fi "pid eq 1392"| 40:46 |
| 18 | Make dojo.test resolve to 127.0.0.1, prove with ping, undo, prove again | echo 127.0.0.1 dojo.test >> C:\Windows\System32\drivers\etc\hosts ping -n 1 dojo.test findstr /v "dojo.test" C:\Windows\System32\drivers\etc\hosts > C:\dojo\hosts.tmp copy /y C:\dojo\hosts.tmp C:\Windows\System32\drivers\etc\hosts ipconfig /flushdns ping -n 1 dojo.test| 45:59 |
| 19 | List every file under C:\dojo with path and size in bytes | for /r C:\dojo %f in (*) do @echo %f %~zf | 49:30 |
| 20 | Mirror logs to backup\logs with a log file; add file, mirror; delete it, mirror; mirror again; print exit codes | robocopy C:\dojo\logs C:\dojo\backup\logs /MIR /LOG+:C:\dojo\robocopy.log echo run 1 exit code: %errorlevel% echo run 2 exit code: %errorlevel% echo run 3 exit code: %errorlevel% echo run 4 exit code: %errorlevel% | 58:44 |
## What did not work the first time
At least one thing. What I saw, what it turned out to be, what I did about it.
"Џ®¤Ї ЇЄ  Ё«Ё д ©« C:\dojo\logs\old г¦Ґ бгйҐбвўгҐв.
ЋиЁЎЄ  ў® ўаҐ¬п ®Ўа Ў®вЄЁ: C:\dojo\logs\old.
Џ®¤Ї ЇЄ  Ё«Ё д ©« C:\dojo\backup г¦Ґ бгйҐбвўгҐв.
ЋиЁЎЄ  ў® ўаҐ¬п ®Ўа Ў®вЄЁ: C:\dojo\backup."
had text like this in output-all-challenges. Solved by chcp 65001 > nul comand
Also had problem with #18 because access was denied, it was solved pretty quick.
Had also problems with screenshots i always forget to take them right after one challenge, so in evidence/screenshot time is a little messed up. 
## Evidence

- [evidence/output-all-challenges.txt]
- [evidence/screenshots/]
