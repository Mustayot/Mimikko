.class public abstract Lcom/android/launcher3/compat/i;
.super Ljava/lang/Object;
.source "LauncherAppsCompat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/compat/i$a;
    }
.end annotation


# static fields
.field private static Sr:Lcom/android/launcher3/compat/i;

.field private static final Ss:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 54
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/launcher3/compat/i;->Ss:Ljava/lang/Object;

    return-void
.end method

.method protected constructor <init>()V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static an(Landroid/content/Context;)Lcom/android/launcher3/compat/i;
    .locals 2

    .line 57
    sget-object v0, Lcom/android/launcher3/compat/i;->Ss:Ljava/lang/Object;

    monitor-enter v0

    .line 58
    :try_start_0
    sget-object v1, Lcom/android/launcher3/compat/i;->Sr:Lcom/android/launcher3/compat/i;

    if-nez v1, :cond_2

    .line 59
    sget-boolean v1, Lcom/android/launcher3/bf;->Jq:Z

    if-eqz v1, :cond_0

    .line 60
    new-instance v1, Lcom/android/launcher3/compat/l;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/android/launcher3/compat/l;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/android/launcher3/compat/i;->Sr:Lcom/android/launcher3/compat/i;

    goto :goto_0

    .line 61
    :cond_0
    sget-boolean v1, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v1, :cond_1

    .line 62
    new-instance v1, Lcom/android/launcher3/compat/k;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/android/launcher3/compat/k;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/android/launcher3/compat/i;->Sr:Lcom/android/launcher3/compat/i;

    goto :goto_0

    .line 64
    :cond_1
    new-instance v1, Lcom/android/launcher3/compat/j;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/android/launcher3/compat/j;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/android/launcher3/compat/i;->Sr:Lcom/android/launcher3/compat/i;

    .line 67
    :cond_2
    :goto_0
    sget-object p0, Lcom/android/launcher3/compat/i;->Sr:Lcom/android/launcher3/compat/i;

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    .line 68
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method


# virtual methods
.method public abstract a(Landroid/content/ComponentName;Landroid/os/UserHandle;Landroid/graphics/Rect;Landroid/os/Bundle;)V
.end method

.method public abstract a(Lcom/android/launcher3/compat/i$a;)V
.end method

.method public abstract b(Landroid/content/Intent;Landroid/os/UserHandle;)Lcom/android/launcher3/compat/f;
.end method

.method public abstract b(Landroid/content/ComponentName;Landroid/os/UserHandle;Landroid/graphics/Rect;Landroid/os/Bundle;)V
.end method

.method public abstract b(Lcom/android/launcher3/compat/i$a;)V
.end method

.method public abstract d(Landroid/content/ComponentName;Landroid/os/UserHandle;)Z
.end method

.method public abstract e(Lcom/android/launcher3/util/u;)Ljava/util/List;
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
            "Lcom/android/launcher3/compat/q;",
            ">;"
        }
    .end annotation
.end method

.method public e(Landroid/content/ComponentName;Landroid/os/UserHandle;)V
    .locals 1

    const/4 v0, 0x0

    .line 110
    invoke-virtual {p0, p1, p2, v0, v0}, Lcom/android/launcher3/compat/i;->b(Landroid/content/ComponentName;Landroid/os/UserHandle;Landroid/graphics/Rect;Landroid/os/Bundle;)V

    return-void
.end method

.method public abstract g(Ljava/lang/String;Landroid/os/UserHandle;)Z
.end method

.method public abstract getActivityList(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/os/UserHandle;",
            ")",
            "Ljava/util/List<",
            "Lcom/android/launcher3/compat/f;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getApplicationInfo(Ljava/lang/String;ILandroid/os/UserHandle;)Landroid/content/pm/ApplicationInfo;
.end method

.method public abstract getShortcutIconDrawable(Landroid/content/pm/ShortcutInfo;I)Landroid/graphics/drawable/Drawable;
.end method

.method public abstract getShortcuts(Landroid/content/pm/LauncherApps$ShortcutQuery;Landroid/os/UserHandle;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/LauncherApps$ShortcutQuery;",
            "Landroid/os/UserHandle;",
            ")",
            "Ljava/util/List<",
            "Landroid/content/pm/ShortcutInfo;",
            ">;"
        }
    .end annotation
.end method

.method public abstract hasShortcutHostPermission()Z
.end method

.method public abstract pinShortcuts(Ljava/lang/String;Ljava/util/List;Landroid/os/UserHandle;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/os/UserHandle;",
            ")V"
        }
    .end annotation
.end method

.method public abstract startShortcut(Landroid/content/pm/ShortcutInfo;Landroid/graphics/Rect;Landroid/os/Bundle;)V
.end method

.method public abstract startShortcut(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Rect;Landroid/os/Bundle;Landroid/os/UserHandle;)V
.end method
