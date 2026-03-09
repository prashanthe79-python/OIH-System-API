%dw 2.0
output application/json
---
{
	success: true,
	message: "Lead deleted successfully",
	leadId: vars.leadId,
	correlationId: vars.correlationId,
	timestamp: now() as String
}