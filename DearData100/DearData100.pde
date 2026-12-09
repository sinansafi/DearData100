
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
  drawLabels();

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
// ADD OBSERVATIONS

void loadData() {
  addObservation(1, "23-10-2026", "transport", "Bicycle locked on railing");
  addObservation(2, "23-10-2026", "nature", "Yellow leaves on tree");
  addObservation(3, "23-10-2026", "people", "Person walking with football");
  addObservation(4, "23-10-2026", "animals", "Squirrel climbing tree");
  addObservation(5, "25-10-2026", "people", "Person jogging in park");
  addObservation(6, "25-10-2026", "nature", "Fallen leaves on pavement");
  addObservation(7, "25-10-2026", "transport", "Car parked on street");
  addObservation(8, "26-10-2026", "people", "Person sitting on a bench");
  addObservation(9, "26-10-2026", "nature", "Fallen branch on ground");
  addObservation(10, "26-10-2026", "transport", "Bus at bus stop");
  addObservation(11, "26-10-2026", "transport", "Car at traffic light");
  addObservation(12, "26-10-2026", "animals", "Bird sitting on tree branch");
  addObservation(13, "31-10-2026", "people", "Person running with headphones");
  addObservation(14, "31-10-2026", "nature", "Clouds covering the sky");
  addObservation(15, "31-10-2026", "transport", "Bicycle leaning against wall");
  addObservation(16, "31-10-2026", "animals", "Bird walking on pavement");
  addObservation(17, "03-11-2026", "people", "Person carrying shopping bags");
  addObservation(18, "03-11-2026", "nature", "Plants growing beside wall");
  addObservation(19, "03-11-2026", "transport", "Car parked in driveway");
  addObservation(20, "03-11-2026", "animals", "Cat walking on pavement");

  addObservation(21, "04-11-2026", "people", "Person pushing a shopping trolley");
  addObservation(22, "04-11-2026", "nature", "Flowers growing beside pavement");
  addObservation(23, "04-11-2026", "transport", "Delivery van parked outside a house");
  addObservation(24, "04-11-2026", "animals", "Cat walking on grass with owner");
  addObservation(25, "04-11-2026", "transport", "Bus driving on main road");
}

void addObservation(int id, String date, String category, String description) {
  observations.add(new Observation(id, date, category, description));
}
// HEADING

void drawHeading() {
  fill(47, 58, 47);
  textAlign(LEFT);
  textSize(30);
  text("WHAT I SEE", 40, 55);
  text("ON MY WALKS.", 40, 88);

  fill(120);
  textSize(13);
  text("A visual diary of everyday observations", 42, 115);

  stroke(190, 180, 159);
  line(40, 140, 960, 140);
  noStroke();
}

//CATEGORY LABELS

void drawLabels() {
  drawLabelsItem(transport, "TRANSPORT", 55, 175);
  drawLabelsItem(nature, "NATURE", 220, 175);
  drawLabelsItem(people, "PEOPLE", 350,175);
  drawLabelsItem(animals, "ANIMALS", 470, 175);
}

void drawLabelsItem(color c, String label, int x, int y) {
  fill(c);
  ellipse(x, y, 12, 12);
  
  fill(60);
  textSize(11);
  textAlign(LEFT);
  text(label, x + 12, y + 4);
}

// WALKING ROUTE

float getX(int i) {
  return 65 + (i % 5) * 130;
}

float getY(int i) {
  return 240 + (i / 5) * 100;
}

void updateScroll() {
  int rows = (int) ceil(observations.size() / 5.9);
  float ContentHeight = rows * 100;
  maxScroll = max(0, ContentHeight - 420);
  scrollOffset = constrain(scrollOffset, 0, maxScroll);
}

void drawRoute() {
  stroke(210, 199, 178);
  strokeWeight(3);
  noFill();

  for (int i = 0; i < observations.size() - 1; i++) {
    line(getX(i), getY(i), getX(i + 1), getY(i + 1));
  }

  strokeWeight(1);
  noStroke();
}

// DISPLAY OBSERVATIONS

void drawObservations() {
  for (int i = 0; i < observations.size(); i++) {
    Observation item = observations.get(i);

    item.x = getX(i);
    item.y = getY(i);

    item.display();
  }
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
