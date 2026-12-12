.class Lcom/android/launcher3/compat/WallpaperManagerCompatVL$2;
.super Landroid/content/BroadcastReceiver;
.source "WallpaperManagerCompatVL.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/compat/WallpaperManagerCompatVL;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Th:Lcom/android/launcher3/compat/WallpaperManagerCompatVL;


# direct methods
.method constructor <init>(Lcom/android/launcher3/compat/WallpaperManagerCompatVL;)V
    .locals 0

    .line 106
    iput-object p1, p0, Lcom/android/launcher3/compat/WallpaperManagerCompatVL$2;->Th:Lcom/android/launcher3/compat/WallpaperManagerCompatVL;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 109
    iget-object p1, p0, Lcom/android/launcher3/compat/WallpaperManagerCompatVL$2;->Th:Lcom/android/launcher3/compat/WallpaperManagerCompatVL;

    const-string v0, "wallpaper_parsed_colors"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/android/launcher3/compat/WallpaperManagerCompatVL;->a(Lcom/android/launcher3/compat/WallpaperManagerCompatVL;Ljava/lang/String;)V

    return-void
.end method
