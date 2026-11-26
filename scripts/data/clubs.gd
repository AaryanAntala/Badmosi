class_name Clubs

const ORDER := ["impulse", "symphony", "parvaaz", "eightbit"]

const DATA := {
	"impulse": {
		"name": "IMPULSE", "full": "THE DANCE CLUB", "head": "COUNT EIGHT",
		"game": "dance", "game_name": "DANCE-OFF", "music": "dance",
		"head_look": {"hair": "pink", "skin": "skin2", "cloth": "violet", "shade": "plum", "accent": "cyan", "pants": "ink", "hat": "headset", "style": "ponytail", "face": "shades", "badge": "star"},
		"look": {"hair": "ink", "skin": "skin2", "cloth": "pink", "shade": "maroon", "accent": "cyan", "pants": "ink"},
		"floor": "plum", "wall": "violet", "hazard": "pink",
		"item_color": "lime",
		"words": ["5-6-7-8!", "SPIN!", "STEP!"],
		"attacks": ["tiles", "freeze"],
		"stats": ["IMPULSE CAPTAIN", "SLEEP: 8 COUNTS"],
		"challenge": "CIRCULAR 404 SAYS DANCE IS A FIRE HAZARD. MATCH MY MOVES OR LEAVE.",
		"lose_straight": "OKAY... YOU'VE GOT RHYTHM. AND MY HEAD IS CLEARING.",
		"lose_flip": "YOU FLIPPED THE DANCE FLOOR?! RESPECT, I GUESS.",
		"head_straight": "FRESHER OUT-DANCES IMPULSE",
		"head_flip": "FRESHER SAYS %s, FLATTENS IMPULSE",
	},
	"symphony": {
		"name": "SYMPHONY", "full": "THE MUSIC CLUB", "head": "FEEDBACK",
		"game": "piano", "game_name": "PIANO TILES", "music": "",
		"head_look": {"hair": "red", "skin": "skin1", "cloth": "ink", "shade": "dark", "accent": "gold", "pants": "navy", "hat": "horns", "style": "spiky", "prop": "headphones"},
		"look": {"hair": "brown", "skin": "skin1", "cloth": "ink", "shade": "dark", "accent": "red", "pants": "navy"},
		"floor": "navy", "wall": "maroon", "hazard": "gold",
		"item_color": "gold",
		"words": ["WRONG NOTE!", "TWANG!", "ENCORE!"],
		"attacks": ["ring", "fan"],
		"stats": ["SYMPHONY FRONTMAN", "VOLUME: YES"],
		"challenge": "THE ADMIN WANTS THIS ROOM SILENT. PLAY THE MELODY OR GET OUT.",
		"lose_straight": "THAT WAS... ACTUALLY IN TUNE. WAIT. WHAT WAS I DOING?",
		"lose_flip": "YOU SMASHED THE PIANO. VERY PUNK. TAKE IT.",
		"head_straight": "FRESHER PLAYS SYMPHONY'S SONG, NO WRONG NOTES",
		"head_flip": "FRESHER SAYS %s, UNPLUGS SYMPHONY",
	},
	"parvaaz": {
		"name": "PARVAAZ", "full": "THE THEATRE CLUB", "head": "PLOT TWIST",
		"game": "stage", "game_name": "STAGE FRIGHT", "music": "hub",
		"head_look": {"hair": "gold", "skin": "skin1", "cloth": "red", "shade": "maroon", "accent": "gold", "pants": "ink", "hat": "crown", "face": "moustache", "prop": "mic"},
		"look": {"hair": "ink", "skin": "skin1", "cloth": "maroon", "shade": "dark", "accent": "gold", "pants": "ink"},
		"floor": "brown", "wall": "maroon", "hazard": "gold",
		"item_color": "orange",
		"words": ["BRAVO!", "CURTAIN!", "TWIST!"],
		"attacks": ["hazard", "dash"],
		"stats": ["PARVAAZ DIRECTOR", "OWNS 14 COSTUMES"],
		"challenge": "THE ADMIN APPROVED ONE PLAY: A SAFETY DRILL. SNEAK PAST MY SPOTLIGHTS.",
		"lose_straight": "NOBODY SAW YOU. THE PERFECT STAGEHAND. ...AND I CAN THINK AGAIN.",
		"lose_flip": "PLOT TWIST: THE FRESHER WINS. BRAVO.",
		"head_straight": "FRESHER STEALS THE SHOW WITHOUT BEING SEEN",
		"head_flip": "FRESHER SAYS %s, BRINGS DOWN THE CURTAIN",
	},
	"eightbit": {
		"name": "8-BIT", "full": "THE STUDENT MAGAZINE", "head": "DEADLINE",
		"game": "proofread", "game_name": "PROOFREAD THE COVER", "music": "minigame",
		"head_look": {"hair": "ink", "skin": "skin2", "cloth": "white", "shade": "mist", "accent": "red", "pants": "ink", "hat": "visor", "style": "long", "prop": "pencil"},
		"look": {"hair": "brown", "skin": "skin2", "cloth": "mist", "shade": "steel", "accent": "red", "pants": "ink"},
		"floor": "mist", "wall": "slate", "hazard": "red",
		"item_color": "white",
		"words": ["STOP THE PRESS!", "TYPO!", "PRINT!"],
		"attacks": ["tiles", "dash"],
		"stats": ["8-BIT EDITOR", "HAS NEVER MISSED ONE"],
		"challenge": "TODAY'S COVER IS ADMIN-APPROVED. FIND EVERY WRONG PIXEL BEFORE IT PRINTS.",
		"lose_straight": "CLEAN COVER. AND... THIS HEADLINE IS A LIE, ISN'T IT.",
		"lose_flip": "YOU TORE THE PROOFS?! ...GREAT HEADLINE THOUGH.",
		"head_straight": "FRESHER PROOFREADS 8-BIT COVER, ZERO TYPOS",
		"head_flip": "FRESHER SAYS %s, SHREDS 8-BIT PROOFS",
	},
	"admin": {
		"name": "THE ADMIN", "full": "THE OFFICE", "head": "THE ADMIN",
		"game": "", "game_name": "", "music": "admin",
		"head_look": {"hair": "grey", "skin": "grey", "cloth": "grey", "shade": "slate", "accent": "red", "pants": "slate"},
		"look": {"hair": "ink", "skin": "skin2", "cloth": "grey", "shade": "slate", "accent": "red", "pants": "ink"},
		"floor": "slate", "wall": "grey", "hazard": "red",
		"item_color": "white",
		"words": ["REJECTED!", "PENDING!", "AS PER RULES!"],
		"attacks": ["fan", "tiles"],
		"stats": ["THE OFFICE", "OFFICE HOURS: NEVER"],
		"challenge": "FOUR CLUBS UNBRAINWASHED. AS PER CIRCULAR 404, THAT IS A SERIOUS OFFENCE.",
		"lose_straight": "DOWNSCALED... CIRCULAR 404... REVOKED.",
		"lose_flip": "DOWNSCALED... CIRCULAR 404... REVOKED.",
		"head_straight": "CIRCULAR 404 REVOKED. CAMPUS IS FREE",
		"head_flip": "FRESHER SAYS %s, DOWNSCALES THE ADMIN",
	},
}

const ALLIES := {
	"impulse": {"desc": "-20% DODGE COOLDOWN"},
	"symphony": {"desc": "+1 HYPE ON EVERY COMBO FINISHER"},
	"parvaaz": {"desc": "+1 PROXY, RIGHT NOW"},
	"eightbit": {"desc": "+10% MOVE SPEED"},
}


static func get_club(id: String) -> Dictionary:
	return DATA.get(id, DATA.impulse)


static func room_pal(id: String) -> Dictionary:
	var d := get_club(id)
	var f: Color = Px.col(d.floor)
	return {
		"floor": f.lerp(Px.C.ink, 0.25), "floor2": f.lerp(Px.C.ink, 0.4),
		"wall": Px.col(d.wall).lerp(Px.C.ink, 0.2), "hazard": Px.col(d.hazard),
		"accent": Px.col(d.hazard),
	}


static func hp_mult() -> float:
	return 1.0 + 0.05 * Game.card_count()


static func all_beaten() -> bool:
	for id in ORDER:
		if not Game.cards.has(id):
			return false
	return true
