class Grammar {
  String axiom;
  String[][] rules;
  float angle;  // ângulo das rotações
  int iterations;
  float direction; // direção inicial em graus (-90 = para cima)
  
  String generated_origins = "";

  Grammar(String axiom, String[][] rules, float angle, int iterations, float direction) {
    this.axiom = axiom;
    this.rules = rules;
    this.angle = angle;
    this.iterations = iterations;
    this.direction = direction;

  }

  String generate() {
    String s = axiom;
    String o = repeat_char('A', axiom.length());  // o axioma conta como A

    for (int i = 0; i < iterations; i ++) {
      String[] next = rewrite(s, o);
      s = next[0];
      o = next[1];
    }
    generated_origins = o;
    return s;
  }

  String[] rewrite(String s, String o) {
    String[] rule_origins = rule_origins();
    StringBuilder next = new StringBuilder();
    StringBuilder next_o = new StringBuilder();

    for (int i = 0; i < s.length(); i ++) {
      char c = s.charAt(i);

      int j = rule_index(c);
      if (j < 0) {
        next.append(c);
        next_o.append(o.charAt(i));
      } else {
        next.append(rules[j][1]);
        next_o.append(rule_origins[j]);
      }
    }
    return new String[] {next.toString(), next_o.toString()};
  }

  int rule_index(char c) {
    for (int j = 0; j < rules.length; j ++) {
      if (c == rules[j][0].charAt(0)) {
        return j;
      }
    }
    return -1;
  }

  int catalogue_index() {
    for (int i = 0; i < grammars.length; i ++) {
      if (grammars[i] == this) {
        return i;
      }
    }
    return -1;
  }

  String[] rule_origins() {
    int i = catalogue_index();
    if (i >= 0) {
      return origins[i];
    }
    String[] all_a = new String[rules.length];
    for (int j = 0; j < rules.length; j ++) {
      all_a[j] = repeat_char('A', rules[j][1].length());
    }
    return all_a;
  }

  boolean is_mixed() {
    String[] ro = rule_origins();
    for (int j = 0; j < ro.length; j ++) {
      if (ro[j].indexOf('B') >= 0) {
        return true;
      }
    }
    return false;
  }

  String repeat_char(char c, int n) {
    StringBuilder b = new StringBuilder();
    for (int i = 0; i < n; i ++) {
      b.append(c);
    }
    return b.toString();
  }
}
