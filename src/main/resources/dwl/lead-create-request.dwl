%dw 2.0
output application/java
---
[{
	"FirstName": vars.orderPayload.firstName,
	"LastName": vars.orderPayload.lastName,
	"Email": vars.orderPayload.email,
	"Company": vars.orderPayload.company,
	"Phone": vars.orderPayload.phone default "",
	"LeadSource": vars.sfLeadSource,
	"Status": vars.sfLeadStatus,
	"Description": "Order ID: " ++ vars.orderPayload.orderId ++ " | Items: " ++ (sizeOf(vars.orderPayload.items) as String) ++ " | Total: " ++ (vars.orderPayload.totalAmount as String) ++ " | Country: " ++ vars.orderPayload.countryCode ++ " | Risk: " ++ (vars.orderPayload.riskScore default 0 as String)
}]