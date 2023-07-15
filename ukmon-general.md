# General
## How do i build a Camera?
Follow [these instructions](https://globalmeteornetwork.org/wiki/index.php?title=Build_A_Camera) on the GMN wiki. 

## How do i install the UKMON Tools? 
* If you're starting from scratch, you can use [this](https://archive.ukmeteornetwork.co.uk/RMS_images/RMS_ukmon_latest.zip) RMS disk image which has RMS and the UKMON tools preinstalled. If you use this image, follow [these](https://github.com/markmac99/ukmon-pitools#readme) instructions. 
* If you already have RMS installed you can add the UKMON tools by following the instructions [here](https://github.com/markmac99/ukmon-pitools/blob/main/README.md)

## What do The UKMon tools do?

* ''liveMonitor.sh'' uploads potential meteor images in near-realtime to the ukmeteornetwork website.
* ''ukmonPostProc.py'' uploads detailed data to the UKMON servers at the end of the night, once RMS has finished data capture and processing. 
* ''uploadFireball.sh'' allows you to upload extra data about a potential fireball, even one that RMS may have missed. 
* ''gatherLogs.sh'' allows you to upload logs to the servers so someone can provide help and diagnose problems. 

## How do I upload a Fireball?
* First identify the FITs file that contains the fireball. 
** If others have reported the fireball, check if you have FF*.FITS files whose timestamps contain the reported time of the event. The timestamp is in the name of the file and each file is 10s worth of data so in the example below, the FITS file covers the period from 23:51:31 to 23:51:41. 
** You can also watch the timelapse, if created, to narrow down the time interval, then use BinViewer to examine each relevant FF file in the CapturedFiles folder.
* Once you've identfied the right file, open a terminal window and run the following command:
<blockquote>/home/pi/source/ukmon-pitools/uploadFireball.sh name-of-fitsfile</blockquote>
for example:
<blockquote>/home/pi/source/ukmon-pitools/uploadFireball.sh FF_UK000F_20210823_235131_453_0365568.fits</blockquote>
Note that you don't need to include the foldername. 


## How can i enable/disable MP4s?
* open a terminal window and type <blockquote>echo "1" > /home/pi/source/ukmon-pitools/domp4s</blockquote>
* to disable creation, simply remove the file by typing: <blockquote>rm /home/pi/source/ukmon-pitools/domp4s</blockquote>

## How can i enable/disable the all-night timelapse?
* open a terminal window and type <blockquote>echo "1" > /home/pi/source/ukmon-pitools/dotimelapse</blockquote>
* to disable creation, simply remove the file by typing: <blockquote>rm /home/pi/source/ukmon-pitools/dotimelapse</blockquote>

