.class public Lcom/annimon/stream/operator/av;
.super Ldef/kx$c;
.source "LongGenerate.java"


# instance fields
.field private final ats:Ldef/jk;


# direct methods
.method public constructor <init>(Ldef/jk;)V
    .locals 0

    .line 10
    invoke-direct {p0}, Ldef/kx$c;-><init>()V

    .line 11
    iput-object p1, p0, Lcom/annimon/stream/operator/av;->ats:Ldef/jk;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public nextLong()J
    .locals 2

    .line 21
    iget-object v0, p0, Lcom/annimon/stream/operator/av;->ats:Ldef/jk;

    invoke-interface {v0}, Ldef/jk;->getAsLong()J

    move-result-wide v0

    return-wide v0
.end method
