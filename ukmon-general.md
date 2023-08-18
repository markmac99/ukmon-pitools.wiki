# General
## How do i build a Camera?
Follow [**these instructions**](https://globalmeteornetwork.org/wiki/index.php?title=Build_A_Camera) on the GMN wiki. 

## How do i install the UKMON Tools? 
* If you're starting from scratch, you can use [**this**](https://archive.ukmeteornetwork.co.uk/RMS_images/rms_ukmon_202308.img.xz) RMS disk image which has RMS and the UKMON tools preinstalled. Note that you do not need to uncompress the file. If you use this image, follow the GMN instructions above to burn the image to an SD card, boot your Pi and configure RMS, then follow the instructions [**here**](https://github.com/markmac99/ukmon-pitools/blob/main/README.md) from the section entitled Configuration to configure UKMON's tools. 

* If you already have RMS installed you can add the UKMON tools by following the instructions [**here**](https://github.com/markmac99/ukmon-pitools/blob/main/README.md)

## What do The UKMon tools do?

* ''liveMonitor.sh'' uploads potential meteor images in near-realtime to the ukmeteornetwork website.
* ''ukmonPostProc.py'' uploads detailed data to the UKMON servers at the end of the night, once RMS has finished data capture and processing. 
* ''gatherLogs.sh'' allows you to upload logs to the servers so someone can provide help and diagnose problems. 

## How do I upload a Fireball?
You don't need to. The toolset contains code to automatically collect fireball data if identified. 
However, if you spot a fireball you think we've missed, please post details of the time and date in groups.io channel. We'll then 
collect the data using the toolset. 

## How can i enable/disable MP4s?
* open a terminal window and type <blockquote>echo "1" > /home/pi/source/ukmon-pitools/domp4s</blockquote>
* to disable creation, simply remove the file by typing: <blockquote>rm /home/pi/source/ukmon-pitools/domp4s</blockquote>

## How can i enable/disable the all-night timelapse?
This is now a part of RMS and can't be disabled. 
