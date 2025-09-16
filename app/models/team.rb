class Team < ApplicationRecord
    validates:name, presence: true, uniqueness: true, length: { maximum: 50 }
    validates:city, presence: true

    has_many :players, dependent: :nullify

    def full?
        players.count >= 11
    end

    def self.next_name
        n = Team.count
        letters = ""
        x = n
        while x >= 0
        letters = (65 + (x % 26)).chr + letters
        x = (x / 26) - 1
        end
        "Team #{letters}"
    end
    

    def self.create_random(count = 1)      
      cities = [
        "Paris", "London", "Berlin", "Madrid", "Rome", "Amsterdam",
        "Barcelona", "Munich", "Vienna", "Prague", "Warsaw", "Budapest",
        "Los Angeles", "New York", "Chicago", "Toronto", "Vancouver", "Miami",
        "Seoul", "Shanghai", "Beijing", "Tokyo", "Taipei", "Sydney"
      ]
      
      created_teams = []

      count.times do |i|
        team = create!(
          name: Team.next_name,
          city: cities.sample
        )
        Player.create_random_for_team(team, 11)
        created_teams << team
      end
      created_teams
    end
end
