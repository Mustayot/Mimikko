.class public abstract Ldef/af;
.super Ljava/lang/Object;
.source "BaseKeyframeAnimation.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/af$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "A:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private eD:F

.field private hv:Z

.field private final hw:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Ldef/dp<",
            "TK;>;>;"
        }
    .end annotation
.end field

.field protected hx:Ldef/dy;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/dy<",
            "TA;>;"
        }
    .end annotation
.end field

.field private hy:Ldef/dp;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/dp<",
            "TK;>;"
        }
    .end annotation
.end field

.field final listeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/af$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Ldef/dp<",
            "TK;>;>;)V"
        }
    .end annotation

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/af;->listeners:Ljava/util/List;

    const/4 v0, 0x0

    .line 23
    iput-boolean v0, p0, Ldef/af;->hv:Z

    const/4 v0, 0x0

    .line 26
    iput v0, p0, Ldef/af;->eD:F

    .line 32
    iput-object p1, p0, Ldef/af;->hw:Ljava/util/List;

    return-void
.end method

.method private cd()Ldef/dp;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/dp<",
            "TK;>;"
        }
    .end annotation

    .line 65
    iget-object v0, p0, Ldef/af;->hy:Ldef/dp;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/af;->hy:Ldef/dp;

    iget v1, p0, Ldef/af;->eD:F

    invoke-virtual {v0, v1}, Ldef/dp;->h(F)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 66
    iget-object v0, p0, Ldef/af;->hy:Ldef/dp;

    return-object v0

    .line 69
    :cond_0
    iget-object v0, p0, Ldef/af;->hw:Ljava/util/List;

    iget-object v1, p0, Ldef/af;->hw:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/dp;

    .line 70
    iget v1, p0, Ldef/af;->eD:F

    invoke-virtual {v0}, Ldef/dp;->dz()F

    move-result v2

    cmpg-float v1, v1, v2

    if-gez v1, :cond_2

    .line 71
    iget-object v1, p0, Ldef/af;->hw:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-ltz v1, :cond_2

    .line 72
    iget-object v0, p0, Ldef/af;->hw:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/dp;

    .line 73
    iget v2, p0, Ldef/af;->eD:F

    invoke-virtual {v0, v2}, Ldef/dp;->h(F)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 79
    :cond_2
    :goto_1
    iput-object v0, p0, Ldef/af;->hy:Ldef/dp;

    return-object v0
.end method

.method private cf()F
    .locals 2

    .line 106
    invoke-direct {p0}, Ldef/af;->cd()Ldef/dp;

    move-result-object v0

    .line 107
    invoke-virtual {v0}, Ldef/dp;->ec()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x0

    return v0

    .line 111
    :cond_0
    iget-object v0, v0, Ldef/dp;->lp:Landroid/view/animation/Interpolator;

    invoke-virtual {p0}, Ldef/af;->ce()F

    move-result v1

    invoke-interface {v0, v1}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v0

    return v0
.end method

.method private cg()F
    .locals 2
    .annotation build Landroid/support/annotation/FloatRange;
        from = 0.0
        to = 1.0
    .end annotation

    .line 116
    iget-object v0, p0, Ldef/af;->hw:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ldef/af;->hw:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/dp;

    invoke-virtual {v0}, Ldef/dp;->dz()F

    move-result v0

    :goto_0
    return v0
.end method


# virtual methods
.method abstract a(Ldef/dp;F)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/dp<",
            "TK;>;F)TA;"
        }
    .end annotation
.end method

.method public a(Ldef/dy;)V
    .locals 2
    .param p1    # Ldef/dy;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/dy<",
            "TA;>;)V"
        }
    .end annotation

    .line 133
    iget-object v0, p0, Ldef/af;->hx:Ldef/dy;

    if-eqz v0, :cond_0

    .line 134
    iget-object v0, p0, Ldef/af;->hx:Ldef/dy;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ldef/dy;->b(Ldef/af;)V

    .line 136
    :cond_0
    iput-object p1, p0, Ldef/af;->hx:Ldef/dy;

    if-eqz p1, :cond_1

    .line 138
    invoke-virtual {p1, p0}, Ldef/dy;->b(Ldef/af;)V

    :cond_1
    return-void
.end method

.method public b(Ldef/af$a;)V
    .locals 1

    .line 40
    iget-object v0, p0, Ldef/af;->listeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public bH()V
    .locals 2

    const/4 v0, 0x0

    .line 59
    :goto_0
    iget-object v1, p0, Ldef/af;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 60
    iget-object v1, p0, Ldef/af;->listeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/af$a;

    invoke-interface {v1}, Ldef/af$a;->bP()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public cc()V
    .locals 1

    const/4 v0, 0x1

    .line 36
    iput-boolean v0, p0, Ldef/af;->hv:Z

    return-void
.end method

.method ce()F
    .locals 3

    .line 88
    iget-boolean v0, p0, Ldef/af;->hv:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 92
    :cond_0
    invoke-direct {p0}, Ldef/af;->cd()Ldef/dp;

    move-result-object v0

    .line 93
    invoke-virtual {v0}, Ldef/dp;->ec()Z

    move-result v2

    if-eqz v2, :cond_1

    return v1

    .line 96
    :cond_1
    iget v1, p0, Ldef/af;->eD:F

    invoke-virtual {v0}, Ldef/dp;->dz()F

    move-result v2

    sub-float/2addr v1, v2

    .line 97
    invoke-virtual {v0}, Ldef/dp;->ch()F

    move-result v2

    invoke-virtual {v0}, Ldef/dp;->dz()F

    move-result v0

    sub-float/2addr v2, v0

    div-float/2addr v1, v2

    return v1
.end method

.method ch()F
    .locals 2
    .annotation build Landroid/support/annotation/FloatRange;
        from = 0.0
        to = 1.0
    .end annotation

    .line 121
    iget-object v0, p0, Ldef/af;->hw:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ldef/af;->hw:Ljava/util/List;

    iget-object v1, p0, Ldef/af;->hw:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/dp;

    invoke-virtual {v0}, Ldef/dp;->ch()F

    move-result v0

    :goto_0
    return v0
.end method

.method public getProgress()F
    .locals 1

    .line 129
    iget v0, p0, Ldef/af;->eD:F

    return v0
.end method

.method public getValue()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TA;"
        }
    .end annotation

    .line 125
    invoke-direct {p0}, Ldef/af;->cd()Ldef/dp;

    move-result-object v0

    invoke-direct {p0}, Ldef/af;->cf()F

    move-result v1

    invoke-virtual {p0, v0, v1}, Ldef/af;->a(Ldef/dp;F)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public setProgress(F)V
    .locals 1
    .param p1    # F
        .annotation build Landroid/support/annotation/FloatRange;
            from = 0.0
            to = 1.0
        .end annotation
    .end param

    .line 44
    invoke-direct {p0}, Ldef/af;->cg()F

    move-result v0

    cmpg-float v0, p1, v0

    if-gez v0, :cond_0

    .line 45
    invoke-direct {p0}, Ldef/af;->cg()F

    move-result p1

    goto :goto_0

    .line 46
    :cond_0
    invoke-virtual {p0}, Ldef/af;->ch()F

    move-result v0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_1

    .line 47
    invoke-virtual {p0}, Ldef/af;->ch()F

    move-result p1

    .line 50
    :cond_1
    :goto_0
    iget v0, p0, Ldef/af;->eD:F

    cmpl-float v0, p1, v0

    if-nez v0, :cond_2

    return-void

    .line 53
    :cond_2
    iput p1, p0, Ldef/af;->eD:F

    .line 55
    invoke-virtual {p0}, Ldef/af;->bH()V

    return-void
.end method
