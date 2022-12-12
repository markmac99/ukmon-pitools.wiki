RMS doesn't store high resolution full frame video, but it does store a region-of-interest around each bright event. This is stored in the FR file corresponding to the FF file.

Its possible to create a video from this using the utility FRbinViewer, as follows:

* copy the FR and FF file to a temporary location
* open a Terminal window and run

<code>
python -m Utils.FRbinViewer -e -x -f mp4 /path/to/FR-and-FF/files -c ~/source/RMS/.config

</code>


eg if you copied the files to /tmp/myfireball, then run this command

<code> 
python -m Utils.FRbinViewer -e -x -f mp4 /tmp/myfireball -c ~/source/RMS/.config
</code>
