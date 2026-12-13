@echo off

REM CYGR 502 - Lab 1: CMD - The Campus Club Booth
REM This script uses Windows Command Prompt to create,
REM organize, and manage files and folders.
REM @echo off prevents commands from displaying as they run.


REM --------------------------------------------------
REM STEP 1: CREATE THE WORKING FOLDER
REM --------------------------------------------------

REM Navigate to the university OneDrive Desktop.
REM /d allows CMD to change both the drive and directory.
REM %USERPROFILE% identifies the current user's profile folder.
cd /d "%USERPROFILE%\OneDrive - Bridgewater State University\Desktop"

REM mkdir creates a new folder named cmd_lab.
mkdir cmd_lab

REM cd moves into the newly created folder.
cd cmd_lab


REM --------------------------------------------------
REM STEP 2: OPEN THE GENERAL HELP MENU
REM --------------------------------------------------

REM help displays available CMD commands.
REM This helps users find commands they may need.
help


REM --------------------------------------------------
REM STEP 3: REVIEW THE DIR COMMAND
REM --------------------------------------------------

REM /? displays instructions for a specific command.
REM This shows how to use dir and its available options.
dir /?


REM --------------------------------------------------
REM STEP 4: LIST AND RECORD FOLDER CONTENTS
REM --------------------------------------------------

REM dir lists files and folders in the current directory.
dir

REM The > symbol redirects the output into inventory.txt.
REM This creates a record of the current folder contents.
dir > inventory.txt


REM --------------------------------------------------
REM STEP 5: CREATE AND UPDATE THE NOTES FILE
REM --------------------------------------------------

REM echo displays or writes text.
REM The > symbol creates the file and writes the first line.
echo First visitor stopped by the booth > notes.txt

REM The >> symbol adds text without deleting existing content.
echo Second visitor asked about the club >> notes.txt


REM --------------------------------------------------
REM STEP 6: DISPLAY THE NOTES FILE
REM --------------------------------------------------

REM type displays the contents of a text file.
type notes.txt

REM The pipe sends the output to the more command.
REM more allows users to read longer files one page at a time.
type notes.txt | more


REM --------------------------------------------------
REM STEP 7: CREATE A BACKUP COPY
REM --------------------------------------------------

REM Create a folder named backup.
mkdir backup

REM copy creates a duplicate of notes.txt.
REM The original file remains in the cmd_lab folder.
copy notes.txt backup\notes.txt


REM --------------------------------------------------
REM STEP 8: MOVE AND RENAME THE BACKUP FILE
REM --------------------------------------------------

REM Create an archive folder to organize older notes.
mkdir archive

REM move transfers the backup copy into the archive folder.
move backup\notes.txt archive\

REM ren changes the name of the archived file.
ren archive\notes.txt notes_day1.txt


REM --------------------------------------------------
REM STEP 9: SEARCH FOR A KEYWORD
REM --------------------------------------------------

REM find searches for the word visitor inside notes.txt.
REM /i ignores differences between uppercase and lowercase.
REM Matching lines are displayed on the screen.
find /i "visitor" notes.txt


REM --------------------------------------------------
REM STEP 10: CLEAN UP TEMPORARY ITEMS
REM --------------------------------------------------

REM Create a temporary file named junk.tmp.
echo temp > junk.tmp

REM del removes the temporary file because it is no longer needed.
del junk.tmp

REM rmdir removes the backup folder after it becomes empty.
rmdir backup


REM --------------------------------------------------
REM STEP 11: UPDATE THE INVENTORY
REM --------------------------------------------------

REM Run dir again to record the updated folder contents.
REM The > symbol replaces the previous inventory listing.
dir > inventory.txt


REM --------------------------------------------------
REM STEP 12: ADD A FINAL REFLECTION
REM --------------------------------------------------

REM Append a sentence explaining what I learned.
REM The existing visitor notes remain unchanged.
echo I learned how to create, copy, move, and rename files >> notes.txt


REM --------------------------------------------------
REM STEP 13: END THE SCRIPT
REM --------------------------------------------------

REM Display a friendly message confirming completion.
echo Lab 1 is complete!

REM pause keeps the window open until a key is pressed.
REM This allows the user to review the final output.
pause


REM --------------------------------------------------
REM TROUBLESHOOTING AND PORTFOLIO NOTES
REM --------------------------------------------------

REM File Location:
REM My Desktop path uses the university OneDrive folder.
REM The script uses this path to access the correct location.
REM Quotation marks are needed because the path contains spaces.

REM File Organization:
REM My completed lab files were stored in a ZIP folder.
REM I extracted the files and organized them inside
REM the 01_CMD folder of my Cyber-Script-Portfolio.


REM --------------------------------------------------
REM WHAT I LEARNED
REM --------------------------------------------------

REM I learned how to manage files and folders using CMD
REM without relying on File Explorer.
REM
REM I also learned how to combine multiple commands into
REM a batch script to automate repetitive tasks.
REM
REM This lab helped me understand the importance of
REM correct file paths, command syntax, and documentation.
