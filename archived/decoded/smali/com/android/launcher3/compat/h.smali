.class public Lcom/android/launcher3/compat/h;
.super Lcom/android/launcher3/compat/f;
.source "LauncherActivityInfoCompatVL.java"


# annotations
.annotation build Landroid/annotation/TargetApi;
    value = 0x15
.end annotation


# instance fields
.field private Sp:Landroid/content/pm/PackageManager;

.field private Sq:Landroid/content/pm/LauncherActivityInfo;


# direct methods
.method constructor <init>(Landroid/content/pm/LauncherActivityInfo;Landroid/content/pm/PackageManager;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Lcom/android/launcher3/compat/f;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/android/launcher3/compat/h;->Sq:Landroid/content/pm/LauncherActivityInfo;

    .line 33
    iput-object p2, p0, Lcom/android/launcher3/compat/h;->Sp:Landroid/content/pm/PackageManager;

    return-void
.end method

.method private e(Landroid/graphics/drawable/Drawable;)V
    .locals 2

    .line 71
    invoke-static {}, Lcom/android/launcher3/ad;->kB()Lcom/android/launcher3/y;

    move-result-object v0

    if-eqz p1, :cond_0

    .line 72
    instance-of v1, p1, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    .line 73
    check-cast p1, Landroid/graphics/drawable/BitmapDrawable;

    iget v0, v0, Lcom/android/launcher3/y;->yZ:I

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/BitmapDrawable;->setTargetDensity(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public aV(I)Landroid/graphics/drawable/Drawable;
    .locals 3

    .line 53
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 54
    iget-object v0, p0, Lcom/android/launcher3/compat/h;->Sq:Landroid/content/pm/LauncherActivityInfo;

    invoke-virtual {v0}, Landroid/content/pm/LauncherActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    const-string v0, "android.intent.action.MAIN"

    .line 55
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "android.intent.category.LAUNCHER"

    .line 56
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 57
    iget-object v0, p0, Lcom/android/launcher3/compat/h;->Sp:Landroid/content/pm/PackageManager;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 58
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 59
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/pm/ResolveInfo;

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    if-eqz p1, :cond_1

    .line 61
    iget-object v0, p0, Lcom/android/launcher3/compat/h;->Sp:Landroid/content/pm/PackageManager;

    invoke-virtual {p1, v0}, Landroid/content/pm/ResolveInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1

    :cond_1
    return-object v0
.end method

.method public getApplicationInfo()Landroid/content/pm/ApplicationInfo;
    .locals 1

    .line 98
    iget-object v0, p0, Lcom/android/launcher3/compat/h;->Sq:Landroid/content/pm/LauncherActivityInfo;

    invoke-virtual {v0}, Landroid/content/pm/LauncherActivityInfo;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    return-object v0
.end method

.method public getBadgedIcon(I)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 109
    invoke-virtual {p0, p1}, Lcom/android/launcher3/compat/h;->getIcon(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method public getComponentName()Landroid/content/ComponentName;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/android/launcher3/compat/h;->Sq:Landroid/content/pm/LauncherActivityInfo;

    invoke-virtual {v0}, Landroid/content/pm/LauncherActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    return-object v0
.end method

.method public getFirstInstallTime()J
    .locals 2

    .line 103
    iget-object v0, p0, Lcom/android/launcher3/compat/h;->Sq:Landroid/content/pm/LauncherActivityInfo;

    invoke-virtual {v0}, Landroid/content/pm/LauncherActivityInfo;->getFirstInstallTime()J

    move-result-wide v0

    return-wide v0
.end method

.method public getIcon(I)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 83
    invoke-virtual {p0, p1}, Lcom/android/launcher3/compat/h;->aV(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_0

    .line 85
    iget-object v0, p0, Lcom/android/launcher3/compat/h;->Sq:Landroid/content/pm/LauncherActivityInfo;

    invoke-virtual {v0, p1}, Landroid/content/pm/LauncherActivityInfo;->getIcon(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    :cond_0
    if-nez v0, :cond_1

    .line 90
    iget-object p1, p0, Lcom/android/launcher3/compat/h;->Sq:Landroid/content/pm/LauncherActivityInfo;

    invoke-virtual {p1}, Landroid/content/pm/LauncherActivityInfo;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    iget-object v0, p0, Lcom/android/launcher3/compat/h;->Sp:Landroid/content/pm/PackageManager;

    invoke-virtual {p1, v0}, Landroid/content/pm/ApplicationInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 92
    :cond_1
    invoke-direct {p0, v0}, Lcom/android/launcher3/compat/h;->e(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method public getLabel()Ljava/lang/CharSequence;
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/android/launcher3/compat/h;->Sq:Landroid/content/pm/LauncherActivityInfo;

    invoke-virtual {v0}, Landroid/content/pm/LauncherActivityInfo;->getLabel()Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0
.end method

.method public oL()Lcom/android/launcher3/compat/r;
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/android/launcher3/compat/h;->Sq:Landroid/content/pm/LauncherActivityInfo;

    invoke-virtual {v0}, Landroid/content/pm/LauncherActivityInfo;->getUser()Landroid/os/UserHandle;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/compat/r;->c(Landroid/os/UserHandle;)Lcom/android/launcher3/compat/r;

    move-result-object v0

    return-object v0
.end method

.method public oM()Landroid/content/pm/LauncherActivityInfo;
    .locals 1

    .line 114
    iget-object v0, p0, Lcom/android/launcher3/compat/h;->Sq:Landroid/content/pm/LauncherActivityInfo;

    return-object v0
.end method
