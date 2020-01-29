# easySDI 4.x documentation [[/images/joomla_30.png|joomla_30]]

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

Once you have installed the easySDI Package, you can configure it :  
* [[4_catalog_configuration|Catalog Configuration]]  
* [[4_map_configuration|Map Configuration]]  
* [[4_shop_configuration|Shop Configuration]]  
* [[4_monitor_configuration|Monitor Configuration]]  
* [[4_dashboard_configuration|Dashboard Configuration]]  
* [[4_report_engine|Report Engine]]  

***Customization***  
* You can customize EasySDI Client with a Joomla\! template, see :
\[\[4\_joomla\_template\_prerequisites|Joomla\! template prerequisites
for EasSDI\]\]  
* You can override any string with yours in back and front-ends, see
: [Official
documentation](https://docs.joomla.org/J3.x:Language_Overrides_in_Joomla)  
* You can add your custom plugins to change the behavior of some
pages : \[\[4\_use\_custom\_plugins|Use custom plugins\]\]

### EasySDI server [[/images/java.jpg|java]]

***Requirements***  
* [Tomcat](http://tomcat.apache.org/) version \>= 6  
* [Geoserver](http://geoserver.org/)
([Mapserver](http://mapserver.org) , [ArcGIS for
Server](http://www.esri.com) ,… could be used as well)  
* [Geonetwork](http://geonetwork-opensource.org/) version \<= 2.6.3
(Required for Catalog. Geonetwork is used to store metadata)  
* [MapFish Print](https://github.com/mapfish/mapfish-print)
(Optional: java servlet for printing maps in PDF)

\>  
\> \[\[Proxy Installation\]\]  
\> \[\[Geonetwork configuration\]\]  
\> \[\[4\_monitor\_installation|Monitor Installation\]\]  
\> \[\[Extract Installation\]\]

## Developer manual

  - \[\[4\_development\_environment|Development environment\]\]
  - \[\[4\_monitor\_api\_description|Restfull Monitor API
    description\]\]
  - \[\[4\_shop\_wps|Documentation of the Shop WPS\]\]
  - \[\[4\_shop\_rest|Shop REST Service Documentation\]\] (easySDI \>=
    4.3.x)
  - \[\[4\_development\_cycle|Development Cycle\]\]
  - \[\[4\_development\_best\_practices|Development best practices\]\]