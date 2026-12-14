class Mass {
  float m;
  PVector pos;
  PVector vy;
  PVector ay;
  float y;
  
  Mass(float m, float startX, float startY) {
    this.m = m;
    this.pos = new PVector(startX, startY);
    this.vy = new PVector(0, 0);
    this.ay = new PVector(0, 0);
    this.y = this.pos.y;
  }


  // Geschwindigkeitsänderung pro dt
  void move(float dt) {
    vy.add(PVector.mult(ay, dt));
    pos.add(PVector.mult(vy, dt));
    y = pos.y; // синхронизируем отдельную переменную y с текущей координатой
  }


  // 2.N.A.: a = F / m
  void accel(PVector force) {
    ay = PVector.div(force, m);
  }


  void drawMass() {
    fill(255);
    stroke(0);
    strokeWeight(2);
    ellipse(pos.x, y, 36, 36);
  }
}
