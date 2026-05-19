class Ally extends GameCharacter{
  public final int STATE_COME = 1;
  public final int STATE_RUNWAY = 2;
  public final int STATE_GOAL = 3;
  
  protected int state;
  protected int count;
  protected int stopCount;//最初こぐまを待機させるためのカウント関数
  //2500~10000の間に配置
  protected int arrayX[] = {2300,2700,4050,5500,6030,7000,9445,9900,};//,8850,9355,10060,10265,11070,12075,12880,13585,1000000090,1000000095,1000000100,100000105};//位置調整中
  protected int dx;//移動する速度の値
  //protected int arrayDx[] = {10,8};
  
  protected int myIndex = 0;
  
  int anime;
  
  public Ally(int index){
    super();
    //this.x = arrayX[index];
    //this.dx = arrayDx[index];
    this.myIndex = index;
    this.image[0] = loadImage("minbear1.png");
    this.image[1] = loadImage("minbear2.png");
    this.image[2] = loadImage("minbear1_run.png");
    this.image[3] = loadImage("minbear_over.png");
    init();
  }
  public void init(){
    this.x = 0 - arrayX[this.myIndex];
    this.y = 500;
    //this.setPosition(x,500);
    this.state = STATE_COME;
    this.dx = 6;
    this.count = 0;
    this.stopCount = 0;
    this.anime = 0;
    
  }
  public void update(){
    switch(this.state){
      case STATE_COME:
        stateComeUpdate();
        break;
      case STATE_RUNWAY:
        stateRunUpdate();
        break;
      case STATE_GOAL:
        stateGoalUpdate();
        break;
      
    }
  }
  public void draw(){
    switch(this.state){
      case STATE_COME:
        stateComeDraw();
        break;
      case STATE_RUNWAY:
        stateRunDraw();
        break;
      case STATE_GOAL:
        stateGoalDraw();
        break;
    }
  }
  
  public void stateComeUpdate(){
    this.x += dx;//速度の調節をする
    this.anime++;
    if(this.anime >= 30){
      this.anime = 0;
    }
    if(this.isHit(150,objs[0]) && this.isActive()){
      score.scoreDown();
      this.state = STATE_RUNWAY;
    }
    if(this.x >= 600){//門番の位置を超えたら
      score.scoreUp2();
      this.state = STATE_GOAL;
    }
  }
  public void stateComeDraw(){
    //fill(100,100,100);
    //ellipse(this.x,this.y,50,50);
    if(this.anime <= 15){
      imageMode(CENTER);
      image(this.image[0],this.x,this.y,200,200);
    }else{
      imageMode(CENTER);
      image(this.image[1],this.x,this.y,200,200);
    }
  }
  
  public void stateRunUpdate(){
    this.x -= 20;
    //if(this.x <= 0){
    //  this.count++;
    //  if(this.count == 60){
    //    this.count = 0;
    //    this.x = 0;
    //    this.state = STATE_COME;
    //  }
    //}
  }
  public void stateRunDraw(){
    //fill(200,100,100);
    //ellipse(this.x,this.y,50,50);
    imageMode(CENTER);
    image(this.image[2],this.x,this.y,200,200);
  }
  
  public void stateGoalUpdate(){
    this.x +=2;
    //if(this.x >= width){
    //  this.count++;
    //  if(this.count == 60){
    //    this.count = 0;
    //    this.x = 0;
    //    this.state = STATE_COME;
    //  }
    //}
  }
  public void stateGoalDraw(){
    //fill(100,250,100);
    //ellipse(this.x,this.y,50,50);
    imageMode(CENTER);
    image(this.image[3],this.x,this.y,200,200);
  }
  
  public void growled(){
    this.setActive(true);
  }
  public void notGrowled(){
    this.setActive(false);
  }
}
