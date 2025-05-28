# Overview of my containers
## In summary:
##### lkapp = backend logic. I store my web api there. Talks to the database, and handles requests from the frontend.
##### lkdb = PostgreSQL database.
##### lkfrontend = website files. Serves frontend files (HTML, CSS, JavaScript) to users’ browsers so they can see and use website.
##### lk_nginx = traffic manager and HTTPS. Handles incoming internet traffic, manages HTTPS certificates, and directs requests.
##### lkduckdns = Keeps my DuckDNS domain name updated with current IP address, so people can always reach site even if IP changes. 
##### lkcertduck = keeps my site secure. Automatically renews HTTPS certificates, so site stays secure and browsers don’t show security warnings. 
## Structure:
![img.png](img.png)
## How to run my project: 
### Create VM: 
##### You do all the steps as on the slides, but this is what you really need to pay attention to:
![img_2.png](img_2.png)
![img_3.png](img_3.png)
![img_4.png](img_4.png)

# Scripts:
## prepare.sh

## obtain-certificate