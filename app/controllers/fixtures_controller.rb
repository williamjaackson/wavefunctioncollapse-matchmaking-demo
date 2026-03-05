class FixturesController < ApplicationController
  def index
    @fixtures = Fixture.all
  end

  def show
    @fixture = Fixture.find(params[:id])
  end

  def create
    CreateFixtureService.create_fixture(Division.all)
    redirect_to fixtures_path(), notice: "Created Fixture!"
  end
end