.class public abstract Ldef/amx;
.super Ljava/lang/Object;
.source "FileDownloadListener.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string p1, "not handle priority any more"

    const/4 v0, 0x0

    .line 47
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, p1, v0}, Ldef/apc;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method protected abstract a(Ldef/amm;II)V
.end method

.method protected a(Ldef/amm;Ljava/lang/String;ZII)V
    .locals 0

    return-void
.end method

.method protected abstract a(Ldef/amm;Ljava/lang/Throwable;)V
.end method

.method protected a(Ldef/amm;Ljava/lang/Throwable;II)V
    .locals 0

    return-void
.end method

.method protected b(Ldef/amm;)V
    .locals 0

    return-void
.end method

.method protected abstract b(Ldef/amm;II)V
.end method

.method protected c(Ldef/amm;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    return-void
.end method

.method protected abstract c(Ldef/amm;II)V
.end method

.method protected abstract d(Ldef/amm;)V
.end method

.method protected abstract e(Ldef/amm;)V
.end method

.method protected isInvalid()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
