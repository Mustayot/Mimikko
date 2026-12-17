"""Host controls for the build-only Classic catalog source (not Android or media evidence)."""
import hashlib
import os
import importlib.util
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest


ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main/java/org/mimikko/launcher/companion"
SPEC = importlib.util.spec_from_file_location(
    "classic_stage", ROOT / "experiments/classic-runtime/stage.py")
STAGE = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(STAGE)
PACKAGE = "org.mimikko.launcher.companion"

# Stand-ins for the Android context and already-tested typed catalog boundary.
CONTEXT = """package android.content;
public final class Context {
    private final java.io.File dir;
    public Context(java.io.File dir) { this.dir = dir; }
    public java.io.File getFilesDir() {
        if (dir == null) throw new AssertionError("ordinary load opened storage");
        return dir;
    }
}
"""
TYPES = """package org.mimikko.launcher.companion;
import java.nio.file.Path;
final class ClassicReadiness {
    interface Prepared {}
}
final class ClassicSelectionStore {
    final Path path;
    ClassicSelectionStore(Path path) { this.path = path; }
}
final class ClassicExport {
    static final class ApprovedCatalog {
        static final ClassicReadiness.Prepared PREPARED = new ClassicReadiness.Prepared() {};
        ClassicReadiness.Prepared loadSelected(ClassicSelectionStore store) {
            if (!store.path.endsWith("sandbox/classic-selection")) {
                throw new AssertionError("selection escaped the app-files boundary");
            }
            return PREPARED;
        }
    }
}
"""
RUN = """package org.mimikko.launcher.companion;
import android.content.Context;
import java.io.IOException;
import java.nio.file.Paths;

public final class GateCheck {
    public static void main(String[] args) throws Exception {
        String kind = args[0];
        System.setProperty("initialization_allowed", "false");
        boolean yes = kind.equals("valid") || kind.equals("noCatalog") ||
                kind.equals("failedConstruction") || kind.equals("failedReceipt");
        if (ClassicRuntime.configured() != yes) throw new AssertionError("capability " + kind);
        System.setProperty("initialization_allowed", "true");
        if (!yes) {
            if (ClassicRuntime.load(new Context(null)) != null) throw new AssertionError("unexpected load");
            return;
        }
        try {
            ClassicReadiness.Prepared result = ClassicRuntime.load(
                    new Context(Paths.get(args[1]).resolve("sandbox").toFile()));
            if (!kind.equals("valid") || result != ClassicExport.ApprovedCatalog.PREPARED) {
                throw new AssertionError("unexpected ready result");
            }
        } catch (IOException blocked) {
            if (kind.equals("valid")) throw blocked;
        }
    }
}
"""
VALID = """package org.mimikko.launcher.companion;
final class LocalOriginalCatalog implements ClassicRuntime.Provider {
    static {
        if (!Boolean.getBoolean("initialization_allowed")) {
            throw new AssertionError("configured() initialized the provider");
        }
    }
    LocalOriginalCatalog() {}
    public ClassicExport.ApprovedCatalog load(java.nio.file.Path appFiles) throws java.io.IOException {
        if (!appFiles.endsWith("sandbox")) throw new AssertionError("unexpected app-files boundary");
        return new ClassicExport.ApprovedCatalog();
    }
}
"""


class ClassicCatalogSourceTest(unittest.TestCase):
    def test_stages_only_the_requested_exact_source(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory).resolve()
            local = root / "build/private-classic-runtime/local-inputs/reviewed/LocalOriginalCatalog.java"
            local.parent.mkdir(parents=True)
            content = VALID.encode()
            pin = hashlib.sha256(content).hexdigest()
            local.write_bytes(content)
            # Neighbors and ordinary/no-digest builds must not stage any Java or media.
            local.with_name("neighbor.java").write_bytes(b"unused")
            local.with_name("input.ogg").write_bytes(b"unused")
            stage = root / "out"
            STAGE.stage_catalog(stage, STAGE.local_catalog_source(root, None))
            self.assertFalse(stage.exists())
            STAGE.stage_catalog(stage, STAGE.local_catalog_source(root, pin))
            files = [item for item in stage.rglob("*") if item.is_file()]
            self.assertEqual(files, [stage / Path(*PACKAGE.split(".")) / local.name])
            self.assertEqual(files[0].read_bytes(), content)
            with self.assertRaises(FileExistsError):
                STAGE.stage_catalog(stage, content)

            local.unlink()
            with self.assertRaises(ValueError):
                STAGE.local_catalog_source(root, pin)
            for changed in (b"", content + b" ", b"x" * 65537):
                local.write_bytes(changed)
                with self.assertRaises(ValueError):
                    STAGE.local_catalog_source(root, pin)
            with self.assertRaises(ValueError):
                STAGE.local_catalog_source(root, "x")
            local.unlink()
            external = root / local.name
            external.write_bytes(content)
            local.symlink_to(external)
            with self.assertRaises(ValueError):
                STAGE.local_catalog_source(root, pin)
            local.unlink()
            named = local.parent.with_name("outside")
            local.parent.rename(named)
            (named / local.name).write_bytes(content)
            local.parent.symlink_to(named, target_is_directory=True)
            with self.assertRaises(ValueError):
                STAGE.local_catalog_source(root, pin)

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_compiled_provider_capability_and_preparation_fail_closed(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory).resolve()
            classes = root / "ordinary"
            classes.mkdir()
            context = root / "Context.java"
            context.write_text(CONTEXT, encoding="utf-8")
            types = root / "Types.java"
            types.write_text(TYPES, encoding="utf-8")
            gate = root / "GateCheck.java"
            gate.write_text(RUN, encoding="utf-8")
            compiler = ["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-proc:none",
                        "-source", "8", "-target", "8", "-Xlint:-options"]
            subprocess.run(compiler + ["-d", str(classes), str(APP / "ClassicRuntime.java"),
                                      str(context), str(types), str(gate)], check=True)
            sandbox = root / "sandbox"
            sandbox.mkdir()
            retained = sandbox / "classic-selection"
            retained.write_bytes(b"previous selection")
            provider = root / "LocalOriginalCatalog.java"
            malformed_type = VALID.replace("implements ClassicRuntime.Provider", "")
            variants = {
                "ordinary": None,
                "wrongType": malformed_type,
                "privateConstructor": VALID.replace("    LocalOriginalCatalog()", "    private LocalOriginalCatalog()"),
                "wrongConstructor": VALID.replace("    LocalOriginalCatalog()", "    LocalOriginalCatalog(int value)"),
                "abstractType": VALID.replace("final class", "abstract class"),
                "valid": VALID,
                "noCatalog": VALID.replace("return new ClassicExport.ApprovedCatalog();", "return null;"),
                "failedConstruction": VALID.replace("LocalOriginalCatalog() {}",
                                                    "LocalOriginalCatalog() { throw new IllegalStateException(); }"),
                "failedReceipt": VALID.replace("return new ClassicExport.ApprovedCatalog();",
                                               'throw new java.io.IOException("mismatched independent receipt");'),
            }
            for kind, source in variants.items():
                with self.subTest(kind=kind):
                    dest = root / kind
                    if source is not None:
                        dest.mkdir()
                        provider.write_text(source, encoding="utf-8")
                        subprocess.run(compiler + ["-cp", str(classes), "-d", str(dest), str(provider)],
                                       check=True)
                    else:
                        # An app-private, correctly named source file is inert.
                        (sandbox / provider.name).write_text(VALID, encoding="utf-8")
                    classpath = str(classes) if dest == classes else str(classes) + os.pathsep + str(dest)
                    subprocess.run(["java", "-cp", classpath, PACKAGE + ".GateCheck", kind, str(root)],
                                   check=True)
                    self.assertEqual(retained.read_bytes(), b"previous selection")


if __name__ == "__main__":
    unittest.main()
