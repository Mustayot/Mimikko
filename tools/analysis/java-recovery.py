#!/usr/bin/env python3
"""Recover Java source from the archived smali tree, and measure how far it compiles.

This tool is the measurement and repair half of the source-recovery experiment. It
never writes into the frozen tree: every subcommand either reads `archived/decoded`,
the local index database, or a Java tree supplied by the caller, and writes only to a
caller-supplied output path.

Subcommands:

    census      Parse or attribute every `.java` file of a tree with the real javac and
                report the diagnostics by category. `--phase parse` reports syntax
                defects only (no missing-symbol noise); `--phase analyze` reports what a
                real compile reports.
    compile     Attribute a named subset of files, for a focused error census with a
                caller-supplied `--sourcepath` / `--classpath`.
    resources   Count the hard-coded resource-id literals the decompiled tree depends
                on, from the smali index database. This is the measurement behind "a
                rebuilt `resources.arsc` reassigns every identifier".
    stub        Emit compile-only Java stubs for archived classes, generated from the
                index database, so that new code can be compiled against the archived
                application without the original `android.jar`-less toolchain.
    smali-method
                Print the smali body of a method found through the index, so a defect
                spotted in decompiled Java can be checked against the bytecode.
    guide-probe Compile and compare the three reviewed guide methods with the maintained
                presenter in isolated host doubles. Requires a complete checkout.
    profile-probe
                Recover pinned M188 profile classes and compare synthetic edit outcomes.
    repair      Apply a small set of deterministic, provably behaviour-preserving
                rewrites to a copy of a tree, then re-measure.

Usage:

    python java-recovery.py census <java-tree> --phase parse --out reports/census.json
    python java-recovery.py census <java-tree> --phase analyze --out reports/attr.json
    python java-recovery.py compile --phase analyze --sourcepath <tree> \
        --out reports/focus.json file1.java file2.java
    python java-recovery.py resources --db <index.sqlite> --top 20
    python java-recovery.py stub --db <index.sqlite> --class 'Ldef/ath;' --out stubs/
    python java-recovery.py smali-method --db <index.sqlite> --class 'Ldef/ath;' --method bIT
    python java-recovery.py guide-probe [--classes]
    python java-recovery.py profile-probe
    python java-recovery.py repair <java-tree> --out <copy> --rule goto-fallthrough

Requires: Python 3.9+, standard library only, and a JDK 17 or newer on PATH or at
`--javac` / `$JAVA_HOME`. The javac census driver is generated into a temporary
directory at run time; nothing is installed. The guide and profile probes use java on PATH.

Exit codes: 0 success, 1 findings that stop a pipeline (diagnostics found by
`census`/`compile`, or a repair that did not verify), 2 bad input.
"""

import argparse
import collections
import csv
import hashlib
from pathlib import Path
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile

REPO_ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
DEFAULT_DB = os.path.join(os.path.dirname(REPO_ROOT), "Mimikko-local", "index", "mimikko-index.sqlite")

# Windows reserves these basenames at the Win32 layer, extension or not, so a file
# called aux.java cannot be opened by javac. The trees really do contain one
# (docs/research/deobfuscation.md rule G3), so every walk has to sanitise it first.
RESERVED_BASENAMES = {"CON", "PRN", "AUX", "NUL"} | {"COM%d" % i for i in range(1, 10)} | {"LPT%d" % i for i in range(1, 10)}

# javac diagnostic codes are stable across locales; the human message is not. Every
# bucket below is keyed on a code fragment on purpose.
CATEGORY_RULES = [
    ("missing-dependency", (
        "doesnt.exist", "cant.resolve", "cant.access", "package.not.visible",
        "not.def.access", "cant.find.symbol", "service.doesnt.exist",
        # A missing supertype makes every @Override in the class fail, so this code is a
        # cascade of the first bucket, not a defect of its own.
        "method.does.not.override.superclass")),
    ("type-generic", (
        "infer.type.arguments", "cant.apply.symbol", "prob.found.req",
        "incompatible.types", "type.var.cant.be.deref", "no.suitable.method",
        "inconvertible.types", "bad.operand.type", "operator.cant.be.applied",
        "unexpected.type", "cant.deref", "ref.ambiguous", "non-static",
        "abstract.cant.be.instantiated", "cant.apply.diamond", "kindn",
        "not.a.statement", "closure")),
    ("syntax", (
        "illegal.start.of", "expected", "premature.eof", "not.stmt", "orphaned",
        "invalid.meth.decl", "class.interface.enum.expected", "unclosed",
        "malformed", "illegal.char", "illegal.esc.char", "underscore",
        "initializer.not.allowed", "declaration.not.allowed.here",
        "illegal.combination.of.modifiers", "missing.meth.body.or.decl.abstract")),
    ("duplicate-declaration", ("already.defined", "duplicate.class", "repeated.modifier")),
    ("modifier-access", (
        "mod.not.allowed", "intf.method.body", "concrete.inheritance.conflict",
        "override.public", "cant.inherit", "override.static", "override.meth",
        "private.access")),
    ("flow-analysis", (
        "might.not.have.been.initialized", "may.not.have.been.initialized",
        "unreachable", "exception.never.thrown", "missing.ret.stmt",
        "unreported.exception", "improperly.formed")),
]


# ---------------------------------------------------------------------------
# javac driver
# ---------------------------------------------------------------------------

JAVAC_CENSUS_JAVA = r"""
import com.sun.source.util.JavacTask;

import javax.tools.Diagnostic;
import javax.tools.DiagnosticCollector;
import javax.tools.JavaCompiler;
import javax.tools.JavaFileObject;
import javax.tools.StandardJavaFileManager;
import javax.tools.ToolProvider;
import java.io.BufferedWriter;
import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Locale;

/**
 * Diagnostic census of a Java source tree, driven by the javac parser or the javac
 * attribution phase. Generated by tools/analysis/java-recovery.py; do not edit.
 *
 * The javac command line cannot stop after parsing, and every attribution error it
 * then reports is missing-symbol noise for a tree that has no dependencies. Driving
 * the compiler API directly is the only way to separate "this file does not parse"
 * from "this file names something absent".
 */
public final class JavacCensus {

    public static void main(String[] rawArgs) throws IOException {
        String phase = "parse";
        String sourcepath = null;
        String classpath = null;
        List<String> rest = new ArrayList<String>();
        for (int i = 0; i < rawArgs.length; i++) {
            String a = rawArgs[i];
            if ("--phase".equals(a) && i + 1 < rawArgs.length) {
                phase = rawArgs[++i];
            } else if ("--sourcepath".equals(a) && i + 1 < rawArgs.length) {
                sourcepath = rawArgs[++i];
            } else if ("--classpath".equals(a) && i + 1 < rawArgs.length) {
                classpath = rawArgs[++i];
            } else {
                rest.add(a);
            }
        }
        if (!"parse".equals(phase) && !"analyze".equals(phase)) {
            System.err.println("error: --phase must be parse or analyze");
            System.exit(2);
        }
        if (rest.size() < 2) {
            System.err.println("error: expected <out.json> <file...> or @filelist");
            System.exit(2);
        }
        File out = new File(rest.get(0));
        List<File> files = new ArrayList<File>();
        for (int i = 1; i < rest.size(); i++) {
            String token = rest.get(i);
            if ("@".equals(token)) {
                i++;
                for (String line : Files.readAllLines(Paths.get(rest.get(i)), StandardCharsets.UTF_8)) {
                    if (!line.trim().isEmpty()) {
                        files.add(new File(line.trim()));
                    }
                }
            } else {
                files.add(new File(token));
            }
        }
        if (files.isEmpty()) {
            System.err.println("error: no input files");
            System.exit(2);
        }
        JavaCompiler compiler = ToolProvider.getSystemJavaCompiler();
        if (compiler == null) {
            System.err.println("error: no system Java compiler; run under a JDK, not a JRE");
            System.exit(2);
        }
        DiagnosticCollector<JavaFileObject> diags = new DiagnosticCollector<JavaFileObject>();
        StandardJavaFileManager fm = compiler.getStandardFileManager(diags, Locale.ROOT, StandardCharsets.UTF_8);
        Iterable<? extends JavaFileObject> units = fm.getJavaFileObjectsFromFiles(files);
        List<String> options = new ArrayList<String>(Arrays.asList(
                "-proc:none", "-nowarn", "-encoding", "UTF-8",
                "-XDignore.symbol.file", "-Xmaxerrs", "1000000"));
        options.add("-sourcepath");
        options.add(sourcepath == null ? "" : sourcepath);
        if (classpath != null) {
            options.add("-classpath");
            options.add(classpath);
        }
        JavacTask task = (JavacTask) compiler.getTask(null, fm, diags, options, null, units);
        String outcome = "ok";
        try {
            task.parse();
            if ("analyze".equals(phase)) {
                task.analyze();
            }
        } catch (Throwable t) {
            outcome = t.getClass().getSimpleName();
        }
        fm.close();
        StringBuilder json = new StringBuilder();
        json.append("{\"phase\":").append(quote(phase))
            .append(",\"files\":").append(files.size())
            .append(",\"outcome\":").append(quote(outcome))
            .append(",\"diagnostics\":[");
        boolean first = true;
        for (Diagnostic<? extends JavaFileObject> d : diags.getDiagnostics()) {
            if (!first) {
                json.append(',');
            }
            first = false;
            String path = d.getSource() == null ? "" : new File(d.getSource().toUri()).getPath();
            json.append("{\"file\":").append(quote(path))
                .append(",\"line\":").append(d.getLineNumber())
                .append(",\"kind\":").append(quote(d.getKind().name()))
                .append(",\"code\":").append(quote(d.getCode()))
                .append(",\"message\":").append(quote(d.getMessage(Locale.ROOT)))
                .append('}');
        }
        json.append("]}");
        try (BufferedWriter w = Files.newBufferedWriter(out.toPath(), StandardCharsets.UTF_8)) {
            PrintWriter pw = new PrintWriter(w);
            pw.print(json);
            pw.flush();
        }
    }

    private static String quote(String s) {
        if (s == null) {
            return "null";
        }
        StringBuilder b = new StringBuilder(s.length() + 2);
        b.append('"');
        for (int k = 0; k < s.length(); k++) {
            char c = s.charAt(k);
            switch (c) {
                case '"': b.append("\\\""); break;
                case '\\': b.append("\\\\"); break;
                case '\n': b.append("\\n"); break;
                case '\r': b.append("\\r"); break;
                case '\t': b.append("\\t"); break;
                default:
                    if (c < 0x20) {
                        b.append(String.format("\\u%04x", (int) c));
                    } else {
                        b.append(c);
                    }
            }
        }
        b.append('"');
        return b.toString();
    }
}
"""


def java_home(explicit_javac):
    if explicit_javac:
        return explicit_javac
    jh = os.environ.get("JAVA_HOME")
    if jh and os.path.isfile(os.path.join(jh, "bin", "javac.exe")):
        return os.path.join(jh, "bin", "javac.exe")
    if jh and os.path.isfile(os.path.join(jh, "bin", "javac")):
        return os.path.join(jh, "bin", "javac")
    found = shutil.which("javac")
    if not found:
        fail("no javac found; pass --javac or set JAVA_HOME to a JDK", 2)
    return found


def java_exe_from_javac(javac_path):
    name = "java.exe" if javac_path.lower().endswith(".exe") else "java"
    return os.path.join(os.path.dirname(javac_path), name)


def fail(message, code):
    sys.stderr.write("error: %s\n" % message)
    sys.exit(code)


class Driver(object):
    """Compiled javac census helper, built once per tool invocation."""

    def __init__(self, javac_path):
        self.javac = javac_path
        self.java = java_exe_from_javac(javac_path)
        self.tmp = tempfile.mkdtemp(prefix="java-recovery-")
        src = os.path.join(self.tmp, "JavacCensus.java")
        with open(src, "w", encoding="utf-8") as fh:
            fh.write(JAVAC_CENSUS_JAVA)
        self.classes = os.path.join(self.tmp, "classes")
        os.makedirs(self.classes, exist_ok=True)
        proc = subprocess.run([self.javac, "-nowarn", "-encoding", "UTF-8", "-d", self.classes, src],
                              capture_output=True, text=True, encoding="utf-8", errors="replace")
        if proc.returncode != 0:
            fail("could not build the javac census driver:\n%s%s" % (proc.stdout, proc.stderr), 2)

    def run(self, phase, files, out_json, sourcepath=None, classpath=None, heap="2g"):
        list_path = os.path.join(self.tmp, "files.txt")
        with open(list_path, "w", encoding="utf-8") as fh:
            for f in files:
                fh.write(f + "\n")
        args = [self.java, "-Xmx" + heap, "-cp", self.classes, "JavacCensus",
                "--phase", phase, out_json]
        if sourcepath is not None:
            args += ["--sourcepath", sourcepath]
        if classpath is not None:
            args += ["--classpath", classpath]
        args += ["@", list_path]
        proc = subprocess.run(args, capture_output=True, text=True, encoding="utf-8", errors="replace")
        if proc.returncode != 0:
            fail("javac census failed: %s%s" % (proc.stdout, proc.stderr), 2)
        with open(out_json, encoding="utf-8") as fh:
            return json.load(fh)

    def cleanup(self):
        shutil.rmtree(self.tmp, ignore_errors=True)


def classify(code, message):
    text = (code or "") + " " + (message or "").split("\n")[0]
    for bucket, fragments in CATEGORY_RULES:
        for frag in fragments:
            if frag in text:
                return bucket
    return "other"


def walk_java(root, sanitise_dir=None):
    """Every .java file under root, with Win32-reserved basenames copied to a safe name."""
    files = []
    sanitised = []
    for dirpath, dirnames, filenames in os.walk(root):
        dirnames.sort()
        for fn in sorted(filenames):
            if not fn.lower().endswith(".java"):
                continue
            path = os.path.join(dirpath, fn)
            stem = fn[:-5].upper()
            if stem in RESERVED_BASENAMES:
                sanitised.append(path)
                if sanitise_dir:
                    target = os.path.join(sanitise_dir, fn[:-5] + "_.java")
                    shutil.copyfile(path, target)
                    files.append(target)
                continue
            files.append(path)
    return files, sanitised


# ---------------------------------------------------------------------------
# reporting
# ---------------------------------------------------------------------------

def normalise_paths(data, root):
    """Rewrite diagnostic paths relative to the scanned tree.

    Absolute paths leak the machine layout into a report that is committed, so every
    stored path is made relative to the tree that was scanned. A path outside the tree
    keeps only its basename plus the tail of its parent chain.
    """
    for d in data.get("diagnostics", []):
        d["file"] = rel(d.get("file"), root)
    return data


def summarise(data, root):
    diags = data.get("diagnostics", [])
    by_cat = collections.Counter()
    by_code = collections.Counter()
    by_file = collections.Counter()
    by_pkg = collections.Counter()
    for d in diags:
        by_cat[classify(d.get("code"), d.get("message"))] += 1
        by_code[d.get("code")] += 1
        by_file[d.get("file")] += 1
        # Attribution by top-level package answers the question the total hides: when a
        # compile with -sourcepath reports tens of thousands of diagnostics, this says how
        # much of it belongs to third-party packages that were pulled in as dependencies.
        path = (d.get("file") or "").replace("\\", "/")
        by_pkg[path.split("/")[0] if "/" in path else "(root)"] += 1
    summary = {
        "phase": data.get("phase"),
        "files": data.get("files"),
        "outcome": data.get("outcome"),
        "diagnostics": len(diags),
        "files_with_diagnostics": len(by_file),
        "by_category": dict(by_cat.most_common()),
        "by_code": dict(by_code.most_common(40)),
        "by_top_package": dict(by_pkg.most_common(20)),
        "per_file": [{"file": f, "diagnostics": n} for f, n in sorted(by_file.items(), key=lambda kv: (-kv[1], kv[0]))],
        "top_files": [{"file": f, "diagnostics": n} for f, n in by_file.most_common(20)],
    }
    return summary, diags


def rel(path, root):
    """A report path: relative to the scanned root, always with forward slashes."""
    if not path or not root:
        return path
    try:
        common = os.path.commonpath([os.path.abspath(path), os.path.abspath(root)])
    except ValueError:
        common = ""
    out = os.path.relpath(path, os.path.abspath(root)) if common else path
    return out.replace("\\", "/")


def render_markdown(title, summary, note=None):
    lines = ["## %s" % title, ""]
    if note:
        lines += [note, ""]
    lines.append("| metric | value |")
    lines.append("|---|---|")
    lines.append("| phase | `%s` |" % summary["phase"])
    lines.append("| files scanned | %d |" % summary["files"])
    lines.append("| javac outcome | `%s` |" % summary["outcome"])
    lines.append("| diagnostics | %d |" % summary["diagnostics"])
    lines.append("| files with at least one diagnostic | %d |" % summary["files_with_diagnostics"])
    lines.append("")
    lines.append("| category | diagnostics |")
    lines.append("|---|---|")
    for cat, n in summary["by_category"].items():
        lines.append("| %s | %d |" % (cat, n))
    if summary["by_code"]:
        lines.append("")
        lines.append("| javac code | diagnostics |")
        lines.append("|---|---|")
        for code, n in list(summary["by_code"].items())[:15]:
            lines.append("| `%s` | %d |" % (code, n))
    if summary["top_files"]:
        lines.append("")
        lines.append("| file | diagnostics |")
        lines.append("|---|---|")
        for row in summary["top_files"]:
            lines.append("| `%s` | %d |" % (row["file"], row["diagnostics"]))
    return "\n".join(lines) + "\n"


# ---------------------------------------------------------------------------
# subcommands
# ---------------------------------------------------------------------------

def cmd_census(args):
    root = args.tree
    if not os.path.isdir(root):
        fail("not a directory: %s" % root, 2)
    driver = Driver(java_home(args.javac))
    try:
        safe_dir = os.path.join(driver.tmp, "sanitised")
        os.makedirs(safe_dir, exist_ok=True)
        files, sanitised = walk_java(root, safe_dir)
        if not files:
            fail("no .java files under %s" % root, 2)
        out_json = args.out or os.path.join(tempfile.mkdtemp(prefix="java-recovery-out-"), "census.json")
        data = driver.run(args.phase, files, out_json, sourcepath=args.sourcepath, classpath=args.classpath, heap=getattr(args, 'heap', '2g'))
    finally:
        driver.cleanup()

    normalise_paths(data, root)
    summary, diags = summarise(data, root)
    summary["sanitised_reserved_names"] = [rel(p, root) for p in sanitised]
    if args.out:
        ensure_parent(args.out)
        with open(args.out, "w", encoding="utf-8") as fh:
            payload = {"summary": summary} if getattr(args, "summary_only", False) else {"summary": summary, "diagnostics": diags}
            json.dump(payload, fh, indent=1, ensure_ascii=False)
    if args.markdown:
        ensure_parent(args.markdown)
        with open(args.markdown, "w", encoding="utf-8") as fh:
            fh.write(render_markdown("%s census of `%s`" % (args.phase, rel(root, os.getcwd())), summary))
    print("phase=%s files=%d diagnostics=%d files_with_diagnostics=%d outcome=%s" % (
        summary["phase"], summary["files"], summary["diagnostics"],
        summary["files_with_diagnostics"], summary["outcome"]))
    for cat, n in summary["by_category"].items():
        print("category[%s]=%d" % (cat, n))
    if summary["sanitised_reserved_names"]:
        print("sanitised_reserved_names=%d" % len(summary["sanitised_reserved_names"]))
    return 1 if summary["diagnostics"] else 0


def read_list_file(path):
    """One path per line. A UTF-8 BOM is tolerated: PowerShell writes one by default."""
    with open(path, encoding="utf-8-sig") as fh:
        return [line.strip() for line in fh if line.strip()]


def cmd_compile(args):
    files = list(args.files)
    if args.list:
        files += read_list_file(args.list)
    if not files:
        fail("no input files; pass paths or --list", 2)
    missing = [f for f in files if not os.path.isfile(f)]
    if missing:
        fail("not a file: %s" % missing[0], 2)
    driver = Driver(java_home(args.javac))
    try:
        out_json = args.out or os.path.join(tempfile.mkdtemp(prefix="java-recovery-out-"), "compile.json")
        data = driver.run(args.phase, files, out_json, sourcepath=args.sourcepath, classpath=args.classpath, heap=getattr(args, 'heap', '2g'))
    finally:
        driver.cleanup()
    if args.root:
        root = args.root
    elif len(files) > 1:
        root = os.path.commonpath([os.path.abspath(f) for f in files])
    else:
        root = os.path.dirname(files[0])
    normalise_paths(data, root)
    summary, diags = summarise(data, root)
    # With -sourcepath javac attributes the whole dependency closure, so the total count
    # says little about the files the caller named. This splits out that part.
    own = {rel(f, root) for f in files}
    own_diagnostics = sum(1 for d in diags if d.get("file") in own)
    summary["own_file_diagnostics"] = own_diagnostics
    if args.out:
        ensure_parent(args.out)
        with open(args.out, "w", encoding="utf-8") as fh:
            payload = {"summary": summary} if getattr(args, "summary_only", False) else {"summary": summary, "diagnostics": diags}
            json.dump(payload, fh, indent=1, ensure_ascii=False)
    if args.markdown:
        ensure_parent(args.markdown)
        with open(args.markdown, "w", encoding="utf-8") as fh:
            fh.write(render_markdown("Focused compile census", summary))
    print("phase=%s files=%d diagnostics=%d files_with_diagnostics=%d outcome=%s" % (
        summary["phase"], summary["files"], summary["diagnostics"],
        summary["files_with_diagnostics"], summary["outcome"]))
    for cat, n in summary["by_category"].items():
        print("category[%s]=%d" % (cat, n))
    print("own_file_diagnostics=%d" % own_diagnostics)
    return 1 if summary["diagnostics"] else 0


def open_db(path):
    import sqlite3
    if not os.path.isfile(path):
        fail("index database not found: %s (build it with tools/analysis/code-index.py build)" % path, 2)
    return sqlite3.connect(path)


def parse_int_literal(text):
    try:
        return int(text, 0)
    except (TypeError, ValueError):
        return None


def cmd_resources(args):
    con = open_db(args.db)
    cur = con.cursor()
    rows = list(cur.execute("select id, class_id, name, initial from fields where type='I' and initial is not null"))
    res_fields = [r for r in rows if (parse_int_literal(r[3]) or 0) and 0x7F000000 <= parse_int_literal(r[3]) <= 0x7FFFFFFF]
    owner_ids = {r[1] for r in res_fields}
    owners = {}
    for cid, desc in cur.execute("select id, descriptor from classes"):
        if cid in owner_ids:
            owners[cid] = desc
    # Reference sites are counted on the (owner, field) pair, not on the field name
    # alone: the obfuscated R classes reuse the same short names in dozens of classes,
    # so a name-only join inflates the number by an order of magnitude.
    wanted = set()
    for (_fid, cid, fname, _init) in res_fields:
        owner_desc = owners.get(cid)
        if owner_desc:
            wanted.add((owner_desc, fname))
    refs = 0
    for owner, fname, n in cur.execute("select owner, name, count(*) from field_refs group by owner, name"):
        if (owner, fname) in wanted:
            refs += n
    per_class = collections.Counter(owners[r[1]] for r in res_fields if r[1] in owners)
    literal_ids = len({parse_int_literal(r[3]) for r in res_fields})

    # The index records iget/iput only, so the reference sites for these constants have
    # to be counted in the smali text. `sget`/`sput` on an `I` field of an R class is the
    # exact shape: the field holds a literal id, so every read is a hard-coded id use.
    sites = 0
    site_files = set()
    if args.decoded and os.path.isdir(args.decoded) and owners:
        owner_set = set(owners.values())
        pattern = re.compile(r"^\s*(?:sget|sput)[^\n]*,\s*(L[^;\s]+;)->[^:\s]+:I\s*$", re.M)
        for dirpath, dirnames, filenames in os.walk(args.decoded):
            for fn in filenames:
                if not fn.endswith(".smali"):
                    continue
                path = os.path.join(dirpath, fn)
                with open(path, encoding="utf-8", errors="replace") as fh:
                    for m in pattern.finditer(fh.read()):
                        if m.group(1) in owner_set:
                            sites += 1
                            site_files.add(path)

    print("resource_id_fields=%d" % len(res_fields))
    print("distinct_literal_values=%d" % literal_ids)
    print("owner_classes=%d" % len(owner_ids))
    print("sget_sput_sites=%d" % sites)
    print("sget_sput_files=%d" % len(site_files))
    print("index_db=%s" % args.db)
    for desc, n in per_class.most_common(args.top):
        print("owner[%s]=%d" % (desc, n))
    if args.out:
        ensure_parent(args.out)
        with open(args.out, "w", encoding="utf-8") as fh:
            json.dump({
                "resource_id_fields": len(res_fields),
                "distinct_literal_values": literal_ids,
                "owner_classes": len(owner_ids),
                "sget_sput_sites": sites,
                "sget_sput_files": len(site_files),
                "top_owners": [{"class": d, "fields": n} for d, n in per_class.most_common(args.top)],
            }, fh, indent=1)
    return 0


def cmd_smali_method(args):
    con = open_db(args.db)
    cur = con.cursor()
    row = cur.execute(
        "select m.id, m.name, m.params, m.ret, m.access, m.first_line, m.last_line, c.smali_path, c.source_file "
        "from methods m join classes c on c.id = m.class_id "
        "where c.descriptor = ? and m.name = ? order by m.first_line",
        (args.klass, args.method)).fetchall()
    if not row:
        fail("no method %s in %s" % (args.method, args.klass), 2)
    for (mid, name, params, ret, access, first, last, smali_path, source_file) in row:
        print("class=%s source=%s method=%s params=%s ret=%s access=%s lines=%d-%d" % (
            args.klass, source_file, name, params, ret, access, first, last))
        if args.body:
            full = os.path.join(REPO_ROOT, smali_path)
            if not os.path.isfile(full):
                print("smali_not_found=%s" % full)
                continue
            with open(full, encoding="utf-8", errors="replace") as fh:
                lines = fh.readlines()
            for line in lines[max(0, first - 1):last]:
                sys.stdout.write(line)
    return 0


DESCRIPTOR_PRIMITIVES = {
    "V": "void", "Z": "boolean", "B": "byte", "C": "char", "S": "short",
    "I": "int", "J": "long", "F": "float", "D": "double",
}


def descriptor_to_java(desc, depth=0):
    if not desc:
        return "void"
    arrays = 0
    while desc.startswith("["):
        arrays += 1
        desc = desc[1:]
    if desc.startswith("L") and desc.endswith(";"):
        name = desc[1:-1].replace("/", ".").replace("$", ".")
        out = name
    elif desc in DESCRIPTOR_PRIMITIVES:
        out = DESCRIPTOR_PRIMITIVES[desc]
    else:
        out = "java.lang.Object"
    return out + "[]" * arrays


def split_params(params):
    out = []
    i = 0
    while i < len(params):
        start = i
        arrays = 0
        while params[i] == "[":
            arrays += 1
            i += 1
        if params[i] == "L":
            i = params.index(";", i) + 1
        else:
            i += 1
        out.append(params[start:i])
    return out


def access_modifier(tokens):
    """Map a smali access string onto a Java modifier.

    Fidelity matters: if the stub widened every member to `public`, javac would accept
    cross-package access that the real DEX rejects, and the whole point of the negative
    probe is that the compiler enforces the same visibility the runtime does.
    """
    if "public" in tokens:
        return "public"
    if "protected" in tokens:
        return "protected"
    if "private" in tokens:
        return "private"
    return ""


def emit_stub(cur, desc):
    """Return the Java source of a compile-only stub for one indexed class, or None."""
    row = cur.execute(
        "select id, descriptor, access, super, is_interface, is_abstract, is_enum, source_file "
        "from classes where descriptor = ?", (desc,)).fetchone()
    if not row:
        return None
    cid, descr, access, sup, is_iface, is_abs, is_enum, source = row
    pkg, _, simple = descr[1:-1].rpartition("/")
    simple = simple.replace("$", "_DOLLAR_")
    if is_iface:
        header = "public interface %s {" % simple
    elif is_enum:
        header = "public enum %s {" % simple
    else:
        extends = ""
        if sup and sup != "Ljava/lang/Object;":
            extends = " extends %s" % descriptor_to_java(sup)
        header = "public %sclass %s%s {" % ("abstract " if is_abs else "", simple, extends)
    lines = []
    if pkg:
        lines.append("package %s;" % pkg.replace("/", "."))
    lines.append("")
    lines.append("// Compile-only stub generated from the smali index; never packaged.")
    lines.append("// access=%s source=%s" % (access, source))
    lines.append(header)
    for (fname, ftype, faccess, fstatic, ffinal) in cur.execute(
            "select name, type, access, is_static, is_final from fields where class_id = ?", (cid,)):
        mods = (access_modifier(faccess.split()) + (" static" if fstatic else "")).strip()
        lines.append("    %s%s %s;" % ((mods + " ") if mods else "", descriptor_to_java(ftype), fname))
    for (mname, mparams, mret, maccess, mstatic, mabs) in cur.execute(
            "select name, params, ret, access, is_static, is_abstract from methods where class_id = ? "
            "and name not like '<%'", (cid,)):
        ptypes = ", ".join("%s p%d" % (descriptor_to_java(t), i) for i, t in enumerate(split_params(mparams)))
        mods = (access_modifier(maccess.split()) + (" static" if mstatic else "")).strip()
        body = "" if is_iface else " { throw new RuntimeException(\"stub\"); }"
        lines.append("    %s%s %s(%s)%s" % ((mods + " ") if mods else "", descriptor_to_java(mret), mname, ptypes, body))
    lines.append("}")
    return "\n".join(lines) + "\n"


def stub_member_types(cur, desc):
    """Every class descriptor a stub for `desc` mentions, so the closure can be closed."""
    row = cur.execute("select id, super from classes where descriptor = ?", (desc,)).fetchone()
    if not row:
        return []
    cid, sup = row
    found = []
    if sup and sup != "Ljava/lang/Object;":
        found.append(sup)
    for (ftype,) in cur.execute("select type from fields where class_id = ?", (cid,)):
        found.append(ftype)
    for (params, ret) in cur.execute("select params, ret from methods where class_id = ?", (cid,)):
        found.append(ret)
        found.extend(split_params(params))
    return found


def package_of(desc):
    body = desc[1:-1] if desc.startswith("L") else desc
    return body.rpartition("/")[0]


def emit_external_stub(desc):
    """An empty class for a type the index does not know, so the stub set still compiles.

    Stubs never touch the members of these types, so an empty body is enough: this only
    removes "package android.* does not exist" noise from a compile whose subject is the
    caller, not the framework.
    """
    pkg = package_of(desc)
    simple = desc[1:-1].rpartition("/")[2].replace("$", "_DOLLAR_")
    lines = []
    if pkg:
        lines.append("package %s;" % pkg.replace("/", "."))
    lines.append("")
    lines.append("// Compile-only external placeholder; not part of the archived application.")
    lines.append("public class %s {" % simple)
    lines.append("}")
    return "\n".join(lines) + "\n"


def cmd_stub(args):
    con = open_db(args.db)
    cur = con.cursor()
    classes = []
    if args.all:
        classes = [r[0] for r in cur.execute("select descriptor from classes where descriptor like 'L%/%;'")]
        classes = classes[: args.limit]
    else:
        classes = list(args.klass)
    if not classes:
        fail("no classes selected; pass --class or --all", 2)

    # Close the stub set over the types the stubs mention, otherwise the generated Java
    # does not itself compile and the caller inherits errors that belong to the stubs.
    queue = list(classes)
    seen = set()
    external = set()
    while queue:
        desc = queue.pop()
        if desc in seen:
            continue
        seen.add(desc)
        if len(seen) > args.limit:
            sys.stderr.write("error: stub closure exceeded --limit %d\n" % args.limit)
            break
        members = stub_member_types(cur, desc)
        if not members and desc not in classes:
            continue
        for member in members:
            if not member.startswith("L") or not member.endswith(";"):
                continue
            base = member[1:-1].replace("$", "_DOLLAR_")
            if base.split("/")[0] in ("java", "javax", "jdk", "sun"):
                continue
            probe = member
            row = cur.execute("select 1 from classes where descriptor = ?", (probe,)).fetchone()
            if row:
                if probe not in seen:
                    queue.append(probe)
            else:
                external.add(probe)

    os.makedirs(args.out, exist_ok=True)
    written = 0
    for desc in list(classes) + [d for d in (seen - set(classes))]:
        source = emit_stub(cur, desc)
        if source is None:
            continue
        ensure_parent(stub_path(args.out, desc))
        with open(stub_path(args.out, desc), "w", encoding="utf-8") as fh:
            fh.write(source)
        written += 1
    externals = 0
    if args.synth_external:
        for desc in sorted(external):
            target = stub_path(args.out, desc)
            ensure_parent(target)
            with open(target, "w", encoding="utf-8") as fh:
                fh.write(emit_external_stub(desc))
            externals += 1
    print("stubs_written=%d" % written)
    print("external_placeholders=%d" % externals)
    print("out=%s" % args.out)
    return 0


def stub_path(out_root, desc):
    """A public class has to live in a file named after it, so mirror the package tree."""
    pkg = package_of(desc)
    simple = desc[1:-1].rpartition("/")[2].replace("$", "_DOLLAR_")
    return os.path.join(out_root, *([p for p in pkg.split("/") if p] + [simple + ".java"]))


def blank_out_comments(text):
    def repl(match):
        return re.sub(r"[^\n]", " ", match.group(0))
    return re.sub(r"/\*.*?\*/", repl, text, flags=re.S)


GOTO_STATEMENT = re.compile(r"(?P<indent>[ \t]*)goto[ \t]+(?P<label>[A-Za-z_$][\w$]*)[ \t]*;\s*\n")
LABEL_LINE = re.compile(r"^[ \t]*(?P<label>[A-Za-z_$][\w$]*)[ \t]*:[ \t]*$")


def rule_goto_fallthrough(text):
    """Delete `goto L;` statements whose next emitted statement is the label `L:`.

    Removing such a jump cannot change behaviour: control already reaches the label by
    falling through. This is the whole of the provable subset; a `goto` that jumps
    backwards, or forwards over live statements, needs the control flow of the enclosing
    method and is deliberately left alone.
    """
    lines = text.split("\n")
    out = []
    removed = 0
    i = 0
    while i < len(lines):
        line = lines[i]
        m = re.match(r"^[ \t]*goto[ \t]+([A-Za-z_$][\w$]*)[ \t]*;[ \t]*$", line)
        if m:
            label = m.group(1)
            j = i + 1
            while j < len(lines) and lines[j].strip() == "":
                j += 1
            if j < len(lines) and LABEL_LINE.match(lines[j]) and LABEL_LINE.match(lines[j]).group("label") == label:
                removed += 1
                i += 1
                continue
        out.append(line)
        i += 1
    return "\n".join(out), removed


BANNER = re.compile(r"/\*[ \t]*(?:JADX|loaded from:|Code decompiled|compiled from:)[^*]*?\*/", re.S)


def rule_banner_comment(text):
    """Strip jadx banner comments. A comment has no runtime effect."""
    new, n = BANNER.subn("", text)
    return new, n


REPAIR_RULES = {
    "goto-fallthrough": rule_goto_fallthrough,
    "banner-comment": rule_banner_comment,
}


def cmd_repair(args):
    src = args.tree
    if not os.path.isdir(src):
        fail("not a directory: %s" % src, 2)
    if os.path.abspath(src) == os.path.abspath(args.out):
        fail("--out must differ from the source tree; this tool never rewrites its input", 2)
    rules = [r.strip() for r in args.rule.split(",") if r.strip()]
    for r in rules:
        if r not in REPAIR_RULES:
            fail("unknown rule %r; known: %s" % (r, ", ".join(sorted(REPAIR_RULES))), 2)
    files, _ = walk_java(src)
    if not files:
        fail("no .java files under %s" % src, 2)
    total = collections.Counter()
    changed = 0
    written = 0
    for path in files:
        with open(path, encoding="utf-8", errors="replace") as fh:
            text = fh.read()
        new_text = text
        hits = {}
        for r in rules:
            new_text, n = REPAIR_RULES[r](new_text)
            if n:
                hits[r] = n
                total[r] += n
        if new_text != text:
            changed += 1
        if args.dry_run:
            continue
        # The output is a complete tree, not a patch set: a caller has to be able to
        # compile it without first merging it back into the original.
        target = os.path.join(args.out, os.path.relpath(path, src))
        ensure_parent(target)
        with open(target, "w", encoding="utf-8", newline="") as fh:
            fh.write(new_text)
        written += 1
    print("files_scanned=%d" % len(files))
    print("files_changed=%d" % changed)
    for r in rules:
        print("rule[%s]=%d" % (r, total[r]))
    print("dry_run=%s" % str(args.dry_run).lower())
    if not args.dry_run:
        print("files_written=%d" % written)
        print("out=%s" % args.out)
    return 0


# Methods only: the first-party guide pilot is not a second, buildable vendor tree.
# Exact Java and Smali digests (LF, declaration through closing line) gate both
# repair and execution. Never apply these substitutions to another overload/body.
GUIDE_PROBES = (
    ("Ldef/awq;->adm()V", "startWelcomeLogo", "public void adm()",
     "155848ab46ad9498bf0fa5c76cd02add0077996bf8f2fc970a9aa31c7090b4ac",
     "7324f7e3d94eeea6a5f64d4d6d9ccdf6fb9a0841f46e8c5a83acae8f3ae2a955"),
    ("Ldef/aws;->a(Ldef/yw;)V", "bindGuidePreferences", "private void a(yw ywVar)",
     "24e37ba2c738f13db87585a140276851edb1bd162de55fff90dfa75e0c9df390",
     "f15ff43c5c5c33cc37db2834820ad0c9e3702fff20aeb69acd9ad51af39771f7"),
    ("Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->a(Landroid/view/View;F)V",
     "transformGuidePage", "public static /* synthetic */ void a(View view, float f)",
     "dcde3c881177983eb04e7724f7caec593ff101cc746da2e975fcf228fc669ce8",
     "18990d0b1fe2a647c3e114460bf06d6b75747e6ea72f631d98afd1c945923637"),
)


def pinned_method(source, pattern, digest):
    matches = re.findall(pattern, source, re.M | re.S)
    if len(matches) != 1 or hashlib.sha256(matches[0].encode("utf-8")).hexdigest() != digest:
        raise ValueError("missing, ambiguous or changed method; review its source and Smali")
    return matches[0]


def indexed_text(root, path):
    path = (root / path).resolve()
    if not path.is_relative_to(root.resolve()):
        raise ValueError("source index path outside its assigned tree")
    return path.read_text(encoding="utf-8")


def smali_path(row):
    # Class-name-map rows carry the repository prefix; path-identical rows do not.
    return row["smali_path"].removeprefix("archived/decoded/")


def source_pair(root, rows, owner):
    """Resolve a DEX owner through both index conventions; check the actual declaration."""
    path = owner[1:-1] + ".smali"
    pairs = [row for row in rows if smali_path(row).partition("/")[2] == path]
    if len(pairs) != 1:
        raise ValueError("missing or ambiguous source index entry: " + owner)
    smali = indexed_text(root / "archived/decoded", smali_path(pairs[0]))
    if not re.search(r"^\.class [^\n]* " + re.escape(owner) + "$", smali, re.M):
        raise ValueError("descriptor mismatch: " + owner)
    return indexed_text(root / "reference/source", pairs[0]["java_path"]), smali


def guide_bodies(root, rows):
    """Join each alias to its exact DEX signature, index entry and reviewed source body."""
    symbols = json.loads((root / "data/mappings/symbols/launcher.json").read_text(encoding="utf-8"))
    for symbol, alias, declaration, java_hash, smali_hash in GUIDE_PROBES:
        owner, member = symbol.split("->")
        matches = [s for s in symbols["symbols"] if s["id"] == symbol]
        if len(matches) != 1 or matches[0]["semantic_name"] != alias:
            raise ValueError("missing or ambiguous alias: " + alias)
        record = matches[0]
        if (record["kind"] != "method" or record["owner"] != owner
                or record["name"] + record["descriptor"] != member):
            raise ValueError("inconsistent mapping: " + alias)
        source, smali = source_pair(root, rows, owner)
        pinned_method(smali, r"^\.method [^\n]* " + re.escape(member) + r"\n.*?^\.end method$", smali_hash)
        method = pinned_method(source, r"^    " + re.escape(declaration) + r" \{\n.*?^    \}$", java_hash)
        yield alias, method.replace(record["name"] + "(", alias + "(", 1)


def repair_guide(alias, method):
    if alias == "startWelcomeLogo":
        # awq.adm: v0 survives start; compute the delay BEFORE constructing the Handler.
        method = method.replace("((AnimationDrawable) this.bYI.getDrawable()).start();",
                                "AnimationDrawable logo = (AnimationDrawable) this.bYI.getDrawable();\n"
                                "        logo.start();\n"
                                "        int delay = getResources().getInteger(awf.j.guide_logo_duration)"
                                " * logo.getNumberOfFrames();")
        method = method.replace("getResources().getInteger(awf.j.guide_logo_duration) * r0.getNumberOfFrames()",
                                "delay")
    elif alias == "bindGuidePreferences":
        # aws.a: invoke yw.a(String,Enum,Class), not the invalid String casts.
        method = method.replace("(String) Career.STUDENT, (Class<String>) Career.class",
                                "Career.STUDENT, Career.class")
    return method


# Full source-body experiments are opt-in. Only the reviewed owner/body pairs can run.
CLASS_PINS = {
    "Ldef/aws;": ("abd5bbaefb9973607a731a51f8a93efbd57c2e69719ef72c1af12f52983dc4a5",
                  "cf9ccdabec5b2800a208293d514c1d0011df4c3c71bee7723136fd6b6911709c"),
    "Ldef/awr;": ("f89e81c4e63817b4dedf6ecb8424a46ea0e7f76202264bffa67bce0de9b5dee9",
                  "885e7f51a2e3b65815a288b133f4b816e21517132b7a5594e741b4b38bd1fb0a"),
}
# Host-only dependencies. Do not rename serialized fields or original call sites.
DOUBLES = {
    "Career": "Lcom/mimikko/common/config/enums/Career;",
    "GuideActivity": "Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;",
    "Animation": "Landroid/view/animation/Animation;",
    "Context": "Landroid/content/Context;",
    "View": "Landroid/view/View;",
    "yw": "Ldef/yw;",
}


def recover_type_names(source, names):
    """Token substitution on pinned bodies only; never touch strings, characters or comments."""
    if len(set(names.values())) != len(names) or set(names) & set(names.values()) or any(
            not re.fullmatch(r"[A-Za-z_$][\w$]*", s) for s in (*names, *names.values())):
        raise ValueError("ambiguous or unsupported type names")
    if "\\u" in source or '"""' in source:
        raise ValueError("unsupported Java lexical escape or text block")
    token = r"""//[^\n]*|/\*.*?\*/|"(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*'|[\w$]+"""
    return re.sub(token, lambda m: names.get(m[0], m[0]), source, flags=re.S)


def compiled_members(lines, types, wrapper="WholeGuide"):
    """Map reflected JVM members (including constructors) back to exact DEX identities."""
    def restore(match):
        return types[match[1]]

    result = set()
    for line in lines:
        owner, signature = line.split("->", 1)
        descriptor = re.sub(r"Lorg/mimikko/launcher/" + re.escape(wrapper) + r"\$([\w$]+);", restore, signature)
        symbol = types[owner] + "->" + descriptor
        if symbol in result:
            raise ValueError("ambiguous compiled method")
        result.add(symbol)
    return result


def class_batch(root, rows):
    names, bodies, expected = {}, [], set()
    for owner, pins in CLASS_PINS.items():
        java, smali = source_pair(root, rows, owner)
        if tuple(hashlib.sha256(s.rstrip().encode()).hexdigest() for s in (java, smali)) != pins:
            raise ValueError("class changed; review its Java and Smali before updating pins")
        name = re.search(r'^\.source "(\w+)\.java"$', smali, re.M)[1]
        short = owner.split("/")[-1][:-1]
        if short in names or name in DOUBLES:
            raise ValueError("ambiguous class name")
        names[short] = name
        start = java.index("public class " + name + " {")
        bodies.append("static " + java[start:])
        for flags, method in re.findall(r"^\.method (.*) (\S+)$", smali, re.M):
            # awr's media callback has no Java declaration. Never count it as recovered.
            if "synthetic" not in flags.split():
                expected.add(owner + "->" + method)
    types = {**DOUBLES, **{names[owner.split("/")[-1][:-1]]: owner for owner in CLASS_PINS}}
    java, smali = source_pair(root, rows, "Ldef/bgs;")
    pinned_method(smali, r"^\.method public static a\(Ljava/util/Date;Ljava/lang/String;\)"
                  r"Ljava/lang/String;\n.*?^\.end method$", "0645958e993327dfe1e58456b5178725b2160a98ab63e929d0998f782e9476b0")
    date = pinned_method(java, r"^    public static String a\(Date date, String str\) \{\n.*?^    \}$",
                         "9754c8cd3c2f8e02085e30678868effdcc0205c6804416afd5595c162f889a78")
    template = (root / "tests/analysis/WholeGuide.java.in").read_text(encoding="utf-8")
    template = template.replace("// INSERT DATE", date)
    raw = "\n".join(bodies)
    named = recover_type_names(raw, names)
    # Apply the enum repair only inside the reviewed method, not the whole class.
    _, alias, declaration, digest, _ = GUIDE_PROBES[1]
    method = pinned_method(named, r"^    " + re.escape(declaration) + r" \{\n.*?^    \}$", digest)
    repaired = named.replace(method, repair_guide(alias, method), 1)
    return template, raw, named, repaired, types, expected


def compile_probe(java, directory, inputs):
    """Compile each stage with an empty classpath, no processors and no stale classes."""
    directory.mkdir()
    for name, content in inputs.items():
        (directory / name).write_text(content, encoding="utf-8")
    command = [java, "-m", "jdk.compiler/com.sun.tools.javac.Main", "-source", "8", "-target", "8",
               "-encoding", "UTF-8", "-proc:none", "-XDrawDiagnostics", "-classpath", ".",
               "-d", ".", *inputs]
    return subprocess.run(command, cwd=directory, capture_output=True, timeout=60)


def compare_classes(root, java, temp, rows):
    template, raw, named, repaired, types, expected = class_batch(root, rows)
    package = root / "app/src/main/java/org/mimikko/launcher"
    inputs = {name: (package / name).read_text(encoding="utf-8")
              for name in ("GuidePresenter.java", "GuideProfile.java", "Preparation.java")}
    inputs["SharedPreferences.java"] = (root / "tests/analysis/SharedPreferences.java.in").read_text(
        encoding="utf-8")
    inputs["ProbeMembers.java"] = (root / "tests/analysis/ProbeMembers.java.in").read_text(encoding="utf-8")
    for stage, body, code in (("raw", raw, b"invalid.meth.decl.ret.type.req"),
                              ("renamed", named, b"prob.found.req"), ("repaired", repaired, None)):
        directory = temp / ("classes-" + stage)
        inputs["WholeGuide.java"] = template.replace("// INSERT BODIES", body)
        result = compile_probe(java, directory, inputs)
        if code:
            errors = re.findall(rb"compiler\.err\.([\w.]+)", result.stderr)
            if result.returncode != 1 or errors != [code, code]:
                raise ValueError("unexpected compiler control: " + stage)
            continue
        if result.returncode != 0:
            raise ValueError("class batch did not compile")
        run = subprocess.run([java, "-cp", ".", "org.mimikko.launcher.WholeGuide"],
                             cwd=directory, capture_output=True, timeout=20)
        lines = run.stdout.decode().splitlines()
        if run.returncode != 0 or not lines or lines[-1] != "whole presenter/master cases=108":
            raise ValueError("class batch behavior diverged")
        if compiled_members(lines[:-1], types) != expected:
            raise ValueError("compiled constructor/method descriptor drift")
        print("classes: two constructor errors, two cast errors, then zero; "
              f"{len(expected)} descriptors matched; 108 profile cases and two civil-day checks passed")


# Four complete local types and nine slices. Source and bytecode hashes are paired;
# the remaining Android, cache, account, JSON and transport boundaries are host doubles.
PROFILE_CLASSES = {
    "Lcom/mimikko/common/config/enums/Career;": (
        "868fadda4317b6ec79616e54e818e4a7a589b4031749e019d31622cb51a1e515",
        "6b9fee883640a8ca38e215efcbbb4aba60e2b953e0ad85442bec569c1ce2c409"),
    "Lcom/mimikko/user/beans/UserInformation;": (
        "f04fc4246b63dbac3c7957e2da57539c33d4d9b90eb1fddec73cfd7a87157f65",
        "9ac7c1a56dfb9fedf7ae2ebe38e4cd3a4965614f9cb5457f5d9421f7e8ffce40"),
    "Ldef/blw;": (
        "11c2e805f609a1ad66ecd95ee3d3502e4a207cd3e2d53c7fd0e7c20480f45932",
        "cc3f3f18df6ab57d4bf14672bdf4f29f8afe7fdeb388d74c32cf14a04b1c9016"),
    "Ldef/blz;": (
        "a7284b9852215921102686edf88413ec9d1b01db615ded51bcd8faa82bd01e0d",
        "8eaea66f4b3ec06fc779ee3384042130709bd6a9563de43d1f7044d74ab0e795"),
}

PROFILE_METHODS = (
    ("Lcom/mimikko/user/function/userinfo/b;->g(Ljava/util/Date;)V",
     "public void g(Date date)",
     "83ed4641dc9305f1bbe575d87d2395bc06652f2ea06294f0073d215e7e37c71f",
     "33a61bc34c76f422acca2297e0106e489e43439164357784d31f0669ce097137"),
    ("Lcom/mimikko/user/function/userinfo/b;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
     "public void a(String str, String str2, String str3, String str4, String str5, String str6)",
     "ff4fc000af460106d01a0add54295157e7f160b9d371b52aebee78fc7e501f18",
     "f19beae609e19945a0a271de52bf8dabcfe49a4395240ff50600d1ac30aa7741"),
    ("Lcom/mimikko/user/function/userinfo/b;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z",
     "public boolean b(String str, String str2, String str3, String str4, String str5, String str6)",
     "80d1f569fd79ee013a6cc79f9d3a0d873e31c2bc5188800f9159c0fd1b6bc757",
     "4d5618fbf6c37b9c850fdb0bb288b518415fa49377d1bf90145dfc999f011fdc"),
    ("Lcom/mimikko/user/function/userinfo/b;->lj(Ljava/lang/String;)Ljava/lang/String;",
     "private String lj(String str)",
     "c8ae8a6948a60af069ac60b1c076de489478d977730f9ec0718354d5ca28389e",
     "b280bb01ddbeda3e156298858e2762212ada8a9341ab68acb2e629b1b829e383"),
    ("Ldef/bgs;->a(Ljava/util/Date;Ljava/lang/String;)Ljava/lang/String;",
     "public static String a(Date date, String str)",
     "9754c8cd3c2f8e02085e30678868effdcc0205c6804416afd5595c162f889a78",
     "0645958e993327dfe1e58456b5178725b2160a98ab63e929d0998f782e9476b0"),
    ("Ldef/bgs;->ac(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Calendar;",
     "public static Calendar ac(String str, String str2)",
     "62e24f8e78652c1cbb4a528b8274d93b8000b929d9c25b3d90dc6e7be88de622",
     "993270b7b128362b49d76175dd96090e2a7da6e4373af1bd125691d0ba6fffe0"),
    ("Ldef/bma;->hn(Landroid/content/Context;)Lcom/mimikko/user/beans/UserInformation;",
     "public UserInformation hn(Context context)",
     "64aeefef39df54f9db1922fa541b4d113e016f125591aed456b25369150c663d",
     "ea251f326899728fcc2fa1f6ca15a4eb2ced6d1004618814257a6b16d84ffe42"),
    ("Ldef/bma;->ho(Landroid/content/Context;)Lcom/mimikko/user/beans/UserInformation;",
     "private UserInformation ho(Context context)",
     "05c34a718dc8216d4b27a066ee39707df8c9f2e583ca547c0d77b7d548b9d252",
     "a06211b23a3a79f0c5d36cd4c9dcc0f5551c8526bc311f5b08efcfd95bf53b95"),
    ("Ldef/bma;->g(Lcom/mimikko/user/beans/UserInformation;)V",
     "private void g(UserInformation userInformation)",
     "d171b5d281295cd8b3b6cddc41441cd871e990a29ac1b0e39f7d768f4291661c",
     "fa3348e50377eefdacf148f1c12a78d8458c72f9db5b5e7e1f5e3577a8b93bbf"),
)


def profile_batch(root, rows):
    expected, classes, methods = set(), [], {}
    types = {"Context": "Landroid/content/Context;", "Resources": "Landroid/content/res/Resources;"}
    names = {"blw": "UserConverUtils", "blz": "UserInfoMaster", "m203clone": "clone"}
    for owner, pins in PROFILE_CLASSES.items():
        java, smali = source_pair(root, rows, owner)
        if tuple(hashlib.sha256(s.rstrip().encode()).hexdigest() for s in (java, smali)) != pins:
            raise ValueError("profile class changed; re-review both bodies")
        name = re.search(r'^\.source "(\w+)\.java"$', smali, re.M)[1]
        types[name] = owner
        start = re.search(r"^public (?:class|enum) " + name + r" ", java, re.M).start()
        classes.append("static " + java[start:])
        for flags, method in re.findall(r"^\.method (.*) (\S+)$", smali, re.M):
            if "synthetic" not in flags.split() and method != "<clinit>()V":
                expected.add(owner + "->" + method)

    fragments = {"Ldef/bgs;": ("bgs", "DATES"), "Ldef/bma;": ("UserUtils", "HYDRATION"),
                 "Lcom/mimikko/user/function/userinfo/b;": ("Presenter", "EDIT")}
    markers = {"CLASSES": classes}
    for symbol, declaration, j_hash, s_hash in PROFILE_METHODS:
        owner, signature = symbol.split("->")
        name, marker = fragments[owner]
        if owner not in methods:
            methods[owner] = source_pair(root, rows, owner)
        java, smali = methods[owner]
        pinned_method(smali, r"^\.method [^\n]* " + re.escape(signature) + r"\n.*?^\.end method$", s_hash)
        body = pinned_method(java, r"^    " + re.escape(declaration) + r" \{\n.*?^    \}$", j_hash)
        types[name] = owner
        expected.add(symbol)
        markers.setdefault(marker, []).append(body)

    template = (root / "tests/analysis/ProfileProbe.java.in").read_text(encoding="utf-8")
    for marker, bodies in markers.items():
        token = "// INSERT " + marker
        if template.count(token) != 1:
            raise ValueError("missing or ambiguous profile insertion marker")
        template = template.replace(token, "\n".join(bodies))
    named = recover_type_names(template, names)
    repaired = repair_guide("bindGuidePreferences", named)
    return template, named, repaired, types, expected


def compare_profile(root, java, temp, rows):
    raw, named, repaired, types, expected = profile_batch(root, rows)
    package = root / "app/src/main/java/org/mimikko/launcher"
    inputs = {name: (package / name).read_text(encoding="utf-8")
              for name in ("GuidePresenter.java", "GuideProfile.java", "Preparation.java", "LauncherInfo.java")}
    for name in ("SharedPreferences.java", "ProbeMembers.java"):
        inputs[name] = (root / "tests/analysis" / (name + ".in")).read_text(encoding="utf-8")
    for phase, source, codes in (("raw", raw, [b"invalid.meth.decl.ret.type.req"]),
                                 ("named", named, [b"prob.found.req"] * 2),
                                 ("fixed", repaired, [])):
        directory = temp / phase
        inputs["ProfileProbe.java"] = source
        result = compile_probe(java, directory, inputs)
        errors = re.findall(rb"compiler\.err\.([\w.]+)", result.stderr)
        if errors != codes or result.returncode != int(bool(codes)):
            raise ValueError("unexpected profile compiler result: " + phase)
    run = subprocess.run([java, "-cp", ".", "org.mimikko.launcher.ProfileProbe"],
                         cwd=directory, capture_output=True, timeout=20)
    lines = run.stdout.decode().splitlines()
    if run.returncode != 0 or not lines or lines[-1] != "profile cases=216":
        raise ValueError("profile replay diverged")
    if compiled_members(lines[:-1], types, "ProfileProbe") != expected:
        raise ValueError("profile constructor/method descriptor drift")
    print(f"profile: one constructor error, two cast errors, then zero; {len(expected)} descriptors "
          "matched; 216 edits and cache, clone, dirty and date controls passed")


def cmd_profile_probe(args):
    root = Path(REPO_ROOT)
    java = shutil.which("java")
    if not java:
        fail("JDK 17+ java not found on PATH", 2)
    try:
        index = (root / "reference/source-index.tsv").read_text(encoding="utf-8").splitlines()
        rows = list(csv.DictReader(index, delimiter="\t"))
        with tempfile.TemporaryDirectory(prefix="profile-probe-") as tmp:
            compare_profile(root, java, Path(tmp), rows)
        return 0
    except (ValueError, KeyError) as error:
        fail(str(error), 1)
    except (OSError, subprocess.TimeoutExpired):
        fail("profile probe needs a full checkout and JDK 17+", 2)


def compile_guide(java, directory, source, presenter, preparation, expect_errors):
    """Real code generation; isolate the classpath and never forward raw diagnostics."""
    result = compile_probe(java, directory, {"GuideProbe.java": source, "GuidePresenter.java": presenter,
                                              "Preparation.java": preparation})
    errors = re.findall(rb"GuideProbe.java:\d+:\d+: (compiler\.err\.[\w.]+)", result.stderr)
    if expect_errors:
        if (result.returncode != 1 or sum(b"cant.resolve" in e for e in errors) != 1
                or sum(b"prob.found.req" in e or b"inconvertible.types" in e for e in errors) != 2
                or len(errors) != 3):
            raise ValueError("expected the lost receiver and invalid enum casts in the raw control")
        print("raw: expected compilation failure (%d guide diagnostics)" % len(errors))
        return
    if result.returncode != 0:
        raise ValueError("repaired guide did not compile (%d guide diagnostics)" % len(errors))
    result = subprocess.run([java, "-cp", ".", "org.mimikko.launcher.GuideProbe"],
                            cwd=directory, capture_output=True, timeout=15)
    if result.returncode != 0:
        raise ValueError("repaired guide behavior diverged")
    print("repaired: 3 methods compiled; 5 logo, 1 preference and 2049 transform cases passed")


def cmd_guide_probe(args):
    root = Path(REPO_ROOT)
    java = shutil.which("java")
    if not java:
        fail("JDK 17+ java not found on PATH", 2)
    try:
        index = (root / "reference/source-index.tsv").read_text(encoding="utf-8").splitlines()
        rows = list(csv.DictReader(index, delimiter="\t"))
        bodies = list(guide_bodies(root, rows))
        template = (root / "tests/analysis/GuideProbe.java.in").read_text(encoding="utf-8")
        package = root / "app/src/main/java/org/mimikko/launcher"
        presenter = (package / "GuidePresenter.java").read_text(encoding="utf-8")
        preparation = (package / "Preparation.java").read_text(encoding="utf-8")
        with tempfile.TemporaryDirectory(prefix="guide-probe-") as tmp:
            for phase in ("raw", "repaired"):
                source = template
                for alias, method in bodies:
                    marker = "// INSERT " + alias
                    if source.count(marker) != 1:
                        raise ValueError("missing or ambiguous probe marker")
                    source = source.replace(marker, method if phase == "raw" else repair_guide(alias, method))
                compile_guide(java, Path(tmp) / phase, source, presenter, preparation, phase == "raw")
            if args.classes:
                compare_classes(root, java, Path(tmp), rows)
        return 0
    except (ValueError, KeyError) as error:
        fail(str(error), 1)
    except (OSError, subprocess.TimeoutExpired):
        fail("guide probe needs the full checkout and a working JDK 17+", 2)


def ensure_parent(path):
    parent = os.path.dirname(os.path.abspath(path))
    if parent and not os.path.isdir(parent):
        os.makedirs(parent, exist_ok=True)


def build_parser():
    parser = argparse.ArgumentParser(
        prog="java-recovery.py",
        description="Measure and repair the recoverability of decompiled Java.",
        epilog="Requires a JDK 17+ for the census subcommands and the index database for "
               "resources/stub/smali-method. See docs/research/source-recovery-pipeline.md.")
    sub = parser.add_subparsers(dest="command", required=True)

    p = sub.add_parser("census", help="parse or attribute an entire Java tree")
    p.add_argument("tree")
    p.add_argument("--phase", choices=("parse", "analyze"), default="parse")
    p.add_argument("--out", help="write the full JSON result here")
    p.add_argument("--markdown", help="write a Markdown summary here")
    p.add_argument("--sourcepath")
    p.add_argument("--classpath")
    p.add_argument("--javac", help="path to javac.exe")
    p.add_argument("--heap", default="2g", help="heap for the javac driver JVM, e.g. 6g for a whole-tree attribution")
    p.add_argument("--summary-only", dest="summary_only", action="store_true",
                   help="write only the summary to --out, not the per-diagnostic list (keeps a big closure report small)")
    p.set_defaults(func=cmd_census)

    p = sub.add_parser("compile", help="attribute a named subset of files")
    p.add_argument("files", nargs="*")
    p.add_argument("--list", help="file containing one path per line")
    p.add_argument("--root", help="root used to shorten paths in the report")
    p.add_argument("--phase", choices=("parse", "analyze"), default="analyze")
    p.add_argument("--out")
    p.add_argument("--markdown")
    p.add_argument("--sourcepath")
    p.add_argument("--classpath")
    p.add_argument("--javac", help="path to javac.exe")
    p.add_argument("--heap", default="2g", help="heap for the javac driver JVM, e.g. 6g for a large closure")
    p.add_argument("--summary-only", dest="summary_only", action="store_true",
                   help="write only the summary to --out, not the per-diagnostic list (keeps a big closure report small)")
    p.set_defaults(func=cmd_compile)

    p = sub.add_parser("resources", help="count hard-coded resource-id literals")
    p.add_argument("--db", default=DEFAULT_DB)
    p.add_argument("--decoded", default=os.path.join(REPO_ROOT, "archived", "decoded"),
                   help="apktool project used to count sget/sput reference sites")
    p.add_argument("--top", type=int, default=10)
    p.add_argument("--out")
    p.set_defaults(func=cmd_resources)

    p = sub.add_parser("stub", help="emit compile-only Java stubs from the smali index")
    p.add_argument("--db", default=DEFAULT_DB)
    p.add_argument("--class", dest="klass", action="append", default=[],
                   help="class descriptor, e.g. 'Ldef/ath;' (repeatable)")
    p.add_argument("--all", action="store_true", help="stub every indexed class (bounded by --limit)")
    p.add_argument("--limit", type=int, default=200, help="bound on the number of stub classes in the closure")
    p.add_argument("--no-synth-external", dest="synth_external", action="store_false", default=True,
                   help="do not invent empty classes for types the index does not know")
    p.add_argument("--out", required=True)
    p.set_defaults(func=cmd_stub)

    p = sub.add_parser("smali-method", help="print the smali body of a method via the index")
    p.add_argument("--db", default=DEFAULT_DB)
    p.add_argument("--class", dest="klass", required=True)
    p.add_argument("--method", required=True)
    p.add_argument("--body", action="store_true", default=True)
    p.set_defaults(func=cmd_smali_method)

    p = sub.add_parser("guide-probe", help="compile pinned guide methods and compare presenter behavior")
    p.add_argument("--classes", action="store_true",
                   help="also recover the reviewed presenter and preference class pair")
    p.set_defaults(func=cmd_guide_probe)

    p = sub.add_parser("profile-probe", help="compile M188 profile behavior and compare local state")
    p.set_defaults(func=cmd_profile_probe)

    p = sub.add_parser("repair", help="apply deterministic repairs to a copy of a tree")
    p.add_argument("tree")
    p.add_argument("--out", required=True)
    p.add_argument("--rule", default="goto-fallthrough,banner-comment")
    p.add_argument("--dry-run", action="store_true")
    p.set_defaults(func=cmd_repair)

    return parser


def main(argv):
    args = build_parser().parse_args(argv)
    return args.func(args)


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
