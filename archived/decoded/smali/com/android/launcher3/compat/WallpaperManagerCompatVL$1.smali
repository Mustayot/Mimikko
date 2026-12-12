.class Lcom/android/launcher3/compat/WallpaperManagerCompatVL$1;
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

    .line 84
    iput-object p1, p0, Lcom/android/launcher3/compat/WallpaperManagerCompatVL$1;->Th:Lcom/android/launcher3/compat/WallpaperManagerCompatVL;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 87
    iget-object p1, p0, Lcom/android/launcher3/compat/WallpaperManagerCompatVL$1;->Th:Lcom/android/launcher3/compat/WallpaperManagerCompatVL;

    invoke-static {p1}, Lcom/android/launcher3/compat/WallpaperManagerCompatVL;->a(Lcom/android/launcher3/compat/WallpaperManagerCompatVL;)V

    return-void
.end method
