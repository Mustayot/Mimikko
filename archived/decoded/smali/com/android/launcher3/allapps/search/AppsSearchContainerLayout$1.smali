.class Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout$1;
.super Ljava/lang/Object;
.source "AppsSearchContainerLayout.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->a(Lcom/android/launcher3/allapps/g$a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic QJ:Lcom/android/launcher3/allapps/g$a;

.field final synthetic QK:Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;


# direct methods
.method constructor <init>(Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;Lcom/android/launcher3/allapps/g$a;)V
    .locals 0

    .line 217
    iput-object p1, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout$1;->QK:Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;

    iput-object p2, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout$1;->QJ:Lcom/android/launcher3/allapps/g$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 221
    iget-object p1, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout$1;->QK:Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;

    invoke-static {p1}, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->a(Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;)Lcom/android/launcher3/Launcher;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object p1

    .line 222
    invoke-virtual {p1}, Lcom/android/launcher3/k;->ih()Z

    move-result p2

    if-nez p2, :cond_0

    .line 223
    iget-object p2, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout$1;->QK:Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;

    invoke-static {p2}, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->a(Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;)Lcom/android/launcher3/Launcher;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/launcher3/dragndrop/DragLayer;->getInsets()Landroid/graphics/Rect;

    move-result-object p2

    .line 224
    iget p1, p1, Lcom/android/launcher3/k;->vR:I

    sub-int/2addr p5, p1

    iget p1, p2, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr p5, p1

    .line 225
    iget p1, p2, Landroid/graphics/Rect;->top:I

    iget-object p2, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout$1;->QK:Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;

    invoke-static {p2}, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->b(Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;)I

    move-result p2

    iget-object p3, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout$1;->QK:Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;

    invoke-static {p3}, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->c(Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;)I

    move-result p3

    sub-int/2addr p2, p3

    add-int/2addr p1, p2

    iget-object p2, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout$1;->QK:Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;

    .line 226
    invoke-virtual {p2}, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Landroid/view/ViewGroup$MarginLayoutParams;

    iget p2, p2, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    add-int/2addr p1, p2

    .line 227
    iget-object p2, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout$1;->QJ:Lcom/android/launcher3/allapps/g$a;

    sub-int/2addr p5, p1

    invoke-interface {p2, p5}, Lcom/android/launcher3/allapps/g$a;->aM(I)V

    goto :goto_0

    .line 229
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout$1;->QJ:Lcom/android/launcher3/allapps/g$a;

    invoke-interface {p1, p5}, Lcom/android/launcher3/allapps/g$a;->aM(I)V

    :goto_0
    return-void
.end method
