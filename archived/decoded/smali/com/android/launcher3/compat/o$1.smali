.class Lcom/android/launcher3/compat/o$1;
.super Landroid/content/pm/PackageInstaller$SessionCallback;
.source "PackageInstallerCompatVL.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/compat/o;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic SK:Lcom/android/launcher3/compat/o;


# direct methods
.method constructor <init>(Lcom/android/launcher3/compat/o;)V
    .locals 0

    .line 95
    iput-object p1, p0, Lcom/android/launcher3/compat/o$1;->SK:Lcom/android/launcher3/compat/o;

    invoke-direct {p0}, Landroid/content/pm/PackageInstaller$SessionCallback;-><init>()V

    return-void
.end method

.method private aW(I)Landroid/content/pm/PackageInstaller$SessionInfo;
    .locals 3

    .line 140
    iget-object v0, p0, Lcom/android/launcher3/compat/o$1;->SK:Lcom/android/launcher3/compat/o;

    iget-object v1, p0, Lcom/android/launcher3/compat/o$1;->SK:Lcom/android/launcher3/compat/o;

    iget-object v1, v1, Lcom/android/launcher3/compat/o;->SE:Landroid/content/pm/PackageInstaller;

    invoke-virtual {v1, p1}, Landroid/content/pm/PackageInstaller;->getSessionInfo(I)Landroid/content/pm/PackageInstaller$SessionInfo;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/launcher3/compat/o;->a(Lcom/android/launcher3/compat/o;Landroid/content/pm/PackageInstaller$SessionInfo;)Landroid/content/pm/PackageInstaller$SessionInfo;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 141
    invoke-virtual {v0}, Landroid/content/pm/PackageInstaller$SessionInfo;->getAppPackageName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 142
    iget-object v1, p0, Lcom/android/launcher3/compat/o$1;->SK:Lcom/android/launcher3/compat/o;

    iget-object v1, v1, Lcom/android/launcher3/compat/o;->SD:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/content/pm/PackageInstaller$SessionInfo;->getAppPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 143
    iget-object p1, p0, Lcom/android/launcher3/compat/o$1;->SK:Lcom/android/launcher3/compat/o;

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/compat/o;->a(Landroid/content/pm/PackageInstaller$SessionInfo;Landroid/os/UserHandle;)V

    .line 144
    invoke-static {}, Lcom/android/launcher3/ad;->kv()Lcom/android/launcher3/ad;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 146
    invoke-virtual {p1}, Lcom/android/launcher3/ad;->kx()Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;

    move-result-object p1

    invoke-virtual {v0}, Landroid/content/pm/PackageInstaller$SessionInfo;->getAppPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->az(Ljava/lang/String;)V

    :cond_0
    return-object v0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public onActiveChanged(IZ)V
    .locals 0

    return-void
.end method

.method public onBadgingChanged(I)V
    .locals 0

    .line 136
    invoke-direct {p0, p1}, Lcom/android/launcher3/compat/o$1;->aW(I)Landroid/content/pm/PackageInstaller$SessionInfo;

    return-void
.end method

.method public onCreated(I)V
    .locals 0

    .line 99
    invoke-direct {p0, p1}, Lcom/android/launcher3/compat/o$1;->aW(I)Landroid/content/pm/PackageInstaller$SessionInfo;

    return-void
.end method

.method public onFinished(IZ)V
    .locals 2

    .line 113
    iget-object v0, p0, Lcom/android/launcher3/compat/o$1;->SK:Lcom/android/launcher3/compat/o;

    iget-object v0, v0, Lcom/android/launcher3/compat/o;->SD:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 114
    iget-object v1, p0, Lcom/android/launcher3/compat/o$1;->SK:Lcom/android/launcher3/compat/o;

    iget-object v1, v1, Lcom/android/launcher3/compat/o;->SD:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->remove(I)V

    if-eqz v0, :cond_1

    .line 117
    iget-object p1, p0, Lcom/android/launcher3/compat/o$1;->SK:Lcom/android/launcher3/compat/o;

    if-eqz p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    const/4 p2, 0x2

    :goto_0
    invoke-static {p2, v0}, Lcom/android/launcher3/compat/m$a;->d(ILjava/lang/String;)Lcom/android/launcher3/compat/m$a;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/android/launcher3/compat/o;->c(Lcom/android/launcher3/compat/m$a;)V

    :cond_1
    return-void
.end method

.method public onProgressChanged(IF)V
    .locals 1

    .line 125
    iget-object p2, p0, Lcom/android/launcher3/compat/o$1;->SK:Lcom/android/launcher3/compat/o;

    iget-object v0, p0, Lcom/android/launcher3/compat/o$1;->SK:Lcom/android/launcher3/compat/o;

    iget-object v0, v0, Lcom/android/launcher3/compat/o;->SE:Landroid/content/pm/PackageInstaller;

    invoke-virtual {v0, p1}, Landroid/content/pm/PackageInstaller;->getSessionInfo(I)Landroid/content/pm/PackageInstaller$SessionInfo;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/android/launcher3/compat/o;->a(Lcom/android/launcher3/compat/o;Landroid/content/pm/PackageInstaller$SessionInfo;)Landroid/content/pm/PackageInstaller$SessionInfo;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 126
    invoke-virtual {p1}, Landroid/content/pm/PackageInstaller$SessionInfo;->getAppPackageName()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 127
    iget-object p2, p0, Lcom/android/launcher3/compat/o$1;->SK:Lcom/android/launcher3/compat/o;

    invoke-static {p1}, Lcom/android/launcher3/compat/m$a;->a(Landroid/content/pm/PackageInstaller$SessionInfo;)Lcom/android/launcher3/compat/m$a;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/android/launcher3/compat/o;->c(Lcom/android/launcher3/compat/m$a;)V

    :cond_0
    return-void
.end method
