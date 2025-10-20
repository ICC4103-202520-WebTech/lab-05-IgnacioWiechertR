# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

Invoice.delete_all
ServiceUsage.delete_all
Service.delete_all
Reservation.delete_all
Guest.delete_all
Room.delete_all

room1 = Room.create!(number: "101", room_type: 0, price: 50000, status: 0)
room2 = Room.create!(number: "102", room_type: 1, price: 75000, status: 1)
room3 = Room.create!(number: "103", room_type: 2, price: 120000, status: 0)

guest1 = Guest.create!(first_name: "Ignacio", last_name: "Wiechert", email: "iwiechert@miuandes.cl", phone: "935741722", document_id: "21030272-7")
guest2 = Guest.create!(first_name: "Olivia", last_name: "Salinas", email: "oliviasaleg2@gmail.com", phone: "972106501", document_id: "21182898-6")

reservation1 = Reservation.create!(code: "R00001", guest: guest1, room: room1, check_in: Date.today, check_out: Date.today + 1, status: 0, adults: 1, children: 2)
reservation2 = Reservation.create!(code: "R00002", guest: guest2, room: room3, check_in: Date.today - 7, check_out: Date.today, status: 0, adults: 4, children: 0)

service1 = Service.create!(name: "SPA", price: 500000, is_active: true)
service2 = Service.create!(name: "Laundry", price: 1500, is_active: true)
service3 = Service.create!(name: "Pool", price: 3000, is_active: false)

usage1 = ServiceUsage.create!(reservation: reservation1, service: service1, quantity: 2, used_at: DateTime.now, note: "Full SPA")
usage2 = ServiceUsage.create!(reservation: reservation1, service: service2, quantity: 1, used_at: DateTime.now, note: "Laundry service")


nights = reservation1.room.price * (reservation1.check_out - reservation1.check_in).to_i
services = service1.price * usage1.quantity +  service2.price * usage2.quantity
tax = [nights, services].sum * 0.15
total = [nights, services].sum + tax

Invoice.create!(reservation: reservation1, nights_subtotal: nights, services_subtotal: services, tax: tax, total: total, issued_at: DateTime.now, status: 1)

#se puede hacer directo o con funciones, investigar como se haria con los create (automatico)
Invoice.create!(reservation: reservation2, nights_subtotal: 225000, services_subtotal: 0, tax: 42750, total: 267750, issued_at: DateTime.now, status: 0)