.class public Lcom/android/launcher3/dragndrop/f;
.super Landroid/graphics/drawable/AdaptiveIconDrawable;
.source "FolderAdaptiveIcon.java"


# annotations
.annotation build Landroid/annotation/TargetApi;
    value = 0x1a
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/dragndrop/f$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "FolderAdaptiveIcon"


# instance fields
.field private final WI:Landroid/graphics/Path;

.field private final Wp:Landroid/graphics/drawable/Drawable;


# direct methods
.method private constructor <init>(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/Path;)V
    .locals 0

    .line 54
    invoke-direct {p0, p1, p2}, Landroid/graphics/drawable/AdaptiveIconDrawable;-><init>(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 55
    iput-object p3, p0, Lcom/android/launcher3/dragndrop/f;->Wp:Landroid/graphics/drawable/Drawable;

    .line 56
    iput-object p4, p0, Lcom/android/launcher3/dragndrop/f;->WI:Landroid/graphics/Path;

    return-void
.end method

.method public static a(Lcom/android/launcher3/Launcher;JLandroid/graphics/Point;)Lcom/android/launcher3/dragndrop/f;
    .locals 9

    .line 70
    invoke-static {}, Lcom/android/launcher3/util/v;->tb()V

    .line 71
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$g;->blur_size_medium_outline:I

    .line 72
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 75
    iget v1, p3, Landroid/graphics/Point;->x:I

    sub-int/2addr v1, v0

    iget v2, p3, Landroid/graphics/Point;->y:I

    sub-int/2addr v2, v0

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v7

    .line 79
    invoke-static {}, Landroid/graphics/drawable/AdaptiveIconDrawable;->getExtraInsetFraction()F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    mul-float v0, v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    add-float/2addr v0, v1

    .line 80
    iget v1, p3, Landroid/graphics/Point;->x:I

    int-to-float v1, v1

    mul-float v1, v1, v0

    float-to-int v1, v1

    iget p3, p3, Landroid/graphics/Point;->y:I

    int-to-float p3, p3

    mul-float p3, p3, v0

    float-to-int p3, p3

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, p3, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 87
    :try_start_0
    new-instance p3, Lcom/android/launcher3/ap;

    invoke-direct {p3}, Lcom/android/launcher3/ap;-><init>()V

    new-instance v0, Lcom/android/launcher3/dragndrop/f$1;

    move-object v3, v0

    move-object v4, p0

    move-wide v5, p1

    invoke-direct/range {v3 .. v8}, Lcom/android/launcher3/dragndrop/f$1;-><init>(Lcom/android/launcher3/Launcher;JLandroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V

    invoke-virtual {p3, v0}, Lcom/android/launcher3/ap;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object p0

    .line 93
    invoke-interface {p0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/launcher3/dragndrop/f;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    const-string p1, "FolderAdaptiveIcon"

    const-string p2, "Unable to create folder icon"

    .line 95
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method private static a(Lcom/android/launcher3/folder/FolderIcon;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)Lcom/android/launcher3/dragndrop/f;
    .locals 6

    .line 105
    invoke-static {}, Lcom/android/launcher3/util/v;->ta()V

    .line 106
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderIcon;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$g;->blur_size_medium_outline:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    .line 108
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2}, Landroid/graphics/Canvas;-><init>()V

    .line 109
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderIcon;->getFolderBackground()Lcom/android/launcher3/folder/f;

    move-result-object v3

    .line 112
    invoke-virtual {v2, p1}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 113
    invoke-virtual {v3, v2}, Lcom/android/launcher3/folder/f;->drawShadow(Landroid/graphics/Canvas;)V

    .line 114
    invoke-virtual {v3, v2}, Lcom/android/launcher3/folder/f;->h(Landroid/graphics/Canvas;)V

    .line 115
    invoke-virtual {p0, v2}, Lcom/android/launcher3/folder/FolderIcon;->g(Landroid/graphics/Canvas;)V

    .line 118
    invoke-static {}, Landroid/graphics/drawable/AdaptiveIconDrawable;->getExtraInsetFraction()F

    move-result v4

    .line 119
    invoke-static {}, Landroid/graphics/drawable/AdaptiveIconDrawable;->getExtraInsetFraction()F

    move-result v5

    mul-float v5, v5, v1

    const/high16 v1, 0x3f800000    # 1.0f

    add-float/2addr v5, v1

    div-float/2addr v4, v5

    .line 120
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float v1, v1, v4

    .line 121
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float v4, v4, v5

    .line 123
    invoke-virtual {v2, p2}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 124
    invoke-virtual {v2, v1, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 125
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderIcon;->getPreviewItemManager()Lcom/android/launcher3/folder/h;

    move-result-object p0

    invoke-virtual {p0, v2}, Lcom/android/launcher3/folder/h;->draw(Landroid/graphics/Canvas;)V

    const/4 p0, 0x0

    .line 126
    invoke-virtual {v2, p0}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 129
    new-instance p0, Landroid/graphics/Path;

    invoke-direct {p0}, Landroid/graphics/Path;-><init>()V

    .line 130
    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    .line 131
    invoke-virtual {v2, v0, v0}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 132
    invoke-virtual {v3}, Lcom/android/launcher3/folder/f;->qI()Landroid/graphics/Path;

    move-result-object v5

    invoke-virtual {v5, v2, p0}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;Landroid/graphics/Path;)V

    .line 134
    new-instance v2, Lcom/android/launcher3/dragndrop/f$a;

    invoke-direct {v2, p1, v0, v0}, Lcom/android/launcher3/dragndrop/f$a;-><init>(Landroid/graphics/Bitmap;FF)V

    .line 135
    new-instance p1, Lcom/android/launcher3/dragndrop/f$a;

    sub-float v1, v0, v1

    sub-float/2addr v0, v4

    invoke-direct {p1, p2, v1, v0}, Lcom/android/launcher3/dragndrop/f$a;-><init>(Landroid/graphics/Bitmap;FF)V

    .line 138
    new-instance p2, Lcom/android/launcher3/dragndrop/f;

    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {v3}, Lcom/android/launcher3/folder/f;->qF()I

    move-result v1

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-direct {p2, v0, p1, v2, p0}, Lcom/android/launcher3/dragndrop/f;-><init>(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/Path;)V

    return-object p2
.end method

.method static synthetic b(Lcom/android/launcher3/folder/FolderIcon;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)Lcom/android/launcher3/dragndrop/f;
    .locals 0

    .line 47
    invoke-static {p0, p1, p2}, Lcom/android/launcher3/dragndrop/f;->a(Lcom/android/launcher3/folder/FolderIcon;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)Lcom/android/launcher3/dragndrop/f;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getIconMask()Landroid/graphics/Path;
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/f;->WI:Landroid/graphics/Path;

    return-object v0
.end method

.method public pD()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/f;->Wp:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method
