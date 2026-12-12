.class Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/OverScrollDecor$a;
.super Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/b$a;
.source "OverScrollDecor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/OverScrollDecor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field final synthetic cxU:Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/OverScrollDecor;


# direct methods
.method private constructor <init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/OverScrollDecor;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/OverScrollDecor$a;->cxU:Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/OverScrollDecor;

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/b$a;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/OverScrollDecor;Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/OverScrollDecor$1;)V
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/OverScrollDecor$a;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/OverScrollDecor;)V

    return-void
.end method


# virtual methods
.method public clampViewPositionHorizontal(Landroid/view/View;II)I
    .locals 0

    .line 87
    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result p1

    return p1
.end method

.method public clampViewPositionVertical(Landroid/view/View;II)I
    .locals 0

    .line 92
    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p1

    div-int/lit8 p3, p3, 0x2

    add-int/2addr p1, p3

    return p1
.end method

.method public getViewVerticalDragRange(Landroid/view/View;)I
    .locals 0

    .line 82
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    return p1
.end method

.method public onViewReleased(Landroid/view/View;FF)V
    .locals 1

    .line 75
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 76
    iget-object p3, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/OverScrollDecor$a;->cxU:Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/OverScrollDecor;

    invoke-static {p3}, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/OverScrollDecor;->a(Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/OverScrollDecor;)Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/b;

    move-result-object p3

    iget v0, p2, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iget p2, p2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    invoke-virtual {p3, p1, v0, p2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/b;->smoothSlideViewTo(Landroid/view/View;II)Z

    .line 77
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/OverScrollDecor$a;->cxU:Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/OverScrollDecor;

    invoke-static {p1}, Landroid/support/v4/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    return-void
.end method

.method public tryCaptureView(Landroid/view/View;I)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method
