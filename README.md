# OS Lab 5 - Process Management, Linker & Loader

## Description
C programs from the CSE233 (Operating Systems) Lab 5 at Alamein International University, with a makefile to build and run them and written answers about the linker and the loader.

- `process_creation.c` - creating a child process with `fork()`
- `file1.c` + `file2.c` - two files linked together (role of the linker)
- `simple_program.c` - a simple program inspected with `ldd` (role of the loader)
- `answers.txt` - explanations of every example, the linker, and the loader

## Installation
```bash
sudo apt install build-essential
git clone https://github.com/<your-username>/<repo-name>.git
cd <repo-name>
```

## Usage
```bash
make        # compile all programs
make run    # run all programs and show ldd output
make clean  # remove executables and object files
```

Background process commands from the lab (run in the terminal):
```bash
sleep 300 &
jobs
ps aux | grep sleep
kill -STOP <PID>
kill -CONT <PID>
kill <PID>
```

## Authors
Marawan Ahmed

## License
Distributed under the MIT License. See `LICENSE` for more information.

## Project status
Completed as a course assignment.
