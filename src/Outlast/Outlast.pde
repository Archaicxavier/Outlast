//Xavier Probasco || Outlast || 11/1
Move Attack, FlameSlash, RecklessHit, Burn, Freeze, Flood, Shock, Heal, Protect, Defend;
Enemy hola;
Player bonjour;
boolean abilities, spells, turn, start, fail;
int arrowX, arrowY, Pmp;
PImage arrow, bg1;
void setup() {
  size(1950, 1025);
  bg1 = loadImage("TestBg.png");
  bg1.resize(1950, 1025);
  bonjour = new Player(600, 500);
  Pmp=bonjour.mp;
  Attack= new Move(50, 800, "Attack", "", true);
  FlameSlash= new Move(50, 800, "Flame Slash", "Attack with your sword ablaze.", true);
  RecklessHit= new Move(330, 800, "Reckless Hit", "Abandon all semblance of\n defence in favor of a stronger\n attack.", true);
  Burn= new Move(50, 800, "Burn", "Scorch an enemy with blazing\n fire.", false);
  Freeze= new Move(330, 800, "Freeze", "Freeze an enemy in solid ice\n before shattering it.", false);
  Flood= new Move(50, 880, "Shock", "Strike an enemy with a bolt \nfrom the heavens above.", false);
  Shock= new Move(330, 880, "Flood", "Drown all enemies out with a\n flood", false);
  Heal= new Move(50, 960, "Heal", "Restore some health to yourself", false);
  Protect= new Move(330, 960, "Protect", "Create a barrier from thin air\n that increases your defense for\n 5 turns.", false);
  Defend = new Move(330, 960, "Defend", "", true);
  hola = new Enemy(1350, 350, 5, 15);
  turn=true;
  start=true;
  fail=false;

  abilities=false;
  spells=false;
  arrow=loadImage("Arrow.png");
  arrowX=13;
  arrowY=776;
}

void draw() {
  //Xavier Probsaco - start method
  if (start==true) {
    background(#363636);
    fill(0);
    rect(width/2-100, height/2-37, 200, 75);
    fill(255);
    textSize(40);
    text("BEGIN", width/2-50, height/2+13);
    image(arrow, arrowX, arrowY);
    arrowX=width/2-130;
    arrowY=height/2-13;
  } else if(start==false && fail==false) {
    background(bg1);
    fill(10);
    Pmp=bonjour.mp;
    stroke(255);
    strokeWeight(4);
    if (turn==true) {
      rect(0, 726, 550, 300);
      if (abilities == false && spells == false) {
        Attack.display();
        text("Abilities", 330, 800);
        text("Spells", 50, 960);
        Defend.display();
      } else if (abilities == true && spells == false) {
        FlameSlash.display();
        RecklessHit.display();
      } else if (abilities == false && spells == true) {
        Burn.display();
        Flood.display();
        Shock.display();
        Freeze.display();
        Heal.display();
        Protect.display();
      }

      if (abilities == true && arrowX == 13 && arrowY == 776) {
        FlameSlash.desc();
        text("2/" +Pmp, 1010, 1005);
      } else if (abilities == true && arrowX == 293 && arrowY == 776) {
        RecklessHit.desc();
        text("2/" +Pmp, 1010, 1005);
      } else if (spells == true && arrowX == 293 && arrowY == 776) {
        Freeze.desc();
        text("2/" +Pmp, 1010, 1005);
      } else if (spells == true && arrowX == 13 && arrowY == 776) {
        Burn.desc();
        text("2/" +Pmp, 1010, 1005);
      } else if (spells == true && arrowX == 13 && arrowY == 856) {
        Flood.desc();
        text("2/" +Pmp, 1010, 1005);
      } else if (spells == true && arrowX == 293 && arrowY == 856) {
        Shock.desc();
        text("2/" +Pmp, 1010, 1005);
      } else if (spells == true && arrowX == 13 && arrowY == 936) {
        Heal.desc();
        text("2/" +Pmp, 1010, 1005);
      } else if (spells == true && arrowX == 293 && arrowY == 936) {
        Protect.desc();
        text("2/" +Pmp, 1010, 1005);
      }
    }
    if (turn==false && frameCount==60 && hola.hp>=.9) {
      hola.attack();
      turn=true;
      arrowX=13;
      arrowY=776;
      abilities=false;
      spells=false;
      bonjour.hp-=20;
      frameCount=0;
    }
    image(arrow, arrowX, arrowY);

    hola.display();
    bonjour.display();
    if(bonjour.hp<=0) {
    fail=true;
  }
  } 
//Xavier Probasco - Fail Method
else if (fail==true) {
    background(#363636);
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
}
void keyPressed() {
  if (start==true && keyCode==ENTER) {
    start=false;
    arrowX=13;
    arrowY=776;
    frameCount=0;
  } else if (start==false && fail==false) {
    if (turn==true) {
      if (keyCode==ENTER && abilities==false && spells==false && arrowX==13 && arrowY==776) {
        hola.hp=hola.hp-(bonjour.attack *(random(.9, 1.1)))+hola.defense;
        turn=false;
        arrowX=-50;
        arrowY=-50;
        frameCount=0;
      }
      if (keyCode==ENTER && abilities==false && spells==false && arrowX==293 && arrowY==936) {
        bonjour.defence=bonjour.defence*3;
        turn=false;
        arrowX=-50;
        arrowY=-50;
        frameCount=0;
      }
      if (keyCode==ENTER && arrowX == 13 && arrowY == 776 && abilities == true) {
        hola.hp=hola.hp-(bonjour.attack *(random(1.05, 1.2)))+hola.defense;
        bonjour.mp-=2;
        turn=false;
        arrowX=-50;
        arrowY=-50;
        frameCount=0;
      }
      if (keyCode==ENTER && abilities == true && arrowX == 293 && arrowY == 776) {
        hola.hp=hola.hp-(bonjour.attack *(random(1.5, 2)))+hola.defense;
        bonjour.mp-=2;
        bonjour.defence=0;
        turn=false;
        arrowX=-50;
        arrowY=-50;
        frameCount=0;
      }
      if (keyCode==ENTER && spells == true && arrowX == 293 && arrowY == 776) {
        hola.hp=hola.hp-(bonjour.wisdom *(random(.95, 1.15)))+hola.magDef;
        bonjour.mp-=2;
        turn=false;
        arrowX=-50;
        arrowY=-50;
        frameCount=0;
      }
      if (keyCode==ENTER && spells == true && arrowX == 13 && arrowY == 776) {
        hola.hp=hola.hp-(bonjour.wisdom *(random(.95, 1.15)))+hola.magDef;
        bonjour.mp-=2;
        turn=false;
        arrowX=-50;
        arrowY=-50;
        frameCount=0;
      }
      if (keyCode==ENTER && spells == true && arrowX == 13 && arrowY == 856) {
        hola.hp=hola.hp-(bonjour.wisdom *(random(.95, 1.15)))+hola.magDef;
        bonjour.mp-=2;
        turn=false;
        arrowX=-50;
        arrowY=-50;
        frameCount=0;
      }
      if (keyCode==ENTER && spells == true && arrowX == 293 && arrowY == 856) {
        hola.hp=hola.hp-(bonjour.wisdom *(random(.95, 1.15)))+hola.magDef;
        bonjour.mp-=2;
        turn=false;
        arrowX=-50;
        arrowY=-50;
        frameCount=0;
      }
      if (keyCode==ENTER && spells == true && arrowX == 13 && arrowY == 936) {
        hola.hp=hola.hp-(bonjour.wisdom *(random(.95, 1.15)))+hola.magDef;
        bonjour.mp-=2;
        turn=false;
        arrowX=-50;
        arrowY=-50;
        frameCount=0;
      }
      if (keyCode==ENTER && spells == true && arrowX == 293 && arrowY == 936) {
        hola.hp=hola.hp-(bonjour.wisdom *(random(.95, 1.15)))+hola.magDef;
        bonjour.mp-=1;
        turn=false;
        arrowX=-50;
        arrowY=-50;
        frameCount=0;
      }
      if (keyCode==LEFT && abilities==false && spells==false) {
        arrowX=13;
      } else if (keyCode==RIGHT && abilities==false && spells==false) {
        arrowX=293;
      } else if (keyCode==UP && abilities==false && spells==false) {
        arrowY=776;
      } else if (keyCode==DOWN && abilities==false && spells==false) {
        arrowY=936;
      }
      if (keyCode==LEFT && abilities==true) {
        arrowX=13;
      }
      if (keyCode==RIGHT && abilities==true) {
        arrowX=293;
      }
      if (keyCode==UP && abilities==true && arrowY>776) {
        arrowY=arrowY-80;
      }
      if (keyCode==DOWN && abilities==true && arrowY<936) {
        arrowY=arrowY+80;
      }
      if (keyCode==LEFT && spells==true) {
        arrowX=13;
      }
      if (keyCode==RIGHT && spells==true) {
        arrowX=293;
      }
      if (keyCode==UP && spells==true && arrowY>776) {
        arrowY=arrowY-80;
      }
      if (keyCode==DOWN && spells==true && arrowY<936) {
        arrowY=arrowY+80;
      }
      if (keyCode==ENTER && arrowX==293 && arrowY==776 && spells==false && abilities==false) {
        abilities = true;
        arrowX=13;
      }
      if (keyCode==ENTER && arrowX==13 && arrowY==936 && spells==false && abilities==false) {
        spells = true;
        arrowY=776;
      }
      if (keyCode==BACKSPACE) {
        spells = false;
        abilities= false;
      }
    }
  }
  if (fail==true && keyCode==ENTER) {
    start=true;
    fail=false;
    arrowX=13;
    arrowY=776;
    bonjour.hp=bonjour.maxHp;
    bonjour.mp=bonjour.maxMp;
    hola.hp=hola.maxHp;
  }
}
