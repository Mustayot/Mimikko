.class public Lcom/annimon/stream/operator/b;
.super Ldef/kx$a;
.source "DoubleConcat.java"


# instance fields
.field private final asx:Ldef/kx$a;

.field private final asy:Ldef/kx$a;

.field private asz:Z


# direct methods
.method public constructor <init>(Ldef/kx$a;Ldef/kx$a;)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ldef/kx$a;-><init>()V

    .line 12
    iput-object p1, p0, Lcom/annimon/stream/operator/b;->asx:Ldef/kx$a;

    .line 13
    iput-object p2, p0, Lcom/annimon/stream/operator/b;->asy:Ldef/kx$a;

    const/4 p1, 0x1

    .line 14
    iput-boolean p1, p0, Lcom/annimon/stream/operator/b;->asz:Z

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 19
    iget-boolean v0, p0, Lcom/annimon/stream/operator/b;->asz:Z

    if-eqz v0, :cond_1

    .line 20
    iget-object v0, p0, Lcom/annimon/stream/operator/b;->asx:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    .line 23
    iput-boolean v0, p0, Lcom/annimon/stream/operator/b;->asz:Z

    .line 25
    :cond_1
    iget-object v0, p0, Lcom/annimon/stream/operator/b;->asy:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->hasNext()Z

    move-result v0

    return v0
.end method

.method public nextDouble()D
    .locals 2

    .line 30
    iget-boolean v0, p0, Lcom/annimon/stream/operator/b;->asz:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/annimon/stream/operator/b;->asx:Ldef/kx$a;

    :goto_0
    invoke-virtual {v0}, Ldef/kx$a;->nextDouble()D

    move-result-wide v0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/annimon/stream/operator/b;->asy:Ldef/kx$a;

    goto :goto_0

    :goto_1
    return-wide v0
.end method
