"""Exercise the locally staged Cubism error and ID ownership from two GL workers."""
import importlib.util
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
STAGE = ROOT / "experiments/classic-runtime/stage.py"
DONORS = ("jp/live2d/Live2D", "def/buq", "def/buo", "def/bup", "def/bur", "def/bus")


@unittest.skipUnless(shutil.which("java"), "JDK required")
class ClassicRenderRuntimeOwnershipTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        spec = importlib.util.spec_from_file_location("classic_stage", STAGE)
        stage = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(stage)
        temp = tempfile.TemporaryDirectory()
        cls.addClassCleanup(temp.cleanup)
        cls.out = Path(temp.name)
        paths = []
        for name in DONORS:
            donor = (ROOT / "reference/source" / (name + ".java")).read_text(encoding="utf-8")
            path = cls.out / (name.rpartition("/")[2] + ".java")
            path.write_text(stage.repair(name, donor), encoding="utf-8")
            paths.append(path)
        probe = cls.out / "ClassicRenderOwnershipProbe.java"
        probe.write_text(PROBE, encoding="utf-8")
        subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-proc:none",
                        "-d", temp.name, *map(str, paths), str(probe)], check=True, timeout=30)

    def test_peer_error_cannot_be_consumed_by_healthy_renderer(self):
        self.run_probe("errors")

    def test_concurrent_model_lookups_use_one_canonical_identity(self):
        for name in ("deformer", "parameter", "part", "draw"):
            with self.subTest(name=name):
                self.run_probe(name)

    def run_probe(self, mode):
        result = subprocess.run(["java", "-cp", str(self.out), "ClassicRenderOwnershipProbe", mode],
                                capture_output=True, text=True, timeout=20)
        self.assertEqual(result.returncode, 0, result.stderr)


PROBE = """
import def.*;
import jp.live2d.Live2D;
import java.lang.reflect.Field;
import java.util.HashMap;
import java.util.concurrent.*;
import java.util.function.Function;

public final class ClassicRenderOwnershipProbe {
    static void check(boolean pass, String reason) {
        if (!pass) throw new AssertionError(reason);
    }

    static void await(CountDownLatch event) {
        try { check(event.await(5, TimeUnit.SECONDS), "worker timeout"); }
        catch (InterruptedException interrupted) { throw new AssertionError(interrupted); }
    }

    // The same persistent worker alternates success and independent load/update failures.
    static void errors() throws Exception {
        ExecutorService page = Executors.newSingleThreadExecutor();
        try {
            for (int code : new int[]{1000, 1100, 4000}) {
                page.submit(() -> Live2D.qV(code)).get(5, TimeUnit.SECONDS);
                check(Live2D.getError() == 0, "healthy Home drained Assistant error " + code);
                Live2D.qV(2002);
                check(page.submit(Live2D::getError).get(5, TimeUnit.SECONDS) == code,
                        "Assistant's exact error disappeared");
                check(page.submit(Live2D::getError).get(5, TimeUnit.SECONDS) == 0,
                        "Assistant's error did not clear on its own read");
                check(Live2D.getError() == 2002 && Live2D.getError() == 0,
                        "read-clear leaked or modified Home's separate error");
            }
        } finally {
            page.shutdownNow();
        }
    }

    // Pause only the first lookup immediately after reading a missing ID. Before the repair,
    // the second renderer can complete the same lookup and insert another identity. No sleeps,
    // repeated attempts, or reliance on HashMap corruption to reproduce the missing join.
    static void identity(Class<?> type, String member, Function<String, Object> intern)
            throws Exception {
        Field field = type.getDeclaredField(member);
        field.setAccessible(true);
        Object original = field.get(null);
        CountDownLatch pausedRead = new CountDownLatch(1), finishRead = new CountDownLatch(1),
                peerEntered = new CountDownLatch(1);
        String id = "MODEL_PROBE_" + type.getSimpleName();
        HashMap<Object,Object> gate = new HashMap<Object,Object>() {
            @Override public Object get(Object key) {
                Object value = super.get(key);
                if (id.equals(key) && Thread.currentThread().getName().equals("check-home")) {
                    pausedRead.countDown();
                    await(finishRead);
                }
                return value;
            }
        };
        field.set(null, gate);
        FutureTask<Object> first = new FutureTask<>(() -> intern.apply(id));
        FutureTask<Object> second = new FutureTask<>(() -> {
            peerEntered.countDown();
            return intern.apply(new String(id));
        });
        Thread home = new Thread(first, "check-home"), page = new Thread(second, "check-page");
        try {
            home.start();
            await(pausedRead);
            page.start();
            await(peerEntered);
            long stop = System.nanoTime() + TimeUnit.SECONDS.toNanos(5);
            while (!second.isDone() && page.getState() != Thread.State.BLOCKED
                    && System.nanoTime() < stop) Thread.yield();
            check(second.isDone() || page.getState() == Thread.State.BLOCKED,
                    "neither peer lookup nor exclusion completed");
            finishRead.countDown();
            Object canonical = first.get(5, TimeUnit.SECONDS);
            check(canonical == second.get(5, TimeUnit.SECONDS) && canonical == intern.apply(id),
                    type.getSimpleName() + " assigned different identities to one model ID");
            check(canonical != intern.apply(id + "_OTHER"),
                    type.getSimpleName() + " merged different model IDs");
        } finally {
            finishRead.countDown();
            home.join(5000);
            page.join(5000);
            field.set(null, original);
        }
    }

    public static void main(String[] args) throws Exception {
        switch (args[0]) {
            case "errors": errors(); break;
            case "deformer":
                identity(buo.class, "b", buo::mM);
                check(buo.aLC() == buo.mM("DST_BASE"), "canonical root deformer diverged");
                break;
            case "parameter": identity(bur.class, "a", bur::mO); break;
            case "part": identity(bus.class, "a", bus::mP); break;
            case "draw": identity(bup.class, "a", bup::mN); break;
            default: throw new AssertionError("unknown control");
        }
    }
}
"""
