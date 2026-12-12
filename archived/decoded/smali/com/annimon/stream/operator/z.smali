.class public Lcom/annimon/stream/operator/z;
.super Ldef/kx$b;
.source "IntFlatMap.java"


# instance fields
.field private final aqt:Ldef/kx$b;

.field private final asY:Ldef/ja;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/ja<",
            "+",
            "Ldef/hs;",
            ">;"
        }
    .end annotation
.end field

.field private asZ:Ldef/kx$b;

.field private ata:Ldef/hs;


# direct methods
.method public constructor <init>(Ldef/kx$b;Ldef/ja;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/kx$b;",
            "Ldef/ja<",
            "+",
            "Ldef/hs;",
            ">;)V"
        }
    .end annotation

    .line 15
    invoke-direct {p0}, Ldef/kx$b;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/annimon/stream/operator/z;->aqt:Ldef/kx$b;

    .line 17
    iput-object p2, p0, Lcom/annimon/stream/operator/z;->asY:Ldef/ja;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 3

    .line 22
    iget-object v0, p0, Lcom/annimon/stream/operator/z;->asZ:Ldef/kx$b;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/annimon/stream/operator/z;->asZ:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    .line 25
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/annimon/stream/operator/z;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->hasNext()Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    .line 26
    iget-object v0, p0, Lcom/annimon/stream/operator/z;->ata:Ldef/hs;

    if-eqz v0, :cond_1

    .line 27
    iget-object v0, p0, Lcom/annimon/stream/operator/z;->ata:Ldef/hs;

    invoke-virtual {v0}, Ldef/hs;->close()V

    .line 28
    iput-object v2, p0, Lcom/annimon/stream/operator/z;->ata:Ldef/hs;

    .line 30
    :cond_1
    iget-object v0, p0, Lcom/annimon/stream/operator/z;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->nextInt()I

    move-result v0

    .line 31
    iget-object v2, p0, Lcom/annimon/stream/operator/z;->asY:Ldef/ja;

    invoke-interface {v2, v0}, Ldef/ja;->apply(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/hs;

    if-nez v0, :cond_2

    goto :goto_0

    .line 35
    :cond_2
    iput-object v0, p0, Lcom/annimon/stream/operator/z;->ata:Ldef/hs;

    .line 36
    invoke-virtual {v0}, Ldef/hs;->ur()Ldef/kx$b;

    move-result-object v2

    invoke-virtual {v2}, Ldef/kx$b;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 37
    invoke-virtual {v0}, Ldef/hs;->ur()Ldef/kx$b;

    move-result-object v0

    iput-object v0, p0, Lcom/annimon/stream/operator/z;->asZ:Ldef/kx$b;

    return v1

    .line 41
    :cond_3
    iget-object v0, p0, Lcom/annimon/stream/operator/z;->ata:Ldef/hs;

    if-eqz v0, :cond_4

    .line 42
    iget-object v0, p0, Lcom/annimon/stream/operator/z;->ata:Ldef/hs;

    invoke-virtual {v0}, Ldef/hs;->close()V

    .line 43
    iput-object v2, p0, Lcom/annimon/stream/operator/z;->ata:Ldef/hs;

    :cond_4
    const/4 v0, 0x0

    return v0
.end method

.method public nextInt()I
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/annimon/stream/operator/z;->asZ:Ldef/kx$b;

    if-eqz v0, :cond_0

    .line 53
    iget-object v0, p0, Lcom/annimon/stream/operator/z;->asZ:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->nextInt()I

    move-result v0

    return v0

    .line 51
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method
