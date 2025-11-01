abstract class objectsInGame
{
  //1. Members : data stored for a player object - move horizontally and vertically in a specific speed and size
  int x, y;
  int size;
  
  //2. Constructors
  objectsInGame(int x, int y, int size)
  {
    this.x = x;
    this.y = y;
    this.size = size;
  }
  
  //3. Other Methods
  abstract void display();
  
} //the end of the class
