"""Check and locally stage only the L3 Java/GLES dependency closure, never pack contents."""
import argparse
import hashlib
import re
from pathlib import Path

ROOTS = ("def/btw", "jp/live2d/motion/b", "jp/live2d/motion/d",
         "jp/live2d/motion/EyeBlinkMotion", "jp/live2d/physics/PhysicsHair")


def closure(root):
    pending = list(ROOTS)
    seen = set()
    while pending:
        descriptor = pending.pop()
        if descriptor in seen:
            continue
        if descriptor.startswith("jp/live2d/"):
            tree = "smali_classes2"
        elif re.fullmatch(r"def/b[tuv][a-z](?:\$[a-z])?", descriptor):
            tree = "smali_classes3"
        else:
            raise ValueError(f"Unexpected dependency: {descriptor}")
        path = root / "archived/decoded" / tree / (descriptor + ".smali")
        text = path.read_text(encoding="utf-8")
        if not re.search(r"^\.class .*?L" + re.escape(descriptor) + ";$", text, re.M):
            raise ValueError(f"Descriptor mismatch: {descriptor}")
        seen.add(descriptor)
        pending.extend(item for item in re.findall(r"L([a-zA-Z0-9_$/]+);", text)
                       if not item.startswith(("java/", "javax/", "dalvik/", "android/")))
    return seen


# The reference MTN parser contains duplicate loops with no exit. Rejoin its
# row branches before populating a single ordered list of curves. Bad samples
# fail closed rather than re-entering a non-advancing parse.
MOTION = r"""
    public static b ah(byte[] data) {
        b result = new b();
        Map<String, Integer> in = new HashMap<>(), out = new HashMap<>();
        String text = new String(data, java.nio.charset.StandardCharsets.UTF_8);
        for (String row : text.split("[\\r\\n]+")) {
            if (row.isEmpty() || row.startsWith("#")) continue;
            int split = row.indexOf('=');
            if (split < 1) continue;
            String key = row.substring(0, split);
            String values = row.substring(split + 1).trim();
            if (key.startsWith("$")) {
                if (!key.equals("$fps") && !key.startsWith("$fade")) continue;
                float n = Float.parseFloat(values);
                if (!Float.isFinite(n) || n < 0) throw new IllegalArgumentException("Motion header");
                if (key.equals("$fps") && n > 5 && n < 121) result.h = n;
                if (key.equals("$fadein")) result.a = (int) n;
                if (key.equals("$fadeout")) result.b = (int) n;
                if (key.startsWith("$fadein:")) in.put(key.substring(8), (int) n);
                if (key.startsWith("$fadeout:")) out.put(key.substring(9), (int) n);
                continue;
            }
            a curve = new a();
            curve.k = key;
            if (key.startsWith(e)) {
                curve.m = 1;
            } else if (key.startsWith(f)) {
                curve.k = key.substring(f.length());
                int slot = java.util.Arrays.asList("X", "Y", "ANCHOR_X", "ANCHOR_Y",
                        "SCALE_X", "SCALE_Y").indexOf(curve.k);
                if (slot < 0) throw new IllegalArgumentException("Unknown layout");
                curve.m = 100 + slot;
            }
            String[] samples = values.split("[, \\t]+");
            if (samples.length == 0) throw new IllegalArgumentException("Missing curve");
            curve.Xo = new float[samples.length];
            for (int j = 0; j < samples.length; j++) {
                curve.Xo[j] = Float.parseFloat(samples[j]);
                if (!Float.isFinite(curve.Xo[j])) throw new IllegalArgumentException("Motion sample");
            }
            result.g.add(curve);
            result.i = Math.max(result.i, samples.length);
        }
        if (result.i == 0) throw new IllegalArgumentException("Empty motion");
        result.k = (int) (result.i * 1000.0f / result.h);
        in.forEach(result::a);
        out.forEach(result::K);
        return result;
    }

"""


def repair(name, source):
    # DEX constants, not dependencies on unrelated launcher code. Both CLINIT
    # and the blink constructor use 0xfa0, the latter also names both parameters.
    source = re.sub(r"^import com\.mimikko\..*?;\n", "", source, flags=re.M)
    source = source.replace("LauncherDefine.TAG_LOAD_INIT_EVENT", "4000")
    source = source.replace("l.bNH", '"PARAM_EYE_L_OPEN"').replace("l.bNI", '"PARAM_EYE_R_OPEN"')
    if name == "def/bvb":
        source = source.replace("?? d", "int d").replace("cat.MAX_VALUE", "Short.MAX_VALUE")
    if name == "def/bty":
        source = source.replace("int i4 = 1;", "int r3 = GL10.GL_SRC_ALPHA, i4 = 1;")
        source = source.replace("com.mimikko.schedule.utils.audiopicker.d.ddZ", "GL10.GL_SRC_COLOR")
    source = source.replace("throw new Exception(", "throw new IllegalArgumentException(")
    source = source.replace("com.liulishuo.filedownloader.model.b.bAr", "0xff")
    if name == "def/bum":
        source = source.replace("extends Exception", "extends RuntimeException")
    if name == "def/but":
        source = source.replace('b, "UTF-8"', 'b, java.nio.charset.StandardCharsets.UTF_8')
        source = re.sub(r"(inputStream|this\.a)\.read\(\)", r"nextByte(\1)", source)
        source = source.replace("this.a.read(", "readExact(")
        source = source.rstrip()[:-1] + """
    private static int nextByte(InputStream in) {
        try {
            int value = in.read();
            if (value < 0) throw new IllegalArgumentException("Truncated model");
            return value;
        } catch (java.io.IOException e) {
            throw new java.io.UncheckedIOException(e);
        }
    }

    private void readExact(byte[] data, int offset, int count) {
        try {
            new java.io.DataInputStream(a).readFully(data, offset, count);
        } catch (java.io.IOException e) {
            throw new java.io.UncheckedIOException(e);
        }
    }
}
"""
    if name == "def/bvj":
        source = source[:source.index("        ByteArrayOutputStream")] + """
        try (InputStream in = new BufferedInputStream(inputStream)) {
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            byte[] buffer = new byte[8192];
            int count;
            while ((count = in.read(buffer)) != -1) out.write(buffer, 0, count);
            return out.toByteArray();
        } catch (java.io.IOException e) {
            throw new java.io.UncheckedIOException(e);
        }
    }
}
"""
    if name == "def/bvi":
        source = source[:source.index("        PrintStream printStream;")] + """
        for (int j = 0; j < i; ++j) System.out.printf("%02X ", bArr[j] & 0xff);
    }

""" + source[source.index("    public static void mU"):]
    if name == "jp/live2d/ALive2DModel":
        source = source[:source.index("        BufferedInputStream buffered")] + """
        try (InputStream input = new BufferedInputStream(new FileInputStream(str))) {
            a(aLive2DModel, input);
        } catch (java.io.IOException ex) {
            throw new java.io.UncheckedIOException(ex);
        }
    }

""" + source[source.index("    public int a(bus "):]
    if name == "def/bvn":
        # The unrolled DEX cases 1..4 truncate at each interpolation axis.
        start = source.index("        if (a == 1)", source.index("public static int a("))
        fallback = source.index("        if (a != 4)", start)
        end = source.index("        int i22 =", fallback)
        source = source[:start] + """
        if (a <= 4) {
            int[] points = new int[1 << a];
            for (int j = 0; j < points.length; j++) points[j] = iArr[aLt[j]];
            for (int axis = 0; axis < a; axis++) {
                for (int j = 0; j < (points.length >> (axis + 1)); j++) {
                    int lo = points[2*j], hi = points[2*j+1];
                    points[j] = (int) (lo + (hi - lo) * aLu[axis]);
                }
            }
            return points[0];
        }
        {
""" + source[source.index("\n", fallback):end] + "    }\n\n" + source[source.index(
            "    public static void a(jp.live2d.b", end):]
    if name == "jp/live2d/physics/PhysicsHair":
        source = source.replace("Math.cos(r0 -", "Math.cos((float) d2 -")
    if name == "jp/live2d/motion/d":
        source = source.replace("z = true;", "z = true;\n                    continue;")
    if name == "jp/live2d/motion/b":
        source = source.replace("return r1.", "return ((a) this.g.get(i)).")
        start = source.index("    /* JADX WARN:")
        end = source.index("    void K(", start)
        source = source[:start] + MOTION + source[end:]
        source = source.replace("                i3 = i + 1;\n                aLive2DModel3 = aLive2DModel2;", "")
        source = re.sub(r"if \(aVar2\.o < 0\) .*?\n                    f4 =", """
                    f3 = aVar2.o < 0 ? au2 : aVar2.o == 0 || aVar.f < 0
                            ? 1.0f : bvo.au((aVar.f - j) / (float) aVar2.o);
                    f4 =""", source, flags=re.S)
    if name == "def/bvp":
        # Original decimal helper has unreachable increments after continue.
        start = source.index("        int i3;", source.index("public static double e("))
        source = source[:start] + """
        int pos = i2;
        boolean negative = pos < i && bArr[pos] == '-';
        if (negative) pos++;
        double value = 0;
        double scale = 1;
        boolean decimal = false;
        while (pos < i) {
            int ch = bArr[pos] & 0xff;
            if (ch == '.' && !decimal) {
                decimal = true;
            } else if (ch >= '0' && ch <= '9') {
                if (decimal) {
                    scale *= 0.1;
                    value += (ch - '0') * scale;
                } else {
                    value = value * 10 + (ch - '0');
                }
            } else break;
            pos++;
        }
        iArr[0] = pos;
        return negative ? -value : value;
    }
}
"""
    if name in ("jp/live2d/motion/a", "jp/live2d/motion/b"):
        source = re.sub(r"(\) / )((?:this|aVar2)\.[abno])\)", r"\1(float) \2)", source)
    if name == "def/bvl":
        source = source.replace("System.exit(i);", 'throw new IllegalStateException("Runtime exit");')
    if name == "def/buu":
        # rf(I): restore both packed switches. The decompiler left the model
        # and drawable cases empty even though this version compiled.
        start = source.index("        if (i2 < 40)")
        source = source[:start] + """
        switch (i2) {
            case 65: return new buf();
            case 66: return new bvb();
            case 67: return new bva();
            case 68: return new bue();
            case 69: return new bud();
            case 70: return new bul();
            case 131: return new buy();
            case 133: return new bux();
            case 136: return new buw();
            case 137: return new buz();
            case 142: return new btv();
            default: throw new IllegalArgumentException("Unknown model record");
        }
    }
}
"""
    if name == "jp/live2d/b":
        # Both the draw walk and depth walk advance to the next bucket on
        # the sentinel or non-increasing links, not back to the same node.
        source = source.replace("s = s2;\n                    }", "s = s2;\n                    } else break;")
    if name == "def/bvb":
        source = source.replace("z = true;", "z = true;\n                                break;")
        source = source.replace("bvaVar.a(f);\n                        } else {",
                                "bvaVar.a(f);\n                            continue;\n                        } else {")
        source = source.replace("i4 = b - 1;", "bvaVar.b(b - 1);\n                            bvaVar.a(0);")
        source = source.replace("i2 = i;\n                        }", "i2 = i;\n                            continue;\n                        }")
    if name == "def/bul":
        source = source.replace("new Integer(e2)", "Integer.valueOf(e2)")
    return source


def local_catalog_source(root, digest):
    if digest is None:
        return None
    if not re.fullmatch(r"[0-9a-f]{64}", digest):
        raise ValueError("Invalid reviewed local catalog digest")
    source = root.absolute() / ("build/private-classic-runtime/local-inputs/"
                                "reviewed/LocalOriginalCatalog.java")
    if not source.is_file() or source.resolve() != source:
        raise ValueError("Reviewed local catalog source unavailable")
    with source.open("rb") as stream:
        content = stream.read(64 * 1024 + 1)
    if not 0 < len(content) <= 64 * 1024 or hashlib.sha256(content).hexdigest() != digest:
        raise ValueError("Reviewed local catalog source does not match its pin")
    return content


def stage(root, dest, catalog_digest=None):
    catalog = local_catalog_source(root, catalog_digest)
    classes = closure(root)
    sources = sorted({name.partition("$")[0] for name in classes})
    print(f"{len(classes)} descriptors, {len(sources)} source files")
    digest = hashlib.sha256()
    for name in sources:
        text = (root / "reference/source" / (name + ".java")).read_text(encoding="utf-8")
        digest.update((name + "\0" + text + "\0").encode("utf-8"))
    if digest.hexdigest() != "ee0b88824e8102272c508d4355a69bab633f89d2e1ab4878b7c52c959c310abb":
        raise ValueError("Reference closure changed; recheck the repairs against smali")
    dest.mkdir(parents=True, exist_ok=False)
    for name in sources:
        text = (root / "reference/source" / (name + ".java")).read_text(encoding="utf-8")
        out = dest / (name + ".java")
        out.parent.mkdir(parents=True, exist_ok=True)
        out.write_text(repair(name, text), encoding="utf-8")
    stage_catalog(dest, catalog)


def stage_catalog(dest, catalog):
    if catalog is None:
        return
    out = dest / "org/mimikko/launcher/companion/LocalOriginalCatalog.java"
    out.parent.mkdir(parents=True, exist_ok=True)
    with out.open("xb") as stream:
        stream.write(catalog)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("root", type=Path)
    parser.add_argument("dest", type=Path)
    parser.add_argument("--local-catalog-sha256")
    args = parser.parse_args()
    stage(args.root, args.dest, args.local_catalog_sha256)
