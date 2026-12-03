local poses = {
  idle = {
    face = "normal",
    head = {0, 0, 0}, body = {0, 0, 0},
    leftArm = {0, 0, 0}, rightArm = {0, 0, 0},
  },
  greet = {
    face = "happy",
    head = {0, 0, 0}, body = {0, 0, 0},
    leftArm = {0, 0, 0}, rightArm = {-120, 80, 0},
  },
  think = {
    face = "question",
    head = {0, 15, 15}, body = {0, 0, 0},
    leftArm = {0, 0, 0}, rightArm = {-90, -30, 0},
  },
  sad = {
    face = "sad",
    head = {25, 0, 0}, body = {0, 0, 0},
    leftArm = {0, 0, 10}, rightArm = {0, 0, -10},
  },
}
return poses
