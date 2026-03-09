%dw 2.0
output application/json
---
{
	country: {
		name: vars.countryData.countryName,
		code: vars.countryData.countryCode,
		region: vars.countryData.region,
		subregion: vars.countryData.subregion,
		population: vars.countryData.population,
		capital: vars.countryData.capital
	},
	currency: {
		name: vars.countryData.currencyCode,
		symbol: vars.countryData.currencySymbol
	},
	correlationId: vars.correlationId,
	timestamp: now() as String
}