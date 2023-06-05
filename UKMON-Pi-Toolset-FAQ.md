
- [General](#general)
  - [How do i build a Camera?](#how-do-i-build-a-camera)
  - [How do i install the UKMON Tools?](#how-do-i-install-the-ukmon-tools)
  - [What do The UKMon tools do?](#what-do-the-ukmon-tools-do)
  - [How do I upload a Fireball?](#how-do-i-upload-a-fireball)
  - [How can i enable/disable MP4s?](#how-can-i-enabledisable-mp4s)
  - [How can i enable/disable the all-night timelapse?](#how-can-i-enabledisable-the-all-night-timelapse)
- [Problems](#problems)
  - [I get an error when i run refreshTools.sh](#i-get-an-error-when-i-run-refreshtoolssh)
  - [The livestream isn't working](#the-livestream-isnt-working)
  - [the daily uploads aren't working](#the-daily-uploads-arent-working)
  - [Something went wrong, can i re-upload my data?](#something-went-wrong-can-i-re-upload-my-data)
  - [Can I reprocess a folder?](#can-i-reprocess-a-folder)
- [Other Questions](#other-questions)
  - [My camera caught a meteor but it isn't in the Matches](#my-camera-caught-a-meteor-but-it-isnt-in-the-matches)
    - [Genuine single-station detection](#genuine-single-station-detection)
    - [Different meteors](#different-meteors)
    - [Calibration Problems](#calibration-problems)
    - [Unsolvable](#unsolvable)
  - [Interpreting the Uncalibrated Report](#interpreting-the-uncalibrated-report)
    - [Skipping, not recalibrated](#skipping-not-recalibrated)
    - [Skipping due to missing data files](#skipping-due-to-missing-data-files)
    - [What to Check](#what-to-check)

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

# Other Questions 
## My camera caught a meteor but it isn't in the Matches
Only about 20% of detections match with another station, so don't be too surprised if you find an event that isn't in the matches report. There are lots of reasons for this.
### Genuine single-station detection
The commonest by far is that the event really was seen by only one camera. Variations in local weather, cloud and sky conditions are the commonet reason but local obstructions to the field of view or temporary glitches such as car headlights shining into a camera, or a bird perching on it (seriously!) can also mean that what one camera sees, another misses.  
### Different meteors
Another reason why events might not match is that they might be different meteors at the same time. This is more common than you might think and we often see a single 10s clip containing two or even three meteors, especially during showers. Plus of course with 100+ cameras in the UK, its inevitable that we will have two unrelated meteors seen from say Cornwall and Glasgow at the same time. 
### Calibration Problems
Another possibility is that RMS wasn't able to recalibrate the detection. Every morning, RMS reviews and recalibrates the astrometry and photometry of each individual detection from the previous night. If the recalibration fails - normally because not enough stars were visible - then that detection will be marked uncalibrated and excluded from the solver.  
There's more information about calibration and what to look for [here](https://github.com/markmac99/ukmon-pitools/wiki/Why-are-meteors-sometimes-missed#Bad_Platepar)

### Unsolvable
Finally, the data might not be solvable as some data issue excludes one or more cameras. For more information on this see [here](https://github.com/markmac99/ukmon-pitools/wiki/Trajectory-Solver-Failures)

After grouping detections with similar timestamps. the solver reviews all possible combinations to find the best solution that matches all the cameras, within a decent margin of error. Sometimes, due to the viewing angle, local obstructions, cloud passing through the image, distance, elevation etc, the data from a camera can't be made to fit with the others without creating too large an uncertainty in the result. 

In such a case, the troublesome camera is excluded from the solution. This typically happens with distant detections which tend to be picked up close to the horizon where there is more distortion due to the atmosphere, but it can also happen with nearby events because they're brighter and often saturate the sensor so that the estimation of trajectory has larger error bars, or because the detection was right on the edge of the field of view, and either distorted or partly lost offscreen. 

And bear in mind when considering these possibilities, that it need not be *your* detection that was the problem. You might have had a great view, but if the other cameras only caught a glimpse, or were under cloudy skies, then no match will be made. 

Nothing has gone wrong here, its working as it should. The system is designed to capture as much data as possible, then exclude the data that generates low quality, high uncertainty results. But we have kept ALL the data - and so if later on we recieve a new dataset, or a better way of matching, we can rerun the whole thing. 

## Interpreting the Uncalibrated Report
The [uncalibrated report](https://archive.ukmeteornetwork.co.uk/reports/lastlog.html#uncal) on the Archive website helps camera operators identify and fix issues with their camera. 

Each morning, RMS reviews every potential detection to calculate its brightness and location. To do this, it must calibrate the visible stars against the theoretical star map. If this process fails, then RMS can't calculate the meteor's apparent trajectory or brightness, and its marked "not recalibrated". The calibration status is included in the data uploaded to our website. 

Two sorts of issue are shown in the report, lets take them in turn:
### Skipping, not recalibrated
This message tells you that an individual detection could not be recalibrated by RMS. 

Its completely normal to see this message for some detections each night - possibly even most detections. RMS requires at least 20 stars for this process, and so if the sky was part cloudy, or moonlit, or it was near dawn or dusk, there might not be enough stars.  However, if you know the sky was clear, you should do a few checks as noted below. 

### Skipping due to missing data files
This message tells you that RMS didn't calibrate any data at all. 

Again, this is absolutely normal if it was a cloudy night so its not a 'hard fail'. However, again if you know the sky was clear, you should do a few checks. 

### What to Check
The all-night timelapse is really useful here. Firstly you can see if there were any clear patches or meteors that should have been detected but were missed. Secondly, focus issues should be apparent. Focus does not need to be perfect but if its too far off the faint stars will be invisible. 

If there were clear patches and meteors, and focus looks good, then you need to check the platepar. 
Start by looking at the jpg that ends in calib_report_astrometry.jpg. 

Normally, on a clear night this will show red stars with yellow circles over them indicating the fitted stars. Each yellow circle will have a short stick on it, indicating the size and direction of any error in the fit. Some sticks may be too short to see, indicating a really good fit.  An example of this report is shown below. 

If its a clear night, and this report says "NO MATCHED STARS" in big letters, the platepar must be refitted. Probably the camera has been knocked and has moved too far for RMS to automatically correct. A common cause is birds sitting on the camera....

If the sticks show a distinct pattern - all pointing in one direction or forming a 'swirl' or anything like that, then the camera is moving on its mount and must be secured. The platepar may then also need to be refitted, but usually RMS will automatically recover.

If you need to redo the platepar, there's a [separate wiki entry](https://github.com/markmac99/ukmon-pitools/wiki/How-to-create-a-Platepar-File) on that. 

[[/images/calib_report.jpg]]