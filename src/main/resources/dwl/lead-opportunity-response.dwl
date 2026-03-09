%dw 2.0
output application/json
---
{
	success: true,
	message: "Order processed successfully",
	leadId: vars.leadId,
	opportunityId: vars.opportunityId,
	isExistingLead: vars.isExistingLead,
	correlationId: vars.correlationId,
	timestamp: now() as String
}