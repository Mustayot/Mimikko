.class public Lcom/aleaf/eleastictyview/ElasticityNestScrollView;
.super Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;
.source "ElasticityNestScrollView.java"

# interfaces
.implements Lcom/aleaf/eleastictyview/d;


# instance fields
.field protected lE:Lcom/aleaf/eleastictyview/c;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 18
    invoke-direct {p0, p1, v0}, Lcom/aleaf/eleastictyview/ElasticityNestScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 22
    invoke-direct {p0, p1, p2, v0}, Lcom/aleaf/eleastictyview/ElasticityNestScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 26
    invoke-direct {p0, p1, p2, p3}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 28
    new-instance p1, Lcom/aleaf/eleastictyview/c;

    invoke-direct {p1, p0}, Lcom/aleaf/eleastictyview/c;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lcom/aleaf/eleastictyview/ElasticityNestScrollView;->lE:Lcom/aleaf/eleastictyview/c;

    .line 29
    iget-object p1, p0, Lcom/aleaf/eleastictyview/ElasticityNestScrollView;->lE:Lcom/aleaf/eleastictyview/c;

    invoke-virtual {p1, p2, p3}, Lcom/aleaf/eleastictyview/c;->a(Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method public absorbGlows(II)V
    .locals 1

    .line 64
    invoke-super {p0, p1, p2}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->absorbGlows(II)V

    .line 65
    iget-object v0, p0, Lcom/aleaf/eleastictyview/ElasticityNestScrollView;->lE:Lcom/aleaf/eleastictyview/c;

    invoke-virtual {v0, p1, p2}, Lcom/aleaf/eleastictyview/c;->absorbGlows(II)V

    return-void
.end method

.method public b(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 87
    invoke-super {p0, p1}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public c(Landroid/graphics/Canvas;)V
    .locals 0

    .line 82
    invoke-super {p0, p1}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 1
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "MissingSuperCall"
        }
    .end annotation

    .line 72
    iget-object v0, p0, Lcom/aleaf/eleastictyview/ElasticityNestScrollView;->lE:Lcom/aleaf/eleastictyview/c;

    invoke-virtual {v0, p1}, Lcom/aleaf/eleastictyview/c;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public ej()Z
    .locals 1

    .line 77
    iget-boolean v0, p0, Lcom/aleaf/eleastictyview/ElasticityNestScrollView;->mIsBeingDragged:Z

    return v0
.end method

.method public ek()V
    .locals 0

    .line 92
    invoke-super {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->awakenScrollBars()Z

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 52
    invoke-super {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->onDetachedFromWindow()V

    .line 53
    iget-object v0, p0, Lcom/aleaf/eleastictyview/ElasticityNestScrollView;->lE:Lcom/aleaf/eleastictyview/c;

    invoke-virtual {v0}, Lcom/aleaf/eleastictyview/c;->onDetachedFromWindow()V

    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/aleaf/eleastictyview/ElasticityNestScrollView;->lE:Lcom/aleaf/eleastictyview/c;

    invoke-virtual {v0}, Lcom/aleaf/eleastictyview/c;->eo()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/aleaf/eleastictyview/ElasticityNestScrollView;->lE:Lcom/aleaf/eleastictyview/c;

    .line 35
    invoke-virtual {v0, p1}, Lcom/aleaf/eleastictyview/c;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 38
    :cond_0
    invoke-super {p0, p1}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 58
    invoke-super {p0, p1, p2, p3, p4}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->onSizeChanged(IIII)V

    .line 59
    iget-object p1, p0, Lcom/aleaf/eleastictyview/ElasticityNestScrollView;->lE:Lcom/aleaf/eleastictyview/c;

    invoke-virtual {p1}, Lcom/aleaf/eleastictyview/c;->eq()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/aleaf/eleastictyview/ElasticityNestScrollView;->lE:Lcom/aleaf/eleastictyview/c;

    invoke-virtual {v0}, Lcom/aleaf/eleastictyview/c;->eo()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/aleaf/eleastictyview/ElasticityNestScrollView;->lE:Lcom/aleaf/eleastictyview/c;

    .line 44
    invoke-virtual {v0, p1}, Lcom/aleaf/eleastictyview/c;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 47
    :cond_0
    invoke-super {p0, p1}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
