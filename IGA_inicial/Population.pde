class Population {
  int max_posters_per_row = 6;
  ArrayList<Individual> lineUp;

  int generations;

  Population (ArrayList<Individual> lineUp) {
    this.lineUp = lineUp;
  }

  void draw_population() {
    layout();
  }

  void layout() {
    int n = this.lineUp.size();
    int rows = ceil(n / float(max_posters_per_row));
    int cols = ceil(n / float(rows));
    float margin = 20;

    float cellW = (width - margin) / cols;
    float cellH = (height - margin) / rows;

    float H = cellH - margin;
    float W = H / 1.5;
    if (W > cellW - margin) {
      W = cellW - margin;
      H = W * 1.5;
    }

    for (int i = 0; i < n; i ++) {
      int col = i % cols;
      int row = i / cols;

      float posX = margin + col * cellW + (cellW - margin - W) / 2;
      float posY = margin + row * cellH + (cellH - margin - H) / 2;

      this.lineUp.get(i).draw_individual(posX, posY, int(W), int(H));
    }
  }

  int under_mouse() {
    for (int i = 0; i < lineUp.size(); i ++) {
      if (this.lineUp.get(i).is_under_mouse()) {
        this.lineUp.get(i).highligth();
        return i;
      }
    }
    return -1;
  }
}
