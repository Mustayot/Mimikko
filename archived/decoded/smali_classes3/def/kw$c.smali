.class public abstract Ldef/kw$c;
.super Ldef/kx$c;
.source "PrimitiveExtIterator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/kw;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "c"
.end annotation


# instance fields
.field protected asv:J

.field protected hasNext:Z

.field protected isInit:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ldef/kx$c;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 51
    iget-boolean v0, p0, Ldef/kw$c;->isInit:Z

    if-nez v0, :cond_0

    .line 53
    invoke-virtual {p0}, Ldef/kw$c;->vw()V

    const/4 v0, 0x1

    .line 54
    iput-boolean v0, p0, Ldef/kw$c;->isInit:Z

    .line 56
    :cond_0
    iget-boolean v0, p0, Ldef/kw$c;->hasNext:Z

    return v0
.end method

.method public nextLong()J
    .locals 2

    .line 61
    iget-boolean v0, p0, Ldef/kw$c;->isInit:Z

    if-nez v0, :cond_0

    .line 63
    invoke-virtual {p0}, Ldef/kw$c;->hasNext()Z

    .line 65
    :cond_0
    iget-boolean v0, p0, Ldef/kw$c;->hasNext:Z

    if-eqz v0, :cond_1

    .line 68
    iget-wide v0, p0, Ldef/kw$c;->asv:J

    .line 69
    invoke-virtual {p0}, Ldef/kw$c;->vw()V

    return-wide v0

    .line 66
    :cond_1
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method protected abstract vw()V
.end method
