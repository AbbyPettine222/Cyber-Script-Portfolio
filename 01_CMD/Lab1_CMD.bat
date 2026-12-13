@echo off
setlocal

REM CYGR 502 - Lab 1: CMD - The Campus Club Booth
REM This script uses Windows Command Prompt to create,
REM organize, and manage files and folders.
REM Turning echo off prevents commands from displaying as they run.


REM --------------------------------------------------
REM STEP 1: CREATE THE WORKING FOLDER
REM --------------------------------------------------

REM Move into the folder where the script is saved.
REM The /d option allows CMD to change the drive and folder.
cd /d "%~dp0" || exit /b 1

REM Create a working folder named cmd_lab.
REM If the folder already exists, create a new one
REM so previous lab files are not overwritten.

set "WORKDIR=cmd_lab"
if exist "%WORKDIR%" set "WORKDIR=cmd_lab_%RANDOM%_%RANDOM%"

mkdir "%WORKDIR%" || exit /b 1

REM Move into the working folder.
cd "%WORKDIR%" || exit /b 1


REM --------------------------------------------------
REM STEP 2: OPEN THE GENERAL HELP MENU
REM --------------------------------------------------

REM help displays available CMD commands.
REM This helps me find commands I may need.
help


REM --------------------------------------------------
REM STEP 3: REVIEW THE DIR COMMAND
REM --------------------------------------------------

REM The help option explains how to use a command.
REM This shows me how to use dir and its different options.
dir /?


REM --------------------------------------------------
REM STEP 4: LIST AND RECORD FOLDER CONTENTS
REM --------------------------------------------------

REM dir lists files and folders in my current folder.
dir

REM Save the folder contents into inventory.txt.
dir > inventory.txt


REM --------------------------------------------------
REM STEP 5: CREATE AND UPDATE THE NOTES FILE
REM --------------------------------------------------

REM echo displays or writes text.
REM A single greater-than symbol writes text into a file.
echo First visitor stopped by the booth > notes.txt

REM Two greater-than symbols add text without
REM removing information already in the file.
echo Second visitor asked about the club >> notes.txt


REM --------------------------------------------------
REM STEP 6: DISPLAY THE NOTES FILE
REM --------------------------------------------------

REM type displays the contents of a text file.
type notes.txt

REM The pipe sends the results to the more command.
REM more allows me to read information one page at a time.
type notes.txt | more


REM --------------------------------------------------
REM STEP 7: CREATE A BACKUP COPY
REM --------------------------------------------------

REM Create a folder named backup.
mkdir backup

REM copy creates a copy of notes.txt.
REM The original file stays in the working folder.
copy notes.txt backup\notes.txt || exit /b 1


REM --------------------------------------------------
REM STEP 8: MOVE AND RENAME THE BACKUP FILE
REM --------------------------------------------------

REM Create a folder named archive.
mkdir archive

REM move transfers the backup file into the archive folder.
move backup\notes.txt archive\ || exit /b 1

REM ren changes the name of the file.
ren archive\notes.txt notes_day1.txt || exit /b 1


REM --------------------------------------------------
REM STEP 9: SEARCH FOR A KEYWORD
REM --------------------------------------------------

REM find searches for the word visitor inside notes.txt.
REM The /i option ignores differences in capitalization.
find /i "visitor" notes.txt


REM --------------------------------------------------
REM STEP 10: CLEAN UP TEMPORARY ITEMS
REM --------------------------------------------------

REM Create a temporary file.
echo temp > junk.tmp

REM del deletes the temporary file.
del junk.tmp

REM rmdir removes the empty backup folder.
rmdir backup


REM --------------------------------------------------
REM STEP 11: UPDATE THE INVENTORY
REM --------------------------------------------------

REM Run dir again to record the updated folder contents.
REM This replaces the previous inventory information.
dir > inventory.txt


REM --------------------------------------------------
REM STEP 12: ADD A FINAL REFLECTION
REM --------------------------------------------------

REM Add a sentence explaining what I learned.
REM The original visitor notes will remain in the file.
echo I learned how to create, copy, move, and rename files >> notes.txt


REM --------------------------------------------------
REM STEP 13: END THE SCRIPT
REM --------------------------------------------------

REM Display a message when the lab is complete.
echo Lab 1 is complete!

REM pause allows me to review my results before exiting.
pause


REM --------------------------------------------------
REM TROUBLESHOOTING NOTES
REM --------------------------------------------------

REM I had trouble finding the correct file paths.
REM I updated my script to work from the folder where
REM the batch file is saved.

REM Some comments contained special CMD symbols that
REM caused problems when running the script.
REM I explained those symbols using words instead.

REM I also learned that files inside a ZIP folder
REM need to be extracted before working with them.


REM --------------------------------------------------
REM WHAT I LEARNED
REM --------------------------------------------------

REM I learned how to create, organize, and manage files
REM using CMD instead of File Explorer.

REM I also learned how a batch script allows me to run
REM multiple commands instead of typing them one at a time.

REM This lab helped me become more comfortable using CMD,
REM understanding commands, and fixing file path errors.

endlocal
