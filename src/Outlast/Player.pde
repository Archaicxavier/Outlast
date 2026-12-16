// brodden spendlove
class Player {
  // Member variables
  int x, y;
  float hp, maxHp;
  int  level, defence, mp, maxMp, attack, wisdom;
  char effect;
  PImage p1;
  ArrayList<String> moves;
  String hpLeft;

  // Constructor 
  Player(int x, int y) { // controls the players attacks, health ETC
    this.x = x;
    this.y = y;
    hp = 150;  // the hp the player has currently
    maxHp = 150; // max health the player has
    mp=20;
    maxMp=20; // Mana Points allows for magic attacks to be done
    attack=20; // the max damage that can be done at once
    wisdom=15; // Magic damage for the spells
    level = 1;
    defence = 15; 
    effect = ' ';
    p1 = loadImage("PlayerMan.png"); // Put the image  in here
    moves = new ArrayList<String>();
  }

  // Member methods
  void display() {
    image(p1, x, y);
    fill(0);
    text("HP:", 1730, 950);
    text(int(hp), 1785, 950);
    text("/", 1835, 950);
    text(int(maxHp), 1845, 950);
    text("MP:", 1740, 1000);
    text(mp, 1800, 1000);
    text("/", 1835, 1000);
    text(maxMp, 1848, 1000);
  }

  void attack() { 
  }

  void takeDamage() {
  }

  void heal() {
  }

  void levelUp() {
  }

  void isAlive() {
  }
}
