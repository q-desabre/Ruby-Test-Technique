class Player < ApplicationRecord
  belongs_to :team, optional: true

  enum :role, { heal: 'heal', tank: 'tank', dps: 'dps' }

  validates :name, presence: true, length: { maximum: 100 }
  validates :role, presence: true
  validate :team_must_not_be_full, if: -> { team.present? }

  def self.create_random_for_team(team, count)
    created_players = []
    
    count.times do |i|
      role = ['heal', 'tank', 'dps'].sample
      player_number = Player.count + 1
      player_name = "Player #{player_number}"
      
      player = create!(
        name: player_name,
        role: role,
        team: team
      )
      
      created_players << player
    end
    
    created_players
  end

  private

  def team_must_not_be_full
    if team.full?
      errors.add(:team, "a déjà 11 joueurs maximum")
    end
  end
end
