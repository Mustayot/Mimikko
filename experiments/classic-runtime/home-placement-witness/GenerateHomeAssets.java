package org.mimikko.launcher.companion;

import java.nio.file.*;
import java.nio.charset.StandardCharsets;
import java.util.*;
import java.io.IOException;

/** Standalone verification APK only. No original media or production readiness input. */
public final class GenerateHomeAssets {
    public static void main(String[] args) throws IOException {
        Path scratch = Files.createDirectory(Paths.get(args[0]));
        VisualSyntheticFixture.write(scratch);
        Path source = scratch.resolve("classic-verified-work/synthetic-part-pose-v1");
        Path asset = Files.createDirectories(Paths.get(args[1]).resolve("historical-geometry"));
        String mode = args[2];
        float sx = mode.equals("B") ? .85f : 1, sy = mode.equals("B") ? .95f : 1;
        float ox = mode.equals("B") ? .18f : 0, oy = mode.equals("B") ? -.12f : 0;
        String placement = (.02f*sx)+",0,0,0,0,"+(-.028f*sy)+",0,0,0,0,1,0,"
                +(-.64f*sx+ox)+","+(.896f*sy+oy)+",0,1";
        StringBuilder index = new StringBuilder("classic-visual-v1\nrelease=historical-formula-geometry-v1\n"
                + "skin=sample\ncolor=test\nplacement="+placement+"\nview="+sx+","+sy+","+ox+","+oy+"\n");
        // Match the actual private reader's seven-file schema using authored byte sequences only.
        // It intentionally excludes pose/voice/action material and is never a role catalog.
        String prefix = "skins/sample/";
        String desc = prefix+"test/test.model.json";
        Map<String,byte[]> files = new LinkedHashMap<>();
        for (String key : Arrays.asList(prefix+"sample.moc",prefix+"sample.physics.json",
                prefix+"sample.hitarea.json",prefix+"test/textures/blue.png",prefix+"test/textures/orange.png")) {
            files.put(key,Files.readAllBytes(source.resolve(key)));
        }
        files.put(prefix+"test/textures/control.png",files.get(prefix+"test/textures/blue.png"));
        files.put(desc,("{\"model\":\"../sample.moc\",\"physics\":\"../sample.physics.json\","
                +"\"hit_areas\":\"../sample.hitarea.json\",\"textures\":[\"textures/blue.png\","
                +"\"textures/orange.png\",\"textures/control.png\"]}").getBytes(StandardCharsets.UTF_8));
        for (Map.Entry<String,byte[]> entry:files.entrySet()) {
            Path out=asset.resolve(entry.getKey()); Files.createDirectories(out.getParent());
            byte[] bytes=entry.getValue();
            index.append(entry.getKey()).append(' ').append(bytes.length).append(' ')
                .append(ClassicVerifiedFiles.hex(ClassicVerifiedFiles.sha256().digest(bytes))).append('\n');
            // Independent negative: retain the exact pin but damage the authored moc.
            if (mode.equals("bad") && entry.getKey().endsWith(".moc")) {
                bytes=bytes.clone(); bytes[0]^=1;
            }
            Files.write(out,bytes);
        }
        Files.write(asset.resolve("classic-visual-manifest.txt"), index.toString().getBytes(StandardCharsets.US_ASCII));
    }
}
