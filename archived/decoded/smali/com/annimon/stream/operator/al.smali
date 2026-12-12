.class public Lcom/annimon/stream/operator/al;
.super Ldef/kw$b;
.source "IntScanIdentity.java"


# instance fields
.field private final aqt:Ldef/kx$b;

.field private final ati:Ldef/iy;

.field private final identity:I


# direct methods
.method public constructor <init>(Ldef/kx$b;ILdef/iy;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ldef/kw$b;-><init>()V

    .line 14
    iput-object p1, p0, Lcom/annimon/stream/operator/al;->aqt:Ldef/kx$b;

    .line 15
    iput p2, p0, Lcom/annimon/stream/operator/al;->identity:I

    .line 16
    iput-object p3, p0, Lcom/annimon/stream/operator/al;->ati:Ldef/iy;

    return-void
.end method


# virtual methods
.method protected vw()V
    .locals 3

    .line 21
    iget-boolean v0, p0, Lcom/annimon/stream/operator/al;->isInit:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 23
    iput-boolean v0, p0, Lcom/annimon/stream/operator/al;->hasNext:Z

    .line 24
    iget v0, p0, Lcom/annimon/stream/operator/al;->identity:I

    iput v0, p0, Lcom/annimon/stream/operator/al;->asu:I

    return-void

    .line 27
    :cond_0
    iget-object v0, p0, Lcom/annimon/stream/operator/al;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->hasNext()Z

    move-result v0

    iput-boolean v0, p0, Lcom/annimon/stream/operator/al;->hasNext:Z

    .line 28
    iget-boolean v0, p0, Lcom/annimon/stream/operator/al;->hasNext:Z

    if-eqz v0, :cond_1

    .line 29
    iget-object v0, p0, Lcom/annimon/stream/operator/al;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->next()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 30
    iget-object v1, p0, Lcom/annimon/stream/operator/al;->ati:Ldef/iy;

    iget v2, p0, Lcom/annimon/stream/operator/al;->asu:I

    invoke-interface {v1, v2, v0}, Ldef/iy;->applyAsInt(II)I

    move-result v0

    iput v0, p0, Lcom/annimon/stream/operator/al;->asu:I

    :cond_1
    return-void
.end method
