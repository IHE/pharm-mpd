This markdown file is for AI - see llms.txt

# pharm6-notification-orchestration - Medication Prescription and Dispense (MPD) v1.0.0-comment-3

## Example Bundle: pharm6-notification-orchestration



## Resource Content

```json
{
  "resourceType" : "Bundle",
  "id" : "pharm6-notification-orchestration",
  "meta" : {
    "profile" : ["https://profiles.ihe.net/PHARM/MPD/StructureDefinition/IHEMedicationOrderNotificationBundle"]
  },
  "type" : "subscription-notification",
  "timestamp" : "2026-10-22T10:10:00+02:00",
  "entry" : [{
    "fullUrl" : "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c4d05",
    "resource" : {
      "resourceType" : "SubscriptionStatus",
      "id" : "pharm6-status-orchestration",
      "meta" : {
        "profile" : ["https://profiles.ihe.net/PHARM/MPD/StructureDefinition/IHEMedicationOrderNotificationStatus"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"SubscriptionStatus_pharm6-status-orchestration\"> </a><p class=\"res-header-id\"><b>Generated Narrative: SubscriptionStatus pharm6-status-orchestration</b></p><a name=\"pharm6-status-orchestration\"> </a><a name=\"hcpharm6-status-orchestration\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-IHEMedicationOrderNotificationStatus.html\">Medication Order Notification Status</a></p></div><p><b>status</b>: Active</p><p><b>type</b>: Event Notification</p><p><b>eventsSinceSubscriptionStart</b>: 5</p><blockquote><p><b>notificationEvent</b></p><p><b>eventNumber</b>: 5</p><p><b>timestamp</b>: 2026-10-22 10:10:00+0200</p><p><b>focus</b>: <a href=\"Bundle-pharm6-notification-orchestration.html#urn-uuid-4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5031\">RequestOrchestration: groupIdentifier = 100; status = active; intent = order</a></p><p><b>additionalContext</b>: </p><ul><li><a href=\"Bundle-pharm6-notification-orchestration.html#urn-uuid-4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5021\">MedicationRequest: identifier = 100-1/3; groupIdentifier = 100; status = active; intent = order; authoredOn = 2024-10-03</a></li><li><a href=\"Bundle-pharm6-notification-orchestration.html#urn-uuid-4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5022\">MedicationRequest: identifier = 100-2/3; groupIdentifier = 100; status = active; intent = order; authoredOn = 2024-10-03</a></li><li><a href=\"Bundle-pharm6-notification-orchestration.html#urn-uuid-4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5023\">MedicationRequest: identifier = 100-3/3; groupIdentifier = 100; status = active; intent = order; authoredOn = 2024-10-03</a></li></ul></blockquote><p><b>subscription</b>: Identifier: <code>http://example.org/order-subscriptions</code>/pharmacy-orders</p></div>"
      },
      "status" : "active",
      "type" : "event-notification",
      "eventsSinceSubscriptionStart" : "5",
      "notificationEvent" : [{
        "eventNumber" : "5",
        "timestamp" : "2026-10-22T10:10:00+02:00",
        "focus" : {
          "reference" : "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5031"
        },
        "additionalContext" : [{
          "reference" : "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5021"
        },
        {
          "reference" : "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5022"
        },
        {
          "reference" : "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5023"
        }]
      }],
      "subscription" : {
        "identifier" : {
          "system" : "http://example.org/order-subscriptions",
          "value" : "pharmacy-orders"
        }
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5031",
    "resource" : {
      "resourceType" : "RequestOrchestration",
      "id" : "pharm6-orchestration",
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"RequestOrchestration_pharm6-orchestration\"> </a><p class=\"res-header-id\"><b>Generated Narrative: RequestOrchestration pharm6-orchestration</b></p><a name=\"pharm6-orchestration\"> </a><a name=\"hcpharm6-orchestration\"> </a><p><b>groupIdentifier</b>: 100</p><p><b>status</b>: Active</p><p><b>intent</b>: Order</p><p><b>subject</b>: <a href=\"Bundle-pharm6-notification-cancel.html#urn-uuid-4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5001\">Thomas Engine  Male, DoB: 1950-09-15 ( 12345)</a></p><blockquote><p><b>action</b></p><blockquote><p><b>id</b></p>1</blockquote><blockquote><p><b>relatedAction</b></p><p><b>targetId</b>: 2</p><p><b>relationship</b>: Concurrent With Start</p></blockquote><blockquote><p><b>relatedAction</b></p><p><b>targetId</b>: 3</p><p><b>relationship</b>: Concurrent With Start</p></blockquote><p><b>resource</b>: <a href=\"Bundle-pharm6-notification-orchestration.html#urn-uuid-4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5021\">MedicationRequest: identifier = 100-1/3; groupIdentifier = 100; status = active; intent = order; authoredOn = 2024-10-03</a></p></blockquote><blockquote><p><b>action</b></p><blockquote><p><b>id</b></p>2</blockquote><h3>RelatedActions</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>TargetId</b></td><td><b>Relationship</b></td></tr><tr><td style=\"display: none\">*</td><td>1</td><td>Concurrent With Start</td></tr></table><p><b>resource</b>: <a href=\"Bundle-pharm6-notification-orchestration.html#urn-uuid-4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5022\">MedicationRequest: identifier = 100-2/3; groupIdentifier = 100; status = active; intent = order; authoredOn = 2024-10-03</a></p></blockquote><blockquote><p><b>action</b></p><blockquote><p><b>id</b></p>3</blockquote><h3>RelatedActions</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>TargetId</b></td><td><b>Relationship</b></td></tr><tr><td style=\"display: none\">*</td><td>1</td><td>Concurrent With Start</td></tr></table><p><b>resource</b>: <a href=\"Bundle-pharm6-notification-orchestration.html#urn-uuid-4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5023\">MedicationRequest: identifier = 100-3/3; groupIdentifier = 100; status = active; intent = order; authoredOn = 2024-10-03</a></p></blockquote></div>"
      },
      "groupIdentifier" : {
        "value" : "100"
      },
      "status" : "active",
      "intent" : "order",
      "subject" : {
        "reference" : "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5001"
      },
      "action" : [{
        "id" : "1",
        "relatedAction" : [{
          "targetId" : "2",
          "relationship" : "concurrent-with-start"
        },
        {
          "targetId" : "3",
          "relationship" : "concurrent-with-start"
        }],
        "resource" : {
          "reference" : "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5021"
        }
      },
      {
        "id" : "2",
        "relatedAction" : [{
          "targetId" : "1",
          "relationship" : "concurrent-with-start"
        }],
        "resource" : {
          "reference" : "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5022"
        }
      },
      {
        "id" : "3",
        "relatedAction" : [{
          "targetId" : "1",
          "relationship" : "concurrent-with-start"
        }],
        "resource" : {
          "reference" : "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5023"
        }
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5021",
    "resource" : {
      "resourceType" : "MedicationRequest",
      "id" : "100-3-medication-prescription-request1",
      "meta" : {
        "profile" : ["https://profiles.ihe.net/PHARM/MPD/StructureDefinition/IHEMedicationOrder"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"MedicationRequest_100-3-medication-prescription-request1\"> </a><p class=\"res-header-id\"><b>Generated Narrative: MedicationRequest 100-3-medication-prescription-request1</b></p><a name=\"100-3-medication-prescription-request1\"> </a><a name=\"hc100-3-medication-prescription-request1\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-IHEMedicationOrder.html\">IHE Medication Order</a></p></div><p><b>identifier</b>: 100-1/3</p><p><b>groupIdentifier</b>: 100</p><p><b>status</b>: Active</p><p><b>intent</b>: Order</p><h3>Medications</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>Concept</b></td></tr><tr><td style=\"display: none\">*</td><td><span title=\"Codes:{http://snomed.info/sct 376255008}\">Thalidomide 50 mg oral capsule</span></td></tr></table><p><b>subject</b>: <a href=\"Bundle-pharm6-notification-cancel.html#urn-uuid-4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5001\">Thomas Engine  Male, DoB: 1950-09-15 ( 12345)</a></p><p><b>authoredOn</b>: 2024-10-03</p><p><b>requester</b>: <a href=\"Bundle-pharm6-notification-cancel.html#urn-uuid-4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5002\">Dr Meryl Ärztin: Clinical oncologist at Dr Ärztin Private Practice</a></p><h3>Reasons</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>Concept</b></td></tr><tr><td style=\"display: none\">*</td><td><span title=\"Codes:{http://snomed.info/sct 109989006}\">Multiple myeloma</span></td></tr></table><blockquote><p><b>dosageInstruction</b></p><p><b>timing</b>: Late Evening, Once per 1 day</p><h3>DoseAndRates</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>Dose[x]</b></td></tr><tr><td style=\"display: none\">*</td><td>4 Tablet<span style=\"background: LightGoldenRodYellow\"> (Details: SNOMED CT  code732936001 = 'Tablet')</span></td></tr></table></blockquote><h3>DispenseRequests</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>ValidityPeriod</b></td><td><b>NumberOfRepeatsAllowed</b></td><td><b>Quantity</b></td></tr><tr><td style=\"display: none\">*</td><td>2024-10-03 --&gt; 2024-12-03</td><td>1</td><td>168 Tablet<span style=\"background: LightGoldenRodYellow\"> (Details: SNOMED CT  code732936001 = 'Tablet')</span></td></tr></table></div>"
      },
      "identifier" : [{
        "value" : "100-1/3"
      }],
      "groupIdentifier" : {
        "value" : "100"
      },
      "status" : "active",
      "intent" : "order",
      "medication" : {
        "concept" : {
          "coding" : [{
            "system" : "http://snomed.info/sct",
            "code" : "376255008",
            "display" : "Thalidomide 50 mg oral capsule"
          }]
        }
      },
      "subject" : {
        "reference" : "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5001"
      },
      "authoredOn" : "2024-10-03",
      "requester" : {
        "reference" : "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5002"
      },
      "reason" : [{
        "concept" : {
          "coding" : [{
            "system" : "http://snomed.info/sct",
            "code" : "109989006",
            "display" : "Multiple myeloma"
          }]
        }
      }],
      "dosageInstruction" : [{
        "timing" : {
          "repeat" : {
            "boundsDuration" : {
              "value" : 42,
              "unit" : "day",
              "system" : "http://unitsofmeasure.org",
              "code" : "d"
            },
            "frequency" : 1,
            "period" : 1,
            "periodUnit" : "d",
            "when" : ["EVE.late"]
          }
        },
        "doseAndRate" : [{
          "doseQuantity" : {
            "value" : 4,
            "unit" : "Tablet",
            "system" : "http://snomed.info/sct",
            "code" : "732936001"
          }
        }]
      }],
      "dispenseRequest" : {
        "validityPeriod" : {
          "start" : "2024-10-03",
          "end" : "2024-12-03"
        },
        "numberOfRepeatsAllowed" : 1,
        "quantity" : {
          "value" : 168,
          "unit" : "Tablet",
          "system" : "http://snomed.info/sct",
          "code" : "732936001"
        }
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5022",
    "resource" : {
      "resourceType" : "MedicationRequest",
      "id" : "100-3-medication-prescription-request2",
      "meta" : {
        "profile" : ["https://profiles.ihe.net/PHARM/MPD/StructureDefinition/IHEMedicationOrder"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"MedicationRequest_100-3-medication-prescription-request2\"> </a><p class=\"res-header-id\"><b>Generated Narrative: MedicationRequest 100-3-medication-prescription-request2</b></p><a name=\"100-3-medication-prescription-request2\"> </a><a name=\"hc100-3-medication-prescription-request2\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-IHEMedicationOrder.html\">IHE Medication Order</a></p></div><p><b>identifier</b>: 100-2/3</p><p><b>groupIdentifier</b>: 100</p><p><b>status</b>: Active</p><p><b>intent</b>: Order</p><h3>Medications</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>Concept</b></td></tr><tr><td style=\"display: none\">*</td><td><span title=\"Codes:{http://snomed.info/sct 326766003}\">Melphalan 2 mg oral tablet</span></td></tr></table><p><b>subject</b>: <a href=\"Bundle-pharm6-notification-cancel.html#urn-uuid-4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5001\">Thomas Engine  Male, DoB: 1950-09-15 ( 12345)</a></p><p><b>authoredOn</b>: 2024-10-03</p><p><b>requester</b>: <a href=\"Bundle-pharm6-notification-cancel.html#urn-uuid-4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5002\">Dr Meryl Ärztin: Clinical oncologist at Dr Ärztin Private Practice</a></p><h3>Reasons</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>Concept</b></td></tr><tr><td style=\"display: none\">*</td><td><span title=\"Codes:{http://snomed.info/sct 109989006}\">Multiple myeloma</span></td></tr></table><blockquote><p><b>dosageInstruction</b></p><p><b>timing</b>: Once per 1 day</p><h3>DoseAndRates</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>Dose[x]</b></td></tr><tr><td style=\"display: none\">*</td><td>4 Tablet<span style=\"background: LightGoldenRodYellow\"> (Details: SNOMED CT  code732936001 = 'Tablet')</span></td></tr></table></blockquote><h3>DispenseRequests</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>ValidityPeriod</b></td><td><b>NumberOfRepeatsAllowed</b></td><td><b>Quantity</b></td></tr><tr><td style=\"display: none\">*</td><td>2024-10-03 --&gt; 2024-12-03</td><td>1</td><td>16 Tablet<span style=\"background: LightGoldenRodYellow\"> (Details: SNOMED CT  code732936001 = 'Tablet')</span></td></tr></table></div>"
      },
      "identifier" : [{
        "value" : "100-2/3"
      }],
      "groupIdentifier" : {
        "value" : "100"
      },
      "status" : "active",
      "intent" : "order",
      "medication" : {
        "concept" : {
          "coding" : [{
            "system" : "http://snomed.info/sct",
            "code" : "326766003",
            "display" : "Melphalan 2 mg oral tablet"
          }]
        }
      },
      "subject" : {
        "reference" : "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5001"
      },
      "authoredOn" : "2024-10-03",
      "requester" : {
        "reference" : "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5002"
      },
      "reason" : [{
        "concept" : {
          "coding" : [{
            "system" : "http://snomed.info/sct",
            "code" : "109989006",
            "display" : "Multiple myeloma"
          }]
        }
      }],
      "dosageInstruction" : [{
        "timing" : {
          "repeat" : {
            "boundsDuration" : {
              "value" : 4,
              "unit" : "day",
              "system" : "http://unitsofmeasure.org",
              "code" : "d"
            },
            "frequency" : 1,
            "period" : 1,
            "periodUnit" : "d"
          }
        },
        "doseAndRate" : [{
          "doseQuantity" : {
            "value" : 4,
            "unit" : "Tablet",
            "system" : "http://snomed.info/sct",
            "code" : "732936001"
          }
        }]
      }],
      "dispenseRequest" : {
        "validityPeriod" : {
          "start" : "2024-10-03",
          "end" : "2024-12-03"
        },
        "numberOfRepeatsAllowed" : 1,
        "quantity" : {
          "value" : 16,
          "unit" : "Tablet",
          "system" : "http://snomed.info/sct",
          "code" : "732936001"
        }
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5023",
    "resource" : {
      "resourceType" : "MedicationRequest",
      "id" : "100-3-medication-prescription-request3",
      "meta" : {
        "profile" : ["https://profiles.ihe.net/PHARM/MPD/StructureDefinition/IHEMedicationOrder"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"MedicationRequest_100-3-medication-prescription-request3\"> </a><p class=\"res-header-id\"><b>Generated Narrative: MedicationRequest 100-3-medication-prescription-request3</b></p><a name=\"100-3-medication-prescription-request3\"> </a><a name=\"hc100-3-medication-prescription-request3\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-IHEMedicationOrder.html\">IHE Medication Order</a></p></div><p><b>identifier</b>: 100-3/3</p><p><b>groupIdentifier</b>: 100</p><p><b>status</b>: Active</p><p><b>intent</b>: Order</p><h3>Medications</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>Concept</b></td></tr><tr><td style=\"display: none\">*</td><td><span title=\"Codes:{http://snomed.info/sct 374072009}\">Prednisone 50 mg oral tablet</span></td></tr></table><p><b>subject</b>: <a href=\"Bundle-pharm6-notification-cancel.html#urn-uuid-4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5001\">Thomas Engine  Male, DoB: 1950-09-15 ( 12345)</a></p><p><b>authoredOn</b>: 2024-10-03</p><p><b>requester</b>: <a href=\"Bundle-pharm6-notification-cancel.html#urn-uuid-4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5002\">Dr Meryl Ärztin: Clinical oncologist at Dr Ärztin Private Practice</a></p><h3>Reasons</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>Concept</b></td></tr><tr><td style=\"display: none\">*</td><td><span title=\"Codes:{http://snomed.info/sct 109989006}\">Multiple myeloma</span></td></tr></table><blockquote><p><b>dosageInstruction</b></p><p><b>timing</b>: Once per 1 day</p><h3>DoseAndRates</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>Dose[x]</b></td></tr><tr><td style=\"display: none\">*</td><td>3 Tablet<span style=\"background: LightGoldenRodYellow\"> (Details: SNOMED CT  code732936001 = 'Tablet')</span></td></tr></table></blockquote><h3>DispenseRequests</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>ValidityPeriod</b></td><td><b>NumberOfRepeatsAllowed</b></td><td><b>Quantity</b></td></tr><tr><td style=\"display: none\">*</td><td>2024-10-03 --&gt; 2024-12-03</td><td>1</td><td>12 Tablet<span style=\"background: LightGoldenRodYellow\"> (Details: SNOMED CT  code732936001 = 'Tablet')</span></td></tr></table></div>"
      },
      "identifier" : [{
        "value" : "100-3/3"
      }],
      "groupIdentifier" : {
        "value" : "100"
      },
      "status" : "active",
      "intent" : "order",
      "medication" : {
        "concept" : {
          "coding" : [{
            "system" : "http://snomed.info/sct",
            "code" : "374072009",
            "display" : "Prednisone 50 mg oral tablet"
          }]
        }
      },
      "subject" : {
        "reference" : "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5001"
      },
      "authoredOn" : "2024-10-03",
      "requester" : {
        "reference" : "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5002"
      },
      "reason" : [{
        "concept" : {
          "coding" : [{
            "system" : "http://snomed.info/sct",
            "code" : "109989006",
            "display" : "Multiple myeloma"
          }]
        }
      }],
      "dosageInstruction" : [{
        "timing" : {
          "repeat" : {
            "boundsDuration" : {
              "value" : 4,
              "unit" : "day",
              "system" : "http://unitsofmeasure.org",
              "code" : "d"
            },
            "frequency" : 1,
            "period" : 1,
            "periodUnit" : "d"
          }
        },
        "doseAndRate" : [{
          "doseQuantity" : {
            "value" : 3,
            "unit" : "Tablet",
            "system" : "http://snomed.info/sct",
            "code" : "732936001"
          }
        }]
      }],
      "dispenseRequest" : {
        "validityPeriod" : {
          "start" : "2024-10-03",
          "end" : "2024-12-03"
        },
        "numberOfRepeatsAllowed" : 1,
        "quantity" : {
          "value" : 12,
          "unit" : "Tablet",
          "system" : "http://snomed.info/sct",
          "code" : "732936001"
        }
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5001",
    "resource" : {
      "resourceType" : "Patient",
      "id" : "patient1",
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Patient_patient1\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Patient patient1</b></p><a name=\"patient1\"> </a><a name=\"hcpatient1\"> </a><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Thomas Engine  Male, DoB: 1950-09-15 ( 12345)</p><hr/></div>"
      },
      "identifier" : [{
        "value" : "12345"
      }],
      "name" : [{
        "family" : "Engine",
        "given" : ["Thomas"]
      }],
      "gender" : "male",
      "birthDate" : "1950-09-15"
    }
  },
  {
    "fullUrl" : "urn:uuid:4f7c1e2a-6b0d-4c4e-9d61-0a1f2b3c5002",
    "resource" : {
      "resourceType" : "PractitionerRole",
      "id" : "doctor1",
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"PractitionerRole_doctor1\"> </a><p class=\"res-header-id\"><b>Generated Narrative: PractitionerRole doctor1</b></p><a name=\"doctor1\"> </a><a name=\"hcdoctor1\"> </a><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Dr Meryl Ärztin: Clinical oncologist at Dr Ärztin Private Practice</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"The practitioner who is able to provide the services in this role\">Practitioner:</td><td colspan=\"3\"><a href=\"Practitioner-practitioner1.html\">Dr Meryl Ärztin</a></td></tr><tr><td style=\"background-color: #f3f5da\" title=\"The organization where the practitioner performs the roles\">Organization:</td><td colspan=\"3\"><a href=\"Organization-organization1.html\">Dr Ärztin Private Practice</a></td></tr><tr><td style=\"background-color: #f3f5da\" title=\"Roles which this practitioner is authorized to perform for the organization\">Role:</td><td colspan=\"3\"><span title=\"Codes:{http://snomed.info/sct 309295000}\">Clinical oncologist</span></td></tr></table></div>"
      },
      "practitioner" : {
        "reference" : "Practitioner/practitioner1",
        "display" : "Dr Meryl Ärztin"
      },
      "organization" : {
        "reference" : "Organization/organization1",
        "display" : "Dr Ärztin Private Practice"
      },
      "code" : [{
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "309295000",
          "display" : "Clinical oncologist"
        }]
      }]
    }
  }]
}

```
