.class public Lcom/android/launcher3/bc;
.super Ljava/lang/Object;
.source "SimpleOnStylusPressListener.java"

# interfaces
.implements Lcom/android/launcher3/bd$a;


# instance fields
.field private mView:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Lcom/android/launcher3/bc;->mView:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public j(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 19
    iget-object p1, p0, Lcom/android/launcher3/bc;->mView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->isLongClickable()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/android/launcher3/bc;->mView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->performLongClick()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public k(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method
