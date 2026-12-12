.class public Ldef/bbx;
.super Ljava/lang/Object;
.source "AlbumCamera.java"

# interfaces
.implements Ldef/bby;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/bby<",
        "Ldef/bbr;",
        "Ldef/bbu;",
        ">;"
    }
.end annotation


# instance fields
.field protected final o:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Ldef/bbx;->o:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public aqe()Ldef/bbr;
    .locals 2

    .line 34
    new-instance v0, Ldef/bbr;

    iget-object v1, p0, Ldef/bbx;->o:Ljava/lang/Object;

    invoke-direct {v0, v1}, Ldef/bbr;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public aqf()Ldef/bbu;
    .locals 2

    .line 39
    new-instance v0, Ldef/bbu;

    iget-object v1, p0, Ldef/bbx;->o:Ljava/lang/Object;

    invoke-direct {v0, v1}, Ldef/bbu;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public synthetic aqg()Ljava/lang/Object;
    .locals 1

    .line 24
    invoke-virtual {p0}, Ldef/bbx;->aqf()Ldef/bbu;

    move-result-object v0

    return-object v0
.end method

.method public synthetic aqh()Ljava/lang/Object;
    .locals 1

    .line 24
    invoke-virtual {p0}, Ldef/bbx;->aqe()Ldef/bbr;

    move-result-object v0

    return-object v0
.end method
