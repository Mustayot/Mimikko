.class public Ldef/cem;
.super Ljava/lang/Object;
.source "TrieConfig.java"


# instance fields
.field private dZu:Z

.field private dZv:Z

.field private dZw:Z

.field private dZx:Z

.field private dZy:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 5
    iput-boolean v0, p0, Ldef/cem;->dZu:Z

    const/4 v0, 0x0

    .line 7
    iput-boolean v0, p0, Ldef/cem;->dZv:Z

    .line 9
    iput-boolean v0, p0, Ldef/cem;->dZw:Z

    .line 11
    iput-boolean v0, p0, Ldef/cem;->dZx:Z

    .line 13
    iput-boolean v0, p0, Ldef/cem;->dZy:Z

    return-void
.end method


# virtual methods
.method public aVa()Z
    .locals 1

    .line 15
    iget-boolean v0, p0, Ldef/cem;->dZy:Z

    return v0
.end method

.method public aVb()Z
    .locals 1

    .line 20
    iget-boolean v0, p0, Ldef/cem;->dZu:Z

    return v0
.end method

.method public aVc()Z
    .locals 1

    .line 28
    iget-boolean v0, p0, Ldef/cem;->dZv:Z

    return v0
.end method

.method public aVd()Z
    .locals 1

    .line 35
    iget-boolean v0, p0, Ldef/cem;->dZw:Z

    return v0
.end method

.method public aVe()Z
    .locals 1

    .line 42
    iget-boolean v0, p0, Ldef/cem;->dZx:Z

    return v0
.end method

.method public gK(Z)V
    .locals 0

    .line 17
    iput-boolean p1, p0, Ldef/cem;->dZy:Z

    return-void
.end method

.method public gL(Z)V
    .locals 0

    .line 24
    iput-boolean p1, p0, Ldef/cem;->dZu:Z

    return-void
.end method

.method public gM(Z)V
    .locals 0

    .line 32
    iput-boolean p1, p0, Ldef/cem;->dZv:Z

    return-void
.end method

.method public gN(Z)V
    .locals 0

    .line 38
    iput-boolean p1, p0, Ldef/cem;->dZw:Z

    return-void
.end method

.method public gO(Z)V
    .locals 0

    .line 46
    iput-boolean p1, p0, Ldef/cem;->dZx:Z

    return-void
.end method
