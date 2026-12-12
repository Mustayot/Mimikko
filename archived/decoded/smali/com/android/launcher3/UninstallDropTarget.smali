.class public Lcom/android/launcher3/UninstallDropTarget;
.super Lcom/android/launcher3/ButtonDropTarget;
.source "UninstallDropTarget.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/UninstallDropTarget$b;,
        Lcom/android/launcher3/UninstallDropTarget$a;
    }
.end annotation


# static fields
.field private static Jf:Ljava/lang/Boolean; = null

.field private static final TAG:Ljava/lang/String; = "UninstallDropTarget"


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 28
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/UninstallDropTarget;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 32
    invoke-direct {p0, p1, p2, p3}, Lcom/android/launcher3/ButtonDropTarget;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method protected static a(Lcom/android/launcher3/Launcher;ZLandroid/content/ComponentName;Landroid/os/UserHandle;Lcom/android/launcher3/UninstallDropTarget$a;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 154
    new-instance p1, Lcom/android/launcher3/UninstallDropTarget$1;

    invoke-direct {p1, p0, p2, p3, p4}, Lcom/android/launcher3/UninstallDropTarget$1;-><init>(Lcom/android/launcher3/Launcher;Landroid/content/ComponentName;Landroid/os/UserHandle;Lcom/android/launcher3/UninstallDropTarget$a;)V

    .line 164
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Launcher;->g(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 166
    invoke-interface {p4, p0}, Lcom/android/launcher3/UninstallDropTarget$a;->au(Z)V

    :goto_0
    return-void
.end method

.method public static a(Landroid/content/Context;Lcom/android/launcher3/aa;)Z
    .locals 4

    .line 53
    sget-object v0, Lcom/android/launcher3/UninstallDropTarget;->Jf:Ljava/lang/Boolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_2

    const-string v0, "user"

    .line 54
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserManager;

    .line 55
    invoke-virtual {v0}, Landroid/os/UserManager;->getUserRestrictions()Landroid/os/Bundle;

    move-result-object v0

    const-string v3, "no_control_apps"

    .line 56
    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "no_uninstall_apps"

    .line 57
    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 56
    :goto_1
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lcom/android/launcher3/UninstallDropTarget;->Jf:Ljava/lang/Boolean;

    .line 59
    :cond_2
    sget-object v0, Lcom/android/launcher3/UninstallDropTarget;->Jf:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_3

    return v2

    .line 63
    :cond_3
    instance-of v0, p1, Lcom/android/launcher3/e;

    if-eqz v0, :cond_5

    .line 64
    move-object v0, p1

    check-cast v0, Lcom/android/launcher3/e;

    .line 65
    iget v3, v0, Lcom/android/launcher3/e;->pu:I

    if-eqz v3, :cond_5

    .line 66
    iget p0, v0, Lcom/android/launcher3/e;->pu:I

    and-int/lit8 p0, p0, 0x2

    if-eqz p0, :cond_4

    goto :goto_2

    :cond_4
    const/4 v1, 0x0

    :goto_2
    return v1

    .line 69
    :cond_5
    invoke-static {p0, p1}, Lcom/android/launcher3/UninstallDropTarget;->b(Landroid/content/Context;Lcom/android/launcher3/aa;)Landroid/content/ComponentName;

    move-result-object p0

    if-eqz p0, :cond_6

    goto :goto_3

    :cond_6
    const/4 v1, 0x0

    :goto_3
    return v1
.end method

.method public static a(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/aa;)Z
    .locals 1

    const/4 v0, 0x0

    .line 111
    invoke-static {p0, p1, v0}, Lcom/android/launcher3/UninstallDropTarget;->a(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/aa;Lcom/android/launcher3/UninstallDropTarget$a;)Z

    move-result p0

    return p0
.end method

.method public static a(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/aa;Lcom/android/launcher3/UninstallDropTarget$a;)Z
    .locals 6

    .line 116
    invoke-static {p0, p1}, Lcom/android/launcher3/UninstallDropTarget;->b(Landroid/content/Context;Lcom/android/launcher3/aa;)Landroid/content/ComponentName;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 122
    sget v2, Lcom/android/launcher3/ba$q;->uninstall_system_app_text:I

    invoke-static {p0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 126
    :cond_0
    :try_start_0
    sget v2, Lcom/android/launcher3/ba$q;->delete_package_intent:I

    invoke-virtual {p0, v2}, Lcom/android/launcher3/Launcher;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Landroid/content/Intent;->parseUri(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v2

    const-string v3, "package"

    .line 127
    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v4, v5}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object v2

    const-string v3, "android.intent.extra.USER"

    iget-object v4, p1, Lcom/android/launcher3/aa;->yl:Landroid/os/UserHandle;

    .line 128
    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    move-result-object v2

    .line 129
    invoke-virtual {p0, v2}, Lcom/android/launcher3/Launcher;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v1, 0x1

    goto :goto_0

    :catch_0
    const-string v2, "UninstallDropTarget"

    .line 132
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to parse intent to start uninstall activity for item="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    if-eqz p2, :cond_1

    .line 137
    iget-object p1, p1, Lcom/android/launcher3/aa;->yl:Landroid/os/UserHandle;

    invoke-static {p0, v1, v0, p1, p2}, Lcom/android/launcher3/UninstallDropTarget;->a(Lcom/android/launcher3/Launcher;ZLandroid/content/ComponentName;Landroid/os/UserHandle;Lcom/android/launcher3/UninstallDropTarget$a;)V

    :cond_1
    return v1
.end method

.method private static b(Landroid/content/Context;Lcom/android/launcher3/aa;)Landroid/content/ComponentName;
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 78
    iget v1, p1, Lcom/android/launcher3/aa;->ze:I

    if-nez v1, :cond_0

    .line 80
    invoke-virtual {p1}, Lcom/android/launcher3/aa;->getIntent()Landroid/content/Intent;

    move-result-object v1

    .line 81
    iget-object p1, p1, Lcom/android/launcher3/aa;->yl:Landroid/os/UserHandle;

    goto :goto_0

    :cond_0
    move-object p1, v0

    move-object v1, p1

    :goto_0
    if-eqz v1, :cond_1

    .line 84
    invoke-static {p0}, Lcom/android/launcher3/compat/i;->an(Landroid/content/Context;)Lcom/android/launcher3/compat/i;

    move-result-object p0

    .line 85
    invoke-virtual {p0, v1, p1}, Lcom/android/launcher3/compat/i;->b(Landroid/content/Intent;Landroid/os/UserHandle;)Lcom/android/launcher3/compat/f;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 87
    invoke-virtual {p0}, Lcom/android/launcher3/compat/f;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    iget p1, p1, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 p1, p1, 0x1

    if-nez p1, :cond_1

    .line 88
    invoke-virtual {p0}, Lcom/android/launcher3/compat/f;->getComponentName()Landroid/content/ComponentName;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v0
.end method


# virtual methods
.method protected a(Lcom/android/launcher3/l;Lcom/android/launcher3/aa;)Z
    .locals 0

    .line 49
    invoke-virtual {p0}, Lcom/android/launcher3/UninstallDropTarget;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, p2}, Lcom/android/launcher3/UninstallDropTarget;->a(Landroid/content/Context;Lcom/android/launcher3/aa;)Z

    move-result p1

    return p1
.end method

.method public e(Lcom/android/launcher3/m$a;)V
    .locals 1

    .line 97
    iget-object v0, p1, Lcom/android/launcher3/m$a;->wn:Lcom/android/launcher3/l;

    instance-of v0, v0, Lcom/android/launcher3/UninstallDropTarget$b;

    if-eqz v0, :cond_0

    .line 98
    iget-object v0, p1, Lcom/android/launcher3/m$a;->wn:Lcom/android/launcher3/l;

    check-cast v0, Lcom/android/launcher3/UninstallDropTarget$b;

    invoke-interface {v0}, Lcom/android/launcher3/UninstallDropTarget$b;->mw()V

    .line 100
    :cond_0
    invoke-super {p0, p1}, Lcom/android/launcher3/ButtonDropTarget;->e(Lcom/android/launcher3/m$a;)V

    return-void
.end method

.method public f(Lcom/android/launcher3/m$a;)V
    .locals 2

    .line 105
    iget-object v0, p1, Lcom/android/launcher3/m$a;->wn:Lcom/android/launcher3/l;

    instance-of v0, v0, Lcom/android/launcher3/UninstallDropTarget$a;

    if-eqz v0, :cond_0

    iget-object v0, p1, Lcom/android/launcher3/m$a;->wn:Lcom/android/launcher3/l;

    check-cast v0, Lcom/android/launcher3/UninstallDropTarget$a;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 107
    :goto_0
    iget-object v1, p0, Lcom/android/launcher3/UninstallDropTarget;->pD:Lcom/android/launcher3/Launcher;

    iget-object p1, p1, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    invoke-static {v1, p1, v0}, Lcom/android/launcher3/UninstallDropTarget;->a(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/aa;Lcom/android/launcher3/UninstallDropTarget$a;)Z

    return-void
.end method

.method protected iF()V
    .locals 2

    .line 43
    invoke-virtual {p0}, Lcom/android/launcher3/UninstallDropTarget;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$f;->uninstall_target_hover_tint:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/UninstallDropTarget;->rX:I

    .line 44
    sget v0, Lcom/android/launcher3/ba$h;->ic_uninstall_shadow:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/UninstallDropTarget;->setDrawable(I)V

    return-void
.end method

.method protected onFinishInflate()V
    .locals 0

    .line 37
    invoke-super {p0}, Lcom/android/launcher3/ButtonDropTarget;->onFinishInflate()V

    .line 38
    invoke-virtual {p0}, Lcom/android/launcher3/UninstallDropTarget;->iF()V

    return-void
.end method
