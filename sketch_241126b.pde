//declare objects
Player player1;
ArrayList<Obstacles> obstacles = new ArrayList<Obstacles>();
ArrayList<Bullet> bullets = new ArrayList<Bullet>();

PImage chicken1, chicken2, chicken3;
PImage backgroundImg;
int bgY=0; //global variable background location

final int PLAYING = 0;
final int GAMEOVER = 1;
int gameMode = PLAYING;

//control spawn timing of obstacles (chickens)
int spawnTimeRange = 120; //spawn an obstacle (chicken) in 120 fps
int lastSpawnFrame  = 0; //check the last spawn of an obstacle (chicken)
void setup() //runs once at the start - initialise things - objects and etc
{
  size(500, 500); //a 500x500 sketch
  
  chicken1 = loadImage("chicken1.png");   //loads an image from file and stores in the variable
  chicken2 = loadImage("chicken2.png");   //loads an image from file and stores in the variable
  chicken3 = loadImage("chicken3.png");   //loads an image from file and stores in the variable
  backgroundImg = loadImage("gamebackground.png"); //loads an image from file and stores in the variable

  player1 = new Player(width/2, height/2); //allocate memory

  for (int i = 0; i <4; i++) {
    obstacles.add(new Obstacles(40, chicken1, chicken2, chicken3));
  }
}


void draw() //runs every 60th of a second - animation
{
  switch(gameMode)
  {
    case PLAYING:
    scrollingBackground();
    //check if it's time to add a new obstacle
    if (frameCount - lastSpawnFrame > spawnTimeRange)
    {
      obstacles.add(new Obstacles(40, chicken1, chicken2, chicken3)); //add an obstacle
      lastSpawnFrame = frameCount;
    }

    //a backward loop to remove items
    for (int i = bullets.size() - 1; i >= 0; i--)
    {
      Bullet b = bullets.get(i);
      b.update(); //update bullet

      //bullet went off screen? remove it
      if (b.offScreen())
      {
        bullets.remove(i);
      }

      //any obstacle is shot by a bullet? remove both
      int hitIn = b.shot(obstacles);
      if (hitIn != -1)
      {
        obstacles.remove(hitIn);
        bullets.remove(i);
      }
    }

    //draw things, possibly move things, has been any collisions?
    for (int i = 0; i <obstacles.size(); i++) {
      obstacles.get(i).update();
    }
    
    if(keyPressed)
    {
     if(keyCode == LEFT)
     {
       //move all obstacles right
       for (int i = 0; i <obstacles.size(); i++)
       {
         obstacles.get(i).moveRight();
       }
     }
     
     if(keyCode == RIGHT)
     {
       //move all obstacles left
       for (int i = 0; i <obstacles.size(); i++)
       {
         obstacles.get(i).moveLeft();
       }
     }
     
     if(keyCode == UP)
     {
       //move all obstacles down
       for (int i = 0; i <obstacles.size(); i++)
       {
         obstacles.get(i).moveDown();
       }
     }
     
     if(keyCode == DOWN)
     {
       //move all obstacles up
       for (int i = 0; i <obstacles.size(); i++)
       {
         obstacles.get(i).moveUp();
       }
     }     
    }

    if (player1 != null)
    {
      player1.display();
      //has player collided with any obstacle
      if (player1.collided(obstacles))
      {
        print("Hit");
        player1=null;
        gameMode = GAMEOVER; //switch to GAMEOVER
      }
    }
    break;
    case GAMEOVER:
    background(200);
    textSize(50);
    textAlign(CENTER);
    text("You Lost", width/2, height/2);
    textSize(25);
    text("Press space key to restart", width/2, height/2+40);
    break;
  }
}

void scrollingBackground()
{
  //scrolling background image
  image(backgroundImg, 0, bgY); //draw image to fill the canvas
  //draw image again above the canvas
  image(backgroundImg, 0, bgY-backgroundImg.height);
  bgY = bgY + 4;
  if (bgY >= backgroundImg.height) //if first image completely off the canvas
  {
    bgY=0; //reset back to initial value background
  }
}

void keyPressed() //runs every time a key is pressed
{
  //which key was pressed from arrow keys
  //move all obstacles appropriate direction
  if (keyCode == LEFT)
  {
    //move all obstacles right
  }
  if (keyCode == RIGHT)
  {
    //move all obstacles left
  }
  if (keyCode == UP)
  {
    //move all obstacles down
  }
  if (keyCode == DOWN)
  {
    //move all obstacles up
  }

  //did player fire a bullet?
  if (keyCode == ' ' && player1 != null) //spacebar pressed
  {
    for (int i = 0; i <obstacles.size(); i++)
    {
      Bullet aBullet = new Bullet(player1.x, player1.y, 30);
      aBullet.update(); //move a new bullet upwards
      bullets.add(aBullet); //add another bullet to the array list of bullets
    }
  }

  //if space key is pressed, restart the game
  if (gameMode == GAMEOVER && key == ' ')
  {
    player1 = new Player(width/2, height/2); //allocate memory
    obstacles = new ArrayList<Obstacles>(); //allocate memory
    bullets = new ArrayList<Bullet>(); //allocate memory
    for (int i = 0; i <4; i++) {
      obstacles.add(new Obstacles(40, chicken1, chicken2, chicken3));
    }
    gameMode = PLAYING; //set gameMode to PLAYING
  }
}
