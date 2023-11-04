# Connecting via a Proxy or Firewall

## RMS 
There are no inbound connection requirements. All requests originate in the RMS software running on the Pi.

* RMS needs DNS resolution for gmn.uwo.ca and github.com. 
* Outbound SFTP connction every 30 minutes on port 22 to gmn.uwo.ca, a server at the University of Western Ontario, Canada.
* Outbound HTTPS connection to github.com after each reboot. 

### UWO CIDRs
The university owns the 129.100.0.0/16 range.


## UKMON tools
There are no inbound connection requirements. All connections originate from the toolset. 

* The toolset needs to be able to resolve github.com and *.amazonaws.com.
* SFTP connection on port 22 to our server hosted in Amazon Web Services (AWS). The server's address is currently 3.11.55.160. 
* HTTPS connection to github.com to refresh the code. 
* HTTPS connection to AWS S3 storage to upload the data. 

AWS uses a wide range of CIDRs for its S3 storage. The current list is shown below, but i think in practice you will need to whitelist *.s3.eu-west-1.amazonaws.com and *.s3.eu-west-2.amazonaws.com. 

### AWS S3 CIDRs
52.95.150.0/24
16.12.15.0/24
16.12.16.0/23
52.95.148.0/23
52.219.219.0/24
52.95.144.0/24
52.95.142.0/23
52.95.191.0/24
3.5.244.0/22
18.168.37.160/28
18.168.37.176/28
3.5.72.0/23
52.218.0.0/17
3.5.64.0/21
52.92.0.0/17
3.251.110.208/28
3.251.110.224/28
