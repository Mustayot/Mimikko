.class public Lcom/android/launcher3/bd;
.super Ljava/lang/Object;
.source "StylusEventHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/bd$a;
    }
.end annotation


# instance fields
.field private IH:Z

.field private II:Lcom/android/launcher3/bd$a;

.field private mView:Landroid/view/View;

.field private final rz:F


# direct methods
.method public constructor <init>(Lcom/android/launcher3/bd$a;Landroid/view/View;)V
    .locals 0

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iput-object p1, p0, Lcom/android/launcher3/bd;->II:Lcom/android/launcher3/bd$a;

    .line 50
    iput-object p2, p0, Lcom/android/launcher3/bd;->mView:Landroid/view/View;

    .line 51
    iget-object p1, p0, Lcom/android/launcher3/bd;->mView:Landroid/view/View;

    if-eqz p1, :cond_0

    .line 52
    iget-object p1, p0, Lcom/android/launcher3/bd;->mView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/android/launcher3/bd;->rz:F

    goto :goto_0

    .line 54
    :cond_0
    invoke-static {}, Landroid/view/ViewConfiguration;->getTouchSlop()I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/android/launcher3/bd;->rz:F

    :goto_0
    return-void
.end method

.method private static m(Landroid/view/MotionEvent;)Z
    .locals 3

    const/4 v0, 0x0

    .line 105
    invoke-virtual {p0, v0}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    .line 106
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getButtonState()I

    move-result p0

    and-int/2addr p0, v2

    if-ne p0, v2, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method


# virtual methods
.method public l(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 59
    invoke-static {p1}, Lcom/android/launcher3/bd;->m(Landroid/view/MotionEvent;)Z

    move-result v0

    .line 60
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    const/4 v2, 0x0

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 68
    :pswitch_0
    iget-object v1, p0, Lcom/android/launcher3/bd;->mView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    iget v5, p0, Lcom/android/launcher3/bd;->rz:F

    invoke-static {v1, v3, v4, v5}, Lcom/android/launcher3/bf;->pointInView(Landroid/view/View;FFF)Z

    move-result v1

    if-nez v1, :cond_0

    return v2

    .line 71
    :cond_0
    iget-boolean v1, p0, Lcom/android/launcher3/bd;->IH:Z

    if-nez v1, :cond_1

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    .line 72
    iput-boolean v0, p0, Lcom/android/launcher3/bd;->IH:Z

    .line 73
    iget-object v0, p0, Lcom/android/launcher3/bd;->II:Lcom/android/launcher3/bd$a;

    invoke-interface {v0, p1}, Lcom/android/launcher3/bd$a;->j(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 74
    :cond_1
    iget-boolean v1, p0, Lcom/android/launcher3/bd;->IH:Z

    if-eqz v1, :cond_2

    if-nez v0, :cond_2

    .line 75
    iput-boolean v2, p0, Lcom/android/launcher3/bd;->IH:Z

    .line 76
    iget-object v0, p0, Lcom/android/launcher3/bd;->II:Lcom/android/launcher3/bd$a;

    invoke-interface {v0, p1}, Lcom/android/launcher3/bd$a;->k(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 81
    :pswitch_1
    iget-boolean v0, p0, Lcom/android/launcher3/bd;->IH:Z

    if-eqz v0, :cond_2

    .line 82
    iput-boolean v2, p0, Lcom/android/launcher3/bd;->IH:Z

    .line 83
    iget-object v0, p0, Lcom/android/launcher3/bd;->II:Lcom/android/launcher3/bd$a;

    invoke-interface {v0, p1}, Lcom/android/launcher3/bd$a;->k(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 62
    :pswitch_2
    iput-boolean v0, p0, Lcom/android/launcher3/bd;->IH:Z

    .line 63
    iget-boolean v0, p0, Lcom/android/launcher3/bd;->IH:Z

    if-eqz v0, :cond_2

    .line 64
    iget-object v0, p0, Lcom/android/launcher3/bd;->II:Lcom/android/launcher3/bd$a;

    invoke-interface {v0, p1}, Lcom/android/launcher3/bd$a;->j(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :cond_2
    :goto_0
    return v2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public mv()Z
    .locals 1

    .line 94
    iget-boolean v0, p0, Lcom/android/launcher3/bd;->IH:Z

    return v0
.end method
