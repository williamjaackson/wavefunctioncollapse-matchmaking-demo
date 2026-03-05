# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

team_data = [
  # { name: "FAKE TEAM (4A)",          division: "4A" },
  { name: "Red Heat",                division: "4A" },
  { name: "Hump Day",                division: "4A" },
  { name: "Aces",                    division: "4A" },
  { name: "Missing One",             division: "4A" },
  { name: "Just The Tip",            division: "4A" },
  { name: "Jetts Benched",           division: "4A" },
  { name: "Beached Bros",            division: "4A" },
  { name: "Old Dig Pics",            division: "4A" },
  { name: "Fambam",                  division: "4B" },
  { name: "Beauty And The Beach",    division: "4B" },
  { name: "Spiker No Spiking",       division: "4B" },
  { name: "Yilldonun",               division: "4B" },
  { name: "Ace Ace Baby",            division: "4B" },
  { name: "Sandy Cracks",            division: "4B" },
  { name: "Block It Like It's Hot",  division: "4B" },
  { name: "Underdogs",               division: "4B" },
  { name: "The Rocks",               division: "4B" },
  { name: "Hammer Time",             division: "4B" },
  # { name: "FAKE TEAM (4C)",           division: "4C" },
  { name: "Sandies",                 division: "4C" },
  { name: "Level Up",                division: "4C" },
  { name: "Volley Crue",             division: "4C" },
  { name: "Rookies N Relics",        division: "4C" },
  { name: "19 (new Team)",           division: "4C" },
  { name: "Gettin Diggy Wid It",     division: "4C" },
  { name: "Great Sets",              division: "4C" },
  { name: "Teen Titans",             division: "4C" }
]

[ "Court 1", "Court 2", "Court 3", "Court 4" ].each do |court|
  Court.find_or_create_by!(name: court)
end

[ "18:00", "18:40", "19:20", "20:00" ].each do |timeslot|
  Timeslot.find_or_create_by!(timeslot: timeslot + " +1000")
end

team_data.each_with_index do |t, i|
  division = Division.find_or_create_by!(name: t[:division])
  team = Team.find_or_create_by!(name: t[:name]) do |rec|
    rec.division = division
  end

  4.times do |j|
    contact = Contact.find_or_create_by!(name: Faker::Name.first_name + " " + Faker::Name.last_name)
    Player.find_or_create_by!(team: team, contact: contact)
  end
end
