.class public Ldef/yl;
.super Ljava/lang/Object;
.source "SourceInfoStorageFactory.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static GB()Ldef/yk;
    .locals 1

    .line 17
    new-instance v0, Ldef/yj;

    invoke-direct {v0}, Ldef/yj;-><init>()V

    return-object v0
.end method

.method public static bp(Landroid/content/Context;)Ldef/yk;
    .locals 1

    .line 13
    new-instance v0, Ldef/yi;

    invoke-direct {v0, p0}, Ldef/yi;-><init>(Landroid/content/Context;)V

    return-object v0
.end method
