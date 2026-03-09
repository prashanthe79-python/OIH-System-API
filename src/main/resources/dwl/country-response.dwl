%dw 2.0
output application/java
---
{
	countryName: payload[0].name.common,
	countryCode: payload[0].cca2,
	currencyCode: payload[0].currencies[0].name default "N/A",
	currencySymbol: payload[0].currencies[0].symbol default "N/A",
	region: payload[0].region,
	subregion: payload[0].subregion default "N/A",
	population: payload[0].population,
	capital: payload[0].capital[0] default "N/A"
}