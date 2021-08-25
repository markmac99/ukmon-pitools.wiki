
== Before you start ==
Edit your config file and find the star_catalog_file line.
Comment it out with a semicolon and add a new line just below
<code>star_catalog_file: BSC5</code>

This switches from the GAIA catalogue, which doesn't contain the bright constellation stars, to BSC5, which does. 
Its a lot easier to work when you can see the constellations in the map!  

*NB: After you're done, you must switch back to GAIA as its much more accurate and RMS works better with it.*

== Now start skyfit2 ==
* Roughly visually align the starfield using the cursor keys. 
* Once you've visually roughly aligned the starfield, press Control-R to enter star-picking mode, then press Shift-Z to bring up a zoom window.
* Click on a real star, and the software will guess which is the corrsponding star in the red overlay.
** Aim to get the real and linked star in the zoom window with no other stars too close so that Skyfit guesses right. Avoid double stars.
** right click to remove a bad association.
** Press enter to accept the link.
* Add another 9 links then press Control-Z.
*Tab back to the original terminal window to watch the software fitting the plate.
* Note the RMSD then tab back to the skyfit window.
* You will notice there are now lines and numbers next to each star showing the error margin
* Add another 10-15 stars, pressing Ctrl-Z every two or three stars to refit.
* * Aim to add stars all over the screen, edges, middle, top, bottom corners etc

* After you add 20 in total, a new fit model will kick in which takes into account lens distortion and hopefully all the errors will drop to near zero
* Keep checking the fit, removing dodgy stars if necessary.
* Aim for RMSD < 1 pixel and < 10 arcmins. 

* When happy, press Ctrl-S to save the platepar.

== Finally == 
If you've been working on the pi edit your config file to restore the GAIA catalogue.
If you've created the platepar on Windows, copy the new file back to /home/pi/source/RMS on the pi.
