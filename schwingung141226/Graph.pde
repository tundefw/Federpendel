class Graph {
  GewichteteFeder gewichtetefeder;
  float[] verlauf = new float[600];
  int gefuellt = 0;
  
  // Konstruktor
  Graph(GewichteteFeder gf){
    this.gewichtetefeder = gf;
  }
  
  // Werte speichern
  void werteSpeichern(){
    for (int k = 0; k < verlauf.length -1; k++) {
      verlauf[k] = verlauf[k+1];
    }
    verlauf[verlauf.length - 1] = this.gewichtetefeder.schwingung();
    if (gefuellt < verlauf.length) gefuellt++;
   }
  
  // Graph zeichnen
  void zeichnen(){
    if (gefuellt < 2) return;
    stroke(2);
    noFill();
    beginShape();
    for (int k = verlauf.length - gefuellt; k < verlauf.length; k++) {
      vertex(200 + (k - (verlauf.length - gefuellt)), 800 + verlauf[k]);
    }
    endShape();
  }
}

// Koordinatensystem einbauen??
