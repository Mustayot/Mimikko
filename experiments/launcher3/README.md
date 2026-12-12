# Can the Android 8.1 Launcher3 sources host an independent Home?

[verified] The [tag](https://android.googlesource.com/platform/packages/apps/Launcher3/+/refs/tags/android-8.1.0_r1) resolves to commit `51722a312d590cd591ae53a87dcf13c113e8407d`, Git tree `428e1f8c87d313237cd60166a7bf627dac9f879b`. Inspect in an empty scratch directory, not in the preserved inputs:

```sh
base=https://android.googlesource.com/platform/packages/apps/Launcher3
curl -fsSL "$base/+/refs/tags/android-8.1.0_r1?format=JSON"
curl -fsSL "$base/+archive/51722a312d590cd591ae53a87dcf13c113e8407d.tar.gz" -o source.tgz
tar xzf source.tgz
find src src_flags src_config protos proto_overrides -type f | sort
find res -type f | wc -l
grep -REn '0x7[fF][0-9a-fA-F]{6}' src res
sha256sum NOTICE
```

## Results

[verified] The archive has 714 files. `MODULE_LICENSE_APACHE2` is present; `NOTICE` includes the license (SHA-256 `38751245389e1e23f73e6f5384b5cbe7fa972cc4410c5adc9c04b082a0b9561a`). The final grep has no matches (exit 1). This is a static input comparison, not a build or device result.

| Input | Upstream observation [verified] | Port decision |
| --- | --- | --- |
| Java | 310 files in src; one FeatureFlags in src_flags; separate src_config BuildConfig | Use the regular variant plus generated BuildConfig. Do not add Go, test or API 19 backports |
| Resources | 245 files, including device profiles, hotseat, preferences and default workspace XML | Reuse the upstream resources, not obfuscated vendor resources. No preset fidelity claim |
| Manifest | Common overlay declares shortcut import, listeners, services and privileged permissions. Regular overlay exposes settings provider | Author a narrow manifest; add independent setup, private provider and explicit exports |
| Protos | launcher_log, launcher_log_extension and launcher_dump use Java nano with enum_style=java | Generate only those three from the pinned inputs |
| Build | AGP 2.3.1, protobuf plugin 0.8.0, support 26.0.0-SNAPSHOT, nano alpha-7, protoc alpha-3 | Replace abandoned build tooling and snapshots; isolate nano generation from AGP |

[verified] [Rootless o-mr1](https://github.com/amirzaidi/Launcher3/blob/o-mr1/build.gradle) also uses protoc alpha-3 but adds Pixel protos, AGP 3.1.3, plugin 0.8.3, support 27.1.1 and nano 3.2.0rc2. Do not import that fork. [reported] The study's file match does not address vendor edits, companion integration or the different legacy compat classes. Retain the 8.1 base and test its actual workspace before considering another.

## Sources

- [Pinned source](https://android.googlesource.com/platform/packages/apps/Launcher3/+/51722a312d590cd591ae53a87dcf13c113e8407d/): build.gradle, both manifests, NOTICE, MODULE_LICENSE_APACHE2 and source sets above.
- [Launcher study](../../docs/research/launcher-upstream-identification.md) §§7–10; [resource boundary](../../docs/decisions/0011-source-resource-boundary.md).
