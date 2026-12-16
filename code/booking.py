@app.post("/bookings", status_code=201)
def create_booking(booking: Booking) -> Booking:
    db.add(booking)
    return booking
