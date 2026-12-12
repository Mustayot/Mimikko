.class public Lcom/annimon/stream/operator/ae;
.super Ldef/kx$a;
.source "IntMapToDouble.java"


# instance fields
.field private final aqt:Ldef/kx$b;

.field private final ate:Ldef/jd;


# direct methods
.method public constructor <init>(Ldef/kx$b;Ldef/jd;)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ldef/kx$a;-><init>()V

    .line 12
    iput-object p1, p0, Lcom/annimon/stream/operator/ae;->aqt:Ldef/kx$b;

    .line 13
    iput-object p2, p0, Lcom/annimon/stream/operator/ae;->ate:Ldef/jd;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/annimon/stream/operator/ae;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->hasNext()Z

    move-result v0

    return v0
.end method

.method public nextDouble()D
    .locals 2

    .line 23
    iget-object v0, p0, Lcom/annimon/stream/operator/ae;->ate:Ldef/jd;

    iget-object v1, p0, Lcom/annimon/stream/operator/ae;->aqt:Ldef/kx$b;

    invoke-virtual {v1}, Ldef/kx$b;->nextInt()I

    move-result v1

    invoke-interface {v0, v1}, Ldef/jd;->applyAsDouble(I)D

    move-result-wide v0

    return-wide v0
.end method
