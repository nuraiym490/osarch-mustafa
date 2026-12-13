# Lab 9 — The help-system scavenger hunt

Pair: No pair  Driver first half:
Machine: DESKTOP-TMR0L2E
Date: 13.12.2026


## What I did

I did all questions and compared with cmd


## Result

## Q1 

**Answer:** Stop-Service, parameter -Force.
**Path:** Get-Command *service* → Get-Help Stop-Service -Examples → Get-Help Stop-Service -Parameter Force 

## Q2

**Answer:** Get-Command -Noun Process
**Path:** Get-Help Get-Command -Parameter Noun → Get-Command -Noun Process.

## Q3 

**Answer:** -Recurse goes into subfolders, -Depth limits the number of levels.
**Path:** Get-Help Get-ChildItem -Parameter Recurse → Get-Help Get-ChildItem -Parameter Depth.

## Q4 

**Answer:** Get-ChildItem -Hidden -Force is different: it shows hidden items together with the normal ones.
**Path:** Get-Help Get-ChildItem -Parameter Hidden → Get-Help Get-ChildItem -Parameter Force → Get-Help Get-ChildItem -Parameter Attributes.

## Q5 

**Answer:** ? → Where-Object, % → ForEach-Object, sort → Sort-Object.
**Path:** Get-Alias ?, Get-Alias %, Get-Alias sort.

## Q6 

**Answer:** Get-Content <file> -Tail 10.
**Path:** Get-Command *content* → Get-Help Get-Content -Parameter Tail.

## Q7

**Answer:** about_Comparison_Operators; the case-sensitive equality operator is -ceq (plain -eq is case-insensitive).
**Path:** Get-Help about_*operators* → Get-Help about_Comparison_Operators 

## Q8 

**Answer:** WorkingSet64 (physical memory in use, in bytes)
**Path:** Get-Process *, Get-Process | Get-Member

## Q9

**Answer:** Get-Process | Sort-Object CPU -Descending | Select-Object -First 5 Name, CPU | Format-List *
**Path:** Get-Process *, Get-Help Get-Process -Examples, Get-Command *Sort*, Get-Help Sort-Object -Examples, Get-Help Select-Object -Examples

## Q10 

**Answer:** Test-NetConnection, parameter -Port 
**Path:** Get-Command *port*, Get-Help Test-NetConnection -Examples, Get-Help Test-Connection -Examples, Get-Help Test-NetConnection -Parameter Port

## Q11

**Answer:** Import-Csv, parameter -Delimiter ';'.
**Path:** Get-Command *csv* → Get-Help Import-Csv -Parameter Delimiter.

## Q12

**Answer:** Get-ExecutionPolicy -List. The scopes are explained in about_Execution_Policies.
Output on my machine:

**Path:** Get-Help about_*operator*, Get-Help about_*execution*, Get-Help about_Execution_Policies -Examples, Get-Help Get-ExecutionPolicy -Examples, Get-Help Get-ExecutionPolicy -Parameter List

## Q13

**Answer:** Get-WinEvent -LogName System -MaxEvents 20 (it returns the newest events first).
**Path:** Get-Command *event* → Get-Help Get-WinEvent -Examples → Get-Help Get-WinEvent -Parameter MaxEvents.

## Q14

**Answer:** System.DateTime; the method is AddDays(30).
**Path:** Get-Date | Get-Member → Get-Date | Get-Member -MemberType Method -Name Add*.

## Q15

**Answer:** -WhatIf, documented in about_CommonParameters 
**Path:** Get-Help about_*parameter*, Get-Help about_CommonParameters -Examples

## CMD

Three of the questions solved in CMD (the output is in evidence/cmd-equivalents.txt):

| Question | PowerShell | CMD | CMD path |
|----------|------------|-----|----------|
| Q3 | Get-ChildItem -Recurse | dir C:\dojo /s /b | dir /? → /S. There is no switch to limit the depth, so -Depth has no CMD equivalent. |
| Q4 | Get-ChildItem -Hidden | dir /a:h "%USERPROFILE%" | dir /? → /A with attribute H. |
| Q13 | Get-WinEvent -LogName System -MaxEvents 20 | wevtutil qe System /c:20 /rd:true /f:text | wevtutil /? → wevtutil qe /? → /c (count), /rd (newest first), /f (format). |


## What did not work the first time

Had problems with virtual machine itself(with shared folders to get cmd-equivalents.txt). Also forgot my password(virtual machine) and got stuck for 15 minutes with recalling it. 

## Evidence

- [evidence/cmd-equivalents.txt]