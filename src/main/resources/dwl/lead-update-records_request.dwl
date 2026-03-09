%dw 2.0
output application/java
---
[{
    Id: vars.leadId,
    FirstName: vars.orderPayload.firstName,
    LastName: vars.orderPayload.lastName,
    Email: vars.orderPayload.email,
    Company: vars.orderPayload.company default "Unknown",
    Phone: vars.orderPayload.phone,
    Description:
        "Updated Order ID: " ++ (vars.orderPayload.orderId as String) ++
        " | Total: \$" ++ (vars.orderPayload.totalAmount as String) ++
        " | Updated: " ++ (now() as String)
}]