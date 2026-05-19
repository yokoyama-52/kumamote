class Score{
  public int score;
  public int x;
  public int y;
  public Score(){
    this.init();
  }
  public void init(){
    this.score = 0;
    this.x = 10;
    this.y = 10;
  }
  public void update(){
  }
  public void draw(){
    fill(255);
    rect(this.x,this.y,180,100);
    fill(0,0,255);
    textSize(100);
    textAlign(RIGHT);
    text(score,this.x+170,this.y+80);
  }
  
  public void scoreUp(){
    this.score ++;
  }
  public void scoreDown(){
    this.score -= 3;
  }
  
  public void scoreUp2(){
    this.score += 3;
  }
  public int getScore(){
    return this.score;
  }
}
