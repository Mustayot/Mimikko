#!/usr/bin/env python3
"""Identify which party wrote each class in the archived smali tree.

The archived application is one fused DEX: 16,160 classes of first-party code,
open-source libraries and vendor SDKs, all after ProGuard. Package names alone are
not enough to tell them apart, because ProGuard renamed whole library packages into
the obfuscated `def/` package: `def/qb` is Glide's `ManifestParser`, `def/arv` is
AMap's `LocNetManager`, `def/ckl` is slf4j's `LoggerFactory`. Counting `def/` as
"the company's own code" therefore overstates the business code.

This tool answers one question per class - who owns it - from the code index built
by `code-index.py`, using several independent detectors instead of the package
name:

  namespace        the descriptor sits inside a library's own package
  source-vocab     its `.source` file name is a source file of exactly one library
  name-vocab       its simple class name exists in exactly one library's packages
  string-print     a string literal that occurs in exactly one library and nowhere
                   in the app's own packages (`glide-disk-lru-cache-thread`)
  supertype        its super class or interface already belongs to a library
  inbound-cohesion library classes reference it and app classes do not
  inner-of         it is an inner class or a lambda of an attributed class
  renamed-copy     it simulates a same-named class that still lives inside a library
                   package: the same `.source`, the same superclass and most of the
                   same method names. This is the only detector that also works in
                   the other direction - a library file copied into `com.mimikko.*` -
                   and it is what keeps a package name from being evidence by itself.
  app-symbols      it references `com.mimikko.*` types, calls or fields
  app-inbound      `com.mimikko.*` classes reference it
  chinese-copy     it carries Chinese string literals (in-app copy)
  resource-ids     it references `0x7f......` resource ids
  manifest         it is a component declared in AndroidManifest.xml
  applife          it is registered as an AppLifeModule in the manifest
  build-config     it is a `VERSION_NAME`/`BUILD_TYPE` holder (library provenance
                   and version in one place)

Every classification carries the evidence that produced it, so a reader can check
one class at a time with `code-index.py class <db> <descriptor>`.

Subcommands:

  report     Per-library and per-category counts, with the version evidence.
  library    One library: class list summary, version, evidence histogram.
  classes    Per-class table, filterable by category / library / confidence.
  export     Write data/contracts/dependencies.json (deterministic).
  verify     Recompute and compare against a stored dependencies.json.

Requires: Python 3.9+ (standard library only). Reads the SQLite index produced by
`tools/analysis/code-index.py build`; nothing else is assumed installed. The index
database is not tracked, so its location is an argument with an environment
fallback: `--db`, then `$MIMIKKO_CODE_INDEX`, then
`$MIMIKKO_LOCAL_ARCHIVE/index/mimikko-index.sqlite`, then the sibling directory
`../Mimikko-local/index/mimikko-index.sqlite`.

Usage:
    python dependency-id.py report  <local>/index/mimikko-index.sqlite
    python dependency-id.py report  --json
    python dependency-id.py library com.github.bumptech.glide:glide
    python dependency-id.py classes --category undetermined --limit 40 --evidence
    python dependency-id.py classes --library com.squareup.okhttp3:okhttp
    python dependency-id.py export  --out data/contracts/dependencies.json
    python dependency-id.py verify  --data data/contracts/dependencies.json

Exit codes: 0 success, 1 findings that need attention (`verify` mismatch),
2 bad input (missing database, unknown library, unreadable JSON).

Read-only: the tool never writes to the index or to the smali tree. `export` is the
only writing subcommand and it writes a single JSON file that `verify` re-checks.
"""

from __future__ import annotations

import argparse
import collections
import json
import os
import re
import sqlite3
import sys

SCHEMA_VERSION = 1

CATEGORIES = (
    "first-party",
    "opensource-dependency",
    "proprietary-dependency",
    "compiler-generated",
    "patched-legacy",
    "undetermined",
)

# Confidence grades, highest first. `low` never leaves a category: it either becomes
# `undetermined` or, for an unmarked class inside a library's own package, keeps the
# namespace verdict with the grade attached.
CONFIDENCE_ORDER = {"high": 3, "medium": 2, "low": 1}

# The app's own package roots. `def/` is the obfuscated half and is *mixed*: it holds
# first-party code and ProGuard-renamed library classes, which is why nothing in this
# tool treats `def/` as a verdict on its own.
APP_PACKAGE_ROOTS = ("def", "com/mimikko")

# ---------------------------------------------------------------------------
# Library table
#
# One row per distributable dependency, not per vendor: `com.tencent` holds five
# unrelated SDKs and treating it as one blob would hide the interesting ones. Keys:
#
#   id             stable identifier, `<group>:<artifact>` where the upstream
#                  coordinate is known, otherwise a kebab-case name
#   name           human name used in the documents
#   category       `opensource-dependency`, `proprietary-dependency` or
#                  `patched-legacy`
#   prefixes       package prefixes; longest match wins
#   upstream       Gradle coordinate when the library is a drop-in dependency
#   licence        what the licence is, and how confidently we know it
#   notes          provenance remark quoted in the dependency document
# ---------------------------------------------------------------------------
LIBRARIES = [
    {
        "id": "com.android.tools.build:aapt-r",
        "name": "AAPT-generated resource classes",
        "category": "compiler-generated",
        "prefixes": [],
        "upstream": None,
        "licence": "generated by the Android build tools (no separate licence)",
        "notes": "Not a dependency: `R.java`/`BuildConfig.java` emitted by aapt and "
                 "the Gradle plugin from the app's own resource and build files.",
    },
    {
        "id": "androidx.core:core",
        "name": "AndroidX core / versionedparcelable / media",
        "category": "opensource-dependency",
        "prefixes": ["androidx"],
        "upstream": "androidx.core:core, androidx.versionedparcelable:versionedparcelable",
        "licence": "Apache-2.0",
        "notes": "A handful of AndroidX classes imported by newer SDKs while the rest "
                 "of the app still uses the support library; both are present.",
    },
    {
        "id": "com.android.support:support-compat",
        "name": "Android Support Library v4/v7/design/constraint",
        "category": "opensource-dependency",
        "prefixes": ["android/support"],
        "upstream": "com.android.support:support-v4, support-v7, design, constraint",
        "licence": "Apache-2.0",
        "notes": "Bundled with the app's own resources; no version constant survives "
                 "in the smali.",
    },
    {
        "id": "android.arch:lifecycle-runtime",
        "name": "Android Architecture Components (lifecycle, paging, room stubs)",
        "category": "opensource-dependency",
        "prefixes": ["android/arch"],
        "upstream": "android.arch.lifecycle:runtime, android.arch.persistence.room:*",
        "licence": "Apache-2.0",
        "notes": "Superseded upstream by AndroidX but shipped as the arch namespace.",
    },
    {
        "id": "com.android.launcher3:aosp-fork",
        "name": "AOSP Launcher3 (Mimikko fork)",
        "category": "patched-legacy",
        "prefixes": ["com/android/launcher3"],
        "upstream": None,
        "licence": "Apache-2.0 upstream, modified in-tree",
        "notes": "Vendored AOSP Launcher3 source that Mimikko edited: launcher3 classes "
                 "call first-party `def/` methods directly, so it is a fork, not a "
                 "library that can be swapped back to an AOSP artifact.",
        "build_config_version": False,
        "version_note": "No upstream revision is recoverable. The fork does contain a "
                        "BuildConfig-shaped class, `Lcom/android/launcher3/g;`, whose "
                        "`VERSION_NAME` is `2.7.6` - the application's own version - "
                        "which is evidence of an in-tree fork rather than of the AOSP "
                        "base the fork started from.",
    },
    {
        "id": "android.support:drawerlayout",
        "name": "Support Library DrawerLayout / ViewDragHelper (copied into the app "
                "package and patched)",
        "category": "opensource-dependency",
        "prefixes": [],
        "upstream": "com.android.support:support-compat (android.support.v4.widget)",
        "licence": "Apache-2.0",
        # Landmark class names: the copy has no package of its own to match on, so the
        # family is recognised by the twin these class names resolve to.
        "class_names": ["DrawerLayout", "ViewDragHelper", "OverScrollHelper"],
        "notes": "Not in a library package: the pair was copied into "
                 "`com.mimikko.mimikkoui.launcher3.views` under the app's own package "
                 "name and edited there. It is identified by simulation against its "
                 "upstream twin, never by its location: 66 of 70 method names are "
                 "shared with `android.support.v4.widget.DrawerLayout` and 43 of 45 "
                 "with `android.support.v4.widget.ViewDragHelper`, with the same "
                 "superclass in both cases, and the copy adds `setTension` and "
                 "`setOverScrollDistance` for the launcher's gesture drawer.",
    },
    {
        "id": "io.reactivex.rxjava2:rxjava",
        "name": "RxJava 2 + RxAndroid",
        "category": "opensource-dependency",
        "prefixes": ["io/reactivex"],
        "upstream": "io.reactivex.rxjava2:rxjava, io.reactivex.rxjava2:rxandroid",
        "licence": "Apache-2.0",
        "notes": "Both the core and the Android scheduler module are present.",
    },
    {
        "id": "io.requery:requery",
        "name": "requery (SQLite ORM and RxJava adapter)",
        "category": "opensource-dependency",
        "prefixes": ["io/requery"],
        "upstream": "io.requery:requery, io.requery:requery-android",
        "licence": "Apache-2.0",
        "notes": "Requires an annotation processor at build time; the generated DAO "
                 "code is part of the first-party tree, not of this package.",
    },
    {
        "id": "com.squareup.okhttp3:okhttp",
        "name": "OkHttp 3 (and Okio)",
        "category": "opensource-dependency",
        "prefixes": ["okhttp3"],
        "upstream": "com.squareup.okhttp3:okhttp",
        "licence": "Apache-2.0",
        "notes": "Okio is shaded inside the same package tree; the Public Suffix List "
                 "blob ships as `unknown/okhttp3/.../publicsuffixes.gz`.",
    },
    {
        "id": "com.squareup.retrofit2:retrofit",
        "name": "Retrofit 2 (Gson converter, RxJava2 adapter)",
        "category": "opensource-dependency",
        "prefixes": ["retrofit2"],
        "upstream": "com.squareup.retrofit2:retrofit, converter-gson, adapter-rxjava2",
        "licence": "Apache-2.0",
        "notes": "The HTTP method annotations (`Lretrofit2/http/GET;`) are the marker "
                 "that identifies the library's own classes and the app's interfaces.",
    },
    {
        "id": "com.google.code.gson:gson",
        "name": "Gson",
        "category": "opensource-dependency",
        "prefixes": ["com/google/gson"],
        "upstream": "com.google.code.gson:gson",
        "licence": "Apache-2.0",
        "notes": "Both the reflective and the streaming (`stream.*`) halves are present.",
    },
    {
        "id": "com.google.android:flexbox",
        "name": "FlexboxLayout",
        "category": "opensource-dependency",
        "prefixes": ["com/google/android/flexbox"],
        "upstream": "com.google.android:flexbox",
        "licence": "Apache-2.0",
        "notes": "Google's flexbox layout manager, used by the launcher and feature "
                 "screens.",
    },
    {
        "id": "org.jetbrains.kotlin:kotlin-stdlib",
        "name": "Kotlin standard library and reflection",
        "category": "opensource-dependency",
        "prefixes": ["kotlin"],
        "upstream": "org.jetbrains.kotlin:kotlin-stdlib, kotlin-reflect",
        "licence": "Apache-2.0",
        "notes": "Only a part of the stdlib kept the `kotlin/` package; the rest was "
                 "renamed into `def/`, which is why `def/` cannot be read as "
                 "first-party code.",
    },
    {
        "id": "com.github.bumptech.glide:glide",
        "name": "Glide 4",
        "category": "opensource-dependency",
        "prefixes": ["com/bumptech/glide"],
        "upstream": "com.github.bumptech.glide:glide",
        "licence": "Apache-2.0 (BSD for the 3.x line)",
        "notes": "The image pipeline behind most list and wallpaper screens; its "
                 "internal packages were ProGuard-renamed into `def/`.",
    },
    {
        "id": "com.airbnb.android:lottie",
        "name": "Lottie",
        "category": "opensource-dependency",
        "prefixes": ["com/airbnb/lottie"],
        "upstream": "com.airbnb.android:lottie",
        "licence": "Apache-2.0",
        "notes": "Vector animation player, used for the character UI and onboarding.",
    },
    {
        "id": "skin.support:skin-support",
        "name": "Android-Skin-Loader (skin-support)",
        "category": "opensource-dependency",
        "prefixes": ["skin/support"],
        "upstream": "skin.support:skin-support, skin-support-constraint-layout",
        "licence": "Apache-2.0",
        "notes": "Runtime skin swapping; the launcher's theme system is built on it.",
    },
    {
        "id": "org.greenrobot:greendao",
        "name": "greenDAO",
        "category": "opensource-dependency",
        "prefixes": ["org/greenrobot"],
        "upstream": "org.greenrobot:greendao",
        "licence": "Apache-2.0",
        "notes": "Only the annotations and async helper survive; requery is the ORM "
                 "actually used at runtime.",
    },
    {
        "id": "org.aspectj:aspectjrt",
        "name": "AspectJ runtime",
        "category": "opensource-dependency",
        "prefixes": ["org/aspectj"],
        "upstream": "org.aspectj:aspectjrt",
        "licence": "EPL-1.0",
        "notes": "Runtime for compile-time-woven aspects; the woven advice itself is "
                 "compiler-generated code inside the first-party classes.",
    },
    {
        "id": "org.ahocorasick:ahocorasick",
        "name": "Aho-Corasick string matcher",
        "category": "opensource-dependency",
        "prefixes": ["org/ahocorasick"],
        "upstream": "org.ahocorasick:ahocorasick",
        "licence": "Apache-2.0",
        "notes": "Multi-pattern search, used for the app-hider / keyword filters.",
    },
    {
        "id": "org.slf4j:slf4j-api",
        "name": "slf4j API",
        "category": "opensource-dependency",
        "prefixes": ["org/slf4j"],
        "upstream": "org.slf4j:slf4j-api",
        "licence": "MIT",
        "notes": "Pulled in transitively; the binding was removed by ProGuard, which "
                 "leaves the API present with no logging backend.",
    },
    {
        "id": "org.json:json",
        "name": "org.json (Alipay variant)",
        "category": "opensource-dependency",
        "prefixes": ["org/json"],
        "upstream": "org.json:json",
        "licence": "JSON licence (public domain style)",
        "notes": "Package is `org/json/alipay`, i.e. Alipay's fork of org.json, so it "
                 "ships with the payment SDK rather than on its own.",
    },
    {
        "id": "com.annimon:stream",
        "name": "annimon Stream (Java 8 streams backport)",
        "category": "opensource-dependency",
        "prefixes": ["com/annimon/stream"],
        "upstream": "com.annimon:stream",
        "licence": "Apache-2.0",
        "notes": "Backport used because minSdk is 19; the operator classes account for "
                 "about 100 of the classes.",
    },
    {
        "id": "com.github.chrisbanes:PhotoView",
        "name": "PhotoView",
        "category": "opensource-dependency",
        "prefixes": ["com/github/chrisbanes/photoview"],
        "upstream": "com.github.chrisbanes:PhotoView",
        "licence": "Apache-2.0",
        "notes": "Pinch-zoom image view for the album and wallpaper preview.",
    },
    {
        "id": "com.trello.rxlifecycle2:rxlifecycle",
        "name": "RxLifecycle 2",
        "category": "opensource-dependency",
        "prefixes": ["com/trello/rxlifecycle2"],
        "upstream": "com.trello.rxlifecycle2:rxlifecycle-android",
        "licence": "Apache-2.0",
        "notes": "Binds Rx subscriptions to activity lifecycles.",
    },
    {
        "id": "com.uchia:patternview",
        "name": "PatternView (pattern lock)",
        "category": "opensource-dependency",
        "prefixes": ["com/uchia/patternview"],
        "upstream": None,
        "licence": "unknown, published as a source library",
        "notes": "Pattern-lock widget behind the app-hider password screen.",
    },
    {
        "id": "com.zaaach:citypicker",
        "name": "CityPicker",
        "category": "opensource-dependency",
        "prefixes": ["com/zaaach/citypicker"],
        "upstream": None,
        "licence": "Apache-2.0",
        "notes": "City list UI for the weather widget; data comes from the bundled "
                 "`assets/china_cities.db`.",
    },
    {
        "id": "com.github.aigestudio:WheelPicker",
        "name": "WheelPicker",
        "category": "opensource-dependency",
        "prefixes": ["com/aigestudio/wheelpicker"],
        "upstream": None,
        "licence": "Apache-2.0",
        "notes": "Date/time wheel used by the schedule and birthday pickers.",
    },
    {
        "id": "com.yanzhenjie:recyclerview-swipe",
        "name": "YanRecyclerView (swipe menu)",
        "category": "opensource-dependency",
        "prefixes": ["com/yanzhenjie"],
        "upstream": "com.yanzhenjie:recyclerview-swipe",
        "licence": "Apache-2.0",
        "notes": "Swipe-to-reveal menus in the note, store and settings lists.",
    },
    {
        "id": "com.github.CymChad:BaseRecyclerViewAdapterHelper",
        "name": "BaseRecyclerViewAdapterHelper",
        "category": "opensource-dependency",
        "prefixes": ["com/chad/library"],
        "upstream": "com.github.CymChad:BaseRecyclerViewAdapterHelper",
        "licence": "Apache-2.0",
        "notes": "Adapter base class used by nearly every list screen.",
    },
    {
        "id": "com.daasuu:EasingInterpolator",
        "name": "EasingInterpolator",
        "category": "opensource-dependency",
        "prefixes": ["com/daasuu/ei"],
        "upstream": "com.daasuu:EasingInterpolator",
        "licence": "Apache-2.0",
        "notes": "Easing curves for the launcher's transition animations.",
    },
    {
        "id": "com.aleaf:elasticityview",
        "name": "ElasticityView",
        "category": "opensource-dependency",
        "prefixes": ["com/aleaf/eleastictyview"],
        "upstream": None,
        "licence": "unknown, published as a source library",
        "notes": "Bounce-scroll container used in the note and assistant pages.",
    },
    {
        "id": "github.hellocsl:guidebanner",
        "name": "GuideBanner / gallery layout manager",
        "category": "opensource-dependency",
        "prefixes": ["github/hellocsl"],
        "upstream": "com.github.hellocsl:GuideBanner",
        "licence": "Apache-2.0",
        "notes": "Gallery-style LayoutManager for the wallpaper strip.",
    },
    {
        "id": "me.relex:circleindicator",
        "name": "CircleIndicator",
        "category": "opensource-dependency",
        "prefixes": ["me/relex/circleindicator"],
        "upstream": "me.relex:circleindicator",
        "licence": "Apache-2.0",
        "notes": "Page dots for the onboarding and banner carousels.",
    },
    {
        "id": "com.dd:circular-progress-button",
        "name": "CircularProgressButton (processbutton)",
        "category": "opensource-dependency",
        "prefixes": ["com/dd/processbutton"],
        "upstream": "com.github.dmytrodanylyk:circular-progress-button",
        "licence": "Apache-2.0",
        "notes": "Download/login buttons that morph into a progress spinner.",
    },
    {
        "id": "com.kyleduo:switchbutton",
        "name": "SwitchButton",
        "category": "opensource-dependency",
        "prefixes": ["com/kyleduo"],
        "upstream": "com.kyleduo.switchbutton:library",
        "licence": "Apache-2.0",
        "notes": "Settings toggles; the launcher settings screens use it heavily.",
    },
    {
        "id": "com.makeramen:roundedimageview",
        "name": "RoundedImageView",
        "category": "opensource-dependency",
        "prefixes": ["com/makeramen"],
        "upstream": "com.makeramen:roundedimageview",
        "licence": "Apache-2.0",
        "notes": "Circular/rounded avatars for the user and servant cards.",
    },
    {
        "id": "com.tbruyelle.rxpermissions2:rxpermissions",
        "name": "RxPermissions",
        "category": "opensource-dependency",
        "prefixes": ["com/tbruyelle"],
        "upstream": "com.tbruyelle.rxpermissions2:rxpermissions",
        "licence": "Apache-2.0",
        "notes": "Runtime permission requests as Rx streams.",
    },
    {
        "id": "com.daimajia.swipelayout",
        "name": "AndroidSwipeLayout",
        "category": "opensource-dependency",
        "prefixes": ["com/daimajia/swipe"],
        "upstream": "com.daimajia.swipelayout:library",
        "licence": "MIT",
        "notes": "Swipe layout used by the check-in and message lists.",
    },
    {
        "id": "com.jakewharton.rxbinding2:rxbinding",
        "name": "RxBinding 2",
        "category": "opensource-dependency",
        "prefixes": ["com/jakewharton/rxbinding2"],
        "upstream": "com.jakewharton.rxbinding2:rxbinding",
        "licence": "Apache-2.0",
        "notes": "View event streams; only the internal support package survives.",
    },
    {
        "id": "com.googlecode.mp4parser:isoparser",
        "name": "mp4parser (isoparser)",
        "category": "opensource-dependency",
        "prefixes": ["com/googlecode/mp4parser"],
        "upstream": "com.googlecode.mp4parser:isoparser",
        "licence": "Apache-2.0",
        "notes": "MP4 container parsing for the media player.",
    },
    {
        "id": "com.jungle.mediaplayer",
        "name": "Jungle media player (MP4/TS engine)",
        "category": "opensource-dependency",
        "prefixes": ["com/jungle/mediaplayer"],
        "upstream": None,
        "licence": "unknown, no licence file in the tree",
        "notes": "Media player widgets and an MP4/TS engine built on the same "
                 "mp4parser/AOSP media classes; the engine half was renamed into "
                 "`def/` and is attributed by supertype and string evidence.",
    },
    {
        "id": "com.alibaba:arouter-api",
        "name": "ARouter",
        "category": "opensource-dependency",
        "prefixes": ["com/alibaba/android/arouter"],
        "upstream": "com.alibaba:arouter-api",
        "licence": "Apache-2.0",
        "notes": "Route table and the generated `ARouter$$Group$$*` classes; the group "
                 "classes are generated from first-party `@Route` annotations.",
    },
    {
        "id": "com.aliyun.dpa:oss-android-sdk",
        "name": "Alibaba Cloud OSS Android SDK",
        "category": "opensource-dependency",
        "prefixes": ["com/alibaba/sdk/android"],
        "upstream": "com.aliyun.dpa:oss-android-sdk",
        "licence": "MIT (published source)",
        "notes": "Object storage client behind wallpaper, avatar and voice uploads; "
                 "signs requests with the app's own STS credentials.",
    },
    {
        "id": "com.liulishuo.filedownloader:library",
        "name": "FileDownloader",
        "category": "opensource-dependency",
        "prefixes": ["com/liulishuo/filedownloader"],
        "upstream": "com.liulishuo.filedownloader:library",
        "licence": "Apache-2.0",
        "notes": "Download engine for voice packages and wallpaper; registers two "
                 "services from the manifest.",
    },
    {
        "id": "com.umeng:umeng-common",
        "name": "Umeng common / analytics / socialize",
        "category": "proprietary-dependency",
        "prefixes": ["com/umeng"],
        "upstream": None,
        "licence": "Umeng SDK licence (closed, binary distribution)",
        "notes": "Analytics, push-token plumbing and the share SDK family; the "
                 "socialize half wraps QQ, WeChat and Weibo clients.",
    },
    {
        "id": "com.tencent.bugly:bugly",
        "name": "Tencent Bugly + Beta/Tinker hotfix",
        "category": "proprietary-dependency",
        "prefixes": ["com/tencent/bugly"],
        "upstream": None,
        "licence": "Tencent SDK licence (closed, binary distribution)",
        "notes": "Crash reporting, upgrade channel and Tinker patch application; ships "
                 "`libBugly.so` and a `BuglyFileProvider`.",
    },
    {
        "id": "com.tencent.sonic:sonic-sdk",
        "name": "Tencent Sonic (web acceleration)",
        "category": "opensource-dependency",
        "prefixes": ["com/tencent/sonic"],
        "upstream": "com.tencent.sonic:sdk",
        "licence": "Apache-2.0 (published source)",
        "notes": "WebView offline acceleration for the news and store pages.",
    },
    {
        "id": "com.tencent.mm.opensdk:wechat-sdk",
        "name": "WeChat OpenSDK",
        "category": "proprietary-dependency",
        "prefixes": ["com/tencent/mm"],
        "upstream": None,
        "licence": "WeChat OpenSDK licence (closed, binary distribution)",
        "notes": "Login, share and pay callbacks; `wxapi.WXEntryActivity` is the app's "
                 "registration point.",
    },
    {
        "id": "com.tencent.connect:qq-sdk",
        "name": "QQ Connect / Tencent OpenAPI",
        "category": "proprietary-dependency",
        "prefixes": ["com/tencent/connect", "com/tencent/tauth", "com/tencent/open"],
        "upstream": None,
        "licence": "Tencent OpenAPI licence (closed, binary distribution)",
        "notes": "QQ login and share; the app id `tencent1105785185` is baked into the "
                 "manifest's `AuthActivity` filter.",
    },
    {
        "id": "com.tencent:other",
        "name": "Tencent SDK residual",
        "category": "proprietary-dependency",
        "prefixes": ["com/tencent"],
        "upstream": None,
        "licence": "Tencent SDK licences (closed, binary distribution)",
        "notes": "Classes under `com/tencent` that belong to none of the four named "
                 "Tencent SDKs above.",
    },
    {
        "id": "com.alipay.sdk:alipaysdk",
        "name": "Alipay SDK (+ mRPC, security module)",
        "category": "proprietary-dependency",
        "prefixes": ["com/alipay"],
        "upstream": None,
        "licence": "Alipay SDK licence (closed, binary distribution)",
        "notes": "Payment channel; the security module contains its own native and "
                 "obfuscated layers.",
    },
    {
        "id": "com.pingplusplus:pingpp",
        "name": "Ping++ payment SDK",
        "category": "proprietary-dependency",
        "prefixes": ["com/pingplusplus"],
        "upstream": None,
        "licence": "Ping++ SDK licence (closed, binary distribution)",
        "notes": "Payment aggregation layer; ships `libpingpp.so` for its crypto and "
                 "owns the `WXPayEntryActivity` alias target.",
    },
    {
        "id": "com.amap.api:location",
        "name": "AMap (Gaode) location SDK",
        "category": "proprietary-dependency",
        "prefixes": ["com/amap", "com/autonavi"],
        "upstream": None,
        "licence": "AMap SDK licence (closed, binary distribution)",
        "notes": "City lookup and weather positioning; `APSService` is registered from "
                 "the manifest.",
    },
    {
        "id": "jp.live2d:cubism2",
        "name": "Live2D Cubism SDK 2",
        "category": "proprietary-dependency",
        "prefixes": ["jp/live2d"],
        "upstream": None,
        "licence": "Live2D Proprietary Software Licence",
        "notes": "The character renderer. Pure Java, no native library; the in-house "
                 "`com.mimikko.live2d` wrapper on top of it is first-party.",
    },
    {
        "id": "com.sina.weibo:sdk",
        "name": "Sina Weibo SDK",
        "category": "proprietary-dependency",
        "prefixes": ["com/sina"],
        "upstream": None,
        "licence": "Weibo SDK licence (closed, binary distribution)",
        "notes": "Login and share; ships `libweibosdkcore.so`.",
    },
]

COMPILER_GENERATED_LIBRARY = "com.android.tools.build:aapt-r"

# Markers that only a compiler emits. `lambda` is jadx's/apktool's name for the
# synthetic class of a Java 8 lambda; `-$$Lambda$` is the desugared form.
LAMBDA_SOURCE = "lambda"


def _sanitize_path(path: str) -> str:
    """Return a path that can go into a tracked JSON file.

    The index database lives outside the repository, so the absolute path of the
    local archive must not be written into a contract file (sensitive-data policy
    §14). Only the file name is kept.
    """
    if not path:
        return ""
    return os.path.basename(path.replace("\\", "/"))


def default_db_path() -> str | None:
    """Resolve the index database: environment, then the sibling local archive."""
    env = os.environ.get("MIMIKKO_CODE_INDEX")
    if env:
        return env
    archive = os.environ.get("MIMIKKO_LOCAL_ARCHIVE")
    candidates = []
    if archive:
        candidates.append(os.path.join(archive, "index", "mimikko-index.sqlite"))
    repo_root = os.path.dirname(os.path.dirname(os.path.dirname(
        os.path.abspath(__file__))))
    candidates.append(os.path.join(os.path.dirname(repo_root), "Mimikko-local",
                                   "index", "mimikko-index.sqlite"))
    for candidate in candidates:
        if os.path.isfile(candidate):
            return candidate
    return candidates[0] if candidates else None


# ---------------------------------------------------------------------------
# Model
# ---------------------------------------------------------------------------
class ClassRecord:
    """Everything the detectors need about one class, gathered once."""

    __slots__ = ("id", "descriptor", "pkg", "super", "source_file", "access",
                 "is_interface", "is_abstract", "is_synthetic", "inner_name",
                 "outer", "declaring_class", "lines", "dex_root", "smali_path",
                 "interfaces", "methods", "fields", "strings", "annotations",
                 "res_count", "out_refs", "in_refs", "simple_name", "source_stem")

    def __init__(self, row):
        for name in self.__slots__:
            setattr(self, name, None)
        self.id = row["id"]
        self.descriptor = row["descriptor"]
        self.pkg = row["pkg"] or ""
        self.super = row["super"]
        self.source_file = row["source_file"]
        self.access = row["access"]
        self.is_interface = bool(row["is_interface"])
        self.is_abstract = bool(row["is_abstract"])
        self.is_synthetic = bool(row["is_synthetic"])
        self.inner_name = row["inner_name"]
        self.outer = row["outer"]
        self.declaring_class = row["declaring_class"]
        self.lines = row["lines"]
        self.dex_root = row["dex_root"]
        self.smali_path = row["smali_path"]
        self.interfaces = []
        self.methods = 0
        self.fields = 0
        self.strings = []
        self.annotations = set()
        self.res_count = 0
        self.out_refs = set()
        self.in_refs = set()
        body = self.descriptor[1:].rstrip(";")
        self.simple_name = body.rsplit("/", 1)[-1]
        if self.source_file:
            stem = self.source_file
            for suffix in (".java", ".kt"):
                if stem.endswith(suffix):
                    stem = stem[: -len(suffix)]
                    break
            self.source_stem = stem
        else:
            self.source_stem = None


class Model:
    def __init__(self, conn: sqlite3.Connection):
        self.conn = conn
        self.classes: dict[int, ClassRecord] = {}
        self.by_descriptor: dict[str, ClassRecord] = {}
        self.source_names: dict[str, set[int]] = collections.defaultdict(set)
        self.string_lines: dict[int, list[tuple[str, int | None]]] = \
            collections.defaultdict(list)
        self.manifest_names: set[str] = set()
        self.applife_names: set[str] = set()
        self.families: dict[str, dict] = {}
        self.prefix_index: list[tuple[str, str]] = []
        self.landmark_index: dict[str, str] = {}
        self.meta: dict[str, str] = {}
        self.path_to_descriptor: dict[str, str] = {}
        self.manifest_class_ids: set[int] = set()
        self.app_strings: set[str] = set()
        self._distinctive_cache: dict[str, bool] = {}
        self.method_names: dict[int, set[str]] = collections.defaultdict(set)
        self.twin_index: dict[str, list[int]] = collections.defaultdict(list)
        self._load_library_prefixes()
        self._load_classes()
        self._load_members()
        self._load_references()
        self._load_manifest()
        self._load_derived_indexes()
        self._load_twin_index()

    def _load_derived_indexes(self) -> None:
        """Precompute the lookups the per-class detectors ask for constantly.

        Every one of these would otherwise be an O(16,160) scan inside a loop over
        16,160 classes, which is the difference between two seconds and ten minutes.
        """
        for descriptor, record in self.by_descriptor.items():
            self.path_to_descriptor[descriptor[1:].rstrip(";")] = descriptor
        for name in self.manifest_names:
            descriptor = "L" + name.replace(".", "/") + ";"
            record = self.by_descriptor.get(descriptor)
            if record is not None:
                self.manifest_class_ids.add(record.id)
        for record in self.classes.values():
            if not self.is_app_package(record.pkg):
                continue
            for value in record.strings:
                if self.is_distinctive(value):
                    self.app_strings.add(value)

    def _load_twin_index(self) -> None:
        """Index namespace-attributed library classes by simple name and source stem.

        This is what makes the reverse check possible: a library class copied into the
        app's own package loses its package name but keeps its class name, its
        `.source` file name, its superclass and most of its method names, so the
        original in the library namespace can still be found and compared.
        """
        for row in self.conn.execute("SELECT class_id, name FROM methods"):
            self.method_names[row[0]].add(row[1])
        for record in self.classes.values():
            if self.library_for_package(record.pkg) is None:
                continue
            keys = set()
            base = record.simple_name.split("$")[0]
            if len(base) >= 3 and NAME_SHAPE_RE.match(base):
                keys.add(base)
            if record.source_stem and record.source_stem not in NON_VOCABULARY_STEMS:
                keys.add(record.source_stem)
            for key in keys:
                if record.id not in self.twin_index[key]:
                    self.twin_index[key].append(record.id)

    def is_distinctive(self, value: str) -> bool:
        cached = self._distinctive_cache.get(value)
        if cached is not None:
            return cached
        verdict = (len(value) >= 8
                   and not GENERIC_STRING_RE.match(value)
                   and not PSEUDO_STRING_RE.match(value)
                   and CJK_RE.search(value) is None)
        self._distinctive_cache[value] = verdict
        return verdict

    # -- loading ------------------------------------------------------------
    def _load_library_prefixes(self) -> None:
        for lib in LIBRARIES:
            self.families[lib["id"]] = lib
            for prefix in lib["prefixes"]:
                self.prefix_index.append((prefix, lib["id"]))
            for name in lib.get("class_names", ()):
                self.landmark_index[name] = lib["id"]
        # Longest prefix wins, so `com/tencent/bugly` beats `com/tencent`.
        self.prefix_index.sort(key=lambda item: len(item[0]), reverse=True)

    def _load_classes(self) -> None:
        self.meta = {r[0]: r[1] for r in
                     self.conn.execute("SELECT key, value FROM meta")}
        for row in self.conn.execute("SELECT * FROM classes"):
            record = ClassRecord(row)
            self.classes[record.id] = record
            self.by_descriptor[record.descriptor] = record
        for row in self.conn.execute(
                "SELECT class_id, descriptor FROM interfaces"):
            record = self.classes.get(row[0])
            if record is not None:
                record.interfaces.append(row[1])

    def _load_members(self) -> None:
        for row in self.conn.execute("SELECT class_id, count(*) FROM methods "
                                     "GROUP BY class_id"):
            record = self.classes.get(row[0])
            if record is not None:
                record.methods = row[1]
        for row in self.conn.execute("SELECT class_id, count(*) FROM fields "
                                     "GROUP BY class_id"):
            record = self.classes.get(row[0])
            if record is not None:
                record.fields = row[1]
        for row in self.conn.execute("SELECT class_id, value, line FROM strings"):
            record = self.classes.get(row[0])
            if record is None:
                continue
            record.strings.append(row[1])
            self.string_lines[row[0]].append((row[1], row[2]))
        for row in self.conn.execute("SELECT owner_id, type FROM annotations "
                                     "WHERE owner_kind='class'"):
            record = self.classes.get(row[0])
            if record is not None:
                record.annotations.add(row[1])
        for row in self.conn.execute("SELECT class_id, count(*) FROM resources "
                                     "GROUP BY class_id"):
            record = self.classes.get(row[0])
            if record and row[1] > 1:  # two refs: one resource read, one index row
                record.res_count = row[1]

    def _load_references(self) -> None:
        """Fill `out_refs` (what a class references) and `in_refs` (who references it).

        Only class-to-class edges are kept: a call's owner, a type reference and a
        field's owner. Two classes in different dex roots are the normal case in this
        build, so nothing is filtered by root.
        """
        edges: dict[int, set[str]] = collections.defaultdict(set)
        for row in self.conn.execute(
                "SELECT m.class_id AS cid, k.owner AS target FROM calls k "
                "JOIN methods m ON m.id = k.method_id "
                "UNION ALL SELECT m.class_id, t.type FROM type_refs t "
                "JOIN methods m ON m.id = t.method_id "
                "UNION ALL SELECT m.class_id, f.owner FROM field_refs f "
                "JOIN methods m ON m.id = f.method_id"):
            target = row[1]
            if not target or not target.startswith("L") or not target.endswith(";"):
                continue
            edges[row[0]].add(target)
        for cid, targets in edges.items():
            record = self.classes.get(cid)
            if record is None:
                continue
            record.out_refs = targets
            for target in targets:
                other = self.by_descriptor.get(target)
                if other is not None:
                    other.in_refs.add(cid)

    def _load_manifest(self) -> None:
        for row in self.conn.execute("SELECT kind, name, detail FROM manifest_components"):
            self.manifest_names.add(row[1])
        # AppLifeModule registrations are `<meta-data android:value="AppLifeModule">`
        # entries; the index keeps only the component tags, so the registry is read
        # from the documented module list instead. Kept as a set of simple names so a
        # lookup does not depend on the (obfuscated) dex root.
        self.applife_names = {
            "Launcher3AppLife", "ServantAppLife", "DevelopAppLife",
            "LauncherSettingsAppLife", "UserAppLife", "ScheduleAppLife",
            "WeatherWidgetAppLife", "NoteAppLife", "FloatBallAppLife",
            "EyeShieldAppLife", "AppBaseLife", "DebugAppLife", "AnalyticsAppLife",
            "WebLibraryAppLife", "TaskAppLife",
        }

    # -- helpers ------------------------------------------------------------
    def library_for_package(self, pkg: str) -> str | None:
        for prefix, library_id in self.prefix_index:
            if pkg == prefix or pkg.startswith(prefix + "/"):
                return library_id
        return None

    @staticmethod
    def is_app_package(pkg: str) -> bool:
        return any(pkg == root or pkg.startswith(root + "/")
                   for root in APP_PACKAGE_PATHS)

    def resolve_applife(self, record: ClassRecord) -> bool:
        return record.simple_name.split("$")[0] in self.applife_names


APP_PACKAGE_PATHS = ("def", "com/mimikko")


# ---------------------------------------------------------------------------
# Detectors
# ---------------------------------------------------------------------------
CJK_RE = re.compile(r"[\u3400-\u4dbf\u4e00-\u9fff\uf900-\ufaff]")
# Reflection bookkeeping entries are stored as `Lowner;->name` pseudo-strings by the
# indexer; they say nothing about authorship.
PSEUDO_STRING_RE = re.compile(r"^L[^;]+;->")
GENERIC_STRING_RE = re.compile(r"^[a-zA-Z0-9_]{0,7}$")
# Names that are not class names and must never enter a name/source vocabulary.
NON_VOCABULARY_STEMS = {"lambda", "R", "BuildConfig", "BR", "package-info"}
NAME_SHAPE_RE = re.compile(r"^[A-Za-z_][A-Za-z0-9_$]*$")


class Attribution:
    """The verdict for one class plus the evidence that produced it."""

    __slots__ = ("category", "library", "confidence", "evidence", "candidate",
                 "origin")

    def __init__(self, category: str, library: str | None, confidence: str,
                 evidence: list[str], candidate: str | None = None,
                 origin: str | None = None):
        self.category = category
        self.library = library
        self.confidence = confidence
        self.evidence = evidence
        self.candidate = candidate
        # Only set for `compiler-generated`: which compiler emitted the class.
        self.origin = origin

    def as_dict(self) -> dict:
        return {
            "category": self.category,
            "library": self.library,
            "confidence": self.confidence,
            "evidence": self.evidence,
            "candidate": self.candidate,
            "origin": self.origin,
        }


class Classifier:
    """Assigns one owner to every class, in four passes.

    Pass 1  namespace: a class inside a library's own package belongs to it.
    Pass 2  vocabulary: `.source` file names, class simple names and distinctive
            string literals seen in exactly one library.
    Pass 3  structural propagation: supertypes, enclosing classes and lambdas, then
            inbound reference cohesion, repeated until nothing changes, because a
            renamed library class usually has a renamed library neighbour.
    Pass 4  first-party and generated-code markers, and the residual bucket.
    """

    MAX_ROUNDS = 12

    def __init__(self, model: Model):
        self.model = model
        self.verdicts: dict[int, Attribution] = {}
        self.library_of: dict[int, str] = {}
        self._app_marks: dict[int, list[str]] = {}
        self._source_vocab: dict[str, set[str]] = collections.defaultdict(set)
        self._name_vocab: dict[str, set[str]] = collections.defaultdict(set)
        self._string_vocab: dict[str, str] = {}
        self._string_families: dict[str, set[str]] = collections.defaultdict(set)
        # Classes moved out of the app namespace because they simulate a library file.
        self.copied: dict[int, str] = {}

    # -- pass 1 -------------------------------------------------------------
    def pass_namespace(self) -> None:
        for record in self.model.classes.values():
            library_id = self.model.library_for_package(record.pkg)
            if library_id is None:
                continue
            evidence = ["namespace: package `%s` is inside `%s`"
                        % (record.pkg, library_id)]
            if record.id in self.model.manifest_class_ids:
                # A component inside a library package is still the library's code;
                # the app merely registers it. Keep the library verdict and say so.
                evidence.append("manifest: declared as an application component")
            self.verdicts[record.id] = Attribution(
                self.model.families[library_id]["category"], library_id,
                "high", evidence)
            self._occupy(record, library_id)

    def _occupy(self, record: ClassRecord, library_id: str) -> None:
        """Record a class as library-owned and grow the vocabularies with it."""
        self.library_of[record.id] = library_id
        # `lambda`, `R` and `BuildConfig` are not class names: they would otherwise
        # match thousands of unrelated classes once a single one was attributed.
        if record.source_stem and record.source_stem not in NON_VOCABULARY_STEMS:
            self._source_vocab[record.source_stem].add(library_id)
        base_name = record.simple_name.split("$")[0]
        if base_name not in NON_VOCABULARY_STEMS and len(base_name) >= 3 \
                and NAME_SHAPE_RE.match(base_name):
            self._name_vocab[base_name].add(library_id)
        for value in record.strings:
            if not self.model.is_distinctive(value):
                continue
            families = self._string_families.setdefault(value, set())
            families.add(library_id)
            if len(families) == 1:
                self._string_vocab[value] = library_id
            else:
                self._string_vocab.pop(value, None)

    # -- app markers --------------------------------------------------------
    def app_marks(self, record: ClassRecord) -> list[str]:
        """Return the evidence that this class belongs to the application."""
        if record.id in self._app_marks:
            return self._app_marks[record.id]
        marks: list[str] = []
        descriptor_dotted = record.descriptor[1:].rstrip(";").replace("/", ".")
        if descriptor_dotted in self.model.manifest_names:
            marks.append("manifest: declared as an application component")
        if self.model.resolve_applife(record):
            marks.append("applife: registered as an AppLifeModule")
        app_symbols = sorted(
            t for t in record.out_refs
            if t.startswith("Lcom/mimikko/")
            # A reference to a sibling in the same package says nothing: inner classes
            # and package-private helpers reference each other everywhere, and counting
            # them would make every copied library file look like app code.
            and (self.model.by_descriptor.get(t) is None
                 or self.model.by_descriptor[t].pkg != record.pkg))
        if app_symbols:
            marks.append("app-symbols: references %d `com.mimikko.*` symbol(s) outside "
                         "its own package, e.g. %s"
                         % (len(app_symbols), app_symbols[0]))
        app_callers = sorted(
            cid for cid in record.in_refs
            if self.model.is_app_package(self.model.classes[cid].pkg)
            and self.model.classes[cid].pkg.startswith("com/mimikko"))
        if app_callers:
            marks.append("app-inbound: %d class(es) under `com.mimikko.*` reference "
                         "it, e.g. %s"
                         % (len(app_callers),
                            self.model.classes[app_callers[0]].descriptor))
        chinese = [v for v in record.strings if CJK_RE.search(v)]
        if chinese:
            marks.append("chinese-copy: %d Chinese string literal(s), e.g. %r"
                          % (len(chinese), chinese[0][:40]))
        if record.res_count:
            marks.append("resource-ids: %d `0x7f......` resource reference(s)"
                         % record.res_count)
        self._app_marks[record.id] = marks
        return marks

    # -- library code living under an app package name ----------------------
    def library_copy(self, record: ClassRecord) -> dict | None:
        """Compare a class against same-named classes inside library packages.

        The reverse direction of the whole analysis: a library file copied into the
        app's namespace keeps its class name, its `.source` name, its superclass and
        most of its method names, so it can be simulated against the original that is
        still sitting in the library's own package. Method *names* survive ProGuard
        because `-keep` rules for a vendored UI class keep its public API.
        """
        mine = self.model.method_names.get(record.id) or set()
        if len(mine) < 3:
            return None
        keys = []
        inner = "$" in record.simple_name
        if inner:
            # An inner class can only be matched by its full name. Matching an
            # obfuscated `Foo$a` against the outer `Foo` produces coincidences: every
            # inner of an `ErrorCode` enum "shares" `valueOf`/`values` with it.
            if len(record.simple_name) >= 3 and NAME_SHAPE_RE.match(record.simple_name):
                keys.append(record.simple_name)
        else:
            if len(record.simple_name) >= 3 and NAME_SHAPE_RE.match(record.simple_name):
                keys.append(record.simple_name)
            if record.source_stem and record.source_stem not in NON_VOCABULARY_STEMS:
                keys.append(record.source_stem)
        best = None
        for key in keys:
            for twin_id in self.model.twin_index.get(key, ()):
                if twin_id == record.id:
                    continue
                twin = self.model.classes[twin_id]
                if record.super != twin.super:
                    continue
                theirs = self.model.method_names.get(twin_id) or set()
                if len(theirs) < 3:
                    continue
                shared = len(mine & theirs)
                ratio = shared / len(theirs)
                if shared < 3 or ratio < 0.5:
                    continue
                library_id = self.model.library_for_package(twin.pkg)
                if not library_id:
                    continue
                # A family that only exists as a copy declares its landmark class
                # names; the twin resolves to that family instead of to the library
                # whose package happens to hold the original.
                library_id = self.model.landmark_index.get(
                    twin.simple_name.split("$")[0], library_id)
                if best is None or (ratio, shared) > best[0]:
                    best = ((ratio, shared), library_id, twin, shared, ratio)
        if best is None:
            return None
        _score, library_id, twin, shared, ratio = best
        confidence = "high" if ratio >= 0.7 and shared >= 5 else "medium"
        note = ("renamed-copy: `.source %s`, %d of %d method names shared with %s "
                "(`%s`), same superclass %s"
                % (record.source_file, shared,
                   len(self.model.method_names[twin.id]), twin.descriptor, twin.pkg,
                   record.super))
        return {"library": library_id, "confidence": confidence, "note": note,
                "shared": shared, "ratio": ratio}

    def pass_copied_library_in_app(self) -> None:
        """Move library files that were copied into `com.mimikko.*` back to the library.

        Runs before the residual pass so that the namespace rule never gets the last
        word inside the app's own tree. A high-confidence simulation seeds the move on
        its own; a medium one only counts once another class in the same package is
        already attributed to the same library, which is what separates a copied
        loading-renderer family from a coincidental `Utils.java`.
        """
        app_classes = [r for r in self.model.classes.values()
                       if r.pkg.startswith("com/mimikko")]
        app_classes.sort(key=lambda r: (-r.lines, r.descriptor))
        for _wave in range(8):
            moved = 0
            neighbours = {(self.model.classes[cid].pkg, library_id)
                          for cid, library_id in self.copied.items()}
            for record in app_classes:
                if record.id in self.copied:
                    continue
                existing = self.verdicts.get(record.id)
                if existing is not None and existing.category == "compiler-generated":
                    continue
                outer_id = self._outer_id(record)
                if outer_id is not None and outer_id in self.copied:
                    # An inner class carries the app's usage marks simply because the
                    # app uses the outer class; only a component declaration would
                    # contradict the copy.
                    if any(m.startswith(("manifest:", "applife:"))
                           for m in self.app_marks(record)):
                        continue
                    library_id = self.copied[outer_id]
                    self._reclassify(
                        record, library_id, "medium",
                        ["inner-of: enclosing class %s is a copied library file (`%s`)"
                         % (self.model.classes[outer_id].descriptor, library_id)])
                    moved += 1
                    continue
                copy = self.library_copy(record)
                if not copy:
                    continue
                hard = [m for m in self.app_marks(record)
                        if m.startswith(("manifest:", "applife:", "app-symbols:"))]
                corroborated = (record.pkg, copy["library"]) in neighbours
                if copy["confidence"] == "high":
                    # A high-confidence simulation (5+ shared method names, 70 %+) is
                    # decisive: a copied file that was patched for this app references
                    # app code, and a copied library Activity is still registered in
                    # the app's manifest. Neither changes who wrote the file.
                    pass
                elif hard or not corroborated:
                    continue
                self._reclassify(record, copy["library"], copy["confidence"],
                                 [copy["note"]])
                moved += 1
            if not moved:
                break

    def _reclassify(self, record: ClassRecord, library_id: str, confidence: str,
                    evidence: list[str]) -> None:
        self.verdicts[record.id] = Attribution(
            self.model.families[library_id]["category"], library_id, confidence,
            evidence, candidate=library_id)
        self.copied[record.id] = library_id

    # -- library evidence ---------------------------------------------------
    def library_evidence(self, record: ClassRecord) -> tuple[dict[str, int],
                                                             list[tuple[str, str]]]:
        """Score every library family against one unattributed class."""
        scores: dict[str, int] = collections.Counter()
        hits: list[tuple[str, str]] = []

        def bump(library_id: str | None, weight: int, note: str) -> None:
            if not library_id or library_id not in self.model.families:
                return
            scores[library_id] += weight
            hits.append((library_id, note))

        # 1. supertypes. A parent that is itself a renamed class already attributed to
        # a library proves the chain continued inside the library's own code. A parent
        # that still sits in the library's *named* package proves much less: every app
        # that integrates a library subclasses one of its classes, so that is a hint,
        # not a verdict.
        for parent in [record.super] + record.interfaces:
            if not parent:
                continue
            other = self.model.by_descriptor.get(parent)
            if other is None:
                continue
            library_id = self.library_of.get(other.id)
            if not library_id:
                continue
            if other.pkg == "def":
                bump(library_id, 4,
                     "supertype-chain: extends/implements %s, a renamed class already "
                     "attributed to %s" % (parent, library_id))
            else:
                bump(library_id, 2,
                     "supertype-hint: extends/implements %s from the library's own "
                     "package (`%s`), which any integrating app also does"
                     % (parent, other.pkg))

        # 2. `.source` file name known from exactly one library
        if record.source_stem:
            owners = self._source_vocab.get(record.source_stem) or set()
            if len(owners) == 1:
                bump(next(iter(owners)), 4,
                     "source-vocab: `.source %s` is a source file name of exactly one "
                     "library" % record.source_file)

        # 2b. a copy of a library class under a different package name: structural
        # simulation, the only detector that also works in the other direction.
        copy = self.library_copy(record)
        if copy:
            bump(copy["library"], 4 if copy["confidence"] == "high" else 3,
                 copy["note"])

        # 3. simple class name known from exactly one library. Obfuscated short names
        # (`a`, `bc`) and lambda stems (`-$$Lambda$...`) are not names, so they are
        # excluded rather than allowed to collide. Deliberately *not* keyed on the
        # `.source` name: attributing a class feeds this vocabulary, so a name like
        # `Cache` or `Utils` would let the first family that claimed it pull in every
        # other class of that name. The `.source` name is used as a veto instead, in
        # `pass_finalise`, where a wrong match can only withhold a claim.
        base_name = record.simple_name.split("$")[0]
        if len(base_name) >= 3 and NAME_SHAPE_RE.match(base_name):
            owners = self._name_vocab.get(base_name) or set()
            if len(owners) == 1:
                bump(next(iter(owners)), 3,
                     "name-vocab: simple name `%s` exists in exactly one library"
                     % base_name)

        # 4. distinctive string literals
        matched = 0
        for value, line in self.model.string_lines.get(record.id, ()):
            if value in self.model.app_strings or not self.model.is_distinctive(value):
                continue
            library_id = self._string_vocab.get(value)
            if not library_id:
                continue
            bump(library_id, 1,
                 "string-print: %r @%s%s occurs only in %s"
                 % (value[:48], record.smali_path,
                    ":line %d" % line if line else "", library_id))
            matched += 1
            if matched >= 4:
                break

        # 5. inbound reference cohesion: library classes reference it, app classes do
        # not. A single inbound edge is weak; several from one family is decisive.
        inbound: dict[str, list[int]] = collections.defaultdict(list)
        for cid in record.in_refs:
            other = self.model.classes[cid]
            library_id = self.library_of.get(cid)
            if library_id and not self.model.is_app_package(other.pkg):
                inbound[library_id].append(cid)
        for library_id, cids in inbound.items():
            if len(cids) >= 2:
                bump(library_id, 3,
                     "inbound-cohesion: %d class(es) of %s reference it, e.g. %s"
                     % (len(cids), library_id,
                        self.model.classes[cids[0]].descriptor))
            else:
                bump(library_id, 1,
                     "inbound-cohesion: 1 class of %s references it (%s)"
                     % (library_id, self.model.classes[cids[0]].descriptor))
        return dict(scores), hits

    # -- pass 2 + 3 ---------------------------------------------------------
    def pass_vocabulary_and_propagation(self) -> None:
        for _round in range(self.MAX_ROUNDS):
            changed = 0
            # Only `def/` is re-examined. `com.mimikko.*` is the app's own readable
            # feature tree: a class there is first-party by construction, however many
            # library classes it extends.
            pending = [r for r in self.model.classes.values()
                       if r.id not in self.library_of and r.pkg == "def"]
            for record in pending:
                marks = self.app_marks(record)
                scores, hits = self.library_evidence(record)
                if not scores:
                    continue
                library_id, score = sorted(
                    scores.items(), key=lambda item: (-item[1], item[0]))[0]
                detail = [note for (lib, note) in hits if lib == library_id]
                strong = [note for note in detail
                          if not note.startswith("supertype-hint")]
                # A class the app's own code references, or that carries in-app copy,
                # is app code that happens to use a library. The library evidence has
                # to clear a higher bar before such a class changes owner.
                hard_marks = [m for m in marks
                              if m.startswith(("manifest:", "applife:", "app-symbols:"))]
                threshold = 6 if hard_marks else (4 if marks else 3)
                if score < threshold or (not strong and score < 6):
                    continue
                confidence = "high" if len(strong) >= 2 or score >= 6 else "medium"
                self.verdicts[record.id] = Attribution(
                    self.model.families[library_id]["category"], library_id,
                    confidence, detail, candidate=library_id)
                self._occupy(record, library_id)
                changed += 1
            # Inner classes and lambdas inherit the owner of their enclosing class.
            changed += self._propagate_enclosure()
            if not changed:
                break

    def _propagate_enclosure(self) -> int:
        changed = 0
        for record in self.model.classes.values():
            if record.id in self.library_of or record.pkg != "def":
                continue
            outer_id = self._outer_id(record)
            if outer_id is None:
                continue
            library_id = self.library_of.get(outer_id)
            if not library_id:
                continue
            if self.app_marks(record):
                continue
            outer = self.model.classes[outer_id]
            self.verdicts[record.id] = Attribution(
                self.model.families[library_id]["category"], library_id, "medium",
                ["inner-of: enclosing class %s is attributed to %s"
                 % (outer.descriptor, library_id)], candidate=library_id)
            self._occupy(record, library_id)
            changed += 1
        return changed

    def _outer_id(self, record: ClassRecord) -> int | None:
        """Resolve the enclosing class of an inner class or a desugared lambda."""
        candidates = []
        if record.outer:
            candidates.append(record.outer)
        if "$" in record.descriptor:
            candidates.append("L" + record.descriptor[1:-1].rsplit("$", 1)[0] + ";")
        match = re.match(r"^L(?:.*/)?-\$\$Lambda\$([A-Za-z0-9_$]+?)\$", record.descriptor)
        if match:
            # A desugared lambda is emitted into the same package as the class that
            # wrote it, so the stem resolves directly through the path index.
            stem = match.group(1)
            resolved = self.model.path_to_descriptor.get(record.pkg + "/" + stem)
            if resolved:
                candidates.append(resolved)
        for candidate in candidates:
            other = self.model.by_descriptor.get(candidate)
            if other is not None and other.id != record.id:
                return other.id
        return None

    # -- pass 4 -------------------------------------------------------------
    def pass_finalise(self) -> None:
        by_descriptor = self.model.by_descriptor
        for record in self.model.classes.values():
            if record.id in self.verdicts:
                continue
            # Generated code is not authorship. It only gets its own category when no
            # library owns the class; inside a library package the library verdict
            # already stands.
            if self._is_generated(record):
                self.verdicts[record.id] = Attribution(
                    "compiler-generated", None, "high",
                    ["generated: %s" % self._generated_reason(record)],
                    origin=self._generated_origin(record))
                continue
            if record.pkg.startswith("com/mimikko"):
                # The readable feature tree. Nothing here was ever obfuscated, and the
                # manifest registers it as the application's own components.
                self.verdicts[record.id] = Attribution(
                    "first-party", None, "high",
                    ["namespace: package `%s` is the app's own feature tree"
                     % record.pkg])
                continue
            marks = self.app_marks(record)
            hard = [m for m in marks
                    if m.startswith(("manifest:", "applife:", "app-symbols:"))]
            soft = [m for m in marks if m not in hard]
            scores, _hits = self.library_evidence(record)
            candidate = None
            if scores:
                candidate = sorted(scores.items(), key=lambda i: (-i[1], i[0]))[0][0]
            # One weak mark means the app merely touches the class, which is exactly
            # what an app does with library code; two independent weak marks, or any
            # hard mark, put the class in the app's own tree. A single weak mark with
            # no library hypothesis at all is still app code: nothing else competes.
            # One weak mark on a class whose name is a library class name is not app
            # authorship: `def/ga` is `ARouter.java`, `def/bft` is Bugly's
            # `UpgradeListener.java`, and both are only "used by the app". Leave them
            # undetermined with the library as the candidate instead of claiming them.
            name_owner = None
            base_name = record.simple_name.split("$")[0]
            for key, vocab in ((record.source_stem, self._name_vocab),
                               (base_name, self._name_vocab),
                               (record.source_stem, self._source_vocab)):
                owners = (vocab.get(key) or set()) if key else set()
                if len(owners) == 1:
                    name_owner = next(iter(owners))
                    break
            if not hard and len(soft) == 1 and name_owner:
                self.verdicts[record.id] = Attribution(
                    "undetermined", None, "low",
                    ["weak app evidence only (%s) while the class name resolves to "
                     "exactly one library (`%s`): `%s`"
                     % (", ".join(m.split(":")[0] for m in soft) or "none",
                        name_owner, record.source_file or record.descriptor)],
                    candidate=name_owner)
                continue
            if hard or len(soft) >= 2:
                self.verdicts[record.id] = Attribution(
                    "first-party", None, "high" if hard else "medium", hard + soft)
                continue
            if marks and candidate is None and any(
                    m.startswith(("chinese-copy:", "app-inbound:")) for m in soft):
                # A `resource-ids` mark alone is not enough: MP4 box type constants and
                # other 32-bit code words land in the `0x7f......` resource namespace by
                # accident, so that mark only counts as support.
                self.verdicts[record.id] = Attribution(
                    "first-party", None, "medium", soft)
                continue
            # Nothing decided it. Keep the strongest library hypothesis, if any, as an
            # explicit candidate rather than as a verdict.
            self.verdicts[record.id] = Attribution(
                "undetermined", None, "low",
                ["no decisive marker: package `%s`, source `%s`"
                 % (record.pkg or "(default)", record.source_file or "(none)")],
                candidate=candidate)
        # A `def/` class carrying a hard app marker cannot be library internals even if
        # propagation borrowed it: a manifest component or a class the app's own code
        # names is the app's. Library-namespace classes are never re-examined here -
        # the namespace verdict stands.
        for record in self.model.classes.values():
            verdict = self.verdicts[record.id]
            if verdict.category in ("first-party", "compiler-generated", "undetermined"):
                continue
            if record.pkg != "def":
                continue
            marks = self.app_marks(record)
            hard = [m for m in marks if m.startswith(("manifest:", "applife:"))]
            if hard:
                self.verdicts[record.id] = Attribution(
                    "first-party", None, "high", hard + verdict.evidence[:1])

    @staticmethod
    def _is_generated(record: ClassRecord) -> bool:
        if record.source_stem == LAMBDA_SOURCE:
            return True
        if "-$$Lambda$" in record.descriptor:
            return True
        if record.source_stem in ("R", "BuildConfig", "BR"):
            return True
        if record.simple_name.endswith("$WhenMappings"):
            return True
        if record.is_synthetic and record.methods == 0 and record.fields == 0:
            return True
        return False

    @staticmethod
    def _generated_reason(record: ClassRecord) -> str:
        if record.source_stem == LAMBDA_SOURCE or "-$$Lambda$" in record.descriptor:
            return "lambda body emitted by the compiler, `.source` is `lambda`"
        if record.source_stem in ("R", "BuildConfig", "BR"):
            return "`%s.java` emitted by the build tools" % record.source_stem
        if record.simple_name.endswith("$WhenMappings"):
            return "Kotlin `when` mapping table"
        return "synthetic class with no members"

    @staticmethod
    def _generated_origin(record: ClassRecord) -> str:
        """Which compiler produced a generated class, in the document's vocabulary."""
        if record.source_stem == LAMBDA_SOURCE or "-$$Lambda$" in record.descriptor:
            return "java8-desugaring"
        if record.source_stem == "R":
            return "aapt-resource-table"
        if record.source_stem == "BuildConfig":
            return "gradle-build-config"
        if record.source_stem == "BR":
            return "databinding-br"
        if record.simple_name.endswith("$WhenMappings"):
            return "kotlin-when-mapping"
        return "synthetic"


# ---------------------------------------------------------------------------
# Aggregation
# ---------------------------------------------------------------------------
def build_classifier(conn: sqlite3.Connection) -> tuple[Model, Classifier]:
    model = Model(conn)
    classifier = Classifier(model)
    classifier.pass_namespace()
    classifier.pass_vocabulary_and_propagation()
    # The reverse check has to run before the residual pass, which is the pass that
    # would otherwise hand every `com.mimikko.*` class to `first-party` by namespace.
    classifier.pass_copied_library_in_app()
    classifier.pass_finalise()
    return model, classifier


def aggregate(model: Model, classifier: Classifier) -> dict:
    """Fold the per-class verdicts into per-library and per-category totals."""
    per_library: dict[str, dict] = {}
    for library_id in model.families:
        per_library[library_id] = {
            "classes": 0, "methods": 0, "fields": 0, "confidence": collections.Counter(),
        }
    totals = {category: {"classes": 0, "methods": 0, "fields": 0}
              for category in CATEGORIES}
    for record in model.classes.values():
        verdict = classifier.verdicts[record.id]
        totals[verdict.category]["classes"] += 1
        totals[verdict.category]["methods"] += record.methods
        totals[verdict.category]["fields"] += record.fields
        if verdict.library:
            entry = per_library[verdict.library]
            entry["classes"] += 1
            entry["methods"] += record.methods
            entry["fields"] += record.fields
            entry["confidence"][verdict.confidence] += 1
    return {"per_library": per_library, "totals": totals}


# ---------------------------------------------------------------------------
# Version discovery
# ---------------------------------------------------------------------------
# Probes for version literals that survive in the code rather than in a BuildConfig
# field. Each probe names the class, the literal shape and where the value was read,
# so the claim can be re-checked with `code-index.py strings --class-filter`.
STRING_VERSION_PROBES = [
    {
        "library": "com.squareup.okhttp3:okhttp",
        "descriptor": "Lokhttp3/internal/Version;",
        "regex": r"^okhttp/(\d+\.\d+\.\d+)$",
        "note": "User-Agent literal in `okhttp3/internal/Version`",
    },
    {
        "library": "jp.live2d:cubism2",
        "descriptor": "Ljp/live2d/Live2D;",
        "regex": r"^(\d+\.\d+\.\d+)$",
        "note": "`Live2D.dLt` version constant",
    },
    {
        "library": "com.alipay.sdk:alipaysdk",
        "descriptor": "Lcom/alipay/sdk/app/PayTask;",
        "regex": r"^(\d+\.\d+\.\d+)$",
        "note": "`PayTask.getVersion()` return literal",
    },
    {
        "library": "com.amap.api:location",
        "descriptor": "Lcom/amap/api/location/a;",
        "regex": r"^(\d+\.\d+\.\d+)$",
        "note": "AMap location `getVersion()` literal",
    },
    {
        "library": "com.pingplusplus:pingpp",
        "descriptor": "Lcom/pingplusplus/android/PingppDataCollection;",
        "regex": r"^(\d+\.\d+\.\d+)$",
        "note": "`PingppDataCollection` sdkVersion literal",
    },
    {
        "library": "com.tencent.bugly:bugly",
        "descriptor": "Lcom/tencent/bugly/crashreport/common/info/a;",
        "regex": r"^(\d+\.\d+\.\d+)$",
        "note": "crash-report SDK version literal",
    },
    {
        "library": "com.tencent.bugly:bugly",
        "descriptor": "Lcom/tencent/bugly/beta/Beta;",
        "regex": r"^(\d+\.\d+\.\d+)$",
        "note": "Beta/upgrade SDK version literal",
    },
    {
        "library": "com.umeng:umeng-common",
        "descriptor": "Lcom/umeng/socialize/net/base/SocializeRequest;",
        "regex": r"^(\d+\.\d+\.\d+)$",
        "note": "Umeng socialize SDK version sent in the request header",
    },
    {
        "library": "com.tencent.connect:qq-sdk",
        "descriptor": "Lcom/tencent/tauth/AuthActivity;",
        "regex": r"^(\d+\.\d+\.\d+)$",
        "note": "Tencent OpenAPI version literal",
    },
]


def discover_versions(model: Model) -> dict[str, dict]:
    """Return {library: {"version", "evidence", "confidence", "additional"}}.

    Two sources, both inside the code: a BuildConfig-shaped class (fields
    `VERSION_NAME` + `BUILD_TYPE`) sitting inside the library's own package, and the
    literal probes below. A library with neither gets `version: None`, which the
    documents must render as "no version constant survives" rather than guess.

    A BuildConfig carries the version its Gradle module declared. For a library that
    was vendored as source that is whatever the vendorer set, so `1.0` is recorded as
    `medium` - it is a real field value, but it is not evidence of a release number.
    """
    observations: dict[str, list[dict]] = collections.defaultdict(list)
    # 1. BuildConfig-shaped holders, including ProGuard-renamed ones (`glide/a`).
    for record in model.classes.values():
        if not {"VERSION_NAME", "BUILD_TYPE"} <= self_field_names(model, record.id):
            continue
        library_id = model.library_for_package(record.pkg)
        if library_id is None:
            continue
        if not model.families[library_id].get("build_config_version", True):
            continue
        value = field_initial(model, record.id, "VERSION_NAME")
        if not value:
            continue
        value = value.strip().strip('"')
        if not value:
            continue
        observations[library_id].append({
            "version": value,
            "evidence": "`VERSION_NAME` field of the BuildConfig-shaped class %s "
                        "(`%s`)" % (record.descriptor, record.smali_path),
            "confidence": "medium" if value in ("1.0", "1.0.0") else "high",
        })
    # 2. Literal probes for libraries whose version only survives as a string.
    for probe in STRING_VERSION_PROBES:
        record = model.by_descriptor.get(probe["descriptor"])
        if record is None:
            continue
        pattern = re.compile(probe["regex"])
        for value, line in model.string_lines.get(record.id, ()):
            match = pattern.match(value)
            if not match:
                continue
            observations[probe["library"]].append({
                "version": match.group(1),
                "evidence": "%s: %r @%s%s"
                            % (probe["note"], value, record.smali_path,
                               ":line %d" % line if line else " (line unknown)"),
                "confidence": "high",
            })
            break
    versions: dict[str, dict] = {}
    for library_id, entries in observations.items():
        primary = entries[0]
        versions[library_id] = {
            "version": primary["version"],
            "evidence": primary["evidence"],
            "confidence": primary["confidence"],
            "additional": [entry for entry in entries[1:]
                           if entry["version"] != primary["version"]],
        }
    return versions


def self_field_names(model: Model, class_id: int) -> set[str]:
    rows = model.conn.execute("SELECT name FROM fields WHERE class_id=?",
                              (class_id,)).fetchall()
    return {row[0] for row in rows}


def field_initial(model: Model, class_id: int, name: str) -> str | None:
    row = model.conn.execute(
        "SELECT initial FROM fields WHERE class_id=? AND name=?",
        (class_id, name)).fetchone()
    return row[0] if row else None


# ---------------------------------------------------------------------------
# Report / export
# ---------------------------------------------------------------------------
def library_rows(model: Model, classifier: Classifier,
                 aggregated: dict, versions: dict) -> list[dict]:
    rows = []
    for library_id, stats in aggregated["per_library"].items():
        if stats["classes"] == 0:
            continue
        family = model.families[library_id]
        version = versions.get(library_id)
        rows.append({
            "id": library_id,
            "name": family["name"],
            "category": family["category"],
            "package_prefixes": family["prefixes"],
            "classes": stats["classes"],
            "methods": stats["methods"],
            "fields": stats["fields"],
            "confidence": dict(stats["confidence"]),
            "version": version["version"] if version else None,
            "version_evidence": version["evidence"] if version else None,
            "version_confidence": version["confidence"] if version else None,
            "additional_versions": [
                {"version": extra["version"], "evidence": extra["evidence"]}
                for extra in (version["additional"] if version else [])
            ],
            "upstream_coordinate": family["upstream"],
            "licence": family["licence"],
            "version_note": family.get("version_note"),
            "notes": family["notes"],
        })
    rows.sort(key=lambda row: (-row["classes"], row["id"]))
    return rows


def module_rows(model: Model, classifier: Classifier) -> list[dict]:
    """Business-code breakdown by `com.mimikko.*` / `def` block."""
    grouped: dict[str, dict] = collections.defaultdict(
        lambda: {"classes": 0, "methods": 0, "fields": 0})
    for record in model.classes.values():
        verdict = classifier.verdicts[record.id]
        if verdict.category != "first-party":
            continue
        if record.pkg == "def":
            key = "def (obfuscated core)"
        elif record.pkg.startswith("com/mimikko/"):
            parts = record.pkg.split("/")
            key = "com/mimikko/" + parts[2] if len(parts) > 2 else "com/mimikko (root)"
        else:
            key = record.pkg or "(default)"
        grouped[key]["classes"] += 1
        grouped[key]["methods"] += record.methods
        grouped[key]["fields"] += record.fields
    rows = [{"block": key, **value} for key, value in grouped.items()]
    rows.sort(key=lambda row: (-row["classes"], row["block"]))
    return rows


def build_payload(model: Model, classifier: Classifier, db_path: str) -> dict:
    aggregated = aggregate(model, classifier)
    versions = discover_versions(model)
    libraries = library_rows(model, classifier, aggregated, versions)
    modules = module_rows(model, classifier)
    undetermined = [r for r in model.classes.values()
                    if classifier.verdicts[r.id].category == "undetermined"]
    candidates = collections.Counter()
    for record in undetermined:
        candidate = classifier.verdicts[record.id].candidate
        if candidate:
            candidates[candidate] += 1
    totals = aggregated["totals"]
    origin = collections.Counter()
    for record in model.classes.values():
        verdict = classifier.verdicts[record.id]
        if verdict.category == "compiler-generated":
            origin[verdict.origin or "unclassified"] += 1
    # The reverse check moves library files out of the app's namespace; keep the size
    # of that move visible instead of letting it disappear into a total.
    reverse_by_library = collections.Counter(classifier.copied.values())
    reverse_by_package = collections.Counter(
        model.classes[cid].pkg for cid in classifier.copied)
    return {
        "schema_version": SCHEMA_VERSION,
        "generated_by": "tools/analysis/dependency-id.py export",
        "method": "per-class multi-detector attribution over the code index; see "
                  "data/contracts/dependencies.md",
        "index": {
            "database": _sanitize_path(db_path),
            "source_tree": model.meta.get("source_tree", ""),
            "schema_version": model.meta.get("schema_version", ""),
            "files_indexed": int(model.meta.get("files_indexed", 0) or 0),
            "classes": len(model.classes),
        },
        "totals": {
            "classes": sum(t["classes"] for t in totals.values()),
            "methods": sum(t["methods"] for t in totals.values()),
            "fields": sum(t["fields"] for t in totals.values()),
            "by_category": totals,
        },
        "dependencies": libraries,
        "reverse_check": {
            "classes_moved_from_app_namespace": len(classifier.copied),
            "by_library": dict(reverse_by_library.most_common()),
            "by_package": dict(reverse_by_package.most_common()),
            "method": "each class is simulated against same-named classes that are "
                      "still inside a library package: shared method names plus the "
                      "same superclass; see data/contracts/dependencies.md §3",
        },
        "generated_code": {
            "classes": totals["compiler-generated"]["classes"],
            "methods": totals["compiler-generated"]["methods"],
            "fields": totals["compiler-generated"]["fields"],
            "by_origin": dict(origin.most_common()),
        },
        "first_party": {
            "classes": totals["first-party"]["classes"],
            "methods": totals["first-party"]["methods"],
            "fields": totals["first-party"]["fields"],
            "blocks": modules,
        },
        "undetermined": {
            "classes": len(undetermined),
            "methods": totals["undetermined"]["methods"],
            "fields": totals["undetermined"]["fields"],
            "library_candidates": dict(candidates.most_common()),
        },
    }


def cmd_report(args) -> int:
    conn = open_db(args.db)
    model, classifier = build_classifier(conn)
    payload = build_payload(model, classifier, args.db)
    if args.json:
        print(json.dumps(payload, indent=2, sort_keys=True))
        return 0
    total = payload["totals"]
    print("classes=%d methods=%d fields=%d (index %s, tree %s)"
          % (total["classes"], total["methods"], total["fields"],
             payload["index"]["database"], payload["index"]["source_tree"]))
    print()
    print("%-24s %7s %8s %8s" % ("category", "classes", "methods", "fields"))
    for category in CATEGORIES:
        entry = total["by_category"][category]
        print("%-24s %7d %8d %8d"
              % (category, entry["classes"], entry["methods"], entry["fields"]))
    print()
    print("%-46s %7s %6s %-10s %s"
          % ("library", "classes", "conf", "version", "upstream coordinate"))
    for row in payload["dependencies"][: args.top]:
        print("%-46s %7d %6s %-10s %s"
              % (row["id"], row["classes"],
                 row["confidence"].get("high", 0),
                 row["version"] or "-",
                 (row["upstream_coordinate"] or "(not a Gradle dependency)")[:46]))
    if len(payload["dependencies"]) > args.top:
        print("(%d more libraries; raise --top or filter with the dependencies JSON)"
              % (len(payload["dependencies"]) - args.top))
    print()
    print("first-party blocks:")
    for row in payload["first_party"]["blocks"][: args.top]:
        print("  %-46s %6d classes %7d methods" %
              (row["block"], row["classes"], row["methods"]))
    print()
    undetermined = payload["undetermined"]
    print("undetermined: %d classes, %d methods, %d fields"
          % (undetermined["classes"], undetermined["methods"], undetermined["fields"]))
    for library_id, count in list(undetermined["library_candidates"].items())[:8]:
        print("  candidate %-40s %5d" % (library_id, count))
    conn.close()
    return 0


def cmd_library(args) -> int:
    conn = open_db(args.db)
    model, classifier = build_classifier(conn)
    if args.library not in model.families:
        print("error: unknown library %r; run `report` to list the identifiers"
              % args.library, file=sys.stderr)
        conn.close()
        return 2
    versions = discover_versions(model)
    members = [r for r in model.classes.values()
               if classifier.verdicts[r.id].library == args.library]
    members.sort(key=lambda r: (-r.lines, r.descriptor))
    evidence_kind = collections.Counter()
    for record in members:
        for line in classifier.verdicts[record.id].evidence:
            evidence_kind[line.split(":", 1)[0]] += 1
    family = model.families[args.library]
    version = versions.get(args.library)
    if args.json:
        print(json.dumps({
            "id": args.library,
            "name": family["name"],
            "category": family["category"],
            "classes": len(members),
            "version": version,
            "evidence_kinds": dict(evidence_kind),
            "sample": [{"descriptor": r.descriptor, "smali_path": r.smali_path,
                        "lines": r.lines,
                        "verdict": classifier.verdicts[r.id].as_dict()}
                       for r in members[: args.limit]],
        }, indent=2, sort_keys=True))
        conn.close()
        return 0
    print("%s  (%s)" % (args.library, family["name"]))
    print("  category=%s  classes=%d" % (family["category"], len(members)))
    print("  version=%s  evidence=%s"
          % (version["version"] if version else "(no version constant survives)",
             version["evidence"] if version else "-"))
    print("  upstream=%s  licence=%s"
          % (family["upstream"] or "(not a Gradle dependency)", family["licence"]))
    print("  evidence: " + ", ".join("%s=%d" % item
                                     for item in sorted(evidence_kind.items())))
    print()
    for record in members[: args.limit]:
        verdict = classifier.verdicts[record.id]
        print("  %-58s %5d lines  %-7s %s"
              % (record.descriptor, record.lines, verdict.confidence,
                 verdict.evidence[0][:110] if verdict.evidence else ""))
    if len(members) > args.limit:
        print("  (%d more; raise --limit)" % (len(members) - args.limit))
    conn.close()
    return 0


def cmd_classes(args) -> int:
    conn = open_db(args.db)
    model, classifier = build_classifier(conn)
    rows = []
    for record in model.classes.values():
        verdict = classifier.verdicts[record.id]
        if args.category and verdict.category != args.category:
            continue
        if args.library and verdict.library != args.library:
            continue
        if args.confidence and verdict.confidence != args.confidence:
            continue
        rows.append((record, verdict))
    rows.sort(key=lambda item: item[0].descriptor)
    if args.json:
        print(json.dumps([
            {"descriptor": record.descriptor,
             "package": record.pkg,
             "smali_path": record.smali_path,
             "source_file": record.source_file,
             "lines": record.lines,
             "methods": record.methods,
             "fields": record.fields,
             "verdict": verdict.as_dict()}
            for record, verdict in rows[: args.limit]
        ], indent=2, sort_keys=True))
        conn.close()
        return 0
    print("%d class(es)" % len(rows))
    for record, verdict in rows[: args.limit]:
        print("%-56s %-24s %-9s %s"
              % (record.descriptor, verdict.category, verdict.confidence,
                 (verdict.library or "")))
        if args.evidence:
            for line in verdict.evidence:
                print("    - " + line)
    if len(rows) > args.limit:
        print("(%d more; raise --limit)" % (len(rows) - args.limit))
    conn.close()
    return 0


def cmd_sample(args) -> int:
    """Print a reproducible random sample of one category for manual adjudication.

    The `undetermined` bucket cannot be measured without looking at classes, and a
    claim about it has to be repeatable: the seed is an argument and it is echoed
    back, so the same sample can be drawn again by anyone.
    """
    import random
    conn = open_db(args.db)
    model, classifier = build_classifier(conn)
    rows = [r for r in model.classes.values()
            if classifier.verdicts[r.id].category == args.category]
    rows.sort(key=lambda r: r.descriptor)
    random.Random(args.seed).shuffle(rows)
    print("category=%s population=%d seed=%s shown=%d"
          % (args.category, len(rows), args.seed, min(len(rows), args.limit)))
    for record in rows[: args.limit]:
        verdict = classifier.verdicts[record.id]
        print("%-52s source=%-42s super=%-46s candidate=%s"
              % (record.descriptor, record.source_file,
                 record.super or "-", verdict.candidate or "-"))
    conn.close()
    return 0


def cmd_export(args) -> int:
    conn = open_db(args.db)
    model, classifier = build_classifier(conn)
    payload = build_payload(model, classifier, args.db)
    out = args.out
    if not os.path.isabs(out):
        repo_root = os.path.dirname(os.path.dirname(os.path.dirname(
            os.path.abspath(__file__))))
        out = os.path.join(repo_root, out)
    parent = os.path.dirname(os.path.abspath(out))
    if parent and not os.path.isdir(parent):
        os.makedirs(parent, exist_ok=True)
    text = json.dumps(payload, indent=2, sort_keys=True) + "\n"
    with open(out, "w", encoding="utf-8", newline="\n") as handle:
        handle.write(text)
    print("wrote %s (%d libraries, %d classes, %d bytes)"
          % (out, len(payload["dependencies"]), payload["totals"]["classes"],
             len(text.encode("utf-8"))))
    conn.close()
    return 0


def cmd_verify(args) -> int:
    """Recompute the payload and compare it with the stored contract file."""
    path = args.data
    if not os.path.isabs(path):
        repo_root = os.path.dirname(os.path.dirname(os.path.dirname(
            os.path.abspath(__file__))))
        path = os.path.join(repo_root, path)
    try:
        with open(path, "r", encoding="utf-8") as handle:
            stored = json.load(handle)
    except OSError:
        print("error: cannot read %s" % path, file=sys.stderr)
        return 2
    except json.JSONDecodeError as exc:
        print("error: %s is not valid JSON: %s" % (path, exc), file=sys.stderr)
        return 2
    conn = open_db(args.db)
    model, classifier = build_classifier(conn)
    fresh = build_payload(model, classifier, args.db)
    conn.close()
    problems = []
    for key in ("totals", "first_party", "generated_code", "reverse_check",
                "undetermined", "dependencies", "index"):
        if stored.get(key) != fresh.get(key):
            problems.append(key)
    if problems:
        print("FAIL: %d section(s) differ from the stored contract: %s"
              % (len(problems), ", ".join(problems)))
        for key in problems:
            if isinstance(stored.get(key), dict) and isinstance(fresh.get(key), dict):
                differing = sorted(
                    k for k in set(stored[key]) | set(fresh[key])
                    if stored[key].get(k) != fresh[key].get(k))
                print("  %s: differs in %s" % (key, ", ".join(differing[:10])))
        return 1
    print("PASS: %d libraries and %d class verdicts reproduce exactly"
          % (len(fresh["dependencies"]), fresh["totals"]["classes"]))
    return 0


# ---------------------------------------------------------------------------
# CLI
# ---------------------------------------------------------------------------
def open_db(path: str | None) -> sqlite3.Connection:
    if not path:
        print("error: no index database; pass --db or set MIMIKKO_CODE_INDEX",
              file=sys.stderr)
        raise SystemExit(2)
    if not os.path.isfile(path):
        print("error: index database not found: %s\n"
              "       build it with: python tools/analysis/code-index.py build "
              "archived/decoded -o <path>" % path, file=sys.stderr)
        raise SystemExit(2)
    conn = sqlite3.connect(path)
    conn.row_factory = sqlite3.Row
    try:
        conn.execute("SELECT count(*) FROM classes").fetchone()
    except sqlite3.DatabaseError:
        print("error: %s is not a code index database" % path, file=sys.stderr)
        raise SystemExit(2)
    return conn


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        prog="dependency-id.py",
        description="Attribute every class in the archived smali tree to its owner "
                    "(first-party, open-source library, vendor SDK, generated code) "
                    "using the code index instead of the package name.",
        epilog="Reads the SQLite index built by tools/analysis/code-index.py. "
               "Writes nothing except `export`. See tools/README.md for the "
               "inventory row and data/contracts/dependencies.md for the schema.")
    common = argparse.ArgumentParser(add_help=False)
    common.add_argument("--db", default=None,
                        help="index database; defaults to $MIMIKKO_CODE_INDEX, then "
                             "$MIMIKKO_LOCAL_ARCHIVE/index/mimikko-index.sqlite")
    sub = parser.add_subparsers(dest="command", required=True)

    p = sub.add_parser("report", parents=[common],
                       help="per-category and per-library counts")
    p.add_argument("--json", action="store_true", help="machine-readable payload")
    p.add_argument("--top", type=int, default=20,
                   help="rows per table in the text output (default 20)")
    p.set_defaults(func=cmd_report)

    p = sub.add_parser("library", parents=[common], help="one library in detail")
    p.add_argument("library", help="library id, e.g. com.github.bumptech.glide:glide")
    p.add_argument("--limit", type=int, default=15, help="classes to list (default 15)")
    p.add_argument("--json", action="store_true")
    p.set_defaults(func=cmd_library)

    p = sub.add_parser("classes", parents=[common],
                       help="per-class verdicts, filterable")
    p.add_argument("--category", default=None, choices=list(CATEGORIES))
    p.add_argument("--library", default=None, help="library id")
    p.add_argument("--confidence", default=None,
                   choices=list(CONFIDENCE_ORDER))
    p.add_argument("--limit", type=int, default=40)
    p.add_argument("--evidence", action="store_true",
                   help="print the evidence lines under each class")
    p.add_argument("--json", action="store_true")
    p.set_defaults(func=cmd_classes)

    p = sub.add_parser("sample", parents=[common],
                       help="reproducible random sample of one category")
    p.add_argument("--category", default="undetermined", choices=list(CATEGORIES))
    p.add_argument("--seed", default="mimikko", help="random seed (default mimikko)")
    p.add_argument("--limit", type=int, default=40)
    p.set_defaults(func=cmd_sample)

    p = sub.add_parser("export", parents=[common],
                       help="write the dependencies contract JSON")
    p.add_argument("--out", default="data/contracts/dependencies.json",
                   help="output path (default data/contracts/dependencies.json)")
    p.set_defaults(func=cmd_export)

    p = sub.add_parser("verify", parents=[common],
                       help="recompute and compare with a stored contract")
    p.add_argument("--data", default="data/contracts/dependencies.json")
    p.set_defaults(func=cmd_verify)
    return parser


def main(argv=None) -> int:
    parser = build_parser()
    args = parser.parse_args(argv)
    if getattr(args, "db", None) is None:
        args.db = default_db_path()
    try:
        return args.func(args)
    except SystemExit:
        raise
    except BrokenPipeError:  # pragma: no cover - piping into `head`
        return 0


if __name__ == "__main__":
    sys.exit(main())
