/* The game's enums and game-data names the mods use: made by tools/gen/enums.py (make enums) from
   data/enums.txt, the game's main (its sead enum lists) and its game data list. Not edited by hand: hb.py
   check compares it with the game. */
#pragma once

/* the pouch's categories (pouch_use, pouch_category_key, pouch_destroy_attachment) (main+0x3663d88) */
enum PouchCategory {
    POUCH_CATEGORY_WEAPON = 0,
    POUCH_CATEGORY_BOW = 1,
    POUCH_CATEGORY_ARROW = 2,
    POUCH_CATEGORY_SHIELD = 3,
    POUCH_CATEGORY_ARMOR = 4,
    POUCH_CATEGORY_MATERIAL = 5,
    POUCH_CATEGORY_FOOD = 6,
    POUCH_CATEGORY_SPECIAL_PARTS = 7,
    POUCH_CATEGORY_KEY_ITEM = 8,
    POUCH_CATEGORY_RUPEE = 9,
    POUCH_CATEGORY_GRAIN = 10,
    POUCH_CATEGORY_SPECIAL_POWER = 11,
};

/* why the pouch changes (pouch_add, pouch_remove_by_name; pouch_reason_names) (main+0x37cecd8) */
enum PouchReason {
    POUCH_REASON_PICK_UP = 0,
    POUCH_REASON_MAKE = 1,
    POUCH_REASON_USE = 2,
    POUCH_REASON_PUT = 3,
    POUCH_REASON_BREAK = 4,
    POUCH_REASON_SELL = 5,
    POUCH_REASON_BUY = 6,
    POUCH_REASON_SCRAP = 7,
    POUCH_REASON_UPGRADE = 8,
    POUCH_REASON_EVENT = 9,
    POUCH_REASON_SCRIPT = 10,
    POUCH_REASON_SCRA_BUILD = 11,
    POUCH_REASON_AUTO_BUILDER = 12,
};

/* an EquipmentUser's slots (game.h: EQUIP_USER_SLOTS; the game's game::equipment::DynamicEquipmentSlot)
   (main+0x363c2e0) */
enum DynamicEquipmentSlot {
    DYNAMIC_EQUIPMENT_SLOT_WEAPON = 0,
    DYNAMIC_EQUIPMENT_SLOT_SUB_WEAPON = 1,
    DYNAMIC_EQUIPMENT_SLOT_THIRD_WEAPON = 2,
    DYNAMIC_EQUIPMENT_SLOT_BOW = 3,
    DYNAMIC_EQUIPMENT_SLOT_SHIELD = 4,
    DYNAMIC_EQUIPMENT_SLOT_TOOL = 5,
    DYNAMIC_EQUIPMENT_SLOT_SUB_TOOL = 6,
    DYNAMIC_EQUIPMENT_SLOT_HELMET = 7,
};

/* game-data names (murmur3: the game data getters' hash; unsigned: above INT_MAX) */
enum {
    GD_HASH_CONTENT = 0x4290322eU,       /* "Content" */
    GD_HASH_NAME = 0x25efa387U,          /* "Name" */
    GD_HASH_LIFE = 0x0355c603U,          /* "Life" */
    GD_HASH_EFFECT = 0xecff4f2aU,        /* "Effect" */
    GD_HASH_TYPE = 0x746585e5U,          /* "Type" */
    GD_HASH_VALUE = 0x446d8c20U,         /* "Value" */
    GD_HASH_EQUIP_INDEX = 0x90b81999U,   /* "EquipIndex" */
    GD_HASH_COMBINED = 0x42a18401U,      /* "Combined" */
    GD_HASH_IS_VALID = 0xe1754905U,      /* "IsValid" */
    GD_HASH_SERIAL_NUMBER = 0x559d3210U, /* "SerialNumber" */
};

/* game-data arrays' sizes */
enum {
    GD_SIZE_POUCH_BOW_CONTENT = 14,       /* Pouch.Bow.Content */
    GD_SIZE_POUCH_MATERIAL_CONTENT = 255, /* Pouch.Material.Content */
};
