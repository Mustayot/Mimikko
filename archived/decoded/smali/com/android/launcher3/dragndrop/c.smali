.class public abstract Lcom/android/launcher3/dragndrop/c;
.super Ljava/lang/Object;
.source "DragDriver.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/dragndrop/c$a;
    }
.end annotation


# instance fields
.field protected final Vb:Lcom/android/launcher3/dragndrop/c$a;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/dragndrop/c$a;)V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/c;->Vb:Lcom/android/launcher3/dragndrop/c$a;

    return-void
.end method

.method public static a(Landroid/content/Context;Lcom/android/launcher3/dragndrop/b;Lcom/android/launcher3/m$a;Lcom/android/launcher3/dragndrop/d;)Lcom/android/launcher3/dragndrop/c;
    .locals 1

    .line 87
    sget-boolean v0, Lcom/android/launcher3/bf;->Js:Z

    if-eqz v0, :cond_0

    iget-object p3, p3, Lcom/android/launcher3/dragndrop/d;->VM:Landroid/graphics/Point;

    if-eqz p3, :cond_0

    .line 88
    new-instance p3, Lcom/android/launcher3/dragndrop/j;

    invoke-direct {p3, p1, p0, p2}, Lcom/android/launcher3/dragndrop/j;-><init>(Lcom/android/launcher3/dragndrop/b;Landroid/content/Context;Lcom/android/launcher3/m$a;)V

    return-object p3

    .line 90
    :cond_0
    new-instance p0, Lcom/android/launcher3/dragndrop/g;

    invoke-direct {p0, p1}, Lcom/android/launcher3/dragndrop/g;-><init>(Lcom/android/launcher3/dragndrop/b;)V

    return-object p0
.end method


# virtual methods
.method public abstract onDragEvent(Landroid/view/DragEvent;)Z
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 71
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 p1, 0x3

    if-eq v0, p1, :cond_0

    goto :goto_0

    .line 78
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/c;->Vb:Lcom/android/launcher3/dragndrop/c$a;

    invoke-interface {p1}, Lcom/android/launcher3/dragndrop/c$a;->pp()V

    goto :goto_0

    .line 75
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/c;->Vb:Lcom/android/launcher3/dragndrop/c$a;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-interface {v0, v2, p1}, Lcom/android/launcher3/dragndrop/c$a;->n(FF)V

    :goto_0
    return v1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 48
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 52
    :pswitch_0
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/c;->Vb:Lcom/android/launcher3/dragndrop/c$a;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-interface {v0, v1, p1}, Lcom/android/launcher3/dragndrop/c$a;->m(FF)V

    goto :goto_0

    .line 56
    :pswitch_1
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/c;->Vb:Lcom/android/launcher3/dragndrop/c$a;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-interface {v0, v1, v2}, Lcom/android/launcher3/dragndrop/c$a;->m(FF)V

    .line 57
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/c;->Vb:Lcom/android/launcher3/dragndrop/c$a;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-interface {v0, v1, p1}, Lcom/android/launcher3/dragndrop/c$a;->n(FF)V

    :goto_0
    const/4 p1, 0x1

    return p1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public pq()V
    .locals 0

    return-void
.end method
