

  // If the platform is moving to the right and has reached the distance limit...
  if (dir == 1 && y >= start_y + distance)
  {
    // Change the direction to "left"
    dir = -1;
  }
  // If the platform is moving to the left and has reached the starting position...
  else if (dir == -1 && y <= start_y)
  {
    // Change the direction to "right"
    dir = 1;
  }

  // If the platform is moving to the right, add the speed to the x position
  if (dir == 1) y += spd;
  oPlayer.y +=spd;
  // If the platform is moving to the left, subtract the speed from the x position
   if (dir == -1) y -= spd;
  oPlayer.y -=spd;
  
 


