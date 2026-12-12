.class public Lcom/annimon/stream/operator/ah;
.super Ldef/kx$b;
.source "IntPeek.java"


# instance fields
.field private final aqt:Ldef/kx$b;

.field private final atg:Ldef/iz;


# direct methods
.method public constructor <init>(Ldef/kx$b;Ldef/iz;)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ldef/kx$b;-><init>()V

    .line 12
    iput-object p1, p0, Lcom/annimon/stream/operator/ah;->aqt:Ldef/kx$b;

    .line 13
    iput-object p2, p0, Lcom/annimon/stream/operator/ah;->atg:Ldef/iz;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/annimon/stream/operator/ah;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->hasNext()Z

    move-result v0

    return v0
.end method

.method public nextInt()I
    .locals 2

    .line 23
    iget-object v0, p0, Lcom/annimon/stream/operator/ah;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->nextInt()I

    move-result v0

    .line 24
    iget-object v1, p0, Lcom/annimon/stream/operator/ah;->atg:Ldef/iz;

    invoke-interface {v1, v0}, Ldef/iz;->accept(I)V

    return v0
.end method
