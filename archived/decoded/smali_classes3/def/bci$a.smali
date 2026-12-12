.class Ldef/bci$a;
.super Ljava/lang/Object;
.source "DefaultAlbumLoader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bci;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field cEW:Ljava/lang/String;

.field mBitmap:Landroid/graphics/Bitmap;

.field mImageView:Landroid/widget/ImageView;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 373
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ldef/bci$1;)V
    .locals 0

    .line 373
    invoke-direct {p0}, Ldef/bci$a;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 380
    iget-object v0, p0, Ldef/bci$a;->cEW:Ljava/lang/String;

    iget-object v1, p0, Ldef/bci$a;->mImageView:Landroid/widget/ImageView;

    sget v2, Ldef/bbg$h;->album_image_load_tag:I

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 381
    iget-object v0, p0, Ldef/bci$a;->mBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    .line 382
    iget-object v0, p0, Ldef/bci$a;->mImageView:Landroid/widget/ImageView;

    invoke-static {}, Ldef/bci;->aqI()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 384
    :cond_0
    iget-object v0, p0, Ldef/bci$a;->mImageView:Landroid/widget/ImageView;

    iget-object v1, p0, Ldef/bci$a;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_1
    :goto_0
    return-void
.end method
