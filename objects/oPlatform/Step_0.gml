

  // If the platform is moving to the right and has reached the distance limit...
  if (dir == "right" && x >= start_x + distance)
  {
    // Change the direction to "left"
    dir = "left";
  }
  // If the platform is moving to the left and has reached the starting position...
  else if (dir == "left" && x <= start_x)
  {
    // Change the direction to "right"
    dir = "right";
  }

  // If the platform is moving to the right, add the speed to the x position
  if (dir == "right") x += spd;
  // If the platform is moving to the left, subtract the speed from the x position
  else if (dir == "left") x -= spd;
  
 


