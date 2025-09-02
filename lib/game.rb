class Game
  # Version 1.0 : vide
end

class Game
  attr_accessor :human_player, :players_left, :enemies_in_sight

  def initialize(name)
    @human_player = HumanPlayer.new(name)
    @players_left = 10
    @enemies_in_sight = []
  end

  # Méthode pour tuer un joueur (le retirer de la vue)
  def kill_player(player)
    @enemies_in_sight.delete(player)
  end

  # Le jeu continue si le joueur humain est en vie et qu'il reste des joueurs
  def is_still_ongoing?
    @human_player.life_points > 0 && (@players_left > 0 || !@enemies_in_sight.empty?)
  end

  # Afficher l'état du joueur humain et le nombre d'ennemis
  def show_players
    puts "\n#{@human_player.show_state}"
    puts "Il reste #{@players_left} ennemis à éliminer et #{@enemies_in_sight.size} en vue"
  end

  # Afficher le menu des actions possibles
  def menu
    puts "\nQuelle action veux-tu effectuer ?"
    puts "a - chercher une meilleure arme"
    puts "s - chercher à se soigner"
    puts "\nattaquer un joueur en vue :"
    @enemies_in_sight.each_with_index do |enemy, index|
      print "#{index} - "; enemy.show_state
    end
  end

  # Traiter le choix de l'utilisateur
  def menu_choice(choice)
    case choice
    when "a" then @human_player.search_weapon
    when "s" then @human_player.search_health_pack
    else
      index = choice.to_i
      if @enemies_in_sight[index]
        @human_player.attacks(@enemies_in_sight[index])
        kill_player(@enemies_in_sight[index]) if @enemies_in_sight[index].life_points <= 0
        @players_left -= 1 if @players_left > 0
      else
        puts "Choix invalide !"
      end
    end
  end

  # Les ennemis attaquent le joueur humain
  def enemies_attack
    puts "\nLes ennemis attaquent !"
    @enemies_in_sight.each do |enemy|
      enemy.attacks(@human_player) if enemy.life_points > 0
    end
  end

  # Ajouter des ennemis en vue progressivement
  def new_players_in_sight
    if @players_left <= 0
      puts "Tous les joueurs sont déjà en vue"
      return
    end

    dice = rand(1..6)
    case dice
    when 1
      puts "Aucun nouvel ennemi n'arrive."
    when 2..4
      add_new_enemy(1)
    when 5..6
      add_new_enemy(2)
    end
  end

  def add_new_enemy(n)
    n.times do
      if @players_left > 0
        new_enemy = Player.new("joueur_#{rand(1000..9999)}")
        @enemies_in_sight << new_enemy
        @players_left -= 1
        puts "Un nouvel ennemi arrive : #{new_enemy.name} !"
      end
    end
  end

  # Fin du jeu
  def end
    puts "\nLa partie est finie"
    if @human_player.life_points > 0
      puts "BRAVO ! TU AS GAGNE !"
    else
      puts "Loser ! Tu as perdu !"
    end
  end
end
