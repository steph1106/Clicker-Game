int mode;
final int INTRO    = 0;
final int GAME     = 1;
final int PAUSE    = 2;
final int GAMEOVER = 3;
final int OPTIONS  = 4;

float x, y;   
float vx, vy; 
float d;     

int score;   
int lives;     
int highscore; 

int selectedMeme; 
float sliderY;    

void setup() {
  size(800, 600);
  mode = INTRO;

  d = 100;
  sliderY = 400; 
  selectedMeme = 0; 
  highscore = 0;   

  rectMode(CENTER);
  textAlign(CENTER, CENTER);
  
  reset(); 
}

void draw() {
  if (mode == INTRO) {
    drawIntro();
  } else if (mode == GAME) {
    drawGame();
  } else if (mode == PAUSE) {
    drawPause();
  } else if (mode == GAMEOVER) {
    drawGameOver();
  } else if (mode == OPTIONS) {
    drawOptions();
  }
}


void drawIntro() {
  background(200); 

  fill(0);
  textSize(50);
  text("CLICKER GAME", 400, 200); 

  fill(255);
  rect(300, 450, 150, 60);
  fill(0);
  textSize(24);
  text("Start", 300, 450);

  fill(255);
  rect(500, 450, 150, 60);
  fill(0);
  text("Options", 500, 450); 
}

void drawOptions() {
  background(200);
  
  fill(0);
  textSize(40);
  text("OPTIONS", 400, 80); 
  
  textSize(18);
  text("Select Target Design:", 400, 140); 

  for (int i = 0; i < 3; i++) {
    float boxX = 250 + (i * 150);
    float boxY = 220;
    
    if (selectedMeme == i) {
      stroke(255, 0, 0); 
      strokeWeight(4);
    } else {
      stroke(0);
      strokeWeight(2);
    }
    
    fill(255);
    rect(boxX, boxY, 100, 100);
    
    // Label placeholders
    fill(0);
    text("Meme " + i, boxX, boxY);
  }
  
  stroke(0);
  strokeWeight(2);

  line(200, 350, 200, 500); 
  fill(255);
  circle(200, sliderY, 20); 
 
  d = map(sliderY, 350, 500, 40, 150);
  
  fill(0);
  textSize(16);
  text("Adjust Size", 200, 330);

  text("Preview:", 450, 350);
  fill(255);
  circle(450, 420, d); 
  fill(0);
  text("Target " + selectedMeme, 450, 420);

  fill(255);
  rect(650, 450, 100, 50);
  fill(0);
  textSize(20);
  text("OK", 650, 450); 
}

void drawGame() {
  background(220);

  x = x + vx;
  y = y + vy;

  float r = d / 2;
  if (x - r < 0 || x + r > width) {
    vx = vx * -1; 
  }
  if (y - r < 0 || y + r > height) {
    vy = vy * -1; 
  }

  fill(255);
  circle(x, y, d);
  fill(0);
  textSize(16);
  text("Meme " + selectedMeme, x, y);

  fill(255);
  rect(60, 50, 50, 50);
  fill(0);
  rect(53, 50, 6, 20); 
  rect(67, 50, 6, 20); 

  textSize(20);
  text("Score: " + score, 150, 550); 
  text("Lives: " + lives, 650, 550); 
}

void drawPause() {
  fill(0);
  textSize(60);
  text("PAUSE", 400, 300); 

  fill(255);
  rect(60, 50, 50, 50);
  fill(0);
  triangle(50, 40, 50, 60, 75, 50); 
}

void drawGameOver() {
  background(255, 50, 50); 

  if (score > highscore) {
    highscore = score;
  }
  
  fill(255);
  textSize(60);
  text("GAME OVER", 400, 250); 
  
  textSize(30);
  text("High Score: " + highscore, 400, 350); 
  
  textSize(16);
  text("Click anywhere to reset", 400, 450); 
}

void reset() {
  x = width / 2; 
  y = height / 2; 
  vx = random(-4, 4); 
  vy = random(-4, 4); 

  if (abs(vx) < 1) vx = 3;
  if (abs(vy) < 1) vy = 3;
  
  score = 0; 
  lives = 3; 
}

void mousePressed() {
  
  if (mode == INTRO) {
    if (mouseX > 225 && mouseX < 375 && mouseY > 420 && mouseY < 480) {
      reset(); 
      mode = GAME;
    }
    else if (mouseX > 425 && mouseX < 575 && mouseY > 420 && mouseY < 480) {
      mode = OPTIONS;
    }
  } 
  
  else if (mode == OPTIONS) {
    for (int i = 0; i < 3; i++) {
      float boxX = 250 + (i * 150);
      float boxY = 220;
      if (mouseX > boxX - 50 && mouseX < boxX + 50 && mouseY > boxY - 50 && mouseY < boxY + 50) {
        selectedMeme = i;
      }
    }
    
    if (mouseX > 180 && mouseX < 220 && mouseY >= 350 && mouseY <= 500) {
      sliderY = mouseY;
    }
    
    if (mouseX > 600 && mouseX < 700 && mouseY > 425 && mouseY < 475) {
      mode = INTRO;
    }
  } 
  
  else if (mode == GAME) {
    if (mouseX > 35 && mouseX < 85 && mouseY > 25 && mouseY < 75) {
      mode = PAUSE; 
    } 
    else {  
      float distance = dist(mouseX, mouseY, x, y);
      
      if (distance < d / 2) {
        score = score + 1; 
        
       
        vx = vx * 1.1;
        vy = vy * 1.1;
      } 
      else {
        lives = lives - 1; 
        
        if (lives <= 0) {
          mode = GAMEOVER; 
        }
      }
    }
  } 
  
  else if (mode == PAUSE) {
    if (mouseX > 35 && mouseX < 85 && mouseY > 25 && mouseY < 75) {
      mode = GAME; 
    }
  } 
  
  else if (mode == GAMEOVER) {
    mode = INTRO;
  }
}
