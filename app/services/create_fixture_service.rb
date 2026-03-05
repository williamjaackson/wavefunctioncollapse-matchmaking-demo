class CreateFixtureService
  Slot = Struct.new(:timeslot, :court, :possibilities, :match, keyword_init: true) do
    def collapsed?
      match.present?
    end

    def entropy
      possibilities.size
    end
  end

  Match = Struct.new(:team_a, :team_b, :division, keyword_init: true) do
    def teams
      [ team_a, team_b ]
    end

    def valid?(slot, slots)
      # return false if slot.court.name == "Court 1" && division.name != "4A"
      return false if teams.any? { |t| t.name == "Volley Crue" } && slot.timeslot.time != "18:00"
      true
    end
  end

  def initialize(date = Date.today)
    @date = date
  end

  def call
    fixture = Fixture.new(date: @date)

    matches = Division.all.flat_map do |division|
      teams = division.teams.to_a

      if teams.size.odd?
        fill_team = Team.find_or_create_by!(name: "Fill Team (#{division.name})", division: division)
        teams << fill_team
      end

      teams.combination(2).map do |team_a, team_b|
        Match.new(
          team_a: team_a,
          team_b: team_b,
          division: division
        )
      end
    end

    slots = Court.all.to_a.product(Timeslot.all.to_a).map do |court, timeslot|
      Slot.new(
        timeslot: timeslot,
        court: court,
        possibilities: matches.dup,
        match: nil
      )
    end

    slots.each do |slot|
      slot.possibilities.select! { |match| match.valid?(slot, slots) }
    end

    all_teams = matches.flat_map(&:teams).uniq
    placed_teams = []

    until placed_teams.uniq.size >= all_teams.size
      slot = slots.reject(&:collapsed?).min_by(&:entropy)

      raise "Contradiction: not all teams can be placed" if slot.possibilities.empty?

      chosen = slot.possibilities.sample

      slot.match = chosen
      slot.possibilities = [ chosen ]
      placed_teams.concat(chosen.teams)

      slots.reject(&:collapsed?).each do |other|
        other.possibilities.select! do |match|
          (match.teams & chosen.teams).none? && match.valid?(other, slots)
        end
      end
    end

    fixture.save!

    slots.select(&:collapsed?).sort_by { |s| [ s.timeslot.id, s.court.id ] }.each do |slot|
      fixture.pairings.create!(
        court: slot.court,
        timeslot: slot.timeslot,
        team_a: slot.match.team_a,
        team_b: slot.match.team_b
      )
    end

    fixture
  end
end
