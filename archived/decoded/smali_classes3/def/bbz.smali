.class public final Ldef/bbz;
.super Ljava/lang/Object;
.source "AlbumChoice.java"

# interfaces
.implements Ldef/bca;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/bca<",
        "Ldef/bbh;",
        "Ldef/bbi;",
        ">;"
    }
.end annotation


# instance fields
.field private o:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Ldef/bbz;->o:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public aqi()Ldef/bbh;
    .locals 2

    .line 34
    new-instance v0, Ldef/bbh;

    iget-object v1, p0, Ldef/bbz;->o:Ljava/lang/Object;

    invoke-direct {v0, v1}, Ldef/bbh;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public aqj()Ldef/bbi;
    .locals 2

    .line 39
    new-instance v0, Ldef/bbi;

    iget-object v1, p0, Ldef/bbz;->o:Ljava/lang/Object;

    invoke-direct {v0, v1}, Ldef/bbi;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public synthetic aqk()Ljava/lang/Object;
    .locals 1

    .line 24
    invoke-virtual {p0}, Ldef/bbz;->aqj()Ldef/bbi;

    move-result-object v0

    return-object v0
.end method

.method public synthetic aql()Ljava/lang/Object;
    .locals 1

    .line 24
    invoke-virtual {p0}, Ldef/bbz;->aqi()Ldef/bbh;

    move-result-object v0

    return-object v0
.end method
