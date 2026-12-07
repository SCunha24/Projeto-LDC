import processing.video.*;

Capture cam;

Population p;
ArrayList<Individual> individuals = new ArrayList<Individual>();

int num_posters = 10;
PImage[] img;

Grammar[] grammars;

//range das gramáticas
int starting = 9;
int finish = 0;

boolean clip = true;
boolean use_cam = false;
boolean animate_posters = false;

void setup() {
  size(1000, 700);
  background(0);

  PImage img1 = loadImage("feednplay1.png");
  PImage img2 = loadImage("feednplay2.png");
  PImage img3 = loadImage("feednplay3.png");

  if (use_cam) {
    printArray(Capture.list());
    cam = new Capture(this, Capture.list()[0]);
    cam.start();

    img = new PImage[] { img1, img2, img3, cam};
  } else {
    img = new PImage[] { img1, img2, img3};
  }

  grammars = new Grammar[names.length];
  for (int i = 0; i < names.length; i ++) {
    grammars[i] = new Grammar(axiom[i], rules[i], angles[i], iterations[i], directions[i]);
  }

  finish = grammars.length - 1;

  p = new Population(individuals);

  //range das gramáticas
  int met1 = int(random(num_methods));
  int met2 = int(random(num_methods));

  for (int i = 0; i < num_posters; i ++) {
    met1 = int(random(num_methods));
    met2 = int(random(num_methods));
    individuals.add(new Individual(grammars[int(random(starting, finish))], met1, met2));
  }
}


void draw() {
  background(0);
  p.draw_population();
  p.under_mouse();
  println(p.under_mouse());
}

void captureEvent(Capture c) {
  c.read();
}

void keyPressed() {
  if (key == 'k' || key == 'K') {
    //evolui população
  }

  if (key == 'm' || key == 'M') {
    for (int i = 0; i < individuals.size(); i ++) {
      DrawingMethod dm = individuals.get(i).t.dm1;
      dm.mode = (dm.mode + 1) % num_methods;
      dm.change_img();
    }
  }

  if (key == 'r' || key == 'R') {
    individuals.clear();
    for (int i = 0; i < num_posters; i ++) {
      individuals.add(new Individual(grammars[int(random(starting, finish))], int(random(num_methods)), int(random(num_methods))));
    }
  }

  if (key == 'c' || key == 'C') {
    clip = !clip;
  }

  if (key == '+') {
    for (int i = 0; i < num_posters; i ++) {
      Individual ind = individuals.get(i);
      if (ind.size < 3) {
        ind.size += 0.1;
      }
    }
  } else if (key == '-') {
    for (int i = 0; i < num_posters; i ++) {
      Individual ind = individuals.get(i);
      if (ind.size > 0.5) {
        ind.size -= 0.1;
      }
    }
  }

  if (keyCode == UP) {
    for (int i = 0; i < num_posters; i ++) {
      Individual ind = individuals.get(i);
      ind.size = random(0.5, 2.5);
    }
  } else if (keyCode == DOWN) {
    for (int i = 0; i < num_posters; i ++) {
      Individual ind = individuals.get(i);
      ind.size =  0.8;
    }
  }

  if (key == 'a' || key == 'A') {
    animate_posters = !animate_posters;
  }
}
