# Lab 5: Bash Scripting

## Overview

In this lab, I practiced using Bash in VS Code with Git Bash
and in Kali Linux. I created a script to collect system
information and check for failed login attempts.

## Commands and Symbols I Used

- `pwd` - Shows my current folder.
- `ls` - Lists files and folders.
- `cd` - Moves to another folder.
- `echo` - Displays a message.
- `date` - Shows the current date and time.
- `df -h` - Shows disk usage in an easy-to-read format.
- `who` - Shows logged-in users.
- `uname -a` - Shows system and kernel information.
- `grep` - Searches for specific text in a file.
- `tail` - Shows the last lines of a file or output.
- `wc -l` - Counts the number of lines.
- `chmod +x` - Gives a file permission to run.
- `nano` - Allows me to edit files in the terminal.
- `|` - Sends results to the next command.
- `>` - Saves output into a file.
- `$()` - Uses the result of a command.

## What I Did

- Created and edited a Bash script.
- Collected system information.
- Searched for failed login attempts in auth.log.
- Saved my results into text files.
- Created reports with the date and time in the filename.
- Ran my script in Git Bash and Kali Linux.
- Compared the results from both environments.

## Comparing Git Bash and Kali Linux

| Information | Git Bash | Kali Linux |
| --- | --- | --- |
| Disk usage | 85% | 51% |
| Login sessions displayed | 0 | 4 |
| System information | MINGW64 | Linux |
| Failed login attempts | 3 | 3 |

Both environments found the same number of failed login
attempts because I used the same auth.log file.

## Troubleshooting

- Downloaded and extracted the missing lab files in Kali.
- Fixed errors while editing my script in Nano.
- Corrected the capitalization of my grep command.
- Fixed errors when checking file permissions.
- Corrected my report filename.

## What I Learned

I learned how to use Bash to collect system information
and search for failed login attempts. I also learned that
the same commands can give different results depending
on the environment I am working in.

This lab helped me become more comfortable using Linux,
working in the terminal, and fixing my own errors.

## Running the Script

The script requires the provided auth.log file to be
in the current working folder.

## Use of AI Statement

I used ChatGPT as a resource for clarification,
troubleshooting, organizing my code comments, and
revising my written report.

For example, when I accidentally entered insert file mode
in Nano, I asked for help returning to my script.

I personally completed the lab, entered and executed
commands, tested the script in both environments, and
collected my screenshots.

AI was used to support my understanding of the material
and provide guidance through the assignment.

To run the script:

    chmod +x triage_starter.sh
    ./triage_starter.sh
