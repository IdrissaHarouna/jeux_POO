require 'bundler'
Bundler.require

require_relative 'lib/game'
require_relative 'lib/player'

# Message d'accueil
puts "------------------------------------------------"
puts "| Bienvenue sur 'ILS VEULENT TOUS MA POO' !    |"
puts "| Le but du jeu est d'être le dernier survivant ! |"
puts "------------------------------------------------"

# Création du joueur humain
puts "Quel est ton prénom ?"
print "> "
user = HumanPlayer.new(gets.chomp)

# Création des ennemis
player1 = Player.new("Josiane")
player2 = Player.new("José")
enemies = [player1, player2]

# Boucle du combat
while user.life_points > 0 && (player1.life_points > 0 || player2.life_points > 0)
  puts "\n#{user.show_state}"
  puts "\nQuelle action veux-tu effectuer ?"
  puts "a - chercher une meilleure arme"
  puts "s - chercher à se soigner"
  puts "\nattaquer un joueur en vue :"
  print "0 - "; player1.show_state
  print "1 - "; player2.show_state

  print "\n> "
  choice = gets.chomp

  case choice
  when "a"
    user.search_weapon
  when "s"
    user.search_health_pack
  when "0"
    user.attacks(player1) if player1.life_points > 0
  when "1"
    user.attacks(player2) if player2.life_points > 0
  else
    puts "Commande inconnue, tu perds ton tour..."
  end

  # Riposte des ennemis
  puts "\nLes autres joueurs t'attaquent !" if enemies.any? { |e| e.life_points > 0 }
  enemies.each do |enemy|
    enemy.attacks(user) if enemy.life_points > 0
  end
end

# Fin du jeu
puts "\nLa partie est finie"
if user.life_points > 0
  puts "BRAVO ! TU AS GAGNE !"
else
  puts "Loser ! Tu as perdu !"
end
