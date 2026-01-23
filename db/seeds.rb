# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
puts "Seeding data..."


# Players
players = Player.create!([
  { name: "Prerna", player_id: 'P-001' },
  { name: "Aarav", player_id: 'P-002'},
  { name: "Neha", player_id: 'P-003' },
  { name: "Rohan", player_id: 'P-004' },
  { name: "Simran", player_id: 'P-005'}
])

puts "✅ Created #{players.count} players"

# Matches
# Completed match (with winner)
match1 = Match.create!(
  scheduled_at: 2.days.ago,
  winner: players[0] # Prerna
)
match1.players << [players[0], players[1]]

match2 = Match.create!(
  scheduled_at: 1.day.ago,
)
match2.players << [players[2], players[3]]

match3 = Match.create!(
  scheduled_at: 2.days.from_now,
)
match3.players << [players[1], players[4]]

puts "Seeding complete!"
