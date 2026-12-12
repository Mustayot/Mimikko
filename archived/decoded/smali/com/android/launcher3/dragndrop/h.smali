.class Lcom/android/launcher3/dragndrop/h;
.super Lcom/android/launcher3/compat/q;
.source "PinShortcutRequestActivityInfo.java"


# annotations
.annotation build Landroid/annotation/TargetApi;
    value = 0x1a
.end annotation


# static fields
.field private static final WQ:Ljava/lang/String; = "pinned-shortcut"


# instance fields
.field private final Ur:Landroid/content/pm/LauncherApps$PinItemRequest;

.field private final WR:Landroid/content/pm/ShortcutInfo;

.field private final mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/pm/LauncherApps$PinItemRequest;Landroid/content/Context;)V
    .locals 3

    .line 55
    new-instance v0, Landroid/content/ComponentName;

    invoke-virtual {p1}, Landroid/content/pm/LauncherApps$PinItemRequest;->getShortcutInfo()Landroid/content/pm/ShortcutInfo;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/pm/ShortcutInfo;->getPackage()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pinned-shortcut"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 56
    invoke-virtual {p1}, Landroid/content/pm/LauncherApps$PinItemRequest;->getShortcutInfo()Landroid/content/pm/ShortcutInfo;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/pm/ShortcutInfo;->getUserHandle()Landroid/os/UserHandle;

    move-result-object v1

    .line 55
    invoke-direct {p0, v0, v1}, Lcom/android/launcher3/compat/q;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    .line 57
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/h;->Ur:Landroid/content/pm/LauncherApps$PinItemRequest;

    .line 58
    invoke-virtual {p1}, Landroid/content/pm/LauncherApps$PinItemRequest;->getShortcutInfo()Landroid/content/pm/ShortcutInfo;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/dragndrop/h;->WR:Landroid/content/pm/ShortcutInfo;

    .line 59
    iput-object p2, p0, Lcom/android/launcher3/dragndrop/h;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public c(Lcom/android/launcher3/t;)Landroid/graphics/drawable/Drawable;
    .locals 3

    .line 74
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/h;->mContext:Landroid/content/Context;

    const-class v1, Landroid/content/pm/LauncherApps;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/LauncherApps;

    iget-object v1, p0, Lcom/android/launcher3/dragndrop/h;->WR:Landroid/content/pm/ShortcutInfo;

    iget-object v2, p0, Lcom/android/launcher3/dragndrop/h;->mContext:Landroid/content/Context;

    .line 75
    invoke-static {v2}, Lcom/android/launcher3/ad;->U(Landroid/content/Context;)Lcom/android/launcher3/y;

    move-result-object v2

    iget v2, v2, Lcom/android/launcher3/y;->yR:I

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/LauncherApps;->getShortcutIconDrawable(Landroid/content/pm/ShortcutInfo;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_0

    .line 77
    new-instance v0, Lcom/android/launcher3/n;

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/android/launcher3/t;->b(Landroid/os/UserHandle;)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/android/launcher3/n;-><init>(Landroid/graphics/Bitmap;)V

    :cond_0
    return-object v0
.end method

.method public c(Landroid/app/Activity;I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public getItemType()I
    .locals 1

    const/4 v0, 0x6

    return v0
.end method

.method public getLabel()Ljava/lang/CharSequence;
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/h;->WR:Landroid/content/pm/ShortcutInfo;

    invoke-virtual {v0}, Landroid/content/pm/ShortcutInfo;->getShortLabel()Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0
.end method

.method public oV()Lcom/android/launcher3/bb;
    .locals 4

    .line 85
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/h;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$k;->config_dropAnimMaxDuration:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    add-int/lit16 v0, v0, 0x1f4

    iget-object v1, p0, Lcom/android/launcher3/dragndrop/h;->mContext:Landroid/content/Context;

    .line 87
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/android/launcher3/ba$k;->config_overlayTransitionTime:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    int-to-long v0, v0

    .line 89
    iget-object v2, p0, Lcom/android/launcher3/dragndrop/h;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/android/launcher3/dragndrop/h;->Ur:Landroid/content/pm/LauncherApps$PinItemRequest;

    invoke-static {v2, v3, v0, v1}, Lcom/android/launcher3/compat/l;->a(Landroid/content/Context;Landroid/content/pm/LauncherApps$PinItemRequest;J)Lcom/android/launcher3/bb;

    move-result-object v0

    return-object v0
.end method

.method public oW()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
