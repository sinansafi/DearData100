
import processing.event.*;

ArrayList<Observation> observations = new ArrayList<Observation>();
Observation selected = null;

// Maximum observations
final int MAX_OBSERVATIONS = 100;

// Scrolling
float scrollOffset = 0;
float maxScroll = 0;

// Category colours
color transport = color(65, 125, 180);
color nature = color(91, 145, 100);
color people = color(174, 112, 151);
color animals = color(220, 153, 65);


void setup() {
  size(1000, 700);
  smooth();
  surface.setTitle("Walking Through the Ordinary");
  loadData();
}

void draw() {
  background(247, 243, 232);

  drawHeading();
  drawLegend();

  updateScroll();

  // Observation viewing area
  clip(35, 205, 670, 455);

  drawRoute();
  drawObservations();

  noClip();

  // Fixed details panel
  drawPanel();

  fill(120);
  textSize(10);
  textAlign(LEFT);
  text("SCROLL TO EXPLORE", 45, 675);
}

// OBSERVATION CLASS

class Observation {
  int id;
  String date;
  String category;
  String description;

  float x, y;

  Observation(int id, String date, String category, String description) {
    this.id = id;
    this.date = date;
    this.category = category;
    this.description = description;
  }
}
