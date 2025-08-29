
PVector posCirculo;
int y=0;
int x=0;
int diametro=75;
float velocidadY=6;
float velocidadX = 3.1;
color colorRect;

void setup(){
size(600,600);
rectMode(CENTER);
posCirculo = new PVector(width/2,height/2);
}

public void draw(){
 background(255);
 fill(colorRect);
 posCirculo.y += velocidadY;
 posCirculo.x += velocidadX;
 
if (posCirculo.y > height - diametro/2 || posCirculo.y < diametro/2){
velocidadY *= -1;
colorRect = color(random(255),random(255),random(255));
}
else if(posCirculo.x > width - diametro/2 || posCirculo.x < diametro/2){
velocidadX *= -1;
colorRect = color(random(255),random(255),random(255));
}

 
 
 circle(posCirculo.x,posCirculo.y,diametro);
 
}
