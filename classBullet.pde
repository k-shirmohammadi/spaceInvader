class Bullet extends objectsInGame
{
  //1. Members : data stored for a player object - move horizontally and vertically in a specific speed and size
  int speed = 3;
  PImage image1;
  float bulletAngle; //store the initial rotation angle of bullet
  
  Rotatable bulletRotation; //declare an object from Rotateable class

  //2. Constructor
  Bullet(int x, int y, int size)
  {
    super(x, y, size);

    image1 = loadImage("bullet.png"); //loads an image from file and stores in the variable
    image1.resize(size, size);
    
    float dx = mouseX - x; //calculate the difference between x and mouseX
    float dy = mouseY - y; //calculate the difference between y and mouseY
    
    //normalise the vector (dx, dy)
    float mag = dist(x, y, mouseX, mouseY);
    if(mag != 0)
    {
      dx /= mag;
      dy /= mag;
    }
    
    //multiply by bullet's desired constant speed
    dx *= speed; //speed = 3
    dy *= speed; //speed = 3
    
    bulletRotation = new Rotatable(x, y, size, dx, dy); //allocate memory
    
    bulletAngle = bulletRotation.headingToRotationAngle(); //compute and store the initial angle of bullet
  }
  
  //3. Other methods
  //a method to display a bullet
  @Override
  void display()
  {
    bulletRotation.x = this.x; //update x position of rotateable to match x position of bullet
    bulletRotation.y = this.y; //update y position of rotateable to match y position of bullet
    
    //using the stored angle, draw bullet
    pushMatrix(); //store coords of everything on canvas
    translate(this.x, this.y); //move origin to centre of rotation, i.e. centre of this object
    rotate(radians(bulletAngle)); //rotate around x,y
    imageMode(CENTER); 
    image(image1, 0, 0); //displays image variable at 0,0
    popMatrix(); //put everything back, including the origin back at top left corner
  }

  //a method to move a bullet
  void move()
  {
    this.x += bulletRotation.speedX; //move bullet horizontally
    this.y += bulletRotation.speedY; //move bullet vertically
  }

  //a method to update
  void update()
  {
    display();
    move();
  }

  //a bolean function method to detect if a bullet has gone off screen
  boolean offScreen()
  {
    return this.y < 0; //has bullet gone off screen?
    //set it to null
  }

  //a boolean function method to detect collision between a bullet and an obstacle
  int shot(ArrayList<Obstacles> obstacles)
  {
    if (obstacles!=null)
    {
      for (int index = 0; index<obstacles.size(); index++) {
        Obstacles obstacle = obstacles.get(index);
        if (dist(x, y, obstacle.x, obstacle.y) < 25)
        {
          return index;
        }
      }
    }

    return -1;
  }
} //the end of the class
