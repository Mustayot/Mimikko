package org.mimikko.launcher.companion;

import java.util.Objects;

/** Action/voice filters owned by the current servant. The wardrobe never writes these. */
final class ClassicVoiceProfile {
    final String language;
    final int level;
    final String salutation;

    ClassicVoiceProfile(String language, int level, String salutation) {
        this.language = Objects.requireNonNull(language);
        this.salutation = Objects.requireNonNull(salutation);
        if (language.isEmpty() || level < 0) throw new IllegalArgumentException("Classic voice profile");
        this.level = level;
    }

    @Override public boolean equals(Object other) {
        if (!(other instanceof ClassicVoiceProfile)) return false;
        ClassicVoiceProfile profile = (ClassicVoiceProfile) other;
        return level == profile.level && language.equals(profile.language) && salutation.equals(profile.salutation);
    }

    @Override public int hashCode() { return Objects.hash(language, level, salutation); }
}
