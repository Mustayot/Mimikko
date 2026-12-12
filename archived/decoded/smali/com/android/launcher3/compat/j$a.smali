.class Lcom/android/launcher3/compat/j$a;
.super Landroid/content/BroadcastReceiver;
.source "LauncherAppsCompatV16.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/compat/j;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field final synthetic Su:Lcom/android/launcher3/compat/j;


# direct methods
.method constructor <init>(Lcom/android/launcher3/compat/j;)V
    .locals 0

    .line 230
    iput-object p1, p0, Lcom/android/launcher3/compat/j$a;->Su:Lcom/android/launcher3/compat/j;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4

    .line 233
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 234
    invoke-static {}, Lcom/android/launcher3/compat/r;->oX()Lcom/android/launcher3/compat/r;

    move-result-object v0

    const-string v1, "android.intent.action.PACKAGE_CHANGED"

    .line 236
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_2

    const-string v1, "android.intent.action.PACKAGE_REMOVED"

    .line 237
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "android.intent.action.PACKAGE_ADDED"

    .line 238
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    :cond_0
    const-string v1, "android.intent.action.EXTERNAL_APPLICATIONS_AVAILABLE"

    .line 269
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string p1, "android.intent.extra.REPLACING"

    .line 273
    sget-boolean v1, Lcom/android/launcher3/bf;->Jw:Z

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {p2, p1, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    const-string v1, "android.intent.extra.changed_package_list"

    .line 275
    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    .line 276
    iget-object v1, p0, Lcom/android/launcher3/compat/j$a;->Su:Lcom/android/launcher3/compat/j;

    invoke-virtual {v1}, Lcom/android/launcher3/compat/j;->getCallbacks()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/compat/i$a;

    .line 277
    invoke-virtual {v0}, Lcom/android/launcher3/compat/r;->getUser()Landroid/os/UserHandle;

    move-result-object v3

    invoke-interface {v2, p2, v3, p1}, Lcom/android/launcher3/compat/i$a;->onPackagesAvailable([Ljava/lang/String;Landroid/os/UserHandle;Z)V

    goto :goto_0

    :cond_1
    const-string v1, "android.intent.action.EXTERNAL_APPLICATIONS_UNAVAILABLE"

    .line 279
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    const-string p1, "android.intent.extra.REPLACING"

    .line 286
    invoke-virtual {p2, p1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    const-string v1, "android.intent.extra.changed_package_list"

    .line 287
    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    .line 288
    iget-object v1, p0, Lcom/android/launcher3/compat/j$a;->Su:Lcom/android/launcher3/compat/j;

    invoke-virtual {v1}, Lcom/android/launcher3/compat/j;->getCallbacks()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/compat/i$a;

    .line 289
    invoke-virtual {v0}, Lcom/android/launcher3/compat/r;->getUser()Landroid/os/UserHandle;

    move-result-object v3

    invoke-interface {v2, p2, v3, p1}, Lcom/android/launcher3/compat/i$a;->onPackagesUnavailable([Ljava/lang/String;Landroid/os/UserHandle;Z)V

    goto :goto_1

    .line 239
    :cond_2
    :goto_2
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object v1

    const-string v3, "android.intent.extra.REPLACING"

    .line 240
    invoke-virtual {p2, v3, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p2

    if-eqz v1, :cond_8

    .line 242
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_3

    goto/16 :goto_7

    :cond_3
    const-string v2, "android.intent.action.PACKAGE_CHANGED"

    .line 246
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 247
    iget-object p1, p0, Lcom/android/launcher3/compat/j$a;->Su:Lcom/android/launcher3/compat/j;

    invoke-virtual {p1}, Lcom/android/launcher3/compat/j;->getCallbacks()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/launcher3/compat/i$a;

    .line 248
    invoke-virtual {v0}, Lcom/android/launcher3/compat/r;->getUser()Landroid/os/UserHandle;

    move-result-object v2

    invoke-interface {p2, v1, v2}, Lcom/android/launcher3/compat/i$a;->onPackageChanged(Ljava/lang/String;Landroid/os/UserHandle;)V

    goto :goto_3

    :cond_4
    const-string v2, "android.intent.action.PACKAGE_REMOVED"

    .line 250
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    if-nez p2, :cond_7

    .line 252
    iget-object p1, p0, Lcom/android/launcher3/compat/j$a;->Su:Lcom/android/launcher3/compat/j;

    invoke-virtual {p1}, Lcom/android/launcher3/compat/j;->getCallbacks()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/launcher3/compat/i$a;

    .line 253
    invoke-virtual {v0}, Lcom/android/launcher3/compat/r;->getUser()Landroid/os/UserHandle;

    move-result-object v2

    invoke-interface {p2, v1, v2}, Lcom/android/launcher3/compat/i$a;->onPackageRemoved(Ljava/lang/String;Landroid/os/UserHandle;)V

    goto :goto_4

    :cond_5
    const-string v2, "android.intent.action.PACKAGE_ADDED"

    .line 258
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    if-nez p2, :cond_6

    .line 260
    iget-object p1, p0, Lcom/android/launcher3/compat/j$a;->Su:Lcom/android/launcher3/compat/j;

    invoke-virtual {p1}, Lcom/android/launcher3/compat/j;->getCallbacks()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/launcher3/compat/i$a;

    .line 261
    invoke-virtual {v0}, Lcom/android/launcher3/compat/r;->getUser()Landroid/os/UserHandle;

    move-result-object v2

    invoke-interface {p2, v1, v2}, Lcom/android/launcher3/compat/i$a;->onPackageAdded(Ljava/lang/String;Landroid/os/UserHandle;)V

    goto :goto_5

    .line 264
    :cond_6
    iget-object p1, p0, Lcom/android/launcher3/compat/j$a;->Su:Lcom/android/launcher3/compat/j;

    invoke-virtual {p1}, Lcom/android/launcher3/compat/j;->getCallbacks()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/launcher3/compat/i$a;

    .line 265
    invoke-virtual {v0}, Lcom/android/launcher3/compat/r;->getUser()Landroid/os/UserHandle;

    move-result-object v2

    invoke-interface {p2, v1, v2}, Lcom/android/launcher3/compat/i$a;->onPackageChanged(Ljava/lang/String;Landroid/os/UserHandle;)V

    goto :goto_6

    :cond_7
    return-void

    :cond_8
    :goto_7
    return-void
.end method
