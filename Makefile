# Makefile for CSE233 Lab 5 (Assignment 2)
#
#   make          clean, then compile and run every exercise
#   make ex1      run just one exercise (ex1 ... ex6)
#   make clean    delete the compiled files

run: clean ex1 ex2 ex3 ex4 ex5 ex6

# Exercise 1: fork()
ex1:
	@echo "=== Exercise 1: fork() ==="
	gcc fork.c -o process_creation
	./process_creation
	@sleep 1
	@echo

# Exercise 2: start a process in the background and list it with jobs
ex2:
	@echo "=== Exercise 2: background process ==="
	bash -c 'sleep 300 & pid=$$!; jobs; kill $$pid'
	@echo

# Exercise 3: find the process with ps, kill it, check it is gone
ex3:
	@echo "=== Exercise 3: find and kill a process ==="
	sleep 300 & \
	pid=$$!; \
	sleep 1; \
	ps aux | grep "sleep 300" | grep -v grep; \
	kill $$pid; \
	wait $$pid 2>/dev/null; \
	ps aux | grep "sleep 300" | grep -v grep || echo "sleep is gone"
	@echo

# Exercise 4: pause a process (STOP) and resume it (CONT)
ex4:
	@echo "=== Exercise 4: pause and resume a process ==="
	sleep 300 & \
	pid=$$!; \
	sleep 1; \
	kill -STOP $$pid; \
	ps -o pid,stat,cmd -p $$pid; \
	kill -CONT $$pid; \
	ps -o pid,stat,cmd -p $$pid; \
	kill $$pid
	@echo

# Exercise 5: linker - compile and link two files together
ex5:
	@echo "=== Exercise 5: linker ==="
	gcc file1.c file2.c -o output_program
	./output_program
	@echo

# Exercise 6: loader - list the shared libraries with ldd
ex6:
	@echo "=== Exercise 6: loader ==="
	gcc simple_program.c -o simple_program
	ldd simple_program
	@echo

clean:
	rm -f process_creation output_program simple_program
