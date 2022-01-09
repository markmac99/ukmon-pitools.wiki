#### 1) Why did RMS miss a bright meteor?
To check for meteors, RMS looks for objects that move in a straight line through the video at a rate which is realistic for meteors. 

To work out whether the event is moving in a straight line, RMS has to identify the centre of the potential meteor in each frame (known as the centroid). This works fine for most meteors since the track is only a few pixels wide and as this image shows, along each row of pixels the track brightens to a central peak then dims again. The 'light curve' would look like a classic bell curve (see second image), and its fairly simple for RMS to estimate the location of the peak. 
[[/images/smallmeteorzoomed.jpg|smallmeteorzoomed]]

However now consider a bright event. This might saturate the sensor over dozens or even hundreds of pixels to either side of the track. Effectively, the top of the peak gets "chopped off", and its harder to be sure about the location of the centroid. 

It gets even worse if the meteor starts to fragment because as fragments separate from the main body, they create their own light curve which will overlap with the main body's light as shown simplistically here. Now, RMS will miscalculate the location of the centroid. 

A few frames later, the fragment will have moved away (possibly creating its own track) and RMS will correctly calculate the centroid, but the damage has been done. The track is now "kinked" and RMS may reject the event as not "meteoric" enough. 
