.class public Lcom/aleaf/eleastictyview/ElasticityRelativeLayoutLayout;
.super Landroid/widget/RelativeLayout;
.source "ElasticityRelativeLayoutLayout.java"

# interfaces
.implements Lcom/aleaf/eleastictyview/d;


# instance fields
.field protected lD:Lcom/aleaf/eleastictyview/e;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 22
    invoke-direct {p0, p1, v0}, Lcom/aleaf/eleastictyview/ElasticityRelativeLayoutLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 26
    invoke-direct {p0, p1, p2, v0}, Lcom/aleaf/eleastictyview/ElasticityRelativeLayoutLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 30
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 32
    new-instance p1, Lcom/aleaf/eleastictyview/e;

    invoke-direct {p1, p0}, Lcom/aleaf/eleastictyview/e;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lcom/aleaf/eleastictyview/ElasticityRelativeLayoutLayout;->lD:Lcom/aleaf/eleastictyview/e;

    .line 33
    iget-object p1, p0, Lcom/aleaf/eleastictyview/ElasticityRelativeLayoutLayout;->lD:Lcom/aleaf/eleastictyview/e;

    invoke-virtual {p1, p2, p3}, Lcom/aleaf/eleastictyview/e;->a(Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method public b(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 92
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public c(Landroid/graphics/Canvas;)V
    .locals 0

    .line 87
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 1
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "MissingSuperCall"
        }
    .end annotation

    .line 77
    iget-object v0, p0, Lcom/aleaf/eleastictyview/ElasticityRelativeLayoutLayout;->lD:Lcom/aleaf/eleastictyview/e;

    invoke-virtual {v0, p1}, Lcom/aleaf/eleastictyview/e;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public ej()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public ek()V
    .locals 0

    .line 97
    invoke-super {p0}, Landroid/widget/RelativeLayout;->awakenScrollBars()Z

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 64
    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    .line 65
    iget-object v0, p0, Lcom/aleaf/eleastictyview/ElasticityRelativeLayoutLayout;->lD:Lcom/aleaf/eleastictyview/e;

    invoke-virtual {v0}, Lcom/aleaf/eleastictyview/e;->onDetachedFromWindow()V

    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/aleaf/eleastictyview/ElasticityRelativeLayoutLayout;->lD:Lcom/aleaf/eleastictyview/e;

    invoke-virtual {v0}, Lcom/aleaf/eleastictyview/e;->eo()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/aleaf/eleastictyview/ElasticityRelativeLayoutLayout;->lD:Lcom/aleaf/eleastictyview/e;

    .line 46
    invoke-virtual {v0, p1}, Lcom/aleaf/eleastictyview/e;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 49
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 70
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/RelativeLayout;->onSizeChanged(IIII)V

    .line 71
    iget-object p1, p0, Lcom/aleaf/eleastictyview/ElasticityRelativeLayoutLayout;->lD:Lcom/aleaf/eleastictyview/e;

    invoke-virtual {p1}, Lcom/aleaf/eleastictyview/e;->eq()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/aleaf/eleastictyview/ElasticityRelativeLayoutLayout;->lD:Lcom/aleaf/eleastictyview/e;

    invoke-virtual {v0}, Lcom/aleaf/eleastictyview/e;->eo()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 56
    iget-object v0, p0, Lcom/aleaf/eleastictyview/ElasticityRelativeLayoutLayout;->lD:Lcom/aleaf/eleastictyview/e;

    invoke-virtual {v0, p1}, Lcom/aleaf/eleastictyview/e;->onTouchEvent(Landroid/view/MotionEvent;)Z

    const/4 p1, 0x1

    return p1

    .line 59
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public setOrientation(I)V
    .locals 3

    .line 37
    iget-object v0, p0, Lcom/aleaf/eleastictyview/ElasticityRelativeLayoutLayout;->lD:Lcom/aleaf/eleastictyview/e;

    if-eqz v0, :cond_0

    .line 38
    iget-object v0, p0, Lcom/aleaf/eleastictyview/ElasticityRelativeLayoutLayout;->lD:Lcom/aleaf/eleastictyview/e;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ElasticityRelativeLayoutLayout setOrientation="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/aleaf/eleastictyview/e;->H(Ljava/lang/String;)V

    .line 39
    iget-object v0, p0, Lcom/aleaf/eleastictyview/ElasticityRelativeLayoutLayout;->lD:Lcom/aleaf/eleastictyview/e;

    invoke-virtual {v0, p1}, Lcom/aleaf/eleastictyview/e;->setOrientation(I)V

    :cond_0
    return-void
.end method
