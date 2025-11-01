class Obstacles extends objectsInGame {
  //1. Members : data stored for a player object - move horizontally and vertically in a specific speed and size
  int speedX = 5;
  int speedY = 5;
  int randSpeedX = (int)random(1,3);
  int randSpeedY = (int)random(1,3);
  PImage image1, image2, image3; //creates 3 variables to store an image file -a Class
  int imageCounter = 0;
  
  Obstacles(int size, PImage image1, PImage image2, PImage image3) { //2. Constructors
    super((int)random(0, width), (int)random(0, height), size);
    
    this.image1 = image1;
    this.image2 = image2;
    this.image3 = image3;
    
    image1.resize(size, size);     //resize the image
    image2.resize(size, size);     //resize the image
    image3.resize(size, size);     //resize the image
  }


  //3. Other Methods - to display and move
  //a method to display obstacles
  @Override
  void display() {  //draw an obstacle
  //choose the next image in sequence
    if (imageCounter>=0 && imageCounter < 10) //first 10 counts, show image1
      image(image1, x, y); //displays image variable at x,y
    else if (imageCounter>=10 && imageCounter <20) //2nd 10 counts show image2 ...
      image(image2, x, y);
    else if (imageCounter>=20 && imageCounter < 30) //2nd 10 counts show image3 ...
      image(image3, x, y); //displays image variable at x,y
    else if (imageCounter>=30 && imageCounter < 40)
      image(image3, x, y); //last image

    imageCounter = imageCounter+1;
    if (imageCounter>=40) //counter gets too big reset it 0
      imageCounter=0;
  }
  
  //a method to move obstacles randomly
  void randMove()
  {
    x = x - randSpeedX;
    y = y - randSpeedY;
  }
  
  //a method to and reach the top, bottom, left, and right of the sketch
  void bounceOffWalls()
  {
    if (x>width || x<0)
    {
      randSpeedX = - randSpeedX;
    }

    if (y>height || y<0)
    {
      randSpeedY = - randSpeedY;
    } 
  }
  
  //a method to update
  void update()
  {
    display();
    randMove();
    bounceOffWalls();
  }

  void moveLeft() //move obstacles leftwards
  {
    if (x>0)
    {
      x = x - speedX;
    }
  }

  void moveRight() //move obstacles rightwards
  {
    if (x<width)
    {
      x = x + speedX;
    }
  }

  void moveUp() //move obstacles upwards
  {
    if (y>0)
    {
      y = y - speedY;
    }
  }

  void moveDown() //move obstacles downwards
  {
    if (y<height)
    {
      y = y + speedY;
    }
  }
  
  
} //the end of the class
