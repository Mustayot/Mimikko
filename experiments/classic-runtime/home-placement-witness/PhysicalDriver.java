package org.mimikko.launcher.companion;

import android.graphics.SurfaceTexture;
import android.os.Build;
import java.util.Locale;
import javax.microedition.khronos.opengles.GL10;

/** A separate, disposed EGL window using the same maintained GLES1 opener. */
public final class PhysicalDriver {
    public static String identity() {
        SurfaceTexture texture=new SurfaceTexture(false);
        ClassicGlWindow window=new ClassicGlWindow();
        try {
            texture.setDefaultBufferSize(16,16);
            GL10 gl=window.open(texture);
            String version=gl.glGetString(GL10.GL_VERSION);
            String renderer=gl.glGetString(GL10.GL_RENDERER);
            String vendor=gl.glGetString(GL10.GL_VENDOR);
            if(version==null||renderer==null||vendor==null||!version.startsWith("OpenGL ES-CM 1."))
                throw new AssertionError("P1_DRIVER_BLOCKED no GLES1 identity");
            String name=(renderer+" "+vendor).toLowerCase(Locale.ROOT);
            String family=null;
            for(String candidate:new String[]{"adreno","mali","powervr","xclipse","immortalis","tegra"})
                if(name.contains(candidate)) family=candidate;
            String fingerprint=Build.FINGERPRINT.toLowerCase(Locale.ROOT);
            if(family==null||name.matches(".*(swiftshader|llvmpipe|lavapipe|emulator|software).*")
                ||fingerprint.startsWith("generic")||fingerprint.contains("emulator"))
                throw new AssertionError("P1_DRIVER_BLOCKED unqualified hardware");
            return "P1_DRIVER_HARDWARE_GLES1="+family+" API="+Build.VERSION.SDK_INT;
        } finally {
            try { window.close(); } finally { texture.release(); }
        }
    }
}
