.class public Lcom/annimon/stream/operator/aa;
.super Ldef/kx$b;
.source "IntGenerate.java"


# instance fields
.field private final atb:Ldef/jc;


# direct methods
.method public constructor <init>(Ldef/jc;)V
    .locals 0

    .line 10
    invoke-direct {p0}, Ldef/kx$b;-><init>()V

    .line 11
    iput-object p1, p0, Lcom/annimon/stream/operator/aa;->atb:Ldef/jc;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public nextInt()I
    .locals 1

    .line 21
    iget-object v0, p0, Lcom/annimon/stream/operator/aa;->atb:Ldef/jc;

    invoke-interface {v0}, Ldef/jc;->getAsInt()I

    move-result v0

    return v0
.end method
