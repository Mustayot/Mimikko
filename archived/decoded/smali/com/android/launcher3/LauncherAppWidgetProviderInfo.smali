.class public Lcom/android/launcher3/LauncherAppWidgetProviderInfo;
.super Landroid/appwidget/AppWidgetProviderInfo;
.source "LauncherAppWidgetProviderInfo.java"


# instance fields
.field public Cs:Z

.field public spanX:I

.field public spanY:I

.field public zf:I

.field public zg:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/launcher3/i;)V
    .locals 2

    .line 57
    invoke-direct {p0}, Landroid/appwidget/AppWidgetProviderInfo;-><init>()V

    const/4 v0, 0x0

    .line 24
    iput-boolean v0, p0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->Cs:Z

    const/4 v0, 0x1

    .line 58
    iput-boolean v0, p0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->Cs:Z

    .line 60
    new-instance v0, Landroid/content/ComponentName;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    .line 61
    invoke-interface {p2}, Lcom/android/launcher3/i;->getIcon()I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->icon:I

    .line 62
    invoke-interface {p2}, Lcom/android/launcher3/i;->getLabel()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->label:Ljava/lang/String;

    .line 63
    invoke-interface {p2}, Lcom/android/launcher3/i;->hR()I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->previewImage:I

    .line 64
    invoke-interface {p2}, Lcom/android/launcher3/i;->hS()I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->initialLayout:I

    .line 65
    invoke-interface {p2}, Lcom/android/launcher3/i;->hX()I

    move-result p2

    iput p2, p0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->resizeMode:I

    .line 66
    invoke-virtual {p0, p1}, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->W(Landroid/content/Context;)V

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .locals 0

    .line 54
    invoke-direct {p0, p1}, Landroid/appwidget/AppWidgetProviderInfo;-><init>(Landroid/os/Parcel;)V

    const/4 p1, 0x0

    .line 24
    iput-boolean p1, p0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->Cs:Z

    return-void
.end method

.method public static a(Landroid/content/Context;Landroid/appwidget/AppWidgetProviderInfo;)Lcom/android/launcher3/LauncherAppWidgetProviderInfo;
    .locals 2

    .line 35
    instance-of v0, p1, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    if-eqz v0, :cond_0

    .line 36
    check-cast p1, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    goto :goto_0

    .line 43
    :cond_0
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    const/4 v1, 0x0

    .line 44
    invoke-virtual {p1, v0, v1}, Landroid/appwidget/AppWidgetProviderInfo;->writeToParcel(Landroid/os/Parcel;I)V

    .line 45
    invoke-virtual {v0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 46
    new-instance p1, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    invoke-direct {p1, v0}, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;-><init>(Landroid/os/Parcel;)V

    .line 47
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 49
    :goto_0
    invoke-virtual {p1, p0}, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->W(Landroid/content/Context;)V

    return-object p1
.end method


# virtual methods
.method public W(Landroid/content/Context;)V
    .locals 6

    .line 70
    invoke-static {p1}, Lcom/android/launcher3/ad;->U(Landroid/content/Context;)Lcom/android/launcher3/y;

    move-result-object v0

    .line 72
    iget-object v1, v0, Lcom/android/launcher3/y;->yV:Lcom/android/launcher3/k;

    invoke-virtual {v1}, Lcom/android/launcher3/k;->id()Landroid/graphics/Point;

    move-result-object v1

    .line 73
    iget-object v2, v0, Lcom/android/launcher3/y;->yW:Lcom/android/launcher3/k;

    invoke-virtual {v2}, Lcom/android/launcher3/k;->id()Landroid/graphics/Point;

    move-result-object v2

    .line 78
    iget-object v3, v0, Lcom/android/launcher3/y;->yV:Lcom/android/launcher3/k;

    iget v3, v3, Lcom/android/launcher3/k;->uZ:I

    iget v4, v1, Landroid/graphics/Point;->x:I

    sub-int/2addr v3, v4

    iget-object v4, v0, Lcom/android/launcher3/y;->yW:Lcom/android/launcher3/k;

    iget v4, v4, Lcom/android/launcher3/k;->uZ:I

    iget v5, v2, Landroid/graphics/Point;->x:I

    sub-int/2addr v4, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    iget v4, v0, Lcom/android/launcher3/y;->numColumns:I

    invoke-static {v3, v4}, Lcom/android/launcher3/k;->n(II)I

    move-result v3

    int-to-float v3, v3

    .line 82
    iget-object v4, v0, Lcom/android/launcher3/y;->yV:Lcom/android/launcher3/k;

    iget v4, v4, Lcom/android/launcher3/k;->va:I

    iget v1, v1, Landroid/graphics/Point;->y:I

    sub-int/2addr v4, v1

    iget-object v1, v0, Lcom/android/launcher3/y;->yW:Lcom/android/launcher3/k;

    iget v1, v1, Lcom/android/launcher3/k;->va:I

    iget v2, v2, Landroid/graphics/Point;->y:I

    sub-int/2addr v1, v2

    invoke-static {v4, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget-object v2, v0, Lcom/android/launcher3/y;->yW:Lcom/android/launcher3/k;

    .line 84
    invoke-virtual {v2}, Lcom/android/launcher3/k;->getInsets()Landroid/graphics/Rect;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Rect;->top:I

    sub-int/2addr v1, v2

    iget-object v2, v0, Lcom/android/launcher3/y;->yW:Lcom/android/launcher3/k;

    invoke-virtual {v2}, Lcom/android/launcher3/k;->getInsets()Landroid/graphics/Rect;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v1, v2

    iget v0, v0, Lcom/android/launcher3/y;->numRows:I

    .line 82
    invoke-static {v1, v0}, Lcom/android/launcher3/k;->n(II)I

    move-result v0

    int-to-float v0, v0

    .line 90
    iget-object v1, p0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    const/4 v2, 0x0

    invoke-static {p1, v1, v2}, Landroid/appwidget/AppWidgetHostView;->getDefaultPaddingForWidget(Landroid/content/Context;Landroid/content/ComponentName;Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object p1

    .line 92
    iget v1, p0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->minWidth:I

    iget v2, p1, Landroid/graphics/Rect;->left:I

    add-int/2addr v1, v2

    iget v2, p1, Landroid/graphics/Rect;->right:I

    add-int/2addr v1, v2

    int-to-float v1, v1

    div-float/2addr v1, v3

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int v1, v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, p0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->spanX:I

    .line 94
    iget v1, p0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->minHeight:I

    iget v4, p1, Landroid/graphics/Rect;->top:I

    add-int/2addr v1, v4

    iget v4, p1, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v1, v4

    int-to-float v1, v1

    div-float/2addr v1, v0

    float-to-double v4, v1

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v1, v4

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, p0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->spanY:I

    .line 96
    iget v1, p0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->minResizeWidth:I

    iget v4, p1, Landroid/graphics/Rect;->left:I

    add-int/2addr v1, v4

    iget v4, p1, Landroid/graphics/Rect;->right:I

    add-int/2addr v1, v4

    int-to-float v1, v1

    div-float/2addr v1, v3

    float-to-double v3, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v1, v3

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, p0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->zf:I

    .line 98
    iget v1, p0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->minResizeHeight:I

    iget v3, p1, Landroid/graphics/Rect;->top:I

    add-int/2addr v1, v3

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v1, p1

    int-to-float p1, v1

    div-float/2addr p1, v0

    float-to-double v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int p1, v0

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->zg:I

    return-void
.end method

.method public a(Lcom/android/launcher3/y;Landroid/content/Context;)Landroid/graphics/Point;
    .locals 2

    .line 140
    new-instance p1, Landroid/graphics/Point;

    iget p2, p0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->resizeMode:I

    and-int/lit8 p2, p2, 0x1

    const/4 v0, -0x1

    if-eqz p2, :cond_0

    iget p2, p0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->zf:I

    goto :goto_0

    :cond_0
    const/4 p2, -0x1

    :goto_0
    iget v1, p0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->resizeMode:I

    and-int/lit8 v1, v1, 0x2

    if-eqz v1, :cond_1

    iget v0, p0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->zg:I

    :cond_1
    invoke-direct {p1, p2, v0}, Landroid/graphics/Point;-><init>(II)V

    return-object p1
.end method

.method public a(Landroid/content/Context;Lcom/android/launcher3/t;)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 114
    iget-boolean v0, p0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->Cs:Z

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/android/launcher3/bf;->Jx:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 117
    :cond_0
    invoke-static {p1}, Lcom/android/launcher3/ad;->U(Landroid/content/Context;)Lcom/android/launcher3/y;

    move-result-object p2

    iget p2, p2, Lcom/android/launcher3/y;->yR:I

    invoke-super {p0, p1, p2}, Landroid/appwidget/AppWidgetProviderInfo;->loadIcon(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1

    .line 115
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p1

    iget v0, p0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->icon:I

    invoke-virtual {p2, p1, v0}, Lcom/android/launcher3/t;->k(Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method public a(Landroid/content/pm/PackageManager;)Ljava/lang/String;
    .locals 4

    .line 132
    iget-boolean v0, p0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->Cs:Z

    if-eqz v0, :cond_0

    .line 133
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "WidgetProviderInfo("

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const-string v0, "WidgetProviderInfo provider:%s package:%s short:%s label:%s"

    const/4 v1, 0x4

    .line 135
    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    .line 136
    invoke-virtual {v3}, Landroid/content/ComponentName;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    iget-object v3, p0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x2

    iget-object v3, p0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v3}, Landroid/content/ComponentName;->getShortClassName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x3

    invoke-virtual {p0, p1}, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->getLabel(Landroid/content/pm/PackageManager;)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v2

    .line 135
    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public f(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 122
    sget-boolean v0, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v0, :cond_0

    .line 123
    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->loadPreviewImage(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1

    .line 125
    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    iget-object p2, p0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    .line 126
    invoke-virtual {p2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p2

    iget v0, p0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->previewImage:I

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v0, v1}, Landroid/content/pm/PackageManager;->getDrawable(Ljava/lang/String;ILandroid/content/pm/ApplicationInfo;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method public getLabel(Landroid/content/pm/PackageManager;)Ljava/lang/String;
    .locals 1

    .line 103
    iget-boolean v0, p0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->Cs:Z

    if-eqz v0, :cond_0

    .line 104
    iget-object p1, p0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->label:Ljava/lang/String;

    invoke-static {p1}, Lcom/android/launcher3/bf;->b(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 106
    :cond_0
    sget-boolean v0, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v0, :cond_1

    .line 107
    invoke-super {p0, p1}, Landroid/appwidget/AppWidgetProviderInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 109
    :cond_1
    iget-object p1, p0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->label:Ljava/lang/String;

    return-object p1
.end method

.method public getUser()Landroid/os/UserHandle;
    .locals 1

    .line 146
    iget-boolean v0, p0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->Cs:Z

    if-eqz v0, :cond_0

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->getProfile()Landroid/os/UserHandle;

    move-result-object v0

    :goto_0
    return-object v0
.end method
