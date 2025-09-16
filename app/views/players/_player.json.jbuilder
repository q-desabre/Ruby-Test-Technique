json.extract! player, :id, :name, :role, :team_id, :created_at, :updated_at
json.url player_url(player, format: :json)
