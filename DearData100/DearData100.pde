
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
  surface.setTitle("Walking Outside");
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
  addObservation(26, "06-12-2026", "people", "person waiting in queue");
  addObservation(27, "06-12-2026", "nature", "leaves falling of the tree");
  addObservation(28, "06-12-2026", "transport", "bus stopping at bus stop");
  addObservation(29, "06-12-2026", "animals", "birds on tree branches");
    addObservation(30, "07-12-2026", "people", "person carrying shopping bags to car");
  addObservation(31, "07-12-2026", "nature", "leaves flying around by wind");
  addObservation(32, "07-12-2026", "transport", "cars waiting at traffic");
  addObservation(33, "07-12-2026", "animals", "squirrel climbing tree");
  addObservation(34, "07-12-2026", "people", "person walking a dog in the park");
  addObservation(35, "07-12-2026", "nature", "tree branches swaying in strong wind");
  addObservation(36, "07-12-2026", "transport", "train approaching a railway platform");
  addObservation(37, "07-12-2026", "animals", "bird picking food from the ground");
  addObservation(38, "07-12-2026", "people", "person loading groceries into a shopping trolley");
  addObservation(39, "07-12-2026", "nature", "flowers moving gently in the breeze");
  addObservation(40, "07-12-2026", "transport", "bicycle parked beside a pavement");
  addObservation(41, "07-12-2026", "animals", "cat walking along a garden fence");
  addObservation(42, "07-12-2026", "people", "person waiting to cross the road");
  addObservation(43, "07-12-2026", "nature", "fallen leaves covering a footpath");
  addObservation(44, "07-12-2026", "transport", "delivery van reversing into a parking space");
  addObservation(45, "07-12-2026", "animals", "dog walking around the park");
  addObservation(46, "07-12-2026", "people", "person carrying a backpack while walking");
  addObservation(47, "07-12-2026", "nature", "tree leaves falling onto the pavement");
  addObservation(48, "07-12-2026", "transport", "motorcycle passing through a street");
  addObservation(49, "07-12-2026", "animals", "pigeon walking on floor");
  addObservation(50, "07-12-2026", "people", "person pushing a baby stroller");
  addObservation(51, "07-12-2026", "nature", "grass moving in the wind");
  addObservation(52, "08-12-2026", "people", "person walking while talking on the phone");
addObservation(53, "08-12-2026", "nature", "wet leaves sticking to the pavement");
addObservation(54, "08-12-2026", "transport", "car driving along a residential street");
addObservation(55, "08-12-2026", "animals", "dog walking around a tree");
addObservation(56, "08-12-2026", "people", "person riding a bicycle along the road");
addObservation(57, "08-12-2026", "nature", "branches moving in the wind");
addObservation(58, "08-12-2026", "transport", "bus turning at a junction");
addObservation(59, "08-12-2026", "animals", "pigeon searching for food on the pavement");
addObservation(60, "08-12-2026", "people", "person sitting on the grass");
addObservation(61, "08-12-2026", "nature", "water droplets on fallen leaves");
addObservation(62, "08-12-2026", "transport", "van driving past parked cars");
addObservation(63, "09-12-2026", "animals", "birds searching for food");
addObservation(64, "09-12-2026", "people", "person walking across pedestrian crossing");
addObservation(65, "09-12-2026", "nature", "leaves gathered by the tree");
addObservation(66, "09-12-2026", "transport", "cars waiting to turn into a road");
addObservation(67, "09-12-2026", "animals", "cat walking in front of its owner");
addObservation(68, "09-12-2026", "people", "person walking around with their backpack");
addObservation(69, "09-12-2026", "nature", "rain pouring on the grass");
addObservation(70, "09-12-2026", "transport", "train approaching the station");
addObservation(71, "09-12-2026", "animals", "cat sitting by window in a house");
addObservation(72, "09-12-2026", "people", "person sitting on bench in park reading a book");
addObservation(73, "09-12-2026", "nature", "heavy rain causing puddles on pavement");
addObservation(74, "09-12-2026", "transport", "car reversing out the driveway");
addObservation(75, "09-12-2026", "animals", "birds looking for food on ground");
addObservation(76, "09-12-2026", "people", "people queuing up for new restaurant");
addObservation(77, "09-12-2026", "nature", "ice on road due to cold weather");
addObservation(78, "09-12-2026", "transport", "car parking into carpark");
addObservation(79, "09-12-2026", "animals", "butterfly on leaf");
addObservation(80, "09-12-2026", "people", "person walking up stairs");
addObservation(81, "09-12-2026", "nature", "small plants growing by fence");
addObservation(82, "09-12-2026", "transport", "car turning at a junction");
addObservation(83, "09-12-2026", "animals", "bird flying between trees");
addObservation(84, "09-12-2026", "people", "person using umbrella in the rain");
addObservation(85, "09-12-2026", "nature", "icicles forming on fences");
addObservation(86, "09-12-2026", "people", "person folding a pushchair beside a parked car");
addObservation(87, "09-12-2026", "nature", "small branches caught in a puddle");
addObservation(88, "09-12-2026", "transport", "car tyres splashing through puddle");
addObservation(89, "09-12-2026", "animals", "squirrel balancing on a narrow garden fence");
addObservation(90, "09-12-2026", "people", "person adjusting the straps of a backpack");
addObservation(91, "09-12-2026", "nature", "water dripping from a tree branch");
addObservation(92, "09-12-2026", "transport", "car pulling into driveway");
addObservation(93, "09-12-2026", "animals", "birds on tree branches");
addObservation(94, "09-12-2026", "people", "person putting fuel in their cars");
addObservation(95, "09-12-2026", "nature", "flower petals scattered on the ground");
addObservation(96, "09-12-2026", "transport", "car stopping at zebra crossing to allow pedestrians to cross");
addObservation(97, "09-12-2026", "animals", "birds flying around the park");
addObservation(98, "09-12-2026", "people", "person carrying a parcel");
addObservation(99, "09-12-2026", "nature", "small branches on pavement");
addObservation(100, "09-12-2026", "transport", "van parked to deliver packages");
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
  text("A visual diagram of everyday observations", 42, 115);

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
  return 240 + (i / 5) * 100 - scrollOffset;
}

void updateScroll() {
  int rows = (int) ceil(observations.size() / 5.0);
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

// CATEGORY COLOURS

color categoryColour(String category) {
  if (category.equals("transport")) return transport;
  if (category.equals("nature")) return nature;
  if (category.equals("people")) return people;
  if (category.equals("animals")) return animals;

  return color(130);
}

// CATEGORY STATISTICS

int countCategory(String category) {
  int total = 0;

  for (Observation item : observations) {
    if (item.category.equals(category)) {
      total++;
    }
  }

  return total;
}

// DETAILS PANEL

void drawPanel() {
  fill(255, 252, 243);
  noStroke();
  rect(730, 210, 230, 390, 12);

  fill(47, 58, 47);
  textSize(16);
  textAlign(LEFT);
  text("FIELD NOTES", 750, 245);

  textSize(32);
  text(observations.size(), 750, 290);

  fill(120);
  textSize(10);
  text("TOTAL OBSERVATIONS", 752, 310);

  drawStat("TRANSPORT", transport, countCategory("transport"), 350);
  drawStat("NATURE", nature, countCategory("nature"), 385);
  drawStat("PEOPLE", people, countCategory("people"), 420);
  drawStat("ANIMALS", animals, countCategory("animals"), 455);

  stroke(210, 200, 181);
  line(750, 480, 940, 480);
  noStroke();

  if (selected != null) {
    drawSelected();
  }
}

void drawStat(String label, color c, int total, int y) {
  fill(c);
  ellipse(755, y - 4, 9, 9);

  fill(70);
  textSize(10);
  textAlign(LEFT);
  text(label, 770, y);

  textAlign(RIGHT);
  text(total, 930, y);
}

// SELECTED OBSERVATION

void drawSelected() {
  fill(categoryColour(selected.category));
  textAlign(LEFT);
  textSize(11);
  text("OBSERVATION #" + selected.id, 750, 515);

  fill(47, 58, 47);
  textSize(14);
  text(selected.category.toUpperCase(), 750, 545);

  fill(120);
  textSize(11);
  text(selected.date, 750, 570);

  fill(60);
  textSize(12);
  textAlign(LEFT, TOP);
  text(selected.description, 750, 580, 190, 65);
}
// CLICK INTERACTION

void mousePressed() {
  if (mouseX < 35 || mouseX > 705 || mouseY <205 || mouseY > 660) {
    return;
  }
  selected = null;

  for (Observation item : observations) {
    if (dist(mouseX, mouseY, item.x, item.y) < 22) {
      selected = item;
      break;
    }
  }
}

// Scrolling Mouse
void mouseWheel (MouseEvent event) {
  if (mouseX >= 35 && mouseX <= 705 && 
      mouseY >= 205 && mouseY <= 660) {
    scrollOffset += event.getCount() * 40;
    scrollOffset = constrain(scrollOffset, 0, maxScroll);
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

  void display() {
    color accent = categoryColour(category);
    
    if (selected == this) {
      fill(accent, 70);
      noStroke();
      ellipse(x, y, 50, 50);
    }
  
    fill(255);
    noStroke();
    ellipse(x, y, 36, 36);
  
    fill(accent);
    ellipse(x, y, 27, 27);
  
    fill(255);
    textAlign(CENTER, CENTER);
    textSize(11);
    text(id, x, y);
  }
}
