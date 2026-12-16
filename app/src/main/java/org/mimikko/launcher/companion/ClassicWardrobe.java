package org.mimikko.launcher.companion;

import android.content.Context;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;

/** Fixed, qualified catalog only. No importer, inventory scanner, service, or fixture fallback. */
final class ClassicWardrobe {
    interface Store {
        String read() throws IOException;
        boolean replace(String expected, String selection) throws IOException;
    }

    static final class Choice {
        final ClassicAppearance look;
        final String outfit;
        final String color;
        final Integer swatchArgb;
        final int coverRes;
        private final ClassicReadiness.Loader loader;

        Choice(ClassicAppearance look, String outfit, String color, ClassicReadiness.Loader loader) {
            this(look, outfit, color, null, loader);
        }

        Choice(ClassicAppearance look, String outfit, String color, Integer swatchArgb,
                ClassicReadiness.Loader loader) {
            this(look, outfit, color, swatchArgb, 0, loader);
        }

        Choice(ClassicAppearance look, String outfit, String color, Integer swatchArgb,
                int coverRes, ClassicReadiness.Loader loader) {
            this.coverRes = coverRes;
            this.look = Objects.requireNonNull(look);
            this.outfit = label(outfit);
            this.color = label(color);
            this.swatchArgb = swatchArgb;
            this.loader = Objects.requireNonNull(loader);
        }

        private static String label(String text) {
            if (text == null || text.trim().isEmpty()) throw new IllegalArgumentException("Missing catalog label");
            return text;
        }
    }

    private final Map<ClassicAppearance, Choice> choices;
    private final Map<String, Choice> keys;
    final List<Choice> inOrder;
    final List<List<Choice>> outfits;
    private final Choice defaultChoice;
    private final String revision;

    ClassicWardrobe(String revision, List<Choice> ordered, ClassicAppearance originalDefault) {
        this.revision = ClassicAppearance.checkedId(revision);
        Objects.requireNonNull(originalDefault);
        inOrder = Collections.unmodifiableList(new ArrayList<>(ordered));
        Map<ClassicAppearance, Choice> index = new LinkedHashMap<>();
        Map<String, Choice> records = new LinkedHashMap<>();
        Map<String, List<Choice>> grouped = new LinkedHashMap<>();
        for (Choice choice : inOrder) {
            if (!originalDefault.servant.equals(choice.look.servant)) {
                throw new IllegalArgumentException("Wardrobe choices must belong to the current servant");
            }
            if (index.put(choice.look, choice) != null) throw new IllegalArgumentException("Duplicate look");
            records.put(record(choice.look), choice);
            List<Choice> colors = grouped.computeIfAbsent(
                    choice.look.servant + ":" + choice.look.skin, ignored -> new ArrayList<>());
            if (!colors.isEmpty() && (!colors.get(0).outfit.equals(choice.outfit)
                    || colors.get(0).coverRes != choice.coverRes)) {
                throw new IllegalArgumentException("Conflicting outfit presentation");
            }
            colors.add(choice);
        }
        if (!index.containsKey(originalDefault)) throw new IllegalArgumentException("Unknown default");
        choices = Collections.unmodifiableMap(index);
        keys = Collections.unmodifiableMap(records);
        defaultChoice = choices.get(originalDefault);
        List<List<Choice>> sourceOrder = new ArrayList<>();
        for (List<Choice> colors : grouped.values()) sourceOrder.add(Collections.unmodifiableList(colors));
        outfits = Collections.unmodifiableList(sourceOrder);
    }

    Choice option(ClassicAppearance look) { return choices.get(look); }

    List<Choice> colors(ClassicAppearance look) {
        for (List<Choice> outfit : outfits) {
            for (Choice option : outfit) {
                if (option.look.equals(look)) return outfit;
            }
        }
        return Collections.emptyList();
    }

    /** One dialog, one exact binding. A check is transient, not a color change or a trial. */
    static final class OutfitPick {
        private final Binding opened;
        private final int original;
        private int checked;
        private boolean closed;

        OutfitPick(Binding opened) {
            this.opened = opened;
            ClassicWardrobe catalog = opened.catalog;
            original = catalog.outfits.indexOf(catalog.colors(opened.appearance()));
            if (original < 0) throw new IllegalArgumentException("Unknown current outfit");
            checked = original;
        }

        int checked() { return checked; }
        int size() { return opened.catalog.outfits.size(); }

        // The source-ordered first color represents the outfit. Never sort by label or ID.
        Choice card(int index) { return opened.catalog.outfits.get(index).get(0); }

        void checkRow(int index) {
            if (!closed && index >= 0 && index < size()) checked = index;
        }

        void cancel() { closed = true; }

        Choice save(Binding current) {
            if (closed) return null;
            closed = true;
            return current == opened && checked != original ? card(checked) : null;
        }
    }

    private String record(ClassicAppearance look) { return revision + ":" + look.key(); }

    ClassicReadiness.Prepared loadSelected(Store store) throws IOException {
        return new Roster(Collections.singletonList(new Role(this))).loadSelected(store);
    }

    /** A status row, not another outfit. A legacy single-catalog source has no public name. */
    static final class Role {
        final String name;
        final ClassicWardrobe wardrobe;

        Role(String name, ClassicWardrobe wardrobe) {
            this.name = Choice.label(name);
            this.wardrobe = Objects.requireNonNull(wardrobe);
        }

        Role(ClassicWardrobe wardrobe) {
            this.name = null;
            this.wardrobe = Objects.requireNonNull(wardrobe);
        }

        private String id() { return wardrobe.defaultChoice.look.servant; }
    }

    /** Keep each character's wardrobe and reviewed voice profile separate, in source order. */
    static final class Roster {
        final List<Role> roles;
        private final Map<String, Role> byId = new LinkedHashMap<>();

        Roster(List<Role> ordered) {
            roles = Collections.unmodifiableList(new ArrayList<>(ordered));
            if (roles.isEmpty()) throw new IllegalArgumentException("Missing original role");
            for (Role role : roles) {
                if ((role.name == null && roles.size() > 1) || byId.put(role.id(), role) != null) {
                    throw new IllegalArgumentException("Ambiguous role");
                }
            }
        }

        Binding loadSelected(Store store) throws IOException {
            String saved = store.read();
            Map<String, Choice> looks = new LinkedHashMap<>();
            Role active = roles.get(0);
            if (saved != null) {
                for (String row : saved.split("\n", -1)) {
                    String[] key = row.split(":", -1);
                    Role role = key.length == 4 ? byId.get(key[1]) : null;
                    Choice choice = role == null ? null : role.wardrobe.keys.get(row);
                    if (choice == null || looks.put(role.id(), choice) != null) {
                        throw new IOException("Saved Classic appearance unavailable");
                    }
                    if (looks.size() == 1) active = role;
                }
            }
            Choice selected = looks.getOrDefault(active.id(), active.wardrobe.defaultChoice);
            looks.put(active.id(), selected);
            return new Binding(this, active, looks, store, saved, load(selected));
        }

        // The first record is active. One row remains byte-identical to the original store.
        private String record(Role target, Map<String, Choice> looks) {
            StringBuilder result = new StringBuilder(target.wardrobe.record(looks.get(target.id()).look));
            for (Role role : roles) {
                Choice previous = looks.get(role.id());
                if (role != target && previous != null) {
                    result.append('\n').append(role.wardrobe.record(previous.look));
                }
            }
            return result.toString();
        }
    }

    private static ClassicReadiness.Prepared load(Choice choice) throws IOException {
        ClassicReadiness.Prepared prepared = choice.loader.load();
        if (prepared == null || !choice.look.equals(prepared.appearance()) || prepared.voiceProfile() == null) {
            throw new IOException("Classic catalog binding mismatch");
        }
        return prepared;
    }

    /** Holds the same file/input owners and catalog revision across a transaction. */
    static final class Binding implements ClassicReadiness.Prepared {
        final ClassicWardrobe catalog;
        final Roster roster;
        final Role active;
        private final Map<String, Choice> looks;
        private final Store store;
        private final String expected;
        private final ClassicReadiness.Prepared prepared;

        private Binding(Roster roster, Role active, Map<String, Choice> looks, Store store,
                String expected, ClassicReadiness.Prepared prepared) {
            this.roster = roster;
            this.active = active;
            this.catalog = active.wardrobe;
            this.looks = Collections.unmodifiableMap(looks);
            this.store = store;
            this.expected = expected;
            this.prepared = prepared;
        }

        Binding stage(Choice choice) throws IOException {
            if (catalog.choices.get(choice.look) != choice) {
                throw new IOException("Classic choice no longer belongs to this catalog");
            }
            ClassicReadiness.Prepared replacement = load(choice);
            if (!voiceProfile().equals(replacement.voiceProfile())) {
                throw new IOException("Classic wardrobe must retain the current voice profile");
            }
            return withSelection(active, choice, replacement);
        }

        boolean canSwitch(Role target) {
            return target != null && target != active && roster.byId.get(target.id()) == target;
        }

        Binding switchRole(Role target) throws IOException {
            if (!canSwitch(target)) throw new IOException("Unavailable assistant");
            Choice choice = looks.getOrDefault(target.id(), target.wardrobe.defaultChoice);
            return withSelection(target, choice, load(choice));
        }

        private Binding withSelection(Role target, Choice choice, ClassicReadiness.Prepared replacement) {
            Map<String, Choice> next = new LinkedHashMap<>(looks);
            next.put(target.id(), choice);
            return new Binding(roster, target, next, store, roster.record(target, next), replacement);
        }

        boolean persist(Binding staged) throws IOException {
            return staged.roster == roster && staged.store == store
                    && store.replace(expected, staged.expected);
        }

        @Override public ClassicAppearance appearance() { return prepared.appearance(); }

        @Override public ClassicVoiceProfile voiceProfile() { return prepared.voiceProfile(); }

        @Override public boolean l3Activities() { return prepared.l3Activities(); }

        @Override public ClassicHomePlayback.PreparedSurface create(Context context,
                Consumer<BooleanSupplier> failed) {
            return prepared.create(context, failed);
        }

        @Override public List<ClassicActionTiming.Band> schedule() { return prepared.schedule(); }
    }
}
