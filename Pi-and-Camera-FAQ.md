
- [Hardware](#hardware)
  - [What Pi and camera do i need?](#what-pi-and-camera-do-i-need)
  - [How do i build and configure a camera?](#how-do-i-build-and-configure-a-camera)
  - [Can i use the Pi HQ Camera?](#can-i-use-the-pi-hq-camera)
  - [Can i use an astronomical camera?](#can-i-use-an-astronomical-camera)
  - [Can I use a USB version of the IMX291 or IMX307?](#can-i-use-a-usb-version-of-the-imx291-or-imx307)
  - [What about {camera X i found on eBay} ?](#what-about-camera-x-i-found-on-ebay-)
- [Updates](#updates)
  - [Should I update RMS regularly?](#should-i-update-rms-regularly)
  - [Should I update the operating system regularly?](#should-i-update-the-operating-system-regularly)
- [Power and Location](#power-and-location)
  - [Can i put the Pi in the camera housing?](#can-i-put-the-pi-in-the-camera-housing)
  - [Do i need heating in the enclosure?](#do-i-need-heating-in-the-enclosure)
  - [should i power off the Pi during the day?](#should-i-power-off-the-pi-during-the-day)
  - [Should i power off or protect the camera during the day?](#should-i-power-off-or-protect-the-camera-during-the-day)
  - [Do I need a UPS ?](#do-i-need-a-ups-)
  - [Does the Pi really need a fan?](#does-the-pi-really-need-a-fan)
  - [Is it ok to keep the Pi in a loft or shed?](#is-it-ok-to-keep-the-pi-in-a-loft-or-shed)
  - [The Screen is blank / The Pi seems dead](#the-screen-is-blank--the-pi-seems-dead)
- [Remote Access](#remote-access)
  - [Whats the easiest way to connect?](#whats-the-easiest-way-to-connect)
  - [Can i use Microsoft RDC ?](#can-i-use-microsoft-rdc-)
  - [Can i connect with ssh / putty?](#can-i-connect-with-ssh--putty)
  - [Why are there multiple remote access options?](#why-are-there-multiple-remote-access-options)
  - [Can i get rid of unused ones?](#can-i-get-rid-of-unused-ones)
  - [Can I browse files from Windows/MacOS?](#can-i-browse-files-from-windowsmacos)
  - [How can i copy data from the Pi?](#how-can-i-copy-data-from-the-pi)
  - [I still can't see my Pi on my Windows network](#i-still-cant-see-my-pi-on-my-windows-network)
  - [I got a 2nd camera / another Pi, now my PC/Mac is confused](#i-got-a-2nd-camera--another-pi-now-my-pcmac-is-confused)
- [Image Quality and Problems](#image-quality-and-problems)
  - [How can i view the FF files / jpegs ?](#how-can-i-view-the-ff-files--jpegs-)
  - [The videos / jpgs are very grainy. Is that right?](#the-videos--jpgs-are-very-grainy-is-that-right)
  - [My camera seems very dark?](#my-camera-seems-very-dark)
  - [My timelapse skips, stars are doubled, data is corrupted](#my-timelapse-skips-stars-are-doubled-data-is-corrupted)
  - [I have lots of moths/bats/aircraft, can i get rid of them?](#i-have-lots-of-mothsbatsaircraft-can-i-get-rid-of-them)
  - [The image is upside down!](#the-image-is-upside-down)
  - [The pi keeps losing network connection](#the-pi-keeps-losing-network-connection)
  - [The Pi STILL keeps losing network connection](#the-pi-still-keeps-losing-network-connection)
  - [My camera stopped working](#my-camera-stopped-working)
  - [Camera/Pi Comms issues](#camerapi-comms-issues)
- [Monitoring the System](#monitoring-the-system)
  - [is it ok to run RMS\_ShowLivestream.sh at night ?](#is-it-ok-to-run-rms_showlivestreamsh-at-night-)
  - [Is it ok to use CMS or VLC at night](#is-it-ok-to-use-cms-or-vlc-at-night)
  - [The disk is nearly full, do i need to clear it out?](#the-disk-is-nearly-full-do-i-need-to-clear-it-out)
  - [Do i need to update RMS or the UKMon Tools?](#do-i-need-to-update-rms-or-the-ukmon-tools)
  - [Monitoring with MQTT](Monitoring_with_MQTT)
- [Backing up and Restoring Config](#backing-up-and-restoring-config)
  - [Why do i need to back up?](#why-do-i-need-to-back-up)
  - [What files should I back up?](#what-files-should-i-back-up)
  - [Cant i just copy the card?](#Cant-i-just-copy-the-card)
  - [My card died, how do i restore it?](#my-card-died-how-do-i-restore-it)
- [Miscellaneous](#miscellaneous)
  - [whats this system performance tool on the Pi4?](#whats-this-system-performance-tool-on-the-pi4)
  - [whats this xterm error?](xterm_error.md)
  - [How to switch from gstreamer to ffmpeg pipeline](#how-to-switch-from-gstreamer-to-ffmpeg-pipeline)
    - [How to check my pipeline](#how-to-check-my-pipeline)
    - [Steps to Undertake to Upgrade](#steps-to-undertake-to-upgrade)

# Hardware
## What Pi and camera do i need?
Minimum recommended spec is Pi4b with 2GB memory. More memory is better. 
Current camera recommendations are the barebones IMX291 or IMX307 IP cameras, with a 4mm lens. 

## How do i build and configure a camera? 
Follow [these instructions](https://globalmeteornetwork.org/wiki/index.php?title=Build_A_Camera) on the GMN Wiki. 

## Can i use the Pi HQ Camera?
No. Testing has shown that the camera isn't sensitive enough. Meteor detection requires a camera that can be set in a fixed framerate of at least 25fps in extremely low light conditions. The camera must also be capable of being set at a fixed gain and brightness otherwise magnitude calculations won't be possible, with no on-camera noise reduction or stacking which will 'optimise out' meteors. 

## Can i use an astronomical camera?
No. Astronomical  cameras are optimised for long-exposure and generally can't be set to a fixed-frame rate. 

## Can I use a USB version of the IMX291 or IMX307?
Generally no. The USB versions of lack the fine control that the IP versions have.

## What about {camera X i found on eBay} ?
Maybe. Can you set the camera in fixed-frame-rate of at least 25fps, H.264 or H.265 video mode, manual gain, manual brightness, disable noise reduction? Is the camera able to pick up mag 6 stars at 25 fps? 

# Updates
## Should I update RMS regularly?
Normally not needed. Unless you've 'hacked' your installation, RMS automatically updates itself each morning when it starts up. If for some reason you've disabled this, then you will need to manually run the script in a terminal window:<blockquote> Scripts/RMS_Update.sh</blockquote> After running an update you should reboot the Pi. <blockquote> sudo reboot </blockquote>
 
## Should I update the operating system regularly?
Yes. Unlike windows, the Pi does not force patches and updates on you. However you should definitely periodically check and apply any patches. To do this open a terminal window and type: <blockquote>sudo apt-get update && sudo apt-get upgrade</blockquote> You'll get a list of updates, press Y to continue. We recommend doing this monthly, otherwise the list of updates can become huge, and you may experience stability problems. 
After running an update you should reboot the Pi. <blockquote> sudo reboot </blockquote>

# Power and Location
## Can i put the Pi in the camera housing?
No. The Pi creates a LOT of heat when running and will overheat in the small space of an enclosure. it will also create air currents in the camera housing which will cause the image to wobble. The Pi also has several LEDs that will create false detections. Finally, you need to be able to get to the Pi to maintain it without disturbing the camera. You may even need to connect a keyboard and monitor which will be pretty tricky on top of a ladder or hanging off the roof. Even changing SD card will be tricky atop a ladder. 

## Do i need heating in the enclosure?
No. The camera generates enough heat to keep the glass defogged even in Canada and Siberia winters. 

## should i power off the Pi during the day?
Generally no. The pi is most likely to fail during poweron and off, and switching the Pi off without properly shutting down the software can corrupt the SD card. It is possible to put the Pi into low-power mode then resume it via software as explained [here](https://raspberrypi.stackexchange.com/questions/23720/how-can-i-put-raspberrypi-to-shut-down-and-wake-up-later), but its complicated and really not required. 

## Should i power off or protect the camera during the day?
There's no need. The standard lens focal length is so short that the Sun's image is extremely small and the sensors are small enough to dissipate heat quickly. Some camera operators have had their cameras in full sun in desert locations for years without degradation and several UK operators have south-facing cameras. Also, the lenses do not have a power iris and so the sensor will still be exposed even if powered off. 
If you have fitted a 16mm lens you may want to consider about building some sort of shield that dropped down during the day. It would be simpler though just to reorientate the camera! 

## Do I need a UPS ?
In general no its not essential. However its a good idea if you live in an area where you experience power outages or there's a risk of other household members or visitors accidentally turning off the power (our cleaner likes to switch things off!).
## Does the Pi really need a fan?
Definitely. During data capture the pi will get really hot and once CPU temperature exceeds 85C, the pi will slow down to protect itself. Data capture will be damaged leading to lost frames, double-imaging and unusable data. So you should fit a heatsink and fan, and keep the Pi somewhere that the ambient temperature won't get high. 
## Is it ok to keep the Pi in a loft or shed?
As above, no! Lofts are are hot and dusty and the Pi won't like that. If you do need to keep it there you'll need to regularly check it for dust, insects and fan function. A shed should be ok as long as it is dry and animals or insects can't get into the Pi's case. A spider or mouse nest would be bad. A greenhouse would be bad for the same reason as a loft. 

## The Screen is blank / The Pi seems dead
Firstly if you're using a Pi4, make sure you have the HDMI cable plugged into the port nearest to the power port. The other port is not enabled during boot and so the Pi can appear dead!

Secondly when not in use the Pi's screensaver will kick in so you should plug a keyboard and mouse in and strike a few keys/move the mouse (you may need to do both). 

If the Pi still doesn't respond, check that its alive by pinging it from another computer on your network:<blockquote>ping {ip-address-of-pi}</blockquote> Also try unplugging and reattaching the monitor. 

If you can access it with a keyboard and mouse but you can't connect remotely then it is likely that powersaving has disabled the wifi. See [here](https://github.com/markmac99/ukmon-pitools/wiki/Pi-and-Camera-FAQ#the-pi-keeps-losing-network-connection) for more advice on this problem.

If you can't access it with keyboard and mouse then check the power and status LEDs next to the SD card slot. The red LED indicates power is on. The green LED will flash every few seconds if the network is connected, and will flicker when data is being written to the card. 

As long as the green light isn't flickering, you are relatively safe to power off the Pi. Unplug keyboard, monitor and mouse, wait 30 seconds then reconnect everything and power it back on. Hopefully it will now reboot cleanly. 

If the Pi doesn't reboot then I'm afraid the card is likely corrupt and will need to be rebuilt. Give it another go just in case though. 

# Remote Access
## Whats the easiest way to connect?
The pi comes with a free license for VNC so all you need on your PC is a Vnc Viewer, which is also free (from [here](https://www.realvnc.com/en/connect/download/viewer/)). 
You can also use Anydesk or Teamviewer or Nomachine, if you prefer these technologies.  All these solutions connect to the desktop session on the Pi so you can see and interact with the system. 

## Can i use Microsoft RDC ?
NO. When a connection is made with Remote Desktop Connection aka RDC, it creates a duplicate desktop session on the Pi which will start a second copy of RMS and all the supporting tools. This will interfere with proper operation of the system, and will double the amount of processing and data thats captured. The same applies to 3rd party apps that use RDC to connect. 

## Can i connect with ssh / putty?
Absolutely. Just login with the username/password you set up, or if you're familiar with SSH keys, add your public key to the authorized_keys file in the pi user's .ssh folder. 

## Why are there multiple remote access options?
Because RMS is used globally by both amateurs and by teams who run outreach in observatories, we provide multiple options. Observatories may already have say TeamViewer or VNC accounts, or use other solutions for other equipment. 

## Can i get rid of unused ones?
You can remove Teamviewer, NoMachine and AnyDesk using <blockquote>sudo apt-get remove Teamviewer* anydesk* nomachine* </blockquote>
Note the asterisks after each word, these are important! 

You can disable VNC using the raspi-config utility which is on the Pi menu. 

NB: Be careful not to disable ALL remote access ! 

## Can I browse files from Windows/MacOS?
Yes. The Pi has a network share which you can access as \\yourpi\RMS_data from Windows. For example if your Pi is called "raspberrypi" then you can see the share by typing \\rasperrypi\rms_data into the address bar of Windows Explorer. You may be prompted for the username and password for the pi. The username is "pi".
[[/images/pi-on-network.png]]

## How can i copy data from the Pi?
As noted in the previous answer, the Pi has a network share you can access from Windows, Linux or MacOS. On Windows, you can use Robocopy, which comes with the OS, to copy data from the Pi. This command will mirror the ArchivedFiles folder, which is where detections are stored. Replace yourpi with the name of your pi, and UK0006 with your camera ID.
<blockquote>robocopy \\yourpi\RMS_data\ArchivedFiles c:\meteors\UK0006\ArchivedFiles /dcopy:DAT /v /s /r:3 /maxage:10 /xf *.bz2</blockquote>
The last two parameters tell robocopy to ignore the bz2 files, and to ignore files older than ten days. This keeps the process a bit quicker. 

On linux or MacOS you can use rsync in a similar way. 

## I still can't see my Pi on my Windows network
This is a windows problem and not unique to RMS. Windows generally relies on insecure legacy services called NetBIOS or WINS to identify servers on a network. These are unsupported by modern versions of Linux. However, you should still be able to browse the shares on the Pi by typing \\yourpiname\RMS_data into the address bar in Windows Explorer (if that doesn't work, try using the IP address instead of the name). You may even find that after you do this, the machine becomes visible (temporarily) to Windows network. 

## I got a 2nd camera / another Pi, now my PC/Mac is confused 
You must make sure that each Pi has a unique hostname. This is a general networking rule, you can't have two devices with the same name on the same network. 

We recommend naming the Pi after the camera it supports, but with the "uk" in lower case, for example uk1234 if you own camera UK1234. This makes it easy to remember which Pi is which.  

To change the hostname, run the raspi-config utility from the menu. 

# Image Quality and Problems
## How can i view the FF files / jpegs ?
The jpegs can be viewed with any image viewer, though personally i really like FastStone [link](https://www.faststone.org/). The website is klunky but the tool is great.

The FF files are best viewed with a tool that was created specially for them, CMN_BinViewer. Because they're not normal FITS files, tools like FitsLiberator or Pixinsight will misunderstand them. More info on CMN_Binviewer can be found [here](https://github.com/markmac99/ukmon-pitools/wiki/Using-Binviewer). 

## The videos / jpgs are very grainy. Is that right?
Yes. The system is designed for scientific data capture, and so image quality is discarded in favour of data quality. 

## My camera seems very dark?
Some cameras appear darker than others. They also seem to get dimmer with age. As long as RMS can identify 20 stars it should be ok however do check you've run the configuration script <blockquote>Scripts/RMS_SetCameraParams.sh</blockquote>. 

## My timelapse skips, stars are doubled, data is corrupted
There are three possible causes:
* Bad network connection from camera to Pi. Test the cable isn't damaged, loose or wet, and replace if needed. 
* Pi is overheating. Check the fan and check its not dusty or in full sun or in a location with high ambient temperature.
* You have a Pi4 with the old 'gstreamer' data capture routine. See [[Pi-and-Camera-FAQ#Advanced]] for advice.
## I have lots of moths/bats/aircraft, can i get rid of them?
The data analysis we run on the server removes these but if you want to generate cleaner data for outreach or sharing you can use CMN_binViewer to eliminate bad data. See [this](https://github.com/markmac99/ukmon-pitools/wiki/Using-Binviewer) FAQ for more details. 

## The image is upside down!
See [this](https://globalmeteornetwork.org/wiki/index.php?title=Main_Page#Viewing_the_data) section of the GMN wiki for why that might not actually be true. 
TLDR: although the files are FITS images, they're not standard astronomical mono or even RGB images and some astronomical imaging software display them in an unexpected orientation. Remember, there's no up or down in space, so for space images its an arbitrary decision whether (0,0) is at the top left, bottom left or even a different corner. 

## The pi keeps losing network connection
This is most likely a powersaving issue. The Pi can be set to switch off the network if not in active use all the time. This seems a great idea, but actually its a terrible one because it means you can't connect to it! Unfortunately the good folk who manage the operating system keep changing their minds and so periodically, powersaving gets re-enabled by an update. To disable it do the following:  
<pre>
edit /etc/rc.local and add 
  /sbin/iwconfig wlan0 power off
just above the exit 0
</pre>
Note that you will neede to use sudo permissions to edit the file.

## The Pi STILL keeps losing network connection
There are a few things to try. 
* If the Pi is connecting over 5GHz wifi then try the 2.4GHz band.  And vice-versa if its on the 2.4GHz band already. 
* Make sure nothing is plugged into the USB3 ports. There's a [known problem](https://www.reddit.com/r/raspberry_pi/comments/gp3jhm/raspberry_pi_4s_usb_30_ports_are_causing) with USB3 on Pi4s creating wifi interference.
* Its also possible there's a nearby radio-loud source interfering with wifi. Ring doorbells, wireless printers etc are possible culprits. Many of these devices contain a Wifi Access Point which can swamp your router's signal. Try turning them off or disabling their AP if possible. 
* Finally, if signal is weak its possible the pi is simply losing the network connection. The script described [here](https://github.com/markmac99/ukmon-pitools/wiki/Network-Check-Script-installation here) might help. Note that this is quite a techy solution. 

## My camera stopped working
If you tried running ShowLiveStream but got some gobbledygook followed by 
Can't open video stream: rtsp://192.168.42.10:554/user=admin&password=&channel=1&stream=0.sdp
Press any key to continue... 

The error indicates that the camera isn't responding when the software tries to connect to it. Usually, this is a cable or power issue, though it could be that the SD card is corrupt or even that the camera is dead. 

First confirm that the Pi can't talk to the camera: open a terminal window on the Pi and type "ping 192.168.42.10". If this returns no packets, then the Pi is unable to communicate with the camera. If it DOES return packets, then the SD card is corrupt. Backup your config and reflash the card. 

## Camera/Pi Comms issues
The commonest issue is that the PoE converter has failed, either at the Pi end or in the camera cable. Another possibility is that the network cable has failed internally.

First check that the camera has power. The green light in the camera cable should be on. If this light is off then it indicates power problem. If its on, then its most likely a network cable fault.

If the light is on, there could be a problem inside the camera cable. To confirm that the camera is getting power from the cable use a multimeter across the red/black pair. Also test the back of the main chip which should feel warm to the touch.  If you have a portable 12v supply, and your camera cable has a 12v socket, try plugging it into the camera. 

Also try using a different network cable, if possible. Water can get into the cables and cause shorts.

If the camera comes to life when you plug in a 12v supply, then it is most likely the PoE adapters.  if it comes to life when you swap network cables, its a network cable fault. If neither helps, it could be a fault inside the camera cable. 

# Monitoring the System 

## is it ok to run RMS_ShowLivestream.sh at night ?
During data capture the Pi and camera are REALLY busy. Connecting with ShowLiveStream will slow down both Pi and Camera and damage the output. You should really only connect this way during the day. 

## Is it ok to use CMS or VLC at night
If run from elsewhere on your network, CMS and VLC are less disruptive so its ok to use them to check things, but its still not recommended to run them for long periods during data capture as it can use network bandwidth, causing lags in data capture. 

## The disk is nearly full, do i need to clear it out?
No. RMS automatically deletes the oldest data at the beginning of each evening to make sure it has enough space. Because of this, there are usually only a few days of data in the CapturedFiles folder (where the entire night's data is put), though you may have a few months of data in ArchivedFiles. 
If you're finding that RMS isn't clearing enough space, then try increasing the extra_space_gb parameter in the config file. This controls how much overhead RMS adds to the required space. We recommend setting it to at least 6, but on multi-camera systems you will need a larger overhead. 6 means 6GB. 

In technical terms, RMS calculates the size of an FF image from the camera specifications, then works out how many images will be captured from dusk to dawn. It multiplies one by the other, then adds on the value of extra_space_gb. If free space is less than this, it will delete the oldest folder in CapturedFiles. If free space is still insufficient, it will delete the next-oldest. If necessary it will also housekeep ArchivedFiles, though this is rarely needed. 


## Do i need to update RMS or the UKMon Tools?
No. They're self-updating and check for updates every morning. 

# Backing up and Restoring Config
##  Why do i need to back up?
SD cards don't last forever, and if there's a power cut the card can even be corrupted. So its advisable to take a backup of a few key files.

## What files should I back up?
The following files should be backed up: 
* platepar_cmn2010.cal, mask.bmp and the hidden .config file from /home/pi/source/RMS
* the entire contents of the hidden folder /home/pi/.ssh. 
* ukmon.ini from /home/pi/source/ukmon-pitools

## Cant I Just Copy the Card?
Not really, for three reasons:
* Firstly, if the card is misbehaving, then a copy will contain the same damaged files and errors. 
* Secondly, the expanded filesystem is at least 128GB in size. Cloning it will take many hours and require 150-300GB diskspace. 
* Finally, and crucially, unfortunately SD card makers do not all agree what 1GB means. Some manufacturers use decimal megabytes (1GB = 1000 MB), others use binary Megs (1GB = 1024MB), or decimal Kb, or full decimal bytes (sometimes written GiB rather than GB) Weirdly, some cards are even just a few tens of bytes smaller than others, and quality control issues mean that sometimes, the same make of card may be a different size between batches because any bad blocks just get skipped. So its possible to have a 1GB card that is 999,999,999 bytes long. 

## My card died, how do i restore it?
* Download the latest UKMON-RMS image from [here](https://bit.ly/3DaFXqp).
* Install this as normal, and go through the complete installation process for RMS but DO NOT send the key file to Denis Vida. 
* Go through the ukmon-pitools installation procedure but do not send the keyfile to Mark McIntyre.
* Restore the platepar mask and config file from your backup.
* restore the ukmon.ini file from your backup. 
* restore the contents of /home/pi/.ssh. 
* Set permissions on the key files. To do this, open a terminal window and type
<blockquote>chmod 0600 /home/pi/.ssh/id_rsa /home/pi/.ssh/ukmon</blockquote>
<blockquote>chmod 0644 /home/pi/.ssh/id_rsa.pub /home/pi/.ssh/ukmon.pub</blockquote>
This will recover your key files and re-enable connections to GMN and UKMON. 

# Miscellaneous
## whats this system performance tool on the Pi4?
3) This onscreen display is a tool called "conky" which isn't strictly part of RMS, its just a handy tool Denis added to the build. It is configured via a config file ~/.conkyrc, and i believe you can tweak what it displays but its left as an exercise for the user to read the manual.

## How to switch from gstreamer to ffmpeg pipeline
NB: This is only applicable to a Pi4 if you built/bought it before June 2021. The current RMS build for Pi4 uses this pipeline as standard, and ffmpeg cannot be used on a Pi3. 
### How to check my pipeline
Check the device line in the RMS config file. If it looks something like this:
<blockquote>device: rtspsrc location=rtsp://192.168.1.21:554/user=admin&password=&channel=1&stream=0.sdp ! rtpjitterbuffer
 ! rtph264depay ! queue ! h264parse ! omxh264dec ! queue ! videoconvert ! appsink sync=1 ; device id</blockquote>
or
<blockquote>rtspsrc location="rtsp://192.168.42.10:554/user=admin&password=&channel=1&stream
=0.sdp" latency=1000 ! rtpjitterbuffer ! rtph264depay ! h264parse ! v4l2h264dec
! appsink sync=1
</blockquote>
then its the old Gstreamer pipeline. 
To switch to the new one you'll need to recompile some tools, which takes several hours so you should aim to start this in the morning. 

### Steps to Undertake to Upgrade
* Edit the opencv4_install.sh file that's in the ~/source/RMS directory. Change the following line:
<blockquote>-D WITH_FFMPEG=OFF .. </blockquote>
to:
<blockquote>-D WITH_FFMPEG=ON .. </blockquote>
Note the two dots. They're important, don't accidentally remove them !

* Save the file.
*Run the file in the terminal while in the ~/source/RMS directory using the following command:
<blockquote>./opencv4_install.sh ~/vRMS</blockquote>

* Wait until the compile is done, this can take several hours on the Pi.

* Change the device string in the config file to:
<blockquote>device: rtsp://192.168.42.10:554/user=admin&password=&channel=1&stream=0.sdp</blockquote>
(obviously, if your camera is on a different IP address you would use that here)
* Test video stream by running ShowLiveStream.