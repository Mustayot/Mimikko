.class public final Ldef/bdg;
.super Ljava/lang/Object;
.source "VersionedGestureDetector.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;Ldef/bdf;)Ldef/bde;
    .locals 2

    .line 25
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x5

    if-ge v0, v1, :cond_0

    .line 29
    new-instance v0, Ldef/bdb;

    invoke-direct {v0, p0}, Ldef/bdb;-><init>(Landroid/content/Context;)V

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    if-ge v0, v1, :cond_1

    .line 31
    new-instance v0, Ldef/bdc;

    invoke-direct {v0, p0}, Ldef/bdc;-><init>(Landroid/content/Context;)V

    goto :goto_0

    .line 33
    :cond_1
    new-instance v0, Ldef/bdd;

    invoke-direct {v0, p0}, Ldef/bdd;-><init>(Landroid/content/Context;)V

    .line 36
    :goto_0
    invoke-interface {v0, p1}, Ldef/bde;->a(Ldef/bdf;)V

    return-object v0
.end method
