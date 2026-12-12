.class Lcom/android/launcher3/dragndrop/f$a;
.super Landroid/graphics/drawable/Drawable;
.source "FolderAdaptiveIcon.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/dragndrop/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field private final WL:F

.field private final WM:F

.field private final mBitmap:Landroid/graphics/Bitmap;

.field private final mPaint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;FF)V
    .locals 2

    .line 151
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 146
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/launcher3/dragndrop/f$a;->mPaint:Landroid/graphics/Paint;

    .line 152
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/f$a;->mBitmap:Landroid/graphics/Bitmap;

    .line 153
    iput p2, p0, Lcom/android/launcher3/dragndrop/f$a;->WL:F

    .line 154
    iput p3, p0, Lcom/android/launcher3/dragndrop/f$a;->WM:F

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 159
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/f$a;->mBitmap:Landroid/graphics/Bitmap;

    iget v1, p0, Lcom/android/launcher3/dragndrop/f$a;->WL:F

    iget v2, p0, Lcom/android/launcher3/dragndrop/f$a;->WM:F

    iget-object v3, p0, Lcom/android/launcher3/dragndrop/f$a;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 0

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 167
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/f$a;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
