.class public Lcom/annimon/stream/operator/d;
.super Ldef/kx$a;
.source "DoubleFilter.java"


# instance fields
.field private final aqn:Ldef/kx$a;

.field private final asA:Ldef/in;

.field private asB:Z

.field private ast:D

.field private hasNext:Z


# direct methods
.method public constructor <init>(Ldef/kx$a;Ldef/in;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ldef/kx$a;-><init>()V

    .line 15
    iput-object p1, p0, Lcom/annimon/stream/operator/d;->aqn:Ldef/kx$a;

    .line 16
    iput-object p2, p0, Lcom/annimon/stream/operator/d;->asA:Ldef/in;

    return-void
.end method

.method private vw()V
    .locals 3

    .line 41
    :cond_0
    iget-object v0, p0, Lcom/annimon/stream/operator/d;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 42
    iget-object v0, p0, Lcom/annimon/stream/operator/d;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->nextDouble()D

    move-result-wide v0

    iput-wide v0, p0, Lcom/annimon/stream/operator/d;->ast:D

    .line 43
    iget-object v0, p0, Lcom/annimon/stream/operator/d;->asA:Ldef/in;

    iget-wide v1, p0, Lcom/annimon/stream/operator/d;->ast:D

    invoke-interface {v0, v1, v2}, Ldef/in;->test(D)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 44
    iput-boolean v0, p0, Lcom/annimon/stream/operator/d;->hasNext:Z

    return-void

    :cond_1
    const/4 v0, 0x0

    .line 48
    iput-boolean v0, p0, Lcom/annimon/stream/operator/d;->hasNext:Z

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 21
    iget-boolean v0, p0, Lcom/annimon/stream/operator/d;->asB:Z

    if-nez v0, :cond_0

    .line 22
    invoke-direct {p0}, Lcom/annimon/stream/operator/d;->vw()V

    const/4 v0, 0x1

    .line 23
    iput-boolean v0, p0, Lcom/annimon/stream/operator/d;->asB:Z

    .line 25
    :cond_0
    iget-boolean v0, p0, Lcom/annimon/stream/operator/d;->hasNext:Z

    return v0
.end method

.method public nextDouble()D
    .locals 2

    .line 30
    iget-boolean v0, p0, Lcom/annimon/stream/operator/d;->asB:Z

    if-nez v0, :cond_0

    .line 31
    invoke-virtual {p0}, Lcom/annimon/stream/operator/d;->hasNext()Z

    move-result v0

    iput-boolean v0, p0, Lcom/annimon/stream/operator/d;->hasNext:Z

    .line 33
    :cond_0
    iget-boolean v0, p0, Lcom/annimon/stream/operator/d;->hasNext:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 36
    iput-boolean v0, p0, Lcom/annimon/stream/operator/d;->asB:Z

    .line 37
    iget-wide v0, p0, Lcom/annimon/stream/operator/d;->ast:D

    return-wide v0

    .line 34
    :cond_1
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method
