# Lab 8 — Bandit 0–12, and your first bash script

Pair: No pair  Driver first half:
Machine: DESKTOP-TMR0L2E
Date: 06.12.2026

## What I did

Solved Bandit levels 0–12 over SSH (`bandit.labs.overthewire.org`, port 2220), then wrote `scripts/bandit.sh`, which takes a level number and connects to that level. It refuses to run if the argument is missing or is not a number.


## Result


| Level | Command | Reasoning |
|-------|---------|-----------|
| 0 | ssh bandit0@bandit.labs.overthewire.org -p 2220 <br> cat readme | The server listens on 2220, not the default 22, so the port has to be given with -p; the password for level 1 is in the readme file in the home directory. |
| 1 | cat ./- | The name - is read by cat as standard input, so I gave it a path, ./-, which can only mean a file. |
| 2 | 	cat ./"--spaces in this filename--" | The shell splits unquoted spaces into separate arguments, so the whole name has to be quoted to be one file name. |
| 3 | ls -a inhere <br> cat inhere/...Hiding-From-You | A name starting with a dot is hidden from plain ls, so I needed ls -a to see it. |
| 4 | file ./inhere/-file* <br> cat ./inhere/-file07 | Ten files look alike, so I used file to see the type of each and only one was ASCII text; the ./ prefix stops the leading dash being read as an option. |
| 5 | find inhere -type f -size 1033c ! -executable <br> cat inhere/maybehere07/.file2 | The file is only described by properties, so find filters on them instead of me opening every file in the nested directories. |
| 6 | find / -type f -user bandit7 -group bandit6 -size 33c 2>/dev/null <br> cat /var/lib/dpkg/info/bandit7.password | The file can be anywhere on the server, so I searched from / by owner, group and size and sent the many "Permission denied" errors to /dev/null so that only the match was left. |
| 7 | grep millionth data.txt | data.txt is thousands of lines long and the password sits on the line next to the word millionth, so grep prints exactly that line. |
| 8 | `sort data.txt \| uniq -u` | uniq only compares neighbouring lines, so I sorted first to bring duplicates together, and -u prints only the line that occurs exactly once. |
| 9 | `strings data.txt \| grep '=='` | data.txt is binary, so strings extracts the human-readable parts and grep keeps the line where the password is preceded by several = characters. |
| 10 | `base64 --decode data.txt` | The file content is base64-encoded text, which base64 -d decodes back to the original line. |
| 11 | `cat data.txt | tr '[A-Za-z]' '[N-ZA-Mn-za-m]'` | The text is ROT13, a rotation of every letter by 13 places, and tr maps each letter to the one 13 places along, which also undoes it because 13 is half of 26. |
| 12 | mktemp -d <br> cd /tmp/tmp.zbyLAAUi7R <br> cp ~/data.txt . <br> xxd -r data.txt jstdata <br> file jstdata <br> mv jstdata jstdata.gz && gzip -d jstdata.gz <br> file jstdata <br> mv jstdata jstdata.bz2 && bzip2 -d jstdata.bz2 <br> file jstdata <br> mv jstdata jstdata.tar && tar -xf jstdata.tar <br> file data5.bin <br> tar -xf data5.bin <br> bzip2 -d data6.bin <br> file data6.bin.out <br> tar -xf data6.bin.out <br> mv data8.bin data8.gz && gzip -d data8.gz <br> cat data8 | The file is a hex dump of data compressed over and over, so I reversed the hex with xxd -r in a temporary directory and then used file after each step to learn which of gzip, bzip2 or tar to apply next. |

### The script

`scripts/bandit.sh` checks the argument (missing, not a number, more than one, out of range 0–33), prints a message and exits with code 1 if it is wrong, and otherwise runs `ssh bandit<N>@bandit.labs.overthewire.org -p 2220`. ShellCheck reports no findings.

## What did not work the first time

I had problems with pasting passwords into bandit, it always gived "permission denied". I do not even know how did I fixed it.

## Evidence

- [evidence/script-run-level-5.txt]
- [evidence/script-run-no-argument.txt]
- [evidence/shellcheck-clean.txt]