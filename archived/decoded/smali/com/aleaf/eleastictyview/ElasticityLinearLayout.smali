.class public Lcom/aleaf/eleastictyview/ElasticityLinearLayout;
.super Landroid/widget/LinearLayout;
.source "ElasticityLinearLayout.java"

# interfaces
.implements Lcom/aleaf/eleastictyview/d;


# instance fields
.field protected lD:Lcom/aleaf/eleastictyview/e;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 19
    invoke-direct {p0, p1, v0}, Lcom/aleaf/eleastictyview/ElasticityLinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 23
    invoke-direct {p0, p1, p2, v0}, Lcom/aleaf/eleastictyview/ElasticityLinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 27
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 29
    new-instance p1, Lcom/aleaf/eleastictyview/e;

    invoke-direct {p1, p0}, Lcom/aleaf/eleastictyview/e;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lcom/aleaf/eleastictyview/ElasticityLinearLayout;->lD:Lcom/aleaf/eleastictyview/e;

    .line 30
    iget-object p1, p0, Lcom/aleaf/eleastictyview/ElasticityLinearLayout;->lD:Lcom/aleaf/eleastictyview/e;

    invoke-virtual {p1, p2, p3}, Lcom/aleaf/eleastictyview/e;->a(Landroid/util/AttributeSet;I)V

    .line 31
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/ElasticityLinearLayout;->getOrientation()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/aleaf/eleastictyview/ElasticityLinearLayout;->setOrientation(I)V

    return-void
.end method


# virtual methods
.method public b(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 93
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public c(Landroid/graphics/Canvas;)V
    .locals 0

    .line 88
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 1
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "MissingSuperCall"
        }
    .end annotation

    .line 78
    iget-object v0, p0, Lcom/aleaf/eleastictyview/ElasticityLinearLayout;->lD:Lcom/aleaf/eleastictyview/e;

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

    .line 98
    invoke-super {p0}, Landroid/widget/LinearLayout;->awakenScrollBars()Z

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 65
    invoke-super {p0}, Landroid/widget/LinearLayout;->onDetachedFromWindow()V

    .line 66
    iget-object v0, p0, Lcom/aleaf/eleastictyview/ElasticityLinearLayout;->lD:Lcom/aleaf/eleastictyview/e;

    invoke-virtual {v0}, Lcom/aleaf/eleastictyview/e;->onDetachedFromWindow()V

    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/aleaf/eleastictyview/ElasticityLinearLayout;->lD:Lcom/aleaf/eleastictyview/e;

    invoke-virtual {v0}, Lcom/aleaf/eleastictyview/e;->eo()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/aleaf/eleastictyview/ElasticityLinearLayout;->lD:Lcom/aleaf/eleastictyview/e;

    .line 47
    invoke-virtual {v0, p1}, Lcom/aleaf/eleastictyview/e;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 50
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 71
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/LinearLayout;->onSizeChanged(IIII)V

    .line 72
    iget-object p1, p0, Lcom/aleaf/eleastictyview/ElasticityLinearLayout;->lD:Lcom/aleaf/eleastictyview/e;

    invoke-virtual {p1}, Lcom/aleaf/eleastictyview/e;->eq()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/aleaf/eleastictyview/ElasticityLinearLayout;->lD:Lcom/aleaf/eleastictyview/e;

    invoke-virtual {v0}, Lcom/aleaf/eleastictyview/e;->eo()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 57
    iget-object v0, p0, Lcom/aleaf/eleastictyview/ElasticityLinearLayout;->lD:Lcom/aleaf/eleastictyview/e;

    invoke-virtual {v0, p1}, Lcom/aleaf/eleastictyview/e;->onTouchEvent(Landroid/view/MotionEvent;)Z

    const/4 p1, 0x1

    return p1

    .line 60
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public setOrientation(I)V
    .locals 3

    .line 36
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 37
    iget-object v0, p0, Lcom/aleaf/eleastictyview/ElasticityLinearLayout;->lD:Lcom/aleaf/eleastictyview/e;

    if-eqz v0, :cond_1

    .line 38
    iget-object v0, p0, Lcom/aleaf/eleastictyview/ElasticityLinearLayout;->lD:Lcom/aleaf/eleastictyview/e;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SpringLinearLayout setOrientation="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/aleaf/eleastictyview/e;->H(Ljava/lang/String;)V

    .line 39
    iget-object v0, p0, Lcom/aleaf/eleastictyview/ElasticityLinearLayout;->lD:Lcom/aleaf/eleastictyview/e;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    :goto_0
    invoke-virtual {v0, p1}, Lcom/aleaf/eleastictyview/e;->setOrientation(I)V

    :cond_1
    return-void
.end method
