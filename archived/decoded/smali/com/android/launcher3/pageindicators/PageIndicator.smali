.class public abstract Lcom/android/launcher3/pageindicators/PageIndicator;
.super Landroid/widget/FrameLayout;
.source "PageIndicator.java"


# instance fields
.field private NT:Lcom/android/launcher3/pageindicators/a;

.field protected agD:Z

.field protected agE:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 35
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x1

    .line 31
    iput-boolean p1, p0, Lcom/android/launcher3/pageindicators/PageIndicator;->agD:Z

    .line 32
    iput p1, p0, Lcom/android/launcher3/pageindicators/PageIndicator;->agE:I

    const/4 p1, 0x0

    .line 36
    invoke-virtual {p0, p1}, Lcom/android/launcher3/pageindicators/PageIndicator;->setWillNotDraw(Z)V

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/dynamicui/b;)V
    .locals 0

    return-void
.end method

.method public getCaretDrawable()Lcom/android/launcher3/pageindicators/a;
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/android/launcher3/pageindicators/PageIndicator;->NT:Lcom/android/launcher3/pageindicators/a;

    return-object v0
.end method

.method public rZ()V
    .locals 1

    .line 48
    iget v0, p0, Lcom/android/launcher3/pageindicators/PageIndicator;->agE:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/launcher3/pageindicators/PageIndicator;->agE:I

    .line 49
    invoke-virtual {p0}, Lcom/android/launcher3/pageindicators/PageIndicator;->sb()V

    return-void
.end method

.method public sa()V
    .locals 1

    .line 53
    iget v0, p0, Lcom/android/launcher3/pageindicators/PageIndicator;->agE:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/android/launcher3/pageindicators/PageIndicator;->agE:I

    .line 54
    invoke-virtual {p0}, Lcom/android/launcher3/pageindicators/PageIndicator;->sb()V

    return-void
.end method

.method protected sb()V
    .locals 0

    return-void
.end method

.method public setActiveMarker(I)V
    .locals 0

    return-void
.end method

.method public setAnimateEnable(Z)V
    .locals 0

    .line 40
    iput-boolean p1, p0, Lcom/android/launcher3/pageindicators/PageIndicator;->agD:Z

    return-void
.end method

.method public setCaretDrawable(Lcom/android/launcher3/pageindicators/a;)V
    .locals 2

    .line 67
    iget-object v0, p0, Lcom/android/launcher3/pageindicators/PageIndicator;->NT:Lcom/android/launcher3/pageindicators/a;

    if-eqz v0, :cond_0

    .line 68
    iget-object v0, p0, Lcom/android/launcher3/pageindicators/PageIndicator;->NT:Lcom/android/launcher3/pageindicators/a;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/launcher3/pageindicators/a;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 71
    :cond_0
    iput-object p1, p0, Lcom/android/launcher3/pageindicators/PageIndicator;->NT:Lcom/android/launcher3/pageindicators/a;

    .line 73
    iget-object p1, p0, Lcom/android/launcher3/pageindicators/PageIndicator;->NT:Lcom/android/launcher3/pageindicators/a;

    if-eqz p1, :cond_1

    .line 74
    iget-object p1, p0, Lcom/android/launcher3/pageindicators/PageIndicator;->NT:Lcom/android/launcher3/pageindicators/a;

    invoke-virtual {p1, p0}, Lcom/android/launcher3/pageindicators/a;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    :cond_1
    return-void
.end method

.method public setMarkersCount(I)V
    .locals 0

    .line 58
    iput p1, p0, Lcom/android/launcher3/pageindicators/PageIndicator;->agE:I

    .line 59
    invoke-virtual {p0}, Lcom/android/launcher3/pageindicators/PageIndicator;->sb()V

    return-void
.end method

.method public setScroll(II)V
    .locals 0

    return-void
.end method

.method public setShouldAutoHide(Z)V
    .locals 0

    return-void
.end method

.method protected verifyDrawable(Landroid/graphics/drawable/Drawable;)Z
    .locals 1

    .line 86
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->verifyDrawable(Landroid/graphics/drawable/Drawable;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/android/launcher3/pageindicators/PageIndicator;->getCaretDrawable()Lcom/android/launcher3/pageindicators/a;

    move-result-object v0

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method
