'''You will need some familiarity with Linux to use this script. '''

* Download the script from here and save it to /home/pi on your Pi.
* Make sure the file is in unix format. To do this, 
** open the Pi's filemanager and find the file.
** right-click on it and select "Text Editor". The file will open in an editor. 
** make sure that the value of MYROUTER is set to your router's IP address. Mine is 192.168.1.254, yours may be different. 
** If you're using a Pi3, select File/Save-As and make sure the line ending "LF" is selected in the box above the Save button. If it says CR or CR+LF then change it and Save the file with the same name. 
** If you're using a Pi4, select Document/Line Endings and make sure its set to Unix(LF) then save the file with the same name. 
** Exit the Text Editor and right click on the file again. This time select Properties.
** On the Permissions tab, make sure that Execute is set to Only Owner. Click ok and exit the properties box. 

* Now open a Terminal window and type the following:
<blockquote>crontab -e</blockquote>

