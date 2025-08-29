PVector posCirculo1;
PVector posCirculo2;
PVector posCirculo3;

float velocidadY1 = 6;
float velocidadX1 = 3.1;

float velocidadY2 = -4.5;
float velocidadX2 = 2.7;

float velocidadY3 = 5.2;
float velocidadX3 = -3.8;

int diametro = 75;

color colorCirculo1;
color colorCirculo2;
color colorCirculo3;

void setup(){
  size(600,600);
  rectMode(CENTER);
  posCirculo1 = new PVector(width/4, height/2);
  posCirculo2 = new PVector(width/2, height/2);
  posCirculo3 = new PVector(3*width/4, height/2);
  colorCirculo1 = color(#4D03FF);
  colorCirculo2 = color(#FF2E2E);
  colorCirculo3 = color(#00C853);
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

  posCirculo3.y += velocidadY3;
  posCirculo3.x += velocidadX3;
  if (posCirculo3.y > height - diametro/2 || posCirculo3.y < diametro/2){
    velocidadY3 *= -1;
    colorCirculo3 = color(random(255), random(255), random(255));
  }
  if (posCirculo3.x > width - diametro/2 || posCirculo3.x < diametro/2){
    velocidadX3 *= -1;
    colorCirculo3 = color(random(255), random(255), random(255));
  }

  fill(colorCirculo1);
  circle(posCirculo1.x, posCirculo1.y, diametro);

  fill(colorCirculo2);
  circle(posCirculo2.x, posCirculo2.y, diametro);

  fill(colorCirculo3);
  circle(posCirculo3.x, posCirculo3.y, diametro);
}
