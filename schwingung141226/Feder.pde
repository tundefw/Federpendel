// Das ist die Klasse Feder. Sie hat eine Federkonstante, eine Laenge und eine Breite.
class Feder {
  private float federkonstante;
  private float laenge;
  private float breite;
  
  
// Konstruktor + Koerper erstellen
 Feder(float federkonstante, float laenge, float breite){
    this.federkonstante = federkonstante;
    this.laenge = laenge;
    this.breite = breite;
  }

  public float laenge(){
    return this.laenge;
  }
  
  public float breite(){
    return this.breite;
  }
  
  public float federkonstante(){
    return this.federkonstante;
  }

}    
