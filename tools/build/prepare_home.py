"""Materialize the pinned Launcher3 variant without committing tool archives or generated Java."""

from enum import Enum
import hashlib
from http.client import HTTPException, IncompleteRead
from pathlib import Path, PurePosixPath
import platform
import shutil
import socket
import ssl
import subprocess
import tarfile
from tempfile import TemporaryDirectory
from time import sleep
from urllib.error import HTTPError, URLError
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


class InputStage(Enum):
    WRAPPER = "Gradle wrapper JAR"
    COMPILER = "nano compiler"
    SOURCE = "Launcher3 source archive"


class FetchReason(Enum):
    TIMEOUT = "timeout"
    DNS = "dns"
    HTTP_RETRYABLE = "http-retryable"
    HTTP_OTHER = "http-other"
    TLS = "tls"
    INCOMPLETE = "incomplete-response"
    CONNECTION = "connection"
    UNCLASSIFIED = "unclassified"


class PinnedInputFetchError(OSError):
    """A fixed input label and terminal failure type, never raw exception context."""

    def __init__(self, stage, reason):
        super().__init__(f"{stage.value}; reason={reason.value}")


def is_transient(error):
    if isinstance(error, HTTPError):
        return error.code in (408, 429, 500, 502, 503, 504)
    if isinstance(error, URLError):
        error = error.reason
    if isinstance(error, socket.gaierror):
        return error.errno == socket.EAI_AGAIN
    return isinstance(error, (TimeoutError, ConnectionResetError, ConnectionAbortedError,
                              IncompleteRead))


def terminal_fetch_reason(error):
    # Classify only types, never URLs, response bodies, or exception text.
    if isinstance(error, HTTPError):
        return FetchReason.HTTP_RETRYABLE if is_transient(error) else FetchReason.HTTP_OTHER
    if isinstance(error, URLError):
        error = error.reason
    if isinstance(error, (TimeoutError, socket.timeout)):
        return FetchReason.TIMEOUT
    if isinstance(error, socket.gaierror):
        return FetchReason.DNS
    if isinstance(error, ssl.SSLError):
        return FetchReason.TLS
    if isinstance(error, IncompleteRead):
        return FetchReason.INCOMPLETE
    if isinstance(error, ConnectionError):
        return FetchReason.CONNECTION
    return FetchReason.UNCLASSIFIED


def fetch(url, stage):
    # Only retry retrieval, never validation, cache writes, patching or code generation.
    for first_attempt in (True, False):
        try:
            with urlopen(url, timeout=120) as response:
                return response.read()
        except (OSError, HTTPException) as error:
            if isinstance(error, HTTPError) and error.fp is not None:
                error.close()
            if not first_attempt or not is_transient(error):
                raise PinnedInputFetchError(stage, terminal_fetch_reason(error)) from None
            sleep(1)


def cache_atomic(path, data, validate=None):
    # Do not expose a partially written or rejected input under its cache name.
    with TemporaryDirectory(dir=path.parent) as scratch:
        pending = Path(scratch) / path.name
        pending.write_bytes(data)
        if validate is not None:
            validate(pending)
        pending.replace(path)


def pinned(path, url, digest, stage):
    if not path.is_file():
        data = fetch(url, stage)
        if hashlib.sha256(data).hexdigest() != digest:
            raise ValueError("Unexpected download: " + path.name)
        cache_atomic(path, data)
    if hashlib.sha256(path.read_bytes()).hexdigest() != digest:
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


def materialize_source(stage):
    archive = CACHE / "launcher3.tar.gz"
    if archive.is_file():
        unpack(archive, stage)
    else:
        data = fetch(SOURCE + REV + ".tar.gz", InputStage.SOURCE)
        cache_atomic(archive, data, lambda pending: unpack(pending, stage))


def prepare():
    CACHE.mkdir(parents=True, exist_ok=True)
    pinned(ROOT / "gradle/wrapper/gradle-wrapper.jar",
           "https://raw.githubusercontent.com/gradle/gradle/v8.11.1/gradle/wrapper/gradle-wrapper.jar",
           WRAPPER, InputStage.WRAPPER)
    if platform.machine().lower() not in ("amd64", "x86_64"):
        raise SystemExit("The pinned nano generator requires an x86-64 build host.")
    system, expected = COMPILERS[platform.system()]
    name = f"protoc-3.0.0-alpha-3-{system}-x86_64.exe"
    compiler = pinned(CACHE / name, "https://repo.maven.apache.org/maven2/com/google/protobuf/"
                      "protoc/3.0.0-alpha-3/" + name, expected, InputStage.COMPILER)
    compiler.chmod(0o755)
    with TemporaryDirectory() as scratch:
        stage = Path(scratch)
        materialize_source(stage)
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
