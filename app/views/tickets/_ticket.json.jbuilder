json.extract! ticket, :id, :ticket_status_id, :unit_id, :user_id, :ticket_type_id, :closed_at, :description, :created_at, :updated_at
json.url ticket_url(ticket, format: :json)
