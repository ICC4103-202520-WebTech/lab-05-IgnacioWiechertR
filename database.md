**ROOM MANAGEMENT**
+ As a *hotel staff*, I want to *manage rooms with their specifications* so that *I can maintain an up-to-date room list*
- As a *potential guest*, I want to *know the room availability* so that *I can plan ahead and reserve*

**GUEST REGISTRATION**
+ As a *hotel staff*, I want to *register guests* so that *I have the information of the person responsible for payment*
- As a *potential guest*, I want to *register* so that *I can receive confirmations of my reservations*

**RESERVATION CREATION AND ROOM ASIGNMENT**
+ As a *hotel staff*, I want to *provide a room reservation system to future guests* so that *overlapping bookings are avoided*
- As a *registered guest*, I want to *reserve a room* so that *I can choose the type of room that best fits my needs*

**SERVICE CONSUMPTION TRACKING**
+ As a *hotel staff*, I want to *record additional services consumed by the guest* so that *I can calculate the final invoice*
- As a *guest*, I want to *know the additional services I consumed* so that *I know how much I will have to pay in total*

**CHECK-IN AND CHECK-OUT**
+ As a *hotel staff*, I want to *perform check-in and check-out* so that *I can organize the rooms*  
- As a *guest*, I want to *check-in and check out* so that *I have a record of my stay and billed accordingly*

**INVOICE GENERATION**
+ As a *hotel staff*, I want to *keep a record of all invoices* so that *I can maintain financial and accounting control*
- As a *guest*, I want *the invoice to show a breakdown between room nights, services consumed, VAT, and total* so that *I can verify everything is correct*


//RELATIONAL MODEL
Room(**number**, room_type, price, status)
Guest(first_name, last_name, email, phone, **document_id**)
Reservation(**code**, *guest_id*, *room_number*, check_in, check_out, status, adults, children)
Service(**name**, price, is_active)
ServiceUsage(*reservation_code*, *service_name*, quantity, used_at)
Invoice(*reservation_code*, nights_subtotal, services_subtotal, tax, total, issued_at, status)