.class Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity$1;
.super Landroid/support/v7/widget/RecyclerView$OnScrollListener;
.source "WallpaperPickerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->acf()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dwX:Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;)V
    .locals 0

    .line 133
    iput-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity$1;->dwX:Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;

    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$OnScrollListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrollStateChanged(Landroid/support/v7/widget/RecyclerView;I)V
    .locals 1

    .line 136
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity$1;->dwX:Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 137
    instance-of v0, p1, Landroid/app/Activity;

    if-eqz v0, :cond_0

    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->isDestroyed()Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    :cond_0
    if-eqz p2, :cond_2

    const/4 p1, 0x1

    if-ne p2, p1, :cond_1

    goto :goto_0

    .line 144
    :cond_1
    invoke-static {}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->auE()Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    move-result-object p1

    iget-object p2, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity$1;->dwX:Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;

    invoke-virtual {p2}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->gy(Landroid/content/Context;)V

    goto :goto_1

    .line 142
    :cond_2
    :goto_0
    invoke-static {}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->auE()Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    move-result-object p1

    iget-object p2, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity$1;->dwX:Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;

    invoke-virtual {p2}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->gx(Landroid/content/Context;)V

    :goto_1
    return-void
.end method
