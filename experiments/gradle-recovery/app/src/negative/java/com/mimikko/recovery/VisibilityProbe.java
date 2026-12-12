package com.mimikko.recovery;

/**
 * Negative probe: this file must NOT compile, and that is the result.
 *
 * {@code def/aab} declares an instance field {@code L} with package-private access
 * (access flags in the archived dex carry no public/protected/private bit). A class in
 * {@code com.mimikko.recovery} therefore cannot name it. javac rejects the access, which
 * is the same rule the DEX verifier enforces at run time: the recovered code may call
 * archived code only through members the archived dex made public.
 *
 * The compile-only stub keeps the access flags verbatim for exactly this reason; if the
 * generator widened everything to `public`, this probe would compile and the experiment
 * would report a false positive.
 */
public final class VisibilityProbe {

    private VisibilityProbe() {
    }

    public static Object readPackagePrivateField(def.aab target) {
        return target.L;
    }
}
