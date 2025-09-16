class HomeController < ApplicationController
  def index
    if session[:tournament_completed] && session[:tournament_teams].present?
      @tournament_results = get_tournament_results
      @standings = calculate_league_standings(@tournament_results)
    end
  end

  def get_teams
    teams = get_8_teams
    session[:tournament_teams] = teams.map(&:id)
    session[:tournament_completed] = false
    redirect_to root_path
  end

  def start_tournament
    return redirect_to(root_path) unless session[:tournament_teams].present?
    
    teams = Team.where(id: session[:tournament_teams]).to_a
    session[:tournament_completed] = true
    session[:tournament_seed] = Random.new_seed
    redirect_to root_path
  end

  def reset_tournament
    session[:tournament_teams] = nil
    session[:tournament_completed] = false
    session[:tournament_seed] = nil
    redirect_to root_path
  end
  
  private

  def get_8_teams
    teams = Team.order("RANDOM()").limit(8).to_a
    if teams.length < 8
      Team.create_random(8 - teams.length)
      teams = Team.order("RANDOM()").limit(8).to_a
    end
    teams
  end

  def get_tournament_results
    return nil unless session[:tournament_teams].present? && session[:tournament_seed]
    teams = Team.where(id: session[:tournament_teams]).to_a
    Random.srand(session[:tournament_seed])
    generate_simple_league(teams)
  end

  def generate_simple_league(teams)
    results = []
    teams.combination(2).each do |team1, team2|
      results << {
        team1: team1,
        team2: team2,
        team1_score: rand(6),
        team2_score: rand(6)
      }
    end
    results
  end

  def calculate_league_standings(results)
    standings = {}
    
    results.each do |match|
      [match[:team1], match[:team2]].each do |team|
        standings[team.id] ||= {
          team: team, points: 0, wins: 0, draws: 0, losses: 0, kills: 0, deaths: 0
        }
      end
    end

    results.each do |match|
      team1_id, team2_id = match[:team1].id, match[:team2].id
      score1, score2 = match[:team1_score], match[:team2_score]
      
      standings[team1_id][:kills] += score1
      standings[team1_id][:deaths] += score2
      standings[team2_id][:kills] += score2
      standings[team2_id][:deaths] += score1

      if score1 > score2
        standings[team1_id][:points] += 3
        standings[team1_id][:wins] += 1
        standings[team2_id][:losses] += 1
      elsif score2 > score1
        standings[team2_id][:points] += 3
        standings[team2_id][:wins] += 1
        standings[team1_id][:losses] += 1
      else
        standings[team1_id][:points] += 1
        standings[team1_id][:draws] += 1
        standings[team2_id][:points] += 1
        standings[team2_id][:draws] += 1
      end
    end
    
    standings.values.sort_by do |stats|
      kill_diff = stats[:kills] - stats[:deaths]
      [-stats[:points], -kill_diff, -stats[:kills]]
    end
  end
end