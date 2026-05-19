class HowTo{
  public final int STATE_ONE = 0;
  public final int STATE_TWO = 1;
  public final int STATE_THREE = 2;
  public final int STATE_FOUR = 4;
  public final int STATE_FIVE = 5;
  public final int STATE_SIX = 6;
  public final int STATE_SEVEN = 7;
  
  protected int state;
  protected color c;
  protected PImage[] img;
  protected PImage test;
  public HowTo(){
    img = new PImage[10];
    img[0] = loadImage("background_houto1.png");
    img[1] = loadImage("background_houto2.png");
    img[2] = loadImage("test1.png");
    img[3] = loadImage("test2.png");
    img[4] = loadImage("background_houto3.png");
    img[5] = loadImage("background_houto4.png");
    img[6] = loadImage("background_houto5.png");
    img[7] = loadImage("background_houto6.png");
    img[8] = loadImage("background.png");
    img[9] = loadImage("bear_nomal.png");
  }
  
  public void init(){
    this.state = STATE_ONE;
    this.c = color(255,255,255);
    test = img[2];
  }
  public void update(){
    if(port.available() > 0){
      data = port.read();
      println(data);
    }
    switch(this.state){
      case STATE_ONE:
        stateOneUpdate();
        break;
      case STATE_TWO:
        stateTwoUpdate();
        break;
      case STATE_THREE:
        stateThreeUpdate();
        break;
      case STATE_FOUR:
        stateFourUpdate();
        break;
      case STATE_FIVE:
        stateFiveUpdate();
        break;
      case STATE_SIX:
        stateSixUpdate();
        break;
      case STATE_SEVEN:
        stateSevenUpdate();
        break;
    }
  }
  public void draw(){
    switch(this.state){
      case STATE_ONE:
        stateOneDraw();
        break;
      case STATE_TWO:
        stateTwoDraw();
        break;
      case STATE_THREE:
        stateThreeDraw();
        break;
      case STATE_FOUR:
        stateFourDraw();
        break;
      case STATE_FIVE:
        stateFiveDraw();
        break;
      case STATE_SIX:
        stateSixDraw();
        break;
      case STATE_SEVEN:
        stateSevenDraw();
        break;
    }
  }
  
  public void stateOneUpdate(){
    if(key == ' ' && keyPressed){
      keyPressed = false;
      this.state = STATE_TWO;
    }
  }
  public void stateOneDraw(){
    //background(254,211,83);
    imageMode(CORNER);
    image(img[0],0,0);
  }
  
  public void stateTwoUpdate(){
    if(key == ' ' && keyPressed) {
        keyPressed = false;
        this.state = STATE_THREE;
    }
  }
  public void stateTwoDraw(){
    imageMode(CORNER);
    image(img[1],0,0);
  }
  
  public void stateThreeUpdate(){
    if(key == ' ' && keyPressed) {
        keyPressed = false;
        this.state = STATE_FOUR;
    }
  }
  public void stateThreeDraw(){
    imageMode(CORNER);
    image(img[4],0,0);
  }
  
  public void stateFourUpdate(){
    if(key == ' ' && keyPressed){
      keyPressed = false;
      this.state = STATE_FIVE;
    }
  }
  public void stateFourDraw(){
    imageMode(CORNER);
    image(img[5],0,0);
  }
  
  public void stateFiveUpdate(){
    //if(key == ' ' && keyPressed){
      keyPressed = false;
      this.state = STATE_SIX;
    //}
  }
  public void stateFiveDraw(){
    //imageMode(CORNER);
    //image(img[5],0,0);
  }
  
  public void stateSixUpdate(){
    if(key == ' ' && keyPressed) {
        keyPressed = false;
        this.state = STATE_SEVEN;
    }
    else if(keyCode == 38 && keyPressed){
    //if(data > 100){
      this.test = img[3];
    }else{
      this.test = img[2];
    }
  }
  public void stateSixDraw(){
    imageMode(CORNER);
    image(img[6],0,0);
    imageMode(CORNER);
    image(test,500,400,200,200);
  }
  
  public void stateSevenUpdate(){
    if(key == ' ' && keyPressed){
      keyPressed = false;
      toPlay();
    }
  }
  public void stateSevenDraw(){
    imageMode(CORNER);
    image(img[8],0,0);
    image(img[7],0,0);
    imageMode(CENTER);
    image(img[9],550,450,350,350);
  }
}
