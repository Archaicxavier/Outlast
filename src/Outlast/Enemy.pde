// Aristotle Stokes
class Enemy {
  // Member Variables
  int defense, magDef, expReward, x, y, chosenMove,damage, attackTextTime, attackTextDuration;
  float hp, maxHp, firedef, waterdef, lightningdef, icedef;
  String attackText = "",name;
  PImage enemyImage;
  Move bite, scratch, punch, burn;
  Move[] moves;

  // Constructor
  Enemy(int x, int y, int defense, int magDef, float firedef, float waterdef, float lightningdef, float icedef, String name, String imageName) {
    this.x = x;
    this.y = y;
    this.hp = 100.9;
    this.maxHp = 100.9;
    this.defense = defense;
    this.magDef=magDef;
    this.firedef=firedef;
    this.waterdef=waterdef;
    this.lightningdef=lightningdef;
    this.icedef=icedef;
    this.expReward = expReward;
    this.damage = 0;
    this.name = name;
    attackTextDuration = 1000;
    enemyImage = loadImage(imageName);
    bite = new Move(0, 0, "Bite", "", true);
    scratch = new Move(0, 0, "Scratch", "", true);
    punch = new Move(0, 0, "Punch", "", true);
    burn = new Move(0, 0, "Burn", "", false);

    moves = new Move [] {bite, scratch, punch, burn};
  }
  // Member Methods
  void display() {
    strokeWeight(0);
    fill(0, 0, 200);
    image(enemyImage, x, y);
    fill(25);
    rect(x,y-50,400,40,15);
    fill(180,10,10);
    rect(x,y-50,hp/maxHp * 400,40,15);
  }

  void takeDamage() {
  }

  boolean isAlive() {
    return hp > 0;
  }

  void chooseMove() {
    int index = int(random(moves.length));
    chosenMove = index;
  }


  void attack() {
    if (!isAlive()) {
      return;
    }
    chooseMove();
    attackTextTime = millis();
    switch (chosenMove) {
    case 0:
      println("Enemy used Bite!");
      damage = 45;
      attackText = "Enemy Used Bite!";
      break;

    case 1:
      println("Enemy used Scratch!");
      damage = 40;
      attackText = "Enemy Used Scratch!";
      break;

    case 2:
      println("Enemy used Punch!");
      damage=35;
      attackText = "Enemy Used Punch!";
      break;

    case 3:
      println("Enemy used Burn!");
      damage=70;
      attackText = "Enemy Used Burn!";
      break;
    }
  }
  
  void displayAttackText() {
    if (millis() - attackTextTime < attackTextDuration) {
      fill(255);
      textSize(40);
      text(attackText,1500,200);
    }
  }
}
