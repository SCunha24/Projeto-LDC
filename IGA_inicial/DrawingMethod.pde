String[] method_names = {
  "fino", "grosso", "pontos", "círculos", "quadrados", "triângulos", "riscos", "ondas", "tipografia", "tipografia2"
};

int num_methods = method_names.length;

class DrawingMethod {
  int mode = 0;
  color ink;
  boolean useImage;
  String text = "RULEDBYGRAMMAR";

  int count = 0;
  int letter = 0;

  DrawingMethod(int mode, color ink) {
    this.mode = mode;
    this.ink = ink;
    this.useImage = random(1) < 0.5;
  }

  float px, py, pw, ph; // posição do cartaz

  float sx, sy; // no ecrã
  int ix, iy;  // na imagem
  float k; // escala imagem
  float s_tipo2 = random(5, 30);

  void reset(float px, float py, float pw, float ph) {
    count = 0;
    letter = 0;
    this.px = px;
    this.py = py;
    this.pw = pw;
    this.ph = ph;
  }

  int img_index = int(random(img.length));

  void change_img() {
    img_index = int(random(img.length));
  }

  void image_position(float l) {
    sx = screenX(0, -l / 2);
    sy = screenY(0, -l / 2);
    k = max(pw / img[img_index].width, ph / img[img_index].height);
    ix = int(img[img_index].width / 2 + (sx - (px + pw / 2)) / k);
    iy = int(img[img_index].height / 2 + (sy - (py + ph / 2)) / k);
  }

  void draw_shape(float l) {
    count ++;

    PImage im = img[img_index];
    boolean ready = im.width > 0;

    if (useImage && ready) {
      image_position(l);
    }

    color col = ink;
    if (useImage) {
      col = img[img_index].get(ix, iy);
    }

    if (mode == 0) {
      // linha - traço fino
      stroke(col);
      strokeWeight(1);
      line(0, 0, 0, -l);
    } else if (mode == 1) {
      // linha - traço grosso
      stroke(col);
      strokeWeight(max(2, l * 0.6));
      strokeCap(ROUND);
      line(0, 0, 0, -l);
    } else if (mode == 2) {
      // pontos
      float s = max(3, l * 0.8);
      if (every(s * 1.6, l)) {
        noStroke();
        fill(col);
        ellipse(0, -l / 2, s, s);
      }
    } else if (mode == 3) {
      // círculos
      float s = max(5, l * 1.2);
      if (every(s * 1.2, l)) {
        noFill();
        stroke(col);
        strokeWeight(1);
        ellipse(0, -l / 2, s, s);
      }
    } else if (mode == 4) {
      // quadrados
      float s = max(4, l * 0.9);
      if (every(s * 1.6, l)) {
        noStroke();
        fill(col);
        rectMode(CENTER);
        rect(0, -l / 2, s, s);
        rectMode(CORNER);
      }
    } else if (mode == 5) {
      // triângulos
      float s = max(4, l);
      if (every(s * 1.5, l)) {
        noStroke();
        fill(col);
        triangle(-s * 0.4, 0, s * 0.4, 0, 0, -s);
      }
    } else if (mode == 6) {
      // riscos
      float s = max(3, l * 0.8);
      if (every(2.5, l)) {
        stroke(col);
        strokeWeight(1);
        line(-s, -l / 2, s, -l / 2);
      }
    } else if (mode == 7) {
      // ondas
      noFill();
      stroke(col);
      strokeWeight(1);
      bezier(0, 0, l * 0.5, -l * 0.33, -l * 0.5, -l * 0.66, 0, -l);
    } else if (mode == 8) {
      // tipografia
      float s = max(7, l * 1.5);
      if (every(s * 0.9, l)) {
        fill(col);
        noStroke();
        textAlign(CENTER, CENTER);
        textSize(s);
        text(text.charAt(letter % text.length()), 0, -l / 2);
        letter ++;
      }
    } else if (mode == 9) {
      // tipografia 2
      if (animate_posters) {
        s_tipo2 = random(5, 30);
      }

      if (every(s_tipo2 * 0.9, l)) {
        fill(col);
        noStroke();
        textAlign(CENTER, CENTER);
        textSize(s_tipo2);
        text(text.charAt(letter % text.length()), 0, -l / 2);
        letter ++;
      }
    }
  }

  boolean every(float spacing, float l) {
    int n = max(1, round(spacing / l));
    return count % n == 0;
  }
}
