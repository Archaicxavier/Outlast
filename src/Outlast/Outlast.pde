//Xavier Probasco || Outlast || 11/6/26
Move[] moves;
Enemy[] enemies;
Enemy currentEnemy;
Enemy hola;
Player bonjour;
boolean abilities, spells, turn, defend;
int arrowX, arrowY, Pmp, def, turns, currentFight;
PImage arrow, bg1, StartTestBg1;
char screen;
void setup() {
  size(1950, 1025);
  bg1 = loadImage("TestBg.png");
  StartTestBg1 = loadImage("StartTestBg1.png");
  bg1.resize(1950, 1025);
  StartTestBg1.resize(1950, 1025);
  bonjour = new Player(600, 500);
  Pmp=bonjour.mp;
  moves= new Move[10];
  moves[0]= new Move(50, 800, "Attack", "", true);
  moves[2]= new Move(50, 800, "Flame Slash", "Attack with your sword ablaze.", true);
  moves[3]= new Move(330, 800, "Reckless Hit", "Abandon all semblance of\n defence in favor of a stronger\n attack.", true);
  moves[4]= new Move(50, 800, "Burn", "Scorch an enemy with blazing\n fire.", false);
  moves[5]= new Move(330, 800, "Freeze", "Freeze an enemy in solid ice\n before shattering it.", false);
  moves[6]= new Move(50, 880, "Shock", "Strike an enemy with a bolt \nfrom the heavens above.", false);
  moves[7]= new Move(330, 880, "Flood", "Drown all enemies out with a\n flood", false);
  moves[8]= new Move(50, 960, "Heal", "Restore some health to yourself", false);
  moves[9]= new Move(330, 960, "Protect", "Create a barrier from thin air\n that increases your defense for\n 5 turns.", false);
  moves[1] = new Move(330, 960, "Defend", "", true);
  enemies = new Enemy[3];
  enemies[0] = new Enemy(1350, 350, 5, 15, 1.7, .9, 1, .75, "Dragon", "EnemyNo.1.png");
  enemies[1] = new Enemy(1350, 400, 10, 20, .9, 1.5, 1.8, 2, "Cobra", "EnemyNo.2.png");
  enemies[2] = new Enemy(1350, 450, 20, 30, .75, .3, 3, .75, "Giant Spider", "EnemyNo.3.png");
  currentFight = 0;
  currentEnemy = enemies[currentFight];
  hola = currentEnemy;
  turn=true;
  screen='s';
  defend=false;

  abilities=false;
  spells=false;
  arrow=loadImage("Arrow.png");
  arrowX=13;
  arrowY=776;
}

void draw() {
  switch (screen) {
  case 's':
    drawStart();
    break;
  case 'p':
    drawPlay();
    break;
  case 'g':
    drawGameOver();
    break;
  case 'w':
    nextFight();
    break;
  case 'v':
    drawWin();
    break;
  case 'b':
    drawBetween();
    break;
  }
}



void keyPressed() {
  if (key==' ' && screen=='s') {
    screen='p';
  }

  if (turn==true && screen=='p') {
    if (keyCode==ENTER && abilities==false && spells==false && arrowX==13 && arrowY==776 && screen=='p') {
      hola.hp=hola.hp-(bonjour.attack *(random(.9, 1.1)))+hola.defense;
      turn=false;
      arrowX=-50;
      arrowY=-50;
      frameCount=0;
      turns+=1;
      defend=false;
    } else if (keyCode==ENTER && abilities==false && spells==false && arrowX==293 && arrowY==936 && screen=='p') {
      defend=true;
      turn=false;
      arrowX=-50;
      arrowY=-50;
      frameCount=0;
      turns+=1;
    } else if (keyCode==ENTER && arrowX == 13 && arrowY == 776 && abilities == true && screen=='p') {
      hola.hp=hola.hp-((bonjour.attack *(random(.9, 1.1)))+hola.defense)/hola.firedef;
      bonjour.mp-=2;
      turn=false;
      arrowX=-50;
      arrowY=-50;
      frameCount=0;
      turns+=1;
      defend=false;
    } else if (keyCode==ENTER && abilities == true && arrowX == 293 && arrowY == 776 && screen=='p') {
      hola.hp=hola.hp-(bonjour.attack *(random(1.5, 2)))+hola.defense;
      bonjour.mp-=2;
      bonjour.defence=0;
      turn=false;
      arrowX=-50;
      arrowY=-50;
      frameCount=0;
      turns+=1;
      defend=false;
    }else if (keyCode==ENTER && spells == true && arrowX == 293 && arrowY == 776 && screen=='p') {
      hola.hp=hola.hp-(((bonjour.wisdom *(random(.9, 1.1)))+hola.magDef)/hola.icedef)/2;
      bonjour.mp-=2;
      turn=false;
      arrowX=-50;
      arrowY=-50;
      frameCount=0;
      turns+=1;
      defend=false;
    }else if (keyCode==ENTER && spells == true && arrowX == 13 && arrowY == 776 && screen=='p') {
      hola.hp=hola.hp-(((bonjour.wisdom *(random(.9, 1.1)))+hola.magDef)/hola.firedef)/2;
      bonjour.mp-=2;
      turn=false;
      arrowX=-50;
      arrowY=-50;
      frameCount=0;
      turns+=1;
      defend=false;
    }else if (keyCode==ENTER && spells == true && arrowX == 13 && arrowY == 856 && screen=='p') {
      hola.hp=hola.hp-(((bonjour.wisdom *(random(.9, 1.1)))+hola.magDef)/hola.waterdef/2);
      bonjour.mp-=2;
      turn=false;
      arrowX=-50;
      arrowY=-50;
      frameCount=0;
      turns+=1;
      defend=false;
    }else if (keyCode==ENTER && spells == true && arrowX == 293 && arrowY == 856 && screen=='p') {
      hola.hp=hola.hp-(((bonjour.wisdom *(random(.9, 1.1)))+hola.magDef)/hola.lightningdef)/2;
      bonjour.mp-=2;
      turn=false;
      arrowX=-50;
      arrowY=-50;
      frameCount=0;
      turns+=1;
      defend=false;
    }else if (keyCode==ENTER && spells == true && arrowX == 13 && arrowY == 936 && screen=='p') {
      bonjour.hp+=bonjour.wisdom+((random(.1, .15))*bonjour.maxHp);
      bonjour.mp-=2;
      turn=false;
      arrowX=-50;
      arrowY=-50;
      frameCount=0;
      turns+=1;
      defend=false;
    }else if (keyCode==ENTER && spells == true && arrowX == 293 && arrowY == 936 && screen=='p') {
      def=bonjour.defence*2;
      bonjour.mp-=1;
      turn=false;
      arrowX=-50;
      arrowY=-50;
      frameCount=0;
      turns=1;
      defend=false;
    }else if (keyCode==LEFT && abilities==false && spells==false && screen=='p') {
      arrowX=13;
    } else if (keyCode==RIGHT && abilities==false && spells==false && screen=='p') {
      arrowX=293;
    } else if (keyCode==UP && abilities==false && spells==false && screen=='p') {
      arrowY=776;
    } else if (keyCode==DOWN && abilities==false && spells==false && screen=='p') {
      arrowY=936;
    }else if (keyCode==LEFT && abilities==true && screen=='p') {
      arrowX=13;
    }else if (keyCode==RIGHT && abilities==true && screen=='p') {
      arrowX=293;
    }else if (keyCode==UP && abilities==true && arrowY>776 && screen=='p') {
      arrowY=arrowY-80;
    }else if (keyCode==DOWN && abilities==true && arrowY<936 && screen=='p') {
      arrowY=arrowY+80;
    }else if (keyCode==LEFT && spells==true && screen=='p') {
      arrowX=13;
    }else if (keyCode==RIGHT && spells==true && screen=='p') {
      arrowX=293;
    }else if (keyCode==UP && spells==true && arrowY>776 && screen=='p') {
      arrowY=arrowY-80;
    }else if (keyCode==DOWN && spells==true && arrowY<936 && screen=='p') {
      arrowY=arrowY+80;
    }else if (keyCode==ENTER && arrowX==293 && arrowY==776 && spells==false && abilities==false && screen=='p') {
      abilities = true;
      arrowX=13;
    }else if (keyCode==ENTER && arrowX==13 && arrowY==936 && spells==false && abilities==false && screen=='p') {
      spells = true;
      arrowY=776;
    }else if (keyCode==BACKSPACE && screen=='p') {
      spells = false;
      abilities= false;
    }
  }
  if (keyCode == ENTER && screen == 'v') {
    currentFight = 0;
    for (int i = 0; i < enemies.length; i++) {
      enemies[i].hp = enemies[i].maxHp;
    }
    currentEnemy = enemies[0];
    hola = currentEnemy;
    bonjour.hp = bonjour.maxHp;
    bonjour.mp = bonjour.maxMp;

    screen = 'p';
    turn = true;
    abilities = false;
    spells = false;

    arrowX = 13;
    arrowY = 776;
    frameCount = 0;
  }
  if (keyCode == ENTER && (screen == 'g' || screen == 'w')) {
    bonjour.hp = bonjour.maxHp;
    bonjour.mp = bonjour.maxMp;
    hola.hp = hola.maxHp;

    screen = 'p';
    turn = true;
    abilities = false;
    spells = false;

    arrowX = 13;
    arrowY = 776;
    frameCount = 0;
  }
  if (keyCode == ENTER && (screen == 'b')) {
    nextFight();
  }
}



void drawStart() {
  background(StartTestBg1);
  fill(255);
  textSize(40);
  text("PRESS SPACE TO BEGIN", width/2-170, height/2);
}

void drawPlay() {
  background(bg1);
  fill(10);
  Pmp=bonjour.mp;
  stroke(255);
  strokeWeight(4);
  if (turn==true) {
    rect(0, 726, 550, 300);
    if (abilities == false && spells == false) {
      moves[0].display();
      text("Abilities", 330, 800);
      text("Spells", 50, 960);
      moves[1].display();
    } else if (abilities == true && spells == false) {
      moves[2].display();
      moves[3].display();
    } else if (abilities == false && spells == true) {
      moves[4].display();
      moves[5].display();
      moves[6].display();
      moves[7].display();
      moves[8].display();
      moves[9].display();
    }

    if (abilities == true && arrowX == 13 && arrowY == 776) {
      moves[2].desc();
      text("2/" +Pmp, 400, 680);
    } else if (abilities == true && arrowX == 293 && arrowY == 776) {
      moves[3].desc();
      text("2/" +Pmp, 400, 680);
    } else if (spells == true && arrowX == 293 && arrowY == 776) {
      moves[5].desc();
      text("2/" +Pmp, 400, 680);
    } else if (spells == true && arrowX == 13 && arrowY == 776) {
      moves[4].desc();
      text("2/" +Pmp, 400, 680);
    } else if (spells == true && arrowX == 13 && arrowY == 856) {
      moves[6].desc();
      text("2/" +Pmp, 400, 680 );
    } else if (spells == true && arrowX == 293 && arrowY == 856) {
      moves[7].desc();
      text("2/" +Pmp, 400, 680);
    } else if (spells == true && arrowX == 13 && arrowY == 936) {
      moves[8].desc();
      text("2/" +Pmp, 400, 680);
    } else if (spells == true && arrowX == 293 && arrowY == 936) {
      moves[9].desc();
      text("2/" +Pmp, 400, 680);
    }
  }

  if (turns>=6 && def==bonjour.defence*2) {
    def=bonjour.defence;
    turns=0;
  }
  if (turn==false && frameCount==60 && hola.hp>=.9) {
    hola.attack();
    turn=true;
    arrowX=13;
    arrowY=776;
    abilities=false;
    spells=false;
    if(defend==true) {
    bonjour.hp=bonjour.hp-(hola.damage*(int(random(.9,1.1)))+def)*0.2;
    } else if (defend==false) {
      bonjour.hp=bonjour.hp-(hola.damage*(int(random(.9,1.1)))+def);
    }
    frameCount=0;
  }
  if (hola.hp<=.9) {
    hola.hp=0;
  }
  image(arrow, arrowX, arrowY);

  hola.display();
  hola.displayAttackText();
  bonjour.display();
  if (bonjour.hp>bonjour.maxHp) {
    bonjour.hp=bonjour.maxHp;
  }
  if (bonjour.hp<=0) {
    screen='g';
  }
  if (hola.hp == 0) {
    if (currentFight == enemies.length - 1) {
      screen = 'v';
    } else {
      screen = 'b';
    }
  }
}

void nextFight() {
  currentFight += 1;

  if (currentFight < enemies.length) {
    currentEnemy=enemies[currentFight];
    hola = currentEnemy;
    turn = true;
    abilities = false;
    spells = false;
    arrowX = 13;
    arrowY = 776;
    frameCount = 0;
    screen = 'p';
    bonjour.hp = bonjour.maxHp;
    bonjour.mp = bonjour.maxMp;
  } else {
    screen = 'v';
  }
}

void drawBetween() {
  background(0);
  fill(0);
  rect(width/2-100, height/2-37, 200, 75);
  fill(255);
  textSize(80);
  text("ENEMY FALLEN!", width/2-250, 80);
  textSize(40);
  text("Next Fight?", width/2-95, height/2+13);
  image(arrow, arrowX, arrowY);
  arrowX=width/2-130;
  arrowY=height/2-13;
}

void drawGameOver() {
  background(#363636); // end screen background
  fill(0);
  rect(width/2-100, height/2-37, 200, 75);
  fill(255);
  textSize(80);
  text("YOU LOSE", width/2-130, 80);
  textSize(40);
  text("TRY AGAIN?", width/2-95, height/2+13);
  image(arrow, arrowX, arrowY);
  arrowX=width/2-130;
  arrowY=height/2-13;
}

//Win Method || Aristotle Stokes

void drawWin() {
  background(0);
  fill(0);
  rect(width/2-100, height/2-37, 200, 75);
  fill(255);
  textSize(80);
  text("YOU WIN", width/2-180, 80);
  textSize(40);
  text("Play Again?", width/2-95, height/2+13);
  image(arrow, arrowX, arrowY);
  arrowX=width/2-130;
  arrowY=height/2-13;
}
