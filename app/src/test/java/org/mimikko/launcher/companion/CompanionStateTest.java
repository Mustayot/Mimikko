package org.mimikko.launcher.companion;

import static org.junit.Assert.*;

import java.util.HashSet;
import java.util.Set;

import org.junit.Test;
import org.mimikko.launcher.companion.CompanionState.Availability;
import org.mimikko.launcher.companion.CompanionState.Bird;
import org.mimikko.launcher.companion.CompanionState.Event;
import org.mimikko.launcher.companion.CompanionState.Item;
import org.mimikko.launcher.companion.CompanionState.Progress;

public final class CompanionStateTest {
    @Test public void catalogKeysAreDistinctAndOnlyUsableOptionsCanBeSelected() {
        Set<String> keys = new HashSet<>();
        for (Item item : Item.values()) assertTrue(keys.add(item.id));
        assertEquals(Availability.MISSING, Item.SPOKEN_NAME.status);
        assertEquals(Availability.UNAVAILABLE, Item.CLASSIC_PACK.status);
        for (Item item : new Item[] {Item.SPOKEN_NAME, Item.CLASSIC_PACK, Item.SUN}) {
            assertThrows(IllegalArgumentException.class, () -> new Bird(Item.OWL, "",
                    Item.SCARF, Item.PLUM, item, new Progress(0, 4, 0)));
        }
        assertThrows(IllegalArgumentException.class,
                () -> Item.require("unknown", Item.FINCH, Item.OWL));
    }

    @Test public void avatarAndNamesDoNotFollowTheSelectedBird() {
        Bird owl = new Bird(Item.OWL, "Sky", Item.CAPE, Item.TEAL, Item.CHIRP, new Progress(3, 1, 1));
        Bird finch = Bird.seed(false, false, false);
        CompanionState profile = new CompanionState("Guest 2", Item.MOON, Item.FINCH, finch, owl);
        assertEquals("Guest 2", profile.displayName);
        assertEquals(Item.MOON, profile.avatar);
        assertEquals("", profile.active.nickname);
        assertEquals("Sky", profile.owl.nickname);
        assertEquals(0, profile.active.progress.feathers);
        assertEquals(1, profile.owl.progress.feathers);
        assertEquals(Item.CHIRP, profile.owl.call);
    }

    @Test public void discardedPreviewsAndMissingAssetsLeaveSelectionsAlone() {
        Bird finch = Bird.seed(false, false, false);
        Bird owl = Bird.seed(true, true, true);
        CompanionState saved = new CompanionState("", Item.SUN, Item.FINCH, finch, owl);
        assertSame(owl, saved.preview(Item.OWL));
        Bird cape = saved.preview(Item.CAPE);
        assertEquals(Item.CAPE, cape.outfit);
        assertEquals(Item.PLUM, cape.color);
        assertEquals(Item.CHIRP, cape.call);
        assertEquals(Item.TEAL, saved.preview(Item.TEAL).color);
        assertEquals(Item.HOOT, saved.preview(Item.HOOT).call);
        assertThrows(IllegalArgumentException.class, () -> saved.preview(Item.CLASSIC_PACK));
        assertThrows(IllegalArgumentException.class, () -> saved.preview(Item.SPOKEN_NAME));
        assertSame(finch, saved.active);
        assertEquals(Item.SCARF, saved.active.outfit);
        assertEquals(Item.CHIRP, saved.active.call);
        assertEquals(Item.PLUM, saved.active.color);
    }

    @Test public void energyDepletesAndRestDoesNotAwardAffection() {
        Event play = Event.touch(Item.FINCH, "play", false);
        Progress start = Bird.seed(false, false, true).progress;
        assertEquals(1, start.level());
        assertEquals(0, start.nextReward());
        Progress low = start.apply(play).apply(play).apply(play);
        assertEquals(2, low.level());
        assertEquals(2, low.nextReward());
        Progress empty = low.apply(play);
        assertEquals(0, empty.energy);
        assertThrows(IllegalStateException.class, () -> empty.apply(play));
        Progress rested = empty.apply(Event.touch(Item.FINCH, "rest", true));
        assertEquals(4, rested.energy);
        assertEquals(4, rested.affection);
        assertEquals(0, rested.feathers);
    }

    @Test public void claimIsPerBirdAndLevelAndCannotSkipOrRepeat() {
        Event two = Event.claim(Item.OWL, 2);
        Event three = Event.claim(Item.OWL, 3);
        assertEquals(two.id, Event.claim(Item.OWL, 2).id);
        assertNotEquals(two.id, Event.claim(Item.FINCH, 2).id);
        assertNotEquals(two.id, three.id);
        Progress earned = new Progress(6, 2, 0);
        assertThrows(IllegalStateException.class, () -> earned.apply(three));
        Progress first = earned.apply(two);
        assertThrows(IllegalStateException.class, () -> first.apply(two));
        Progress both = first.apply(three);
        assertEquals(2, both.feathers);
        assertEquals(0, both.nextReward());
        assertThrows(IllegalStateException.class, () -> both.apply(Event.claim(Item.OWL, 0)));
    }

    @Test public void committedProgressAndCallDriveActualHomeReactionPolicy() {
        ReactionController controller = new ReactionController(() -> 0L, n -> 0,
                new ReactionController.Audio() {
                    public boolean play(ReactionController.Voice voice) {
                        assertEquals(ReactionController.Voice.CHIRP, voice);
                        return true;
                    }
                    public void stop() {}
                });
        controller.selectBird(true);
        controller.selectCall(false);
        controller.setProgress(new Progress(3, 1, 0));
        ReactionController.Command play = head(controller);
        assertEquals(ReactionController.Motion.HOP, play.motion);
        assertEquals(ReactionController.Lips.TWEET, play.lips);
        controller.setProgress(new Progress(4, 0, 0));
        assertNull(head(controller));
        controller.complete(play.generation);
        ReactionController.Command rest = head(controller);
        assertEquals(ReactionController.Motion.SLEEP, rest.motion);
        assertEquals(ReactionController.Voice.NONE, rest.voice);
        controller.setProgress(new Progress(4, 4, 0));
        assertEquals(ReactionController.Motion.WAKE, head(controller).motion);
    }

    private static ReactionController.Command head(ReactionController controller) {
        return controller.react(ReactionController.Hit.HEAD, ReactionController.Gesture.TAP, true);
    }
}
