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
  "Red Heat", "Hump Day", "Fambam", "Beauty And The Beach",
  "Spiker No Spiking", "Yilldonun", "Missing One", "Aces",
  "Ace Ace Baby", "Sandy Cracks", "Level Up", "Volley Crue",
  "Rookies N Relics", "19 (new Team)", "Just The Tip", "Jetts Benched",
  "Block It Like It's Hot", "Underdogs", "Gettin Diggy Wid It", "Great Sets",
  "Beached Bros", "Old Dig Pics", "Teen Titans", "Sandies",
  "The Rocks", "Hammer Time"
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

name_pool = fake_names.shuffle

team_data.each_with_index do |team_name, i|
  team = Team.find_or_create_by!(name: team_name)

  4.times do |j|
    contact = Contact.find_or_create_by!(name: name_pool[i * 4 + j])
    Player.find_or_create_by!(team: team, contact: contact)
  end
end