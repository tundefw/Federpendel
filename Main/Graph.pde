class Graph {
  int maxPoints = width - int(spr.x2);
  FloatList history;
  float yp;
  
  Graph() {
  history = new FloatList();
  }
  
  void updateHistory() {
  yp = obj.pos.y;
  history.append(yp);
  
  if (history.size() > maxPoints) {
    history.remove(0);
  }
  }
  
  void drawGraph() {
  noFill();
  spr.restingPosY = spr.yMountingPoint + spr.restingLength + (obj.m * frc.g)/spr.D; //Ruhelage = Fg + Fspann = m * g - (-D) * y = 0 // y = pos.y - Federleange - Decke
  line(spr.x2 + 70, spr.restingPosY, width, spr.restingPosY);
  line(spr.x2 + 70, 50, spr.x2 + 70, height - 50);
  
  beginShape();
  for (int i = 0; i < history.size(); i++ ) {
  float yp = history.get(i);
  float remapX = map(i, 0, width, width, spr.x2 - 370); //370?
  vertex(remapX, yp);
  //vertex(i + spr.x2 + 70, yp);
  }
  endShape();
  }
 
}
