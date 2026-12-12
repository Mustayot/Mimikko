"""Materialize the pinned Launcher3 variant without committing tool archives or generated Java."""

import hashlib
from pathlib import Path, PurePosixPath
import platform
import shutil
import subprocess
import tarfile
from tempfile import TemporaryDirectory
from urllib.request import urlopen

ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app"
CACHE = ROOT / ".gradle" / "home-inputs"
REV = "51722a312d590cd591ae53a87dcf13c113e8407d"
SOURCE = "https://android.googlesource.com/platform/packages/apps/Launcher3/+archive/"
TREE = "146ac17e5ac9ccb965e76586bff69d6f0ca74e692e26b290438d667adf968009"
WRAPPER = "2db75c40782f5e8ba1fc278a5574bab070adccb2d21ca5a6e5ed840888448046"
COMPILERS = {
    "Linux": ("linux", "278c4882cbcf0d4b691d354699ccaf63aafb54c9671519cc993f7a77b6241d49"),
    "Darwin": ("osx", "e92815bec47c2974429f4619f283e03e55394da665d72eeb49fea8835bbd65d6"),
    "Windows": ("windows", "252f4ec42dff4838fb9747533a4223858050d3e695ad7712ddad9362ab635fe1"),
}


def pinned(path, url, digest):
    if not path.is_file():
        with urlopen(url, timeout=120) as response:
            data = response.read()
        if digest is not None and hashlib.sha256(data).hexdigest() != digest:
            raise ValueError("Unexpected download: " + path.name)
        path.write_bytes(data)
    if digest is not None and hashlib.sha256(path.read_bytes()).hexdigest() != digest:
        raise ValueError("Unexpected input: " + path.name)
    return path


def unpack(archive, target):
    # Gitiles tar timestamps and compression are not part of the source identity.
    files = {}
    with tarfile.open(archive, "r:gz") as tar:
        for item in tar:
            name = PurePosixPath(item.name)
            if item.isdir():
                continue
            if (not item.isfile() or name.is_absolute() or ".." in name.parts
                    or "\\" in item.name or ":" in item.name or name in files
                    or len(files) >= 714 or item.size > 4 * 1024 * 1024):
                raise ValueError("Unexpected Launcher3 archive entry")
            files[name] = tar.extractfile(item).read()
    digest = hashlib.sha256()
    for name in sorted(files, key=str):
        digest.update(str(name).encode() + b"\0" + hashlib.sha256(files[name]).digest())
    if digest.hexdigest() != TREE:
        raise ValueError("Launcher3 input mismatch; review source before rebuilding")
    for name, data in files.items():
        if name.parts[0] in ("src", "src_flags", "res", "protos", "proto_overrides", "NOTICE"):
            path = target / name
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes(data)


def prepare():
    CACHE.mkdir(parents=True, exist_ok=True)
    pinned(ROOT / "gradle/wrapper/gradle-wrapper.jar",
           "https://raw.githubusercontent.com/gradle/gradle/v8.11.1/gradle/wrapper/gradle-wrapper.jar",
           WRAPPER)
    if platform.machine().lower() not in ("amd64", "x86_64"):
        raise SystemExit("The pinned nano generator requires an x86-64 build host.")
    system, expected = COMPILERS[platform.system()]
    name = f"protoc-3.0.0-alpha-3-{system}-x86_64.exe"
    compiler = pinned(CACHE / name, "https://repo.maven.apache.org/maven2/com/google/protobuf/"
                      "protoc/3.0.0-alpha-3/" + name, expected)
    compiler.chmod(0o755)
    archive = pinned(CACHE / "launcher3.tar.gz", SOURCE + REV + ".tar.gz", None)
    with TemporaryDirectory() as scratch:
        stage = Path(scratch)
        unpack(archive, stage)
        subprocess.run(["git", "apply", "--unidiff-zero", "--whitespace=error",
                        str(APP / "launcher3.patch")], check=True, cwd=stage)
        # Keep only supported SDK paths in both javac and lint inputs.
        (stage / "res/layout-port/launcher.xml").rename(stage / "res/layout/launcher.xml")
        for excluded in ("graphics/IconShapeOverride", "provider/ImportDataTask",
                         "compat/WallpaperManagerCompatVL", "dynamicui/ColorExtractionService"):
            (stage / "src/com/android/launcher3" / (excluded + ".java")).unlink()
        (stage / "nano").mkdir()
        opts = ["java_package=launcher_log_extension.proto|com.android.launcher3.userevent.nano",
                "java_package=launcher_log.proto|com.android.launcher3.userevent.nano",
                "java_package=launcher_dump.proto|com.android.launcher3.model.nano",
                "enum_style=java"]
        subprocess.run([str(compiler), "-Iprotos", "-Iproto_overrides",
                        "--javanano_out=" + ",".join(opts) + ":nano",
                        "proto_overrides/launcher_log_extension.proto",
                        "protos/launcher_log.proto", "protos/launcher_dump.proto"],
                       check=True, cwd=stage)
        (stage / "notices").mkdir()
        (stage / "NOTICE").rename(stage / "notices/Launcher3-NOTICE")
        dest = APP / ".launcher3"
        if dest.exists():
            shutil.rmtree(dest)
        shutil.copytree(stage, dest)
        print("Verified Launcher3 source and generated three nano schemas.")


if __name__ == "__main__":
    prepare()
