
PVector posCirculo1;
PVector posCirculo2;

float velocidadY1 = 6;
float velocidadX1 = 3.1;

float velocidadY2 = -4.5;
float velocidadX2 = 2.7;

int diametro = 75;

color colorCirculo1;
color colorCirculo2;

void setup(){
  size(600,600);
  rectMode(CENTER);
  posCirculo1 = new PVector(width/3, height/2);
  posCirculo2 = new PVector(2*width/3, height/2);
  colorCirculo1 = color(#4D03FF);
  colorCirculo2 = color(#FF2E2E);
}

void draw(){
  background(255);

  posCirculo1.y += velocidadY1;
  posCirculo1.x += velocidadX1;

  if (posCirculo1.y > height - diametro/2 || posCirculo1.y < diametro/2){
    velocidadY1 *= -1;
    colorCirculo1 = color(random(255), random(255), random(255));
  }
  if (posCirculo1.x > width - diametro/2 || posCirculo1.x < diametro/2){
    velocidadX1 *= -1;
    colorCirculo1 = color(random(255), random(255), random(255));
  }

  posCirculo2.y += velocidadY2;
  posCirculo2.x += velocidadX2;

  if (posCirculo2.y > height - diametro/2 || posCirculo2.y < diametro/2){
    velocidadY2 *= -1;
    colorCirculo2 = color(random(255), random(255), random(255));
  }
  if (posCirculo2.x > width - diametro/2 || posCirculo2.x < diametro/2){
    velocidadX2 *= -1;
    colorCirculo2 = color(random(255), random(255), random(255));
  }

  fill(colorCirculo1);
  circle(posCirculo1.x, posCirculo1.y, diametro);

  fill(colorCirculo2);
  circle(posCirculo2.x, posCirculo2.y, diametro);
}
