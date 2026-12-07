class Individual {
  float fitness = 0;
  color c;
  int palette;
  float x, y, w, h;
  Grammar g;
  Turtle t;
  float size;

  Individual (Grammar g, int md1, int md2) {
    this.g = g;
    size = random(0.5, 2.5);

    if (g.is_mixed()) {
      while (md2 == md1) {
        md2 = int(random(num_methods));
      }
    }

    this.palette = int(random(palettes.length));
    this.c = palettes[palette][0];
    DrawingMethod dm1 = new DrawingMethod(md1, palettes[palette][1]);
    DrawingMethod dm2 = new DrawingMethod(md2, palettes[palette][2]);

    String s = g.generate();
    this.t = new Turtle(s, g.generated_origins, g, dm1, dm2);
  }

  void draw_individual(float x, float y, int w, int h) {
    this.x = x;
    this.y = y;
    this.w = w;
    this.h = h;

    fill(c);
    noStroke();
    rect(this.x, this.y, this.w, this.h);

    t.draw_in(this.x, this.y, this.w, this.h, this.size);

    // legenda
    fill(150);
    noStroke();
    textAlign(LEFT, BOTTOM);
    textSize(10);
    
    String label = names[g.catalogue_index()] + "\nA: " + method_label(t.dm1);
    if (g.is_mixed()) {
      label = label + "   B: " + method_label(t.dm2);
    }
    fill(255);
    text(label, this.x, this.y + h * 1.1);
  }

  String method_label(DrawingMethod dm) {
    String m = method_names[dm.mode];
    if (dm.useImage && dm.mode != 9) {
      m = m + " (imagem)";
    }
    return m;
  }

  boolean is_under_mouse() {
    return mouseX >= this.x && mouseX <= this.x + this.w && mouseY >= this.y && mouseY <= this.y + this.h;
  }

  void highligth() {
    noFill();
    stroke(255, 0, 0);
    strokeWeight(5);
    rect(this.x, this.y, this.w, this.h);
    noStroke();
  }
}
