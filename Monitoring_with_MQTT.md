# Monitoring with MQTT

If you are running OpenHAB, Home Assistant or a similar home automation software you can monitor the camera with [MQTT](https://mqtt.org/).  MQTT is a lightweight messaging protocol widely used in the IoT (Internet of Things) world to communicate between smart devices. For example using MQTT your home automation software can monitor and control smart plugs, switches, weatherstations, doorbells and so forth.

## Components Required
* MQ Broker. I run this on my OpenHAB machine.
* MQ client on the Pi. 
* A home automation system such as [OpenHAB](https://www.openhab.org/) or [Home Assistant](https://www.home-assistant.io/).
* A tool for monitoring the Broker during testing. On Windows, you can use [MQTT Explorer](http://mqtt-explorer.com/). 

## Setting up an MQ Broker
The broker recieves messages from the Pi and makes them available to your HA software. I run the broker on the HA server but you can use any machine on your home network that both the Pi and HA server can reach. 

I use [Mosquitto](https://mosquitto.org/download/) which is available for most Linux and Windows distributions. If you're running on a Raspberry Pi or Linux, you can install it with 
<code>
sudo apt-get install mosquitto
</code>

The only configuration change you may have to make is to add *allow_anonymous true* in */etc/mosquitto/mosquitto.conf*. I'm not sure this is necessary though, try without first.

Mosquitto installs as a system service and should automatically start. You can check this by typing
<code>sudo systemctl status mosquitto </code>
 This should tell you that it is enabled and started. If not, then enable and start it by typing
<code>
sudo systemctl enable mosquitto && sudo systemctl start mosquitto 
</code>

It should now be running and should automatically start at boot. 

## Setting up the Client on the Pi
The client sends messages to the Broker. To install the client software, login as the "pi" user and run the following:

<pre>
cd ~/source
git clone https://github.com/markmac99/rms_mqtt.git
cd rms_mqtt
pip install -r requirements.txt
</pre>

Edit *config.ini* and set the RMSCFG entry to point to your RMS configuration file, then change the value of BROKER to the name of the machine hosting your MQ broker. 

## Test the Client and Broker
Test the installation by typing <code>python3 sendToMQTT.py test</code> which will send a test message to your broker under a topic *testing*. 

Now test that real data can be sent by running *logPiStats.sh* and *logMeteorStats.sh*. A new topic *meteorcams* should appear with a child entry named after your camera. Expand this child and you should find entries for *cputemp*, *diskspace*, *detectioncount* and *meteorcount*. 

## Set Scheduled jobs
Assuming your Pi is set to reboot daily, add two cronjobs as shown here: 
<pre>
*/5 * * * * /home/pi/source/rms_mqtt/logPiStats.sh > /dev/null 2>&1  
@reboot sleep 300 && /home/pi/source/rms_mqtt/logMeteorStats.sh > /dev/null 2>&1  
</pre>
This will send diskspace and temperature messages every five minutes, and will report a count of meteors and detections five minutes after each reboot.  The five minute delay is necessary to allow RMS to complete any update that it is performing.  
If your Pi is not rebooting daily, you'll need to decide when is best to run the second job - around 10am is probably safe. Or, you could perhaps monitor the RMS log for some keyword though this is [left as an exercise for the Reader](https://en.wikipedia.org/wiki/Proof_by_intimidation). 

## Updating the Client
If refreshing the client from github, do the following: 
<pre>
git stash
git pull
git stash apply
</pre> 
This will preserve your changes to the config file.


## Setting up your Home Automation Software
Installing a Home Automation product is beyond the scope of this wiki but you'll find detailed instructions on the maker's websites. 

I run OpenHAB on a Raspberry Pi. I can therefore explain how to configure this. Hopefully the instructions will be sufficient for users of other tools.

### Configuring OpenHAB 3.x
Login to your OpenHAB GUI as Admin.

#### Add a Thing
* Select Things from the Settings menu.
* Click to create a new Thing. 
* If the MQTT Binding isn't available, add it.
* Select MQTT Binding then MQTT Broker.
* Give it a name (label) and fill in the hostname. 
* Click Create Thing.
* click Back to return to the Things menu. 

#### Add Channels to the Thing
* Click on the MQTT Broker Thing to open it.
* Select the Channels tab.
* Click Add Channel. 
* Enter a value for the identifier and label (eg uk12345_meteors)
* Select Number value, then scroll down to MQTT State Topic. 
* Enter the full topic into this field eg *meteorcams/uk123456/meteorcount*. You can get the correct value from MQTT Explorer. 
* Click Create. 
* Repeat for each of the published topics and for each of your cameras. 

#### Add an Item to the Channel
* Open the MQTT Broker Thing, then select the Channel tab.
* Click to expand a Channel, then select Add Link to Item...
* Select Create a New Item
* Fill in the details. Semantic class should be point, semantic property none.  
* Click Link. 
* Repeat for each channel. 

You can now use this Item in a Widget. For example to display the value you could create a Label Card using this Item. If you set the Action on the card to Analyse, then clicking the card will display a graph of the  data. You can also configure the Card's trend line to display a background mini-graph.  