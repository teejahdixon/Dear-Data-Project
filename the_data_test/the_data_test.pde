String[] dataSheet;
String[][] data;
color [][] sketchColours;
float [][] levelsArray;
color type1 = color(0);
color type2 = color(0);
float level1 = 0;
float level2 = 0;

//----------------------------------------
//----------------------------------------
//----------------------------------------

void setup() {
  dataSheet = loadStrings("Tables(Sheet1).csv");
  data = new String [dataSheet.length][];

  size(850, 930);
  for (int i=0; i<data.length; i++) {
    String [] dataItems = split(dataSheet[i], ",");
    data [i] = new String [dataItems.length];
    for (int d=0; d< dataItems.length; d++) {
      data[i][d] = dataItems[d];
    }
  }




  sketchColours = new color[dataSheet.length][2];
  levelsArray = new float [dataSheet.length][2];
  //
  for (int i=0; i<data.length; i++) {
    if (data[i][1].equals("Psychic")) {
      type1 = color(255, 132, 168);
    } else if (data[i][1].equals("Fire")) {
      type1 = color(239, 115, 116);
    } else if (data[i][1].equals("Bug")) {
      type1 = color(184, 194, 106);
    } else if (data[i][1].equals("Grass")) {
      type1 = color(130, 194, 116);
    } else if (data[i][1].equals("Flying")) {
      type1 = color(173, 210, 245);
    } else if (data[i][1].equals("Fairy")) {
      type1 = color(245, 162, 245);
    } else if (data[i][1].equals("Water")) {
      type1 = color(116, 172, 245);
    } else if (data[i][1].equals("Normal")) {
      type1 = color(211, 211, 211);
    } else if (data[i][1].equals("Rock")) {
      type1 = color(193, 152, 76);
    } else if (data[i][1].equals("Ground")) {
      type1 = color(216, 193, 133);
    } else if (data[i][1].equals("Fighting")) {
      type1 = color(229, 90, 60);
    }

    if (data[i][2].equals("Psychic")) {
      type2 = color(209, 35, 91);
    } else if (data[i][2].equals("Fire")) {
      type2 = color(230, 10, 11);
    } else if (data[i][2].equals("Bug")) {
      type2 = color(115, 131, 0);
    } else if (data[i][2].equals("Grass")) {
      type2 = color(33, 131, 11);
    } else if (data[i][2].equals("Flying")) {
      type2 = color(99, 155, 209);
    } else if (data[i][2].equals("Fairy")) {
      type2 = color(209, 82, 209);
    } else if (data[i][2].equals("Water")) {
      type2 = color(11, 98, 209);
    } else if (data[i][2].equals("Normal")) {
      type2 = color(171, 171, 171);
    } else if (data[i][2].equals("Rock")) {
      type2 = color(153, 112, 36);
    } else if (data[i][2].equals("Ground")) {
      type2 = color(176, 153, 93);
    } else if (data[i][1].equals("Fighting")) {
      type2 = color(189, 50, 20);
    }
    level1 = float(data[i][3]);
    level2 = float(data[i][4]);
    levelsArray[i][0] = 1+(level2-level1)/25;
    levelsArray[i][1] = level2;

    sketchColours[i][0] = type1;
    sketchColours[i][1] = type2;
  }
}//
//------------------------------------
//------------------------------------

void draw() {
  for (int i = 0; i < 100; i++) {
    monster maker = new monster(
      80*((i+10)%10)+50,
      60*(i/10)+50,
      15*levelsArray[i][0],
      sketchColours[i][0],
      sketchColours[i][1],
      30+1.5*levelsArray[i][1]
      );
    println(level2);
    maker.display();}}
  //void drawSketch() {
  // background(255);
  //  for (int i=0; i<19; i++) {
  //    stroke(sketchColours[i][1]);
  //    fill(sketchColours[i][0]);
  //    circle(80*((i+10)%10)+50, 80*(i/10)+50, 50*levelsArray[i][0]);
  //  }
  //}
