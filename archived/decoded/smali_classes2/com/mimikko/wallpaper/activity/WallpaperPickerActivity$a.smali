.class public Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity$a;
.super Ljava/lang/Object;
.source "WallpaperPickerActivity.java"

# interfaces
.implements Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field final synthetic dwX:Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;


# direct methods
.method public constructor <init>(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;)V
    .locals 0

    .line 385
    iput-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity$a;->dwX:Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;Landroid/view/View;F)V
    .locals 2

    .line 388
    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result p1

    int-to-float p1, p1

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p1, v0

    invoke-virtual {p2, p1}, Landroid/view/View;->setPivotX(F)V

    .line 389
    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p1, v0

    invoke-virtual {p2, p1}, Landroid/view/View;->setPivotY(F)V

    .line 390
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const v0, 0x3e99999a    # 0.3f

    mul-float p1, p1, v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float p1, v1, p1

    .line 391
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p3

    mul-float p3, p3, v0

    sub-float/2addr v1, p3

    .line 392
    invoke-virtual {p2, p1}, Landroid/view/View;->setScaleX(F)V

    .line 393
    invoke-virtual {p2, p1}, Landroid/view/View;->setScaleY(F)V

    .line 394
    invoke-virtual {p2, v1}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method
