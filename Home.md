# easySDI 4.x documentation [[/images/joomla_30.png|joomla_30]]

#### easySDI is a complete web-based platform for deploying any geoportal. It fully integrates services such as discovery, view, download, monitor in a secured environment.



| :warning: WARNING: easySDI has no community support |
| --- |
| To obtain maintenance/support on this product, contact [Depth SA (CH)](http://www.depth.ch/) or [Datakode (FR)](https://www.datakode.fr/)|

## EasySDI architecture

[[/images/easysdi_modules.png|easysdi_modules]]

## Installation and configuration

### EasySDI client [[/images/joomla.png|joomla]]

EasySDI client has a “one click” installation process via a Joomla\!
package installer. You can download it
[here](https://github.com/easySDI/easySDI/releases/latest)

See http://docs.joomla.org/ for Joomla\! common configuration
informations.

***Requirements***  
* Apache 2.x server + php 5.3.10 + (5.4+ recommended)  
* MySQL 5.1+  
* PHP extensions : php-mysql, php-xml, php-mbstring, php-curl  
* Joomla\! 3.3.6 -\> 3.6.5 (see \[\[SQL Server implementation\]\]
specialties)


The EasySDI component is pretty big. Make sure you have configured
your server to allow upload file bigger than 40 Mo.

Once you have installed the easySDI Package, you can ***configure it*** :  
* [[Catalog Configuration]]
* [[Map Configuration]]
* [[Shop Configuration]]
* [[Monitor Configuration]]
* [[Dashboard Configuration]]
* [[Report Engine]]

***Customization***  
* You can customize EasySDI Client with a Joomla\! template, see :
\[\[4\_joomla\_template\_prerequisites|Joomla\! template prerequisites
for EasSDI\]\]  
* You can override any string with yours in back and front-ends, see
: [Official
documentation](https://docs.joomla.org/J3.x:Language_Overrides_in_Joomla)  
* You can add your custom plugins to change the behavior of some
pages : [[Use custom plugins]]

### EasySDI server [[/images/java.jpg|java]]

***Requirements***  
* [Tomcat](http://tomcat.apache.org/) version \>= 6  
* [Geoserver](http://geoserver.org/)
([Mapserver](http://mapserver.org) , [ArcGIS for
Server](http://www.esri.com) ,… )  
* [Geonetwork](http://geonetwork-opensource.org/) version \<= 2.6.3
(Required for Catalog. Geonetwork is used to store metadata)  
* [MapFish Print](https://github.com/mapfish/mapfish-print)
(Optional: java servlet for printing maps in PDF)

***Installation guides***  
- [[Proxy Installation]] 
- [[Geonetwork configuration]]
- [[Monitor Installation]]
- [[Extract Installation]]

## Developer manual

- [[Development environment]]
- [[Restfull Monitor API]]
- [[WPS]] (deprecated)
- [[Shop REST Service 4.3.0]] (easySDI >= 4.3.x, easySDI < 4.4.4)
- [[Shop REST Service]] 4.4.4+ (easySDI >= 4.4.4)
- [[Development best practices]]