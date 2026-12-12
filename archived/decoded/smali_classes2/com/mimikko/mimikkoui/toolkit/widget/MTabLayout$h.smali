.class public Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$h;
.super Ljava/lang/Object;
.source "MTabLayout.java"

# interfaces
.implements Landroid/support/v4/view/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "h"
.end annotation


# instance fields
.field private final cUL:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;",
            ">;"
        }
    .end annotation
.end field

.field private cUM:I

.field private mScrollState:I


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;)V
    .locals 1

    .line 2131
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2132
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$h;->cUL:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public onPageScrollStateChanged(I)V
    .locals 1

    .line 2137
    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$h;->mScrollState:I

    iput v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$h;->cUM:I

    .line 2138
    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$h;->mScrollState:I

    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 5

    .line 2144
    iget-object p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$h;->cUL:Ljava/lang/ref/WeakReference;

    invoke-virtual {p3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    if-eqz p3, :cond_4

    .line 2148
    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$h;->mScrollState:I

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne v0, v2, :cond_1

    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$h;->cUM:I

    if-ne v0, v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 2153
    :goto_1
    iget v4, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$h;->mScrollState:I

    if-ne v4, v2, :cond_2

    iget v2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$h;->cUM:I

    if-eqz v2, :cond_3

    :cond_2
    const/4 v1, 0x1

    .line 2155
    :cond_3
    invoke-virtual {p3, p1, p2, v0, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->setScrollPosition(IFZZ)V

    :cond_4
    return-void
.end method

.method public onPageSelected(I)V
    .locals 3

    .line 2161
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$h;->cUL:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    if-eqz v0, :cond_2

    .line 2162
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->getSelectedTabPosition()I

    move-result v1

    if-eq v1, p1, :cond_2

    .line 2163
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->getTabCount()I

    move-result v1

    if-ge p1, v1, :cond_2

    .line 2166
    iget v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$h;->mScrollState:I

    if-eqz v1, :cond_1

    iget v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$h;->mScrollState:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    iget v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$h;->cUM:I

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x1

    .line 2169
    :goto_1
    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->nY(I)Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;

    move-result-object p1

    invoke-virtual {v0, p1, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->b(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;Z)V

    :cond_2
    return-void
.end method

.method reset()V
    .locals 1

    const/4 v0, 0x0

    .line 2174
    iput v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$h;->mScrollState:I

    iput v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$h;->cUM:I

    return-void
.end method
