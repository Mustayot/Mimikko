.class public Lcom/android/launcher3/compat/q$b;
.super Lcom/android/launcher3/compat/q;
.source "ShortcutConfigActivityInfo.java"


# annotations
.annotation build Landroid/annotation/TargetApi;
    value = 0x1a
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/compat/q;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field private final SO:Landroid/content/pm/LauncherActivityInfo;

.field private final SQ:Landroid/content/pm/PackageManager;


# direct methods
.method public constructor <init>(Landroid/content/pm/LauncherActivityInfo;Landroid/content/pm/PackageManager;)V
    .locals 2

    .line 134
    invoke-virtual {p1}, Landroid/content/pm/LauncherActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {p1}, Landroid/content/pm/LauncherActivityInfo;->getUser()Landroid/os/UserHandle;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/android/launcher3/compat/q;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    .line 135
    iput-object p1, p0, Lcom/android/launcher3/compat/q$b;->SO:Landroid/content/pm/LauncherActivityInfo;

    .line 136
    iput-object p2, p0, Lcom/android/launcher3/compat/q$b;->SQ:Landroid/content/pm/PackageManager;

    return-void
.end method


# virtual methods
.method public c(Lcom/android/launcher3/t;)Landroid/graphics/drawable/Drawable;
    .locals 3

    .line 146
    new-instance v0, Lcom/android/launcher3/compat/h;

    iget-object v1, p0, Lcom/android/launcher3/compat/q$b;->SO:Landroid/content/pm/LauncherActivityInfo;

    iget-object v2, p0, Lcom/android/launcher3/compat/q$b;->SQ:Landroid/content/pm/PackageManager;

    invoke-direct {v0, v1, v2}, Lcom/android/launcher3/compat/h;-><init>(Landroid/content/pm/LauncherActivityInfo;Landroid/content/pm/PackageManager;)V

    invoke-virtual {p1, v0}, Lcom/android/launcher3/t;->b(Lcom/android/launcher3/compat/f;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method public c(Landroid/app/Activity;I)Z
    .locals 9

    .line 151
    invoke-virtual {p0}, Lcom/android/launcher3/compat/q$b;->getUser()Landroid/os/UserHandle;

    move-result-object v0

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 152
    invoke-super {p0, p1, p2}, Lcom/android/launcher3/compat/q;->c(Landroid/app/Activity;I)Z

    move-result p1

    return p1

    .line 154
    :cond_0
    const-class v0, Landroid/content/pm/LauncherApps;

    invoke-virtual {p1, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/LauncherApps;

    iget-object v1, p0, Lcom/android/launcher3/compat/q$b;->SO:Landroid/content/pm/LauncherActivityInfo;

    .line 155
    invoke-virtual {v0, v1}, Landroid/content/pm/LauncherApps;->getShortcutConfigActivityIntent(Landroid/content/pm/LauncherActivityInfo;)Landroid/content/IntentSender;

    move-result-object v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v2, p1

    move v4, p2

    .line 157
    :try_start_0
    invoke-virtual/range {v2 .. v8}, Landroid/app/Activity;->startIntentSenderForResult(Landroid/content/IntentSender;ILandroid/content/Intent;III)V
    :try_end_0
    .catch Landroid/content/IntentSender$SendIntentException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    .line 160
    :catch_0
    sget p2, Lcom/android/launcher3/ba$q;->activity_not_found:I

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return v0
.end method

.method public getLabel()Ljava/lang/CharSequence;
    .locals 1

    .line 141
    iget-object v0, p0, Lcom/android/launcher3/compat/q$b;->SO:Landroid/content/pm/LauncherActivityInfo;

    invoke-virtual {v0}, Landroid/content/pm/LauncherActivityInfo;->getLabel()Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0
.end method
