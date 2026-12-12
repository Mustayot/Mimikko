.class public Ldef/au;
.super Ldef/af;
.source "ValueCallbackKeyframeAnimation.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "A:",
        "Ljava/lang/Object;",
        ">",
        "Ldef/af<",
        "TK;TA;>;"
    }
.end annotation


# instance fields
.field private final hS:Ldef/dq;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/dq<",
            "TA;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ldef/dy;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/dy<",
            "TA;>;)V"
        }
    .end annotation

    .line 13
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Ldef/af;-><init>(Ljava/util/List;)V

    .line 10
    new-instance v0, Ldef/dq;

    invoke-direct {v0}, Ldef/dq;-><init>()V

    iput-object v0, p0, Ldef/au;->hS:Ldef/dq;

    .line 14
    invoke-virtual {p0, p1}, Ldef/au;->a(Ldef/dy;)V

    return-void
.end method


# virtual methods
.method a(Ldef/dp;F)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/dp<",
            "TK;>;F)TA;"
        }
    .end annotation

    .line 38
    invoke-virtual {p0}, Ldef/au;->getValue()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bH()V
    .locals 1

    .line 26
    iget-object v0, p0, Ldef/au;->hx:Ldef/dy;

    if-eqz v0, :cond_0

    .line 27
    invoke-super {p0}, Ldef/af;->bH()V

    :cond_0
    return-void
.end method

.method ch()F
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method

.method public getValue()Ljava/lang/Object;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TA;"
        }
    .end annotation

    .line 33
    iget-object v0, p0, Ldef/au;->hx:Ldef/dy;

    .line 34
    invoke-virtual {p0}, Ldef/au;->getProgress()F

    move-result v5

    invoke-virtual {p0}, Ldef/au;->getProgress()F

    move-result v6

    invoke-virtual {p0}, Ldef/au;->getProgress()F

    move-result v7

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 33
    invoke-virtual/range {v0 .. v7}, Ldef/dy;->b(FFLjava/lang/Object;Ljava/lang/Object;FFF)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
