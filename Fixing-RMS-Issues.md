## What's The Problem? 
Occasionally, RMS may develop an issue which causes updates to fail. This can happen if there's a network or power glitch just as RMS is running its regular self-update, though it can also happen if the SD card is getting old or if there's a power outage while RMS is writing data to the card.

## How Will I know? 
You might not even realise this has happened: RMS is very fault tolerant and will try to keep working even if the code is corrupt or very out of date. However, it'll be failing to properly analyse meteors and may be missing events. 

## How to Fix It
The safest way to fix this is to just reinstall RMS. Don't worry - it's very simple: just follow the steps below. It should take about 15 minutes or so., but only attempt this during the day when RMS is not capturing or processing data. 

First open a Terminal window on the Pi. The Terminal app can be found on the Pi's menu.   
Now copy the following commands into the terminal window:  

``` bash
cd ..
mv RMS RMS.old
git clone https://github.com/CroatianMeteorNetwork/RMS.git
cp RMS.old/.config RMS.old/platepar_cmn2010.cal RMS.old/mask.bmp ./RMS
cd RMS
./Scripts/RMS_Update.sh
../ukmon-pitools/refreshTools.sh
```
If you get any errors running these commands, check carefully that you've copied them exactly as written and then 
retry the command. Don't worry about compilation *warnings*, these are normal. 


Once you've completed these steps sucessfully you must reboot the Pi so that RMS restarts cleanly using the new code.   

Allow RMS to operate for two or three days then if everything seems ok, you can delete the RMS.old folder.  

## What do these commands do?
* change directory to the "source" folder
* Rename the RMS folder to RMS.old
* Download a new copy of RMS
* Copy your config files to the new RMS folder
* Run RMS's update script to compile and install the code.
* Refresh UKMON's toolset. 

