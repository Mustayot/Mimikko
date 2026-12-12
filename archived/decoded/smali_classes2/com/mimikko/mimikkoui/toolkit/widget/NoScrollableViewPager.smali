.class public Lcom/mimikko/mimikkoui/toolkit/widget/NoScrollableViewPager;
.super Landroid/support/v4/view/ViewPager;
.source "NoScrollableViewPager.java"


# instance fields
.field private cUR:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 21
    invoke-direct {p0, p1}, Landroid/support/v4/view/ViewPager;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 14
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/NoScrollableViewPager;->cUR:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1, p2}, Landroid/support/v4/view/ViewPager;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 14
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/NoScrollableViewPager;->cUR:Z

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 30
    invoke-super {p0, p1}, Landroid/support/v4/view/ViewPager;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public isScrollable()Z
    .locals 1

    .line 62
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/NoScrollableViewPager;->cUR:Z

    return v0
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 40
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/NoScrollableViewPager;->cUR:Z

    if-eqz v0, :cond_0

    .line 41
    invoke-super {p0, p1}, Landroid/support/v4/view/ViewPager;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 54
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/NoScrollableViewPager;->cUR:Z

    if-eqz v0, :cond_0

    .line 55
    invoke-super {p0, p1}, Landroid/support/v4/view/ViewPager;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public setIsScrollable(Z)V
    .locals 0

    .line 66
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/NoScrollableViewPager;->cUR:Z

    return-void
.end method
