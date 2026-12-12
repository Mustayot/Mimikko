.class public Lcom/android/launcher3/folder/PreviewImageView;
.super Landroid/widget/ImageView;
.source "PreviewImageView.java"


# instance fields
.field private final abk:Lcom/android/launcher3/dragndrop/DragLayer;

.field private mBitmap:Landroid/graphics/Bitmap;

.field private mCanvas:Landroid/graphics/Canvas;

.field private final mTempRect:Landroid/graphics/Rect;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/dragndrop/DragLayer;)V
    .locals 1

    .line 43
    invoke-virtual {p1}, Lcom/android/launcher3/dragndrop/DragLayer;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 36
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/folder/PreviewImageView;->mTempRect:Landroid/graphics/Rect;

    .line 44
    iput-object p1, p0, Lcom/android/launcher3/folder/PreviewImageView;->abk:Lcom/android/launcher3/dragndrop/DragLayer;

    return-void
.end method

.method public static aB(Landroid/content/Context;)Lcom/android/launcher3/folder/PreviewImageView;
    .locals 2

    .line 89
    invoke-static {p0}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object p0

    .line 90
    sget v0, Lcom/android/launcher3/ba$j;->preview_image_id:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/dragndrop/DragLayer;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/folder/PreviewImageView;

    if-nez v0, :cond_0

    .line 92
    new-instance v0, Lcom/android/launcher3/folder/PreviewImageView;

    invoke-direct {v0, p0}, Lcom/android/launcher3/folder/PreviewImageView;-><init>(Lcom/android/launcher3/dragndrop/DragLayer;)V

    .line 93
    sget v1, Lcom/android/launcher3/ba$j;->preview_image_id:I

    invoke-virtual {p0, v1, v0}, Lcom/android/launcher3/dragndrop/DragLayer;->setTag(ILjava/lang/Object;)V

    :cond_0
    return-object v0
.end method


# virtual methods
.method public M(Landroid/view/View;)V
    .locals 5

    .line 48
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    .line 49
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    .line 51
    iget-object v2, p0, Lcom/android/launcher3/folder/PreviewImageView;->mBitmap:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/android/launcher3/folder/PreviewImageView;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    if-ne v2, v0, :cond_0

    iget-object v2, p0, Lcom/android/launcher3/folder/PreviewImageView;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    if-eq v2, v1, :cond_1

    .line 52
    :cond_0
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lcom/android/launcher3/folder/PreviewImageView;->mBitmap:Landroid/graphics/Bitmap;

    .line 53
    new-instance v2, Landroid/graphics/Canvas;

    iget-object v3, p0, Lcom/android/launcher3/folder/PreviewImageView;->mBitmap:Landroid/graphics/Bitmap;

    invoke-direct {v2, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v2, p0, Lcom/android/launcher3/folder/PreviewImageView;->mCanvas:Landroid/graphics/Canvas;

    .line 57
    :cond_1
    invoke-virtual {p0}, Lcom/android/launcher3/folder/PreviewImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    instance-of v2, v2, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;

    if-eqz v2, :cond_2

    .line 58
    invoke-virtual {p0}, Lcom/android/launcher3/folder/PreviewImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;

    goto :goto_0

    .line 60
    :cond_2
    new-instance v2, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;

    invoke-direct {v2, v0, v1}, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;-><init>(II)V

    .line 65
    :goto_0
    iget-object v3, p0, Lcom/android/launcher3/folder/PreviewImageView;->abk:Lcom/android/launcher3/dragndrop/DragLayer;

    iget-object v4, p0, Lcom/android/launcher3/folder/PreviewImageView;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {v3, p1, v4}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Landroid/view/View;Landroid/graphics/Rect;)F

    move-result v3

    const/4 v4, 0x1

    .line 66
    iput-boolean v4, v2, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->VK:Z

    .line 67
    iget-object v4, p0, Lcom/android/launcher3/folder/PreviewImageView;->mTempRect:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->left:I

    iput v4, v2, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->x:I

    .line 68
    iget-object v4, p0, Lcom/android/launcher3/folder/PreviewImageView;->mTempRect:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->top:I

    iput v4, v2, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->y:I

    int-to-float v0, v0

    mul-float v0, v0, v3

    float-to-int v0, v0

    .line 69
    iput v0, v2, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->width:I

    int-to-float v0, v1

    mul-float v3, v3, v0

    float-to-int v0, v3

    .line 70
    iput v0, v2, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->height:I

    .line 72
    iget-object v0, p0, Lcom/android/launcher3/folder/PreviewImageView;->mCanvas:Landroid/graphics/Canvas;

    const/4 v1, 0x0

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 73
    iget-object v0, p0, Lcom/android/launcher3/folder/PreviewImageView;->mCanvas:Landroid/graphics/Canvas;

    invoke-virtual {p1, v0}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 74
    iget-object p1, p0, Lcom/android/launcher3/folder/PreviewImageView;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/folder/PreviewImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 78
    invoke-virtual {p0}, Lcom/android/launcher3/folder/PreviewImageView;->qP()V

    .line 79
    iget-object p1, p0, Lcom/android/launcher3/folder/PreviewImageView;->abk:Lcom/android/launcher3/dragndrop/DragLayer;

    invoke-virtual {p1, p0, v2}, Lcom/android/launcher3/dragndrop/DragLayer;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public qP()V
    .locals 2

    .line 83
    iget-object v0, p0, Lcom/android/launcher3/folder/PreviewImageView;->abk:Lcom/android/launcher3/dragndrop/DragLayer;

    invoke-virtual {v0, p0}, Lcom/android/launcher3/dragndrop/DragLayer;->indexOfChild(Landroid/view/View;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 84
    iget-object v0, p0, Lcom/android/launcher3/folder/PreviewImageView;->abk:Lcom/android/launcher3/dragndrop/DragLayer;

    invoke-virtual {v0, p0}, Lcom/android/launcher3/dragndrop/DragLayer;->removeView(Landroid/view/View;)V

    :cond_0
    return-void
.end method
