.class final Lcom/android/launcher3/dragndrop/DragView$b$1;
.super Landroid/support/animation/FloatPropertyCompat;
.source "DragView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/dragndrop/DragView$b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/support/animation/FloatPropertyCompat<",
        "Lcom/android/launcher3/dragndrop/DragView$b;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 653
    invoke-direct {p0, p1}, Landroid/support/animation/FloatPropertyCompat;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public b(Lcom/android/launcher3/dragndrop/DragView$b;F)V
    .locals 0

    .line 661
    invoke-static {p1, p2}, Lcom/android/launcher3/dragndrop/DragView$b;->a(Lcom/android/launcher3/dragndrop/DragView$b;F)F

    .line 662
    invoke-static {p1}, Lcom/android/launcher3/dragndrop/DragView$b;->b(Lcom/android/launcher3/dragndrop/DragView$b;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public c(Lcom/android/launcher3/dragndrop/DragView$b;)F
    .locals 0

    .line 656
    invoke-static {p1}, Lcom/android/launcher3/dragndrop/DragView$b;->a(Lcom/android/launcher3/dragndrop/DragView$b;)F

    move-result p1

    return p1
.end method

.method public synthetic getValue(Ljava/lang/Object;)F
    .locals 0

    .line 653
    check-cast p1, Lcom/android/launcher3/dragndrop/DragView$b;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/dragndrop/DragView$b$1;->c(Lcom/android/launcher3/dragndrop/DragView$b;)F

    move-result p1

    return p1
.end method

.method public synthetic setValue(Ljava/lang/Object;F)V
    .locals 0

    .line 653
    check-cast p1, Lcom/android/launcher3/dragndrop/DragView$b;

    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/dragndrop/DragView$b$1;->b(Lcom/android/launcher3/dragndrop/DragView$b;F)V

    return-void
.end method
