Occasionally, RMS may develop an issue. This sometimes occurs if there's a network glitch or power glitch just as RMS is running its regular self-update, though it can also happen if the SD card is getting old or if there's a power outage while RMS is writing data to the card.

It is possible to fix most issues with some experience, but its actually far simpler to just reinstall RMS. Don't worry - it's very simple: just follow the steps below.

**Warning: only attempt this during the day when RMS is not capturing or processing data**

First open a Terminal window on the Pi. The Terminal app can be found on the Pi's menu.   
Now copy the following commands into the terminal window:  

``` bash
cd ..
mv RMS RMS.old
git clone https://github.com/CroatianMeteorNetwork/RMS.git
cp RMS.old/.config RMS.old/platepar_cmn2010.cal RMS.old/mask.bmp ./RMS
cd RMS
./Scripts/RMS_Update.sh
```
Once you've completed these steps sucessfully you should reboot the Pi.   
Allow RMS to operate for two or three days. If everything seems to be working properly you can delete the RMS.old folder.  

What do these commands do?
* change directory to the "source" folder
* Rename the RMS folder to RMS.old
* Download a new copy of RMS
* Copy your config files to the new RMS folder
* Run RMS's update script to compile any code that needs to be compiled.

