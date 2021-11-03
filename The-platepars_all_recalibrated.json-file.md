RMS creates two scientific data files, one being the FTPdetectinfo file, and the other the '''platepars_all_recalibrated.json''' file. What is in the latter?

=== The initial platepar file ===
When you first set up the camera you installed a 'platepar' file. This file is used by RMS to map each frame to the sky (platesolving in astronomical language). 

The initial platepar was manually generated using the SkyFit2 utility as explained [[here|How to create a Platepar File]]. The initial platepar file contains details of the date, time and location that the reference image was taken and the mathematical coefficients of the mathematical model that was used to map the sky onto the image. The model takes into account distortion due to lens effects. 

=== Automated recalibration ===
During image processing, for each individual detection RMS adjusts the model to allow for small movements of the camera during the night. These could be caused by wind, thermal effects, or by vibrations caused by traffic, people or animals. The results of automated recalibration are stored in the platepars_all file. For each FF file containing detections, RMS creates a section in the file indexed by the FF name, and then containing the platepar data for that frame. There should be one section for each frame that could be recalibrated. 

The file is a text file but the data is stored as JSON, a structured language that allows computers to read the information back into a dictionary. This allows RMS to quickly find the platepar for each frame and apply it correctly. It is also used by server-side trajectory and orbit solvers. 

