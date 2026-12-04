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
  line(spr.x2 + 50, spr.yMountingPoint + spr.restingLength, width, spr.yMountingPoint + spr.restingLength);
  line(spr.x2 + 70, spr.yMountingPoint, spr.x2 + 70, height - 200);
  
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
