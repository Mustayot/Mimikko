.class public abstract Ldef/sd;
.super Ljava/lang/Object;
.source "StateVerifier.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/sd$a;,
        Ldef/sd$b;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ldef/sd$1;)V
    .locals 0

    .line 9
    invoke-direct {p0}, Ldef/sd;-><init>()V

    return-void
.end method

.method public static BM()Ldef/sd;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 20
    new-instance v0, Ldef/sd$b;

    invoke-direct {v0}, Ldef/sd$b;-><init>()V

    return-object v0
.end method


# virtual methods
.method public abstract BN()V
.end method

.method abstract bp(Z)V
.end method
