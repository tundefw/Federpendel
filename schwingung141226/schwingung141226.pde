// alle Variablen deklarierern
Umgebung d_umgebung;
Feder d_feder;
Gewicht d_gewicht;
GewichteteFeder d_gewichtetefeder;
FederZeichner f1;
Decke d1;
Graph g1;
float kraft;

void setup() {
  size(1500, 1000);
  pixelDensity(1);
  
  // Objekte instanziieren
  d_umgebung = new Umgebung("Mond"); 
  d_feder = new Feder(100, 500, 120); 
  d_gewicht = new Gewicht(20); 
  d_gewichtetefeder = new GewichteteFeder(d_gewicht, d_feder);
  f1 = new FederZeichner(d_gewichtetefeder, d_umgebung); 
  g1 = new Graph(d_gewichtetefeder);
  d1 = new Decke(700, 800, 0, 20, 100);
  
  kraft = 2000;
  d_gewichtetefeder.startzustandSetzen(kraft);
  strokeWeight(4);
  frameRate(60);
  d1.setDecke();
  d_umgebung.setHintergrund();
  
}

void draw() {
  background(d_umgebung.hintergrund);
  noFill();
  float dt = 1.0/frameRate; //ein Schritt pro Bild = 1/60 s
  
  // Simulation
  d_gewichtetefeder.schritt(dt);
  f1.plot();
  d1.drawDecke(); 
  g1.werteSpeichern();
  g1.zeichnen();
  
  // Text
  fill(0);
  textSize(20);
  // Wichtige Groessen zeigen
  text("Masse: " + nf(d_gewicht.masse(), 0, 2) + "kg", 50, 50);
  text("Federkonstante: " + nf(d_feder.federkonstante(), 0, 2) + "N/m", 50, 80);
  text("Periodendauer: " + nf(d_gewichtetefeder.periodendauer(), 0, 2) + "s", 50, 110);
  text("Frequenz: " + nf(d_gewichtetefeder.frequenz(), 0, 2) + "Hz", 50, 140);
  text("Umgebung: " + d_umgebung.name, 1250, 50);
  text("Ortsfaktor: " + d_umgebung.ortsfaktor() + "m/s\u00B2", 1250, 80);
  // Titel fuer Graph
  text("y-t-Diagramm: ", 200, 700);
}
