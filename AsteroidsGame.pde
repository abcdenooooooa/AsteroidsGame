Spaceship ship = new Spaceship();
ArrayList <Particle> p = new ArrayList <Particle>();
ArrayList <Asteroid> a = new ArrayList <Asteroid>();
ArrayList <Bullet> b = new ArrayList <Bullet>();
Star[] s = new Star[250];
float originX = 300;
float originY = 300;
double shipXDistToCenter, shipYDistToCenter;
int score = 0;
int health = 3;

public void setup(){
  size(600,600);
  background(0);
  for (int i = 0; i < s.length; i++){
    s[i] = new Star();
  }
  for (int i = 0; i < 500; i++){
    a.add(new Asteroid(i));
  }
}

public void draw(){
  noStroke();
  background(0);
  ship.move();
  ship.adjustToCenter();
  ship.show();
  ship.checkShooting();
  ship.checkAccelerating();
  shipXDistToCenter = ship.getX() - 300;
  shipYDistToCenter = ship.getY() - 300;
  originX -= shipXDistToCenter/5;
  originY -= shipYDistToCenter/5;
  for (int i = 0; i < p.size(); i++){
    p.get(i).move();
    p.get(i).adjust();
    p.get(i).show();
    p.get(i).fade();
  }
  for (int i = 0; i < s.length; i++){
    s[i].adjust();
    s[i].show();
  }
  for (int i = 0; i < a.size(); i++){
    a.get(i).move();
    a.get(i).adjust();
    a.get(i).show();
    if (dist((float)a.get(i).getX(),(float)a.get(i).getY(),(float)ship.getX(),(float)ship.getY()) < 30){
      a.remove(i);
      i--;
      score++;
      health--;
      
    }
  }
  for (int i = 0; i < b.size(); i++){
    b.get(i).move();
    b.get(i).adjust();
    b.get(i).show();
  }
  
  checkBulletAndAsteroidCollision();
  if (health > 0){
    text("X Velocity: " + (int)ship.getXspeed(),10,300);
    text("Y Velocity: " + (int)ship.getYspeed(),10,315);
    text("Asteroids Destroyed: " + score,10,330);
    text("Health: " + health,10,345);
  }
  
  if (health < 1){
    textAlign(CENTER);
    textSize(72);
    text("GAME OVER",300,200);
    textSize(24);
    text("You destroyed " + score + " asteroids.",300,400);
    noLoop();
   }
}

public void keyPressed(){
  ship.checkKey(key);
}

public void keyReleased(){
  ship.stopKey(key);
}

public void deleteParticle(int ind){
  p.remove(ind);
  for (int i = ind; i < p.size(); i++){
    p.get(i).setIndex(i);
  }
}

public void deleteBullet(int ind){
  b.remove(ind);
  for (int i = ind; i < b.size(); i++){
    b.get(i).setIndex(i);
  }
}

public void checkBulletAndAsteroidCollision(){
  boolean collision = false;
  for (int i = 0; i < a.size(); i++){
    for (int j = 0; j < b.size(); j++){
      if (!collision){
        if (dist((float)a.get(i).getX(),(float)a.get(i).getY(),(float)b.get(j).getX(),(float)b.get(j).getY()) < 30){
          a.remove(i);
          i--;
          b.remove(j);
          j--;
          score++;
          collision = true;
        }
      }
    }
    collision = false;
  }
}
