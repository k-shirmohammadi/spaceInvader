class Rotatable
{
  int x,y;
  float speedX, speedY;
  int size;
    
  Rotatable(int x, int y, int size, float dx, float dy)
  {
    this.x = x;
    this.y = y;
    this.size = size;
    this.speedX = dx;
    this.speedY = dy;
  }
  
 //draws a rotated object
  void renderRotated(float angleDegrees) 
  {
    float angleRadians = radians(angleDegrees);
    imageMode(CENTER); //use this version for a PImage
    pushMatrix(); //store coords of everything on canvas
    translate(this.x, this.y); //move origin to centre of rotation, i.e. centre of this object
    rotate(angleRadians); //rotate around x,y
    popMatrix(); //put everything back, including the origin back at top left corner
  }
  
  //calculate angle(degrees) for rotate command from speedX,speedY values
  float headingToRotationAngle()
  {
    return headingTo(x+(int)(100*this.speedX), y+(int)(100*this.speedY));
  }

  //calculate angle(degrees) for rotate command for heading towards a distant point
  float headingTo(int towardsX, int towardsY)
  {
    float xDist = towardsX-this.x;
    float yDist = towardsY-this.y;
    float degrees=0.0;
    if (yDist<0)
      degrees = degrees( atan( (xDist)/(-yDist) ));
    if (yDist>0 )
      degrees = 180.0+degrees(atan( (-xDist)/(yDist) ));

    return degrees;
  }
}
