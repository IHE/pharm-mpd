This section corresponds to transaction [PHARM-6] of the IHE Technical Framework. Transaction [PHARM-6] is used by the [Medication Order Placer](actors-transactions.html#order-placer) and the [Medication Order Receiver](actors-transactions.html#order-receiver) actors. The Submit Medication Order [PHARM-6] transaction is used by the author of a medication order to send a new or updated order - typically a prescription - to a receiving system.

### X:Y.Z.1 Scope

The Submit Medication Order [PHARM-6] transaction passes a medication order, consisting of one or more order items, from a [Medication Order Placer](actors-transactions.html#order-placer) to a [Medication Order Receiver](actors-transactions.html#order-receiver). Each order item is a `MedicationRequest`.

Items of the same order share a `groupIdentifier` and can be coordinated by a `RequestOrchestration`. An order may be a proposal, a plan or a draft, may not yet be clinically validated, and may update or cancel an earlier order from the same Placer (see [Updates and cancellation](#updates-and-cancellation)).

The transaction can be implemented in two ways, each defined as an actor option:

| Option | What is sent | Typical use |
|--------|--------------|-------------|
| [Order Bundle Option](#order-bundle-option) | A `Bundle` of type `subscription-notification`, aligned with [HL7 Clinical Order Workflows (COW)](https://build.fhir.org/ig/HL7/fhir-cow-ig/), that carries the order items together with the resources needed to act on them | Orders with multiple order items; receivers that need the patient, prescriber and medication details in a single exchange |
| [Single Order Option](#single-order-option) | One order item (`MedicationRequest`) per interaction, using RESTful `create` / `update` | Orders with a single order item; systems that already exchange `MedicationRequest` directly |
{:.table-bordered}

The [Medication Order Placer](actors-transactions.html#order-placer) and the [Medication Order Receiver](actors-transactions.html#order-receiver) SHALL each support the Order Bundle Option, the Single Order Option, or both.

This transaction does not cover:
* **Requests by another party to change or cancel an order** (for example a pharmacist asking the prescriber to cancel an order). These are not updates by the author and will be handled separately.
* **Managing the fulfillment `Task`.** A fulfillment `Task`, which asks for the order to be executed, may be needed once the order is sent for fulfillment. This transaction does not define how that `Task` is managed, but a fulfillment `Task` may be included in the `Bundle` (see the [Order Bundle Option](#order-bundle-option)).
* **The workflow context for executing an order**, such as current or previous dispenses. This transaction submits an order. It does not convey everything needed to execute a workflow.

<a name="why-notification"> </a>

#### X:Y.Z.1.1 Why a `subscription-notification` Bundle?

A `subscription-notification` `Bundle` can look like more than sending a prescription needs. It is in fact the simplest way FHIR offers to say "here is an event you are expected to receive":
* **It expresses an agreement, not extra machinery.** The Bundle means that a subscription exists, and it is usually implicit: the Receiver has agreed, by configuration or by contract, to receive the orders addressed to it. No `Subscription` resource has to be created or managed. The `SubscriptionStatus` entry only says which event this is and which order it is about.
* **It is the envelope of HL7 COW.** [Clinical Order Workflows](https://build.fhir.org/ig/HL7/fhir-cow-ig/) uses this Bundle for clinical orders in general, not only medication. Following it gives implementers one pattern for all orders. It also allows the fulfillment step, with a fulfillment `Task`, to be added later without changing how orders are sent.
* **It carries change over time.** An order is created, updated, put on hold and cancelled. Each change is one more notification of the same order, with the same identifiers. This is what the envelope is designed for.
* **It keeps the order and its context together.** The patient, the prescriber and the medication can travel with the order, each included once, so the Receiver can act without calling back the Placer.
* **It scales with the deployment.** The same content works point-to-point, through a hub that forwards orders, with several Receivers, or with an explicit subscription when a Receiver wants to choose what it receives.

The overhead is one `SubscriptionStatus` entry and a `fullUrl` per entry.

Other approaches may come to mind. They are not options of this transaction, but implementers may meet them or consider them, so Table X:Y.Z.1-1 says where each one fits and what to know before using it to submit orders. Some of them are not adequate for submitting orders at all: they are designed for another purpose, and using them for orders would leave the Receiver without the information or the freedom it needs to act. Sending each order item with its own RESTful `create` is not in the table: it is the [Single Order Option](#single-order-option), with which an order with several items arrives in parts.

**Table X:Y.Z.1-1: Other approaches to submitting an order**

| Approach | Where it fits | What to know when submitting orders | Adequate for submitting orders? |
|----------|---------------|-------------------------------------|---------------------------------|
| FHIR `Document` (`Bundle` of type `document`) | A fixed, attested record that is kept as is, such as a summary to archive or to share | An order changes status after it is sent, and each change would be a new document. The `Composition` and the attestation add work but do not help the Receiver act on the order, and a document is designed as an attested record to be kept, rather than as a request to be acted on. | **No.** A submitted order is not a document. |
| `contained` resources in the `MedicationRequest` | A resource that has no identity outside the order, such as a medication compounded for that order | A contained resource can only be referenced from the resource that contains it. In an order with several order items, each `MedicationRequest` carries its own copy of the `Patient` and the prescriber, and nothing in the exchange shows that the copies are the same resource. | **No** for the patient, the prescriber or any resource shared by several order items. Acceptable for a resource that belongs to one order item only. |
| `Bundle` of type `transaction` | Writing a set of resources to one FHIR server, all or nothing | It asks the Receiver to store the resources as sent, all or nothing. A server can validate and reject a transaction, but a transaction is not designed to be routed or forwarded, so it fits poorly when the Receiver is a hub or a gateway. | **No.** It writes resources; it does not submit an order. |
| `Bundle` of type `collection` | Grouping resources for transport or display, when no processing is expected | It has no defined meaning for the Receiver: whether to create, update or ignore each resource is left to agreement between the parties. | **No.** It gives no meaning to the exchange. |
| FHIR message (`Bundle` of type `message` with a `MessageHeader`) | Deployments that already use FHIR messaging | Each event and its response has to be defined by the profile that uses it. The subscription framework already provides this, and COW builds on it. The order content is the same, so a gateway can convert between the two. | **Possible**, but not interoperable with this transaction without a gateway. |
{:.table-bordered}

### X:Y.Z.2 Actor Roles

**Table X:Y.Z.2-1: Actor Roles**

| Actor | Role |
|-------------------+--------------------------|
| [Medication Order Placer](actors-transactions.html#order-placer) | Submits new or updated medication orders to the Medication Order Receiver |
| [Medication Order Receiver](actors-transactions.html#order-receiver) | Accepts medication orders from the Medication Order Placer |
{:.table-bordered}

### X:Y.Z.3 Referenced Standards

- **FHIR-R5** [HL7 FHIR Release 5.0](http://hl7.org/fhir/R5)
- **FHIR R5 Subscriptions Framework** [Subscriptions](http://hl7.org/fhir/R5/subscriptions.html) - for the `subscription-notification` Bundle and `SubscriptionStatus` (Order Bundle Option)
- **HL7 COW** [HL7 FHIR Clinical Order Workflows](https://build.fhir.org/ig/HL7/fhir-cow-ig/) - for the alignment of the Order Bundle Option with the COW Subscription Notification

### X:Y.Z.4 Messages

<figure>
{% include pharm-6.svg %}
</figure>

**Figure X:Y.Z.4-1: Submit Medication Order Interactions**

#### X:Y.Z.4.1 Submit Medication Order Request Message

##### X:Y.Z.4.1.1 Trigger Events

The [Medication Order Placer](actors-transactions.html#order-placer) sends this message when:
* a new order is created that is to be made available to the Receiver - including proposals, plans and drafts;
* the Placer changes an order it has previously sent, including changes of status such as cancellation.

##### X:Y.Z.4.1.2 Message Semantics

The content type of the HTTP body SHALL be either `application/fhir+json` or `application/fhir+xml`. This transaction does not require an actor to support both formats.

The `intent` and `status` of each order item tell the Receiver whether it can act on it. An order item with `intent` = `order` and `status` = `active` is expected to be complete enough to be executed. A proposal, a plan or an order item with `status` = `draft` may be incomplete, and the Receiver is not expected to execute it.

When an order has more than one order item, all its order items SHALL have the same `groupIdentifier`, whether or not a `RequestOrchestration` is used.

The semantics of each order item are captured in the [MedicationOrderModel](StructureDefinition-IHEMedicationOrderModel.html), and for orders with multiple order items in the [Multiline Order Model](StructureDefinition-IHEMultilineOrder.html). The technical representation of each order item is the [MedicationOrder](StructureDefinition-IHEMedicationOrder.html) profile.

<a name="order-bundle-option"> </a>

###### X:Y.Z.4.1.2.1 Order Bundle Option

If the [Medication Order Placer](actors-transactions.html#order-placer) supports the Order Bundle Option, it SHALL be able to submit a medication order by sending a `Bundle` conforming to the [Medication Order Notification Bundle](StructureDefinition-IHEMedicationOrderNotificationBundle.html) profile, using HTTP `POST` to the Receiver's notification endpoint. The notification endpoint is either the `Subscription.endpoint` of an explicit subscription, or an endpoint agreed between the parties when the subscription is implicit.

The `Bundle`:
* SHALL have `type` = `subscription-notification`, with a [Medication Order Notification Status](StructureDefinition-IHEMedicationOrderNotificationStatus.html) as the first entry;
* SHALL contain one or more order items, as [MedicationOrder](StructureDefinition-IHEMedicationOrder.html) entries;
* SHALL contain the `Patient` who is the subject of the order;
* SHOULD contain the prescriber (`Practitioner` / `PractitionerRole`) and the `Medication` resources referenced by the order items;
* MAY contain a `RequestOrchestration` that coordinates the order items, for example when they must start together. The shared `groupIdentifier` may be sufficient to keep the order items of an order together (see the [example with a `RequestOrchestration`](Bundle-pharm6-notification-orchestration.html));
* MAY contain other resources referenced by the order items, for example supporting information (`Condition`, `Observation`), `Coverage` or `Organization`, so that the Receiver can process the order without resolving references back to the Placer.

Resources shared by several order items, such as the `Patient` and the prescriber, SHOULD NOT be conveyed as `contained` resources in the `MedicationRequest`. Each entry SHALL have a `fullUrl`. References between entries SHALL resolve to the `fullUrl` of the referenced entry.

The `SubscriptionStatus.notificationEvent.focus` references the main resource of the notification: the `RequestOrchestration` when one is included; otherwise a `MedicationRequest`, with the other order items referenced in `additionalContext`. When the `Bundle` includes a `Task`, the focus is the `Task`, in line with COW.

`SubscriptionStatus.subscription` is always present. When the subscription is implicit, it is a logical reference agreed between the parties.

As an additional mechanism, with an implicit subscription the Placer MAY number its notifications to each Receiver in sequence in `notificationEvent.eventNumber`. The Receiver can then detect a lost or repeated notification, and recognize an older version of an order that arrives late.

A `Task` is optional. The Placer MAY include one in the `Bundle`, for example a fulfillment `Task`, and the Receiver SHALL NOT require one.

For FHIR R4 implementations, the equivalent structure is the COW [Subscription Notification](https://build.fhir.org/ig/HL7/fhir-cow-ig/StructureDefinition-cow-subscription-notification.html) Bundle, which is based on the Subscriptions R5 Backport.

<a name="single-order-option"> </a>

###### X:Y.Z.4.1.2.2 Single Order Option

If the [Medication Order Placer](actors-transactions.html#order-placer) supports the Single Order Option, it SHALL be able to submit a single `MedicationRequest` conforming to the [MedicationOrder](StructureDefinition-IHEMedicationOrder.html) profile:
* a new order using HTTP `POST` to the `/MedicationRequest` endpoint (`create`);
* an update of an order using HTTP `PUT` to `/MedicationRequest/[id]` (`update`).

With this option only the `MedicationRequest` is sent. Other resources cannot be sent with it, such as the `Patient`, the prescriber, the `Medication` or supporting information: they are referenced, and the Receiver resolves them or already has them. When an order needs additional information to travel with it, the [Order Bundle Option](#order-bundle-option) is more suitable.

The `MedicationRequest` SHOULD NOT normally carry the resources it references as `contained` resources. FHIR uses [contained resources](http://hl7.org/fhir/R5/references.html#contained) for content that "does not have an independent existence apart from the resource that contains it", and says that containing "SHOULD NOT be done when the content can be identified properly, as once the identification is lost, it is extremely difficult (and context dependent) to restore it again". A contained resource exists only within that prescription. This can be acceptable for a limited representation of the patient, or for a medication described for that prescription only, but not for a resource that is also used outside that prescription.

A Receiver that forwards orders without storing them still assigns an `id` on `create`. To forward later updates (`PUT /MedicationRequest/[id]`), it needs to keep that `id` and its link to the forwarded order. The Order Bundle Option does not require this.

For an order with multiple order items, each order item is sent as a separate interaction, and all order items share the same `groupIdentifier`. A `RequestOrchestration` is not conveyed with this option; if one is needed, the [Order Bundle Option](#order-bundle-option) can be used.

<a name="updates-and-cancellation"> </a>

###### X:Y.Z.4.1.2.3 Updates and cancellation

Only the author of an order - the [Medication Order Placer](actors-transactions.html#order-placer) that issued it - updates it with this transaction. See [Order versions](volume-1.html#order-versions) for an overview of how versions of an order are handled.

* **Order Bundle Option:** the Placer sends a new notification `Bundle` that contains the updated order items, with the same business `identifier` and `groupIdentifier` as the original. See the examples of an [update](Bundle-pharm6-notification-update.html) and a [cancellation](Bundle-pharm6-notification-cancel.html).
* **Single Order Option:** the Placer sends each updated order item (`MedicationRequest`) using `update`.

Cancellation by the Placer is an update of the order with `status` = `cancelled`. An update with `status` = `entered-in-error` has the same expected outcome for the Receiver as a cancellation, and the Receiver SHALL stop further processing of the order.

This edition does not define whether an update of an order with several order items carries all its order items or only the changed ones. The intended direction is that an order item missing from an update is not cancelled by its absence. Feedback on this is welcome.
{:.note-to-balloters}

> **Open issue:** how an order is updated is to be discussed. One approach limits an update to changes of `status` (for example `cancelled`, `entered-in-error`, `on-hold`), with a change of content (medication, dose, quantity, duration) made by cancelling the order item and creating a new one with a new `identifier` that references the cancelled one in `priorPrescription`. Another is to follow [HL7 COW](https://build.fhir.org/ig/HL7/fhir-cow-ig/) for changes to orders, including the cancellation of an order that has already been dispensed and the use of `status` = `stopped`. A signed prescription is usually not changed once issued, and an order item may already have been dispensed. Whether replacing one order item of a multi-line order also creates a new prescription (a new `groupIdentifier`) is also to be decided.

##### X:Y.Z.4.1.3 Expected Actions

Upon receiving the request, the [Medication Order Receiver](actors-transactions.html#order-receiver) SHALL validate it and respond as described in [the response message](#response). If the request is valid, the Receiver stores the order, forwards it, or both, according to its role in the deployment.

The Medication Order Receiver:
* SHALL NOT change the content of the received order, except for the `id` and `meta` that it assigns when storing it. Changes to an order are made by its author.
* SHOULD treat order items received in the same `Bundle`, or sharing a `groupIdentifier`, as belonging to the same order;
* SHALL process an update of a previously received order (same business `identifier`) as a new version of that order, and not as a new order;
* MAY create its own `Task` to track the execution of the order, for example when the order is sent for fulfillment. Where that `Task` is hosted is a deployment choice that this profile does not constrain.

<a name="response"> </a>

#### X:Y.Z.4.2 Submit Medication Order Response Message

##### X:Y.Z.4.2.1 Trigger Events

The [Medication Order Receiver](actors-transactions.html#order-receiver) SHALL always respond. The response acknowledges the request, including any technical issues.

##### X:Y.Z.4.2.2 Message Semantics

| Option | Success | Response body on success |
|--------|---------|--------------------------|
| Order Bundle Option | `200 (OK)` or `202 (Accepted)` | none, or an `OperationOutcome` with information or warnings |
| Single Order Option - create | `201 (Created)` | the created `MedicationRequest`, with the `id` and `meta.versionId` assigned by the Receiver; the `Location` header contains the new `id` and version |
| Single Order Option - update | `200 (OK)` | the updated `MedicationRequest` |
{:.table-bordered}

With the Order Bundle Option, the Bundle is a notification, not a resource to be created, so the Receiver does not return `201`. Whether the Receiver returns `200` or `202`, and how it reports a problem found after returning `202`, is left to the deployment.

On error, the Receiver SHALL return an appropriate `4xx` or `5xx` HTTP status code and SHOULD include an `OperationOutcome` describing the issues.

##### X:Y.Z.4.2.3 Expected Actions

Upon receiving the response to a `create` (Single Order Option), the [Medication Order Placer](actors-transactions.html#order-placer) SHALL keep the `id` assigned by the Receiver, because it needs it to update or cancel the order (`PUT /MedicationRequest/[id]`). It can also keep the version assigned by the Receiver.

On an error response, the Placer can trigger issue resolution.

#### X:Y.Z.4.3 CapabilityStatement Resource

* Requirements CapabilityStatement for the [Medication Order Placer](CapabilityStatement-IHE.MPD.OrderPlacerCS.html)
* Requirements CapabilityStatement for the [Medication Order Receiver](CapabilityStatement-IHE.MPD.OrderReceiverCS.html)

### X:Y.Z.5 Security Considerations

Orders contain personal health information. Implementations are expected to use secure transport and to authenticate and authorize the communicating systems, with both options. This includes the notification endpoint of the Order Bundle Option, whether the subscription is explicit or implicit. For example, they can use [ATNA](https://profiles.ihe.net/ITI/TF/Volume1/ch-9.html) Secure Node / Secure Application together with [IUA](https://profiles.ihe.net/ITI/IUA/index.html) or [SMART Backend Services](http://hl7.org/fhir/smart-app-launch/backend-services.html).

When the Order Bundle Option is used with an explicit subscription, the authorization considerations of the [R5 Subscriptions Framework](http://hl7.org/fhir/R5/subscriptions.html) apply.

#### X:Y.Z.5.1 Security Audit Considerations

When grouped with ATNA Secure Application or Secure Node, the Medication Order Placer and Medication Order Receiver SHALL be able to record an audit event for each order submitted or received. The [Basic Audit Log Patterns (BALP)](https://profiles.ihe.net/ITI/BALP/) Create and Update patterns are suitable for this purpose.
