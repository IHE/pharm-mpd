// Examples for Submit Medication Order [PHARM-6] - Order Bundle Option

Instance: pharm6-notification-single-line
InstanceOf: IHEMedicationOrderNotificationBundle
Usage: #example
Description: "PHARM-6 Order Bundle Option: an order with a single order item, sent with the patient, the prescriber and the medication."
* type = #subscription-notification
* timestamp = "2026-10-22T10:00:00+02:00"
* entry[+].fullUrl = "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c4d01"
* entry[=].resource = pharm6-status-single-line
* entry[+].fullUrl = "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c4e01"
* entry[=].resource = 10-prescription-cefuroxime-singleline
* entry[=].resource.subject = Reference(urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5001)
* entry[=].resource.requester = Reference(urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5002)
* entry[=].resource.medication.reference = Reference(urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5003)
* entry[+].fullUrl = "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5001"
* entry[=].resource = patient1
* entry[+].fullUrl = "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5002"
* entry[=].resource = doctor1
* entry[+].fullUrl = "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5003"
* entry[=].resource = 01A-Cefuroxime1500GenericExplicit

Instance: pharm6-status-single-line
InstanceOf: IHEMedicationOrderNotificationStatus
Usage: #inline
* status = #active
* type = #event-notification
* eventsSinceSubscriptionStart = "1"
* notificationEvent[0].eventNumber = "1"
* notificationEvent[0].timestamp = "2026-10-22T10:00:00+02:00"
* notificationEvent[0].focus = Reference(urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c4e01)
* subscription.identifier.system = "http://example.org/order-subscriptions"
* subscription.identifier.value = "pharmacy-orders"


Instance: pharm6-notification-multi-line
InstanceOf: IHEMedicationOrderNotificationBundle
Usage: #example
Description: "PHARM-6 Order Bundle Option: an order with two order items. The order items share the same groupIdentifier; no RequestOrchestration is included."
* type = #subscription-notification
* timestamp = "2026-10-22T10:05:00+02:00"
* entry[+].fullUrl = "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c4d02"
* entry[=].resource = pharm6-status-multi-line
* entry[+].fullUrl = "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5011"
* entry[=].resource = 200-2-medication-prescription-request1
* entry[=].resource.requester = Reference(urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5002)
* entry[=].resource.subject = Reference(urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5001)
* entry[+].fullUrl = "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5012"
* entry[=].resource = 200-2-medication-prescription-request2
* entry[=].resource.requester = Reference(urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5002)
* entry[=].resource.subject = Reference(urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5001)
* entry[+].fullUrl = "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5001"
* entry[=].resource = patient1
* entry[+].fullUrl = "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5002"
* entry[=].resource = doctor1

Instance: pharm6-status-multi-line
InstanceOf: IHEMedicationOrderNotificationStatus
Usage: #inline
* status = #active
* type = #event-notification
* eventsSinceSubscriptionStart = "2"
* notificationEvent[0].eventNumber = "2"
* notificationEvent[0].timestamp = "2026-10-22T10:05:00+02:00"
* notificationEvent[0].focus = Reference(urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5011)
* notificationEvent[0].additionalContext = Reference(urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5012)
* subscription.identifier.system = "http://example.org/order-subscriptions"
* subscription.identifier.value = "pharmacy-orders"


Instance: pharm6-notification-update
InstanceOf: IHEMedicationOrderNotificationBundle
Usage: #example
Description: "PHARM-6 Order Bundle Option: an update of the single-line order, which the prescriber puts on hold. The order item keeps its id and identifier; only its status changes. Each version has its own fullUrl."
* type = #subscription-notification
* timestamp = "2026-10-23T09:00:00+02:00"
* entry[+].fullUrl = "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c4d03"
* entry[=].resource = pharm6-status-update
* entry[+].fullUrl = "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c4e02"
* entry[=].resource = pharm6-order-on-hold
* entry[=].resource.requester = Reference(urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5002)
* entry[=].resource.medication.reference = Reference(urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5003)
* entry[=].resource.subject = Reference(urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5001)
* entry[+].fullUrl = "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5001"
* entry[=].resource = patient1
* entry[+].fullUrl = "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5002"
* entry[=].resource = doctor1
* entry[+].fullUrl = "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5003"
* entry[=].resource = 01A-Cefuroxime1500GenericExplicit

Instance: pharm6-order-on-hold
InstanceOf: IHEMedicationOrder
Usage: #inline
* insert CefuroximeSingleLineOrder
* id = "10-prescription-cefuroxime-singleline"
* status = #on-hold
* statusReason.text = "Waiting for laboratory results"

Instance: pharm6-status-update
InstanceOf: IHEMedicationOrderNotificationStatus
Usage: #inline
* status = #active
* type = #event-notification
* eventsSinceSubscriptionStart = "3"
* notificationEvent[0].eventNumber = "3"
* notificationEvent[0].timestamp = "2026-10-23T09:00:00+02:00"
* notificationEvent[0].focus = Reference(urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c4e02)
* subscription.identifier.system = "http://example.org/order-subscriptions"
* subscription.identifier.value = "pharmacy-orders"


Instance: pharm6-notification-cancel
InstanceOf: IHEMedicationOrderNotificationBundle
Usage: #example
Description: "PHARM-6 Order Bundle Option: cancellation of the single-line order by the prescriber. The order item keeps its id and identifier, with status cancelled. Each version has its own fullUrl."
* type = #subscription-notification
* timestamp = "2026-10-23T11:00:00+02:00"
* entry[+].fullUrl = "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c4d04"
* entry[=].resource = pharm6-status-cancel
* entry[+].fullUrl = "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c4e03"
* entry[=].resource = pharm6-order-cancelled
* entry[=].resource.requester = Reference(urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5002)
* entry[=].resource.medication.reference = Reference(urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5003)
* entry[=].resource.subject = Reference(urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5001)
* entry[+].fullUrl = "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5001"
* entry[=].resource = patient1
* entry[+].fullUrl = "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5002"
* entry[=].resource = doctor1
* entry[+].fullUrl = "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5003"
* entry[=].resource = 01A-Cefuroxime1500GenericExplicit

Instance: pharm6-order-cancelled
InstanceOf: IHEMedicationOrder
Usage: #inline
* insert CefuroximeSingleLineOrder
* id = "10-prescription-cefuroxime-singleline"
* status = #cancelled
* statusReason.text = "Treatment changed after laboratory results"

Instance: pharm6-status-cancel
InstanceOf: IHEMedicationOrderNotificationStatus
Usage: #inline
* status = #active
* type = #event-notification
* eventsSinceSubscriptionStart = "4"
* notificationEvent[0].eventNumber = "4"
* notificationEvent[0].timestamp = "2026-10-23T11:00:00+02:00"
* notificationEvent[0].focus = Reference(urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c4e03)
* subscription.identifier.system = "http://example.org/order-subscriptions"
* subscription.identifier.value = "pharmacy-orders"


Instance: pharm6-notification-orchestration
InstanceOf: IHEMedicationOrderNotificationBundle
Usage: #example
Description: "PHARM-6 Order Bundle Option: an order with three order items that must start together, coordinated by a RequestOrchestration. The RequestOrchestration is the focus of the notification."
* type = #subscription-notification
* timestamp = "2026-10-22T10:10:00+02:00"
* entry[+].fullUrl = "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c4d05"
* entry[=].resource = pharm6-status-orchestration
* entry[+].fullUrl = "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5031"
* entry[=].resource = pharm6-orchestration
* entry[=].resource.subject = Reference(urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5001)
* entry[=].resource.action[0].resource = Reference(urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5021)
* entry[=].resource.action[1].resource = Reference(urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5022)
* entry[=].resource.action[2].resource = Reference(urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5023)
* entry[+].fullUrl = "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5021"
* entry[=].resource = 100-3-medication-prescription-request1
* entry[=].resource.requester = Reference(urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5002)
* entry[=].resource.subject = Reference(urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5001)
* entry[+].fullUrl = "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5022"
* entry[=].resource = 100-3-medication-prescription-request2
* entry[=].resource.requester = Reference(urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5002)
* entry[=].resource.subject = Reference(urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5001)
* entry[+].fullUrl = "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5023"
* entry[=].resource = 100-3-medication-prescription-request3
* entry[=].resource.requester = Reference(urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5002)
* entry[=].resource.subject = Reference(urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5001)
* entry[+].fullUrl = "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5001"
* entry[=].resource = patient1
* entry[+].fullUrl = "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5002"
* entry[=].resource = doctor1

Instance: pharm6-orchestration
InstanceOf: RequestOrchestration
Usage: #inline
* status = #active
* intent = #order
* subject = Reference(Patient/patient1)
* groupIdentifier.value = "100"
* action[0].id = "1"
* action[=].resource = Reference(MedicationRequest/100-3-medication-prescription-request1)
* action[=].relatedAction[0].targetId = "2"
* action[=].relatedAction[=].relationship = #concurrent-with-start
* action[=].relatedAction[+].targetId = "3"
* action[=].relatedAction[=].relationship = #concurrent-with-start
* action[+].id = "2"
* action[=].resource = Reference(MedicationRequest/100-3-medication-prescription-request2)
* action[=].relatedAction[0].targetId = "1"
* action[=].relatedAction[=].relationship = #concurrent-with-start
* action[+].id = "3"
* action[=].resource = Reference(MedicationRequest/100-3-medication-prescription-request3)
* action[=].relatedAction[0].targetId = "1"
* action[=].relatedAction[=].relationship = #concurrent-with-start

Instance: pharm6-status-orchestration
InstanceOf: IHEMedicationOrderNotificationStatus
Usage: #inline
* status = #active
* type = #event-notification
* eventsSinceSubscriptionStart = "5"
* notificationEvent[0].eventNumber = "5"
* notificationEvent[0].timestamp = "2026-10-22T10:10:00+02:00"
* notificationEvent[0].focus = Reference(urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5031)
* notificationEvent[0].additionalContext[0] = Reference(urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5021)
* notificationEvent[0].additionalContext[+] = Reference(urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5022)
* notificationEvent[0].additionalContext[+] = Reference(urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5023)
* subscription.identifier.system = "http://example.org/order-subscriptions"
* subscription.identifier.value = "pharmacy-orders"
