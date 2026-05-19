class Enemy extends GameCharacter{
  public final int STATE_COME = 1;    //向かってくる敵
  public final int STATE_RUNAWAY = 2; //逃げていく敵
  public final int STATE_FINISH = 3;  //うまくいかない　最初イノシシだけ->こぐまだけ->ふつう
  
  protected int enemyState;
  protected int count;
  protected int stopCount;
  protected boolean stopCheck;
  
  protected int arrayX[] = {2,410,850,1200,1850,3000,3300,5800,5500,5000,6500,6800,6900,7200,8000,8500,9200,9400,10000,11000};//位置調整中
  protected int dx;//移動する速度の値
  //protected int arrayDx[] = {5,4,8};
  
  protected int myIndex;
  protected int anime;
  public Enemy(int index){
    super();
    //this.x = arrayX[index];
    //this.dx = arrayDx[index];
    this.myIndex = index;
    this.image[0] = loadImage("boar1.png");
    this.image[1] = loadImage("boar2.png");
    this.image[2] = loadImage("boar3.png");
    this.image[3] = loadImage("bear_gran.png");
    init();
  }
  
  public void init(){
    this.x = 0 - arrayX[this.myIndex];
    this.y = 500;
    //this.setPosition(x,500);
    this.enemyState = STATE_COME;
    this.dx = 4;
    this.stopCount = 0;
    this.stopCheck = true;
    this.anime = 0;
  }
  
  public void update(){
    switch(enemyState){
      case STATE_COME:
        stateComeUpdate();
        break;
      case STATE_RUNAWAY:
        stateRunawayUpdate();
        break;
      case STATE_FINISH:
        stateFinishUpdate();
        break;
      
    }
  }
  
  public void draw(){
    switch(enemyState){
      case STATE_COME:
        stateComeDraw();
        break;
      case STATE_RUNAWAY:
        stateRunawayDraw();
        break;
      case STATE_FINISH:
        stateFinishDraw();
        break;
      
    }
  }
  
  public void stateComeUpdate(){
    if(this.enemyState == STATE_COME){
      if(this.myIndex == 19){
        if(this.x >= -100){
          this.dx = 2;
        }
        if(this.x >= 300){
          this.anime = 0;
          this.enemyState = STATE_FINISH;
        }
      }else{
        if(this.isHit(150,objs[0]) && this.isActive()){
          score.scoreUp();
          this.enemyState = STATE_RUNAWAY;
        }
      }
      this.x += dx;
      this.anime++;
      if(this.anime >= 30){
        this.anime = 0;
      }
    }
    
    if(this.x == width){
      score.scoreDown();
    }
    //if(this.x >= width){
    //  this.count++;
    //  if(this.count == 67){
    //    this.count = 0;
    //    this.x = 0;
    //  }
    //}
  }
  
  public void stateComeDraw(){
    //fill(0,0,255);
    //ellipse(this.x,this.y,50,50);
    if(this.myIndex == 19){
      imageMode(CENTER);
      image(this.image[3],this.x,450,350,350);
    }else if(this.anime <= 15){
      imageMode(CENTER);
      image(this.image[0],this.x,this.y,300,300);
    }else{
      imageMode(CENTER);
      image(this.image[1],this.x,this.y,300,300);
    } 
  }
  
  public void stateRunawayUpdate(){
    this.x -= 10;
    if(this.x <= 0){
      this.count++;
      if(this.count == 60){
        this.count = 0;
        //this.x = 0;
        //if(this.stopCount > 3){
        //  this.enemyState = STATE_STOP;
        //}else{
        //  this.enemyState = STATE_START;
        //}
      }
    }
  }
  
  public void stateRunawayDraw(){
    //fill(255,0,0);
    //ellipse(this.x,this.y,50,50);
    imageMode(CENTER);
    image(this.image[2],this.x,this.y,300,300);
  }
  
  public void stateFinishUpdate(){
    this.x = 300;
    this.anime++;
    if(this.anime >= 120){
        this.anime = 0;
        setResult();
    }
    
  }
  public void stateFinishDraw(){
    imageMode(CENTER);
    image(this.image[3],this.x,450,350,350);
  }
  
  
  public void growled(){
    this.setActive(true);
  }
  public void notGrowled(){
    this.setActive(false);
  }
}
