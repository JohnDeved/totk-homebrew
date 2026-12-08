// The check's broken script: its error is a red note with its file and line, the other script runs on.
const fine = 1;
game.pouch.count("Item_Enemy_18"); // natives at the top level: an error (not on the game's thread)
