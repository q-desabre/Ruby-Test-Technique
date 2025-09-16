class PopulateController < ApplicationController
  def index
  end
  
  def create
    count = params[:count]&.to_i || 5
    
    
    begin
      created_teams = Team.create_random(count)
      total_players = created_teams.sum { |team| team.players.count }
      
      flash[:notice] = "Successfully created #{count} teams with #{total_players} players!"
      redirect_to populate_index_path
    rescue => e
      flash[:alert] = "Error creating teams: #{e.message}"
      redirect_to populate_index_path
    end
  end
  
  def destroy_all
    Player.destroy_all
    Team.destroy_all
    
    flash[:notice] = "All teams and players have been deleted!"
    redirect_to populate_index_path
  end
end
