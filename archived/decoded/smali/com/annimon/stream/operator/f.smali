.class public Lcom/annimon/stream/operator/f;
.super Ldef/kx$a;
.source "DoubleGenerate.java"


# instance fields
.field private final asF:Ldef/io;


# direct methods
.method public constructor <init>(Ldef/io;)V
    .locals 0

    .line 10
    invoke-direct {p0}, Ldef/kx$a;-><init>()V

    .line 11
    iput-object p1, p0, Lcom/annimon/stream/operator/f;->asF:Ldef/io;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public nextDouble()D
    .locals 2

    .line 21
    iget-object v0, p0, Lcom/annimon/stream/operator/f;->asF:Ldef/io;

    invoke-interface {v0}, Ldef/io;->getAsDouble()D

    move-result-wide v0

    return-wide v0
.end method
