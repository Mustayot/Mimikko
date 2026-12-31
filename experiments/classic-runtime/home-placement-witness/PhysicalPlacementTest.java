package org.mimikko.launcher.companion;

import android.os.Bundle;
import android.test.InstrumentationTestCase;
import java.io.InputStream;

/** Platform instrumentation/JUnit3 bridge: no extra runtime dependencies. */
public final class PhysicalPlacementTest extends InstrumentationTestCase {
    public void testPlacement() throws Exception {
        String variant;
        try(InputStream stream=getInstrumentation().getTargetContext().getAssets().open("witness-variant.txt")) {
            int marker=stream.read();
            assertEquals(-1,stream.read());
            variant=marker=='X'?"bad":String.valueOf((char)marker);
            assertTrue("A".equals(variant)||"B".equals(variant)||"bad".equals(variant));
        }
        String identity=PhysicalDriver.identity();
        Bundle driver=new Bundle();
        driver.putString("stream","\n"+identity+"\n");
        getInstrumentation().sendStatus(2,driver);
        String receipt=new PlacementWitness(getInstrumentation()).run(variant);
        Bundle result=new Bundle();
        result.putString("stream","\n"+receipt);
        getInstrumentation().sendStatus(2,result);
    }
}
