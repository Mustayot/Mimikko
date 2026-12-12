.class public Lcom/android/launcher3/shortcuts/f;
.super Lcom/android/launcher3/util/b;
.source "ShortcutKey.java"


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/os/UserHandle;Ljava/lang/String;)V
    .locals 1

    .line 17
    new-instance v0, Landroid/content/ComponentName;

    invoke-direct {v0, p1, p3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v0, p2}, Lcom/android/launcher3/util/b;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    return-void
.end method

.method public static a(Lcom/android/launcher3/shortcuts/e;)Lcom/android/launcher3/shortcuts/f;
    .locals 3

    .line 25
    new-instance v0, Lcom/android/launcher3/shortcuts/f;

    invoke-virtual {p0}, Lcom/android/launcher3/shortcuts/e;->getPackage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/android/launcher3/shortcuts/e;->getUserHandle()Landroid/os/UserHandle;

    move-result-object v2

    .line 26
    invoke-virtual {p0}, Lcom/android/launcher3/shortcuts/e;->getId()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, v2, p0}, Lcom/android/launcher3/shortcuts/f;-><init>(Ljava/lang/String;Landroid/os/UserHandle;Ljava/lang/String;)V

    return-object v0
.end method

.method public static c(Landroid/content/Intent;Landroid/os/UserHandle;)Lcom/android/launcher3/shortcuts/f;
    .locals 2

    const-string v0, "shortcut_id"

    .line 30
    invoke-virtual {p0, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 32
    new-instance v1, Lcom/android/launcher3/shortcuts/f;

    invoke-virtual {p0}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0, p1, v0}, Lcom/android/launcher3/shortcuts/f;-><init>(Ljava/lang/String;Landroid/os/UserHandle;Ljava/lang/String;)V

    return-object v1
.end method

.method public static t(Lcom/android/launcher3/aa;)Lcom/android/launcher3/shortcuts/f;
    .locals 1

    .line 36
    invoke-virtual {p0}, Lcom/android/launcher3/aa;->getIntent()Landroid/content/Intent;

    move-result-object v0

    iget-object p0, p0, Lcom/android/launcher3/aa;->yl:Landroid/os/UserHandle;

    invoke-static {v0, p0}, Lcom/android/launcher3/shortcuts/f;->c(Landroid/content/Intent;Landroid/os/UserHandle;)Lcom/android/launcher3/shortcuts/f;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getId()Ljava/lang/String;
    .locals 1

    .line 21
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/f;->componentName:Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
