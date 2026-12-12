.class public Lcom/annimon/stream/operator/w;
.super Ldef/kx$b;
.source "IntConcat.java"


# instance fields
.field private final asV:Ldef/kx$b;

.field private final asW:Ldef/kx$b;

.field private asz:Z


# direct methods
.method public constructor <init>(Ldef/kx$b;Ldef/kx$b;)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ldef/kx$b;-><init>()V

    .line 12
    iput-object p1, p0, Lcom/annimon/stream/operator/w;->asV:Ldef/kx$b;

    .line 13
    iput-object p2, p0, Lcom/annimon/stream/operator/w;->asW:Ldef/kx$b;

    const/4 p1, 0x1

    .line 14
    iput-boolean p1, p0, Lcom/annimon/stream/operator/w;->asz:Z

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 19
    iget-boolean v0, p0, Lcom/annimon/stream/operator/w;->asz:Z

    if-eqz v0, :cond_1

    .line 20
    iget-object v0, p0, Lcom/annimon/stream/operator/w;->asV:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    .line 23
    iput-boolean v0, p0, Lcom/annimon/stream/operator/w;->asz:Z

    .line 25
    :cond_1
    iget-object v0, p0, Lcom/annimon/stream/operator/w;->asW:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->hasNext()Z

    move-result v0

    return v0
.end method

.method public nextInt()I
    .locals 1

    .line 30
    iget-boolean v0, p0, Lcom/annimon/stream/operator/w;->asz:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/annimon/stream/operator/w;->asV:Ldef/kx$b;

    :goto_0
    invoke-virtual {v0}, Ldef/kx$b;->nextInt()I

    move-result v0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/annimon/stream/operator/w;->asW:Ldef/kx$b;

    goto :goto_0

    :goto_1
    return v0
.end method
