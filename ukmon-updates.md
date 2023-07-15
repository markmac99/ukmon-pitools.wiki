# Updates
## Should I update RMS regularly?
Normally not needed. Unless you've 'hacked' your installation, RMS automatically updates itself each morning when it starts up. If for some reason you've disabled this, then you will need to manually run the script in a terminal window:<blockquote> Scripts/RMS_Update.sh</blockquote> After running an update you should reboot the Pi. <blockquote> sudo reboot </blockquote>
 
## Should I update the operating system regularly?
Yes. Unlike windows, the Pi does not force patches and updates on you. However you should definitely periodically check and apply any patches. To do this open a terminal window and type: <blockquote>sudo apt-get update && sudo apt-get upgrade</blockquote> You'll get a list of updates, press Y to continue. We recommend doing this monthly, otherwise the list of updates can become huge, and you may experience stability problems. 
After running an update you should reboot the Pi. <blockquote> sudo reboot </blockquote>

