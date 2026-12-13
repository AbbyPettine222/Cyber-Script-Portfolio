Notes and scripts for ReGex Labs.
# ReGex using CMD

This lab practiced using regular expressions with Windows Command Prompt (CMD).

## What I Practiced

## What I Practiced

- Using `^` to find text at the beginning of a line.
- Using `$` to find text at the end of a line.
- Using `[abcd]` to match specific letters.
- Using `[0-9]` to search for numbers.
- Using `/c:` to search for different words.
- Using `/x` to match an entire line.
- Using `findstr` to search through text files.
- Fixing RegEx commands that did not work in CMD.

## Commands Used

The commands in `regex.bat` were used to practice the regular expressions from the activity.

The lab included searches using:
- `animals.txt`
- `codes.txt`
- `jokes.txt`

The batch file contains the CMD commands used during the lab.

## Notes on Commands

Some of the regular expressions did not work in CMD, so I had
to make a few changes to my commands.

- `^[abcd]` finds lines that start with a, b, c, or d.
- `000$` finds lines that end with three zeros.
- `[0-9][0-9][0-9]$` finds lines that end with at least three digits.
- `/c:"dog" /c:"cat"` searches for lines containing either dog or cat.
- `"ha"` searches for lines containing ha.

This helped me understand that not all scripting tools use
regular expressions in the same way. I also learned how
small changes to a command can affect my search results.

## Use of AI Statement

I used ChatGPT as an extra resource while finishing Lab 2. I mainly used it to simplify instructions, resolve errors, and explain steps when I faced challenges.

For the RegEx part, ChatGPT assisted me in understanding patterns and spotting potential errors. For the SQLite part, I used ChatGPT to fix commands that weren't working, clarify steps like finding the right folder in Command Prompt to run my SQL script, and review my findings.

I executed the tasks, ran the commands, and looked at the results myself. ChatGPT was used to help troubleshoot, clarify, and verify my work.
