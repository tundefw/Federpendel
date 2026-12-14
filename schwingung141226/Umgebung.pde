class Umgebung {
  String name;
  float ortsfaktor;
  PImage hintergrund;
  
  Umgebung(String name){
    this.name = name;
  }
  
  public float ortsfaktor(){
    if (name.equals("Erde")){
      ortsfaktor = 9.81;
    }
    else if (name.equals("Mond")){
      ortsfaktor = 1.62;
    }
    else if (name.equals("Mars")){
      ortsfaktor = 3.17;
    }
    else {
      ortsfaktor = 9.81;
    }
    return ortsfaktor;
  }
  
  public void setHintergrund(){
     if (name.equals("Erde")){
      hintergrund = loadImage("erde.jpg");
    }
    else if (name.equals("Mond")){
      hintergrund = loadImage("mond.jpg");
    } 
    else if (name.equals("Mars")){
      this.hintergrund = loadImage("mars.png");
    }
  }
}
