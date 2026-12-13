"""Prefetch the pinned Linux compiler for hosted CI. Python 3.10+, standard library."""

import prepare_home as home


def main():
    name = "protoc-3.0.0-alpha-3-linux-x86_64.exe"
    path = home.CACHE / name
    path.parent.mkdir(parents=True, exist_ok=True)
    relative = "com/google/protobuf/protoc/3.0.0-alpha-3/" + name
    _, expected = home.COMPILERS["Linux"]
    try:
        home.pinned(path, "https://repo.maven.apache.org/maven2/" + relative,
                    expected, home.InputStage.COMPILER)
    except home.PinnedInputFetchError:
        # Only transport failures may use the second Maven Central endpoint.
        # A digest mismatch, cache error or compiler failure remains fatal.
        print("Retrying pinned compiler retrieval on Google's Maven Central mirror")
        home.pinned(path, "https://maven-central.storage-download.googleapis.com/maven2/" + relative,
                    expected, home.InputStage.COMPILER)


if __name__ == "__main__":
    main()
