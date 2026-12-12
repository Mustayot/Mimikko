.class public Lcom/annimon/stream/operator/aj;
.super Ldef/kx$b;
.source "IntSample.java"


# instance fields
.field private final aqt:Ldef/kx$b;

.field private final asM:I


# direct methods
.method public constructor <init>(Ldef/kx$b;I)V
    .locals 0

    .line 10
    invoke-direct {p0}, Ldef/kx$b;-><init>()V

    .line 11
    iput-object p1, p0, Lcom/annimon/stream/operator/aj;->aqt:Ldef/kx$b;

    .line 12
    iput p2, p0, Lcom/annimon/stream/operator/aj;->asM:I

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 17
    iget-object v0, p0, Lcom/annimon/stream/operator/aj;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->hasNext()Z

    move-result v0

    return v0
.end method

.method public nextInt()I
    .locals 3

    .line 22
    iget-object v0, p0, Lcom/annimon/stream/operator/aj;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->nextInt()I

    move-result v0

    const/4 v1, 0x1

    .line 24
    :goto_0
    iget v2, p0, Lcom/annimon/stream/operator/aj;->asM:I

    if-ge v1, v2, :cond_0

    iget-object v2, p0, Lcom/annimon/stream/operator/aj;->aqt:Ldef/kx$b;

    invoke-virtual {v2}, Ldef/kx$b;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 25
    iget-object v2, p0, Lcom/annimon/stream/operator/aj;->aqt:Ldef/kx$b;

    invoke-virtual {v2}, Ldef/kx$b;->nextInt()I

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return v0
.end method
