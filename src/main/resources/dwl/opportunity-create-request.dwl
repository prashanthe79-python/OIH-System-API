%dw 2.0
output application/java
---
[{
    "Name"       : "Order-" ++ vars.orderPayload.orderId,
    "StageName"  : vars.sfOpportunityStage,
    "CloseDate"  : vars.sfOpportunityCloseDate as Date,
    "Amount"     : vars.orderPayload.totalAmount,
    "LeadSource" : vars.sfLeadSource,
    "Description": "Lead ID: "      ++ vars.leadId
                   ++ " | Customer: " ++ vars.orderPayload.firstName ++ " " ++ vars.orderPayload.lastName
                   ++ " | Country: "  ++ vars.orderPayload.countryCode
                   ++ " | OrderId: "  ++ vars.orderPayload.orderId
}]