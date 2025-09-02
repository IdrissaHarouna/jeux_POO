require 'bundler'
Bundler.require

require_relative 'lib/game'
require_relative 'lib/player'

puts "------------------------------------------------"
puts "| Bienvenue sur 'ILS VEULENT TOUS MA POO' !    |"
puts "| Le but du jeu est d'être le dernier survivant ! |"
puts "------------------------------------------------"

# Demande le nom du joueur humain
puts "Quel est ton prénom ?"
print "> "
name = gets.chomp
my_game = Game.new(name)

# Boucle principale du jeu
while my_game.is_still_ongoing?
  my_game.new_players_in_sight
  my_game.show_players
  my_game.menu
  print "\n> "
  choice = gets.chomp
  my_game.menu_choice(choice)
  my_game.enemies_attack
  puts "\n----------------------------------------"
  puts "Appuie sur Entrée pour continuer..."
  gets.chomp
end

my_game.end
