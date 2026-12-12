.class public abstract Lcom/android/launcher3/compat/b;
.super Ljava/lang/Object;
.source "AppWidgetManagerCompat.java"


# static fields
.field private static final Sj:Ljava/lang/Object;

.field private static Sk:Lcom/android/launcher3/compat/b;


# instance fields
.field final Sl:Landroid/appwidget/AppWidgetManager;

.field final mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 37
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/launcher3/compat/b;->Sj:Ljava/lang/Object;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    iput-object p1, p0, Lcom/android/launcher3/compat/b;->mContext:Landroid/content/Context;

    .line 60
    invoke-static {p1}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/compat/b;->Sl:Landroid/appwidget/AppWidgetManager;

    return-void
.end method

.method public static am(Landroid/content/Context;)Lcom/android/launcher3/compat/b;
    .locals 2

    .line 41
    sget-object v0, Lcom/android/launcher3/compat/b;->Sj:Ljava/lang/Object;

    monitor-enter v0

    .line 42
    :try_start_0
    sget-object v1, Lcom/android/launcher3/compat/b;->Sk:Lcom/android/launcher3/compat/b;

    if-nez v1, :cond_2

    .line 43
    sget-boolean v1, Lcom/android/launcher3/bf;->Jq:Z

    if-eqz v1, :cond_0

    .line 44
    new-instance v1, Lcom/android/launcher3/compat/e;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/android/launcher3/compat/e;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/android/launcher3/compat/b;->Sk:Lcom/android/launcher3/compat/b;

    goto :goto_0

    .line 45
    :cond_0
    sget-boolean v1, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v1, :cond_1

    .line 46
    new-instance v1, Lcom/android/launcher3/compat/d;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/android/launcher3/compat/d;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/android/launcher3/compat/b;->Sk:Lcom/android/launcher3/compat/b;

    goto :goto_0

    .line 48
    :cond_1
    new-instance v1, Lcom/android/launcher3/compat/c;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/android/launcher3/compat/c;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/android/launcher3/compat/b;->Sk:Lcom/android/launcher3/compat/b;

    .line 51
    :cond_2
    :goto_0
    sget-object p0, Lcom/android/launcher3/compat/b;->Sk:Lcom/android/launcher3/compat/b;

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    .line 52
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method


# virtual methods
.method public abstract a(Lcom/android/launcher3/LauncherAppWidgetProviderInfo;)Lcom/android/launcher3/compat/r;
.end method

.method public abstract a(ILandroid/appwidget/AppWidgetProviderInfo;Landroid/os/Bundle;)Z
.end method

.method public aU(I)Lcom/android/launcher3/LauncherAppWidgetProviderInfo;
    .locals 1

    .line 68
    invoke-virtual {p0, p1}, Lcom/android/launcher3/compat/b;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 69
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/compat/b;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->a(Landroid/content/Context;Landroid/appwidget/AppWidgetProviderInfo;)Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public abstract c(Landroid/content/ComponentName;Landroid/os/UserHandle;)Lcom/android/launcher3/LauncherAppWidgetProviderInfo;
.end method

.method public abstract d(Lcom/android/launcher3/util/u;)Ljava/util/List;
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
.end method

.method public getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/android/launcher3/compat/b;->Sl:Landroid/appwidget/AppWidgetManager;

    invoke-virtual {v0, p1}, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object p1

    return-object p1
.end method

.method public abstract oK()Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Lcom/android/launcher3/util/b;",
            "Landroid/appwidget/AppWidgetProviderInfo;",
            ">;"
        }
    .end annotation
.end method
