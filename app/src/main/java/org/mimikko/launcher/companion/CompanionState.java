package org.mimikko.launcher.companion;

/** One local identity for this Android user. No vendor, widget or launcher profile IDs. */
final class CompanionState {
    enum Availability { USABLE, MISSING, UNAVAILABLE }

    /** Stable local keys. Only these source-authored options have a payload. */
    enum Item {
        SUN("avatar.sun"), MOON("avatar.moon"),
        FINCH("bird.finch"), OWL("bird.owl"),
        SCARF("outfit.scarf"), CAPE("outfit.cape"),
        PLUM("color.plum"), TEAL("color.teal"),
        CHIRP("call.chirp"), HOOT("call.hoot"),
        SPOKEN_NAME("speech.nickname", Availability.MISSING),
        CLASSIC_PACK("classic.pack", Availability.UNAVAILABLE);

        final String id;
        final Availability status;

        Item(String id) {
            this(id, Availability.USABLE);
        }

        Item(String id, Availability status) {
            this.id = id;
            this.status = status;
        }

        static Item require(String id, Item a, Item b) {
            for (Item allowed : new Item[] {a, b}) {
                if (allowed.id.equals(id) && allowed.status == Availability.USABLE) return allowed;
            }
            throw new IllegalArgumentException("Invalid or unavailable local content");
        }
    }

    static final class Bird {
        final Item character, outfit, color, call;
        final String nickname;
        final Progress progress;

        Bird(Item character, String nickname, Item outfit, Item color, Item call, Progress progress) {
            this.character = Item.require(character.id, Item.FINCH, Item.OWL);
            this.nickname = nickname;
            this.outfit = Item.require(outfit.id, Item.SCARF, Item.CAPE);
            this.color = Item.require(color.id, Item.PLUM, Item.TEAL);
            this.call = Item.require(call.id, Item.CHIRP, Item.HOOT);
            this.progress = progress;
        }

        static Bird seed(boolean owl, boolean cape, boolean teal) {
            return new Bird(owl ? Item.OWL : Item.FINCH, "", cape ? Item.CAPE : Item.SCARF,
                    teal ? Item.TEAL : Item.PLUM, owl ? Item.HOOT : Item.CHIRP,
                    new Progress(0, Progress.CAPACITY, 0));
        }
    }

    /** Independent v1 rules. A feather is a keepsake, never money or an entitlement. */
    static final class Progress {
        static final int RULES = 1;
        static final int CAPACITY = 4;
        final int affection, energy, feathers;

        Progress(int affection, int energy, int feathers) {
            this.affection = affection;
            this.energy = energy;
            this.feathers = feathers;
            if (affection < 0 || energy < 0 || energy > CAPACITY || feathers < 0
                    || feathers >= level()) throw new IllegalArgumentException("Invalid progress");
        }

        int level() { return 1 + affection / 3; }
        int nextReward() { return feathers + 2 <= level() ? feathers + 2 : 0; }

        Progress apply(Event event) {
            switch (event.action) {
                case "play":
                    if (energy > 0) return new Progress(affection + 1, energy - 1, feathers);
                    break;
                case "rest":
                    return new Progress(affection, CAPACITY, feathers);
                case "claim":
                    if (event.level == nextReward() && event.level >= 2) {
                        return new Progress(affection, energy, feathers + 1);
                    }
                    break;
                default: break;
            }
            throw new IllegalStateException("Ineligible action");
        }
    }

    static final class Event {
        final Item bird;
        final String id, action;
        final int level;

        private Event(Item bird, String id, String action, int level) {
            this.bird = Item.require(bird.id, Item.FINCH, Item.OWL);
            this.id = id;
            this.action = action;
            this.level = level;
        }

        static Event touch(Item bird, String gestureId, boolean rest) {
            return new Event(bird, "touch:" + gestureId, rest ? "rest" : "play", 0);
        }

        static Event claim(Item bird, int level) {
            return new Event(bird, "claim:" + bird.id + ":" + level, "claim", level);
        }
    }

    /** A collection choice is only a draft; Home keeps its committed state until Apply. */
    Bird preview(Item item) {
        if (item.status != Availability.USABLE) throw new IllegalArgumentException("No payload");
        Bird b = active;
        switch (item) {
            case FINCH: return finch;
            case OWL: return owl;
            case CAPE: case SCARF:
                return new Bird(b.character, b.nickname, item, b.color, b.call, b.progress);
            case PLUM: case TEAL:
                return new Bird(b.character, b.nickname, b.outfit, item, b.call, b.progress);
            case HOOT: case CHIRP:
                return new Bird(b.character, b.nickname, b.outfit, b.color, item, b.progress);
            default: throw new IllegalArgumentException("Not a bird item");
        }
    }

    final String displayName;
    final Item avatar;
    final Bird finch, owl, active;

    CompanionState(String displayName, Item avatar, Item selected, Bird finch, Bird owl) {
        this.displayName = displayName;
        this.avatar = Item.require(avatar.id, Item.SUN, Item.MOON);
        this.finch = finch;
        this.owl = owl;
        active = Item.require(selected.id, Item.FINCH, Item.OWL) == Item.OWL ? owl : finch;
    }
}
