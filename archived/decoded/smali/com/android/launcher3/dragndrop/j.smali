.class Lcom/android/launcher3/dragndrop/j;
.super Lcom/android/launcher3/dragndrop/c;
.source "DragDriver.java"


# instance fields
.field WX:F

.field WY:F


# direct methods
.method constructor <init>(Lcom/android/launcher3/dragndrop/b;Landroid/content/Context;Lcom/android/launcher3/m$a;)V
    .locals 0

    .line 104
    invoke-direct {p0, p1}, Lcom/android/launcher3/dragndrop/c;-><init>(Lcom/android/launcher3/dragndrop/c$a;)V

    const/4 p1, 0x0

    .line 100
    iput p1, p0, Lcom/android/launcher3/dragndrop/j;->WX:F

    .line 101
    iput p1, p0, Lcom/android/launcher3/dragndrop/j;->WY:F

    return-void
.end method


# virtual methods
.method public onDragEvent(Landroid/view/DragEvent;)Z
    .locals 3

    .line 119
    invoke-virtual {p1}, Landroid/view/DragEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_0

    const/4 p1, 0x0

    return p1

    .line 143
    :pswitch_0
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/j;->Vb:Lcom/android/launcher3/dragndrop/c$a;

    invoke-interface {p1}, Lcom/android/launcher3/dragndrop/c$a;->po()V

    return v1

    :pswitch_1
    return v1

    .line 147
    :pswitch_2
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/j;->Vb:Lcom/android/launcher3/dragndrop/c$a;

    invoke-interface {p1}, Lcom/android/launcher3/dragndrop/c$a;->pp()V

    return v1

    .line 137
    :pswitch_3
    invoke-virtual {p1}, Landroid/view/DragEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/android/launcher3/dragndrop/j;->WX:F

    .line 138
    invoke-virtual {p1}, Landroid/view/DragEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/android/launcher3/dragndrop/j;->WY:F

    .line 139
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/j;->Vb:Lcom/android/launcher3/dragndrop/c$a;

    invoke-virtual {p1}, Landroid/view/DragEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/DragEvent;->getY()F

    move-result p1

    invoke-interface {v0, v2, p1}, Lcom/android/launcher3/dragndrop/c$a;->m(FF)V

    .line 140
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/j;->Vb:Lcom/android/launcher3/dragndrop/c$a;

    iget v0, p0, Lcom/android/launcher3/dragndrop/j;->WX:F

    iget v2, p0, Lcom/android/launcher3/dragndrop/j;->WY:F

    invoke-interface {p1, v0, v2}, Lcom/android/launcher3/dragndrop/c$a;->n(FF)V

    return v1

    .line 131
    :pswitch_4
    invoke-virtual {p1}, Landroid/view/DragEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/android/launcher3/dragndrop/j;->WX:F

    .line 132
    invoke-virtual {p1}, Landroid/view/DragEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/android/launcher3/dragndrop/j;->WY:F

    .line 133
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/j;->Vb:Lcom/android/launcher3/dragndrop/c$a;

    invoke-virtual {p1}, Landroid/view/DragEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/DragEvent;->getY()F

    move-result p1

    invoke-interface {v0, v2, p1}, Lcom/android/launcher3/dragndrop/c$a;->m(FF)V

    return v1

    .line 123
    :pswitch_5
    invoke-virtual {p1}, Landroid/view/DragEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/android/launcher3/dragndrop/j;->WX:F

    .line 124
    invoke-virtual {p1}, Landroid/view/DragEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/android/launcher3/dragndrop/j;->WY:F

    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method
