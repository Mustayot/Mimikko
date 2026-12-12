.class public final Ldef/bcc;
.super Ljava/lang/Object;
.source "VideoChoice.java"

# interfaces
.implements Ldef/bca;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/bca<",
        "Ldef/bbv;",
        "Ldef/bbw;",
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
    iput-object p1, p0, Ldef/bcc;->o:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public synthetic aqk()Ljava/lang/Object;
    .locals 1

    .line 24
    invoke-virtual {p0}, Ldef/bcc;->aqp()Ldef/bbw;

    move-result-object v0

    return-object v0
.end method

.method public synthetic aql()Ljava/lang/Object;
    .locals 1

    .line 24
    invoke-virtual {p0}, Ldef/bcc;->aqo()Ldef/bbv;

    move-result-object v0

    return-object v0
.end method

.method public aqo()Ldef/bbv;
    .locals 2

    .line 34
    new-instance v0, Ldef/bbv;

    iget-object v1, p0, Ldef/bcc;->o:Ljava/lang/Object;

    invoke-direct {v0, v1}, Ldef/bbv;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public aqp()Ldef/bbw;
    .locals 2

    .line 39
    new-instance v0, Ldef/bbw;

    iget-object v1, p0, Ldef/bcc;->o:Ljava/lang/Object;

    invoke-direct {v0, v1}, Ldef/bbw;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method
