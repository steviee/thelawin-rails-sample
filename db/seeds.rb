# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# This adds some base data

Address.delete_all
Company.delete_all
Invoice.delete_all
InvoiceItem.delete_all

company_address = Address.create!(name: "Acme GmbH", street: "Hauptstraße 7", city: "Berlin", postal_code: "10115", country_code: "de")
buyer_address = Address.create!(name: "Customer AG", street: "Kundenweg 42", city: "München", postal_code: "80331", country_code: "de")

Company.create!(name: "Acme GmbH",
  address_id: company_address.id,
  email: "billing@acme.de",
  phone: "+49 30 12345678",
  vat_id: "DE123456789",
  sepa_iban: "DE89 3704 0044 0532 0130 00",
  sepa_bic: "COBADEFFXXX")

invoice = Invoice.create!(
  invoice_id: "2026-001",
  date_due: 2.weeks.from_now,
  currency: "EUR",
  description: "Project Alpha Retainer Q1",
  seller_address_id: company_address.id,
  recipient_address_id: buyer_address.id,
  terms: "Zahlbar netto 14 Tage.",
  status_payed: false,
  status_sent: false
)

InvoiceItem.create!(
  order_no: 1,
  invoice_id: invoice.id,
  item_id: "CNS",
  item_description_short: "Consulting Services",
  item_description: "Consulting Services, Software development and organizational feedback.",
  unit: "HRS",
  unit_price: 150.00,
  vat_rate: 19.0,
  item_count: 160*3
)
