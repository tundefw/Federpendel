// Die Decke ist da, wo wir die Feder ranhanegen. Sie dient nur der Grafik.
class Decke {
    
  float x1;
  float x2;
  float y1;
  float y2;
  float dGes; // Decke gesamt
  
  Decke(float x1, float x2, float y1, float y2, float deckeGes) {
  this.x1 = x1;
  this.x2 = x2;
  this.y1 = y1;
  this.y2 = y2;
  this.dGes = deckeGes;
  }
  
  void setDecke() {
  x1 = x1-30;
  y1 = y1-20;
  x2 = x2+30;
  dGes = dGes + 60;
  }
  
  void drawDecke() {
  stroke(50);
  strokeWeight(2);
  rectMode(CORNERS);
  rect(x1, y1, x2, y2);
  
  line(x1 + dGes/10*1, y1, x1 + dGes/10*0, y2);
  line(x1 + dGes/10*2, y1, x1 + dGes/10*1, y2);
  line(x1 + dGes/10*3, y1, x1 + dGes/10*2, y2);
  line(x1 + dGes/10*4, y1, x1 + dGes/10*3, y2);
  line(x1 + dGes/10*5, y1, x1 + dGes/10*4, y2);
  line(x1 + dGes/10*6, y1, x1 + dGes/10*5, y2);
  line(x1 + dGes/10*7, y1, x1 + dGes/10*6, y2);
  line(x1 + dGes/10*8, y1, x1 + dGes/10*7, y2);
  line(x1 + dGes/10*9, y1, x1 + dGes/10*8, y2);
  line(x1 + dGes/10*10, y1, x1 + dGes/10*9, y2);
  }
}
