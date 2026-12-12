.class public Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;
.super Landroid/widget/FrameLayout;
.source "MimikkoSpecAppWidgetHostView.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;
.implements Lcom/android/launcher3/dragndrop/DragLayer$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView$a;
    }
.end annotation


# instance fields
.field private BV:Z

.field private csn:Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView$a;

.field private final mContext:Landroid/content/Context;

.field private final rw:Lcom/android/launcher3/h;

.field private final ry:Lcom/android/launcher3/bd;

.field private rz:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 37
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 38
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;->mContext:Landroid/content/Context;

    .line 39
    new-instance p1, Lcom/android/launcher3/h;

    invoke-direct {p1, p0, p0}, Lcom/android/launcher3/h;-><init>(Landroid/view/View;Landroid/view/View$OnLongClickListener;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;->rw:Lcom/android/launcher3/h;

    .line 40
    new-instance p1, Lcom/android/launcher3/bd;

    new-instance v0, Lcom/android/launcher3/bc;

    invoke-direct {v0, p0}, Lcom/android/launcher3/bc;-><init>(Landroid/view/View;)V

    invoke-direct {p1, v0, p0}, Lcom/android/launcher3/bd;-><init>(Lcom/android/launcher3/bd$a;Landroid/view/View;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;->ry:Lcom/android/launcher3/bd;

    return-void
.end method

.method private b(Landroid/view/ViewGroup;)Z
    .locals 5

    .line 164
    instance-of v0, p1, Landroid/widget/AdapterView;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    const/4 v2, 0x0

    .line 167
    :goto_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 168
    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 169
    instance-of v4, v3, Landroid/view/ViewGroup;

    if-eqz v4, :cond_1

    .line 170
    check-cast v3, Landroid/view/ViewGroup;

    invoke-direct {p0, v3}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;->b(Landroid/view/ViewGroup;)Z

    move-result v3

    if-eqz v3, :cond_1

    return v1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method public static eA(Landroid/content/Context;)Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;
    .locals 1

    .line 185
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;-><init>(Landroid/content/Context;)V

    return-object v0
.end method


# virtual methods
.method public cancelLongPress()V
    .locals 1

    .line 150
    invoke-super {p0}, Landroid/widget/FrameLayout;->cancelLongPress()V

    .line 151
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;->rw:Lcom/android/launcher3/h;

    invoke-virtual {v0}, Lcom/android/launcher3/h;->cancelLongPress()V

    return-void
.end method

.method public kG()V
    .locals 1

    .line 156
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;->rw:Lcom/android/launcher3/h;

    invoke-virtual {v0}, Lcom/android/launcher3/h;->hP()Z

    move-result v0

    if-nez v0, :cond_0

    .line 159
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;->rw:Lcom/android/launcher3/h;

    invoke-virtual {v0}, Lcom/android/launcher3/h;->cancelLongPress()V

    :cond_0
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 0

    .line 46
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 0

    .line 54
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 70
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    .line 71
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;->rw:Lcom/android/launcher3/h;

    invoke-virtual {v0}, Lcom/android/launcher3/h;->cancelLongPress()V

    .line 75
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;->rw:Lcom/android/launcher3/h;

    invoke-virtual {v0}, Lcom/android/launcher3/h;->hP()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 76
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;->rw:Lcom/android/launcher3/h;

    invoke-virtual {p1}, Lcom/android/launcher3/h;->cancelLongPress()V

    return v1

    .line 82
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;->ry:Lcom/android/launcher3/bd;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/bd;->l(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 83
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;->rw:Lcom/android/launcher3/h;

    invoke-virtual {p1}, Lcom/android/launcher3/h;->cancelLongPress()V

    return v1

    .line 87
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 106
    :pswitch_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;->rz:F

    invoke-static {p0, v0, p1, v1}, Lcom/android/launcher3/bf;->pointInView(Landroid/view/View;FFF)Z

    move-result p1

    if-nez p1, :cond_5

    .line 107
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;->rw:Lcom/android/launcher3/h;

    invoke-virtual {p1}, Lcom/android/launcher3/h;->cancelLongPress()V

    goto :goto_0

    .line 103
    :pswitch_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;->rw:Lcom/android/launcher3/h;

    invoke-virtual {p1}, Lcom/android/launcher3/h;->cancelLongPress()V

    goto :goto_0

    .line 89
    :pswitch_2
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object p1

    .line 91
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;->BV:Z

    if-eqz v0, :cond_3

    .line 92
    invoke-virtual {p1, v1}, Lcom/android/launcher3/dragndrop/DragLayer;->requestDisallowInterceptTouchEvent(Z)V

    .line 94
    :cond_3
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;->ry:Lcom/android/launcher3/bd;

    invoke-virtual {v0}, Lcom/android/launcher3/bd;->mv()Z

    move-result v0

    if-nez v0, :cond_4

    .line 95
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;->rw:Lcom/android/launcher3/h;

    invoke-virtual {v0}, Lcom/android/launcher3/h;->hO()V

    .line 97
    :cond_4
    invoke-virtual {p1, p0}, Lcom/android/launcher3/dragndrop/DragLayer;->setTouchCompleteListener(Lcom/android/launcher3/dragndrop/DragLayer$a;)V

    :cond_5
    :goto_0
    const/4 p1, 0x0

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 62
    invoke-super/range {p0 .. p5}, Landroid/widget/FrameLayout;->onLayout(ZIIII)V

    .line 63
    invoke-direct {p0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;->b(Landroid/view/ViewGroup;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;->BV:Z

    return-void
.end method

.method public onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 140
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;->BV:Z

    if-eqz v0, :cond_0

    .line 141
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v0

    const/4 v1, 0x0

    .line 142
    invoke-virtual {v0, v1}, Lcom/android/launcher3/dragndrop/DragLayer;->requestDisallowInterceptTouchEvent(Z)V

    .line 144
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->performLongClick()Z

    const/4 p1, 0x1

    return p1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 122
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 128
    :pswitch_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;->rz:F

    invoke-static {p0, v0, p1, v1}, Lcom/android/launcher3/bf;->pointInView(Landroid/view/View;FFF)Z

    move-result p1

    if-nez p1, :cond_0

    .line 129
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;->rw:Lcom/android/launcher3/h;

    invoke-virtual {p1}, Lcom/android/launcher3/h;->cancelLongPress()V

    goto :goto_0

    .line 125
    :pswitch_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;->rw:Lcom/android/launcher3/h;

    invoke-virtual {p1}, Lcom/android/launcher3/h;->cancelLongPress()V

    :cond_0
    :goto_0
    const/4 p1, 0x0

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public setCallback(Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView$a;)V
    .locals 0

    .line 180
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;->csn:Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView$a;

    return-void
.end method
