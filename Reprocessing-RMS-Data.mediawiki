You may sometimes want to reprocess a Captured dataset for example if RMS crashed midway through or you have a new platepar file.

If RMS crashed, then it should ''automatically'' reprocess any missed folders after the next restart. Thus you should first try simply rebooting the Pi from the menu or commandline (never simply switch it off and on again).

However you may have a new platepar, or the above method may not work. You can still reprocess a folder as follows:

Open a terminal window and type
<blockquote>python -m RMS.Reprocess ~/RMS_Data/CapturedFiles/folder-to-process</blockquote>

For example this will reprocess the data for the night of 2021-08-23, provided it still exists on the Pi. 
<blockquote>python -m RMS.Reprocess ~/RMS_Data/CapturedFiles/UK000F_20210823_194715_720619</blockquote>
