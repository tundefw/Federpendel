Mass obj;
Spring spr;
Force frc;
Graph grph;
Parameter prmt;

boolean paused = false;

void setup() {
  size(1500, 900);
  pixelDensity(displayDensity());
  smooth();
  spr = new Spring(150, 100, 80, 500); //Spring(float x1, float y1, float D, float restingLength)
  obj = new Mass(80, spr.xMountingPoint, spr.yMountingPoint + spr.restingLength + 200); // Mass(float m, float startX, float startY)       // + Zahl -> Startauslenkung Y
  frc = new Force(9.81);
  grph = new Graph();
  prmt = new Parameter("Earth");
  frameRate(100);
  
  /*
  prmt.imgEarth = loadImage("earth_background.jpg");
  prmt.imgMars = loadImage("mars_background.jpg");
  prmt.imgMoon = loadImage("moon_background.jpg");
  */
  
}

void draw() {
  background(prmt.bckg);
  
  /*
  prmt.setImgBackgroud();
  tint(255, 127);
  image(prmt.bImg, -50, 0, 1550, 900);
  */
  
  float dt = 1.0 / 60.0; // Zeit

  if (paused == false) {
  frc.calculateYForce();
  
  //Geschwindigkeit und Beschleunigung updaten
  obj.accel(frc.Ftotal);
  obj.move(dt);
  
  grph.updateHistory();
  }
  
  spr.drawSpring();
  obj.drawMass();
  
  grph.drawGraph();
  
  prmt.displayParameter();
  
  
  println("X = " + mouseX + ", Y = " + mouseY);
}

void mouseClicked() {
  prmt.mouseClick();
}

void keyPressed() {
  prmt.keyPress();
  if (key == ' ') {
    paused = !paused;
  }
}
