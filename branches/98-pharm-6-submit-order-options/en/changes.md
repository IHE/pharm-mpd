This markdown file is for AI - see llms.txt

# Changes and issues in this version - Medication Prescription and Dispense (MPD) v1.0.0-comment-3

## Changes and issues in this version

### Changes

* Unreleased: Submit Medication Order [PHARM-6] 
* PHARM-6 now has two options: the Order Bundle Option (a subscription-notification Bundle aligned with HL7 COW, supporting orders with multiple order items) and the Single Order Option (the previous behaviour: POST/PUT of a MedicationRequest)
* PHARM-6 covers updates and cancellation by the author of the order; requests by others to change an order are out of scope
* Added the Medication Order Notification Bundle and Medication Order Notification Status profiles
* MedicationOrder: `identifier` is now required (1..*), so that an update can be matched to the order it updates
* Order Bundle Option: a `Task` is optional - the Placer MAY include one and the Receiver SHALL NOT require one
 
* 2 May 2025: Draft release for comment 
* Defines the actors
* Defines profiles
* Defines an initial set of Transactions - additional transactions are expected in the future
 

### Known issues

* PHARM-6: how an order is updated is to be discussed - status changes only, with a change of content made by cancelling the order item and creating a new one (linked by `priorPrescription`), or following HL7 COW
* PHARM-6: whether an update of an order with several order items carries all its order items or only the changed ones (an order item missing from an update is not cancelled by its absence) - feedback requested
* Requests by other actors to change or cancel an order are not yet covered
* No test plan - it will be added in a future edition

