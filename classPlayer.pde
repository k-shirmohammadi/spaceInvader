class Player extends objectsInGame
{
  //1. Members : data stored for a player object
  PImage image1; //create 1 variable to store an image file -a Class
  float angleInDeg; //store the initial rotation angle of player
  
  Rotatable playerRotation; //declare an object from Rotateable class

  Player(int x, int y) //2. Constructor
  {
    super(x, y, 50);

    image1 = loadImage("skyBlanc.png"); //loads an image from file and stores in the variable
    image1.resize(size, size);
    
    playerRotation = new Rotatable(this.x, this.y, this.size, 0, 0); //allocate memory
  }

  //3. Other Methods
  //a method to display a player
  @Override
  void display() //draw a player
  {
    playerRotation.x = this.x; //update x position of rotateable to match x position of player
    playerRotation.y = this.y; //update y position of rotateable to match y position of player
    
    playerRotation.speedX = mouseX - this.x; //speedX points to the mouse to track
    playerRotation.speedY = mouseY - this.y; //speedY points to the mouse to track
    
    angleInDeg = playerRotation.headingToRotationAngle(); //compute and store the initial angle of player
    
    pushMatrix(); //store coords of everything on canvas
    translate(this.x, this.y); //move origin to centre of rotation, i.e. centre of this object
    rotate(radians(angleInDeg)); //rotate around x,y
    imageMode(CENTER);
    image(image1, 0, 0); //displays image variable at 0,0
    popMatrix(); //put everything back, including the origin back at top left corner
  }

  //a boolean function method to detect collision between a player and an obstacle
  boolean collided(ArrayList<Obstacles> obstacles)
  {
    if (obstacles!=null)
    {
      for (Obstacles obstacle : obstacles) { //Loop for obstacles
        if (dist(x, y,
          obstacle.x, obstacle.y) <25)
          return true;
      }
    }
    return false;
  }
  
} //the end of the class
