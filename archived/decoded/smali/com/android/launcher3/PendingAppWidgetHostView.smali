.class public Lcom/android/launcher3/PendingAppWidgetHostView;
.super Lcom/android/launcher3/LauncherAppWidgetHostView;
.source "PendingAppWidgetHostView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/android/launcher3/t$e;


# static fields
.field private static final Hm:F = 0.4f

.field private static final Hn:F = 0.7f


# instance fields
.field private Ho:Landroid/view/View;

.field private Hp:Landroid/view/View$OnClickListener;

.field private final Hq:Lcom/android/launcher3/af;

.field private final Hr:I

.field private final Hs:Z

.field private Ht:Landroid/graphics/drawable/Drawable;

.field private Hu:Landroid/graphics/drawable/Drawable;

.field private Hv:Z

.field private Hw:Landroid/text/Layout;

.field private mIcon:Landroid/graphics/Bitmap;

.field private final mPaint:Landroid/text/TextPaint;

.field private final mRect:Landroid/graphics/Rect;

.field private pD:Lcom/android/launcher3/Launcher;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/launcher3/af;Lcom/android/launcher3/t;Z)V
    .locals 2

    .line 66
    new-instance v0, Landroid/view/ContextThemeWrapper;

    sget v1, Lcom/android/launcher3/ba$r;->WidgetContainerTheme:I

    invoke-direct {v0, p1, v1}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    invoke-direct {p0, v0}, Lcom/android/launcher3/LauncherAppWidgetHostView;-><init>(Landroid/content/Context;)V

    .line 46
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->mRect:Landroid/graphics/Rect;

    .line 68
    invoke-static {p1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->pD:Lcom/android/launcher3/Launcher;

    .line 69
    iput-object p2, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Hq:Lcom/android/launcher3/af;

    .line 70
    iget p1, p2, Lcom/android/launcher3/af;->Cn:I

    iput p1, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Hr:I

    .line 71
    iput-boolean p4, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Hs:Z

    .line 73
    new-instance p1, Landroid/text/TextPaint;

    invoke-direct {p1}, Landroid/text/TextPaint;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->mPaint:Landroid/text/TextPaint;

    .line 74
    iget-object p1, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->mPaint:Landroid/text/TextPaint;

    invoke-virtual {p0}, Lcom/android/launcher3/PendingAppWidgetHostView;->getContext()Landroid/content/Context;

    move-result-object p4

    const v0, 0x1010036

    invoke-static {p4, v0}, Lcom/android/launcher3/util/ac;->h(Landroid/content/Context;I)I

    move-result p4

    invoke-virtual {p1, p4}, Landroid/text/TextPaint;->setColor(I)V

    .line 75
    iget-object p1, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->mPaint:Landroid/text/TextPaint;

    iget-object p4, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->pD:Lcom/android/launcher3/Launcher;

    .line 76
    invoke-virtual {p4}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object p4

    iget p4, p4, Lcom/android/launcher3/k;->vz:I

    int-to-float p4, p4

    invoke-virtual {p0}, Lcom/android/launcher3/PendingAppWidgetHostView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x0

    .line 75
    invoke-static {v1, p4, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p4

    invoke-virtual {p1, p4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 77
    sget p1, Lcom/android/launcher3/ba$h;->pending_widget_bg:I

    invoke-virtual {p0, p1}, Lcom/android/launcher3/PendingAppWidgetHostView;->setBackgroundResource(I)V

    .line 78
    invoke-virtual {p0, v1}, Lcom/android/launcher3/PendingAppWidgetHostView;->setWillNotDraw(Z)V

    .line 80
    invoke-virtual {p0}, Lcom/android/launcher3/PendingAppWidgetHostView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p4, Lcom/android/launcher3/ba$g;->pending_widget_elevation:I

    invoke-virtual {p1, p4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/launcher3/PendingAppWidgetHostView;->setElevation(F)V

    const/4 p1, 0x0

    .line 81
    invoke-virtual {p0, p1}, Lcom/android/launcher3/PendingAppWidgetHostView;->updateAppWidget(Landroid/widget/RemoteViews;)V

    .line 82
    iget-object p1, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/PendingAppWidgetHostView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 84
    iget-object p1, p2, Lcom/android/launcher3/af;->Cq:Lcom/android/launcher3/model/l;

    if-nez p1, :cond_0

    .line 85
    new-instance p1, Lcom/android/launcher3/model/l;

    iget-object p4, p2, Lcom/android/launcher3/af;->Cm:Landroid/content/ComponentName;

    invoke-virtual {p4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p4

    invoke-direct {p1, p4}, Lcom/android/launcher3/model/l;-><init>(Ljava/lang/String;)V

    iput-object p1, p2, Lcom/android/launcher3/af;->Cq:Lcom/android/launcher3/model/l;

    .line 86
    iget-object p1, p2, Lcom/android/launcher3/af;->Cq:Lcom/android/launcher3/model/l;

    iget-object p4, p2, Lcom/android/launcher3/af;->yl:Landroid/os/UserHandle;

    iput-object p4, p1, Lcom/android/launcher3/model/l;->yl:Landroid/os/UserHandle;

    .line 87
    iget-object p1, p2, Lcom/android/launcher3/af;->Cq:Lcom/android/launcher3/model/l;

    invoke-virtual {p3, p0, p1}, Lcom/android/launcher3/t;->a(Lcom/android/launcher3/t$e;Lcom/android/launcher3/ab;)Lcom/android/launcher3/t$d;

    goto :goto_0

    .line 89
    :cond_0
    iget-object p1, p2, Lcom/android/launcher3/af;->Cq:Lcom/android/launcher3/model/l;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/PendingAppWidgetHostView;->a(Lcom/android/launcher3/ab;)V

    :goto_0
    return-void
.end method

.method private mi()V
    .locals 4

    .line 167
    iget-object v0, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->mIcon:Landroid/graphics/Bitmap;

    const/16 v1, 0x14

    invoke-static {v0, v1}, Lcom/android/launcher3/bf;->b(Landroid/graphics/Bitmap;I)I

    move-result v0

    const/4 v1, 0x3

    .line 169
    new-array v1, v1, [F

    .line 170
    invoke-static {v0, v1}, Landroid/graphics/Color;->colorToHSV(I[F)V

    const/4 v0, 0x1

    .line 171
    aget v2, v1, v0

    const v3, 0x3f333333    # 0.7f

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    aput v2, v1, v0

    const/4 v0, 0x2

    const/high16 v2, 0x3f800000    # 1.0f

    aput v2, v1, v0

    .line 173
    invoke-static {v1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v0

    .line 175
    iget-object v1, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Hu:Landroid/graphics/drawable/Drawable;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v1, v0, v2}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    return-void
.end method

.method private ml()V
    .locals 21

    move-object/from16 v0, p0

    .line 214
    iget-object v1, v0, Lcom/android/launcher3/PendingAppWidgetHostView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v1

    .line 215
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PendingAppWidgetHostView;->getPaddingTop()I

    move-result v2

    .line 216
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PendingAppWidgetHostView;->getPaddingBottom()I

    move-result v3

    .line 217
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PendingAppWidgetHostView;->getPaddingLeft()I

    move-result v4

    .line 218
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PendingAppWidgetHostView;->getPaddingRight()I

    move-result v5

    .line 220
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PendingAppWidgetHostView;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    sget v7, Lcom/android/launcher3/ba$g;->pending_widget_min_padding:I

    .line 221
    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v6

    .line 223
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PendingAppWidgetHostView;->getWidth()I

    move-result v7

    sub-int/2addr v7, v4

    sub-int/2addr v7, v5

    mul-int/lit8 v5, v6, 0x2

    sub-int v11, v7, v5

    .line 224
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PendingAppWidgetHostView;->getHeight()I

    move-result v7

    sub-int/2addr v7, v2

    sub-int/2addr v7, v3

    sub-int/2addr v7, v5

    .line 226
    iget-object v3, v0, Lcom/android/launcher3/PendingAppWidgetHostView;->Hu:Landroid/graphics/drawable/Drawable;

    const/4 v5, 0x0

    if-nez v3, :cond_0

    .line 227
    iget v1, v1, Lcom/android/launcher3/k;->vy:I

    .line 228
    invoke-static {v11, v7}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 230
    iget-object v2, v0, Lcom/android/launcher3/PendingAppWidgetHostView;->mRect:Landroid/graphics/Rect;

    invoke-virtual {v2, v5, v5, v1, v1}, Landroid/graphics/Rect;->set(IIII)V

    .line 231
    iget-object v1, v0, Lcom/android/launcher3/PendingAppWidgetHostView;->mRect:Landroid/graphics/Rect;

    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PendingAppWidgetHostView;->getWidth()I

    move-result v2

    iget-object v3, v0, Lcom/android/launcher3/PendingAppWidgetHostView;->mRect:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v3

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PendingAppWidgetHostView;->getHeight()I

    move-result v3

    iget-object v4, v0, Lcom/android/launcher3/PendingAppWidgetHostView;->mRect:Landroid/graphics/Rect;

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v4

    sub-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x2

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Rect;->offsetTo(II)V

    .line 232
    iget-object v1, v0, Lcom/android/launcher3/PendingAppWidgetHostView;->Ht:Landroid/graphics/drawable/Drawable;

    iget-object v2, v0, Lcom/android/launcher3/PendingAppWidgetHostView;->mRect:Landroid/graphics/Rect;

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    goto/16 :goto_1

    .line 234
    :cond_0
    invoke-static {v11, v7}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-float v3, v3

    const v16, 0x3fe66666    # 1.8f

    .line 239
    invoke-static {v11, v7}, Ljava/lang/Math;->max(II)I

    move-result v8

    mul-float v9, v3, v16

    int-to-float v8, v8

    cmpl-float v9, v9, v8

    if-lez v9, :cond_1

    div-float v3, v8, v16

    .line 245
    :cond_1
    iget v8, v1, Lcom/android/launcher3/k;->vy:I

    int-to-float v8, v8

    invoke-static {v3, v8}, Ljava/lang/Math;->min(FF)F

    move-result v3

    float-to-int v3, v3

    .line 248
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PendingAppWidgetHostView;->getHeight()I

    move-result v8

    sub-int/2addr v8, v3

    div-int/lit8 v17, v8, 0x2

    const/4 v15, 0x0

    .line 249
    iput-object v15, v0, Lcom/android/launcher3/PendingAppWidgetHostView;->Hw:Landroid/text/Layout;

    if-lez v11, :cond_3

    .line 253
    new-instance v14, Landroid/text/StaticLayout;

    .line 254
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PendingAppWidgetHostView;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    sget v9, Lcom/android/launcher3/ba$q;->gadget_setup_text:I

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v9

    iget-object v10, v0, Lcom/android/launcher3/PendingAppWidgetHostView;->mPaint:Landroid/text/TextPaint;

    sget-object v12, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    const/high16 v13, 0x3f800000    # 1.0f

    const/16 v18, 0x0

    const/16 v19, 0x1

    move-object v8, v14

    move-object v5, v14

    move/from16 v14, v18

    move/from16 v20, v2

    move-object v2, v15

    move/from16 v15, v19

    invoke-direct/range {v8 .. v15}, Landroid/text/StaticLayout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZ)V

    iput-object v5, v0, Lcom/android/launcher3/PendingAppWidgetHostView;->Hw:Landroid/text/Layout;

    .line 256
    iget-object v5, v0, Lcom/android/launcher3/PendingAppWidgetHostView;->Hw:Landroid/text/Layout;

    invoke-virtual {v5}, Landroid/text/Layout;->getHeight()I

    move-result v5

    int-to-float v8, v5

    int-to-float v9, v3

    mul-float v9, v9, v16

    add-float/2addr v8, v9

    .line 259
    iget v9, v1, Lcom/android/launcher3/k;->vA:I

    int-to-float v9, v9

    add-float/2addr v8, v9

    int-to-float v7, v7

    cmpg-float v7, v8, v7

    if-gez v7, :cond_2

    .line 264
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PendingAppWidgetHostView;->getHeight()I

    move-result v2

    sub-int/2addr v2, v5

    iget v5, v1, Lcom/android/launcher3/k;->vA:I

    sub-int/2addr v2, v5

    sub-int/2addr v2, v3

    div-int/lit8 v17, v2, 0x2

    goto :goto_0

    .line 269
    :cond_2
    iput-object v2, v0, Lcom/android/launcher3/PendingAppWidgetHostView;->Hw:Landroid/text/Layout;

    goto :goto_0

    :cond_3
    move/from16 v20, v2

    :goto_0
    move/from16 v2, v17

    .line 273
    iget-object v5, v0, Lcom/android/launcher3/PendingAppWidgetHostView;->mRect:Landroid/graphics/Rect;

    const/4 v7, 0x0

    invoke-virtual {v5, v7, v7, v3, v3}, Landroid/graphics/Rect;->set(IIII)V

    .line 274
    iget-object v5, v0, Lcom/android/launcher3/PendingAppWidgetHostView;->mRect:Landroid/graphics/Rect;

    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PendingAppWidgetHostView;->getWidth()I

    move-result v7

    sub-int/2addr v7, v3

    div-int/lit8 v7, v7, 0x2

    invoke-virtual {v5, v7, v2}, Landroid/graphics/Rect;->offset(II)V

    .line 275
    iget-object v2, v0, Lcom/android/launcher3/PendingAppWidgetHostView;->Ht:Landroid/graphics/drawable/Drawable;

    iget-object v5, v0, Lcom/android/launcher3/PendingAppWidgetHostView;->mRect:Landroid/graphics/Rect;

    invoke-virtual {v2, v5}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 277
    iget-object v2, v0, Lcom/android/launcher3/PendingAppWidgetHostView;->mRect:Landroid/graphics/Rect;

    add-int/2addr v4, v6

    iput v4, v2, Landroid/graphics/Rect;->left:I

    .line 278
    iget-object v2, v0, Lcom/android/launcher3/PendingAppWidgetHostView;->mRect:Landroid/graphics/Rect;

    iget-object v5, v0, Lcom/android/launcher3/PendingAppWidgetHostView;->mRect:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->left:I

    const v7, 0x3ecccccd    # 0.4f

    int-to-float v3, v3

    mul-float v3, v3, v7

    float-to-int v3, v3

    add-int/2addr v5, v3

    iput v5, v2, Landroid/graphics/Rect;->right:I

    .line 279
    iget-object v2, v0, Lcom/android/launcher3/PendingAppWidgetHostView;->mRect:Landroid/graphics/Rect;

    add-int v5, v20, v6

    iput v5, v2, Landroid/graphics/Rect;->top:I

    .line 280
    iget-object v2, v0, Lcom/android/launcher3/PendingAppWidgetHostView;->mRect:Landroid/graphics/Rect;

    iget-object v5, v0, Lcom/android/launcher3/PendingAppWidgetHostView;->mRect:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->top:I

    add-int/2addr v5, v3

    iput v5, v2, Landroid/graphics/Rect;->bottom:I

    .line 281
    iget-object v2, v0, Lcom/android/launcher3/PendingAppWidgetHostView;->Hu:Landroid/graphics/drawable/Drawable;

    iget-object v3, v0, Lcom/android/launcher3/PendingAppWidgetHostView;->mRect:Landroid/graphics/Rect;

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 283
    iget-object v2, v0, Lcom/android/launcher3/PendingAppWidgetHostView;->Hw:Landroid/text/Layout;

    if-eqz v2, :cond_4

    .line 285
    iget-object v2, v0, Lcom/android/launcher3/PendingAppWidgetHostView;->mRect:Landroid/graphics/Rect;

    iput v4, v2, Landroid/graphics/Rect;->left:I

    .line 286
    iget-object v2, v0, Lcom/android/launcher3/PendingAppWidgetHostView;->mRect:Landroid/graphics/Rect;

    iget-object v3, v0, Lcom/android/launcher3/PendingAppWidgetHostView;->Ht:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    iget v1, v1, Lcom/android/launcher3/k;->vA:I

    add-int/2addr v3, v1

    iput v3, v2, Landroid/graphics/Rect;->top:I

    :cond_4
    :goto_1
    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/ab;)V
    .locals 4

    .line 128
    iget-object p1, p1, Lcom/android/launcher3/ab;->zi:Landroid/graphics/Bitmap;

    .line 129
    iget-object v0, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->mIcon:Landroid/graphics/Bitmap;

    if-ne v0, p1, :cond_0

    return-void

    .line 132
    :cond_0
    iput-object p1, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->mIcon:Landroid/graphics/Bitmap;

    .line 133
    iget-object p1, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Ht:Landroid/graphics/drawable/Drawable;

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 134
    iget-object p1, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Ht:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 135
    iput-object v0, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Ht:Landroid/graphics/drawable/Drawable;

    .line 137
    :cond_1
    iget-object p1, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->mIcon:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_4

    .line 142
    invoke-virtual {p0}, Lcom/android/launcher3/PendingAppWidgetHostView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/android/launcher3/graphics/DrawableFactory;->get(Landroid/content/Context;)Lcom/android/launcher3/graphics/DrawableFactory;

    move-result-object p1

    .line 143
    iget-boolean v1, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Hs:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    .line 144
    iget-object v1, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->mIcon:Landroid/graphics/Bitmap;

    iget-object v3, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Hq:Lcom/android/launcher3/af;

    invoke-virtual {p1, v1, v3}, Lcom/android/launcher3/graphics/DrawableFactory;->newIcon(Landroid/graphics/Bitmap;Lcom/android/launcher3/aa;)Lcom/android/launcher3/n;

    move-result-object p1

    .line 145
    invoke-virtual {p1, v2}, Lcom/android/launcher3/n;->setIsDisabled(Z)V

    .line 146
    iput-object p1, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Ht:Landroid/graphics/drawable/Drawable;

    .line 147
    iput-object v0, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Hu:Landroid/graphics/drawable/Drawable;

    goto :goto_0

    .line 148
    :cond_2
    invoke-virtual {p0}, Lcom/android/launcher3/PendingAppWidgetHostView;->mk()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 149
    iget-object v0, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->mIcon:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Hq:Lcom/android/launcher3/af;

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/graphics/DrawableFactory;->newIcon(Landroid/graphics/Bitmap;Lcom/android/launcher3/aa;)Lcom/android/launcher3/n;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Ht:Landroid/graphics/drawable/Drawable;

    .line 151
    invoke-virtual {p0}, Lcom/android/launcher3/PendingAppWidgetHostView;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/android/launcher3/ba$h;->ic_setting:I

    invoke-static {p1, v0}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Hu:Landroid/graphics/drawable/Drawable;

    .line 153
    invoke-direct {p0}, Lcom/android/launcher3/PendingAppWidgetHostView;->mi()V

    goto :goto_0

    .line 155
    :cond_3
    invoke-virtual {p0}, Lcom/android/launcher3/PendingAppWidgetHostView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/android/launcher3/graphics/DrawableFactory;->get(Landroid/content/Context;)Lcom/android/launcher3/graphics/DrawableFactory;

    move-result-object p1

    iget-object v1, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->mIcon:Landroid/graphics/Bitmap;

    .line 156
    invoke-virtual {p0}, Lcom/android/launcher3/PendingAppWidgetHostView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {p1, v1, v3}, Lcom/android/launcher3/graphics/DrawableFactory;->newPendingIcon(Landroid/graphics/Bitmap;Landroid/content/Context;)Lcom/android/launcher3/graphics/PreloadIconDrawable;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Ht:Landroid/graphics/drawable/Drawable;

    .line 157
    iget-object p1, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Ht:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, p0}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 158
    iput-object v0, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Hu:Landroid/graphics/drawable/Drawable;

    .line 159
    invoke-virtual {p0}, Lcom/android/launcher3/PendingAppWidgetHostView;->mj()V

    .line 161
    :goto_0
    iput-boolean v2, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Hv:Z

    .line 163
    :cond_4
    invoke-virtual {p0}, Lcom/android/launcher3/PendingAppWidgetHostView;->invalidate()V

    return-void
.end method

.method public ab(I)Z
    .locals 1

    .line 117
    iget p1, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Hr:I

    iget-object v0, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Hq:Lcom/android/launcher3/af;

    iget v0, v0, Lcom/android/launcher3/af;->Cn:I

    if-eq p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method protected getDefaultView()Landroid/view/View;
    .locals 3

    .line 101
    iget-object v0, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Ho:Landroid/view/View;

    if-nez v0, :cond_0

    .line 102
    iget-object v0, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->mInflater:Landroid/view/LayoutInflater;

    sget v1, Lcom/android/launcher3/ba$m;->appwidget_not_ready:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Ho:Landroid/view/View;

    .line 103
    iget-object v0, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Ho:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 104
    invoke-virtual {p0}, Lcom/android/launcher3/PendingAppWidgetHostView;->mj()V

    .line 106
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Ho:Landroid/view/View;

    return-object v0
.end method

.method public mj()V
    .locals 3

    .line 184
    iget-object v0, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Ht:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_0

    .line 185
    iget-object v0, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Ht:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Hq:Lcom/android/launcher3/af;

    iget v1, v1, Lcom/android/launcher3/af;->Co:I

    const/4 v2, 0x0

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z

    :cond_0
    return-void
.end method

.method public mk()Z
    .locals 3

    .line 208
    iget-object v0, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Hq:Lcom/android/launcher3/af;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/android/launcher3/af;->ac(I)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Hq:Lcom/android/launcher3/af;

    const/4 v2, 0x4

    .line 209
    invoke-virtual {v0, v2}, Lcom/android/launcher3/af;->ac(I)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Hq:Lcom/android/launcher3/af;

    .line 210
    invoke-virtual {v0, v1}, Lcom/android/launcher3/af;->ac(I)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    return v1
.end method

.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 193
    iget-object p1, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Hp:Landroid/view/View$OnClickListener;

    if-eqz p1, :cond_0

    .line 194
    iget-object p1, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Hp:Landroid/view/View$OnClickListener;

    invoke-interface {p1, p0}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 2

    .line 293
    iget-object v0, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Ht:Landroid/graphics/drawable/Drawable;

    if-nez v0, :cond_0

    return-void

    .line 298
    :cond_0
    iget-boolean v0, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Hv:Z

    if-eqz v0, :cond_1

    .line 299
    invoke-direct {p0}, Lcom/android/launcher3/PendingAppWidgetHostView;->ml()V

    const/4 v0, 0x0

    .line 300
    iput-boolean v0, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Hv:Z

    .line 303
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Ht:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 304
    iget-object v0, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Hu:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_2

    .line 305
    iget-object v0, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Hu:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 307
    :cond_2
    iget-object v0, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Hw:Landroid/text/Layout;

    if-eqz v0, :cond_3

    .line 308
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 309
    iget-object v0, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->mRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    iget-object v1, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->mRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    int-to-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 310
    iget-object v0, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Hw:Landroid/text/Layout;

    invoke-virtual {v0, p1}, Landroid/text/Layout;->draw(Landroid/graphics/Canvas;)V

    .line 311
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_3
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 122
    invoke-super {p0, p1, p2, p3, p4}, Lcom/android/launcher3/LauncherAppWidgetHostView;->onSizeChanged(IIII)V

    const/4 p1, 0x1

    .line 123
    iput-boolean p1, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Hv:Z

    return-void
.end method

.method public setOnClickListener(Landroid/view/View$OnClickListener;)V
    .locals 0

    .line 111
    iput-object p1, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Hp:Landroid/view/View$OnClickListener;

    return-void
.end method

.method public updateAppWidgetSize(Landroid/os/Bundle;IIII)V
    .locals 0

    return-void
.end method

.method protected verifyDrawable(Landroid/graphics/drawable/Drawable;)Z
    .locals 1

    .line 180
    iget-object v0, p0, Lcom/android/launcher3/PendingAppWidgetHostView;->Ht:Landroid/graphics/drawable/Drawable;

    if-eq p1, v0, :cond_1

    invoke-super {p0, p1}, Lcom/android/launcher3/LauncherAppWidgetHostView;->verifyDrawable(Landroid/graphics/drawable/Drawable;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method
