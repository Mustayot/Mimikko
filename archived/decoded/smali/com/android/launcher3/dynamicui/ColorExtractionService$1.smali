.class Lcom/android/launcher3/dynamicui/ColorExtractionService$1;
.super Ljava/lang/Object;
.source "ColorExtractionService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/dynamicui/ColorExtractionService;->onStartJob(Landroid/app/job/JobParameters;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Xs:Landroid/app/job/JobParameters;

.field final synthetic Xt:Lcom/android/launcher3/dynamicui/ColorExtractionService;


# direct methods
.method constructor <init>(Lcom/android/launcher3/dynamicui/ColorExtractionService;Landroid/app/job/JobParameters;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lcom/android/launcher3/dynamicui/ColorExtractionService$1;->Xt:Lcom/android/launcher3/dynamicui/ColorExtractionService;

    iput-object p2, p0, Lcom/android/launcher3/dynamicui/ColorExtractionService$1;->Xs:Landroid/app/job/JobParameters;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 78
    iget-object v0, p0, Lcom/android/launcher3/dynamicui/ColorExtractionService$1;->Xt:Lcom/android/launcher3/dynamicui/ColorExtractionService;

    invoke-static {v0}, Landroid/app/WallpaperManager;->getInstance(Landroid/content/Context;)Landroid/app/WallpaperManager;

    move-result-object v0

    .line 80
    invoke-static {v0}, Lcom/android/launcher3/dynamicui/c;->a(Landroid/app/WallpaperManager;)I

    move-result v1

    .line 82
    new-instance v2, Lcom/android/launcher3/dynamicui/b;

    invoke-direct {v2}, Lcom/android/launcher3/dynamicui/b;-><init>()V

    .line 83
    invoke-virtual {v0}, Landroid/app/WallpaperManager;->getWallpaperInfo()Landroid/app/WallpaperInfo;

    move-result-object v0

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    .line 85
    invoke-virtual {v2, v3}, Lcom/android/launcher3/dynamicui/b;->a(Landroid/support/v7/graphics/Palette;)V

    .line 88
    invoke-virtual {v2, v3}, Lcom/android/launcher3/dynamicui/b;->c(Landroid/support/v7/graphics/Palette;)V

    goto :goto_0

    .line 93
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/dynamicui/ColorExtractionService$1;->Xt:Lcom/android/launcher3/dynamicui/ColorExtractionService;

    invoke-static {v0}, Lcom/android/launcher3/dynamicui/ColorExtractionService;->a(Lcom/android/launcher3/dynamicui/ColorExtractionService;)Landroid/support/v7/graphics/Palette;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/android/launcher3/dynamicui/b;->a(Landroid/support/v7/graphics/Palette;)V

    .line 100
    iget-object v0, p0, Lcom/android/launcher3/dynamicui/ColorExtractionService$1;->Xt:Lcom/android/launcher3/dynamicui/ColorExtractionService;

    invoke-static {v0}, Lcom/android/launcher3/dynamicui/ColorExtractionService;->b(Lcom/android/launcher3/dynamicui/ColorExtractionService;)Landroid/support/v7/graphics/Palette;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/android/launcher3/dynamicui/b;->c(Landroid/support/v7/graphics/Palette;)V

    .line 105
    :goto_0
    invoke-virtual {v2}, Lcom/android/launcher3/dynamicui/b;->pM()Ljava/lang/String;

    move-result-object v0

    .line 106
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    const-string v4, "extra_wallpaperId"

    .line 107
    invoke-virtual {v2, v4, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v1, "extra_extractedColors"

    .line 108
    invoke-virtual {v2, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    iget-object v0, p0, Lcom/android/launcher3/dynamicui/ColorExtractionService$1;->Xt:Lcom/android/launcher3/dynamicui/ColorExtractionService;

    invoke-virtual {v0}, Lcom/android/launcher3/dynamicui/ColorExtractionService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/android/launcher3/al$e;->CONTENT_URI:Landroid/net/Uri;

    const-string v4, "set_extracted_colors_and_wallpaper_id_setting"

    invoke-virtual {v0, v1, v4, v3, v2}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    .line 113
    iget-object v0, p0, Lcom/android/launcher3/dynamicui/ColorExtractionService$1;->Xt:Lcom/android/launcher3/dynamicui/ColorExtractionService;

    iget-object v1, p0, Lcom/android/launcher3/dynamicui/ColorExtractionService$1;->Xs:Landroid/app/job/JobParameters;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/dynamicui/ColorExtractionService;->jobFinished(Landroid/app/job/JobParameters;Z)V

    return-void
.end method
