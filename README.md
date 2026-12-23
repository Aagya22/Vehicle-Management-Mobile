# SAWARI

**A Vehicle Rental Platform for Discovering, Booking, and Managing Vehicle Rentals.**

SAWARI is a vehicle rental platform that connects customers looking to rent vehicles with vehicle owners who want to make their vehicles available for rental.

Customers can search for vehicles based on vehicle type, pickup and drop-off locations, and rental dates. They can compare available vehicles, review pricing and specifications, submit booking requests, make payments, and manage the entire rental process from pickup to return.

Vehicle owners can list their vehicles, manage availability and rental pricing, respond to booking requests, and coordinate vehicle handover and return. Administrators oversee users, vehicle listings, bookings, payments, reviews, and platform operations.

> **Project Status:** In development. This README describes the intended product scope and proposed architecture. Features and implementation details may evolve as the project progresses.

---

## Table of Contents

- [Overview](#overview)
- [Problem Statement](#problem-statement)
- [Goals](#goals)
- [Core Features](#core-features)
- [User Roles](#user-roles)
- [Rental Workflow](#rental-workflow)
- [Booking Lifecycle](#booking-lifecycle)
- [Architecture](#architecture)
- [Repository Structure](#repository-structure)
- [Clean Architecture](#clean-architecture)
- [Core Domain Concepts](#core-domain-concepts)
- [Security and Privacy](#security-and-privacy)
- [Nepal-Specific Considerations](#nepal-specific-considerations)
- [Development Principles](#development-principles)
- [Implementation Roadmap](#implementation-roadmap)
- [Contributing](#contributing)
- [License](#license)

---

## Overview

SAWARI aims to simplify the vehicle rental process by bringing customers, vehicle owners, and platform administrators into one centralized system.

The platform provides three primary experiences:

- **Customers:** Discover vehicles, compare rental options, submit booking requests, make payments, and manage active rentals.
- **Vehicle Owners:** Publish vehicle listings, configure rental availability and pricing, manage booking requests, and coordinate vehicle handover and return.
- **Administrators:** Manage users, vehicle listings, bookings, payments, reviews, announcements, and platform activities.

The primary focus of SAWARI is a vehicle rental marketplace and booking management system.

---

## Problem Statement

Finding and renting a suitable vehicle can involve scattered communication, unclear availability, inconsistent pricing, manual document verification, and uncertainty about vehicle conditions during pickup and return.

Customers need a reliable way to discover vehicles, understand rental policies, compare prices, and confirm whether a vehicle is available for their preferred dates.

Vehicle owners need an organized system to publish listings, manage availability, review booking requests, verify renters, collect payments, and maintain records of vehicle handover and return.

SAWARI aims to address these challenges by providing a centralized platform that manages the complete vehicle rental lifecycle.

---

## Goals

1. Provide a convenient platform for discovering and comparing rental vehicles.
2. Allow customers to search using vehicle type, location, and rental dates.
3. Display detailed vehicle information, pricing, specifications, images, and ratings.
4. Enable customers to submit booking requests with required information and documents.
5. Prevent conflicting reservations through availability validation.
6. Support both instant booking and owner-approved booking requests.
7. Provide a secure payment and deposit workflow.
8. Maintain records of vehicle handover, condition, and return.
9. Help vehicle owners manage listings, pricing, availability, and reservations.
10. Provide administrative tools for managing platform operations.
11. Support date-sensitive workflows relevant to Nepal, including Bikram Sambat (BS) dates where appropriate.

---

## Core Features

### 1. Authentication and User Profiles

- User registration and login.
- Individual customer and vehicle-owner profiles.
- Profile information management.
- Role-based access to platform features.
- Account verification where required.
- Booking-related notifications.

The authentication methods and verification requirements will be finalized during implementation.

### 2. Vehicle Discovery and Search

Customers can search for rental vehicles using:

- Vehicle type or category.
- Pickup location.
- Drop-off location.
- Pickup date and time.
- Return date and time.

Search results should display:

- Vehicle name and category.
- Vehicle images.
- Rental price.
- Vehicle specifications and features.
- Availability for the requested period.
- Owner or listing information.
- Ratings and reviews.
- Pickup and drop-off arrangements.

Search results must reflect actual availability for the requested rental period.

### 3. Vehicle Listings and Details

Each vehicle listing should provide:

- Vehicle images and description.
- Vehicle category and specifications.
- Seating capacity and relevant features.
- Rental price and applicable pricing unit.
- Availability information.
- Pickup and drop-off options.
- Rental policies and eligibility requirements.
- Required documents.
- Optional services.
- Owner information.
- Customer ratings and reviews.

Vehicle owners should be able to create, update, publish, unpublish, and manage their listings.

### 4. Booking Requests

Customers can submit booking requests containing:

- Selected vehicle.
- Rental start and end dates.
- Pickup and drop-off locations.
- Pickup and drop-off times.
- Required customer or driver documents.
- Selected optional services.
- Additional booking information where required.

The platform validates the booking request and checks vehicle availability before processing it.

Two booking methods may be supported:

**Instant Booking**
- The booking is automatically confirmed when all required validations pass.
- The customer proceeds to payment according to the booking terms.

**Owner Approval**
- The request is forwarded to the vehicle owner.
- The owner can accept or reject the request.
- The customer receives an update about the decision.

A pending request must never be treated as a confirmed reservation.

### 5. Pricing and Optional Services

The booking price may consist of:

- Base rental price.
- Rental duration.
- Optional services.
- Delivery or location-based charges.
- Security deposit.
- Taxes or platform fees, if applicable.
- Additional charges confirmed during return.

Customers should see a clear price breakdown before submitting or paying for a booking.

The exact pricing rules, platform fees, deposits, and refund policies must be defined before implementation.

### 6. Payments and Deposits

- Support payment of the required rental amount or deposit.
- Record payment attempts and transaction references.
- Track successful, failed, and pending payments.
- Associate transactions with their respective bookings.
- Support final settlement and additional charges.
- Record applicable refunds.

Payment integration and supported providers will be finalized during development.

Payment confirmation must be verified by the backend through trusted payment-provider confirmation. A client-side success message alone is not proof of payment.

### 7. Vehicle Handover

Before a rental becomes active, the vehicle owner or authorized administrator verifies the required documents and completes the handover process.

The handover record may include:

- Booking and vehicle identification.
- Renter and driver document verification status.
- Handover date and time.
- Vehicle condition.
- Existing damage notes.
- Fuel level.
- Odometer or mileage reading.
- Supporting photographs.
- Confirmation by the responsible parties.

The exact verification checklist and confirmation requirements will be defined during implementation.

### 8. Active Rental

During an active booking, customers can view:

- Booking details.
- Vehicle information.
- Rental duration.
- Pickup and return information.
- Payment status.
- Relevant rental instructions.
- Support or owner contact information, where permitted.

The platform should notify relevant parties about important booking updates and approaching return deadlines.

### 9. Vehicle Return and Final Settlement

When the vehicle is returned, the owner or authorized staff records:

- Actual return date and time.
- Vehicle condition.
- Newly observed damage, if any.
- Fuel level.
- Odometer or mileage reading.
- Late-return charges, if applicable.
- Supporting photographs and notes.
- Return confirmation.

The system then records the final settlement, including outstanding payments, additional charges, or applicable refunds.

A booking should only be marked completed after the required return and settlement steps have been satisfied.

### 10. Ratings and Reviews

- Customers can rate and review completed rentals.
- Reviews are associated with valid bookings.
- Vehicle owners can receive customer feedback.
- Administrators can moderate reported or inappropriate reviews.

Review eligibility and moderation policies will be defined during implementation.

### 11. Notifications and Announcements

Notifications may cover:

- Booking request submission.
- Owner approval or rejection.
- Booking confirmation.
- Payment updates.
- Refund updates.
- Pickup reminders.
- Return reminders.
- Handover and return status changes.
- Review reminders.
- Platform announcements.

Notification delivery channels and user preferences will be finalized during development.

### 12. Web Administration Panel

A web-based Admin and Super Admin panel will support platform operations.

**Admin functionalities may include:**

- Manage customer and owner accounts.
- Review vehicle listings.
- Manage booking records.
- Monitor payment and refund records.
- Moderate reviews and reports.
- Publish announcements.
- Monitor platform activities.

**Super Admin functionalities may include:**

- Manage administrator accounts.
- Configure administrative permissions.
- Manage platform-wide settings.
- Oversee administrative activities.
- Access platform-level operational information.

All administrative permissions must be enforced by the backend rather than relying solely on frontend restrictions.

---

## User Roles

| Role | Responsibilities |
|---|---|
| Customer / Renter | Search vehicles, submit booking requests, provide required documents, make payments, manage rentals, and review completed rentals. |
| Vehicle Owner | Manage vehicle listings, configure rental pricing and availability, approve or reject requests, and coordinate handover and return. |
| Admin | Manage users, listings, bookings, payments, reviews, announcements, and operational activities. |
| Super Admin | Manage administrators, platform-wide permissions, configurations, and system-level operations. |

A user may potentially act as both a customer and a vehicle owner. Whether these capabilities belong to one account or separate account types will be decided during authentication and authorization design.

---

## Rental Workflow

The intended customer journey is:

1. **Register / Login:** The customer creates an account or signs in.
2. **Search Vehicles:** The customer selects vehicle type, pickup location, drop-off location, and booking dates.
3. **Browse Available Vehicles:** The platform displays matching vehicles with pricing, specifications, images, and ratings.
4. **View Vehicle Details:** The customer reviews vehicle information, rental policies, pricing, required documents, and optional services.
5. **Submit Booking Request:** The customer provides pickup and drop-off details, required documents, and selected optional services.
6. **Booking Confirmation:** The system checks availability and either confirms the booking automatically or sends the request to the owner for approval.
7. **Payment:** The customer pays the required rental amount or deposit.
8. **Vehicle Handover:** The owner or authorized staff verifies documents and records the vehicle condition before handing it over.
9. **Active Booking:** The customer uses the vehicle during the agreed rental period.
10. **Vehicle Return:** The owner or authorized staff verifies return time, vehicle condition, fuel level, and mileage.
11. **Final Settlement:** Additional charges, outstanding payments, or refunds are settled.
12. **Review and Rating:** The customer submits feedback after completing the rental.

Cancellation, extension, dispute, no-show, late-return, and refund workflows should be designed as separate use cases.

---

## Booking Lifecycle

Bookings should use explicit statuses rather than loosely related boolean fields.

A proposed booking lifecycle:

```text
REQUESTED
   |
   +----> REJECTED
   |
   +----> EXPIRED
   |
   v
PENDING_OWNER_APPROVAL
   |
   +----> REJECTED
   |
   v
AWAITING_PAYMENT
   |
   +----> PAYMENT_FAILED / PAYMENT_EXPIRED
   |
   v
CONFIRMED
   |
   v
AWAITING_HANDOVER
   |
   v
ACTIVE
   |
   v
AWAITING_RETURN
   |
   v
RETURNED
   |
   v
AWAITING_SETTLEMENT
   |
   v
COMPLETED
```

The `PENDING_OWNER_APPROVAL` stage is applicable only to approval-based listings.

Cancellation and refund statuses should be designed alongside the cancellation policy.

Important business rules:

- A pending request is not a confirmed reservation.
- Vehicle availability must be checked on the server when a request is created and again when it is confirmed.
- Overlapping confirmed bookings must not be allowed for the same vehicle.
- Payment, handover, active rental, return, and settlement are separate stages.
- Every important status transition should record who performed it and when.
- Payment callbacks must not silently create incorrect booking states.
- Only authorized users should be able to trigger specific status transitions.

---

# Architecture

## Architectural Approach

SAWARI follows **Clean Architecture with feature-first organization**.

Clean Architecture separates business rules from presentation frameworks, databases, APIs, payment providers, notification services, and other implementation details.

```text
                 Presentation
                      |
                      v
                    Domain
                      ^
                      |
                     Data
```

The main responsibilities are:

- **Presentation:** Displays information and handles user interactions. It communicates with the domain layer through use cases and repository abstractions.
- **Domain:** Contains business entities, rules, use cases, and repository contracts. It must not depend on Flutter, web frameworks, HTTP clients, databases, or external services.
- **Data:** Implements repository contracts and handles APIs, persistence, file storage, and external integrations.

The domain layer must not import from presentation or data.

---

## Repository Structure

The following is a proposed monorepo structure for a Flutter mobile application, web administration panel, and backend API.

The exact web and backend frameworks have not yet been specified, so their internal structures are illustrative.

```text
sawari/
│
├── apps/
│   │
│   ├── mobile/                         # Flutter customer and owner app
│   │   ├── android/
│   │   ├── ios/
│   │   ├── assets/
│   │   │   ├── images/
│   │   │   ├── icons/
│   │   │   └── fonts/
│   │   │
│   │   ├── lib/
│   │   │   ├── app/
│   │   │   │   ├── app.dart
│   │   │   │   ├── router/
│   │   │   │   ├── theme/
│   │   │   │   └── localization/
│   │   │   │
│   │   │   ├── core/
│   │   │   │   ├── constants/
│   │   │   │   ├── errors/
│   │   │   │   ├── network/
│   │   │   │   ├── storage/
│   │   │   │   ├── permissions/
│   │   │   │   ├── notifications/
│   │   │   │   ├── date_time/
│   │   │   │   ├── dependency_injection/
│   │   │   │   ├── utils/
│   │   │   │   └── widgets/
│   │   │   │
│   │   │   ├── features/
│   │   │   │   ├── authentication/
│   │   │   │   ├── profile/
│   │   │   │   ├── vehicle_search/
│   │   │   │   ├── vehicle_listings/
│   │   │   │   ├── vehicle_details/
│   │   │   │   ├── owner_dashboard/
│   │   │   │   ├── availability/
│   │   │   │   ├── booking/
│   │   │   │   ├── documents/
│   │   │   │   ├── payments/
│   │   │   │   ├── handover/
│   │   │   │   ├── active_rental/
│   │   │   │   ├── vehicle_return/
│   │   │   │   ├── reviews/
│   │   │   │   ├── notifications/
│   │   │   │   └── announcements/
│   │   │   │
│   │   │   └── main.dart
│   │   │
│   │   ├── test/
│   │   └── pubspec.yaml
│   │
│   ├── admin_web/                      # Admin and Super Admin dashboard
│   │   ├── src/
│   │   │   ├── app/
│   │   │   ├── components/
│   │   │   ├── features/
│   │   │   │   ├── authentication/
│   │   │   │   ├── dashboard/
│   │   │   │   ├── users/
│   │   │   │   ├── owners/
│   │   │   │   ├── vehicle_listings/
│   │   │   │   ├── bookings/
│   │   │   │   ├── payments/
│   │   │   │   ├── reviews/
│   │   │   │   ├── announcements/
│   │   │   │   └── settings/
│   │   │   ├── services/
│   │   │   └── main.*
│   │   │
│   │   └── tests/
│   │
│   └── api/                            # Backend application
│       ├── src/
│       │   ├── config/
│       │   ├── common/
│       │   ├── modules/
│       │   │   ├── authentication/
│       │   │   ├── users/
│       │   │   ├── owners/
│       │   │   ├── vehicles/
│       │   │   ├── listings/
│       │   │   ├── availability/
│       │   │   ├── bookings/
│       │   │   ├── documents/
│       │   │   ├── payments/
│       │   │   ├── handover/
│       │   │   ├── returns/
│       │   │   ├── reviews/
│       │   │   ├── notifications/
│       │   │   └── administration/
│       │   │
│       │   ├── infrastructure/
│       │   └── main.*
│       │
│       └── tests/
│
├── docs/
│   ├── architecture/
│   ├── api/
│   ├── database/
│   ├── workflows/
│   ├── security/
│   └── decisions/
│
├── scripts/
├── .gitignore
└── README.md
```

### Flutter Feature Structure Example

Each substantial Flutter feature should contain its own data, domain, and presentation layers.

For example, the booking feature:

```text
features/
└── booking/
    │
    ├── data/
    │   ├── datasources/
    │   │   ├── booking_remote_data_source.dart
    │   │   └── booking_local_data_source.dart
    │   ├── models/
    │   │   └── booking_model.dart
    │   └── repositories/
    │       └── booking_repository_impl.dart
    │
    ├── domain/
    │   ├── entities/
    │   │   └── booking.dart
    │   ├── repositories/
    │   │   └── booking_repository.dart
    │   └── usecases/
    │       ├── create_booking_request.dart
    │       ├── get_booking_details.dart
    │       ├── cancel_booking.dart
    │       └── confirm_booking.dart
    │
    └── presentation/
        ├── pages/
        ├── widgets/
        ├── providers/
        └── state/
```

Not every feature needs every folder. The structure should reflect actual feature complexity rather than creating unnecessary abstractions.

---

## Clean Architecture Layers

### Presentation Layer

Responsible for displaying information and handling user interactions.

Examples:

- Vehicle search forms and filters.
- Vehicle listing cards.
- Vehicle detail screens.
- Booking request forms.
- Booking status screens.
- Owner dashboard and listing management.
- Payment interfaces.
- Handover and return screens.
- UI state management and input validation.

The presentation layer should not contain pricing rules, availability decisions, or direct database operations.

### Domain Layer

Contains the core business rules of SAWARI.

Possible entities:

- `User`
- `CustomerProfile`
- `OwnerProfile`
- `Vehicle`
- `VehicleListing`
- `VehicleAvailability`
- `Booking`
- `BookingRequest`
- `RentalPolicy`
- `PriceBreakdown`
- `Payment`
- `Document`
- `HandoverRecord`
- `ReturnRecord`
- `Review`

Possible use cases:

- `SearchAvailableVehicles`
- `GetVehicleDetails`
- `CreateBookingRequest`
- `CheckVehicleAvailability`
- `ApproveBooking`
- `RejectBooking`
- `CalculateRentalPrice`
- `InitiatePayment`
- `VerifyPayment`
- `RecordVehicleHandover`
- `StartRental`
- `RecordVehicleReturn`
- `CalculateFinalSettlement`
- `CompleteBooking`
- `SubmitReview`

Domain rules should be independently testable without running the Flutter application, web dashboard, or backend server.

### Data Layer

Responsible for retrieving, storing, and translating data.

Examples:

- Remote API data sources.
- Local caching.
- Request and response models (DTOs).
- Mapping API models to domain entities.
- Repository implementations.
- Secure document upload and retrieval.
- Payment-provider integrations through backend APIs.
- Notification-provider integrations through backend APIs.

The mobile client should not independently decide whether a booking is available or whether a payment is valid. These decisions must be authoritative on the backend.

---

## Core Domain Concepts

The following concepts are a starting point for database and API design, not a finalized schema.

| Concept | Purpose |
|---|---|
| User | Authentication identity and account status. |
| Customer Profile | Customer-specific information required for renting. |
| Owner Profile | Vehicle-owner information and verification status. |
| Vehicle | Physical vehicle and its identifying information. |
| Vehicle Listing | Public rental description, photos, pricing, policies, and listing status. |
| Availability | Dates and times when a vehicle can or cannot be booked. |
| Booking | Reservation details, rental period, parties, locations, and lifecycle status. |
| Booking Service | Optional service selected as part of a booking. |
| Document | Uploaded document metadata and secure storage reference. |
| Payment | Payment attempt, transaction reference, amount, and status. |
| Handover Record | Vehicle condition and verification details before rental. |
| Return Record | Vehicle condition and usage details after rental. |
| Settlement | Final charges, outstanding amounts, and refund information. |
| Review | Customer feedback associated with an eligible completed booking. |
| Notification | User-facing event and delivery status. |

A vehicle and a vehicle listing should be separate concepts.

The vehicle represents the physical asset, while the listing represents the owner's offer to rent that vehicle under particular terms.

This separation allows owners to temporarily unpublish a vehicle, modify rental terms, or update availability without treating the physical vehicle as a new asset.

---

## Security and Privacy

SAWARI handles personal information, identity documents, booking records, and payment-related data. Security must be considered from the beginning.

- Enforce authentication and authorization on the backend.
- Apply role-based access control for customers, owners, Admins, and Super Admins.
- Allow users to access only their own records and explicitly authorized information.
- Store uploaded documents in private storage.
- Avoid permanent public URLs for sensitive documents.
- Use short-lived authorized links or authenticated document delivery.
- Validate uploaded file types, sizes, and permissions.
- Verify payment callbacks and webhooks on the backend.
- Avoid storing sensitive payment-card details.
- Prevent overlapping confirmed bookings through server-side concurrency-safe validation.
- Maintain audit records for important actions.
- Use HTTPS for network communication.
- Protect credentials, tokens, and environment secrets.
- Avoid logging identity document contents or unnecessary personal information.
- Define data retention, deletion, cancellation, refund, and dispute policies.

Hiding a button in the frontend is not authorization. Sensitive actions must always be validated by the backend.

---

## Nepal-Specific Considerations

### Bikram Sambat (BS) Date Support

Rental dates and other date-sensitive workflows may require Bikram Sambat support.

Date handling should remain consistent across the mobile application, backend, and administration panel.

Important considerations:

- Define which dates are entered and displayed in BS or Gregorian format.
- Establish a canonical date representation for storage and calculations.
- Centralize BS/Gregorian conversion.
- Handle time zones consistently.
- Calculate rental duration and late-return periods correctly.

A formatted BS date string should not be the only source of truth for date calculations. Store a canonical date/time representation and convert it for display and input when required.

### Location-Based Rental Services

Search and booking should account for pickup and drop-off locations.

The following details need to be defined:

- Supported geographic coverage.
- Location selection method.
- Map provider.
- Pickup and drop-off distance restrictions.
- Delivery options.
- Location-based fees, if applicable.

---

## Development Principles

1. **Feature-first organization:** Keep related code together by feature.
2. **Dependency direction:** Domain must not depend on data or presentation.
3. **Business rules outside the UI:** Pricing, availability, and booking transitions must be independently testable.
4. **Backend authority:** The backend is the source of truth for booking status, availability, permissions, and payment verification.
5. **Concurrency safety:** Prevent double-booking when multiple customers request the same vehicle and dates.
6. **Explicit state transitions:** Model booking, payment, handover, return, and settlement statuses clearly.
7. **Secure document handling:** Treat identity and vehicle documents as private data.
8. **Traceability:** Record important changes and the responsible actor.
9. **Consistent date handling:** Centralize BS/Gregorian conversion and time-zone rules.
10. **Reliable UI states:** Handle loading, empty, error, offline, and permission-denied states.
11. **Test critical business behavior:** Prioritize availability, pricing, authorization, booking transitions, and payment verification.
12. **Avoid premature abstraction:** Add layers and packages only when they serve a real responsibility.
13. **Document decisions:** Record important architectural and product decisions in `docs/decisions/`.

---

## Implementation Roadmap

Suggested implementation sequence:

- [ ] Confirm MVP scope and supported vehicle categories.
- [ ] Define supported locations and rental policies.
- [ ] Finalize user roles and permission matrix.
- [ ] Define owner verification requirements.
- [ ] Define cancellation, refund, deposit, extension, and dispute policies.
- [ ] Finalize technology stack and repository setup.
- [ ] Design domain entities and database schema.
- [ ] Define API contracts and booking lifecycle.
- [ ] Implement authentication and user profiles.
- [ ] Implement vehicle creation and listing management.
- [ ] Implement vehicle search, filters, and availability.
- [ ] Implement vehicle details and pricing breakdown.
- [ ] Implement booking requests and owner approval.
- [ ] Implement payment and deposit integration.
- [ ] Implement document submission and verification.
- [ ] Implement vehicle handover and active rental workflows.
- [ ] Implement vehicle return and final settlement.
- [ ] Implement notifications and reminders.
- [ ] Implement ratings, reviews, and moderation.
- [ ] Implement Admin and Super Admin dashboards.
- [ ] Add automated tests, security checks, and deployment workflows.

---

## Contributing

Contributions should follow the established feature structure and coding conventions.

Before submitting a change:

- Keep changes focused on one feature or concern.
- Follow Clean Architecture dependency rules.
- Add or update tests for important business rules.
- Test booking status transitions and availability edge cases.
- Handle loading, empty, error, and permission-denied states.
- Do not commit secrets, real identity documents, or private customer data.
- Update documentation when behavior, setup, or architecture changes.

---
