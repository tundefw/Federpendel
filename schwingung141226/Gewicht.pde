// Das ist die Klasse Gewicht. Ein Gewicht hat eine Masse und zusaetzlich noch eine eigene Gewichtskraft, je nachdem wo man sich befindet.
class Gewicht {
  private float masse;
  
// Konstruktor 
   Gewicht(float masse){
    this.masse = masse;
  } 
  
  public float masse(){
    return this.masse;
  }
  
  public float gewichtskraft(float ortsfaktor){
    return this.masse * ortsfaktor; //ortsfaktor von umgebung
  }
}
  
