class Player extends GameCharacter{
  public final int STATE_NOMAL = 1; //監視状態
  public final int STATE_GROWL = 2; //威嚇状態
  protected color c;
  
  protected int playerState;
  public Player(){
    super();
    this.image[0] = loadImage("bear_nomal.png");
    this.image[1] = loadImage("bear_attack.png");
    this.init();
  }
  
  public void init(){
    this.c = color(255,255,255);//通常状態のみため
    setPosition(550,450);
    this.playerState = STATE_NOMAL;
    this.active = false;        //威嚇状態の確認用
  }
  
  public void update(){
    /*
    if(port.available() > 0){
      data = port.read();
      println(data);
    }*/
    
    switch(playerState){
      case STATE_NOMAL:
        stateNomalUpdate();
        break;
      case STATE_GROWL:
        stateGrowlUpdate();
        break;
    }
  }
  
  public void draw(){
    switch(playerState){
      case STATE_NOMAL:
        stateNomalDraw();
        break;
      case STATE_GROWL:
        stateGrowlDraw();
        break;
    }
  }
  
  public void stateNomalUpdate(){
    if(key == ' ' && keyPressed){
    //if(data > 100){
      player.rewind();
      player.play();
      for(int i = 0;i<objs.length;i++){
        if(objs[i] instanceof Enemy){
          ((Enemy)objs[i]).growled();
        }
        if(objs[i] instanceof Ally){
          ((Ally)objs[i]).growled();
        }
      }
      this.playerState = STATE_GROWL;
    }
  }
  
  public void stateNomalDraw(){
    //fill(c);
    //ellipse(this.x,this.y,150,300);
    imageMode(CENTER);
    image(this.image[0],this.x,this.y,350,350);
  }
  
  public void stateGrowlUpdate(){
    if(key == ' ' && keyPressed){
    //if(data > 100){
    }
    else{
      for(int i = 0;i<objs.length;i++){
        if(objs[i] instanceof Enemy){
          ((Enemy)objs[i]).notGrowled();
        }
        if(objs[i] instanceof Ally){
          ((Ally)objs[i]).notGrowled();
        }
      }
      this.playerState = STATE_NOMAL;
    }
  }
  
  public void stateGrowlDraw(){
    //fill(0,255,0);
    //ellipse(this.x,this.y,150,300);
    imageMode(CENTER);
    image(this.image[1],this.x,this.y,350,350);
  }
  
}
