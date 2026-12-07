ArrayList<Observation> observations = new ArrayList<Observation>();
Observation selected = null;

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
  drawRoute();
  drawObservations();
  drawPanel();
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

  // NEW OBSERVATIONS

  addObservation(21, "04-11-2026", "people", "Person pushing a shopping trolley");
  addObservation(22, "04-11-2026", "nature", "Flowers growing beside pavement");
  addObservation(23, "04-11-2026", "transport", "Delivery van parked outside a house");
  addObservation(24, "04-11-2026", "animals", "Cat walking on grass with owner");
  addObservation(25, "04-11-2026", "transport", "Bus driving on main road");
}

void addObservation(int id, String date, String category, String description) {
  observations.add(new Observation(id, date, category, description));
}
