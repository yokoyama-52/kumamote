abstract class GameCharacter{
  protected float x;
  protected float y;
  public boolean active;
  protected int stage; //忘れそう
  
  public PImage[] image = new PImage[5];
  
  public GameCharacter(){
    this.x = 10;
    this.y = height / 2;
    this.active = false;
    this.stage = 1;
  }
  
  abstract public void init();
  abstract public void update();
  abstract public void draw();
  
  public void setPosition(float x,float y){
    this.x = x;
    this.y = y;
  }
  
  public boolean isHit(float t,GameCharacter target){
    boolean result = false;
    float d = dist(this.x,this.y,target.x,target.y);
    if(d <= t){
      result = true;
    }
    return result;
  }
  
  public boolean isActive(){
    return this.active;
  }
  
  public void setActive(boolean a){
    this.active = a;
  }
  
  public void setStage(int stage){
    this.stage = stage;
    /*0 = プレイヤー
      1 = 基本の敵
      2 = チュートリアル用のキャラ
    */
  }
  
  public void growled(){
    this.setActive(true);
  }
  public void notGrowled(){
    this.setActive(false);
  }
}
