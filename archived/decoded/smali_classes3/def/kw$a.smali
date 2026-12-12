.class public abstract Ldef/kw$a;
.super Ldef/kx$a;
.source "PrimitiveExtIterator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/kw;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "a"
.end annotation


# instance fields
.field protected ast:D

.field protected hasNext:Z

.field protected isInit:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 76
    invoke-direct {p0}, Ldef/kx$a;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 83
    iget-boolean v0, p0, Ldef/kw$a;->isInit:Z

    if-nez v0, :cond_0

    .line 85
    invoke-virtual {p0}, Ldef/kw$a;->vw()V

    const/4 v0, 0x1

    .line 86
    iput-boolean v0, p0, Ldef/kw$a;->isInit:Z

    .line 88
    :cond_0
    iget-boolean v0, p0, Ldef/kw$a;->hasNext:Z

    return v0
.end method

.method public nextDouble()D
    .locals 2

    .line 93
    iget-boolean v0, p0, Ldef/kw$a;->isInit:Z

    if-nez v0, :cond_0

    .line 95
    invoke-virtual {p0}, Ldef/kw$a;->hasNext()Z

    .line 97
    :cond_0
    iget-boolean v0, p0, Ldef/kw$a;->hasNext:Z

    if-eqz v0, :cond_1

    .line 100
    iget-wide v0, p0, Ldef/kw$a;->ast:D

    .line 101
    invoke-virtual {p0}, Ldef/kw$a;->vw()V

    return-wide v0

    .line 98
    :cond_1
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method protected abstract vw()V
.end method
