class FederZeichner {
  GewichteteFeder gewichteteFeder;
  Umgebung umgebung;
  
  FederZeichner(GewichteteFeder gw, Umgebung ug) {
    this.gewichteteFeder = gw;
    this.umgebung = ug;
   }
 
  
  public void plot(){
    strokeWeight(4); // Dicke der Feder
    stroke(0);
    float gesamtLaenge = gewichteteFeder.jetzigelaenge(this.umgebung.ortsfaktor()); 
    float gl = gesamtLaenge; // Abkuerzung
    float y1 = 20; 
    float y2 = y1 + gl;
    float ab = y1 - gl/20; // Abschnitt
    float x1 = 700;
    float x2 = x1 + this.gewichteteFeder.feder.breite();
    // Punkte verbinden, um eine Feder darzustellen
    beginShape();
    vertex((x2 - x1) / 2 + x1, y1);
    vertex(x2, gl/20 * 2 + ab);
    vertex(x1, gl/20 * 3 + ab);
    vertex(x2, gl/20 * 4 + ab);
    vertex(x1, gl/20 * 5 + ab);
    vertex(x2, gl/20 * 6 + ab);
    vertex(x1, gl/20 * 7 + ab);
    vertex(x2, gl/20 * 8 + ab);
    vertex(x1, gl/20 * 9 + ab);
    vertex(x2, gl/20 * 10 + ab);    
    vertex(x1, gl/20 * 11 + ab);
    vertex(x2, gl/20 * 12 + ab);
    vertex(x1, gl/20 * 13 + ab);
    vertex(x2, gl/20 * 14 + ab);
    vertex(x1, gl/20 * 15 + ab);
    vertex(x2, gl/20 * 16 + ab);
    vertex(x1, gl/20 * 17 + ab);
    vertex(x2, gl/20 * 18 + ab);
    vertex(x1, gl/20 * 19 + ab);
    vertex((x2 - x1) / 2 + x1, y2 - gl/20);
    endShape(); 
    circle((700 + x2)/2, y2, 50);
  }   
  
}
