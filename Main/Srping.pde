class Spring {
  public float D = 18.0;
  public float x1;
  public float x2;
  public float y1; 
  public float y2;
  public float gL;
  public float t;
  public float xMountingPoint;
  public float yMountingPoint = 100;
  public float restingLength;
  public float restingPosY;
  
  
  float deckeX1;
  float deckeX2;
  float deckeY;
  float deckeY2;
  float deckeGes;
  
 
 Spring(float x1, float y1, float D, float restingLength) {
  this.x1 = x1;
  //this.x2 = x2;
  this.y1 = y1;
  this.D = D;
  this.restingLength = restingLength;
  
  this.x2 = this.x1 + this.D*4; //Federbreite in Abhängigkeit von Fedekonstante -> eigentlich pow(this.D, -3)
  this.xMountingPoint = (this.x1 + this.x2) * 0.5;
  
 }
 
 
 public void drawSpring() {
   strokeWeight(3);
   stroke(0);
   noFill();
   y2 = obj.pos.y;
   gL = y2 - y1; //gesamtLaenge = y2-y1;
   beginShape();
   vertex(xMountingPoint, y1);
   vertex(x2, gL / 20 * 2 + y1 - gL/20);
   vertex(x1, gL / 20 * 3 + y1 - gL/20);
   vertex(x2, gL / 20 * 4 + y1 - gL/20);
   vertex(x1, gL / 20 * 5 + y1 - gL/20);
   vertex(x2, gL / 20 * 6 + y1 - gL/20);
   vertex(x1, gL / 20 * 7 + y1 - gL/20);
   vertex(x2, gL / 20 * 8 + y1 - gL/20);
   vertex(x1, gL / 20 * 9 + y1 - gL/20);
   vertex(x2, gL / 20 * 10 + y1 - gL/20);
   vertex(x1, gL / 20 * 11 + y1 - gL/20);
   vertex(x2, gL / 20 * 12 + y1 - gL/20);
   vertex(x1, gL / 20 * 13 + y1 - gL/20);
   vertex(x2, gL / 20 * 14 + y1 - gL/20);
   vertex(x1, gL / 20 * 15 + y1 - gL/20);
   vertex(x2, gL / 20 * 16 + y1 - gL/20);
   vertex(x1, gL / 20 * 17 + y1 - gL/20);
   vertex(x2, gL / 20 * 18 + y1 - gL/20);
   vertex(x1, gL / 20 * 19 + y1 - gL/20);
   vertex((x2 - x1) / 2 + x1, y2 - gL/20*1.5);
   vertex((x2 - x1) / 2 + x1, y2);
   endShape();
   y2 = obj.pos.y;
   
   setDecke();
   drawDecke();

  
   
 }
  
  
  
  
  void setDecke() {
  deckeX1 = x1 - 30;
  deckeY = y1 - 20;
  deckeX2 = x2 + 30;
  deckeGes = x2 - x1 + 60;
  deckeY2 = y1;
  }
  
  void drawDecke() {
  stroke(50);
  strokeWeight(2);
  rectMode(CORNERS);
  rect(deckeX1, deckeY, deckeX2, deckeY2);
  
  line(deckeX1 + deckeGes/10*1, deckeY, deckeX1 + deckeGes/10*0, deckeY2);
  line(deckeX1 + deckeGes/10*2, deckeY, deckeX1 + deckeGes/10*1, deckeY2);
  line(deckeX1 + deckeGes/10*3, deckeY, deckeX1 + deckeGes/10*2, deckeY2);
  line(deckeX1 + deckeGes/10*4, deckeY, deckeX1 + deckeGes/10*3, deckeY2);
  line(deckeX1 + deckeGes/10*5, deckeY, deckeX1 + deckeGes/10*4, deckeY2);
  line(deckeX1 + deckeGes/10*6, deckeY, deckeX1 + deckeGes/10*5, deckeY2);
  line(deckeX1 + deckeGes/10*7, deckeY, deckeX1 + deckeGes/10*6, deckeY2);
  line(deckeX1 + deckeGes/10*8, deckeY, deckeX1 + deckeGes/10*7, deckeY2);
  line(deckeX1 + deckeGes/10*9, deckeY, deckeX1 + deckeGes/10*8, deckeY2);
  line(deckeX1 + deckeGes/10*10, deckeY, deckeX1 + deckeGes/10*9, deckeY2);
  }
  
  
  
  
  
  
  
  /*
void drawSpring(float x1, float y1, float x2, float y2) {
  // Потолок / точка крепления
  stroke(60);
  strokeWeight(3);
  line(x1 - 40, y1, x1 + 40, y1);

  // Линия пружины (зигзаг)
  int coils = 12;
  stroke(40, 90, 180);
  strokeWeight(2);
  noFill();
  beginShape();
  vertex(x1, y1);
  for (int i = 1; i < coils; i++) {
    float t = float(i) / coils;
    float py = lerp(y1, y2, t);
    float offset = (i % 2 == 0) ? -14 : 14;
    vertex(x1 + offset, py);
  }
  vertex(x2, y2);
  endShape(); 
 }
 */
}
