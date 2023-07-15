# Problems
## I get an error when i run refreshTools.sh
* First make sure you have sent the ukmon.pub public key to Mark McIntyre. 
* Then check that the ukmon.ini file is in /home/pi/source/ukmon-pitools. 
* If both these have been done and you still have an error, contact Mark McIntyre via the groups.io forum. 

## The livestream isn't working
The livestream works by monitoring the RMS log for events. If RMS is crashes and restarts, it begins a new log so the livestream must also be restarted. It is automatically started when the Pi reboots, but you can also restart it by opening a Terminal window and typing <blockquote>/home/pi/source/ukmon-pitools/restartLiveMon.sh force</blockquote>

## the daily uploads aren't working
Run <blockquote>/home/pi/source/ukmon-pitools/refreshTools.sh</blockquote> and act on errors as in the previous FAQ. 

## Something went wrong, can i re-upload my data?
Yes. Make a note of the archive folder you want to upload eg '''UK0006_20210312_183741_206154'''
Then Open a terminal window and type <blockquote>python ../ukmon-pitools/ukmonPostProc.py archivedirname </blockquote>
For example:
<blockquote>python ../ukmon-pitools/ukmonPostProc.py UK0006_20210312_183741_206154</blockquote>
This will upload the data for the night of 2021-03-12, if its still available on the Pi. 

##  Can I reprocess a folder?
Yes, see this FAQ in the RMS section [[Reprocessing RMS Data]]. You might want to do this if you've created a new platepar. Note that RMS only keeps about ten days of data on the Pi though. 
