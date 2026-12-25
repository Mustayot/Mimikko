"""Materialize the pinned Launcher3 variant without committing tool archives or generated Java."""

from datetime import datetime, timezone
from email.utils import parsedate_to_datetime
from enum import Enum
import hashlib
from http.client import HTTPException, IncompleteRead
import os
from pathlib import Path, PurePosixPath
import platform
from random import uniform
import re
import shutil
import socket
import ssl
import subprocess
import tarfile
from tempfile import TemporaryDirectory
from time import monotonic, sleep, time
from urllib.error import HTTPError, URLError
from urllib.request import urlopen

ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app"
CACHE = ROOT / ".gradle" / "home-inputs"
REV = "51722a312d590cd591ae53a87dcf13c113e8407d"
SOURCE_REPOSITORY = "https://android.googlesource.com/platform/packages/apps/Launcher3"
SOURCE = SOURCE_REPOSITORY + "/+archive/"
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


def fetch(url, stage, retry=None):
    # Only retry retrieval, never validation, cache writes, patching or code generation.
    for first_attempt in (True, False):
        try:
            with urlopen(url, timeout=120) as response:
                return response.read()
        except (OSError, HTTPException) as error:
            if isinstance(error, HTTPError) and error.fp is not None:
                error.close()
            delay = retry_delay(stage, error) if first_attempt and is_transient(error) else None
            if delay is None:
                raise PinnedInputFetchError(stage, terminal_fetch_reason(error)) from None
        # Keep filesystem and Git validation exceptions out of the raw HTTP error context.
        sleep(delay)
        if retry is not None:
            return retry()


MAX_SOURCE_WAIT = 30


def retry_delay(stage, error):
    """Delay the one allowed retry, or decline it instead of retrying too early."""
    if stage is not InputStage.SOURCE or not isinstance(error, HTTPError):
        return 1
    # RFC 9110 section 10.2.3: delay-seconds or HTTP-date. Keep simultaneous
    # cold builds from immediately repeating the same archive request together.
    floor = uniform(2, 5)
    headers = error.headers
    if not headers:
        return floor
    if hasattr(headers, "get_all") and len(headers.get_all("Retry-After", [])) > 1:
        return None
    value = headers.get("Retry-After", "").strip(" \t")
    if value.isascii() and value.isdecimal():
        digits = value.lstrip("0") or "0"
        if len(digits) > len(str(MAX_SOURCE_WAIT)):
            return None
        seconds = int(digits)
    elif re.fullmatch(r"(?:[A-Za-z]{3}, \d{2} [A-Za-z]{3} \d{4} \d{2}:\d{2}:\d{2} GMT"
                      r"|[A-Za-z]{6,9}, \d{2}-[A-Za-z]{3}-\d{2} \d{2}:\d{2}:\d{2} GMT"
                      r"|[A-Za-z]{3} [A-Za-z]{3} [ 0-9]\d \d{2}:\d{2}:\d{2} \d{4})",
                      value, re.ASCII):
        try:
            target = parsedate_to_datetime(value).replace(tzinfo=timezone.utc)
            now = datetime.fromtimestamp(time(), timezone.utc)
            if "-" in value:  # Obsolete RFC 850 date with a two-digit year.
                year = now.year + 50 - (now.year + 50 - target.year) % 100
                target = target.replace(year=year)
            seconds = (target - now).total_seconds()
        except (ValueError, TypeError, OverflowError):
            return floor
    else:
        return floor
    return max(floor, seconds) if seconds <= MAX_SOURCE_WAIT else None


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


# Keep only executable discovery, Windows runtime paths, public CA trust and routing.
GIT_HOST_SETTINGS = {
    "PATH", "PATHEXT", "SYSTEMROOT", "WINDIR",
    "SSL_CERT_FILE", "SSL_CERT_DIR", "CURL_CA_BUNDLE", "GIT_SSL_CAINFO", "GIT_SSL_CAPATH",
    "no_proxy", "NO_PROXY",
}
GIT_PROXY_SETTINGS = {"http_proxy", "HTTP_PROXY", "https_proxy", "HTTPS_PROXY",
                      "all_proxy", "ALL_PROXY"}


def archive_source_via_git():
    """Fetch the same public revision through smart Git, not the Gitiles tar service."""
    print("Retrying pinned Launcher3 source through the official Git transport", flush=True)
    try:
        with TemporaryDirectory() as scratch:
            repo = Path(scratch) / "repo"
            home = Path(scratch) / "home"
            repo.mkdir()
            home.mkdir()
            # An empty profile prevents even implicit curl/libgit credential lookup.
            # Do not pass credentialized proxies, netrc overrides or TLS key logging.
            env = {key: os.environ[key] for key in os.environ if key in GIT_HOST_SETTINGS}
            for key in GIT_PROXY_SETTINGS.intersection(os.environ):
                proxy = os.environ[key]
                if "@" not in proxy:
                    env[key] = proxy
            env.update({key: str(home) for key in ("HOME", "USERPROFILE", "XDG_CONFIG_HOME",
                                                  "APPDATA", "LOCALAPPDATA", "CURL_HOME")})
            env.update(GIT_CONFIG_GLOBAL=os.devnull, GIT_CONFIG_NOSYSTEM="1", GIT_TERMINAL_PROMPT="0",
                       TMPDIR=scratch, TEMP=scratch, TMP=scratch)
            deadline = monotonic() + 120

            def git(*args):
                remaining = deadline - monotonic()
                if remaining <= 0:
                    raise subprocess.TimeoutExpired("Launcher3 Git transport", 120)
                return subprocess.run(
                    ["git", "-c", "protocol.allow=never", "-c", "protocol.https.allow=always",
                     "-c", "http.followRedirects=false", "-c", "http.sslVerify=true",
                     "-c", "credential.helper=", *args],
                    cwd=repo, env=env, stdin=subprocess.DEVNULL, stdout=subprocess.PIPE,
                    stderr=subprocess.DEVNULL, check=True, timeout=remaining,
                ).stdout

            git("init", "--quiet", "--bare", "--template=")
            git("fetch", "--quiet", "--depth=1", "--no-tags", "--no-recurse-submodules",
                SOURCE_REPOSITORY, REV)
            if git("rev-parse", "--verify", "FETCH_HEAD").strip() != REV.encode("ascii"):
                raise ValueError("Launcher3 input mismatch; review source before rebuilding")
            return git("archive", "--format=tar.gz", "FETCH_HEAD")
    except subprocess.TimeoutExpired:
        raise PinnedInputFetchError(InputStage.SOURCE, FetchReason.TIMEOUT) from None
    except (subprocess.CalledProcessError, OSError):
        raise PinnedInputFetchError(InputStage.SOURCE, FetchReason.UNCLASSIFIED) from None


def materialize_source(stage):
    archive = CACHE / "launcher3.tar.gz"
    if archive.is_file():
        unpack(archive, stage)
    else:
        data = fetch(SOURCE + REV + ".tar.gz", InputStage.SOURCE, retry=archive_source_via_git)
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
        from weather_catalog import project
        project(ROOT, stage / "weather")
        dest = APP / ".launcher3"
        if dest.exists():
            shutil.rmtree(dest)
        shutil.copytree(stage, dest)
        print("Verified Launcher3 source and generated three nano schemas.")


if __name__ == "__main__":
    prepare()
