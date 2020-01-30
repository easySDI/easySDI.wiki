# Shop REST Service Documentation - version 4.3.0-4.4.3

[[Access current version of this documentation|Shop REST Service]]

## Preamble

The Shop REST Service is available since easySDI v4.3.0 ; it integrates pricing data (since the pricing is on).
The service exposes two methods:
* getOrders
* setProduct

This methods are only availlable thru POST method in "multipart/form-data" when inputs are given.
The getOrders, if called without any parameter, can be accessed thru GET method.

## Authentication

The authentication is done via the HTTP Basic Authentication header.

## HTTP methods

`getOrders` without restrictions (all new products/diffusions) can be called by GET or POST method.

`getOrders` with parameters and @setProduct@ have to use POST method.

When using POST, the data has to be sent using @Content-Type: application/x-www-form-urlencoded@

Fields are:
* "xml" for all XML inputs (optionnal for getOrders, mandatory for setProduct)
* "file" for binary data file (not used for getOrders, mandatory for setProduct using local storage)

## Method getOrders

URL: /index.php?option=com_easysdi_shop&task=extract.getOrders

The getOrders method is designed to perform three kind of search:
* unrestricted search (default)
* search restricted by product's guids
* search restricted by product's ids

For each kind of search, a restriction by product's state can be added (default to state 'SENT').

### Inputs

*XSD*
The 'xml' input is *optional* ; then, search is unrestricted.
If present, it must validate the xsd : http://www.easysdi.org/2011/sdi/getordersparameters.xsd
Thus, parameters are:
  * unrestricted search:
    * *states*: an array of states ids - optionnal

  * search restricted by guids:
    * *states*: an array of states ids - optionnal
    * *guids*: an array of product's guids - mandatory

  * search restricted by ids:
    * *states*: an array of states ids - optionnal
    * *ids*: an array of product's ids - mandatory

*Sample*

```xml
<!-- getOrders without parameters : the 'xml' input is optionnal -->
<?xml version="1.0"?>
<sdi:parameters xmlns:sdi="http://www.easysdi.org/2011/sdi"
            xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
            xsi:schemaLocation="http://www.easysdi.org/2011/sdi/getordersparameters.xsd"
			xsi:type="sdi:getOrders">
</sdi:parameters>

<!-- getOrders with parameter states -->
<?xml version="1.0"?>
<sdi:parameters xmlns:sdi="http://www.easysdi.org/2011/sdi"
            xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
            xsi:schemaLocation="http://www.easysdi.org/2011/sdi/getordersparameters.xsd"
			xsi:type="sdi:getOrders">

	<sdi:states>
		<sdi:state>2</sdi:state>
		<sdi:state>3</sdi:state>
	</sdi:states>

</sdi:parameters>

<!-- getOrdersByGuids without parameters : should result in exception -->
<?xml version="1.0"?>
<sdi:parameters xmlns:sdi="http://www.easysdi.org/2011/sdi"
            xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
            xsi:schemaLocation="http://www.easysdi.org/2011/sdi/getordersparameters.xsd"
			xsi:type="sdi:getOrdersByGuids">
</sdi:parameters>

<!-- getOrdersByGuids with parameter states : should result in exception -->
<?xml version="1.0"?>
<sdi:parameters xmlns:sdi="http://www.easysdi.org/2011/sdi"
            xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
            xsi:schemaLocation="http://www.easysdi.org/2011/sdi/getordersparameters.xsd"
			xsi:type="sdi:getOrdersByGuids">

	<sdi:states>
		<sdi:state>2</sdi:state>
		<sdi:state>3</sdi:state>
	</sdi:states>

</sdi:parameters>

<!-- getOrdersByGuids with parameter guids -->
<?xml version="1.0"?>
<sdi:parameters xmlns:sdi="http://www.easysdi.org/2011/sdi"
            xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
            xsi:schemaLocation="http://www.easysdi.org/2011/sdi/getordersparameters.xsd"
			xsi:type="sdi:getOrdersByGuids">

	<sdi:guids>
		<sdi:guid>f655e481-39d1-3224-1db5-665c402b2869</sdi:guid>
		<sdi:guid>d8d903d2-8117-89c4-bd9d-6c00e137ba44</sdi:guid>
	</sdi:guids>

</sdi:parameters>

<!-- getOrdersByGuids with parameters guids and states -->
<?xml version="1.0"?>
<sdi:parameters xmlns:sdi="http://www.easysdi.org/2011/sdi"
            xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
            xsi:schemaLocation="http://www.easysdi.org/2011/sdi/getordersparameters.xsd"
			xsi:type="sdi:getOrdersByGuids">
	
	
	<sdi:states>
		<sdi:state>2</sdi:state>
		<sdi:state>3</sdi:state>
	</sdi:states>
	<sdi:guids>
		<sdi:guid>f655e481-39d1-3224-1db5-665c402b2869</sdi:guid>
		<sdi:guid>d8d903d2-8117-89c4-bd9d-6c00e137ba44</sdi:guid>
	</sdi:guids>

</sdi:parameters>


<!-- getOrdersByIds without parameters : should result in exception -->
<?xml version="1.0"?>
<sdi:parameters xmlns:sdi="http://www.easysdi.org/2011/sdi"
            xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
            xsi:schemaLocation="http://www.easysdi.org/2011/sdi/getordersparameters.xsd"
			xsi:type="sdi:getOrdersByIds">
</sdi:parameters>

<!-- getOrdersByIds with parameter states : should result in exception -->
<?xml version="1.0"?>
<sdi:parameters xmlns:sdi="http://www.easysdi.org/2011/sdi"
            xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
            xsi:schemaLocation="http://www.easysdi.org/2011/sdi/getordersparameters.xsd"
			xsi:type="sdi:getOrdersByIds">

	<sdi:states>
		<sdi:state>2</sdi:state>
		<sdi:state>3</sdi:state>
	</sdi:states>

</sdi:parameters>

<!-- getOrdersByIds with parameter ids -->
<?xml version="1.0"?>
<sdi:parameters xmlns:sdi="http://www.easysdi.org/2011/sdi"
            xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
            xsi:schemaLocation="http://www.easysdi.org/2011/sdi/getordersparameters.xsd"
			xsi:type="sdi:getOrdersByIds">

	<sdi:ids>
		<sdi:id>73</sdi:id>
		<sdi:id>74</sdi:id>
	</sdi:ids>

</sdi:parameters>

<!-- getOrdersByIds with parameters ids and states -->
<?xml version="1.0"?>
<sdi:parameters xmlns:sdi="http://www.easysdi.org/2011/sdi"
            xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
            xsi:schemaLocation="http://www.easysdi.org/2011/sdi/getordersparameters.xsd"
			xsi:type="sdi:getOrdersByIds">
	
	
	<sdi:states>
		<sdi:state>2</sdi:state>
		<sdi:state>3</sdi:state>
	</sdi:states>
	<sdi:ids>
		<sdi:id>73</sdi:id>
		<sdi:id>74</sdi:id>
	</sdi:ids>

</sdi:parameters>
```


### Outputs

*XSD*
The getOrders output validate the xsd: http://www.easysdi.org/2011/sdi/getorders.xsd

*Sample*
The following sample is a resultset of two orders : the first one without pricing data, the second with.

```xml
<?xml version="1.0" encoding="utf-8"?>
<sdi:orders 
    xmlns:sdi="http://www.easysdi.org/2011/sdi" 
    xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://www.easysdi.org/2011/sdi/getorders.xsd">
    <sdi:platform name="easySDI" version="4.3.0" serviceversion="4.0"/>
    <sdi:order id="72" type="order" guid="e228fcc0-ff76-8a14-f5f5-bfc2a231c3b4" datetimesent="2015-02-23T16:50:38">
        <sdi:name>order name</sdi:name>
        <sdi:client id="1" guid="069bbff8-00fb-51b4-6104-d8c375d3201c">
            <sdi:name></sdi:name>
            <sdi:contact>
                <sdi:address>
                    <sdi:organismacronym></sdi:organismacronym>
                    <sdi:organismname></sdi:organismname>
                    <sdi:agentfirstname></sdi:agentfirstname>
                    <sdi:agentlastname></sdi:agentlastname>
                    <sdi:addressstreet1></sdi:addressstreet1>
                    <sdi:addressstreet2></sdi:addressstreet2>
                    <sdi:zip></sdi:zip>
                    <sdi:pobox></sdi:pobox>
                    <sdi:locality></sdi:locality>
                    <sdi:country></sdi:country>
                    <sdi:email></sdi:email>
                    <sdi:mobile></sdi:mobile>
                    <sdi:phone></sdi:phone>
                    <sdi:fax></sdi:fax>
                </sdi:address>
            </sdi:contact>
            <sdi:invoice>
                <sdi:address>
                    <sdi:organismacronym></sdi:organismacronym>
                    <sdi:organismname></sdi:organismname>
                    <sdi:agentfirstname></sdi:agentfirstname>
                    <sdi:agentlastname></sdi:agentlastname>
                    <sdi:addressstreet1></sdi:addressstreet1>
                    <sdi:addressstreet2></sdi:addressstreet2>
                    <sdi:zip></sdi:zip>
                    <sdi:pobox></sdi:pobox>
                    <sdi:locality></sdi:locality>
                    <sdi:country></sdi:country>
                    <sdi:email></sdi:email>
                    <sdi:mobile></sdi:mobile>
                    <sdi:phone></sdi:phone>
                    <sdi:fax></sdi:fax>
                </sdi:address>
            </sdi:invoice>
            <sdi:delivery>
                <sdi:address>
                    <sdi:organismacronym></sdi:organismacronym>
                    <sdi:organismname></sdi:organismname>
                    <sdi:agentfirstname></sdi:agentfirstname>
                    <sdi:agentlastname></sdi:agentlastname>
                    <sdi:addressstreet1></sdi:addressstreet1>
                    <sdi:addressstreet2></sdi:addressstreet2>
                    <sdi:zip></sdi:zip>
                    <sdi:pobox></sdi:pobox>
                    <sdi:locality></sdi:locality>
                    <sdi:country></sdi:country>
                    <sdi:email></sdi:email>
                    <sdi:mobile></sdi:mobile>
                    <sdi:phone></sdi:phone>
                    <sdi:fax></sdi:fax>
                </sdi:address>
            </sdi:delivery>
            <sdi:organism id="1" guid="36293445-4bd3-02d4-cd67-ff3d2052ac17">
                <sdi:name></sdi:name>
                <sdi:acronym></sdi:acronym>
                <sdi:website></sdi:website>
                <sdi:categories/>
                <sdi:contact>
                    <sdi:address>
                        <sdi:organismacronym></sdi:organismacronym>
                        <sdi:organismname></sdi:organismname>
                        <sdi:agentfirstname></sdi:agentfirstname>
                        <sdi:agentlastname></sdi:agentlastname>
                        <sdi:addressstreet1></sdi:addressstreet1>
                        <sdi:addressstreet2></sdi:addressstreet2>
                        <sdi:zip></sdi:zip>
                        <sdi:pobox></sdi:pobox>
                        <sdi:locality></sdi:locality>
                        <sdi:country></sdi:country>
                        <sdi:email></sdi:email>
                        <sdi:mobile></sdi:mobile>
                        <sdi:phone></sdi:phone>
                        <sdi:fax></sdi:fax>
                    </sdi:address>
                </sdi:contact>
                <sdi:invoice>
                    <sdi:address>
                        <sdi:organismacronym></sdi:organismacronym>
                        <sdi:organismname></sdi:organismname>
                        <sdi:agentfirstname></sdi:agentfirstname>
                        <sdi:agentlastname></sdi:agentlastname>
                        <sdi:addressstreet1></sdi:addressstreet1>
                        <sdi:addressstreet2></sdi:addressstreet2>
                        <sdi:zip></sdi:zip>
                        <sdi:pobox></sdi:pobox>
                        <sdi:locality></sdi:locality>
                        <sdi:country></sdi:country>
                        <sdi:email></sdi:email>
                        <sdi:mobile></sdi:mobile>
                        <sdi:phone></sdi:phone>
                        <sdi:fax></sdi:fax>
                    </sdi:address>
                </sdi:invoice>
                <sdi:delivery>
                    <sdi:address>
                        <sdi:organismacronym></sdi:organismacronym>
                        <sdi:organismname></sdi:organismname>
                        <sdi:agentfirstname></sdi:agentfirstname>
                        <sdi:agentlastname></sdi:agentlastname>
                        <sdi:addressstreet1></sdi:addressstreet1>
                        <sdi:addressstreet2></sdi:addressstreet2>
                        <sdi:zip></sdi:zip>
                        <sdi:pobox></sdi:pobox>
                        <sdi:locality></sdi:locality>
                        <sdi:country></sdi:country>
                        <sdi:email></sdi:email>
                        <sdi:mobile></sdi:mobile>
                        <sdi:phone></sdi:phone>
                        <sdi:fax></sdi:fax>
                    </sdi:address>
                </sdi:delivery>
            </sdi:organism>
        </sdi:client>
        <sdi:tierce/>
        <sdi:perimeter type="coordinates" id="1" alias="freeperimeter" guid="f9305ed9-0d24-b5f4-c537-fbc3895a50de">
            <sdi:surface unit="m2">60679380.00000000000000000000</sdi:surface>
            <sdi:content>POLYGON((7.020950316405379 46.11584768943855,7.020950316405379 46.16128545024617,7.176475523903331 46.16128545024617,7.176475523903331 46.11584768943855,7.020950316405379 46.11584768943855))</sdi:content>
        </sdi:perimeter>
        <sdi:suppliers>
            <sdi:supplier>
                <sdi:organism id="2" guid="16498811-2ecf-7454-d1b0-69074ef9486c">
                    <sdi:name></sdi:name>
                    <sdi:acronym></sdi:acronym>
                    <sdi:website></sdi:website>
                    <sdi:categories/>
                    <sdi:contact>
                        <sdi:address>
                            <sdi:organismacronym></sdi:organismacronym>
                            <sdi:organismname></sdi:organismname>
                            <sdi:agentfirstname></sdi:agentfirstname>
                            <sdi:agentlastname></sdi:agentlastname>
                            <sdi:addressstreet1></sdi:addressstreet1>
                            <sdi:addressstreet2></sdi:addressstreet2>
                            <sdi:zip></sdi:zip>
                            <sdi:pobox></sdi:pobox>
                            <sdi:locality></sdi:locality>
                            <sdi:country></sdi:country>
                            <sdi:email></sdi:email>
                            <sdi:mobile></sdi:mobile>
                            <sdi:phone></sdi:phone>
                            <sdi:fax></sdi:fax>
                        </sdi:address>
                    </sdi:contact>
                    <sdi:invoice>
                        <sdi:address>
                            <sdi:organismacronym></sdi:organismacronym>
                            <sdi:organismname></sdi:organismname>
                            <sdi:agentfirstname></sdi:agentfirstname>
                            <sdi:agentlastname></sdi:agentlastname>
                            <sdi:addressstreet1></sdi:addressstreet1>
                            <sdi:addressstreet2></sdi:addressstreet2>
                            <sdi:zip></sdi:zip>
                            <sdi:pobox></sdi:pobox>
                            <sdi:locality></sdi:locality>
                            <sdi:country></sdi:country>
                            <sdi:email></sdi:email>
                            <sdi:mobile></sdi:mobile>
                            <sdi:phone></sdi:phone>
                            <sdi:fax></sdi:fax>
                        </sdi:address>
                    </sdi:invoice>
                    <sdi:delivery>
                        <sdi:address>
                            <sdi:organismacronym></sdi:organismacronym>
                            <sdi:organismname></sdi:organismname>
                            <sdi:agentfirstname></sdi:agentfirstname>
                            <sdi:agentlastname></sdi:agentlastname>
                            <sdi:addressstreet1></sdi:addressstreet1>
                            <sdi:addressstreet2></sdi:addressstreet2>
                            <sdi:zip></sdi:zip>
                            <sdi:pobox></sdi:pobox>
                            <sdi:locality></sdi:locality>
                            <sdi:country></sdi:country>
                            <sdi:email></sdi:email>
                            <sdi:mobile></sdi:mobile>
                            <sdi:phone></sdi:phone>
                            <sdi:fax></sdi:fax>
                        </sdi:address>
                    </sdi:delivery>
                </sdi:organism>
                <sdi:products>
                    <sdi:product id="1" guid="708e932b-81c3-2ce4-b907-ed07e61ac5f9">
                        <sdi:name>product name</sdi:name>
                        <sdi:properties/>
                        <sdi:metadata id="3" guid="aac65c9f-1895-ab24-053a-d91908aa9886">
                            <sdi:xml></sdi:xml>
                            <sdi:pdf></sdi:pdf>
                        </sdi:metadata>
                    </sdi:product>
                </sdi:products>
            </sdi:supplier>
        </sdi:suppliers>
    </sdi:order>
    <sdi:order id="75" type="order" guid="677587e2-057f-0144-ddc1-9feca766448f" datetimesent="2015-02-24T17:13:44">
        <sdi:name>order Name</sdi:name>
        <sdi:client id="4" guid="5818c1ca-f03e-eb34-55b5-2ea28ccd65a2">
            <sdi:name></sdi:name>
            <sdi:contact>
                <sdi:address>
                    <sdi:organismacronym></sdi:organismacronym>
                    <sdi:organismname></sdi:organismname>
                    <sdi:agentfirstname></sdi:agentfirstname>
                    <sdi:agentlastname></sdi:agentlastname>
                    <sdi:addressstreet1></sdi:addressstreet1>
                    <sdi:addressstreet2></sdi:addressstreet2>
                    <sdi:zip></sdi:zip>
                    <sdi:pobox></sdi:pobox>
                    <sdi:locality></sdi:locality>
                    <sdi:country></sdi:country>
                    <sdi:email></sdi:email>
                    <sdi:mobile></sdi:mobile>
                    <sdi:phone></sdi:phone>
                    <sdi:fax></sdi:fax>
                </sdi:address>
            </sdi:contact>
            <sdi:invoice>
                <sdi:address>
                    <sdi:organismacronym></sdi:organismacronym>
                    <sdi:organismname></sdi:organismname>
                    <sdi:agentfirstname></sdi:agentfirstname>
                    <sdi:agentlastname></sdi:agentlastname>
                    <sdi:addressstreet1></sdi:addressstreet1>
                    <sdi:addressstreet2></sdi:addressstreet2>
                    <sdi:zip></sdi:zip>
                    <sdi:pobox></sdi:pobox>
                    <sdi:locality></sdi:locality>
                    <sdi:country></sdi:country>
                    <sdi:email></sdi:email>
                    <sdi:mobile></sdi:mobile>
                    <sdi:phone></sdi:phone>
                    <sdi:fax></sdi:fax>
                </sdi:address>
            </sdi:invoice>
            <sdi:delivery>
                <sdi:address>
                    <sdi:organismacronym></sdi:organismacronym>
                    <sdi:organismname></sdi:organismname>
                    <sdi:agentfirstname></sdi:agentfirstname>
                    <sdi:agentlastname></sdi:agentlastname>
                    <sdi:addressstreet1></sdi:addressstreet1>
                    <sdi:addressstreet2></sdi:addressstreet2>
                    <sdi:zip></sdi:zip>
                    <sdi:pobox></sdi:pobox>
                    <sdi:locality></sdi:locality>
                    <sdi:country></sdi:country>
                    <sdi:email></sdi:email>
                    <sdi:mobile></sdi:mobile>
                    <sdi:phone></sdi:phone>
                    <sdi:fax></sdi:fax>
                </sdi:address>
            </sdi:delivery>
            <sdi:organism id="4" guid="ec7a9b32-a98a-8494-65a6-90c98c68ce96">
                <sdi:name></sdi:name>
                <sdi:acronym></sdi:acronym>
                <sdi:website></sdi:website>
                <sdi:categories>
                    <sdi:category id="2" guid="960defb9-338a-c5f4-0def-399e3a13b2d2" alias="cat-alias">
                        <sdi:name>Category Name</sdi:name>
                    </sdi:category>
                </sdi:categories>
                <sdi:contact>
                    <sdi:address>
                        <sdi:organismacronym></sdi:organismacronym>
                        <sdi:organismname></sdi:organismname>
                        <sdi:agentfirstname></sdi:agentfirstname>
                        <sdi:agentlastname></sdi:agentlastname>
                        <sdi:addressstreet1></sdi:addressstreet1>
                        <sdi:addressstreet2></sdi:addressstreet2>
                        <sdi:zip></sdi:zip>
                        <sdi:pobox></sdi:pobox>
                        <sdi:locality></sdi:locality>
                        <sdi:country></sdi:country>
                        <sdi:email></sdi:email>
                        <sdi:mobile></sdi:mobile>
                        <sdi:phone></sdi:phone>
                        <sdi:fax></sdi:fax>
                    </sdi:address>
                </sdi:contact>
                <sdi:invoice>
                    <sdi:address>
                        <sdi:organismacronym></sdi:organismacronym>
                        <sdi:organismname></sdi:organismname>
                        <sdi:agentfirstname></sdi:agentfirstname>
                        <sdi:agentlastname></sdi:agentlastname>
                        <sdi:addressstreet1></sdi:addressstreet1>
                        <sdi:addressstreet2></sdi:addressstreet2>
                        <sdi:zip></sdi:zip>
                        <sdi:pobox></sdi:pobox>
                        <sdi:locality></sdi:locality>
                        <sdi:country></sdi:country>
                        <sdi:email></sdi:email>
                        <sdi:mobile></sdi:mobile>
                        <sdi:phone></sdi:phone>
                        <sdi:fax></sdi:fax>
                    </sdi:address>
                </sdi:invoice>
                <sdi:delivery>
                    <sdi:address>
                        <sdi:organismacronym></sdi:organismacronym>
                        <sdi:organismname></sdi:organismname>
                        <sdi:agentfirstname></sdi:agentfirstname>
                        <sdi:agentlastname></sdi:agentlastname>
                        <sdi:addressstreet1></sdi:addressstreet1>
                        <sdi:addressstreet2></sdi:addressstreet2>
                        <sdi:zip></sdi:zip>
                        <sdi:pobox></sdi:pobox>
                        <sdi:locality></sdi:locality>
                        <sdi:country></sdi:country>
                        <sdi:email></sdi:email>
                        <sdi:mobile></sdi:mobile>
                        <sdi:phone></sdi:phone>
                        <sdi:fax></sdi:fax>
                    </sdi:address>
                </sdi:delivery>
            </sdi:organism>
        </sdi:client>
        <sdi:tierce/>
        <sdi:perimeter type="coordinates" id="1" alias="freeperimeter" guid="f9305ed9-0d24-b5f4-c537-fbc3895a50de">
            <sdi:surface unit="m2">561385600.00000000000000000000</sdi:surface>
            <sdi:content>POLYGON((6.937866209971804 46.10561307495666,6.937866209971804 46.24824990785818,7.396545409126703 46.248249907858195,7.396545409126703 46.10561307495666,6.937866209971804 46.10561307495666))</sdi:content>
        </sdi:perimeter>
        <sdi:suppliers>
            <sdi:supplier>
                <sdi:organism id="2" guid="16498811-2ecf-7454-d1b0-69074ef9486c">
                    <sdi:name></sdi:name>
                    <sdi:acronym></sdi:acronym>
                    <sdi:website></sdi:website>
                    <sdi:categories/>
                    <sdi:contact>
                        <sdi:address>
                            <sdi:organismacronym></sdi:organismacronym>
                            <sdi:organismname></sdi:organismname>
                            <sdi:agentfirstname></sdi:agentfirstname>
                            <sdi:agentlastname></sdi:agentlastname>
                            <sdi:addressstreet1></sdi:addressstreet1>
                            <sdi:addressstreet2></sdi:addressstreet2>
                            <sdi:zip></sdi:zip>
                            <sdi:pobox></sdi:pobox>
                            <sdi:locality></sdi:locality>
                            <sdi:country></sdi:country>
                            <sdi:email></sdi:email>
                            <sdi:mobile></sdi:mobile>
                            <sdi:phone></sdi:phone>
                            <sdi:fax></sdi:fax>
                        </sdi:address>
                    </sdi:contact>
                    <sdi:invoice>
                        <sdi:address>
                            <sdi:organismacronym></sdi:organismacronym>
                            <sdi:organismname></sdi:organismname>
                            <sdi:agentfirstname></sdi:agentfirstname>
                            <sdi:agentlastname></sdi:agentlastname>
                            <sdi:addressstreet1></sdi:addressstreet1>
                            <sdi:addressstreet2></sdi:addressstreet2>
                            <sdi:zip></sdi:zip>
                            <sdi:pobox></sdi:pobox>
                            <sdi:locality></sdi:locality>
                            <sdi:country></sdi:country>
                            <sdi:email></sdi:email>
                            <sdi:mobile></sdi:mobile>
                            <sdi:phone></sdi:phone>
                            <sdi:fax></sdi:fax>
                        </sdi:address>
                    </sdi:invoice>
                    <sdi:delivery>
                        <sdi:address>
                            <sdi:organismacronym></sdi:organismacronym>
                            <sdi:organismname></sdi:organismname>
                            <sdi:agentfirstname></sdi:agentfirstname>
                            <sdi:agentlastname></sdi:agentlastname>
                            <sdi:addressstreet1></sdi:addressstreet1>
                            <sdi:addressstreet2></sdi:addressstreet2>
                            <sdi:zip></sdi:zip>
                            <sdi:pobox></sdi:pobox>
                            <sdi:locality></sdi:locality>
                            <sdi:country></sdi:country>
                            <sdi:email></sdi:email>
                            <sdi:mobile></sdi:mobile>
                            <sdi:phone></sdi:phone>
                            <sdi:fax></sdi:fax>
                        </sdi:address>
                    </sdi:delivery>
                </sdi:organism>
                <sdi:pricing>
                    <sdi:cfg_internal_free>false</sdi:cfg_internal_free>
                    <sdi:cfg_fixed_fee_ti>10.00</sdi:cfg_fixed_fee_ti>
                    <sdi:cfg_data_free_fixed_fee>false</sdi:cfg_data_free_fixed_fee>
                    <sdi:cal_fee_ti>10.00</sdi:cal_fee_ti>
                </sdi:pricing>
                <sdi:products>
                    <sdi:product id="1" guid="708e932b-81c3-2ce4-b907-ed07e61ac5f9">
                        <sdi:name>product name</sdi:name>
                        <sdi:pricing>
                            <sdi:cfg_type>profile</sdi:cfg_type>
                            <sdi:profile id="1" guid="288584e9-2013-6e64-c5b8-2011b78270bb">
                                <sdi:name>test</sdi:name>
                                <sdi:cfg_fixed_fee>0.00</sdi:cfg_fixed_fee>
                                <sdi:cfg_surface_rate unit="currency per km2">10.00</sdi:cfg_surface_rate>
                                <sdi:cfg_min_fee>10.00</sdi:cfg_min_fee>
                                <sdi:cfg_max_fee>1000.00</sdi:cfg_max_fee>
                            </sdi:profile>
                            <sdi:cal_amount_data_te>1000</sdi:cal_amount_data_te>
                            <sdi:cfg_pct_category_profile_discount>0.00</sdi:cfg_pct_category_profile_discount>
                            <sdi:ind_lbl_category_profile_discount></sdi:ind_lbl_category_profile_discount>
                            <sdi:cfg_pct_category_supplier_discount>0.00</sdi:cfg_pct_category_supplier_discount>
                            <sdi:ind_lbl_category_supplier_discount></sdi:ind_lbl_category_supplier_discount>
                            <sdi:cal_total_amount_te>1000</sdi:cal_total_amount_te>
                            <sdi:cal_total_amount_ti>1080</sdi:cal_total_amount_ti>
                        </sdi:pricing>
                        <sdi:properties/>
                        <sdi:metadata id="3" guid="aac65c9f-1895-ab24-053a-d91908aa9886">
                            <sdi:xml></sdi:xml>
                            <sdi:pdf></sdi:pdf>
                        </sdi:metadata>
                    </sdi:product>
                </sdi:products>
            </sdi:supplier>
        </sdi:suppliers>
        <sdi:pricing>
            <sdi:cfg_vat>8.00</sdi:cfg_vat>
            <sdi:cfg_currency>CHF</sdi:cfg_currency>
            <sdi:cfg_rounding>0.05</sdi:cfg_rounding>
            <sdi:cfg_overall_default_fee>50.00</sdi:cfg_overall_default_fee>
            <sdi:cfg_free_data_fee>true</sdi:cfg_free_data_fee>
            <sdi:cal_fee_ti>50.00</sdi:cal_fee_ti>
            <sdi:ind_lbl_category_order_fee></sdi:ind_lbl_category_order_fee>
        </sdi:pricing>
    </sdi:order>
</sdi:orders>
```


## Method setProduct

URL: /index.php?option=com_easysdi_shop&task=extract.setProduct

### Inputs

*XSD*
The 'xml' input is *mandatory*, it must validate the xsd: http://www.easysdi.org/2011/sdi/setproductparameters.xsd

*Extra*
In case of a local storage, you have to send the extraction file side of the xml. 
The file input name is 'file' and must contain the binary's content of the file.

*Sample*

```xml
<!-- Rejection case -->
<?xml version="1.0" encoding="UTF-8"?>
<sdi:product xmlns:sdi="http://www.easysdi.org/2011/sdi"
            xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
            xsi:schemaLocation="http://www.easysdi.org/2011/sdi/setproductparameters.xsd"
			guid="708e932b-81c3-2ce4-b907-ed07e61ac5f9"
			xsi:type="sdi:rejection">
	<sdi:order>677587e2-057f-0144-ddc1-9feca766448f</sdi:order>
	<sdi:state>rejected</sdi:state>
	<!-- remark is mandatory -->
	<sdi:remark>the reason why the supplier reject this product</sdi:remark>
</sdi:product>

<!-- Estimation available case -->
<?xml version="1.0" encoding="UTF-8"?>
<sdi:product xmlns:sdi="http://www.easysdi.org/2011/sdi"
            xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
            xsi:schemaLocation="http://www.easysdi.org/2011/sdi/setproductparameters.xsd"
			guid="5d23c0a1-3ea7-5ef4-d582-8cfbdf360fd8"
			xsi:type="sdi:estimation">
	<sdi:order>00fb3f71-e85a-4b62-86f9-982d978b0ca6</sdi:order>
	<sdi:state>available</sdi:state>
	<!-- remark is not mandatory -->
	<sdi:remark>the supplier can add a remark</sdi:remark>
	<!-- price given in TTC - the rounding rule will be applied - currency is defined at platform level and mentionned in getOrders -->
	<sdi:fee>12.91</sdi:fee>
</sdi:product>

<!-- Order available with local storage and predefined price case -->
<?xml version="1.0" encoding="UTF-8"?>
<sdi:product xmlns:sdi="http://www.easysdi.org/2011/sdi"
            xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
            xsi:schemaLocation="http://www.easysdi.org/2011/sdi/setproductparameters.xsd"
			guid="5d23c0a1-3ea7-5ef4-d582-8cfbdf360fd8"
			xsi:type="sdi:localAndPredefined">
	<sdi:order>00fb3f71-e85a-4b62-86f9-982d978b0ca6</sdi:order>
	<sdi:state>available</sdi:state>
	<!-- remark is not mandatory -->
	<sdi:remark>the supplier can add a remark</sdi:remark>
	<!-- file is posted at same time as XML -->
	<sdi:storage>local</sdi:storage>
	<sdi:filename>archive.zip</sdi:filename>
</sdi:product>

<!-- Order available with remote storage and predefined price case -->
<?xml version="1.0" encoding="UTF-8"?>
<sdi:product xmlns:sdi="http://www.easysdi.org/2011/sdi"
            xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
            xsi:schemaLocation="http://www.easysdi.org/2011/sdi/setproductparameters.xsd"
			guid="5d23c0a1-3ea7-5ef4-d582-8cfbdf360fd8"
			xsi:type="sdi:remoteAndPredefined" >
	<sdi:order>00fb3f71-e85a-4b62-86f9-982d978b0ca6</sdi:order>
	<sdi:state >available</sdi:state>
	<!-- remark is not mandatory -->
	<sdi:remark>the supplier can add a remark</sdi:remark>
	<!-- file is posted at same time as XML -->
	<sdi:storage >remote</sdi:storage>
	<sdi:filename>archive.zip</sdi:filename>
	<sdi:fileurl>url_to_the_file</sdi:fileurl>
	<sdi:filesize unit="o">42</sdi:filesize>
</sdi:product>

<!-- Order available with local storage and fee without profile case -->
<?xml version="1.0" encoding="UTF-8"?>
<sdi:product xmlns:sdi="http://www.easysdi.org/2011/sdi"
            xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
            xsi:schemaLocation="http://www.easysdi.org/2011/sdi/setproductparameters.xsd"
			guid="5d23c0a1-3ea7-5ef4-d582-8cfbdf360fd8"
			xsi:type="sdi:localAndFee"  >
	<sdi:order>00fb3f71-e85a-4b62-86f9-982d978b0ca6</sdi:order>
	<sdi:state>available</sdi:state>
	<!-- remark is not mandatory -->
	<sdi:remark>the supplier can add a remark</sdi:remark>
	<!-- price given in TTC - the rounding rule will be applied - currency is defined at platform level and mentionned in getOrders -->
	<sdi:fee>12.91</sdi:fee>
	<!-- file is posted at same time as XML -->
	<sdi:storage>local</sdi:storage>
	<sdi:filename>archive.zip</sdi:filename>
</sdi:product>

<!-- Order available with remote storage and fee without profile case -->
<?xml version="1.0" encoding="UTF-8"?>
<sdi:product xmlns:sdi="http://www.easysdi.org/2011/sdi"
            xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
            xsi:schemaLocation="http://www.easysdi.org/2011/sdi/setproductparameters.xsd"
			guid="5d23c0a1-3ea7-5ef4-d582-8cfbdf360fd8"
			xsi:type="sdi:remoteAndFee"  >
	<sdi:order>00fb3f71-e85a-4b62-86f9-982d978b0ca6</sdi:order>
	<sdi:state >available</sdi:state>
	<!-- remark is not mandatory -->
	<sdi:remark>the supplier can add a remark</sdi:remark>
	<!-- price given in TTC - the rounding rule will be applied - currency is defined at platform level and mentionned in getOrders -->
	<sdi:fee>12.91</sdi:fee>
	<!-- file is posted at same time as XML -->
	<sdi:storage>remote</sdi:storage>
	<sdi:filename>archive.zip</sdi:filename>
	<sdi:fileurl>url_to_the_file</sdi:fileurl>
	<sdi:filesize unit="o">42</sdi:filesize>
</sdi:product>
```


### Outputs

*XSD*
The setProduct output validate the xsd: http://www.easysdi.org/2011/sdi/setproduct.xsd

*Sample*

```xml
<?xml version="1.0" encoding="utf-8"?>
<sdi:success 
    xmlns:sdi="http://www.easysdi.org/2011/sdi" 
    xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://www.easysdi.org/2011/sdi/setproduct.xsd">
    <sdi:code>200</sdi:code>
    <sdi:message>Product updated</sdi:message>
    <sdi:order guid="677587e2-057f-0144-ddc1-9feca766448f">
        <sdi:name>order name</sdi:name>
    </sdi:order>
    <sdi:product guid="708e932b-81c3-2ce4-b907-ed07e61ac5f9">
        <sdi:name>product name</sdi:name>
    </sdi:product>
</sdi:success>
```


## Exception

### Status Explanation

Both methods could fall into an error for various reasons ; here is the explanation for each one:

|_. Code |_. Message |_. Details |_. Explanation |
|--------|--------|--------|--------|
| 200 | OK | | |
| 400 | Bad Request | The given XML is not valid. Please consult the XSD : <xsd_url> | The XSD cannot validate the 'xml' input |
| 401 | Unauthorized | | The authentication failed |
| 403 | Forbidden | You cannot update this product | You can't update a product you don't own |
|/5. 409 |/5. Conflict | The product you are trying to update has already been updated | |
| Couple product/order integrity violation | The requested product is not part of the requested order |
| Unit size not recognized |/3. Note: should never fall in this cases with xsd validation |
| Product state not recognized |
| Product storage not recognized |
|/13. 500 |/13. Internal Server Error | Cannot load the XML | The XML cannot be loaded for internal reason : contact the easySDI Platform administrator |
| Cannot load the requested product | The product cannot be retrieved in the db |
| Cannot load the requested order | The order cannot be retrieved in the db |
| Cannot load the requested pricing product | The pricing data for the ordered product cannot be retrieved in the db |
| Cannot load the requested pricing supplier | The pricing data for the ordered product's supplier cannot be retrieve in the db |
| Cannot create the required folder | The order response folder configured in the Shop component is missing and cannot be created |
| Cannot save uploaded file | |
| Cannot update order diffusion | The ordered product cannot be updated |
| Cannot update pricing order supplier product | The pricing data for the ordered product cannot be updated |
| Cannot update pricing order supplier | The pricing data for the ordered product's supplier cannot be updated |
| Cannot update pricing order | The order pricing data cannot be updated |
| (mixed) | Error while validating an XML against an XSD or saving an uploaded file |

### Sample

```xml
<?xml version="1.0" encoding="utf-8"?>
<sdi:exception 
    xmlns:sdi="http://www.easysdi.org/2011/sdi" 
    xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://www.easysdi.org/2011/sdi/exception.xsd">
    <sdi:code>500</sdi:code>
    <sdi:message>Internal Server Error</sdi:message>
    <sdi:details>Cannot load the requested product</sdi:details>
</sdi:exception>
```
