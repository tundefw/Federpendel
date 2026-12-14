public class Parameter {
  float rectx;
  float recty;
  float rectW;
  
  float recty2;
  float recty3;
  
  float rectx2;
  /*
  public PImage imgEarth;
  public PImage imgMars;
  public PImage imgMoon;
  public PImage bImg;
  */
  public String ga;
  public color bckg = #B4D5FF;
  
  Parameter(String ga){
    this.ga = ga;
  }
  
  public void displayParameter() {
  textAlign(RIGHT);
  textSize(20);
  fill(0);
  strokeWeight(1);
  //textFont("mono");
  noFill();
  fill(255);
  rectMode(CENTER);
  rectx = 1427;
  recty = 59;
  rectW = 15;
  rectx2 = rectx + 1.5*rectW;
  
  fill(255);
  rect(rectx, recty, rectW, rectW);
  rect(rectx2, recty, rectW, rectW);
  fill(0);
  text("Federkonstante D " + spr.D, rectx - rectW, recty + rectW/2);
  
  fill(255);
  recty2 = recty + 2*rectW;
  rect(rectx, recty2, rectW, rectW);
  //rect(rectx2, recty2, rectW, rectW);
  fill(0);
  text("Orstfaktor g " + ga + " " + frc.g, rectx - rectW, recty2 + rectW/2);
  
  fill(255);
  recty3 = recty2 + 2*rectW;
  rect(rectx, recty3, rectW, rectW);
  rect(rectx2, recty3, rectW, rectW);
  fill(0);
  text("Dämpfungskonstante k " + frc.damping, rectx - rectW, recty3 + rectW/2);
  }
  
  void mouseClick() {
//Federkonstante
    if (mouseX > rectx - rectW/2 && mouseX < rectx + rectW/2 && mouseY > recty - rectW/2 && mouseY < recty + rectW/2) {  
      spr.D = spr.D + 10;
    }
    if (mouseX > rectx2 - rectW/2 && mouseX < rectx2 + rectW/2 && mouseY > recty - rectW/2 && mouseY < recty + rectW/2) {
      spr.D = spr.D - 10;
    }
//Auslenkung
    if (mouseX > obj.pos.x - 30 && mouseX < obj.pos.x + 30 && mouseY > spr.yMountingPoint) {
      obj.pos.y = mouseY;
      obj.vy.set(0, 0);
      obj.ay.set(0, 0);
    }
//Ortsfaktor
    if (mouseX > rectx - rectW/2 && mouseX < rectx + rectW/2 && mouseY > recty2 - rectW/2 && mouseY < recty2 + rectW/2) {  
      if (ga == "Earth") {
        ga = "Mars";
        frc.g = 3.7;
        bckg = #FFBA64;
      }
      else if (ga == "Mars") {
        ga = "Moon";
        frc.g = 1.625;
        bckg = #CCCECE;
      }
      else if (ga == "Moon") {
        ga = "Earth";
        frc.g = 9.81;
        bckg = #B4D5FF;
      }
    }
//Deampfungskonstante
      if (mouseX > rectx - rectW/2 && mouseX < rectx + rectW/2 && mouseY > recty3 - rectW/2 && mouseY < recty3 + rectW/2) {
        frc.damping = frc.damping + 10;
      }
      if (mouseX > rectx2 - rectW/2 && mouseX < rectx2 + rectW/2 && mouseY > recty3 - rectW/2 && mouseY < recty3 + rectW/2 && frc.damping > 0) {
      frc.damping = frc.damping - 10;
      }
    //if () //bImg
  }
  
  void setImgBackgroud() {
    if (ga == "Earth") {
      //bImg = imgEarth;
      bckg = #B4D5FF;
    }
    if (ga == "Mars") {
      //bImg = imgMars;
      bckg = #FFBA64;
    }
    if (ga == "Moon") {
      //bImg = imgMoon;
      bckg = #CCCECE;
    }
  }
  
  void keyPress() {
    if (key == 'g') {
      if (ga == "Earth") {
        ga = "Mars";
        frc.g = 3.7;
      }
      else if (ga == "Mars") {
        ga = "Moon";
        frc.g = 1.625;
      }
      else if (ga == "Moon") {
        ga = "Earth";
        frc.g = 9.81;
      }
    }
    if (key == '0') {
      obj.vy.set(0, 0);
      obj.ay.set(0, 0);
    } 
  }
  
}
