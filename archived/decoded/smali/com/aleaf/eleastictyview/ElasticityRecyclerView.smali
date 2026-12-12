.class public Lcom/aleaf/eleastictyview/ElasticityRecyclerView;
.super Landroid/support/v7/widget/AbsorbRecyclerView;
.source "ElasticityRecyclerView.java"

# interfaces
.implements Lcom/aleaf/eleastictyview/d;


# instance fields
.field protected lF:Lcom/aleaf/eleastictyview/b;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 21
    invoke-direct {p0, p1, v0}, Lcom/aleaf/eleastictyview/ElasticityRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 25
    invoke-direct {p0, p1, p2, v0}, Lcom/aleaf/eleastictyview/ElasticityRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 29
    invoke-direct {p0, p1, p2, p3}, Landroid/support/v7/widget/AbsorbRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 31
    new-instance p1, Lcom/aleaf/eleastictyview/b;

    invoke-direct {p1, p0}, Lcom/aleaf/eleastictyview/b;-><init>(Landroid/support/v7/widget/RecyclerView;)V

    iput-object p1, p0, Lcom/aleaf/eleastictyview/ElasticityRecyclerView;->lF:Lcom/aleaf/eleastictyview/b;

    .line 32
    iget-object p1, p0, Lcom/aleaf/eleastictyview/ElasticityRecyclerView;->lF:Lcom/aleaf/eleastictyview/b;

    invoke-virtual {p1, p2, p3}, Lcom/aleaf/eleastictyview/b;->a(Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method public absorbGlows(II)V
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/aleaf/eleastictyview/ElasticityRecyclerView;->lF:Lcom/aleaf/eleastictyview/b;

    invoke-virtual {v0, p1, p2}, Lcom/aleaf/eleastictyview/b;->absorbGlows(II)V

    return-void
.end method

.method public b(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 92
    invoke-super {p0, p1}, Landroid/support/v7/widget/AbsorbRecyclerView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public c(Landroid/graphics/Canvas;)V
    .locals 0

    .line 87
    invoke-super {p0, p1}, Landroid/support/v7/widget/AbsorbRecyclerView;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 1
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "MissingSuperCall"
        }
    .end annotation

    .line 71
    iget-object v0, p0, Lcom/aleaf/eleastictyview/ElasticityRecyclerView;->lF:Lcom/aleaf/eleastictyview/b;

    invoke-virtual {v0, p1}, Lcom/aleaf/eleastictyview/b;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public ej()Z
    .locals 2

    .line 82
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/ElasticityRecyclerView;->getScrollState()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public ek()V
    .locals 0

    .line 97
    invoke-super {p0}, Landroid/support/v7/widget/AbsorbRecyclerView;->awakenScrollBars()Z

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 102
    invoke-super {p0}, Landroid/support/v7/widget/AbsorbRecyclerView;->onDetachedFromWindow()V

    .line 103
    iget-object v0, p0, Lcom/aleaf/eleastictyview/ElasticityRecyclerView;->lF:Lcom/aleaf/eleastictyview/b;

    invoke-virtual {v0}, Lcom/aleaf/eleastictyview/b;->onDetachedFromWindow()V

    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/aleaf/eleastictyview/ElasticityRecyclerView;->lF:Lcom/aleaf/eleastictyview/b;

    invoke-virtual {v0}, Lcom/aleaf/eleastictyview/b;->eo()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/aleaf/eleastictyview/ElasticityRecyclerView;->lF:Lcom/aleaf/eleastictyview/b;

    .line 47
    invoke-virtual {v0, p1}, Lcom/aleaf/eleastictyview/b;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 50
    :cond_0
    invoke-super {p0, p1}, Landroid/support/v7/widget/AbsorbRecyclerView;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 64
    invoke-super {p0, p1, p2, p3, p4}, Landroid/support/v7/widget/AbsorbRecyclerView;->onSizeChanged(IIII)V

    .line 65
    iget-object p1, p0, Lcom/aleaf/eleastictyview/ElasticityRecyclerView;->lF:Lcom/aleaf/eleastictyview/b;

    invoke-virtual {p1}, Lcom/aleaf/eleastictyview/b;->eq()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/aleaf/eleastictyview/ElasticityRecyclerView;->lF:Lcom/aleaf/eleastictyview/b;

    invoke-virtual {v0}, Lcom/aleaf/eleastictyview/b;->eo()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/aleaf/eleastictyview/ElasticityRecyclerView;->lF:Lcom/aleaf/eleastictyview/b;

    .line 56
    invoke-virtual {v0, p1}, Lcom/aleaf/eleastictyview/b;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 59
    :cond_0
    invoke-super {p0, p1}, Landroid/support/v7/widget/AbsorbRecyclerView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V
    .locals 1

    .line 37
    invoke-super {p0, p1}, Landroid/support/v7/widget/AbsorbRecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 38
    iget-object v0, p0, Lcom/aleaf/eleastictyview/ElasticityRecyclerView;->lF:Lcom/aleaf/eleastictyview/b;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 39
    iget-object v0, p0, Lcom/aleaf/eleastictyview/ElasticityRecyclerView;->lF:Lcom/aleaf/eleastictyview/b;

    invoke-virtual {p1}, Landroid/support/v7/widget/RecyclerView$LayoutManager;->canScrollHorizontally()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Lcom/aleaf/eleastictyview/b;->setOrientation(I)V

    :cond_0
    return-void
.end method
