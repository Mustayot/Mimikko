# Original M266 servant-proxy animation checkpoint

Refs #11 and #33. This experiment renders the **existing** five 115×115
Mengmengnai vectors from `archived/decoded/assets/lottie/mmn`. It does not
touch the archived source, package art with the application, or implement a
new runtime path.

[Axw's initializer](../../archived/decoded/smali/def/axw.smali#L89) loads this
directory into the original M266 Lottie view. [Its tap handler](../../archived/decoded/smali/def/axw.smali#L762)
opens the dedicated [Servant page](../../reference/source/com/mimikko/servant/function/servant/ServantPageActivity.java),
which routes to My servant, Bangumi and Schedule, or exits. This is not the
large Cubism figure or a replacement for it. The maintained floating button
currently uses a text control and opens local Desktop tools; do not silently
replace that working action with a different destination.

## Local reproduction

Obtain the [official registry archive](https://registry.npmjs.org/@lottiefiles/dotlottie-web/-/dotlottie-web-0.83.2.tgz)
for `@lottiefiles/dotlottie-web@0.83.2` and verify the registry SHA-512:

```text
MMI4RVcFtB5Vjv9mwbP8oWsSqy4N7GO2P+jwHVLo4GjbYAdR4Z7seK3rR7YefpcfayWrsQogaORMBzv6YFWntQ==
```

Extract the verified package into a separate scratch directory, without
running install lifecycle scripts. Then, from a full checkout:

```sh
node experiments/servant-proxy/render.mjs /path/to/extracted/package /path/to/new/scratch-evidence
```

Provide an existing scratch parent outside the repository. The script requires
pinned source hashes, uses only local bytes, and writes selected 115×115 RGBA
frames and measured metadata to the new directory. Do not track the package,
rendered frames or outputs.

## Observed

Host renderer on checkout inputs at `8d964c4e0df196db53917216f06828f3b058baf2`: distinct
pixel buffers were 7/60 for alert, 9/120 for idle, 90/90 for sleep, 25/25 for
system, and 90/90 for talk. Every frame included both drawn and transparent
pixels. That verifies the original vector data renders independently of
Cubism. M266 app attachment, animation timing on Android, interactions and
official visual comparison remain NOT_RUN.
