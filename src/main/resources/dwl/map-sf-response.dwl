%dw 2.0
output application/json
---
{
	Id: payload.Id,
	FirstName: payload.FirstName default "",
	LastName: payload.LastName default "",
	Email: payload.Email default "",
	Company: payload.Company default "",
	Phone: payload.Phone default "",
	LeadSource: payload.LeadSource default "Web Order",
	Status: payload.Status default "Unknown",
	Description: payload.Description default "",
	CreatedDate: payload.CreatedDate default ""
}