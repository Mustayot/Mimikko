.class public final Ldef/bcb;
.super Ljava/lang/Object;
.source "ImageChoice.java"

# interfaces
.implements Ldef/bca;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/bca<",
        "Ldef/bbs;",
        "Ldef/bbt;",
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
    iput-object p1, p0, Ldef/bcb;->o:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public synthetic aqk()Ljava/lang/Object;
    .locals 1

    .line 24
    invoke-virtual {p0}, Ldef/bcb;->aqn()Ldef/bbt;

    move-result-object v0

    return-object v0
.end method

.method public synthetic aql()Ljava/lang/Object;
    .locals 1

    .line 24
    invoke-virtual {p0}, Ldef/bcb;->aqm()Ldef/bbs;

    move-result-object v0

    return-object v0
.end method

.method public aqm()Ldef/bbs;
    .locals 2

    .line 34
    new-instance v0, Ldef/bbs;

    iget-object v1, p0, Ldef/bcb;->o:Ljava/lang/Object;

    invoke-direct {v0, v1}, Ldef/bbs;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public aqn()Ldef/bbt;
    .locals 2

    .line 39
    new-instance v0, Ldef/bbt;

    iget-object v1, p0, Ldef/bcb;->o:Ljava/lang/Object;

    invoke-direct {v0, v1}, Ldef/bbt;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method
