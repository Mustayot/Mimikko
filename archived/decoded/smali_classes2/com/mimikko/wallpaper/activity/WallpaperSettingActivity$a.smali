.class public Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity$a;
.super Landroid/support/v7/widget/RecyclerView$ItemDecoration;
.source "WallpaperSettingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field private cqo:I

.field final synthetic dxF:Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;I)V
    .locals 0

    .line 407
    iput-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity$a;->dxF:Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;

    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$ItemDecoration;-><init>()V

    .line 408
    iput p2, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity$a;->cqo:I

    return-void
.end method


# virtual methods
.method public getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$State;)V
    .locals 0

    .line 413
    iget p2, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity$a;->cqo:I

    iput p2, p1, Landroid/graphics/Rect;->left:I

    return-void
.end method
