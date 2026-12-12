package com.airbnb.lottie.model.layer;

import android.support.annotation.Nullable;
import com.airbnb.lottie.model.content.Mask;
import def.bj;
import def.br;
import def.bs;
import def.bt;
import def.dp;
import java.util.List;
import java.util.Locale;

/* loaded from: classes.dex */
public class Layer {
    private final com.airbnb.lottie.f eA;
    private final float eO;
    private final String fy;
    private final List<Mask> hC;
    private final List<com.airbnb.lottie.model.content.b> iu;
    private final bt jw;
    private final long kk;
    private final LayerType kl;

    @Nullable
    private final String km;
    private final int kn;
    private final int ko;
    private final int kp;
    private final float kq;
    private final int kr;
    private final int ks;

    @Nullable
    private final br kt;

    @Nullable
    private final bs ku;

    @Nullable
    private final bj kv;
    private final List<dp<Float>> kw;
    private final MatteType kx;
    private final long parentId;

    public enum LayerType {
        PreComp,
        Solid,
        Image,
        Null,
        Shape,
        Text,
        Unknown
    }

    public enum MatteType {
        None,
        Add,
        Invert,
        Unknown
    }

    public Layer(List<com.airbnb.lottie.model.content.b> list, com.airbnb.lottie.f fVar, String str, long j, LayerType layerType, long j2, @Nullable String str2, List<Mask> list2, bt btVar, int i, int i2, int i3, float f, float f2, int i4, int i5, @Nullable br brVar, @Nullable bs bsVar, List<dp<Float>> list3, MatteType matteType, @Nullable bj bjVar) {
        this.iu = list;
        this.eA = fVar;
        this.fy = str;
        this.kk = j;
        this.kl = layerType;
        this.parentId = j2;
        this.km = str2;
        this.hC = list2;
        this.jw = btVar;
        this.kn = i;
        this.ko = i2;
        this.kp = i3;
        this.kq = f;
        this.eO = f2;
        this.kr = i4;
        this.ks = i5;
        this.kt = brVar;
        this.ku = bsVar;
        this.kw = list3;
        this.kx = matteType;
        this.kv = bjVar;
    }

    com.airbnb.lottie.f getComposition() {
        return this.eA;
    }

    float dy() {
        return this.kq;
    }

    float dz() {
        return this.eO / this.eA.bv();
    }

    List<dp<Float>> dA() {
        return this.kw;
    }

    public long getId() {
        return this.kk;
    }

    String getName() {
        return this.fy;
    }

    @Nullable
    String dB() {
        return this.km;
    }

    int dC() {
        return this.kr;
    }

    int dD() {
        return this.ks;
    }

    List<Mask> ci() {
        return this.hC;
    }

    public LayerType dE() {
        return this.kl;
    }

    MatteType dF() {
        return this.kx;
    }

    long getParentId() {
        return this.parentId;
    }

    List<com.airbnb.lottie.model.content.b> cu() {
        return this.iu;
    }

    bt dm() {
        return this.jw;
    }

    int getSolidColor() {
        return this.kp;
    }

    int dG() {
        return this.ko;
    }

    int dH() {
        return this.kn;
    }

    @Nullable
    br dI() {
        return this.kt;
    }

    @Nullable
    bs dJ() {
        return this.ku;
    }

    @Nullable
    bj dK() {
        return this.kv;
    }

    public String toString() {
        return toString("");
    }

    public String toString(String str) {
        StringBuilder sb = new StringBuilder();
        sb.append(str);
        sb.append(getName());
        sb.append("\n");
        Layer k = this.eA.k(getParentId());
        if (k != null) {
            sb.append("\t\tParents: ");
            sb.append(k.getName());
            Layer k2 = this.eA.k(k.getParentId());
            while (k2 != null) {
                sb.append("->");
                sb.append(k2.getName());
                k2 = this.eA.k(k2.getParentId());
            }
            sb.append(str);
            sb.append("\n");
        }
        if (!ci().isEmpty()) {
            sb.append(str);
            sb.append("\tMasks: ");
            sb.append(ci().size());
            sb.append("\n");
        }
        if (dH() != 0 && dG() != 0) {
            sb.append(str);
            sb.append("\tBackground: ");
            sb.append(String.format(Locale.US, "%dx%d %X\n", Integer.valueOf(dH()), Integer.valueOf(dG()), Integer.valueOf(getSolidColor())));
        }
        if (!this.iu.isEmpty()) {
            sb.append(str);
            sb.append("\tShapes:\n");
            for (com.airbnb.lottie.model.content.b bVar : this.iu) {
                sb.append(str);
                sb.append("\t\t");
                sb.append(bVar);
                sb.append("\n");
            }
        }
        return sb.toString();
    }
}
