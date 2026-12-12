.class public Ldef/cax;
.super Ljava/lang/Object;
.source "TypeIntrinsics.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static P(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Throwable;",
            ">(TT;)TT;"
        }
    .end annotation

    .line 28
    const-class v0, Ldef/cax;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldef/bzs;->a(Ljava/lang/Throwable;Ljava/lang/String;)Ljava/lang/Throwable;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ljava/lang/ClassCastException;)Ljava/lang/ClassCastException;
    .locals 0

    .line 41
    invoke-static {p0}, Ldef/cax;->P(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    move-result-object p0

    check-cast p0, Ljava/lang/ClassCastException;

    throw p0
.end method

.method public static a(Ljava/lang/Object;ILjava/lang/String;)Ljava/lang/Object;
    .locals 0

    if-eqz p0, :cond_0

    .line 359
    invoke-static {p0, p1}, Ldef/cax;->d(Ljava/lang/Object;I)Z

    move-result p1

    if-nez p1, :cond_0

    .line 360
    invoke-static {p2}, Ldef/cax;->nl(Ljava/lang/String;)V

    :cond_0
    return-object p0
.end method

.method public static d(Ljava/lang/Object;I)Z
    .locals 1

    .line 347
    instance-of v0, p0, Lkotlin/g;

    if-eqz v0, :cond_0

    invoke-static {p0}, Ldef/cax;->dD(Ljava/lang/Object;)I

    move-result p0

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static dA(Ljava/lang/Object;)Z
    .locals 1

    .line 241
    instance-of v0, p0, Ljava/util/Map$Entry;

    if-eqz v0, :cond_1

    instance-of v0, p0, Ldef/cay;

    if-eqz v0, :cond_0

    instance-of p0, p0, Ldef/cbe$a;

    if-eqz p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static dB(Ljava/lang/Object;)Ljava/util/Map$Entry;
    .locals 1

    .line 246
    instance-of v0, p0, Ldef/cay;

    if-eqz v0, :cond_0

    instance-of v0, p0, Ldef/cbe$a;

    if-nez v0, :cond_0

    const-string v0, "kotlin.collections.MutableMap.MutableEntry"

    .line 247
    invoke-static {p0, v0}, Ldef/cax;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 249
    :cond_0
    invoke-static {p0}, Ldef/cax;->dC(Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object p0

    return-object p0
.end method

.method public static dC(Ljava/lang/Object;)Ljava/util/Map$Entry;
    .locals 0

    .line 261
    :try_start_0
    check-cast p0, Ljava/util/Map$Entry;
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 264
    invoke-static {p0}, Ldef/cax;->a(Ljava/lang/ClassCastException;)Ljava/lang/ClassCastException;

    move-result-object p0

    throw p0
.end method

.method public static dD(Ljava/lang/Object;)I
    .locals 1

    .line 269
    instance-of v0, p0, Ldef/bzl;

    if-eqz v0, :cond_0

    .line 270
    check-cast p0, Ldef/bzl;

    invoke-interface {p0}, Ldef/bzl;->getArity()I

    move-result p0

    return p0

    .line 272
    :cond_0
    instance-of v0, p0, Ldef/bxo;

    if-eqz v0, :cond_1

    const/4 p0, 0x0

    return p0

    .line 275
    :cond_1
    instance-of v0, p0, Ldef/bxp;

    if-eqz v0, :cond_2

    const/4 p0, 0x1

    return p0

    .line 278
    :cond_2
    instance-of v0, p0, Ldef/bya;

    if-eqz v0, :cond_3

    const/4 p0, 0x2

    return p0

    .line 281
    :cond_3
    instance-of v0, p0, Ldef/bye;

    if-eqz v0, :cond_4

    const/4 p0, 0x3

    return p0

    .line 284
    :cond_4
    instance-of v0, p0, Ldef/byf;

    if-eqz v0, :cond_5

    const/4 p0, 0x4

    return p0

    .line 287
    :cond_5
    instance-of v0, p0, Ldef/byg;

    if-eqz v0, :cond_6

    const/4 p0, 0x5

    return p0

    .line 290
    :cond_6
    instance-of v0, p0, Ldef/byh;

    if-eqz v0, :cond_7

    const/4 p0, 0x6

    return p0

    .line 293
    :cond_7
    instance-of v0, p0, Ldef/byi;

    if-eqz v0, :cond_8

    const/4 p0, 0x7

    return p0

    .line 296
    :cond_8
    instance-of v0, p0, Ldef/byj;

    if-eqz v0, :cond_9

    const/16 p0, 0x8

    return p0

    .line 299
    :cond_9
    instance-of v0, p0, Ldef/byk;

    if-eqz v0, :cond_a

    const/16 p0, 0x9

    return p0

    .line 302
    :cond_a
    instance-of v0, p0, Ldef/bxq;

    if-eqz v0, :cond_b

    const/16 p0, 0xa

    return p0

    .line 305
    :cond_b
    instance-of v0, p0, Ldef/bxr;

    if-eqz v0, :cond_c

    const/16 p0, 0xb

    return p0

    .line 308
    :cond_c
    instance-of v0, p0, Ldef/bxs;

    if-eqz v0, :cond_d

    const/16 p0, 0xc

    return p0

    .line 311
    :cond_d
    instance-of v0, p0, Ldef/bxt;

    if-eqz v0, :cond_e

    const/16 p0, 0xd

    return p0

    .line 314
    :cond_e
    instance-of v0, p0, Ldef/bxu;

    if-eqz v0, :cond_f

    const/16 p0, 0xe

    return p0

    .line 317
    :cond_f
    instance-of v0, p0, Ldef/bxv;

    if-eqz v0, :cond_10

    const/16 p0, 0xf

    return p0

    .line 320
    :cond_10
    instance-of v0, p0, Ldef/bxw;

    if-eqz v0, :cond_11

    const/16 p0, 0x10

    return p0

    .line 323
    :cond_11
    instance-of v0, p0, Ldef/bxx;

    if-eqz v0, :cond_12

    const/16 p0, 0x11

    return p0

    .line 326
    :cond_12
    instance-of v0, p0, Ldef/bxy;

    if-eqz v0, :cond_13

    const/16 p0, 0x12

    return p0

    .line 329
    :cond_13
    instance-of v0, p0, Ldef/bxz;

    if-eqz v0, :cond_14

    const/16 p0, 0x13

    return p0

    .line 332
    :cond_14
    instance-of v0, p0, Ldef/byb;

    if-eqz v0, :cond_15

    const/16 p0, 0x14

    return p0

    .line 335
    :cond_15
    instance-of v0, p0, Ldef/byc;

    if-eqz v0, :cond_16

    const/16 p0, 0x15

    return p0

    .line 338
    :cond_16
    instance-of p0, p0, Ldef/byd;

    if-eqz p0, :cond_17

    const/16 p0, 0x16

    return p0

    :cond_17
    const/4 p0, -0x1

    return p0
.end method

.method public static df(Ljava/lang/Object;)Z
    .locals 1

    .line 45
    instance-of v0, p0, Ljava/util/Iterator;

    if-eqz v0, :cond_1

    instance-of v0, p0, Ldef/cay;

    if-eqz v0, :cond_0

    instance-of p0, p0, Ldef/cbb;

    if-eqz p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static dg(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 1

    .line 50
    instance-of v0, p0, Ldef/cay;

    if-eqz v0, :cond_0

    instance-of v0, p0, Ldef/cbb;

    if-nez v0, :cond_0

    const-string v0, "kotlin.collections.MutableIterator"

    .line 51
    invoke-static {p0, v0}, Ldef/cax;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 53
    :cond_0
    invoke-static {p0}, Ldef/cax;->dh(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public static dh(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 65
    :try_start_0
    check-cast p0, Ljava/util/Iterator;
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 68
    invoke-static {p0}, Ldef/cax;->a(Ljava/lang/ClassCastException;)Ljava/lang/ClassCastException;

    move-result-object p0

    throw p0
.end method

.method public static di(Ljava/lang/Object;)Z
    .locals 1

    .line 73
    instance-of v0, p0, Ljava/util/ListIterator;

    if-eqz v0, :cond_1

    instance-of v0, p0, Ldef/cay;

    if-eqz v0, :cond_0

    instance-of p0, p0, Ldef/cbd;

    if-eqz p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static dj(Ljava/lang/Object;)Ljava/util/ListIterator;
    .locals 1

    .line 78
    instance-of v0, p0, Ldef/cay;

    if-eqz v0, :cond_0

    instance-of v0, p0, Ldef/cbd;

    if-nez v0, :cond_0

    const-string v0, "kotlin.collections.MutableListIterator"

    .line 79
    invoke-static {p0, v0}, Ldef/cax;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 81
    :cond_0
    invoke-static {p0}, Ldef/cax;->dk(Ljava/lang/Object;)Ljava/util/ListIterator;

    move-result-object p0

    return-object p0
.end method

.method public static dk(Ljava/lang/Object;)Ljava/util/ListIterator;
    .locals 0

    .line 93
    :try_start_0
    check-cast p0, Ljava/util/ListIterator;
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 96
    invoke-static {p0}, Ldef/cax;->a(Ljava/lang/ClassCastException;)Ljava/lang/ClassCastException;

    move-result-object p0

    throw p0
.end method

.method public static dl(Ljava/lang/Object;)Z
    .locals 1

    .line 101
    instance-of v0, p0, Ljava/lang/Iterable;

    if-eqz v0, :cond_1

    instance-of v0, p0, Ldef/cay;

    if-eqz v0, :cond_0

    instance-of p0, p0, Ldef/cba;

    if-eqz p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static dm(Ljava/lang/Object;)Ljava/lang/Iterable;
    .locals 1

    .line 106
    instance-of v0, p0, Ldef/cay;

    if-eqz v0, :cond_0

    instance-of v0, p0, Ldef/cba;

    if-nez v0, :cond_0

    const-string v0, "kotlin.collections.MutableIterable"

    .line 107
    invoke-static {p0, v0}, Ldef/cax;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 109
    :cond_0
    invoke-static {p0}, Ldef/cax;->dn(Ljava/lang/Object;)Ljava/lang/Iterable;

    move-result-object p0

    return-object p0
.end method

.method public static dn(Ljava/lang/Object;)Ljava/lang/Iterable;
    .locals 0

    .line 121
    :try_start_0
    check-cast p0, Ljava/lang/Iterable;
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 124
    invoke-static {p0}, Ldef/cax;->a(Ljava/lang/ClassCastException;)Ljava/lang/ClassCastException;

    move-result-object p0

    throw p0
.end method

.method public static do(Ljava/lang/Object;)Z
    .locals 1

    .line 129
    instance-of v0, p0, Ljava/util/Collection;

    if-eqz v0, :cond_1

    instance-of v0, p0, Ldef/cay;

    if-eqz v0, :cond_0

    instance-of p0, p0, Ldef/caz;

    if-eqz p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static dp(Ljava/lang/Object;)Ljava/util/Collection;
    .locals 1

    .line 134
    instance-of v0, p0, Ldef/cay;

    if-eqz v0, :cond_0

    instance-of v0, p0, Ldef/caz;

    if-nez v0, :cond_0

    const-string v0, "kotlin.collections.MutableCollection"

    .line 135
    invoke-static {p0, v0}, Ldef/cax;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 137
    :cond_0
    invoke-static {p0}, Ldef/cax;->dq(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method

.method public static dq(Ljava/lang/Object;)Ljava/util/Collection;
    .locals 0

    .line 149
    :try_start_0
    check-cast p0, Ljava/util/Collection;
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 152
    invoke-static {p0}, Ldef/cax;->a(Ljava/lang/ClassCastException;)Ljava/lang/ClassCastException;

    move-result-object p0

    throw p0
.end method

.method public static dr(Ljava/lang/Object;)Z
    .locals 1

    .line 157
    instance-of v0, p0, Ljava/util/List;

    if-eqz v0, :cond_1

    instance-of v0, p0, Ldef/cay;

    if-eqz v0, :cond_0

    instance-of p0, p0, Ldef/cbc;

    if-eqz p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static ds(Ljava/lang/Object;)Ljava/util/List;
    .locals 1

    .line 162
    instance-of v0, p0, Ldef/cay;

    if-eqz v0, :cond_0

    instance-of v0, p0, Ldef/cbc;

    if-nez v0, :cond_0

    const-string v0, "kotlin.collections.MutableList"

    .line 163
    invoke-static {p0, v0}, Ldef/cax;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 165
    :cond_0
    invoke-static {p0}, Ldef/cax;->dt(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static dt(Ljava/lang/Object;)Ljava/util/List;
    .locals 0

    .line 177
    :try_start_0
    check-cast p0, Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 180
    invoke-static {p0}, Ldef/cax;->a(Ljava/lang/ClassCastException;)Ljava/lang/ClassCastException;

    move-result-object p0

    throw p0
.end method

.method public static du(Ljava/lang/Object;)Z
    .locals 1

    .line 185
    instance-of v0, p0, Ljava/util/Set;

    if-eqz v0, :cond_1

    instance-of v0, p0, Ldef/cay;

    if-eqz v0, :cond_0

    instance-of p0, p0, Ldef/cbf;

    if-eqz p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static dv(Ljava/lang/Object;)Ljava/util/Set;
    .locals 1

    .line 190
    instance-of v0, p0, Ldef/cay;

    if-eqz v0, :cond_0

    instance-of v0, p0, Ldef/cbf;

    if-nez v0, :cond_0

    const-string v0, "kotlin.collections.MutableSet"

    .line 191
    invoke-static {p0, v0}, Ldef/cax;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 193
    :cond_0
    invoke-static {p0}, Ldef/cax;->dw(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public static dw(Ljava/lang/Object;)Ljava/util/Set;
    .locals 0

    .line 205
    :try_start_0
    check-cast p0, Ljava/util/Set;
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 208
    invoke-static {p0}, Ldef/cax;->a(Ljava/lang/ClassCastException;)Ljava/lang/ClassCastException;

    move-result-object p0

    throw p0
.end method

.method public static dx(Ljava/lang/Object;)Z
    .locals 1

    .line 213
    instance-of v0, p0, Ljava/util/Map;

    if-eqz v0, :cond_1

    instance-of v0, p0, Ldef/cay;

    if-eqz v0, :cond_0

    instance-of p0, p0, Ldef/cbe;

    if-eqz p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static dy(Ljava/lang/Object;)Ljava/util/Map;
    .locals 1

    .line 218
    instance-of v0, p0, Ldef/cay;

    if-eqz v0, :cond_0

    instance-of v0, p0, Ldef/cbe;

    if-nez v0, :cond_0

    const-string v0, "kotlin.collections.MutableMap"

    .line 219
    invoke-static {p0, v0}, Ldef/cax;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 221
    :cond_0
    invoke-static {p0}, Ldef/cax;->dz(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public static dz(Ljava/lang/Object;)Ljava/util/Map;
    .locals 0

    .line 233
    :try_start_0
    check-cast p0, Ljava/util/Map;
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 236
    invoke-static {p0}, Ldef/cax;->a(Ljava/lang/ClassCastException;)Ljava/lang/ClassCastException;

    move-result-object p0

    throw p0
.end method

.method public static e(Ljava/lang/Object;I)Ljava/lang/Object;
    .locals 2

    if-eqz p0, :cond_0

    .line 352
    invoke-static {p0, p1}, Ldef/cax;->d(Ljava/lang/Object;I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 353
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "kotlin.jvm.functions.Function"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ldef/cax;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_0
    return-object p0
.end method

.method public static l(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 1

    if-nez p0, :cond_0

    const-string p0, "null"

    goto :goto_0

    .line 32
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    .line 33
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " cannot be cast to "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldef/cax;->nl(Ljava/lang/String;)V

    return-void
.end method

.method public static m(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/Iterator;
    .locals 1

    .line 57
    instance-of v0, p0, Ldef/cay;

    if-eqz v0, :cond_0

    instance-of v0, p0, Ldef/cbb;

    if-nez v0, :cond_0

    .line 58
    invoke-static {p1}, Ldef/cax;->nl(Ljava/lang/String;)V

    .line 60
    :cond_0
    invoke-static {p0}, Ldef/cax;->dh(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public static n(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/ListIterator;
    .locals 1

    .line 85
    instance-of v0, p0, Ldef/cay;

    if-eqz v0, :cond_0

    instance-of v0, p0, Ldef/cbd;

    if-nez v0, :cond_0

    .line 86
    invoke-static {p1}, Ldef/cax;->nl(Ljava/lang/String;)V

    .line 88
    :cond_0
    invoke-static {p0}, Ldef/cax;->dk(Ljava/lang/Object;)Ljava/util/ListIterator;

    move-result-object p0

    return-object p0
.end method

.method public static nl(Ljava/lang/String;)V
    .locals 1

    .line 37
    new-instance v0, Ljava/lang/ClassCastException;

    invoke-direct {v0, p0}, Ljava/lang/ClassCastException;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ldef/cax;->a(Ljava/lang/ClassCastException;)Ljava/lang/ClassCastException;

    move-result-object p0

    throw p0
.end method

.method public static o(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Iterable;
    .locals 1

    .line 113
    instance-of v0, p0, Ldef/cay;

    if-eqz v0, :cond_0

    instance-of v0, p0, Ldef/cba;

    if-nez v0, :cond_0

    .line 114
    invoke-static {p1}, Ldef/cax;->nl(Ljava/lang/String;)V

    .line 116
    :cond_0
    invoke-static {p0}, Ldef/cax;->dn(Ljava/lang/Object;)Ljava/lang/Iterable;

    move-result-object p0

    return-object p0
.end method

.method public static p(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/Collection;
    .locals 1

    .line 141
    instance-of v0, p0, Ldef/cay;

    if-eqz v0, :cond_0

    instance-of v0, p0, Ldef/caz;

    if-nez v0, :cond_0

    .line 142
    invoke-static {p1}, Ldef/cax;->nl(Ljava/lang/String;)V

    .line 144
    :cond_0
    invoke-static {p0}, Ldef/cax;->dq(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method

.method public static q(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/List;
    .locals 1

    .line 169
    instance-of v0, p0, Ldef/cay;

    if-eqz v0, :cond_0

    instance-of v0, p0, Ldef/cbc;

    if-nez v0, :cond_0

    .line 170
    invoke-static {p1}, Ldef/cax;->nl(Ljava/lang/String;)V

    .line 172
    :cond_0
    invoke-static {p0}, Ldef/cax;->dt(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static r(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/Set;
    .locals 1

    .line 197
    instance-of v0, p0, Ldef/cay;

    if-eqz v0, :cond_0

    instance-of v0, p0, Ldef/cbf;

    if-nez v0, :cond_0

    .line 198
    invoke-static {p1}, Ldef/cax;->nl(Ljava/lang/String;)V

    .line 200
    :cond_0
    invoke-static {p0}, Ldef/cax;->dw(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public static s(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/Map;
    .locals 1

    .line 225
    instance-of v0, p0, Ldef/cay;

    if-eqz v0, :cond_0

    instance-of v0, p0, Ldef/cbe;

    if-nez v0, :cond_0

    .line 226
    invoke-static {p1}, Ldef/cax;->nl(Ljava/lang/String;)V

    .line 228
    :cond_0
    invoke-static {p0}, Ldef/cax;->dz(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public static t(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/Map$Entry;
    .locals 1

    .line 253
    instance-of v0, p0, Ldef/cay;

    if-eqz v0, :cond_0

    instance-of v0, p0, Ldef/cbe$a;

    if-nez v0, :cond_0

    .line 254
    invoke-static {p1}, Ldef/cax;->nl(Ljava/lang/String;)V

    .line 256
    :cond_0
    invoke-static {p0}, Ldef/cax;->dC(Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object p0

    return-object p0
.end method
