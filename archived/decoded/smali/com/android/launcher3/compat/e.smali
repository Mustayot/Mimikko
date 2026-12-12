.class Lcom/android/launcher3/compat/e;
.super Lcom/android/launcher3/compat/d;
.source "AppWidgetManagerCompatVO.java"


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 32
    invoke-direct {p0, p1}, Lcom/android/launcher3/compat/d;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public d(Lcom/android/launcher3/util/u;)Ljava/util/List;
    .locals 2
    .param p1    # Lcom/android/launcher3/util/u;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/launcher3/util/u;",
            ")",
            "Ljava/util/List<",
            "Landroid/appwidget/AppWidgetProviderInfo;",
            ">;"
        }
    .end annotation

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 41
    invoke-super {p0, p1}, Lcom/android/launcher3/compat/d;->d(Lcom/android/launcher3/util/u;)Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 43
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/compat/e;->Sl:Landroid/appwidget/AppWidgetManager;

    iget-object v1, p1, Lcom/android/launcher3/util/u;->mPackageName:Ljava/lang/String;

    iget-object p1, p1, Lcom/android/launcher3/util/u;->xA:Landroid/os/UserHandle;

    invoke-virtual {v0, v1, p1}, Landroid/appwidget/AppWidgetManager;->getInstalledProvidersForPackage(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
