double gbLeft(double plan, double used) {
  return plan - used;
}

double gbPerDay(double gbLeft, int daysLeft) {
  if (daysLeft <= 0) {
    return 0;
  }
  return gbLeft / daysLeft;
}

double mbpsToMBps(double mbps) {
  return mbps / 8;
}

double gbToMb(double gb) {
  return gb * 1000;
}

double downloadMinutes(double sizeMB, double speedMBps) {
  if (speedMBps <= 0) {
    return 0;
  }
  return sizeMB / speedMBps / 60;
}

const int cycleDays = 30;

int daysLeft(int currentDay) {
  return cycleDays - currentDay;
}

bool willFinishEarly(double used, int currentDay, double gbPerDay) {
  if (currentDay <= 0) {
    return false;
  }
  return used / currentDay > gbPerDay;
}

