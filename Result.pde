class Result{
  public final int STATE_1 = 1;
  public final int STATE_2 = 2;
  public final int STATE_3 = 3;
  
  protected int state;
  protected int count;
  protected PImage[] image;
  public Result(){
    this.init();
  }
  
  public void init(){
    this.state = STATE_1;
    image = new PImage[10];
    image[0] = loadImage("bear_nomal.png");
    image[1] = loadImage("bear_gran.png");
    image[2] = loadImage("hukidasi_1.PNG");
    image[3] = loadImage("hukidasi_2.PNG");
    this.count = 0;
  }
  
  public void update(){
    switch(this.state){
      case STATE_1:
        stateOneUpdate();
        break;
      case STATE_2:
        stateTwoUpdate();
        break;
      case STATE_3:
        stateThreeUpdate();
        break;
    }
  }
  public void draw(){
    switch(this.state){
      case STATE_1:
        stateOneDraw();
        break;
      case STATE_2:
        stateTwoDraw();
        break;
      case STATE_3:
        stateThreeDraw();
        break;
    }
  }
  
  public void stateOneUpdate(){
    this.count++;
    if(this.count >= 100){
      keyPressed = false;
      this.state = STATE_2;
      this.count = 0;
    }
  }
  public void stateOneDraw(){
    imageMode(CENTER);
    image(this.image[1],300,450,350,350);
    image(this.image[0],550,450,350,350);
  }
  
  public void stateTwoUpdate(){
    this.count++;
    if(this.count >= 200){
      keyPressed = false;
      this.state = STATE_3;
      this.count = 0;
    }
  }
  public void stateTwoDraw(){
    imageMode(CENTER);
    image(this.image[1],300,450,350,350);
    image(this.image[0],550,450,350,350);
    image(this.image[2],300,200,300,300);
  }
  
  public void stateThreeUpdate(){
    this.count++;
    if(this.count >= 260){
      keyPressed = false;
      this.count = 0;
      setFin();
    }
  }
  public void stateThreeDraw(){
    imageMode(CENTER);
    image(this.image[1],300,450,350,350);
    image(this.image[0],550,450,350,350);
    image(this.image[3],300,200,300,300);
  }
}
