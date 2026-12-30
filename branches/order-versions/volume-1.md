
The MPD profile describes the data exchange between systems for electronic prescriptions and dispenses, both in terms of content - semantic and syntax of the data exchange - and workflow - actors and transactions, which should be implemented in systems aiming for interoperability.

From implementer experience and analysis of standards implementation, IHE acknowledges the variation in medication workflows, depending on jurisdiction, organizational factors, practitioner or patient preferences, and other operational factors such as product availability. 


To achieve this, IHE has sought to:

* Address the use cases that have been described by IHE since the [IHE Pharmacy White Paper](), from order creation and validation to pharmacy preparation and dispensation. 
* Ensure coverage of the [Use Cases](usecases.html) that present common situations in current technology systems and for which standard interoperability is sought.
* Describe common data models and FHIR profiles for exchanging medication-related information
* Create a common set of actors that can be combined, adopted and adapted to address the variety of use cases and exceptions, while standardizing data exchange and interoperability architectures.






<a name="actors-and-transactions"> </a>

## Transaction Descriptions

The transactions in this profile are summarized in the [Actors and Transactions page](actors-transactions.html).

## XX.2 Actor Options

Each actor is only having one transaction at the moment, so no options are defined.

<a name="required-groupings"> </a>

## XX.3 Required Actor Groupings

At this moment, MPD doesn't specify any required groupings. For some examples on how actors can be combined in different implementation architectures, see [Actor Grouping examples](actor-grouping-examples.html).



## XX.4 Overview

The [Actor grouping examples](actor-grouping-examples.html) page describes how the different actors can be combined in different exchange architectures. For detailed usage of the transactions, the section [Usage examples](usage-examples.html) provide a description of several use cases and how these use cases use the transactions described in Volume 2.  


### XX.4.1 Concepts

<a name="order-versions"> </a>

#### XX.4.1.1 Order versions

A medication order changes after it is sent. The prescriber may put it on hold, cancel it or correct it. Each change gives a new version of the same order, which the Medication Order Placer submits with [Submit Medication Order [PHARM-6]](pharm-6.html).

**What a version is.** A new version is the same order with new content or a new status. Each order item keeps its business `identifier`, and the order keeps its `groupIdentifier`, so the Receiver can relate the new version to the versions it has already received. Only the author of the order - the Medication Order Placer that issued it - creates new versions. A request by another party to change or cancel an order is not a new version, and is not yet covered by this profile.

**How each option carries versions.**
* With the [Order Bundle Option](pharm-6.html#order-bundle-option), every notification carries the current version of the order items it contains. The Placer does not need to know what the Receiver has stored. As an additional mechanism, the Placer can number its notifications to each Receiver in sequence in `notificationEvent.eventNumber`, so that the Receiver can detect a missing or repeated notification.
* With the [Single Order Option](pharm-6.html#single-order-option), the Receiver assigns the `id` on `create`, and each update (`PUT /MedicationRequest/[id]`) creates a new version with a new `meta.versionId`. The Placer keeps the `id` to send later versions. FHIR also offers [version-aware updates](http://hl7.org/fhir/R5/http.html#concurrency): the Placer sends `If-Match` with the version it last received, and the Receiver refuses the update if a newer version exists. This profile does not require it.

**What the Receiver does with a version.** The Receiver processes a new version as a change to an order it already knows, not as a new order. Notifications and requests can arrive late or more than once. A Receiver that acts on orders therefore needs to avoid an older version replacing a newer one - for example, a late version with `status` = `active` reopening a cancelled order. How it recognizes the order of versions depends on the option and on the mechanisms above.

**New version or new order.** Not every change is best expressed as a new version. A change of status, such as on hold, cancelled or entered in error, clearly is. A change of content, such as the medication, dose, quantity or duration, may instead be made by cancelling the order item and creating a new one with a new `identifier` that references the cancelled one in `priorPrescription`. A signed prescription is usually not changed once issued, and an order item may already have been dispensed. Which approach this profile follows, or whether it follows [HL7 COW](https://build.fhir.org/ig/HL7/fhir-cow-ig/), is an open issue (see [Updates and cancellation](pharm-6.html#updates-and-cancellation)).

**Orders with several order items.** A new version of an order with several order items may concern only one of them. Whether an update carries all the order items or only the changed ones is not yet defined. The intended direction is that an order item missing from an update is not cancelled by its absence.


### XX.4.2 Use Cases

Use Cases and patterns covered are described in the [Use Cases](usecases.html) pages.



<a name="security-considerations"> </a>

## XX.5 Security Considerations

See ITI TF-2x: [Appendix Z.8 "Mobile Security Considerations"](https://profiles.ihe.net/ITI/TF/Volume2/ch-Z.html#z.8-mobile-security-considerations)


<a name="other-grouping"> </a>

## XX.6 Cross-Profile Considerations

No Cross-profile considerations are described at this moment. Transversal groupings e.g. Consistent Time (CT) Client, ATNA Secure Node or Secure Application, as well as other profiles, will be considered for future editions.
