package org.mimikko.launcher.companion;

import android.content.Context;

import org.mimikko.launcher.companion.ClassicWardrobeEntry.Row;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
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

        /** Restore only the same source card on an explicitly reopened draft. */
        void restoreChecked(Choice choice) {
            if (closed || choice == null) return;
            for (int i = 0; i < size(); i++) {
                if (card(i) == choice) {
                    checked = i;
                    return;
                }
            }
        }

        /** Inspect without consuming the draft: a current window can reject the apply request. */
        Choice pending(Binding current) {
            return !closed && current == opened && checked != original ? card(checked) : null;
        }

        Choice save(Binding current) {
            Choice choice = pending(current);
            closed = true;
            return choice;
        }
    }

    private String record(ClassicAppearance look) { return revision + ":" + look.key(); }

    ClassicReadiness.Prepared loadSelected(Store store) throws IOException {
        return new Roster(Collections.singletonList(new Role(this))).loadSelected(store);
    }

    /** A local package is another qualified binding, never a change to action filters in place. */
    static final class Voice {
        final String id;
        final String language;
        final String level;
        final ClassicVoiceProfile profile;
        final ClassicWardrobe catalog;

        Voice(String id, String language, String level, ClassicVoiceProfile profile, ClassicWardrobe catalog) {
            this.id = ClassicAppearance.checkedId(id);
            this.language = Choice.label(language);
            this.level = Choice.label(level);
            this.profile = Objects.requireNonNull(profile);
            Choice.label(profile.salutation);
            this.catalog = Objects.requireNonNull(catalog);
        }

        String label(Row row) {
            switch (row) {
                case LANGUAGE: return language;
                case LEVEL: return level;
                case SALUTATION: return profile.salutation;
                default: throw new IllegalArgumentException("Not a voice row");
            }
        }

        boolean matches(Row row, ClassicVoiceProfile current) {
            boolean sameLanguage = profile.language.equals(current.language);
            boolean sameLevel = profile.level == current.level;
            if (row == Row.SALUTATION) return sameLanguage && sameLevel;
            if (!"默认称呼".equals(current.salutation) || !current.salutation.equals(profile.salutation)) {
                return false;
            }
            return (row == Row.LANGUAGE && sameLevel) || (row == Row.LEVEL && sameLanguage);
        }
    }

    /** A status row, not another outfit. A legacy single-catalog source has no public name. */
    static final class Role {
        final String name;
        final ClassicWardrobe wardrobe;
        private final List<Voice> packages;
        private final Map<Choice, Voice> owners = new LinkedHashMap<>();

        Role(String name, ClassicWardrobe wardrobe) {
            this(Choice.label(name), wardrobe, Collections.emptyList());
        }

        Role(ClassicWardrobe wardrobe) {
            this(null, wardrobe, Collections.emptyList());
        }

        Role(String name, List<Voice> packages) {
            this(Choice.label(name), packages.get(0).catalog, packages);
        }

        private Role(String name, ClassicWardrobe wardrobe, List<Voice> ordered) {
            this.name = name;
            this.wardrobe = Objects.requireNonNull(wardrobe);
            packages = Collections.unmodifiableList(new ArrayList<>(ordered));
            Set<String> ids = new HashSet<>();
            Set<ClassicVoiceProfile> profiles = new HashSet<>();
            for (Voice voice : packages) {
                if (!id().equals(voice.catalog.defaultChoice.look.servant)
                        || !ids.add(voice.id) || !profiles.add(voice.profile)) {
                    throw new IllegalArgumentException("Ambiguous or foreign voice package");
                }
                for (Choice choice : voice.catalog.inOrder) {
                    if (owners.put(choice, voice) != null) {
                        throw new IllegalArgumentException("Reused voice loader");
                    }
                }
            }
        }

        private String id() { return wardrobe.defaultChoice.look.servant; }

        private Choice saved(String row, String[] key) {
            if (key.length == 4) return wardrobe.keys.get(row);
            for (Voice voice : packages) {
                if (voice.id.equals(key[4])) return voice.catalog.keys.get(row.substring(0, row.lastIndexOf(':')));
            }
            return null;
        }

        private String record(Choice choice) {
            Voice voice = owners.get(choice);
            return voice == null ? wardrobe.record(choice.look) : voice.catalog.record(choice.look) + ":" + voice.id;
        }

        private ClassicReadiness.Prepared prepare(Choice choice) throws IOException {
            ClassicReadiness.Prepared loaded = load(choice);
            Voice voice = owners.get(choice);
            if (voice != null && !voice.profile.equals(loaded.voiceProfile())) {
                throw new IOException("Prepared voice does not match the selected package");
            }
            return loaded;
        }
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
                Set<String> seen = new HashSet<>();
                for (String row : saved.split("\n", -1)) {
                    String[] key = row.split(":", -1);
                    if ((key.length != 4 && key.length != 5) || !seen.add(key[1])) {
                        throw new IOException("Invalid saved Classic appearance");
                    }
                    try {
                        for (String id : key) ClassicAppearance.checkedId(id);
                    } catch (IllegalArgumentException invalid) {
                        throw new IOException("Invalid saved Classic appearance", invalid);
                    }
                    Role role = byId.get(key[1]);
                    Choice choice = role == null ? null : role.saved(row, key);
                    if (seen.size() == 1) {
                        if (choice == null) throw new IOException("Saved Classic appearance unavailable");
                        active = role;
                    }
                    // Unavailable inactive preferences grant nothing in this catalog; in particular
                    // they cannot supply a loader or override an installed role's reviewed default.
                    if (choice != null) looks.put(role.id(), choice);
                }
            }
            Choice selected = looks.getOrDefault(active.id(), active.wardrobe.defaultChoice);
            looks.put(active.id(), selected);
            return new Binding(this, active, looks, store, saved, active.prepare(selected));
        }

        // The first record is active. Legacy catalogs retain the four-field format.
        private String record(Role target, Map<String, Choice> looks, String previousRecord) {
            StringBuilder result = new StringBuilder(target.record(looks.get(target.id())));
            for (Role role : roles) {
                Choice previous = looks.get(role.id());
                if (role != target && previous != null) {
                    result.append('\n').append(role.record(previous));
                }
            }
            // Preserve validated dormant preferences for a later catalog that supports them.
            // An explicit successful choice for the same role replaces only that role's row.
            if (previousRecord != null) {
                for (String row : previousRecord.split("\n", -1)) {
                    String roleId = row.split(":", -1)[1];
                    if (!looks.containsKey(roleId)) result.append('\n').append(row);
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
            Voice selected = active.owners.get(looks.get(active.id()));
            this.catalog = selected == null ? active.wardrobe : selected.catalog;
            this.looks = Collections.unmodifiableMap(looks);
            this.store = store;
            this.expected = expected;
            this.prepared = prepared;
        }

        Binding stage(Choice choice) throws IOException {
            if (catalog.choices.get(choice.look) != choice) {
                throw new IOException("Classic choice no longer belongs to this catalog");
            }
            ClassicReadiness.Prepared replacement = active.prepare(choice);
            if (!voiceProfile().equals(replacement.voiceProfile())) {
                throw new IOException("Classic wardrobe must retain the current voice profile");
            }
            return withSelection(active, choice, replacement);
        }

        // Display comes from the selected source row, not a filtered list of alternatives.
        // In particular, a named salutation can lock both language and level.
        String currentLabel(Row row) {
            Choice choice = looks.get(active.id());
            switch (row) {
                case ASSISTANT: return active.name;
                case OUTFIT: return choice.outfit;
                case COLOR: return choice.color;
                default:
                    Voice owner = active.owners.get(choice);
                    return owner == null ? null : owner.label(row);
            }
        }

        List<Voice> voices(Row row) {
            List<Voice> rows = new ArrayList<>();
            for (Voice voice : active.packages) {
                if (voice.matches(row, voiceProfile()) && voice.catalog.option(appearance()) != null) {
                    rows.add(voice);
                }
            }
            if (row == Row.LEVEL) rows.sort(Comparator.comparingInt(v -> v.profile.level));
            return rows;
        }

        boolean canUseVoice(Voice target) {
            return target != null && !target.profile.equals(voiceProfile())
                    && active.packages.contains(target) && target.catalog.option(appearance()) != null
                    && (target.matches(Row.LANGUAGE, voiceProfile()) || target.matches(Row.LEVEL, voiceProfile())
                    || target.matches(Row.SALUTATION, voiceProfile()));
        }

        Binding switchVoice(Voice target) throws IOException {
            if (!canUseVoice(target)) throw new IOException("Unavailable voice package");
            Choice choice = target.catalog.option(appearance());
            return withSelection(active, choice, active.prepare(choice));
        }

        boolean canSwitch(Role target) {
            return target != null && target != active && roster.byId.get(target.id()) == target;
        }

        Binding switchRole(Role target) throws IOException {
            if (!canSwitch(target)) throw new IOException("Unavailable assistant");
            Choice choice = looks.getOrDefault(target.id(), target.wardrobe.defaultChoice);
            return withSelection(target, choice, target.prepare(choice));
        }

        private Binding withSelection(Role target, Choice choice, ClassicReadiness.Prepared replacement) {
            Map<String, Choice> next = new LinkedHashMap<>(looks);
            next.put(target.id(), choice);
            return new Binding(roster, target, next, store, roster.record(target, next, expected), replacement);
        }

        boolean persist(Binding staged) throws IOException {
            return staged.roster == roster && staged.store == store
                    && store.replace(expected, staged.expected);
        }

        String committedRoleId() { return active.id(); }

        @Override public ClassicAppearance appearance() { return prepared.appearance(); }

        @Override public ClassicVoiceProfile voiceProfile() { return prepared.voiceProfile(); }

        @Override public boolean l3Activities() { return prepared.l3Activities(); }

        ClassicReadiness.Prepared runtimeForAlarmCue() { return prepared; }

        @Override public ClassicHomePlayback.PreparedSurface create(Context context,
                Consumer<BooleanSupplier> failed) {
            return prepared.create(context, failed);
        }

        @Override public ClassicHomePlayback.PreparedSurface createPage(Context context,
                Consumer<BooleanSupplier> failed) {
            return prepared.createPage(context, failed);
        }

        @Override public List<ClassicActionTiming.Band> schedule() { return prepared.schedule(); }
    }
}
