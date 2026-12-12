.class public Lcom/android/launcher3/dragndrop/AddItemActivity;
.super Lcom/android/launcher3/BaseActivity;
.source "AddItemActivity.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation build Landroid/annotation/TargetApi;
    value = 0x1a
.end annotation


# static fields
.field private static final Uo:I = 0xa

.field private static final Up:Ljava/lang/String; = "state.widget.id"

.field private static final zs:I = 0x1


# instance fields
.field private CG:Lcom/android/launcher3/ad;

.field private final Uq:Landroid/graphics/PointF;

.field private Ur:Landroid/content/pm/LauncherApps$PinItemRequest;

.field private Us:Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;

.field private Ut:Lcom/android/launcher3/widget/b;

.field private Uu:I

.field private Uv:Landroid/os/Bundle;

.field private Uw:Z

.field private qX:Lcom/android/launcher3/y;

.field private zU:Lcom/android/launcher3/compat/b;

.field private zV:Lcom/android/launcher3/ae;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 64
    invoke-direct {p0}, Lcom/android/launcher3/BaseActivity;-><init>()V

    .line 71
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Uq:Landroid/graphics/PointF;

    const/4 v0, 0x0

    .line 86
    iput-boolean v0, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Uw:Z

    return-void
.end method

.method private aY(I)V
    .locals 2

    .line 263
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Ur:Landroid/content/pm/LauncherApps$PinItemRequest;

    invoke-virtual {v0, p0}, Landroid/content/pm/LauncherApps$PinItemRequest;->getAppWidgetProviderInfo(Landroid/content/Context;)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v0

    invoke-static {v0, p1, p0}, Lcom/android/launcher3/InstallShortcutReceiver;->a(Landroid/appwidget/AppWidgetProviderInfo;ILandroid/content/Context;)V

    .line 264
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Uv:Landroid/os/Bundle;

    const-string v1, "appWidgetId"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 265
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Ur:Landroid/content/pm/LauncherApps$PinItemRequest;

    iget-object v0, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Uv:Landroid/os/Bundle;

    invoke-virtual {p1, v0}, Landroid/content/pm/LauncherApps$PinItemRequest;->accept(Landroid/os/Bundle;)Z

    const/4 p1, 0x4

    .line 266
    invoke-direct {p0, p1}, Lcom/android/launcher3/dragndrop/AddItemActivity;->aZ(I)V

    .line 267
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/AddItemActivity;->finish()V

    return-void
.end method

.method private aZ(I)V
    .locals 4

    .line 308
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/AddItemActivity;->gV()Ldef/he;

    move-result-object v0

    .line 309
    invoke-static {p1}, Ldef/hd;->br(I)Ldef/hl$a;

    move-result-object p1

    const/4 v1, 0x2

    new-array v1, v1, [Ldef/hl$f;

    iget-object v2, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Us:Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;

    .line 310
    invoke-virtual {v2}, Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;->getWidgetView()Lcom/android/launcher3/widget/WidgetImageView;

    move-result-object v2

    invoke-static {v2}, Ldef/hd;->O(Landroid/view/View;)Ldef/hl$f;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/16 v2, 0xa

    .line 311
    invoke-static {v2}, Ldef/hd;->bp(I)Ldef/hl$f;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    .line 308
    invoke-static {p1, v1}, Ldef/hd;->a(Ldef/hl$a;[Ldef/hl$f;)Ldef/hl$e;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Ldef/he;->a(Ldef/hl$e;Landroid/content/Intent;)V

    return-void
.end method

.method private pf()V
    .locals 4

    .line 196
    new-instance v0, Lcom/android/launcher3/dragndrop/h;

    iget-object v1, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Ur:Landroid/content/pm/LauncherApps$PinItemRequest;

    invoke-direct {v0, v1, p0}, Lcom/android/launcher3/dragndrop/h;-><init>(Landroid/content/pm/LauncherApps$PinItemRequest;Landroid/content/Context;)V

    .line 198
    new-instance v1, Lcom/android/launcher3/model/p;

    invoke-direct {v1, v0}, Lcom/android/launcher3/model/p;-><init>(Lcom/android/launcher3/compat/q;)V

    .line 199
    iget-object v2, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Us:Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;

    invoke-virtual {v2}, Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;->getWidgetView()Lcom/android/launcher3/widget/WidgetImageView;

    move-result-object v2

    new-instance v3, Lcom/android/launcher3/widget/a;

    invoke-direct {v3, v0}, Lcom/android/launcher3/widget/a;-><init>(Lcom/android/launcher3/compat/q;)V

    invoke-virtual {v2, v3}, Lcom/android/launcher3/widget/WidgetImageView;->setTag(Ljava/lang/Object;)V

    .line 200
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Us:Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;

    iget-object v2, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->CG:Lcom/android/launcher3/ad;

    invoke-virtual {v2}, Lcom/android/launcher3/ad;->kz()Lcom/android/launcher3/bh;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;->a(Lcom/android/launcher3/model/p;Lcom/android/launcher3/bh;)V

    .line 201
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Us:Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;

    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;->pF()V

    return-void
.end method

.method private pg()Z
    .locals 4

    .line 205
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Ur:Landroid/content/pm/LauncherApps$PinItemRequest;

    .line 206
    invoke-virtual {v0, p0}, Landroid/content/pm/LauncherApps$PinItemRequest;->getAppWidgetProviderInfo(Landroid/content/Context;)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->a(Landroid/content/Context;Landroid/appwidget/AppWidgetProviderInfo;)Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    move-result-object v0

    .line 207
    iget v1, v0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->zf:I

    iget-object v2, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->qX:Lcom/android/launcher3/y;

    iget v2, v2, Lcom/android/launcher3/y;->numColumns:I

    if-gt v1, v2, :cond_1

    iget v1, v0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->zg:I

    iget-object v2, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->qX:Lcom/android/launcher3/y;

    iget v2, v2, Lcom/android/launcher3/y;->numRows:I

    if-le v1, v2, :cond_0

    goto :goto_0

    .line 211
    :cond_0
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Us:Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;

    iget-object v2, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Ur:Landroid/content/pm/LauncherApps$PinItemRequest;

    invoke-static {v2}, Lcom/android/launcher3/dragndrop/PinItemDragListener;->a(Landroid/content/pm/LauncherApps$PinItemRequest;)Landroid/widget/RemoteViews;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;->setPreview(Landroid/widget/RemoteViews;)V

    .line 213
    invoke-static {p0}, Lcom/android/launcher3/compat/b;->am(Landroid/content/Context;)Lcom/android/launcher3/compat/b;

    move-result-object v1

    iput-object v1, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->zU:Lcom/android/launcher3/compat/b;

    .line 214
    new-instance v1, Lcom/android/launcher3/ae;

    invoke-direct {v1, p0}, Lcom/android/launcher3/ae;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->zV:Lcom/android/launcher3/ae;

    .line 216
    new-instance v1, Lcom/android/launcher3/widget/b;

    invoke-direct {v1, v0}, Lcom/android/launcher3/widget/b;-><init>(Lcom/android/launcher3/LauncherAppWidgetProviderInfo;)V

    iput-object v1, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Ut:Lcom/android/launcher3/widget/b;

    .line 217
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Ut:Lcom/android/launcher3/widget/b;

    iget-object v2, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->qX:Lcom/android/launcher3/y;

    iget v2, v2, Lcom/android/launcher3/y;->numColumns:I

    iget v3, v0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->spanX:I

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    iput v2, v1, Lcom/android/launcher3/widget/b;->spanX:I

    .line 218
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Ut:Lcom/android/launcher3/widget/b;

    iget-object v2, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->qX:Lcom/android/launcher3/y;

    iget v2, v2, Lcom/android/launcher3/y;->numRows:I

    iget v3, v0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->spanY:I

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    iput v2, v1, Lcom/android/launcher3/widget/b;->spanY:I

    .line 219
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Ut:Lcom/android/launcher3/widget/b;

    invoke-static {p0, v1}, Lcom/android/launcher3/widget/d;->a(Landroid/content/Context;Lcom/android/launcher3/widget/b;)Landroid/os/Bundle;

    move-result-object v1

    iput-object v1, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Uv:Landroid/os/Bundle;

    .line 221
    new-instance v1, Lcom/android/launcher3/model/p;

    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/AddItemActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    iget-object v3, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->qX:Lcom/android/launcher3/y;

    invoke-direct {v1, v0, v2, v3}, Lcom/android/launcher3/model/p;-><init>(Lcom/android/launcher3/LauncherAppWidgetProviderInfo;Landroid/content/pm/PackageManager;Lcom/android/launcher3/y;)V

    .line 222
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Us:Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;

    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;->getWidgetView()Lcom/android/launcher3/widget/WidgetImageView;

    move-result-object v0

    iget-object v2, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Ut:Lcom/android/launcher3/widget/b;

    invoke-virtual {v0, v2}, Lcom/android/launcher3/widget/WidgetImageView;->setTag(Ljava/lang/Object;)V

    .line 223
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Us:Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;

    iget-object v2, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->CG:Lcom/android/launcher3/ad;

    invoke-virtual {v2}, Lcom/android/launcher3/ad;->kz()Lcom/android/launcher3/bh;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;->a(Lcom/android/launcher3/model/p;Lcom/android/launcher3/bh;)V

    .line 224
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Us:Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;

    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;->pF()V

    const/4 v0, 0x1

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_2

    if-eqz p3, :cond_0

    const-string p1, "appWidgetId"

    .line 279
    iget v0, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Uu:I

    .line 280
    invoke-virtual {p3, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    goto :goto_0

    :cond_0
    iget p1, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Uu:I

    :goto_0
    const/4 p3, -0x1

    if-ne p2, p3, :cond_1

    .line 283
    invoke-direct {p0, p1}, Lcom/android/launcher3/dragndrop/AddItemActivity;->aY(I)V

    goto :goto_1

    .line 286
    :cond_1
    iget-object p2, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->zV:Lcom/android/launcher3/ae;

    invoke-virtual {p2, p1}, Lcom/android/launcher3/ae;->deleteAppWidgetId(I)V

    .line 287
    iput p3, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Uu:I

    :goto_1
    return-void

    .line 291
    :cond_2
    invoke-super {p0, p1, p2, p3}, Lcom/android/launcher3/BaseActivity;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method

.method public onBackPressed()V
    .locals 1

    const/4 v0, 0x1

    .line 272
    invoke-direct {p0, v0}, Lcom/android/launcher3/dragndrop/AddItemActivity;->aZ(I)V

    .line 273
    invoke-super {p0}, Lcom/android/launcher3/BaseActivity;->onBackPressed()V

    return-void
.end method

.method public onCancelClick(Landroid/view/View;)V
    .locals 0

    const/4 p1, 0x3

    .line 232
    invoke-direct {p0, p1}, Lcom/android/launcher3/dragndrop/AddItemActivity;->aZ(I)V

    .line 233
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/AddItemActivity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 90
    invoke-super {p0, p1}, Lcom/android/launcher3/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 92
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/AddItemActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/compat/l;->getPinItemRequest(Landroid/content/Intent;)Landroid/content/pm/LauncherApps$PinItemRequest;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Ur:Landroid/content/pm/LauncherApps$PinItemRequest;

    .line 93
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Ur:Landroid/content/pm/LauncherApps$PinItemRequest;

    if-nez v0, :cond_0

    .line 94
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/AddItemActivity;->finish()V

    return-void

    .line 98
    :cond_0
    invoke-static {p0}, Lcom/android/launcher3/ad;->T(Landroid/content/Context;)Lcom/android/launcher3/ad;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->CG:Lcom/android/launcher3/ad;

    .line 99
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->CG:Lcom/android/launcher3/ad;

    invoke-virtual {v0}, Lcom/android/launcher3/ad;->kA()Lcom/android/launcher3/y;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->qX:Lcom/android/launcher3/y;

    .line 103
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->qX:Lcom/android/launcher3/y;

    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/AddItemActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/launcher3/y;->R(Landroid/content/Context;)Lcom/android/launcher3/k;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->ri:Lcom/android/launcher3/k;

    .line 105
    sget v0, Lcom/android/launcher3/ba$m;->add_item_confirmation_activity:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/dragndrop/AddItemActivity;->setContentView(I)V

    .line 106
    sget v0, Lcom/android/launcher3/ba$j;->widget_cell:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/dragndrop/AddItemActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;

    iput-object v0, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Us:Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;

    .line 108
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Ur:Landroid/content/pm/LauncherApps$PinItemRequest;

    invoke-virtual {v0}, Landroid/content/pm/LauncherApps$PinItemRequest;->getRequestType()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 109
    invoke-direct {p0}, Lcom/android/launcher3/dragndrop/AddItemActivity;->pf()V

    goto :goto_0

    .line 111
    :cond_1
    invoke-direct {p0}, Lcom/android/launcher3/dragndrop/AddItemActivity;->pg()Z

    move-result v0

    if-nez v0, :cond_2

    .line 113
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/AddItemActivity;->finish()V

    .line 117
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Us:Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;

    invoke-virtual {v0, p0}, Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 118
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Us:Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;

    invoke-virtual {v0, p0}, Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    if-nez p1, :cond_3

    const/4 p1, 0x2

    .line 123
    invoke-direct {p0, p1}, Lcom/android/launcher3/dragndrop/AddItemActivity;->aZ(I)V

    :cond_3
    return-void
.end method

.method public onLongClick(Landroid/view/View;)Z
    .locals 6

    .line 136
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Us:Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;

    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;->getWidgetView()Lcom/android/launcher3/widget/WidgetImageView;

    move-result-object v0

    .line 140
    invoke-virtual {v0}, Lcom/android/launcher3/widget/WidgetImageView;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 144
    :cond_0
    invoke-virtual {v0}, Lcom/android/launcher3/widget/WidgetImageView;->getBitmapBounds()Landroid/graphics/Rect;

    move-result-object v1

    .line 145
    invoke-virtual {v0}, Lcom/android/launcher3/widget/WidgetImageView;->getLeft()I

    move-result v3

    iget-object v4, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Uq:Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->x:F

    float-to-int v4, v4

    sub-int/2addr v3, v4

    invoke-virtual {v0}, Lcom/android/launcher3/widget/WidgetImageView;->getTop()I

    move-result v4

    iget-object v5, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Uq:Landroid/graphics/PointF;

    iget v5, v5, Landroid/graphics/PointF;->y:F

    float-to-int v5, v5

    sub-int/2addr v4, v5

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Rect;->offset(II)V

    .line 148
    new-instance v3, Lcom/android/launcher3/dragndrop/PinItemDragListener;

    iget-object v4, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Ur:Landroid/content/pm/LauncherApps$PinItemRequest;

    .line 149
    invoke-virtual {v0}, Lcom/android/launcher3/widget/WidgetImageView;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual {v0}, Lcom/android/launcher3/widget/WidgetImageView;->getWidth()I

    move-result v0

    invoke-direct {v3, v4, v1, v5, v0}, Lcom/android/launcher3/dragndrop/PinItemDragListener;-><init>(Landroid/content/pm/LauncherApps$PinItemRequest;Landroid/graphics/Rect;II)V

    .line 150
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.HOME"

    .line 151
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 152
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/AddItemActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/high16 v1, 0x10000000

    .line 153
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "pin_item_drag_listener"

    .line 154
    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    move-result-object v0

    .line 156
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/AddItemActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v4, Lcom/android/launcher3/ba$e;->allow_rotation:I

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    if-nez v1, :cond_1

    .line 157
    invoke-static {p0}, Lcom/android/launcher3/bf;->ad(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 158
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/AddItemActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    const/4 v4, 0x2

    if-ne v1, v4, :cond_1

    .line 159
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/AddItemActivity;->isInMultiWindowMode()Z

    move-result v1

    if-nez v1, :cond_1

    const v1, 0x8000

    .line 162
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :cond_1
    const v1, 0x10a0001

    .line 166
    invoke-static {p0, v2, v1}, Landroid/app/ActivityOptions;->makeCustomAnimation(Landroid/content/Context;II)Landroid/app/ActivityOptions;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v1

    .line 165
    invoke-virtual {p0, v0, v1}, Lcom/android/launcher3/dragndrop/AddItemActivity;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    const/4 v0, 0x1

    .line 167
    iput-boolean v0, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Uw:Z

    .line 171
    new-instance v1, Landroid/content/ClipDescription;

    const-string v4, ""

    new-array v0, v0, [Ljava/lang/String;

    invoke-virtual {v3}, Lcom/android/launcher3/dragndrop/PinItemDragListener;->getMimeType()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v2

    invoke-direct {v1, v4, v0}, Landroid/content/ClipDescription;-><init>(Ljava/lang/CharSequence;[Ljava/lang/String;)V

    .line 172
    new-instance v0, Landroid/content/ClipData;

    new-instance v3, Landroid/content/ClipData$Item;

    const-string v4, ""

    invoke-direct {v3, v4}, Landroid/content/ClipData$Item;-><init>(Ljava/lang/CharSequence;)V

    invoke-direct {v0, v1, v3}, Landroid/content/ClipData;-><init>(Landroid/content/ClipDescription;Landroid/content/ClipData$Item;)V

    .line 173
    new-instance v1, Lcom/android/launcher3/dragndrop/AddItemActivity$1;

    invoke-direct {v1, p0, p1}, Lcom/android/launcher3/dragndrop/AddItemActivity$1;-><init>(Lcom/android/launcher3/dragndrop/AddItemActivity;Landroid/view/View;)V

    const/4 v3, 0x0

    const/16 v4, 0x100

    invoke-virtual {p1, v0, v1, v3, v4}, Landroid/view/View;->startDragAndDrop(Landroid/content/ClipData;Landroid/view/View$DragShadowBuilder;Ljava/lang/Object;I)Z

    return v2
.end method

.method protected onPause()V
    .locals 1

    .line 189
    invoke-super {p0}, Lcom/android/launcher3/BaseActivity;->onPause()V

    .line 190
    iget-boolean v0, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Uw:Z

    if-eqz v0, :cond_0

    .line 191
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/AddItemActivity;->finish()V

    :cond_0
    return-void
.end method

.method public onPlaceAutomaticallyClick(Landroid/view/View;)V
    .locals 4

    .line 240
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Ur:Landroid/content/pm/LauncherApps$PinItemRequest;

    invoke-virtual {p1}, Landroid/content/pm/LauncherApps$PinItemRequest;->getRequestType()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 241
    new-instance p1, Lcom/android/launcher3/shortcuts/e;

    iget-object v0, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Ur:Landroid/content/pm/LauncherApps$PinItemRequest;

    .line 242
    invoke-virtual {v0}, Landroid/content/pm/LauncherApps$PinItemRequest;->getShortcutInfo()Landroid/content/pm/ShortcutInfo;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/android/launcher3/shortcuts/e;-><init>(Landroid/content/pm/ShortcutInfo;)V

    .line 241
    invoke-static {p1, p0}, Lcom/android/launcher3/InstallShortcutReceiver;->a(Lcom/android/launcher3/shortcuts/e;Landroid/content/Context;)V

    const/4 p1, 0x4

    .line 243
    invoke-direct {p0, p1}, Lcom/android/launcher3/dragndrop/AddItemActivity;->aZ(I)V

    .line 244
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Ur:Landroid/content/pm/LauncherApps$PinItemRequest;

    invoke-virtual {p1}, Landroid/content/pm/LauncherApps$PinItemRequest;->accept()Z

    .line 245
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/AddItemActivity;->finish()V

    return-void

    .line 249
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->zV:Lcom/android/launcher3/ae;

    invoke-virtual {p1}, Lcom/android/launcher3/ae;->allocateAppWidgetId()I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Uu:I

    .line 250
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->zU:Lcom/android/launcher3/compat/b;

    iget v1, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Uu:I

    iget-object v2, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Ur:Landroid/content/pm/LauncherApps$PinItemRequest;

    .line 251
    invoke-virtual {v2, p0}, Landroid/content/pm/LauncherApps$PinItemRequest;->getAppWidgetProviderInfo(Landroid/content/Context;)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v2

    iget-object v3, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Uv:Landroid/os/Bundle;

    .line 250
    invoke-virtual {p1, v1, v2, v3}, Lcom/android/launcher3/compat/b;->a(ILandroid/appwidget/AppWidgetProviderInfo;Landroid/os/Bundle;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 253
    iget p1, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Uu:I

    invoke-direct {p0, p1}, Lcom/android/launcher3/dragndrop/AddItemActivity;->aY(I)V

    return-void

    .line 258
    :cond_1
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->zV:Lcom/android/launcher3/ae;

    iget v1, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Uu:I

    iget-object v2, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Ur:Landroid/content/pm/LauncherApps$PinItemRequest;

    .line 259
    invoke-virtual {v2, p0}, Landroid/content/pm/LauncherApps$PinItemRequest;->getAppWidgetProviderInfo(Landroid/content/Context;)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v2

    .line 258
    invoke-virtual {p1, p0, v1, v2, v0}, Lcom/android/launcher3/ae;->a(Lcom/android/launcher3/BaseActivity;ILandroid/appwidget/AppWidgetProviderInfo;I)V

    return-void
.end method

.method protected onRestoreInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .line 302
    invoke-super {p0, p1}, Lcom/android/launcher3/BaseActivity;->onRestoreInstanceState(Landroid/os/Bundle;)V

    const-string v0, "state.widget.id"

    .line 303
    iget v1, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Uu:I

    .line 304
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Uu:I

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .line 296
    invoke-super {p0, p1}, Lcom/android/launcher3/BaseActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    const-string v0, "state.widget.id"

    .line 297
    iget v1, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Uu:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    .line 129
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/AddItemActivity;->Uq:Landroid/graphics/PointF;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    invoke-virtual {p1, v0, p2}, Landroid/graphics/PointF;->set(FF)V

    const/4 p1, 0x0

    return p1
.end method
