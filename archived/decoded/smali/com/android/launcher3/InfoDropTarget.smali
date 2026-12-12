.class public Lcom/android/launcher3/InfoDropTarget;
.super Lcom/android/launcher3/UninstallDropTarget;
.source "InfoDropTarget.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "InfoDropTarget"


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 38
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/InfoDropTarget;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 42
    invoke-direct {p0, p1, p2, p3}, Lcom/android/launcher3/UninstallDropTarget;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public static a(Landroid/content/Context;Lcom/android/launcher3/aa;)Z
    .locals 2

    .line 116
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "development_settings_enabled"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-nez p0, :cond_1

    return v1

    .line 121
    :cond_1
    iget p0, p1, Lcom/android/launcher3/aa;->ze:I

    if-eq p0, v0, :cond_4

    instance-of p0, p1, Lcom/android/launcher3/e;

    if-nez p0, :cond_5

    instance-of p0, p1, Lcom/android/launcher3/bb;

    if-eqz p0, :cond_2

    move-object p0, p1

    check-cast p0, Lcom/android/launcher3/bb;

    .line 123
    invoke-virtual {p0}, Lcom/android/launcher3/bb;->mr()Z

    move-result p0

    if-eqz p0, :cond_5

    :cond_2
    instance-of p0, p1, Lcom/android/launcher3/af;

    if-eqz p0, :cond_3

    move-object p0, p1

    check-cast p0, Lcom/android/launcher3/af;

    iget p0, p0, Lcom/android/launcher3/af;->Cn:I

    if-eqz p0, :cond_5

    :cond_3
    instance-of p0, p1, Lcom/android/launcher3/av;

    if-eqz p0, :cond_4

    goto :goto_1

    :cond_4
    const/4 v0, 0x0

    :cond_5
    :goto_1
    return v0
.end method

.method public static a(Lcom/android/launcher3/aa;Lcom/android/launcher3/Launcher;Lcom/android/launcher3/UninstallDropTarget$a;)Z
    .locals 1

    const/4 v0, 0x0

    .line 64
    invoke-static {p0, p1, p2, v0, v0}, Lcom/android/launcher3/InfoDropTarget;->a(Lcom/android/launcher3/aa;Lcom/android/launcher3/Launcher;Lcom/android/launcher3/UninstallDropTarget$a;Landroid/graphics/Rect;Landroid/os/Bundle;)Z

    move-result p0

    return p0
.end method

.method public static a(Lcom/android/launcher3/aa;Lcom/android/launcher3/Launcher;Lcom/android/launcher3/UninstallDropTarget$a;Landroid/graphics/Rect;Landroid/os/Bundle;)Z
    .locals 5

    .line 69
    instance-of v0, p0, Lcom/android/launcher3/az;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 70
    check-cast p0, Lcom/android/launcher3/az;

    .line 71
    invoke-virtual {p0}, Lcom/android/launcher3/az;->mo()Landroid/content/Intent;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/launcher3/Launcher;->startActivity(Landroid/content/Intent;)V

    return v1

    :cond_0
    const/4 v0, 0x0

    .line 76
    instance-of v2, p0, Lcom/android/launcher3/e;

    if-eqz v2, :cond_1

    .line 77
    move-object v0, p0

    check-cast v0, Lcom/android/launcher3/e;

    iget-object v0, v0, Lcom/android/launcher3/e;->componentName:Landroid/content/ComponentName;

    goto :goto_0

    .line 78
    :cond_1
    instance-of v2, p0, Lcom/android/launcher3/bb;

    if-eqz v2, :cond_2

    .line 79
    invoke-virtual {p0}, Lcom/android/launcher3/aa;->iQ()Landroid/content/ComponentName;

    move-result-object v0

    goto :goto_0

    .line 80
    :cond_2
    instance-of v2, p0, Lcom/android/launcher3/av;

    if-eqz v2, :cond_3

    .line 84
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;->alW()Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;

    move-result-object v0

    move-object v2, p0

    check-cast v2, Lcom/android/launcher3/av;

    iget-object v2, v2, Lcom/android/launcher3/av;->componentName:Landroid/content/ComponentName;

    .line 85
    invoke-virtual {v0, p1, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;->a(Landroid/content/Context;Landroid/content/ComponentName;)Landroid/content/ComponentName;

    move-result-object v0

    goto :goto_0

    .line 87
    :cond_3
    instance-of v2, p0, Lcom/android/launcher3/af;

    if-eqz v2, :cond_4

    .line 89
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;->alW()Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;

    move-result-object v0

    move-object v2, p0

    check-cast v2, Lcom/android/launcher3/af;

    iget-object v2, v2, Lcom/android/launcher3/af;->Cm:Landroid/content/ComponentName;

    .line 90
    invoke-virtual {v0, p1, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;->a(Landroid/content/Context;Landroid/content/ComponentName;)Landroid/content/ComponentName;

    move-result-object v0

    :cond_4
    :goto_0
    const/4 v2, 0x0

    if-eqz v0, :cond_5

    .line 94
    :try_start_0
    invoke-static {p1}, Lcom/android/launcher3/compat/i;->an(Landroid/content/Context;)Lcom/android/launcher3/compat/i;

    move-result-object v3

    iget-object v4, p0, Lcom/android/launcher3/aa;->yl:Landroid/os/UserHandle;

    .line 95
    invoke-virtual {v3, v0, v4, p3, p4}, Lcom/android/launcher3/compat/i;->b(Landroid/content/ComponentName;Landroid/os/UserHandle;Landroid/graphics/Rect;Landroid/os/Bundle;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p3

    .line 98
    sget p4, Lcom/android/launcher3/ba$q;->activity_not_found:I

    invoke-static {p1, p4, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p4

    invoke-virtual {p4}, Landroid/widget/Toast;->show()V

    const-string p4, "InfoDropTarget"

    const-string v1, "Unable to launch settings"

    .line 99
    invoke-static {p4, v1, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_5
    const/4 v1, 0x0

    :goto_1
    if-eqz p2, :cond_6

    .line 104
    iget-object p0, p0, Lcom/android/launcher3/aa;->yl:Landroid/os/UserHandle;

    invoke-static {p1, v1, v0, p0, p2}, Lcom/android/launcher3/InfoDropTarget;->a(Lcom/android/launcher3/Launcher;ZLandroid/content/ComponentName;Landroid/os/UserHandle;Lcom/android/launcher3/UninstallDropTarget$a;)V

    :cond_6
    return v1
.end method


# virtual methods
.method protected a(Lcom/android/launcher3/l;Lcom/android/launcher3/aa;)Z
    .locals 0

    .line 111
    invoke-interface {p1}, Lcom/android/launcher3/l;->ip()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/android/launcher3/InfoDropTarget;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, p2}, Lcom/android/launcher3/InfoDropTarget;->a(Landroid/content/Context;Lcom/android/launcher3/aa;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public f(Lcom/android/launcher3/m$a;)V
    .locals 2

    .line 54
    iget-object v0, p1, Lcom/android/launcher3/m$a;->wn:Lcom/android/launcher3/l;

    instance-of v0, v0, Lcom/android/launcher3/UninstallDropTarget$a;

    if-eqz v0, :cond_0

    iget-object v0, p1, Lcom/android/launcher3/m$a;->wn:Lcom/android/launcher3/l;

    check-cast v0, Lcom/android/launcher3/UninstallDropTarget$a;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 56
    :goto_0
    iget-object p1, p1, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    iget-object v1, p0, Lcom/android/launcher3/InfoDropTarget;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {p1, v1, v0}, Lcom/android/launcher3/InfoDropTarget;->a(Lcom/android/launcher3/aa;Lcom/android/launcher3/Launcher;Lcom/android/launcher3/UninstallDropTarget$a;)Z

    return-void
.end method

.method protected iF()V
    .locals 1

    .line 48
    invoke-virtual {p0}, Lcom/android/launcher3/InfoDropTarget;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/util/ac;->aT(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/InfoDropTarget;->rX:I

    .line 49
    sget v0, Lcom/android/launcher3/ba$h;->ic_info_shadow:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/InfoDropTarget;->setDrawable(I)V

    return-void
.end method
