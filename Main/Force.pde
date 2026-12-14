public class Force {
  public float g;
  PVector Ftotal = new PVector(0, 0);
  float damping = 0;
  
  Force(float g) {
    this.g = g;
  }
  
  public void calculateYForce() {
    Ftotal.set(0, 0);
    PVector Fg = new PVector(0, obj.m * g); // Fg = m * g
    float y = obj.pos.y;
    float deflection = y - spr.yMountingPoint - spr.restingLength;
    PVector Fspann = new PVector(0, -spr.D * deflection); //Fspann = -D * y
    PVector Fdamping = PVector.mult(obj.vy, -damping); //Fd()dämpfung = -k * v

    Ftotal.add(Fg);
    Ftotal.add(Fspann);
    Ftotal.add(Fdamping);
  }
  

}    
