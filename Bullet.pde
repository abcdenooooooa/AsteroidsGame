class Bullet extends Floater{
  private int index;
  Bullet(int ind){
    myPointDirection = ship.getPointDirection();
    myCenterX = ship.getX() + (20)*Math.cos(myPointDirection*(Math.PI/180));
    myCenterY = ship.getY() + (20)*Math.sin(myPointDirection*(Math.PI/180));
    myXspeed = 7*Math.cos(ship.getPointDirection()*(Math.PI/180)) + ship.getXspeed();
    myYspeed = 7*Math.sin(ship.getPointDirection()*(Math.PI/180)) + ship.getYspeed();
    index = ind;
  }
  
  public void show(){
    ellipse((float)myCenterX, (float)myCenterY, 5,5);
  }
  
  public void adjust(){
    myCenterX -= shipXDistToCenter/4;
    myCenterY -= shipYDistToCenter/4;
  }
  
  public void checkCollision(){
    if (dist((float)myCenterX,(float)myCenterY,(float)ship.getX(),(float)ship.getY()) < 5){
      deleteBullet(index);
    }
  }
  
  public void setIndex(int i){
    index = i;
  }
}
