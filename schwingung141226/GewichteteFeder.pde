class GewichteteFeder {
  private Gewicht gewicht;
  private Feder feder;
  private float auslenkung;
  private float geschwindigkeit;
  
  GewichteteFeder(Gewicht g, Feder f){
    this.gewicht = g;
    this.feder = f;
    this.auslenkung = 0;
    this.geschwindigkeit = 0;
  }
  
  
  // Gleichgewichtsauslenkung berechnen: y0 = Fg / d 
  public float gleichgewichtsauslenkung(float ortsfaktor){
    return this.gewicht.gewichtskraft(ortsfaktor) / this.feder.federkonstante(); 
  }
  
  // Anfangszustand: Feder um kraft/d zusatzlich ausgelenkt, in Ruhe loslassen (kommt aus F = d/s -> s = F / d)
  public void startzustandSetzen(float kraft) {
    this.auslenkung = kraft / this.feder.federkonstante();
    this.geschwindigkeit = 0; // die Feder wird aus der Ruhe losgelassen, keine Anfangsgeschwindigkeit
  }
  
  // Ein Zeitschritt: a = -d/m * y -> v und y aktualisieren
  public void schritt(float dt){
    float beschleunigung = -this.feder.federkonstante() / this.gewicht.masse() * this.auslenkung;
    this.geschwindigkeit = this.geschwindigkeit + beschleunigung * dt;
    this.auslenkung = this.auslenkung + this.geschwindigkeit * dt;
  }
  
  public float jetzigelaenge(float ortsfaktor){
    return this.feder.laenge() + gleichgewichtsauslenkung(ortsfaktor) + this.auslenkung;
  }
  
  public float schwingung(){ 
    return this.auslenkung; //fuer den Graphen
  } 
  
  public Feder feder()
  {
    return this.feder;
  }
  
  // Periodendauer berechnen
  public float periodendauer(){
    return TWO_PI * sqrt(this.gewicht.masse() / this.feder.federkonstante());
  }
  
  // Frequenz berechnen
  public float frequenz(){
    return 1 / periodendauer();
  }
  
}

// Gesamtkraft berechnen
