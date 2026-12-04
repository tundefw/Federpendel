Mass obj;
Spring spr;
Force frc;
Graph grph;

void setup() {
  size(1500, 1000);
  //pixelDensity(displayDensity());
  spr = new Spring(150, 100, 80, 500); //Spring(float x1, float y1, float D, float restingLength)
  obj = new Mass(80, spr.mountingPointX, spr.yMountingPoint + spr.restingLength + 200); // Mass(float m, float startX, float startY)       // + Zahl -> Startauslenkung Y
  frc = new Force(9.81);
  grph = new Graph();
  frameRate(60);
}

void draw() {
  background(255);
  float dt = 1.0 / 60.0; // Zeit

  frc.calculateYForce();
  
  //Geschwindigkeit und Beschleunigung updaten
  obj.accel(frc.Ftotal);
  obj.move(dt);

  spr.drawSpring();
  obj.drawMass();
  
  
  grph.updateHistory();
  grph.drawGraph();
  
  println("X = " + mouseX + ", Y = " + mouseY);
}
