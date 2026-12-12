package org.mimikko.launcher.assistant;

import static org.junit.Assert.*;
import static org.mimikko.launcher.assistant.CardDeck.Card.*;
import static org.mimikko.launcher.assistant.CardDeck.City.*;

import java.util.Arrays;
import org.junit.Test;

public class CardDeckTest {
    private final CardDeck deck = new CardDeck(null, null, 0);

    private CardDeck reopen() {
        return new CardDeck(deck.order(), deck.city() == null ? null : deck.city().name(),
                deck.sampledAt());
    }

    @Test public void quickMenuMovesAndHiddenIsNotRemoved() {
        deck.move(QUICK_MENU, 1);
        deck.move(CLOCK, -1);
        deck.hide(QUICK_MENU);
        deck.remove(WEATHER);
        CardDeck next = reopen();
        assertEquals(Arrays.asList(CLOCK, QUICK_MENU), next.cards());
        assertFalse(next.visible(QUICK_MENU));
        next.show(QUICK_MENU);
        next.show(QUICK_MENU);
        assertEquals("CLOCK,QUICK_MENU", next.order());
    }

    @Test public void removingEverythingSurvivesReopenAndUnknownCardsAreIgnored() {
        deck.remove(QUICK_MENU);
        deck.remove(CLOCK);
        deck.remove(WEATHER);
        assertTrue(reopen().cards().isEmpty());
        CardDeck parsed = new CardDeck("CLOCK,BROKEN,CLOCK", "XIAN", 100);
        assertEquals("CLOCK", parsed.order());
        assertNull(parsed.city());
    }

    @Test public void manualSearchNeedsNoPermissionOrNetwork() {
        assertEquals(Arrays.asList(XIAN), CardDeck.City.search("Xi'An"));
        assertEquals(Arrays.asList(XIAN), CardDeck.City.search("西安"));
        assertTrue(CardDeck.City.search("Nowhere").isEmpty());
        assertNull(deck.request());
        deck.select(XIAN);
        assertEquals(CardDeck.State.EMPTY, reopen().state(123));
    }

    @Test public void cachedDemoExpiresEvenOfflineAndAfterClockRollback() {
        deck.select(WUHAN);
        Object request = deck.request();
        assertTrue(deck.receive(request, 100));
        assertFalse(deck.receive(request, 200));
        CardDeck next = reopen();
        assertEquals(WUHAN, next.city());
        assertEquals(CardDeck.State.CACHED, next.state(99 + CardDeck.EXPIRES_MS));
        assertEquals(CardDeck.State.STALE, next.state(100 + CardDeck.EXPIRES_MS));
        assertEquals(CardDeck.State.STALE, next.state(99));
        next.select(XIAN);
        assertEquals(CardDeck.State.EMPTY, next.state(100));
    }

    @Test public void supersededResponsesCannotRepopulateCache() {
        deck.select(XIAN);
        Object old = deck.request();
        deck.select(WUHAN);
        deck.select(XIAN);
        assertFalse(deck.receive(old, 100));
        old = deck.request();
        Object current = deck.request();
        assertFalse(deck.receive(old, 200));
        assertTrue(deck.receive(current, 201));
        old = deck.request();
        deck.hide(WEATHER);
        assertNull(deck.request());
        deck.show(WEATHER);
        assertFalse(deck.receive(old, 300));
        assertEquals(201, deck.sampledAt());
        old = deck.request();
        deck.remove(WEATHER);
        assertNull(reopen().city());
        deck.show(WEATHER);
        deck.select(XIAN);
        assertFalse(deck.receive(old, 400));
        old = deck.request();
        deck.cancel();
        assertFalse(deck.receive(old, 500));
        assertEquals(CardDeck.State.EMPTY, deck.state(500));
    }
}
