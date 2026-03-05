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
  { name: "Red Heat",                division: "4A" },
  { name: "Hump Day",                division: "4A" },
  { name: "Fambam",                  division: "4B" },
  { name: "Beauty And The Beach",    division: "4B" },
  { name: "Spiker No Spiking",       division: "4B" },
  { name: "Yilldonun",               division: "4B" },
  { name: "Missing One",             division: "4A" },
  { name: "Aces",                    division: "4A" },
  { name: "Ace Ace Baby",            division: "4B" },
  { name: "Sandy Cracks",            division: "4B" },
  { name: "Level Up",                division: "4C" },
  { name: "Volley Crue",             division: "4C" },
  { name: "Rookies N Relics",        division: "4C" },
  { name: "19 (new Team)",           division: "4C" },
  { name: "Just The Tip",            division: "4A" },
  { name: "Jetts Benched",           division: "4A" },
  { name: "Block It Like It's Hot",  division: "4B" },
  { name: "Underdogs",               division: "4B" },
  { name: "Gettin Diggy Wid It",     division: "4C" },
  { name: "Great Sets",              division: "4C" },
  { name: "Beached Bros",            division: "4A" },
  { name: "Old Dig Pics",            division: "4A" },
  { name: "Teen Titans",             division: "4C" },
  { name: "Sandies",                 division: "4C" },
  { name: "The Rocks",               division: "4B" },
  { name: "Hammer Time",             division: "4B" },
]

fake_names = [
  "Liam Carter", "Olivia Brooks", "Noah Bennett", "Emma Sullivan",
  "Aiden Foster", "Sophia Reed", "Jackson Hayes", "Isabella Morgan",
  "Lucas Perry", "Mia Coleman", "Ethan Griffin", "Charlotte Rivera",
  "Mason Powell", "Amelia Jenkins", "Logan Hughes", "Harper Russell",
  "Caleb Simmons", "Evelyn Price", "James Butler", "Abigail Torres",
  "Benjamin Wood", "Ella Patterson", "Elijah Ross", "Scarlett Bailey",
  "Henry Long", "Grace Howard", "Alexander Ward", "Chloe Sanders",
  "Sebastian Bell", "Zoey Bryant", "Jack Murphy", "Lily Ramirez",
  "Daniel James", "Hannah Watson", "Owen Scott", "Aria Cook",
  "Ryan Peterson", "Nora Kelly", "Nathan Evans", "Layla Stewart",
  "David Mitchell", "Penelope Morris", "Joseph Rogers", "Riley Cooper",
  "Samuel Richardson", "Aubrey Cox", "Andrew Green", "Brooklyn Diaz",
  "Dylan Adams", "Leah Nelson", "Christopher Hall", "Savannah Baker",
  "Joshua Hill", "Audrey Flores", "Wyatt Lee", "Claire Young",
  "Gabriel King", "Bella Wright", "Julian Lopez", "Hannah Allen",
  "Isaac Rodriguez", "Eleanor Walker", "Hunter Turner", "Ellie Phillips",
  "Anthony Campbell", "Madison Roberts", "Jonathan Parker", "Addison White",
  "Dominic Edwards", "Victoria Jackson", "Evan Martinez", "Hazel Thompson",
  "Aaron Harris", "Natalie Clark", "Carson Lewis", "Stella Robinson",
  "Levi Moore", "Aurora Taylor", "Nicholas Brown", "Paisley Wilson",
  "Colton Anderson", "Genesis Thomas", "Jaxon Davis", "Skylar Martin",
  "Landon Garcia", "Autumn Hernandez", "Christian Martinez", "Peyton Moore",
  "Weston Gonzalez", "Piper White", "Brayden Smith", "Elena Johnson",
  "Grayson Williams", "Madeline Jones", "Nolan Miller", "Lydia Davis",
  "Cooper Wilson", "Clara Garcia", "Ezra Anderson", "Violet Taylor",
  "Micah Thomas", "Naomi Jackson", "Roman White", "Camille Harris",
  "Ryder Lewis", "Ruby Robinson"
]

team_data.each_with_index do |t, i|
  division = Division.find_or_create_by!(name: t[:division])
  team = Team.find_or_create_by!(name: t[:name]) do |rec|
    rec.division = division
  end

  4.times do |j|
    contact = Contact.find_or_create_by!(name: fake_names[i * 4 + j])
    Player.find_or_create_by!(team: team, contact: contact)
  end
end