# Bandit Levels 0–10

This file documents my practical work on OverTheWire Bandit.

## Level 0
- Command: `ssh bandit0@bandit.labs.overthewire.org -p 2220`
- Learning: Learned how to connect to a remote Linux machine using SSH.

### Level 0 → Level 1

**Command:**
`ls`

**Output:**
`readme`

**Command:**
`cat readme`

**Output:**
Congratulations on your first steps into the bandit game!!

**What I learned:** The ls command lists files, while cat displays file contents.
## Level 1
- Command: `cat readme`
- Learning: Learned how to read a file using the cat command.

## Level 1 → Level 2

**Command 1:**
`ls`

**Output:**
`-`

**Command 2:**
`cat ./-`

**Output:**
Password for Level 2 (not included for security).

**What I learned:**
The `./` prefix allows us to access a file whose name is a hyphen (-).
## Level 2
- Command: `cat ./-`
- Learning: Learned how to read a file with a special character in its name.

## Level 2 → Level 3

**Command 1:**
`ls`

**Output:**
`--spaces in this filename--`

**Command 2:**
`cat ./"--spaces in this filename--"`

**Output:**
Password for Level 3 (not included for security).

**What I learned:**
Quotation marks and `./` help access files with spaces and special characters in their names.
## Level 3
- Command: `cat ./--spaces\ in\ this\ filename--`
- Learning: Learned how to handle filenames containing spaces.

## Level 3 → Level 4

**Command 1:**
`ls -la`

**Output:**
`inhere`

**Command 2:**
`cd inhere`

**Command 3:**
`ls -la`

**Output:**
`...Hiding-From-You`

**Command 4:**
`cat ./...Hiding-From-You`

**Output:**
Password for Level 4 (not included for security).

**What I learned:**
The `ls -la` command displays hidden files, and `cd` changes directories.

## Level 4
- Command: `cd inhere`
- Learning: Learned how to navigate directories and find hidden files.

## Level 4 → Level 5

**Command 1:**
`ls -la`

**Output:**
`inhere`

**Command 2:**
`cd inhere`

**Command 3:**
`ls -la`

**Output:**
Files from `-file00` to `-file09`.

**Command 4:**
`file ./*`

**Output:**
`-file07: ASCII text`
All other files: data.

**Command 5:**
`cat ./-file07`

**Output:**
Password for Level 5 (not included for security).

**What I learned:**
The `file` command identifies file types. The `cat` command displays readable text.

## Level 5
- Command: `file ./*`
- Learning: Learned how to identify file types.

## Level 5 → Level 6

**Commands:**
- `ls`
- `cd inhere`
- `find . -type f -size 1033c ! -executable`
- `cat ./maybehere07/.file2`

**Output:**
`./maybehere07/.file2`

The file contained the password for Level 6 (not included for security).

**What I learned:**
The `find` command searches for files using conditions such as size and permissions.

## Level 6
- Command: `find . -type f -size 1033c`
- Learning: Learned how to search for files by size.

## Level 6 → Level 7

**Command:**
`find / -type f -user bandit7 -group bandit6 -size 33c 2>/dev/null`

**Output:**
`/var/lib/dpkg/info/bandit7.password`

**Command:**
`cat /var/lib/dpkg/info/bandit7.password`

**Output:**
Password for Level 7 (not included for security).

**What I learned:**
The find command can search files by owner, group and size. The `2>/dev/null` part hides error messages.

## Level 7
- Command: `find / -type f -user bandit7 -group bandit6 -size 33c 2>/dev/null`
- Learning: Learned how to search files using ownership, group, and size.

## Level 7 → Level 8

**Command 1:**
`ls`

**Output:**
`data.txt`

**Command 2:**
`grep "millionth" data.txt`

**Output:**
Line containing the word `millionth` and the Level 8 password (password not included).

**What I learned:**
The grep command searches for specific words or patterns inside a file.

## Level 8
- Command: `grep "millionth" data.txt`
- Learning: Learned how to search for specific text in a file.

## Level 8 → Level 9

**Command 1:**
`ls`

**Output:**
`data.txt`

**Command 2:**
`sort data.txt | uniq -u`

**Output:**
One unique line containing the Level 9 password (not included).

**What I learned:**
The sort command arranges lines, while uniq -u displays lines that occur only once.

## Level 9
- Command: `sort data.txt | uniq -u`
- Learning: Learned how to identify unique lines.

## Level 9 → Level 10

**Command 1:**
`ls`

**Output:**
`data.txt`

**Command 2:**
`strings data.txt`

**Output:**
Readable text strings, including the line containing the Level 10 password after a sequence of `=` characters.

**What I learned:**
The `strings` command extracts readable text from files containing non-text data.

## Level 10
- Command: `strings data.txt | grep "=="`
- Learning: Learned how to extract readable text from a file.
- Also practiced: `base64 -d data.txt`
- Learning: Learned how to decode Base64 data.
  ## Final Learning Summary

Through Bandit Levels 0–10, I practiced Linux commands for file navigation, reading files, searching, identifying file types, filtering text, and decoding Base64 data.

All activities were performed only on the official OverTheWire Bandit practice range. No other systems were tested.

## Level 10 - Additional File Information

Command: `ls -l`

Output: `-rw-r----- 1 bandit11 bandit10 69 data.txt`

Learning: Learned how Linux displays file ownership, permissions, and file size.

Command: `file data.txt`

Output: `data.txt: ASCII text`

Learning: Learned how to identify a file's type.
