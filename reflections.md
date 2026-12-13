# CYGR 502 - Weekly Reflections

## Week 1: Introduction and GitHub

Coming into this course, I had almost no experience with coding or scripting. My only previous experience was creating a website in high school, which was very different from what we would be learning in this course. Most of the information and terminology were new to me.

During the first week, I was introduced to GitHub and how we would be using it to create a portfolio throughout the semester. I learned that GitHub allows me to store my scripts, organize my files into folders, and keep track of changes I make to my work.

Since I am interested in pursuing a career in law enforcement and cybersecurity, I wanted to understand how scripting could be used in these fields. My goal for this course was to become more comfortable with coding and develop skills that I could continue to build on.

## Week 2: CMD Basics

This week, I was introduced to Windows Command Prompt (CMD). Before this course, I was used to managing my files through File Explorer. I did not realize how many of those same tasks could be completed by typing commands.

I practiced using `cd` to change folders, `mkdir` to create folders, and `dir` to display files and folders. I also learned how to use commands to create and delete files. These commands helped me understand how to navigate a computer through the terminal.

One thing I learned was how important it is to know which folder I am working in. If I am in the wrong folder, a command might not work because the computer cannot find the file I am looking for. This was an important lesson that continued to help me throughout the semester.

## Week 3: CMD, GitHub, and VS Code

This week covered binary, hexadecimal, and decimal numbers. I was introduced to different ways that numbers and information can be represented on a computer. I also continued learning how to use GitHub and Visual Studio Code.

For Lab 1, I created a batch script for the Campus Club Booth activity. I practiced creating folders, writing notes into text files, making backup copies, moving files, and searching for specific words. I learned that the `>` symbol writes information into a file, while `>>` adds information without removing what is already there.

One challenge I faced was finding the correct file paths. I also had to extract my files from a ZIP folder before I could work with them properly. Working through these problems helped me understand that an error does not always mean the command itself is wrong.

I learned that a batch script allows me to run multiple commands together instead of typing each command separately. I can see how this would be helpful in cybersecurity when completing the same tasks multiple times.

## Week 4: Regular Expressions

This week, I was introduced to regular expressions, also known as RegEx. I learned that RegEx allows me to search for specific patterns in text instead of having to read through an entire file.

During our in-class activity, I worked with text files containing animals, codes, and jokes. I practiced using `findstr` in CMD to search through these files. I learned that the `^` symbol searches at the beginning of a line, `$` searches at the end of a line, and `[0-9]` matches digits.

One thing I found interesting was how changing or moving a single symbol could change my results. Some of the patterns did not work in CMD because `findstr` does not support every type of regular expression. I had to adjust some of my commands to find the information I needed.

This activity helped me understand why RegEx is useful in cybersecurity. An investigator may have hundreds or thousands of lines of information to review. Using RegEx can make it easier to find specific information without searching through everything manually.

## Week 5: Continued RegEx Practice

This week continued our practice with regular expressions. The class materials focused on searching through web and email information.

I gained a better understanding of how different patterns can be used depending on what information I am trying to find. For example, searching for a specific word is different from searching for a pattern that contains letters, numbers, or special characters.

I also learned that it is important to understand what each symbol does rather than simply copying a pattern. If I understand the symbols, I can make changes when my search does not give me the results I expected.

I can see how these skills could be useful when investigating suspicious emails, reviewing website information, or searching through log files. RegEx can help narrow down the information that an investigator needs to review.

## Week 6: SQLite

This week, I learned about SQLite and how databases can be used to store and organize information. Before this activity, I did not have much experience working with databases or writing SQL commands.

During our first activity, I created an equipment database that kept track of borrowed and available equipment. I learned how to use `CREATE TABLE` to create a table and `INSERT INTO` to add records. I also learned that a primary key gives each record its own unique ID.

During the login events activity, I practiced using `SELECT` to display information, `COUNT` to count records, and `GROUP BY` to group records with matching information.

For Lab 2, I used SQL to investigate suspicious login activity. I found that Morgan had eight failed login attempts and Daniel had five. I also reviewed IP addresses and looked at whether failed attempts were followed by successful logins.

This lab helped me understand how databases can be useful in cybersecurity. Rather than looking through every login record, I could use SQL commands to find specific accounts and patterns. I also learned that failed login attempts alone do not prove that an account was compromised.

## Week 7: Introduction to PowerShell

This week, I was introduced to PowerShell and learned some of the differences between PowerShell and CMD. Although both allow me to type commands into a terminal, PowerShell provides additional ways to work with information.

During my practice activity, I used `Write-Output` to display messages and `Get-Date` to display the current date and time. I also learned how variables begin with a dollar sign and can store information that I may need later.

I practiced using `Get-Process` to view running processes and `Where-Object` to filter the results. I learned that the pipe symbol `|` allows me to send information from one command to another. I also used `Export-Csv` to save process information into a CSV file.

This activity helped me understand that PowerShell can do more than manage files and folders. It can also collect information about a computer and save that information for someone to review later. This could be useful for cybersecurity professionals who need to investigate what is happening on a system.

## Week 8: PowerShell and Evidence Organization

During our in-class activity, I used PowerShell to prepare evidence files for Lab 3. I created a main folder and six subfolders and organized 12 evidence files into their correct locations.

I used `New-Item` to create folders, `Move-Item` to move files, and `Get-ChildItem` to view files. I also learned how `.Count` could help me check that all the required files were present.

For Lab 3, I acted as a cybersecurity investigator looking into a possible ransomware incident. I reviewed recently modified files, temporary files, a suspicious URL, insurance policy documents, and network connection records. I also created a timeline to organize files based on when they were last modified.

One of the most important things I learned was the difference between an observation and a hypothesis. An observation is something I can see in the evidence, while a hypothesis is a possible explanation for what happened.

For example, finding a suspicious link does not prove that someone clicked on it or that it caused a cyberattack. More evidence would be needed to support that conclusion.

This lab helped me understand the importance of preserving evidence, documenting findings, and avoiding conclusions that are not supported by the evidence. These are skills that I hope to use in my future career.

## Week 10: Python

This week, I was introduced to Python. I learned how to use variables, lists, dictionaries, loops, functions, and `if` and `else` statements. I also practiced using `print()` to display information and `input()` to allow someone to enter information into a program.

During our in-class activity, I worked with fictional login records. I created a script that went through each account and displayed a security alert depending on the number of failed login attempts. This helped me understand how loops can save time because I did not need to write separate instructions for every account.

For Lab 4, I combined Python, RegEx, and SQLite to create a login triage script. I used `re.search()` to find usernames and failed login attempts in a text file. I then used a threshold to decide whether an account should receive an alert.

When I used a threshold of three, my script found four alerts. When I changed the threshold to five, my script found two alerts. This helped me understand how changing one number in a script can affect the results.

One challenge I faced was understanding indentation. I also had trouble figuring out where to place some of my database commands. Working through these errors helped me understand how the different parts of my script worked together.

I can see how Python would be useful in cybersecurity because it allows analysts to review large amounts of information without having to check every record themselves.

## Week 14: Bash

This week, I was introduced to Bash scripting and practiced using it in VS Code with Git Bash and in Kali Linux. I learned how to create a script that collects system information and checks for failed login attempts.

Some of the commands I practiced included `df -h` to view disk usage, `who` to check logged-in users, `uname -a` to view system information, and `grep` to search for specific text. I also learned how to save the output of my script into a report using the `>` symbol.

One challenge I faced was locating my lab files in Kali. When I first opened my Downloads folder, it was empty because I had not downloaded the required files. Once I downloaded and extracted them, I was able to continue.

I also struggled with editing my script in Nano because I accidentally entered insert file mode. Another mistake I made was using a capital letter when searching for failed passwords. This helped me understand that capitalization matters when using `grep`.

When I compared my results, Git Bash showed 85% disk usage, while Kali showed 51%. Git Bash did not display any logged-in users, while Kali displayed four login sessions. Both environments found three failed login attempts because I used the same log file.

This lab taught me that different results do not always mean that a script is broken. It is important to understand the environment I am working in before deciding whether something is wrong.

## Class Presentation

For my class presentation, I prepared an explanation of my Python log triage script. I focused on explaining variables, thresholds, and how my script checks for failed login attempts.

Preparing for this presentation helped me realize the difference between knowing how to run a script and understanding what the code actually does. I had to look at each line and think about why it was included and how it affected my results.

For example, I practiced explaining how the threshold variable stores the number of failed login attempts needed to trigger an alert. I also explained how the script can check multiple accounts instead of requiring someone to review each account individually.

Being able to explain my work in simple words helped me become more comfortable with the material. It also showed me that I had developed a better understanding of Python since the beginning of the course.

## Final Reflection

Looking back at the beginning of this course, I can see how much progress I have made. I came into this class with almost no coding or scripting experience. Many of the commands, symbols, and terms were unfamiliar to me.

Throughout the semester, there were times when I struggled with understanding instructions, finding the correct file paths, and figuring out why my scripts were not working. However, working through these challenges helped me become more comfortable with troubleshooting.

One of the biggest things I learned was that making mistakes is part of learning how to code. Instead of immediately assuming that my entire script was wrong, I learned to look at individual commands, check my file locations, and review my results.

I also learned how different scripting languages can be used together. For example, in Lab 4, I used Python, RegEx, and SQLite in one assignment. This helped me understand that different tools can work together to complete a cybersecurity task.

My future career goal is to work for the FBI. I believe the skills I developed in this course can help me build a stronger foundation for cybersecurity, digital forensics, and criminal investigations.

Although I still have a lot to learn, I am proud of the progress I have made throughout this semester. I feel more comfortable reading scripts, understanding commands, and working through errors than I did at the beginning of the course.

## Final Portfolio Testing and Review

Before submitting my portfolio, I created a separate copy of my GitHub repository to test my scripts without affecting my original work. I successfully ran my CMD, RegEx, PowerShell Activity 1, and Bash scripts. I also checked all my PowerShell scripts for syntax errors and corrected several file naming and path issues.

I was unable to fully retest my SQLite, Python, and remaining PowerShell scripts because the necessary software or original lab files were unavailable in my current environment. However, I reviewed the scripts and verified their required files where possible.

This process helped me understand the importance of testing, troubleshooting, and making sure scripts can work in different environments. It also showed me how much progress I have made since the beginning of this course.

## Use of AI Statement

I used ChatGPT as a resource to help organize my weekly reflections, improve my wording, and explain some of the concepts I learned throughout the semester. My reflections are based on my completed labs, in-class activities, troubleshooting experiences, and personal learning experiences. I reviewed the information and made changes where needed to make sure my reflections accurately represented my work and understanding of the course.
