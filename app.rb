require 'bundler'
Bundler.require

require_relative 'lib/game'
require_relative 'lib/player'

# Création des joueurs
player1 = Player.new("Josiane")
player2 = Player.new("José")

puts "\nVoici l'état de nos joueurs :"
player1.show_state
player2.show_state

# Combat
while player1.life_points > 0 && player2.life_points > 0
  puts "\nPassons à la phase d'attaque :"

  # Josiane attaque José
  player1.attacks(player2)

  # Si José est mort, on arrête tout
  break if player2.life_points <= 0

  # José attaque Josiane
  player2.attacks(player1)

  # Afficher l'état des joueurs après chaque round
  puts "\nVoici l'état de nos joueurs :"
  player1.show_state
  player2.show_state
end
