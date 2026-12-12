package com.airbnb.lottie.model.content;

import android.support.annotation.Nullable;
import def.m;
import def.v;

/* loaded from: classes.dex */
public class MergePaths implements b {
    private final MergePathsMode jl;
    private final String name;

    public enum MergePathsMode {
        Merge,
        Add,
        Subtract,
        Intersect,
        ExcludeIntersections;

        public static MergePathsMode forId(int i) {
            switch (i) {
                case 1:
                    return Merge;
                case 2:
                    return Add;
                case 3:
                    return Subtract;
                case 4:
                    return Intersect;
                case 5:
                    return ExcludeIntersections;
                default:
                    return Merge;
            }
        }
    }

    public MergePaths(String str, MergePathsMode mergePathsMode) {
        this.name = str;
        this.jl = mergePathsMode;
    }

    public String getName() {
        return this.name;
    }

    public MergePathsMode dc() {
        return this.jl;
    }

    @Override // com.airbnb.lottie.model.content.b
    @Nullable
    public m a(com.airbnb.lottie.h hVar, com.airbnb.lottie.model.layer.a aVar) {
        if (!hVar.by()) {
            com.airbnb.lottie.e.warn("Animation contains merge paths but they are disabled.");
            return null;
        }
        return new v(this);
    }

    public String toString() {
        return "MergePaths{mode=" + this.jl + '}';
    }
}
