class Turtle {
  String s;
  String o;
  Grammar g;
  DrawingMethod dm1;
  DrawingMethod dm2;

  float minX, minY, maxX, maxY;
  float bw, bh, cx, cy; // tamanho e centro da forma

  Turtle (String s, String o, Grammar g, DrawingMethod dm1, DrawingMethod dm2) {
    this.s = s;
    this.o = o;
    this.g = g;
    this.dm1 = dm1;
    this.dm2 = dm2;
    measure_shape();
  }

  void walk(float l, boolean draw) {
    for (int i = 0; i < this.s.length(); i ++) {
      char c = this.s.charAt(i);

      if (c == 'F' || c == 'G') {
        if (draw) {
          if (which_method(i) == 'A') {
            this.dm1.draw_shape(l);
          } else {
            this.dm2.draw_shape(l);
          }
        }
        translate(0, -l);
        if (!draw) {
          measure();
        }
      } else if (c == 'f') {
        translate(0, -l);
        if (!draw) {
          measure();
        }
      } else if (c == '+') {
        rotate(-radians(this.g.angle));
      } else if (c == '-') {
        rotate(radians(this.g.angle));
      } else if (c == '[') {
        pushMatrix();
      } else if (c == ']') {
        popMatrix();
      }
    }
  }

  char which_method(int i) {
    if (i < this.o.length()) {
      return this.o.charAt(i);
    }
    return 'A';
  }

  void measure() {
    float sx = screenX(0, 0);
    float sy = screenY(0, 0);
    minX = min(minX, sx);
    maxX = max(maxX, sx);
    minY = min(minY, sy);
    maxY = max(maxY, sy);
  }


  void measure_shape() {
    minX = 0;
    maxX = 0;
    minY = 0;
    maxY = 0;
    pushMatrix();
    resetMatrix();
    rotate(radians(g.direction + 90));
    walk(1, false);
    popMatrix();
    bw = max(maxX - minX, 0.001);
    bh = max(maxY - minY, 0.001);
    cx = (minX + maxX) / 2;
    cy = (minY + maxY) / 2;
  }

  void draw_in(float px, float py, float pw, float ph, float size) {
    float l = size * min(pw / bw, ph / bh);

    dm1.reset(px, py, pw, ph);
    dm2.reset(px, py, pw, ph);

    if (clip) {
      clip(px, py, pw, ph);
    }

    pushMatrix();
    translate(px + pw / 2 - cx * l, py + ph / 2 - cy * l);
    rotate(radians(g.direction + 90));
    walk(l, true);
    popMatrix();

    noClip();
  }
}
