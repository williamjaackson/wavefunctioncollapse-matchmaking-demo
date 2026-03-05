class FixturesController < ApplicationController
  def index
    @fixtures = Fixture.all
  end

  def show
    @fixture = Fixture.find(params[:id])
  end

  def create
    CreateFixtureService.new(Date.today).call()
    redirect_to fixtures_path(), notice: "Created Fixture!"
  end
end
