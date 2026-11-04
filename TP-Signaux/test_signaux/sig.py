import os
import signal as sig
from time import sleep
import sys 
 
def int(s, frame):
    print("réception du signal ", sig.Signals(s).name )
    sys.exit(0)
 
def quit(s, frame):
    print("réception du signal ", sig.Signals(s).name )
 
sig.signal(sig.SIGINT, int)
sig.signal(sig.SIGQUIT, quit)
 
x = 1
while True:
    print("pid=", os.getpid(), x)
    sleep(.5)
    x += 1
 

