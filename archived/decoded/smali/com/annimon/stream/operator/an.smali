.class public Lcom/annimon/stream/operator/an;
.super Ldef/kw$b;
.source "IntSorted.java"


# instance fields
.field private final aqt:Ldef/kx$b;

.field private atj:[I

.field private index:I


# direct methods
.method public constructor <init>(Ldef/kx$b;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ldef/kw$b;-><init>()V

    .line 15
    iput-object p1, p0, Lcom/annimon/stream/operator/an;->aqt:Ldef/kx$b;

    const/4 p1, 0x0

    .line 16
    iput p1, p0, Lcom/annimon/stream/operator/an;->index:I

    return-void
.end method


# virtual methods
.method protected vw()V
    .locals 3

    .line 21
    iget-boolean v0, p0, Lcom/annimon/stream/operator/an;->isInit:Z

    if-nez v0, :cond_0

    .line 22
    iget-object v0, p0, Lcom/annimon/stream/operator/an;->aqt:Ldef/kx$b;

    invoke-static {v0}, Ldef/kp;->b(Ldef/kx$b;)[I

    move-result-object v0

    iput-object v0, p0, Lcom/annimon/stream/operator/an;->atj:[I

    .line 23
    iget-object v0, p0, Lcom/annimon/stream/operator/an;->atj:[I

    invoke-static {v0}, Ljava/util/Arrays;->sort([I)V

    .line 25
    :cond_0
    iget v0, p0, Lcom/annimon/stream/operator/an;->index:I

    iget-object v1, p0, Lcom/annimon/stream/operator/an;->atj:[I

    array-length v1, v1

    if-ge v0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/annimon/stream/operator/an;->hasNext:Z

    .line 26
    iget-boolean v0, p0, Lcom/annimon/stream/operator/an;->hasNext:Z

    if-eqz v0, :cond_2

    .line 27
    iget-object v0, p0, Lcom/annimon/stream/operator/an;->atj:[I

    iget v1, p0, Lcom/annimon/stream/operator/an;->index:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/annimon/stream/operator/an;->index:I

    aget v0, v0, v1

    iput v0, p0, Lcom/annimon/stream/operator/an;->asu:I

    :cond_2
    return-void
.end method
