# 2D Adventure Game #
### CIDS 484 Senior Capstone 2026 ###
#### Mara Riley ####

<br>

### Project Overview ###

This project is a 2D pixel art styled adventure game, similar to the old Legend of Zelda games. The game has three areas where the player can defeat enemies, pick up items,
unlock a treasure chest, and more. The project was made entirely in Godot using GDScript. All game assets used in this project are from various users on 
<a href="https://itch.io/">itch.io</a> and will be credited with links to their respective pages at the end of this README file.
<br><br>

### Main Project Features ###

- Player Character -- A character that the player can move around and use to interact with different parts of the game. The player character can
  damage enemies and open a treasure chest. The character also has collision which prevents them from walking through certain areas of the map.
- Loading Zones -- There are three areas that the player can explore. Each one is connected via a loading zone box that activates once the character
  touches it. A very simple fade-to-black animation plays while the next area loads.
- Enemies -- Enemies in this game can damage the player. Each time the player bumps into an enemy, they lose some HP (hit points). The enemies have a very simple
  wander AI that chooses a random direction to walk in for a random amount of time. Upon defeat, these enemies will drop some items that the player can collect.
- Pause Menu with Inventory -- The pause menu stops all background functions as long as the menu is up (enemies stop wandering, animations pause, etc.) and contains a simple inventory
  system that keeps track of all of the items that the player has picked up. Certain items can also be used from the pause menu. For example, you can eat a fruit to increase
  your hp.
<br>

### Milestone 1 ###
Made the character and included idle, walking, and attacking animations. Also added a collision box so that they don't walk through certain objects. Also added a simple environment
in which the character can walk around in. In this environment, there are trees and bushes. These bushes can be destroyed when the character attacks them.
<br>
 Milestone 1 Video:
<br><br>

### Milestone 2 ###
Added an enemy that can damage the player and can also be defeated by the player. Upon defeat, the enemy will drop an item or two. Enemies have their own idle and walk animations, as well
as a simple wander AI where they will walk in a random direction for a short while.
<br>
 Milestone 2 Video:
<br><br>

### Milestone 3 ###
Added more areas to explore as well as loading zones that transfer the player from one area to the next. Also added a treasure chest that can be unlocked with a key. This key is dropped by
one of the enemies.
<br>
 Milestone 3 Video:
<br><br>


Final presentation video:

### Credits for game assets ###
Water, grass, dirt, and items from <a href="https://cupnooble.itch.io/sprout-lands-asset-pack"> Cup Nooble</a> <br>
Player character and enemies from <a href="https://zerie.itch.io/tiny-rpg-character-asset-pack"> Zerie </a> <br>
Treasure chest and menu UI from <a href="https://michaelgames.itch.io/2d-action-adventure-rpg-assets">Michael Games</a> <br>






