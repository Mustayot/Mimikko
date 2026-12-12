.class public Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/VerticalRecyclerView;
.super Landroid/support/v7/widget/RecyclerView;
.source "VerticalRecyclerView.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/a;


# static fields
.field private static final TAG:Ljava/lang/String; = "VerticalRecyclerView"


# instance fields
.field private cxV:F

.field private cxW:F

.field private cxX:I

.field private cxY:[I

.field private cxZ:I

.field private cya:[I

.field private cyb:Z

.field private cyc:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 44
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/VerticalRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 48
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/VerticalRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 52
    invoke-direct {p0, p1, p2, p3}, Landroid/support/v7/widget/RecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private p([I)I
    .locals 4

    const/4 v0, 0x0

    .line 104
    aget v1, p1, v0

    .line 105
    array-length v2, p1

    :goto_0
    if-ge v0, v2, :cond_1

    aget v3, p1, v0

    if-lt v3, v1, :cond_0

    move v1, v3

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method private q([I)I
    .locals 4

    const/4 v0, 0x0

    .line 114
    aget v1, p1, v0

    .line 115
    array-length v2, p1

    :goto_0
    if-ge v0, v2, :cond_1

    aget v3, p1, v0

    if-ge v3, v1, :cond_0

    move v1, v3

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method


# virtual methods
.method public anZ()Z
    .locals 1

    .line 125
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/VerticalRecyclerView;->cyb:Z

    return v0
.end method

.method public aoa()Z
    .locals 1

    .line 130
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/VerticalRecyclerView;->cyc:Z

    return v0
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 58
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_4

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    goto :goto_2

    .line 66
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/VerticalRecyclerView;->cxV:F

    sub-float/2addr v0, v2

    .line 67
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iget v3, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/VerticalRecyclerView;->cxW:F

    sub-float/2addr v2, v3

    .line 69
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v3, v0

    if-lez v0, :cond_2

    const/4 v0, 0x0

    cmpl-float v0, v2, v0

    if-lez v0, :cond_1

    .line 72
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/VerticalRecyclerView;->er()Z

    move-result v0

    xor-int/2addr v0, v1

    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/VerticalRecyclerView;->cyb:Z

    goto :goto_0

    .line 75
    :cond_1
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/VerticalRecyclerView;->es()Z

    move-result v0

    xor-int/2addr v0, v1

    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/VerticalRecyclerView;->cyc:Z

    goto :goto_0

    :cond_2
    const/4 v0, 0x1

    .line 87
    :goto_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/VerticalRecyclerView;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-nez v0, :cond_3

    goto :goto_1

    :cond_3
    const/4 v1, 0x0

    :goto_1
    invoke-interface {v2, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    goto :goto_2

    .line 60
    :cond_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/VerticalRecyclerView;->cxV:F

    .line 61
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/VerticalRecyclerView;->cxW:F

    .line 63
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/VerticalRecyclerView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 91
    :goto_2
    invoke-super {p0, p1}, Landroid/support/v7/widget/RecyclerView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method protected er()Z
    .locals 1

    const/4 v0, -0x1

    .line 96
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/VerticalRecyclerView;->canScrollVertically(I)Z

    move-result v0

    return v0
.end method

.method protected es()Z
    .locals 1

    const/4 v0, 0x1

    .line 100
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/VerticalRecyclerView;->canScrollVertically(I)Z

    move-result v0

    return v0
.end method
