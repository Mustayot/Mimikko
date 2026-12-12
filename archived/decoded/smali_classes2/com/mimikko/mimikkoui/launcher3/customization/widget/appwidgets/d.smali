.class public Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/d;
.super Lcom/android/launcher3/model/q;
.source "MimikkoWidgetsModel.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Lcom/android/launcher3/model/q;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/ad;Lcom/android/launcher3/util/u;)V
    .locals 8
    .param p2    # Lcom/android/launcher3/util/u;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 35
    invoke-static {}, Lcom/android/launcher3/util/v;->sZ()V

    .line 37
    invoke-virtual {p1}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 38
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 40
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 41
    invoke-virtual {p1}, Lcom/android/launcher3/ad;->kA()Lcom/android/launcher3/y;

    move-result-object v3

    .line 45
    invoke-static {v0}, Lcom/android/launcher3/compat/b;->am(Landroid/content/Context;)Lcom/android/launcher3/compat/b;

    move-result-object v4

    .line 46
    invoke-virtual {v4, p2}, Lcom/android/launcher3/compat/b;->d(Lcom/android/launcher3/util/u;)Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_3

    .line 48
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/appwidget/AppWidgetProviderInfo;

    .line 50
    iget-object v6, v5, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v6}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "huawei"

    .line 51
    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_0

    goto :goto_0

    .line 55
    :cond_0
    invoke-static {}, Ldef/ayx;->alY()Ldef/ayx;

    move-result-object v7

    invoke-virtual {v7, v6}, Ldef/ayx;->gA(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_0

    .line 59
    :cond_1
    sget-boolean v6, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v6, :cond_2

    .line 60
    new-instance v6, Lcom/android/launcher3/model/p;

    .line 61
    invoke-static {v0, v5}, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->a(Landroid/content/Context;Landroid/appwidget/AppWidgetProviderInfo;)Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    move-result-object v5

    invoke-direct {v6, v5, v2, v3}, Lcom/android/launcher3/model/p;-><init>(Lcom/android/launcher3/LauncherAppWidgetProviderInfo;Landroid/content/pm/PackageManager;Lcom/android/launcher3/y;)V

    .line 60
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 63
    :cond_2
    new-instance v6, Lcom/android/launcher3/model/p;

    .line 64
    invoke-static {v0, v5}, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->a(Landroid/content/Context;Landroid/appwidget/AppWidgetProviderInfo;)Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    move-result-object v5

    .line 65
    invoke-static {}, Lcom/android/launcher3/compat/r;->oX()Lcom/android/launcher3/compat/r;

    move-result-object v7

    invoke-virtual {v7}, Lcom/android/launcher3/compat/r;->getUser()Landroid/os/UserHandle;

    move-result-object v7

    invoke-direct {v6, v5, v2, v3, v7}, Lcom/android/launcher3/model/p;-><init>(Lcom/android/launcher3/LauncherAppWidgetProviderInfo;Landroid/content/pm/PackageManager;Lcom/android/launcher3/y;Landroid/os/UserHandle;)V

    .line 63
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 71
    :cond_3
    invoke-static {v0}, Lcom/android/launcher3/compat/i;->an(Landroid/content/Context;)Lcom/android/launcher3/compat/i;

    move-result-object v0

    .line 72
    invoke-virtual {v0, p2}, Lcom/android/launcher3/compat/i;->e(Lcom/android/launcher3/util/u;)Ljava/util/List;

    move-result-object v0

    .line 71
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/compat/q;

    .line 73
    new-instance v3, Lcom/android/launcher3/model/p;

    invoke-direct {v3, v2}, Lcom/android/launcher3/model/p;-><init>(Lcom/android/launcher3/compat/q;)V

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 76
    :cond_4
    invoke-virtual {p0, v1, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/d;->a(Ljava/util/ArrayList;Lcom/android/launcher3/ad;Lcom/android/launcher3/util/u;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    const-string v2, "MimikkoWidgetsModel"

    const-string v3, "update: "

    .line 83
    invoke-static {v2, v3, v0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 89
    :goto_2
    invoke-virtual {p1}, Lcom/android/launcher3/ad;->kz()Lcom/android/launcher3/bh;

    move-result-object p1

    invoke-virtual {p1, v1, p2}, Lcom/android/launcher3/bh;->a(Ljava/util/ArrayList;Lcom/android/launcher3/util/u;)V

    return-void
.end method
