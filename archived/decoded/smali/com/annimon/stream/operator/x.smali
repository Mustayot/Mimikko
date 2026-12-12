.class public Lcom/annimon/stream/operator/x;
.super Ldef/kw$b;
.source "IntDropWhile.java"


# instance fields
.field private final aqt:Ldef/kx$b;

.field private final asX:Ldef/jb;


# direct methods
.method public constructor <init>(Ldef/kx$b;Ldef/jb;)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ldef/kw$b;-><init>()V

    .line 13
    iput-object p1, p0, Lcom/annimon/stream/operator/x;->aqt:Ldef/kx$b;

    .line 14
    iput-object p2, p0, Lcom/annimon/stream/operator/x;->asX:Ldef/jb;

    return-void
.end method


# virtual methods
.method protected vw()V
    .locals 2

    .line 19
    iget-boolean v0, p0, Lcom/annimon/stream/operator/x;->isInit:Z

    if-nez v0, :cond_1

    .line 21
    :cond_0
    iget-object v0, p0, Lcom/annimon/stream/operator/x;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->hasNext()Z

    move-result v0

    iput-boolean v0, p0, Lcom/annimon/stream/operator/x;->hasNext:Z

    if-eqz v0, :cond_1

    .line 22
    iget-object v0, p0, Lcom/annimon/stream/operator/x;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->next()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/annimon/stream/operator/x;->asu:I

    .line 23
    iget-object v0, p0, Lcom/annimon/stream/operator/x;->asX:Ldef/jb;

    iget v1, p0, Lcom/annimon/stream/operator/x;->asu:I

    invoke-interface {v0, v1}, Ldef/jb;->test(I)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 29
    :cond_1
    iget-boolean v0, p0, Lcom/annimon/stream/operator/x;->hasNext:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/annimon/stream/operator/x;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/annimon/stream/operator/x;->hasNext:Z

    .line 30
    iget-boolean v0, p0, Lcom/annimon/stream/operator/x;->hasNext:Z

    if-nez v0, :cond_3

    return-void

    .line 32
    :cond_3
    iget-object v0, p0, Lcom/annimon/stream/operator/x;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->next()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/annimon/stream/operator/x;->asu:I

    return-void
.end method
