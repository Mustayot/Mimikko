.class Lcom/android/launcher3/dragndrop/DragView$3$1;
.super Ljava/lang/Object;
.source "DragView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/dragndrop/DragView$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Wv:Landroid/graphics/Path;

.field final synthetic Ww:Landroid/graphics/drawable/Drawable;

.field final synthetic Wx:Lcom/android/launcher3/dragndrop/DragView$3;


# direct methods
.method constructor <init>(Lcom/android/launcher3/dragndrop/DragView$3;Landroid/graphics/Path;Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 264
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/DragView$3$1;->Wx:Lcom/android/launcher3/dragndrop/DragView$3;

    iput-object p2, p0, Lcom/android/launcher3/dragndrop/DragView$3$1;->Wv:Landroid/graphics/Path;

    iput-object p3, p0, Lcom/android/launcher3/dragndrop/DragView$3$1;->Ww:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 268
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView$3$1;->Wx:Lcom/android/launcher3/dragndrop/DragView$3;

    iget-object v0, v0, Lcom/android/launcher3/dragndrop/DragView$3;->Wt:Lcom/android/launcher3/dragndrop/DragView;

    iget-object v1, p0, Lcom/android/launcher3/dragndrop/DragView$3$1;->Wv:Landroid/graphics/Path;

    invoke-static {v0, v1}, Lcom/android/launcher3/dragndrop/DragView;->a(Lcom/android/launcher3/dragndrop/DragView;Landroid/graphics/Path;)Landroid/graphics/Path;

    .line 271
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView$3$1;->Wx:Lcom/android/launcher3/dragndrop/DragView$3;

    iget-object v0, v0, Lcom/android/launcher3/dragndrop/DragView$3;->Wt:Lcom/android/launcher3/dragndrop/DragView;

    iget-object v1, p0, Lcom/android/launcher3/dragndrop/DragView$3$1;->Ww:Landroid/graphics/drawable/Drawable;

    instance-of v1, v1, Lcom/android/launcher3/dragndrop/f;

    const/4 v2, 0x1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {v0, v1}, Lcom/android/launcher3/dragndrop/DragView;->a(Lcom/android/launcher3/dragndrop/DragView;Z)Z

    .line 273
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView$3$1;->Wx:Lcom/android/launcher3/dragndrop/DragView$3;

    iget-object v0, v0, Lcom/android/launcher3/dragndrop/DragView$3;->Wu:Lcom/android/launcher3/aa;

    invoke-virtual {v0}, Lcom/android/launcher3/aa;->gK()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 274
    new-instance v0, Lcom/android/launcher3/n;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/launcher3/n;-><init>(Landroid/graphics/Bitmap;)V

    .line 275
    invoke-virtual {v0, v2}, Lcom/android/launcher3/n;->setIsDisabled(Z)V

    .line 276
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/DragView$3$1;->Wx:Lcom/android/launcher3/dragndrop/DragView$3;

    iget-object v1, v1, Lcom/android/launcher3/dragndrop/DragView$3;->Wt:Lcom/android/launcher3/dragndrop/DragView;

    invoke-virtual {v0}, Lcom/android/launcher3/n;->getColorFilter()Landroid/graphics/ColorFilter;

    move-result-object v0

    check-cast v0, Landroid/graphics/ColorMatrixColorFilter;

    invoke-static {v1, v0}, Lcom/android/launcher3/dragndrop/DragView;->a(Lcom/android/launcher3/dragndrop/DragView;Landroid/graphics/ColorMatrixColorFilter;)Landroid/graphics/ColorMatrixColorFilter;

    .line 278
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView$3$1;->Wx:Lcom/android/launcher3/dragndrop/DragView$3;

    iget-object v0, v0, Lcom/android/launcher3/dragndrop/DragView$3;->Wt:Lcom/android/launcher3/dragndrop/DragView;

    invoke-static {v0}, Lcom/android/launcher3/dragndrop/DragView;->h(Lcom/android/launcher3/dragndrop/DragView;)V

    return-void
.end method
