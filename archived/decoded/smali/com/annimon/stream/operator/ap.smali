.class public Lcom/annimon/stream/operator/ap;
.super Ldef/kw$b;
.source "IntTakeWhile.java"


# instance fields
.field private final aqt:Ldef/kx$b;

.field private final asX:Ldef/jb;


# direct methods
.method public constructor <init>(Ldef/kx$b;Ldef/jb;)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ldef/kw$b;-><init>()V

    .line 13
    iput-object p1, p0, Lcom/annimon/stream/operator/ap;->aqt:Ldef/kx$b;

    .line 14
    iput-object p2, p0, Lcom/annimon/stream/operator/ap;->asX:Ldef/jb;

    return-void
.end method


# virtual methods
.method protected vw()V
    .locals 2

    .line 19
    iget-object v0, p0, Lcom/annimon/stream/operator/ap;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/annimon/stream/operator/ap;->asX:Ldef/jb;

    iget-object v1, p0, Lcom/annimon/stream/operator/ap;->aqt:Ldef/kx$b;

    .line 20
    invoke-virtual {v1}, Ldef/kx$b;->next()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p0, Lcom/annimon/stream/operator/ap;->asu:I

    invoke-interface {v0, v1}, Ldef/jb;->test(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/annimon/stream/operator/ap;->hasNext:Z

    return-void
.end method
