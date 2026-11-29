@echo off

REM ReGex - Regular Expressions Using CMD
REM This script uses regular expressions to search for
REM specific patterns inside different text files.


REM --------------------------------------------------
REM PART A: SET UP THE WORKING DIRECTORY
REM --------------------------------------------------

REM @echo off prevents commands from displaying as they run.

REM Navigate to the regex folder on the Desktop.
REM /d allows CMD to change both the drive and directory.
REM %USERPROFILE% identifies the current user's profile folder.
cd /d "%USERPROFILE%\Desktop\regex"


REM --------------------------------------------------
REM PART B: SEARCH ANIMALS.TXT
REM --------------------------------------------------

REM findstr searches for matching text inside a file.
REM /r enables regular expression searching.

REM ^ matches the beginning of a line.
REM Find lines that begin with cat.
findstr /r "^cat" animals.txt

REM $ matches the end of a line.
REM Find lines that end with dog.
findstr /r "dog$" animals.txt

REM Find lines that end with cat.
findstr /r "cat$" animals.txt

REM Find lines that begin with dog.
findstr /r "^dog" animals.txt

REM /x requires the entire line to match the pattern.
REM Find lines that contain only the word cat.
findstr /r /x "cat" animals.txt


REM --------------------------------------------------
REM PART C: SEARCH CODES.TXT
REM --------------------------------------------------

REM [0-9] matches any digit between 0 and 9.
REM Find lines containing at least one number.
findstr /r "[0-9]" codes.txt

REM [abcd] matches any one of the listed letters.
REM Find lines beginning with a, b, c, or d.
findstr /r "^[abcd]" codes.txt

REM Find lines ending with three zeros.
findstr /r "000$" codes.txt

REM Each [0-9] represents one digit.
REM Find lines ending with at least three digits.
findstr /r "[0-9][0-9][0-9]$" codes.txt


REM --------------------------------------------------
REM PART D: SEARCH JOKES.TXT
REM --------------------------------------------------

REM Search for lines containing either dog or cat.
REM Multiple search strings act as alternatives.
findstr /r /c:"dog" /c:"cat" jokes.txt

REM Search for one or more occurrences of ha.
REM The first ha is required.
REM The remaining characters allow additional repetitions.
REM FINDSTR does not support the standard + quantifier.
findstr /r "ha" jokes.txt

REM Find lines ending with ing.
findstr /r "ing$" jokes.txt


REM --------------------------------------------------
REM TROUBLESHOOTING NOTES
REM --------------------------------------------------

REM Problem 1: The original alternation pattern used
REM grouping and the pipe symbol, which FINDSTR does
REM not support as standard RegEx operators.
REM Correction: Use separate search strings with /c:.

REM Problem 2: The original repetition pattern used
REM the + quantifier, which FINDSTR does not support.
REM Correction: Search for ha directly to match lines
REM containing at least one occurrence.


REM --------------------------------------------------
REM WHAT I LEARNED
REM --------------------------------------------------

REM I learned how to use regular expressions to search
REM for specific patterns inside text files.
REM
REM I learned how anchors and character sets help narrow
REM search results instead of searching manually.
REM
REM I also learned that different tools support different
REM RegEx features, so a pattern that works in one tool
REM may not work in another.
