package org.mimikko.launcher.companion;

import static java.lang.foreign.ValueLayout.ADDRESS;
import static java.lang.foreign.ValueLayout.JAVA_BYTE;
import static java.lang.foreign.ValueLayout.JAVA_FLOAT;
import static java.lang.foreign.ValueLayout.JAVA_INT;

import java.lang.foreign.Arena;
import java.lang.foreign.FunctionDescriptor;
import java.lang.foreign.Linker;
import java.lang.foreign.MemoryLayout;
import java.lang.foreign.MemorySegment;
import java.lang.foreign.SymbolLookup;
import java.lang.invoke.MethodHandle;
import java.lang.reflect.Proxy;
import java.nio.ByteBuffer;
import java.util.HashMap;
import java.util.Map;

import javax.microedition.khronos.opengles.GL10;

/** Host-only real Mesa desktop GL/EGL pbuffer. No Android compositor or original model is loaded. */
public final class ClassicHeldFrameMesa implements AutoCloseable {
    private static final int WIDTH = 257, HEIGHT = 73, EGL_NONE = 0x3038;
    private final Arena arena = Arena.ofConfined();
    private final Linker linker = Linker.nativeLinker();
    private final SymbolLookup egl = SymbolLookup.libraryLookup("libEGL.so.1", arena);
    private final Map<String, MethodHandle> glFunctions = new HashMap<>();
    private MemorySegment display = MemorySegment.NULL;
    private MemorySegment surface = MemorySegment.NULL;
    private MemorySegment context = MemorySegment.NULL;
    private int reads;
    private boolean injectReadError;
    private Integer injectedAlphaBits;

    private static void check(boolean condition, String reason) {
        if (!condition) throw new AssertionError(reason);
    }

    private MethodHandle egl(String name, MemoryLayout result, MemoryLayout... args) {
        return linker.downcallHandle(egl.find(name).orElseThrow(), FunctionDescriptor.of(result, args));
    }

    private MethodHandle gl(String name, MemoryLayout result, MemoryLayout... args) throws Throwable {
        MethodHandle cached = glFunctions.get(name);
        if (cached != null) return cached;
        MemorySegment pointer = (MemorySegment) egl("eglGetProcAddress", ADDRESS, ADDRESS)
                .invokeWithArguments(arena.allocateUtf8String(name));
        check(!pointer.equals(MemorySegment.NULL), name);
        MethodHandle call = linker.downcallHandle(pointer, result == null
                ? FunctionDescriptor.ofVoid(args) : FunctionDescriptor.of(result, args));
        glFunctions.put(name, call);
        return call;
    }

    private MemorySegment ints(int... values) {
        MemorySegment data = arena.allocate((long) values.length * JAVA_INT.byteSize(), JAVA_INT.byteAlignment());
        for (int i = 0; i < values.length; i++) data.setAtIndex(JAVA_INT, i, values[i]);
        return data;
    }

    private boolean open(boolean wide) throws Throwable {
        display = (MemorySegment) egl("eglGetDisplay", ADDRESS, ADDRESS).invokeWithArguments(MemorySegment.NULL);
        check(!display.equals(MemorySegment.NULL), "No Mesa display");
        check((int) egl("eglInitialize", JAVA_INT, ADDRESS, ADDRESS, ADDRESS)
                .invokeWithArguments(display, MemorySegment.NULL, MemorySegment.NULL) != 0, "eglInitialize");
        check((int) egl("eglBindAPI", JAVA_INT, JAVA_INT).invokeWithArguments(0x30a2) != 0, "desktop GL API");
        MemorySegment selected = arena.allocate(ADDRESS);
        MemorySegment count = ints(0);
        // Wider optional target uses EGL_EXT_pixel_format_float.
        MemorySegment format = wide
                ? ints(0x3033, 1, 0x3040, 8, 0x3024, 16, 0x3023, 16, 0x3022, 16, 0x3021, 16,
                        0x3339, 0x333B, EGL_NONE)
                : ints(0x3033, 1, 0x3040, 8, 0x3024, 8, 0x3023, 8, 0x3022, 8, 0x3021, 8, EGL_NONE);
        boolean found = (int) egl("eglChooseConfig", JAVA_INT, ADDRESS, ADDRESS, ADDRESS, JAVA_INT, ADDRESS)
                .invokeWithArguments(display, format, selected, 1, count) != 0 && count.get(JAVA_INT, 0) == 1;
        if (wide && !found) return false;
        check(found, "No desktop GL RGBA8 pbuffer config");
        MemorySegment config = selected.get(ADDRESS, 0);
        surface = (MemorySegment) egl("eglCreatePbufferSurface", ADDRESS, ADDRESS, ADDRESS, ADDRESS)
                .invokeWithArguments(display, config, ints(0x3057, WIDTH, 0x3056, HEIGHT, EGL_NONE));
        check(!surface.equals(MemorySegment.NULL), "Mesa pbuffer");
        context = (MemorySegment) egl("eglCreateContext", ADDRESS, ADDRESS, ADDRESS, ADDRESS, ADDRESS)
                .invokeWithArguments(display, config, MemorySegment.NULL, ints(0x3098, 2, EGL_NONE));
        check(!context.equals(MemorySegment.NULL), "Mesa desktop GL context");
        check((int) egl("eglMakeCurrent", JAVA_INT, ADDRESS, ADDRESS, ADDRESS, ADDRESS)
                .invokeWithArguments(display, surface, surface, context) != 0, "eglMakeCurrent");
        gl("glViewport", null, JAVA_INT, JAVA_INT, JAVA_INT, JAVA_INT).invokeWithArguments(0, 0, WIDTH, HEIGHT);
        return true;
    }

    private GL10 api() {
        return (GL10) Proxy.newProxyInstance(GL10.class.getClassLoader(), new Class<?>[] {GL10.class},
                (proxy, method, args) -> {
                    String name = method.getName();
                    switch (name) {
                        case "glGetError": return gl(name, JAVA_INT).invokeWithArguments();
                        case "glGetIntegerv":
                            MemorySegment value = ints(0);
                            gl(name, null, JAVA_INT, ADDRESS).invokeWithArguments(args[0], value);
                            int observed = value.get(JAVA_INT, 0);
                            ((int[]) args[1])[(int) args[2]] = (int) args[0] == GL10.GL_ALPHA_BITS
                                    && injectedAlphaBits != null ? injectedAlphaBits : observed;
                            return null;
                        case "glReadPixels":
                            reads++;
                            int format = injectReadError ? 0 : (int) args[4];
                            gl(name, null, JAVA_INT, JAVA_INT, JAVA_INT, JAVA_INT, JAVA_INT, JAVA_INT, ADDRESS)
                                    .invokeWithArguments(args[0], args[1], args[2], args[3], format, args[5],
                                            MemorySegment.ofBuffer((ByteBuffer) args[6]));
                            return null;
                        case "glColorMask":
                            gl(name, null, JAVA_BYTE, JAVA_BYTE, JAVA_BYTE, JAVA_BYTE)
                                    .invokeWithArguments(bit(args[0]), bit(args[1]), bit(args[2]), bit(args[3]));
                            return null;
                        case "glClearColor":
                            gl(name, null, JAVA_FLOAT, JAVA_FLOAT, JAVA_FLOAT, JAVA_FLOAT).invokeWithArguments(args);
                            return null;
                        case "glPixelStorei":
                            gl(name, null, JAVA_INT, JAVA_INT).invokeWithArguments(args);
                            return null;
                        case "glClear":
                        case "glEnable":
                        case "glDisable":
                            gl(name, null, JAVA_INT).invokeWithArguments(args);
                            return null;
                        default: throw new AssertionError("Unexpected GL10 call " + name);
                    }
                });
    }

    private static byte bit(Object arg) { return (byte) ((boolean) arg ? 1 : 0); }

    private static void reject(Runnable test, String acceptedError, String message) {
        try {
            test.run();
        } catch (IllegalStateException expected) {
            check(expected.getMessage().equals(acceptedError), "wrong rejection: " + expected.getMessage());
            return;
        }
        throw new AssertionError(message);
    }

    private ByteBuffer pixels(GL10 gl, int x, int y, int w, int h) {
        ByteBuffer bytes = ByteBuffer.allocateDirect(w * h * 4);
        gl.glPixelStorei(GL10.GL_PACK_ALIGNMENT, 1);
        gl.glReadPixels(x, y, w, h, GL10.GL_RGBA, GL10.GL_UNSIGNED_BYTE, bytes);
        check(gl.glGetError() == GL10.GL_NO_ERROR, "witness pixel read");
        return bytes;
    }

    private void verify() throws Throwable {
        GL10 gl = api();
        gl.glClearColor(.25f, .5f, .75f, 0f);
        gl.glClear(GL10.GL_COLOR_BUFFER_BIT);
        ByteBuffer blank = pixels(gl, 0, 0, 1, 1);
        check(blank.get(0) != 0 && blank.get(3) == 0, "fixture should contain hidden RGB in transparent pixels");
        gl.glPixelStorei(GL10.GL_PACK_ALIGNMENT, 8);
        reads = 0;
        reject(() -> ClassicHeldFrame.mask(gl, WIDTH, HEIGHT, WIDTH, HEIGHT),
                "Classic trial producer is fully transparent",
                "producer-blank framebuffer passed before the transparent swap");
        int[] alignment = {0};
        gl.glGetIntegerv(GL10.GL_PACK_ALIGNMENT, alignment, 0);
        check(reads == 2 && alignment[0] == 8, "blank scan did not cover both tiles or leaked pack alignment");
        check(pixels(gl, 0, 0, 1, 1).get(0) != 0, "rejected producer was masked instead of failing");
        System.out.println("Mesa desktop GL: producer blank with hidden RGB rejected");

        gl.glEnable(GL10.GL_SCISSOR_TEST);
        gl("glScissor", null, JAVA_INT, JAVA_INT, JAVA_INT, JAVA_INT)
                .invokeWithArguments(WIDTH - 1, HEIGHT - 1, 1, 1);
        gl.glClearColor(1f, 0f, 0f, 1f / 255f);
        gl.glClear(GL10.GL_COLOR_BUFFER_BIT);
        gl.glDisable(GL10.GL_SCISSOR_TEST);
        check(pixels(gl, WIDTH - 1, HEIGHT - 1, 1, 1).get(3) == 1, "low-alpha fixture not exact");
        gl.glPixelStorei(GL10.GL_PACK_ALIGNMENT, 8);
        reads = 0;
        ClassicHeldFrame.mask(gl, WIDTH, HEIGHT, WIDTH, HEIGHT);
        gl.glGetIntegerv(GL10.GL_PACK_ALIGNMENT, alignment, 0);
        check(reads == 2 && alignment[0] == 8, "low-alpha far corner was skipped or pack alignment leaked");
        ByteBuffer cleared = pixels(gl, 0, 0, WIDTH, HEIGHT);
        for (int i = 0; i < cleared.capacity(); i++) check(cleared.get(i) == 0, "mask not raw RGBA-zero");
        System.out.println("Mesa desktop GL: real alpha=1 accepted, then transparent mask verified");

        int before = reads;
        reject(() -> ClassicHeldFrame.mask(gl, WIDTH, HEIGHT, WIDTH - 1, HEIGHT),
                "Classic trial EGL buffer does not match its bounded scene", "mismatched extent accepted");
        reject(() -> ClassicHeldFrame.mask(gl, 4097, 4097, 4097, 4097),
                "Classic trial EGL buffer does not match its bounded scene", "unbounded scan accepted");
        check(reads == before, "invalid extent reached pixels");
        gl.glPixelStorei(GL10.GL_PACK_ALIGNMENT, 8);
        injectReadError = true;
        reject(() -> ClassicHeldFrame.mask(gl, WIDTH, HEIGHT, WIDTH, HEIGHT),
                "Classic trial producer readback failed", "GL-invalid read accepted");
        gl.glGetIntegerv(GL10.GL_PACK_ALIGNMENT, alignment, 0);
        check(reads == before + 1 && alignment[0] == 8, "read error did not abort or restore pack state");
        System.out.println("Mesa desktop GL: wrong/oversized extent and real read error rejected");

        injectReadError = false;
        before = reads;
        for (int bits : new int[] {0, 2, 7}) {
            injectedAlphaBits = bits;
            reject(() -> ClassicHeldFrame.mask(gl, WIDTH, HEIGHT, WIDTH, HEIGHT),
                    "Classic trial requires at least 8 alpha bits for byte readback",
                    "unknown/unsupported alpha width accepted: " + bits);
        }
        check(reads == before, "unsupported alpha format triggered a read");
        System.out.println("GL10 query negatives: alpha widths 0/2/7 rejected before any read");
    }

    private void verifyWide() {
        GL10 gl = api();
        int[] bits = {0};
        gl.glGetIntegerv(GL10.GL_ALPHA_BITS, bits, 0);
        check(bits[0] >= 16, "wider EGL buffer did not expose its alpha plane");
        gl.glClearColor(.25f, .5f, .75f, 1f / 255f);
        gl.glClear(GL10.GL_COLOR_BUFFER_BIT);
        check(pixels(gl, 0, 0, 1, 1).get(3) == 1, "wide target did not yield the expected byte alpha");
        ClassicHeldFrame.mask(gl, WIDTH, HEIGHT, WIDTH, HEIGHT);
        check(pixels(gl, 0, 0, 1, 1).get(3) == 0, "wider EGL target was not masked");
        System.out.println("Mesa desktop GL: actual " + bits[0] + "-bit alpha target accepted via RGBA byte read");
    }

    @Override public void close() throws Exception {
        try {
            if (!display.equals(MemorySegment.NULL)) {
                egl("eglMakeCurrent", JAVA_INT, ADDRESS, ADDRESS, ADDRESS, ADDRESS)
                        .invokeWithArguments(display, MemorySegment.NULL, MemorySegment.NULL, MemorySegment.NULL);
                if (!surface.equals(MemorySegment.NULL)) {
                    egl("eglDestroySurface", JAVA_INT, ADDRESS, ADDRESS).invokeWithArguments(display, surface);
                }
                if (!context.equals(MemorySegment.NULL)) {
                    egl("eglDestroyContext", JAVA_INT, ADDRESS, ADDRESS).invokeWithArguments(display, context);
                }
                egl("eglTerminate", JAVA_INT, ADDRESS).invokeWithArguments(display);
            }
        } catch (Throwable failed) {
            throw new Exception(failed);
        } finally {
            arena.close();
        }
    }

    public static void main(String[] args) throws Throwable {
        try (ClassicHeldFrameMesa fixture = new ClassicHeldFrameMesa()) {
            fixture.open(false);
            fixture.verify();
        }
        try (ClassicHeldFrameMesa fixture = new ClassicHeldFrameMesa()) {
            if (fixture.open(true)) fixture.verifyWide();
            else System.out.println("Mesa desktop GL: wider pbuffer configuration unavailable");
        }
    }
}
