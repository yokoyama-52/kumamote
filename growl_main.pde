//たいとるをきめる
//絵を入れる
//説明を考える

import processing.serial.*;
import ddf.minim.*;

Serial port;
Minim minim;
AudioPlayer player;
int data;

final int MAX = 29;//キャラクター全体の数

final int STATE_INIT = 0;
final int STATE_TITLE = 1;
final int STATE_HOWTO = 2;
final int STATE_GAME = 3;
final int STATE_RESULT = 4;
final int STATE_FIN = 5;


GameCharacter objs[];
Score score;
HowTo howto;
Result result;

int state;
int fade = 0;
boolean check;

PImage[] img;
void setup(){
  size(800,600);
  //fullScreen();
  textFont(createFont("Meiyo",50));
  printArray(Serial.list());
  port = new Serial(this, Serial.list()[6], 9600);
  minim = new Minim(this);
  player = minim.loadFile("3-2.wav");
  
  img = new PImage[3];
  img[0] = loadImage("background_title.png");
  img[1] = loadImage("background.png");
  img[2] = loadImage("fin.PNG");
  
  this.state = STATE_INIT;
  score = new Score();
  howto = new HowTo();
  result = new Result();
  
  objs = new GameCharacter[MAX];
  objs[0] = new Player();
  for(int i = 0;i<20;i++){
    objs[i+1] = new Enemy(i);
  }
  for(int i = 0;i<8;i++){
    objs[i+21] = new Ally(i);
  }
}
void draw(){
  switch(this.state){
    case STATE_INIT:
      stateInit();
      break;
    case STATE_TITLE:
      stateTitle();
      break;
    case STATE_HOWTO:
      stateHowto();
      break;
    case STATE_GAME:
      stateGame();
      break;
    case STATE_RESULT:
      stateResult();
      break;
    case STATE_FIN:
      stateFin();
      break;
  }
}

void stateInit(){
  fade = 255;
  for(int i = 0;i<MAX;i++){
      objs[i].init();
  }
  score.init();
  howto.init();
  keyPressed = false;
  this.state = STATE_TITLE;
  this.check = false;
  this.fade = 255;
}
void stateTitle(){
  background(0);
  tint(255,fade);
  imageMode(CENTER);
  image(img[0],400,300);
  //if(key == ' ' && keyPressed){
  //  keyPressed = false;
  //  this.check = true;
  //}
  if(key == ' ' && keyPressed){
  //if(this.check && fade > 10){
    //if(fade > 0){
  //    fade -= 2;
  //    fade = max(fade,0);
  //    if(this.fade <= 10){
  //      check = false;
  //      this.state = STATE_HOWTO;
  //    }
  // }
   //if(this.fade <= 10){
      keyPressed = false;
      this.state = STATE_HOWTO;
   }
}
void stateHowto(){
  howto.update();
  
  background(0,0,0);
  
  howto.draw();
}
void stateGame(){
  for(GameCharacter gc : objs){
    gc.update();
    score.update();
  }
  imageMode(CORNER);
  image(img[1],0,0);
  //background(0,0,0);
  for(GameCharacter gc : objs){
    gc.draw();
    score.draw();
  }
}
void stateResult(){
  result.update();
  
  imageMode(CORNER);
  image(img[1],0,0);
  
  result.draw();
}

void stateFin(){
  imageMode(CORNER);
  image(img[1],0,0);
  image(img[2],0,0);
  fill(255,255,255);
  textSize(50);
  text("スコア:"+score.getScore(),100,400);
  
  if(key == ' ' && keyPressed){
    keyPressed = false;
    this.state = STATE_INIT;
  }
}

void toPlay(){
  this.state = STATE_GAME;
}
void setResult(){
  this.state = STATE_RESULT;
}
void setFin(){
  this.state = STATE_FIN;
}
