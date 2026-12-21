package org.mimikko.launcher.companion;

import java.io.IOException;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Random;

/** A pinned local catalog handoff. Not an importer, proof issuer or source of defaults. */
final class ClassicExport {
    interface Backend {
        ClassicReadiness.Prepared bind(ClassicPack pack, String witnessedTap, float[] placement,
                ClassicGaze.View view) throws IOException;
    }

    static final class Variant {
        final ClassicAppearance look;
        final String outfit;
        final String color;
        private final Integer swatchArgb;
        private final int coverRes;
        private final Map<String, ClassicVerifiedFiles.Pin> pins;
        private final float[] placement;
        private final ClassicGaze.View view;
        private final ClassicPlaybackProof proof;
        private final Backend backend;

        Variant(ClassicAppearance look, String outfit, String color,
                Map<String, ClassicVerifiedFiles.Pin> pins, float[] placement, ClassicGaze.View view,
                ClassicPlaybackProof proof, Backend backend) {
            this(look, outfit, color, null, pins, placement, view, proof, backend);
        }

        // Reviewed presentation metadata for this exact row, not proof of the model or its color.
        Variant(ClassicAppearance look, String outfit, String color, Integer swatchArgb,
                Map<String, ClassicVerifiedFiles.Pin> pins, float[] placement, ClassicGaze.View view,
                ClassicPlaybackProof proof, Backend backend) {
            this(look, outfit, color, swatchArgb, 0, pins, placement, view, proof, backend);
        }

        // Optional reviewed local drawable for this outfit, never an inferred URL or atlas.
        Variant(ClassicAppearance look, String outfit, String color, Integer swatchArgb, int coverRes,
                Map<String, ClassicVerifiedFiles.Pin> pins, float[] placement, ClassicGaze.View view,
                ClassicPlaybackProof proof, Backend backend) {
            this.coverRes = coverRes;
            this.look = Objects.requireNonNull(look);
            this.outfit = outfit;
            this.color = color;
            this.swatchArgb = swatchArgb;
            this.pins = ClassicVerifiedFiles.pins(pins);
            if (placement.length != 16) throw new IllegalArgumentException("Expected a 4x4 transform");
            this.placement = placement.clone();
            for (float value : this.placement) {
                if (!Float.isFinite(value)) throw new IllegalArgumentException("Invalid transform");
            }
            this.view = Objects.requireNonNull(view);
            this.proof = Objects.requireNonNull(proof);
            this.backend = Objects.requireNonNull(backend);
        }
    }

    /** The runtime provider cannot supply a raw metadata-only wardrobe. */
    static final class ApprovedCatalog {
        private final ClassicWardrobe.Roster roster;

        private final ClassicVoiceProfile singleProfile;

        private ApprovedCatalog(ClassicWardrobe.Roster roster, ClassicVoiceProfile singleProfile) {
            this.roster = roster;
            this.singleProfile = singleProfile;
        }

        ClassicReadiness.Prepared loadSelected(ClassicWardrobe.Store store) throws IOException {
            return roster.loadSelected(store);
        }
    }

    private ClassicExport() {}

    /** The local source supplies stable IDs and display labels, not profile eligibility. */
    static final class VoicePackage {
        private final ClassicWardrobe.Voice voice;

        VoicePackage(String id, String language, String level, ApprovedCatalog source) {
            if (source.singleProfile == null) throw new IllegalArgumentException("Expected one pinned profile");
            voice = new ClassicWardrobe.Voice(id, language, level, source.singleProfile,
                    source.roster.roles.get(0).wardrobe);
        }
    }

    /** Only previously pinned single-character catalogs may supply a named chooser row. */
    static final class Assistant {
        private final ClassicWardrobe.Role role;

        Assistant(String name, ApprovedCatalog source) {
            if (source.singleProfile == null) throw new IllegalArgumentException("Expected one assistant");
            role = new ClassicWardrobe.Role(name, source.roster.roles.get(0).wardrobe);
        }

        // First is the original package for this assistant, including legacy four-field records.
        Assistant(String name, List<VoicePackage> ordered) {
            if (ordered.isEmpty()) throw new IllegalArgumentException("Missing default voice");
            List<ClassicWardrobe.Voice> voices = new ArrayList<>();
            for (VoicePackage entry : ordered) voices.add(entry.voice);
            role = new ClassicWardrobe.Role(name, voices);
        }
    }

    // The original default goes first. Ordering and labels come from the qualified source.
    static ApprovedCatalog roster(List<Assistant> ordered) {
        List<ClassicWardrobe.Role> roles = new ArrayList<>();
        for (Assistant assistant : ordered) roles.add(assistant.role);
        return new ApprovedCatalog(new ClassicWardrobe.Roster(roles), null);
    }

    /** Only a privately reviewed provider can call this with independently recorded receipts. */
    static ApprovedCatalog catalog(Path appFiles, String release, ClassicAppearance originalDefault,
            ClassicVoiceProfile profile, List<Variant> variants, String... exportFolders) throws IOException {
        String[] path = exportFolders.clone();
        for (String folder : path) ClassicAppearance.checkedId(folder);
        Objects.requireNonNull(profile);
        ClassicAppearance.checkedId(release);
        List<ClassicWardrobe.Choice> choices = new ArrayList<>();
        for (Variant variant : variants) {
            variant.proof.verify(release, variant.look, profile, variant.pins, variant.placement, variant.view);
            choices.add(new ClassicWardrobe.Choice(variant.look, variant.outfit, variant.color,
                    variant.swatchArgb, variant.coverRes, () -> {
                ClassicVerifiedFiles files = ClassicVerifiedFiles.read(appFiles, release, variant.pins, path);
                ClassicPack pack = new ClassicPack(files, variant.look.skin, variant.look.color,
                        profile.language, profile.level, profile.salutation, new Random());
                // Metadata establishes only that the independently witnessed rows can be selected
                // by this exact profile. It must never award its own successful playback receipt.
                if (!variant.look.equals(pack.variant.appearance)
                        || !pack.actions.matchesPlaybackProof(variant.proof)) {
                    throw new IOException("Original export does not match the tested appearance and rows");
                }
                ClassicReadiness.Prepared prepared = variant.backend.bind(pack, variant.proof.tapName,
                        variant.placement.clone(), variant.view);
                if (prepared == null || !profile.equals(prepared.voiceProfile())) {
                    throw new IOException("Runtime did not bind the original profile");
                }
                return prepared;
            }));
        }
        ClassicWardrobe wardrobe = new ClassicWardrobe(release, choices, originalDefault);
        return new ApprovedCatalog(new ClassicWardrobe.Roster(
                Collections.singletonList(new ClassicWardrobe.Role(wardrobe))), profile);
    }
}
