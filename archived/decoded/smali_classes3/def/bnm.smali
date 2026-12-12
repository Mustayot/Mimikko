.class public final Ldef/bnm;
.super Ljava/lang/Object;
.source "LeakCanary.java"


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method

.method public static f(Landroid/app/Application;)Ldef/bnn;
    .locals 0

    .line 12
    sget-object p0, Ldef/bnn;->dzU:Ldef/bnn;

    return-object p0
.end method

.method public static hI(Landroid/content/Context;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method
