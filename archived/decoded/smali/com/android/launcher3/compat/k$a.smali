.class Lcom/android/launcher3/compat/k$a;
.super Landroid/content/pm/LauncherApps$Callback;
.source "LauncherAppsCompatVL.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/compat/k;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field private final Sx:Lcom/android/launcher3/compat/i$a;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/compat/i$a;)V
    .locals 0

    .line 163
    invoke-direct {p0}, Landroid/content/pm/LauncherApps$Callback;-><init>()V

    .line 164
    iput-object p1, p0, Lcom/android/launcher3/compat/k$a;->Sx:Lcom/android/launcher3/compat/i$a;

    return-void
.end method


# virtual methods
.method public onPackageAdded(Ljava/lang/String;Landroid/os/UserHandle;)V
    .locals 1

    .line 174
    iget-object v0, p0, Lcom/android/launcher3/compat/k$a;->Sx:Lcom/android/launcher3/compat/i$a;

    invoke-interface {v0, p1, p2}, Lcom/android/launcher3/compat/i$a;->onPackageAdded(Ljava/lang/String;Landroid/os/UserHandle;)V

    return-void
.end method

.method public onPackageChanged(Ljava/lang/String;Landroid/os/UserHandle;)V
    .locals 1

    .line 179
    iget-object v0, p0, Lcom/android/launcher3/compat/k$a;->Sx:Lcom/android/launcher3/compat/i$a;

    invoke-interface {v0, p1, p2}, Lcom/android/launcher3/compat/i$a;->onPackageChanged(Ljava/lang/String;Landroid/os/UserHandle;)V

    return-void
.end method

.method public onPackageRemoved(Ljava/lang/String;Landroid/os/UserHandle;)V
    .locals 1

    .line 169
    iget-object v0, p0, Lcom/android/launcher3/compat/k$a;->Sx:Lcom/android/launcher3/compat/i$a;

    invoke-interface {v0, p1, p2}, Lcom/android/launcher3/compat/i$a;->onPackageRemoved(Ljava/lang/String;Landroid/os/UserHandle;)V

    return-void
.end method

.method public onPackagesAvailable([Ljava/lang/String;Landroid/os/UserHandle;Z)V
    .locals 1

    .line 184
    iget-object v0, p0, Lcom/android/launcher3/compat/k$a;->Sx:Lcom/android/launcher3/compat/i$a;

    invoke-interface {v0, p1, p2, p3}, Lcom/android/launcher3/compat/i$a;->onPackagesAvailable([Ljava/lang/String;Landroid/os/UserHandle;Z)V

    return-void
.end method

.method public onPackagesSuspended([Ljava/lang/String;Landroid/os/UserHandle;)V
    .locals 1

    .line 195
    iget-object v0, p0, Lcom/android/launcher3/compat/k$a;->Sx:Lcom/android/launcher3/compat/i$a;

    invoke-interface {v0, p1, p2}, Lcom/android/launcher3/compat/i$a;->onPackagesSuspended([Ljava/lang/String;Landroid/os/UserHandle;)V

    return-void
.end method

.method public onPackagesUnavailable([Ljava/lang/String;Landroid/os/UserHandle;Z)V
    .locals 1

    .line 190
    iget-object v0, p0, Lcom/android/launcher3/compat/k$a;->Sx:Lcom/android/launcher3/compat/i$a;

    invoke-interface {v0, p1, p2, p3}, Lcom/android/launcher3/compat/i$a;->onPackagesUnavailable([Ljava/lang/String;Landroid/os/UserHandle;Z)V

    return-void
.end method

.method public onPackagesUnsuspended([Ljava/lang/String;Landroid/os/UserHandle;)V
    .locals 1

    .line 200
    iget-object v0, p0, Lcom/android/launcher3/compat/k$a;->Sx:Lcom/android/launcher3/compat/i$a;

    invoke-interface {v0, p1, p2}, Lcom/android/launcher3/compat/i$a;->onPackagesUnsuspended([Ljava/lang/String;Landroid/os/UserHandle;)V

    return-void
.end method

.method public onShortcutsChanged(Ljava/lang/String;Ljava/util/List;Landroid/os/UserHandle;)V
    .locals 3
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Landroid/os/UserHandle;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroid/content/pm/ShortcutInfo;",
            ">;",
            "Landroid/os/UserHandle;",
            ")V"
        }
    .end annotation

    .line 207
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 208
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/ShortcutInfo;

    .line 209
    new-instance v2, Lcom/android/launcher3/shortcuts/e;

    invoke-direct {v2, v1}, Lcom/android/launcher3/shortcuts/e;-><init>(Landroid/content/pm/ShortcutInfo;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 212
    :cond_0
    iget-object p2, p0, Lcom/android/launcher3/compat/k$a;->Sx:Lcom/android/launcher3/compat/i$a;

    invoke-interface {p2, p1, v0, p3}, Lcom/android/launcher3/compat/i$a;->onShortcutsChanged(Ljava/lang/String;Ljava/util/List;Landroid/os/UserHandle;)V

    return-void
.end method
