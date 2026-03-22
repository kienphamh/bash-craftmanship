## 2.1 Prompt string
- File edited: ~/.bashrc
- Backup file: bashrc.bak_20260306
- To rollback: cp ~/.bashrc.bak_20260306 ~/.bashrc && source ~/.bashrc

## 2.2 Annoyingly secure file operations
- File edited: ~/.bashrc
- Aliases added: `del='rm -i'`, `copy='cp -i'`, `move='mv -i'`
- To rollback: remove the 3 alias lines from ~/.bashrc and run `source ~/.bashrc`

## 2.3 Who am I and where am I
- Command: `./2_3_who_where.sh`
- Verbose command: `./2_3_who_where.sh --verbose`
- Help: `./2_3_who_where.sh -h`
- Output: your username, your primary group, all groups, your hostname, the current directory
- Example output:
```
  mercury-winchester
  mercury-winchester
  mercury-winchester sudo docker
  kicdinmoles
  /home/mercury-winchester
```

## 2.4  Mr. Proper
- For matched files: `./2_4_mr_proper.sh`
- For deleting the matched files: `./2_4_mr_proper.sh --delete`
- Help: `./2_4_mr_proper.sh -h`
- Output: lists matched files, summary of matched and removed at the end if prompted
- Example output (dry run):
```
  Would remove: /home/mercury-winchester/notes.txt~
  Summary: 1 matched.
```

## 2.5 Ping machine
- Run: `./2_5_ping_machine.sh`
- Help: `./2_5_ping_machine.sh -h`
- Output: prints "ping" every second in place
- Press Ctrl+C to stop
- Example output:
```
  ping^C
  Ping machine stopped.
```

## 2.6 At exit help
- File edited: ~/.bash_logout
- Backup file: bash_logout.bak_20260306
- To rollback: `cp ~/.bash_logout.bak_20260306 ~/.bash_logout`

## 2.7 Console clock
- Run: `./2_7_console_clock.sh`
- UTC: `./2_7_console_clock.sh --utc`
- Help: `./2_7_console_clock.sh -h`
- Output: displays current time according to the `date` command format updating every second in place
- Press Ctrl+C to stop
- Example output:
```
  21:39:14
  20:39:14 UTC
```
