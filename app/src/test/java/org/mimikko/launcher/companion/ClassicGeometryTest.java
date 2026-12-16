package org.mimikko.launcher.companion;

import org.junit.Test;

import java.util.Arrays;
import java.util.HashMap;
import java.util.Map;

import static org.junit.Assert.*;

public class ClassicGeometryTest {
    private static final String ROOT = "skins/outfit/";
    private static final String COLOR = ROOT + "color/";
    private final Map<String, Object> index = new HashMap<>();

    public ClassicGeometryTest() {
        Map<String, Object> model = new HashMap<>();
        model.put("model", "../outfit.moc");
        model.put("physics", "../outfit.physics.json");
        model.put("hit_areas", "../outfit.hitarea.json");
        model.put("textures", Arrays.asList("textures/z.png", "textures/a.png"));
        index.put(COLOR + "color.model.json", model);
        for (String key : new String[] {ROOT + "outfit.moc", ROOT + "outfit.physics.json",
                ROOT + "outfit.hitarea.json", COLOR + "textures/z.png", COLOR + "textures/a.png"}) {
            index.put(key, Boolean.TRUE);
        }
    }

    @Test public void geometryBindsWithoutActionOrProfileMetadata() {
        ClassicGeometry visual = new ClassicGeometry(index, "outfit", "color");
        assertEquals(ROOT + "outfit.moc", visual.model);
        assertEquals(ROOT + "outfit.physics.json", visual.physics);
        assertEquals(ROOT + "outfit.hitarea.json", visual.hitAreas);
        assertEquals(Arrays.asList(COLOR + "textures/z.png", COLOR + "textures/a.png"), visual.textures);
    }

    @Test public void theSameGeometryAloneCannotConstructProductVariant() {
        new ClassicGeometry(index, "outfit", "color");
        assertThrows(IllegalArgumentException.class, () -> new ClassicVariant(index, "outfit", "color"));
        index.remove(COLOR + "textures/z.png");
        assertThrows(IllegalArgumentException.class, () -> new ClassicGeometry(index, "outfit", "color"));
    }
}
