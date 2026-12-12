.class public abstract Ldef/bdk;
.super Ljava/lang/Object;
.source "ScrollerProxy.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static fq(Landroid/content/Context;)Ldef/bdk;
    .locals 2

    .line 25
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x9

    if-ge v0, v1, :cond_0

    .line 26
    new-instance v0, Ldef/bdj;

    invoke-direct {v0, p0}, Ldef/bdj;-><init>(Landroid/content/Context;)V

    return-object v0

    .line 27
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xe

    if-ge v0, v1, :cond_1

    .line 28
    new-instance v0, Ldef/bdh;

    invoke-direct {v0, p0}, Ldef/bdh;-><init>(Landroid/content/Context;)V

    return-object v0

    .line 30
    :cond_1
    new-instance v0, Ldef/bdi;

    invoke-direct {v0, p0}, Ldef/bdi;-><init>(Landroid/content/Context;)V

    return-object v0
.end method


# virtual methods
.method public abstract computeScrollOffset()Z
.end method

.method public abstract fling(IIIIIIIIII)V
.end method

.method public abstract forceFinished(Z)V
.end method

.method public abstract getCurrX()I
.end method

.method public abstract getCurrY()I
.end method

.method public abstract isFinished()Z
.end method
