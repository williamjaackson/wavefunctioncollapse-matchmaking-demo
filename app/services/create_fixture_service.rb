class CreateFixtureService
  def self.create_fixture(divisions)
    fixture = Fixture.create(date: Date.today)

    divisions.each do |division|
      teams = division.teams.shuffle
      teams.each_with_index do |team,index|
        Pairing.create(fixture: fixture, team_a: team, team_b: teams[index+1]) if index.even?
      end
    end
    
    puts "Count:", fixture.pairings.count

    fixture
  end
end