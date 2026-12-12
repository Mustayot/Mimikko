.class public Lcom/annimon/stream/operator/y;
.super Ldef/kx$b;
.source "IntFilter.java"


# instance fields
.field private final aqt:Ldef/kx$b;

.field private asB:Z

.field private final asX:Ldef/jb;

.field private asu:I

.field private hasNext:Z


# direct methods
.method public constructor <init>(Ldef/kx$b;Ldef/jb;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ldef/kx$b;-><init>()V

    .line 15
    iput-object p1, p0, Lcom/annimon/stream/operator/y;->aqt:Ldef/kx$b;

    .line 16
    iput-object p2, p0, Lcom/annimon/stream/operator/y;->asX:Ldef/jb;

    return-void
.end method

.method private vw()V
    .locals 2

    .line 41
    :cond_0
    iget-object v0, p0, Lcom/annimon/stream/operator/y;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 42
    iget-object v0, p0, Lcom/annimon/stream/operator/y;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->nextInt()I

    move-result v0

    iput v0, p0, Lcom/annimon/stream/operator/y;->asu:I

    .line 43
    iget-object v0, p0, Lcom/annimon/stream/operator/y;->asX:Ldef/jb;

    iget v1, p0, Lcom/annimon/stream/operator/y;->asu:I

    invoke-interface {v0, v1}, Ldef/jb;->test(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 44
    iput-boolean v0, p0, Lcom/annimon/stream/operator/y;->hasNext:Z

    return-void

    :cond_1
    const/4 v0, 0x0

    .line 48
    iput-boolean v0, p0, Lcom/annimon/stream/operator/y;->hasNext:Z

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 21
    iget-boolean v0, p0, Lcom/annimon/stream/operator/y;->asB:Z

    if-nez v0, :cond_0

    .line 22
    invoke-direct {p0}, Lcom/annimon/stream/operator/y;->vw()V

    const/4 v0, 0x1

    .line 23
    iput-boolean v0, p0, Lcom/annimon/stream/operator/y;->asB:Z

    .line 25
    :cond_0
    iget-boolean v0, p0, Lcom/annimon/stream/operator/y;->hasNext:Z

    return v0
.end method

.method public nextInt()I
    .locals 1

    .line 30
    iget-boolean v0, p0, Lcom/annimon/stream/operator/y;->asB:Z

    if-nez v0, :cond_0

    .line 31
    invoke-virtual {p0}, Lcom/annimon/stream/operator/y;->hasNext()Z

    move-result v0

    iput-boolean v0, p0, Lcom/annimon/stream/operator/y;->hasNext:Z

    .line 33
    :cond_0
    iget-boolean v0, p0, Lcom/annimon/stream/operator/y;->hasNext:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 36
    iput-boolean v0, p0, Lcom/annimon/stream/operator/y;->asB:Z

    .line 37
    iget v0, p0, Lcom/annimon/stream/operator/y;->asu:I

    return v0

    .line 34
    :cond_1
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method
