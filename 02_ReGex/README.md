Notes and scripts for ReGex Labs.
# ReGex using CMD

This lab practiced using regular expressions with Windows Command Prompt (CMD).

## What I Practiced

- Using `^` to find text at the start of a line
- Using `$` to find text at the end of a line
- Using `[ ]` to match a set of characters
- Using grouping and alternation
- Using `findstr` to search text files with regular expressions

## Commands Used

The commands in `regex.bat` were used to practice the regular expressions from the activity.

The lab included searches using:
- `animals.txt`
- `codes.txt`
- `jokes.txt`

The batch file contains the CMD commands used during the lab.

## Notes on Commands

Some commands needed to be adjusted while working in CMD because CMD has limited regular expression support.

For example:

- `[abcd]` was changed to `^[abcd]` because the `^` specifies that the letters must be at the start of the line.
- `[000$]` was changed to `000$` because `$` specifies the end of the line and should not be inside the character set.
- `\d{3}` was changed to `[0-9][0-9][0-9]` because CMD's `findstr` uses different regular expression syntax.
- The dog/cat search was changed to `/c:"dog" /c:"cat"` because FINDSTR does not support standard grouping and alternation.
- The `ha` search was changed to `"ha"` because FINDSTR does not support the standard `+` quantifier.
These changes helped the regular expressions work correctly in Windows Command Prompt.

## Use of AI Statement

I used ChatGPT as an extra resource while finishing Lab 2. I mainly used it to simplify instructions, resolve errors, and explain steps when I faced challenges.

For the RegEx part, ChatGPT assisted me in understanding patterns and spotting potential errors. For the SQLite part, I used ChatGPT to fix commands that weren't working, clarify steps like finding the right folder in Command Prompt to run my SQL script, and review my findings.

I executed the tasks, ran the commands, and looked at the results myself. ChatGPT was used to help troubleshoot, clarify, and verify my work.
