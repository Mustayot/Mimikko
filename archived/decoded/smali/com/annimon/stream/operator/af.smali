.class public Lcom/annimon/stream/operator/af;
.super Ldef/kx$c;
.source "IntMapToLong.java"


# instance fields
.field private final aqt:Ldef/kx$b;

.field private final atf:Ldef/je;


# direct methods
.method public constructor <init>(Ldef/kx$b;Ldef/je;)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ldef/kx$c;-><init>()V

    .line 12
    iput-object p1, p0, Lcom/annimon/stream/operator/af;->aqt:Ldef/kx$b;

    .line 13
    iput-object p2, p0, Lcom/annimon/stream/operator/af;->atf:Ldef/je;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/annimon/stream/operator/af;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->hasNext()Z

    move-result v0

    return v0
.end method

.method public nextLong()J
    .locals 2

    .line 23
    iget-object v0, p0, Lcom/annimon/stream/operator/af;->atf:Ldef/je;

    iget-object v1, p0, Lcom/annimon/stream/operator/af;->aqt:Ldef/kx$b;

    invoke-virtual {v1}, Ldef/kx$b;->nextInt()I

    move-result v1

    invoke-interface {v0, v1}, Ldef/je;->applyAsLong(I)J

    move-result-wide v0

    return-wide v0
.end method
