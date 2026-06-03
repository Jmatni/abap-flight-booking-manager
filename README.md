# ABAP Flight Booking Manager

ABAP Object-Oriented portfolio project for managing flight bookings using a custom database table, business validation, Open SQL and a selection screen interface.

## Features

- Create flight bookings
- Update booking status
- Display all bookings
- Validate ticket price
- Validate allowed booking statuses
- Prevent duplicate booking IDs
- Return business error messages from the service class

## Technical Concepts

- ABAP Objects
- Global Class
- Public and Private Methods
- Encapsulation
- Constants
- IMPORTING, EXPORTING and RETURNING parameters
- Transparent Database Table
- Open SQL
- Internal Tables
- Selection Screen
- Radio Buttons
- Text Symbols

## Main Objects

| Object | Type | Description |
|----------|----------|----------|
| `ZTB_BOOKINGS` | Transparent Table | Stores flight booking data |
| `ZCL_BOOKING_SERVICE` | Global Class | Handles validation, creation, update and query logic |
| `ZPRJ3_BOOKING_MANAGER` | Executable Report | User interface for creating, updating and listing bookings |

## Database Table: ZTB_BOOKINGS

Main fields:

| Field | Description |
|----------|----------|
| `BOOKING_ID` | Booking identifier |
| `CARRID` | Airline code |
| `CONNID` | Connection ID |
| `FLIGHT_DATE` | Flight date |
| `CUSTOMER_NAME` | Customer name |
| `BOOKING_STATUS` | Booking status |
| `TICKET_PRICE` | Ticket price |
| `CREATED_AT` | Creation timestamp |

## Allowed Booking Statuses

The project uses class constants to avoid hardcoded values:

- `gc_status_created` = `CREATED`
- `gc_status_paid` = `PAID`
- `gc_status_cancelled` = `CANCELLED`

## Service Class Methods

| Method | Visibility | Purpose |
|----------|----------|----------|
| `validate_booking` | Public | Validates ticket price and booking status |
| `create_booking` | Public | Creates a new booking after validation |
| `get_bookings` | Public | Returns all bookings |
| `update_booking_status` | Public | Updates the status of an existing booking |
| `booking_exists` | Private | Checks if a booking ID already exists |

## Text Symbols

This project uses semantic text symbol prefixes:

| Prefix | Meaning |
|----------|----------|
| `E` | Error messages |
| `S` | Success messages |
| `I` | Informational messages |
| `T` | Titles |

Examples:

- `E01`: Ticket price must be greater than zero
- `E02`: Booking status must be CREATED, PAID, or CANCELLED
- `E03`: Booking ID already exists
- `E05`: Error creating booking
- `E06`: Booking ID not found
- `E07`: Error updating booking status
- `S01`: Booking status updated successfully
- `S02`: Booking created successfully
- `I01`: No bookings found
- `T01`: Action
- `T02`: Current Bookings

## Project Structure

```text
abap-flight-booking-manager
│
├── README.md
├── zprj3_booking_manager.abap
└── zcl_booking_service.abap
```

## Learning Goal

This project was created to practice ABAP Object-Oriented Programming concepts, including encapsulation, business rule validation, method design, Open SQL operations and separation of concerns between the report layer and the service layer.

## Skills Demonstrated

- Object-Oriented ABAP Development
- Business Rule Validation
- CRUD Operations (Create, Read, Update)
- Open SQL
- Internal Table Processing
- Service Class Design
- Encapsulation
- Clean Code Organization
- Selection Screen Design
- Error Handling and User Feedback

## Future Improvements

- Add project screenshots
- Implement booking deletion
- Add ALV Grid display
- Implement search filters
- Improve selection-screen usability
- Add automated test scenarios

## Author

José Henrique Matni

SAP ABAP Developer (Career Transition)