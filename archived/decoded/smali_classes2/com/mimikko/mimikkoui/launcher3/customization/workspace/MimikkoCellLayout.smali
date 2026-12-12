.class public Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;
.super Lcom/android/launcher3/CellLayout;
.source "MimikkoCellLayout.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$a;,
        Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$State;
    }
.end annotation


# instance fields
.field private final TAG:Ljava/lang/String;

.field private ctJ:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$State;

.field private ctK:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$a;

.field private ctL:Landroid/widget/FrameLayout;

.field private ctM:Landroid/widget/FrameLayout;

.field private ctN:Landroid/widget/LinearLayout;

.field private ctO:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

.field private ctP:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 55
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 59
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 63
    invoke-direct {p0, p1, p2, p3}, Lcom/android/launcher3/CellLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 22
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->TAG:Ljava/lang/String;

    .line 24
    sget-object p1, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$State;->NORMAL:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$State;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->ctJ:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$State;

    return-void
.end method

.method private amm()V
    .locals 2

    .line 131
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->ctM:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->ctN:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    goto :goto_1

    .line 134
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->ctM:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 135
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->ctN:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 136
    sget-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$1;->ctQ:[I

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->ctJ:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$State;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$State;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 141
    :pswitch_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->ctN:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    .line 138
    :pswitch_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->ctM:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    :goto_0
    return-void

    :cond_1
    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public amn()Z
    .locals 2

    .line 173
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->ctJ:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$State;

    sget-object v1, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$State;->EDIT_ADD_EMPTY:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$State;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public b(Landroid/graphics/Point;)F
    .locals 3

    const/4 v0, 0x2

    .line 159
    new-array v0, v0, [I

    .line 161
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->ctJ:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$State;

    sget-object v2, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$State;->EDIT_ADD_EMPTY:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$State;

    if-ne v1, v2, :cond_0

    .line 162
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->ctO:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    invoke-virtual {v1, v2, v0}, Lcom/android/launcher3/dragndrop/DragLayer;->b(Landroid/view/View;[I)F

    move-result v1

    goto :goto_0

    .line 164
    :cond_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->ctP:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    invoke-virtual {v1, v2, v0}, Lcom/android/launcher3/dragndrop/DragLayer;->b(Landroid/view/View;[I)F

    move-result v1

    :goto_0
    const/4 v2, 0x0

    .line 166
    aget v2, v0, v2

    iput v2, p1, Landroid/graphics/Point;->x:I

    const/4 v2, 0x1

    .line 167
    aget v0, v0, v2

    iput v0, p1, Landroid/graphics/Point;->y:I

    return v1
.end method

.method public getState()Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$State;
    .locals 1

    .line 127
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->ctJ:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$State;

    return-object v0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 37
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sget v1, Lcom/android/launcher3/ba$j;->fl_mode_empty_parent:I

    if-eq v0, v1, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sget v1, Lcom/android/launcher3/ba$j;->fl_mode_servant_empty:I

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 41
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    sget v0, Lcom/android/launcher3/ba$j;->fl_mode_servant:I

    if-ne p1, v0, :cond_2

    .line 42
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->ctK:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$a;

    if-eqz p1, :cond_2

    .line 43
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->ctK:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$a;

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$a;->amp()V

    goto :goto_1

    .line 38
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->ctK:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$a;

    if-eqz p1, :cond_2

    .line 39
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->ctK:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$a;

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$a;->amo()V

    :cond_2
    :goto_1
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    return-void
.end method

.method protected onFinishInflate()V
    .locals 1

    .line 70
    invoke-super {p0}, Lcom/android/launcher3/CellLayout;->onFinishInflate()V

    .line 71
    sget v0, Lcom/android/launcher3/ba$j;->workspace_edit_parent:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->ctL:Landroid/widget/FrameLayout;

    .line 72
    sget v0, Lcom/android/launcher3/ba$j;->fl_mode_empty_parent:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->ctM:Landroid/widget/FrameLayout;

    .line 73
    sget v0, Lcom/android/launcher3/ba$j;->ll_mode_servant_parent:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->ctN:Landroid/widget/LinearLayout;

    .line 74
    sget v0, Lcom/android/launcher3/ba$j;->tv_full_add_empty:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->ctO:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    .line 75
    sget v0, Lcom/android/launcher3/ba$j;->tv_with_servant_add_empty:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->ctP:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    .line 76
    sget v0, Lcom/android/launcher3/ba$j;->ll_mode_servant_parent:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->ctN:Landroid/widget/LinearLayout;

    .line 77
    sget v0, Lcom/android/launcher3/ba$j;->fl_mode_servant_empty:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 78
    sget v0, Lcom/android/launcher3/ba$j;->fl_mode_servant:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 79
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->ctM:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method protected onLayout(ZIIII)V
    .locals 5

    .line 105
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->getPaddingLeft()I

    move-result v0

    sub-int v1, p4, p2

    .line 106
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->getPaddingRight()I

    move-result v2

    sub-int/2addr v1, v2

    .line 107
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->getPaddingTop()I

    move-result v2

    sub-int v3, p5, p3

    .line 108
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->getPaddingBottom()I

    move-result v4

    sub-int/2addr v3, v4

    .line 109
    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->ctL:Landroid/widget/FrameLayout;

    invoke-virtual {v4, v0, v2, v1, v3}, Landroid/widget/FrameLayout;->layout(IIII)V

    .line 110
    invoke-super/range {p0 .. p5}, Lcom/android/launcher3/CellLayout;->onLayout(ZIIII)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 4

    .line 92
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    .line 93
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    .line 94
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->getPaddingLeft()I

    move-result v2

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->getPaddingRight()I

    move-result v3

    add-int/2addr v2, v3

    sub-int/2addr v0, v2

    .line 95
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->getPaddingTop()I

    move-result v2

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->getPaddingBottom()I

    move-result v3

    add-int/2addr v2, v3

    sub-int/2addr v1, v2

    .line 96
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->ctL:Landroid/widget/FrameLayout;

    const/high16 v3, 0x40000000    # 2.0f

    .line 97
    invoke-static {v0, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 98
    invoke-static {v1, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 96
    invoke-virtual {v2, v0, v1}, Landroid/widget/FrameLayout;->measure(II)V

    .line 99
    invoke-super {p0, p1, p2}, Lcom/android/launcher3/CellLayout;->onMeasure(II)V

    return-void
.end method

.method public setBackgroundAlpha(F)V
    .locals 0

    .line 150
    invoke-super {p0, p1}, Lcom/android/launcher3/CellLayout;->setBackgroundAlpha(F)V

    return-void
.end method

.method public setState(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$State;)V
    .locals 1

    .line 119
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->ctJ:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$State;

    if-ne v0, p1, :cond_0

    return-void

    .line 122
    :cond_0
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->ctJ:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$State;

    .line 123
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->amm()V

    return-void
.end method

.method public setWorkSpaceEditClickListener(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$a;)V
    .locals 0

    .line 154
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->ctK:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$a;

    return-void
.end method
