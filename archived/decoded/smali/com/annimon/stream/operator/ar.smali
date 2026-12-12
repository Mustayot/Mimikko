.class public Lcom/annimon/stream/operator/ar;
.super Ldef/kx$c;
.source "LongConcat.java"


# instance fields
.field private asz:Z

.field private final atm:Ldef/kx$c;

.field private final atn:Ldef/kx$c;


# direct methods
.method public constructor <init>(Ldef/kx$c;Ldef/kx$c;)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ldef/kx$c;-><init>()V

    .line 12
    iput-object p1, p0, Lcom/annimon/stream/operator/ar;->atm:Ldef/kx$c;

    .line 13
    iput-object p2, p0, Lcom/annimon/stream/operator/ar;->atn:Ldef/kx$c;

    const/4 p1, 0x1

    .line 14
    iput-boolean p1, p0, Lcom/annimon/stream/operator/ar;->asz:Z

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 19
    iget-boolean v0, p0, Lcom/annimon/stream/operator/ar;->asz:Z

    if-eqz v0, :cond_1

    .line 20
    iget-object v0, p0, Lcom/annimon/stream/operator/ar;->atm:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    .line 23
    iput-boolean v0, p0, Lcom/annimon/stream/operator/ar;->asz:Z

    .line 25
    :cond_1
    iget-object v0, p0, Lcom/annimon/stream/operator/ar;->atn:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->hasNext()Z

    move-result v0

    return v0
.end method

.method public nextLong()J
    .locals 2

    .line 30
    iget-boolean v0, p0, Lcom/annimon/stream/operator/ar;->asz:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/annimon/stream/operator/ar;->atm:Ldef/kx$c;

    :goto_0
    invoke-virtual {v0}, Ldef/kx$c;->nextLong()J

    move-result-wide v0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/annimon/stream/operator/ar;->atn:Ldef/kx$c;

    goto :goto_0

    :goto_1
    return-wide v0
.end method
