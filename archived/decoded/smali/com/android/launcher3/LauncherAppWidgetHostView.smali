.class public Lcom/android/launcher3/LauncherAppWidgetHostView;
.super Landroid/appwidget/AppWidgetHostView;
.source "LauncherAppWidgetHostView.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;
.implements Lcom/android/launcher3/dragndrop/DragLayer$a;


# static fields
.field private static final BQ:J = 0x4e20L

.field private static final BR:J = 0xfaL

.field private static final BS:Landroid/util/SparseBooleanArray;


# instance fields
.field private BT:I
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
        category = "launcher"
    .end annotation
.end field

.field private BU:Z
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
        category = "launcher"
    .end annotation
.end field

.field private BV:Z

.field private BW:Z

.field private BX:Ljava/lang/Runnable;

.field private BZ:F

.field private final Ca:Landroid/graphics/PointF;

.field private final mContext:Landroid/content/Context;

.field protected final mInflater:Landroid/view/LayoutInflater;

.field private mIsAttachedToWindow:Z

.field private final rw:Lcom/android/launcher3/h;

.field private final ry:Lcom/android/launcher3/bd;

.field private rz:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 55
    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    sput-object v0, Lcom/android/launcher3/LauncherAppWidgetHostView;->BS:Landroid/util/SparseBooleanArray;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 87
    invoke-direct {p0, p1}, Landroid/appwidget/AppWidgetHostView;-><init>(Landroid/content/Context;)V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 79
    iput v0, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->BZ:F

    .line 84
    new-instance v0, Landroid/graphics/PointF;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v0, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->Ca:Landroid/graphics/PointF;

    .line 88
    iput-object p1, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->mContext:Landroid/content/Context;

    .line 89
    new-instance v0, Lcom/android/launcher3/h;

    invoke-direct {v0, p0, p0}, Lcom/android/launcher3/h;-><init>(Landroid/view/View;Landroid/view/View$OnLongClickListener;)V

    iput-object v0, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->rw:Lcom/android/launcher3/h;

    .line 90
    new-instance v0, Lcom/android/launcher3/bd;

    new-instance v1, Lcom/android/launcher3/bc;

    invoke-direct {v1, p0}, Lcom/android/launcher3/bc;-><init>(Landroid/view/View;)V

    invoke-direct {v0, v1, p0}, Lcom/android/launcher3/bd;-><init>(Lcom/android/launcher3/bd$a;Landroid/view/View;)V

    iput-object v0, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->ry:Lcom/android/launcher3/bd;

    .line 91
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->mInflater:Landroid/view/LayoutInflater;

    .line 92
    invoke-static {p1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->getAccessibilityDelegate()Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/launcher3/LauncherAppWidgetHostView;->setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V

    .line 93
    sget p1, Lcom/android/launcher3/ba$h;->widget_internal_focus_bg:I

    invoke-virtual {p0, p1}, Lcom/android/launcher3/LauncherAppWidgetHostView;->setBackgroundResource(I)V

    .line 95
    sget-boolean p1, Lcom/android/launcher3/bf;->Jq:Z

    if-eqz p1, :cond_0

    .line 96
    sget-object p1, Lcom/android/launcher3/bf;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/LauncherAppWidgetHostView;->setExecutor(Ljava/util/concurrent/Executor;)V

    :cond_0
    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/LauncherAppWidgetHostView;)V
    .locals 0

    .line 47
    invoke-direct {p0}, Lcom/android/launcher3/LauncherAppWidgetHostView;->kL()V

    return-void
.end method

.method private ai(Z)V
    .locals 0

    .line 358
    invoke-virtual {p0, p1}, Lcom/android/launcher3/LauncherAppWidgetHostView;->setSelected(Z)V

    return-void
.end method

.method private b(Landroid/view/ViewGroup;)Z
    .locals 5

    .line 130
    instance-of v0, p1, Landroid/widget/AdapterView;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    const/4 v2, 0x0

    .line 133
    :goto_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 134
    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 135
    instance-of v4, v3, Landroid/view/ViewGroup;

    if-eqz v4, :cond_1

    .line 136
    check-cast v3, Landroid/view/ViewGroup;

    invoke-direct {p0, v3}, Lcom/android/launcher3/LauncherAppWidgetHostView;->b(Landroid/view/ViewGroup;)Z

    move-result v3

    if-eqz v3, :cond_1

    return v1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method private getAdvanceable()Landroid/widget/Advanceable;
    .locals 4

    .line 414
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherAppWidgetHostView;->getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 415
    iget v2, v0, Landroid/appwidget/AppWidgetProviderInfo;->autoAdvanceViewId:I

    const/4 v3, -0x1

    if-eq v2, v3, :cond_2

    iget-boolean v2, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->mIsAttachedToWindow:Z

    if-nez v2, :cond_0

    goto :goto_0

    .line 418
    :cond_0
    iget v0, v0, Landroid/appwidget/AppWidgetProviderInfo;->autoAdvanceViewId:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/LauncherAppWidgetHostView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 419
    instance-of v2, v0, Landroid/widget/Advanceable;

    if-eqz v2, :cond_1

    move-object v1, v0

    check-cast v1, Landroid/widget/Advanceable;

    :cond_1
    return-object v1

    :cond_2
    :goto_0
    return-object v1
.end method

.method private kI()V
    .locals 5

    .line 396
    invoke-direct {p0}, Lcom/android/launcher3/LauncherAppWidgetHostView;->getAdvanceable()Landroid/widget/Advanceable;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 399
    invoke-interface {v0}, Landroid/widget/Advanceable;->fyiWillBeAdvancedByHostKThx()V

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 402
    :goto_0
    sget-object v3, Lcom/android/launcher3/LauncherAppWidgetHostView;->BS:Landroid/util/SparseBooleanArray;

    invoke-virtual {p0}, Lcom/android/launcher3/LauncherAppWidgetHostView;->getAppWidgetId()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/util/SparseBooleanArray;->indexOfKey(I)I

    move-result v3

    if-ltz v3, :cond_1

    const/4 v1, 0x1

    :cond_1
    if-eq v0, v1, :cond_3

    if-eqz v0, :cond_2

    .line 405
    sget-object v0, Lcom/android/launcher3/LauncherAppWidgetHostView;->BS:Landroid/util/SparseBooleanArray;

    invoke-virtual {p0}, Lcom/android/launcher3/LauncherAppWidgetHostView;->getAppWidgetId()I

    move-result v1

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseBooleanArray;->put(IZ)V

    goto :goto_1

    .line 407
    :cond_2
    sget-object v0, Lcom/android/launcher3/LauncherAppWidgetHostView;->BS:Landroid/util/SparseBooleanArray;

    invoke-virtual {p0}, Lcom/android/launcher3/LauncherAppWidgetHostView;->getAppWidgetId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/util/SparseBooleanArray;->delete(I)V

    .line 409
    :goto_1
    invoke-direct {p0}, Lcom/android/launcher3/LauncherAppWidgetHostView;->kJ()V

    :cond_3
    return-void
.end method

.method private kJ()V
    .locals 3

    .line 423
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherAppWidgetHostView;->getHandler()Landroid/os/Handler;

    move-result-object v0

    .line 424
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherAppWidgetHostView;->getWindowVisibility()I

    move-result v1

    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    sget-object v1, Lcom/android/launcher3/LauncherAppWidgetHostView;->BS:Landroid/util/SparseBooleanArray;

    .line 425
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherAppWidgetHostView;->getAppWidgetId()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/util/SparseBooleanArray;->indexOfKey(I)I

    move-result v1

    if-ltz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 426
    :goto_0
    iget-boolean v2, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->BW:Z

    if-eq v1, v2, :cond_2

    .line 427
    iput-boolean v1, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->BW:Z

    .line 428
    iget-object v1, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->BX:Ljava/lang/Runnable;

    if-nez v1, :cond_1

    .line 429
    new-instance v1, Lcom/android/launcher3/LauncherAppWidgetHostView$2;

    invoke-direct {v1, p0}, Lcom/android/launcher3/LauncherAppWidgetHostView$2;-><init>(Lcom/android/launcher3/LauncherAppWidgetHostView;)V

    iput-object v1, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->BX:Ljava/lang/Runnable;

    .line 437
    :cond_1
    iget-object v1, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->BX:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 438
    invoke-direct {p0}, Lcom/android/launcher3/LauncherAppWidgetHostView;->kK()V

    :cond_2
    return-void
.end method

.method private kK()V
    .locals 6

    .line 443
    iget-boolean v0, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->BW:Z

    if-nez v0, :cond_0

    return-void

    .line 446
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x4e20

    .line 447
    rem-long v4, v0, v2

    sub-long/2addr v2, v4

    add-long/2addr v0, v2

    const-wide/16 v2, 0xfa

    sget-object v4, Lcom/android/launcher3/LauncherAppWidgetHostView;->BS:Landroid/util/SparseBooleanArray;

    .line 448
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherAppWidgetHostView;->getAppWidgetId()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/util/SparseBooleanArray;->indexOfKey(I)I

    move-result v4

    int-to-long v4, v4

    mul-long v4, v4, v2

    add-long/2addr v0, v4

    .line 449
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherAppWidgetHostView;->getHandler()Landroid/os/Handler;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 451
    iget-object v3, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->BX:Ljava/lang/Runnable;

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void
.end method

.method private kL()V
    .locals 1

    .line 456
    invoke-direct {p0}, Lcom/android/launcher3/LauncherAppWidgetHostView;->getAdvanceable()Landroid/widget/Advanceable;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 458
    invoke-interface {v0}, Landroid/widget/Advanceable;->advance()V

    .line 460
    :cond_0
    invoke-direct {p0}, Lcom/android/launcher3/LauncherAppWidgetHostView;->kK()V

    return-void
.end method


# virtual methods
.method public ab(I)Z
    .locals 1

    .line 147
    iget v0, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->BT:I

    if-eq v0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public cancelLongPress()V
    .locals 1

    .line 246
    invoke-super {p0}, Landroid/appwidget/AppWidgetHostView;->cancelLongPress()V

    .line 247
    iget-object v0, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->rw:Lcom/android/launcher3/h;

    invoke-virtual {v0}, Lcom/android/launcher3/h;->cancelLongPress()V

    return-void
.end method

.method public clearChildFocus(Landroid/view/View;)V
    .locals 0

    .line 347
    invoke-super {p0, p1}, Landroid/appwidget/AppWidgetHostView;->clearChildFocus(Landroid/view/View;)V

    const/4 p1, 0x0

    .line 348
    invoke-direct {p0, p1}, Lcom/android/launcher3/LauncherAppWidgetHostView;->ai(Z)V

    return-void
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2

    .line 277
    iget-boolean v0, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->BU:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0x6f

    if-ne v0, v1, :cond_0

    .line 278
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/4 p1, 0x0

    .line 279
    iput-boolean p1, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->BU:Z

    .line 280
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherAppWidgetHostView;->requestFocus()Z

    return v1

    .line 283
    :cond_0
    invoke-super {p0, p1}, Landroid/appwidget/AppWidgetHostView;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public dispatchUnhandledMove(Landroid/view/View;I)Z
    .locals 0

    .line 353
    iget-boolean p1, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->BU:Z

    return p1
.end method

.method public getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;
    .locals 2

    .line 252
    invoke-super {p0}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 253
    instance-of v1, v0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    if-eqz v1, :cond_0

    goto :goto_0

    .line 254
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Launcher widget must have LauncherAppWidgetProviderInfo"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    return-object v0
.end method

.method public getDescendantFocusability()I
    .locals 1

    .line 271
    iget-boolean v0, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->BU:Z

    if-eqz v0, :cond_0

    const/high16 v0, 0x20000

    goto :goto_0

    :cond_0
    const/high16 v0, 0x60000

    :goto_0
    return v0
.end method

.method protected getErrorView()Landroid/view/View;
    .locals 3

    .line 112
    iget-object v0, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->mInflater:Landroid/view/LayoutInflater;

    sget v1, Lcom/android/launcher3/ba$m;->appwidget_error:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public getScaleToFit()F
    .locals 1

    .line 470
    iget v0, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->BZ:F

    return v0
.end method

.method public getTranslationForCentering()Landroid/graphics/PointF;
    .locals 1

    .line 480
    iget-object v0, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->Ca:Landroid/graphics/PointF;

    return-object v0
.end method

.method public kF()V
    .locals 1

    .line 116
    iget-object v0, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    iput v0, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->BT:I

    return-void
.end method

.method public kG()V
    .locals 1

    .line 262
    iget-object v0, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->rw:Lcom/android/launcher3/h;

    invoke-virtual {v0}, Lcom/android/launcher3/h;->hP()Z

    move-result v0

    if-nez v0, :cond_0

    .line 265
    iget-object v0, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->rw:Lcom/android/launcher3/h;

    invoke-virtual {v0}, Lcom/android/launcher3/h;->cancelLongPress()V

    :cond_0
    return-void
.end method

.method public kH()V
    .locals 3

    .line 363
    new-instance v0, Landroid/widget/RemoteViews;

    invoke-virtual {p0}, Lcom/android/launcher3/LauncherAppWidgetHostView;->getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    invoke-virtual {p0, v0}, Lcom/android/launcher3/LauncherAppWidgetHostView;->updateAppWidget(Landroid/widget/RemoteViews;)V

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .line 227
    invoke-super {p0}, Landroid/appwidget/AppWidgetHostView;->onAttachedToWindow()V

    .line 228
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherAppWidgetHostView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->rz:F

    const/4 v0, 0x1

    .line 230
    iput-boolean v0, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->mIsAttachedToWindow:Z

    .line 231
    invoke-direct {p0}, Lcom/android/launcher3/LauncherAppWidgetHostView;->kI()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 236
    invoke-super {p0}, Landroid/appwidget/AppWidgetHostView;->onDetachedFromWindow()V

    const/4 v0, 0x0

    .line 240
    iput-boolean v0, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->mIsAttachedToWindow:Z

    .line 241
    invoke-direct {p0}, Lcom/android/launcher3/LauncherAppWidgetHostView;->kI()V

    return-void
.end method

.method protected onFocusChanged(ZILandroid/graphics/Rect;)V
    .locals 1

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    .line 330
    iput-boolean v0, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->BU:Z

    .line 331
    invoke-direct {p0, v0}, Lcom/android/launcher3/LauncherAppWidgetHostView;->ai(Z)V

    .line 333
    :cond_0
    invoke-super {p0, p1, p2, p3}, Landroid/appwidget/AppWidgetHostView;->onFocusChanged(ZILandroid/graphics/Rect;)V

    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .locals 1

    .line 384
    invoke-super {p0, p1}, Landroid/appwidget/AppWidgetHostView;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 385
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 157
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    .line 158
    iget-object v0, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->rw:Lcom/android/launcher3/h;

    invoke-virtual {v0}, Lcom/android/launcher3/h;->cancelLongPress()V

    .line 162
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->rw:Lcom/android/launcher3/h;

    invoke-virtual {v0}, Lcom/android/launcher3/h;->hP()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 163
    iget-object p1, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->rw:Lcom/android/launcher3/h;

    invoke-virtual {p1}, Lcom/android/launcher3/h;->cancelLongPress()V

    return v1

    .line 169
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->ry:Lcom/android/launcher3/bd;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/bd;->l(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 170
    iget-object p1, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->rw:Lcom/android/launcher3/h;

    invoke-virtual {p1}, Lcom/android/launcher3/h;->cancelLongPress()V

    return v1

    .line 174
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 193
    :pswitch_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v1, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->rz:F

    invoke-static {p0, v0, p1, v1}, Lcom/android/launcher3/bf;->pointInView(Landroid/view/View;FFF)Z

    move-result p1

    if-nez p1, :cond_5

    .line 194
    iget-object p1, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->rw:Lcom/android/launcher3/h;

    invoke-virtual {p1}, Lcom/android/launcher3/h;->cancelLongPress()V

    goto :goto_0

    .line 190
    :pswitch_1
    iget-object p1, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->rw:Lcom/android/launcher3/h;

    invoke-virtual {p1}, Lcom/android/launcher3/h;->cancelLongPress()V

    goto :goto_0

    .line 176
    :pswitch_2
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherAppWidgetHostView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object p1

    .line 178
    iget-boolean v0, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->BV:Z

    if-eqz v0, :cond_3

    .line 179
    invoke-virtual {p1, v1}, Lcom/android/launcher3/dragndrop/DragLayer;->requestDisallowInterceptTouchEvent(Z)V

    .line 181
    :cond_3
    iget-object v0, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->ry:Lcom/android/launcher3/bd;

    invoke-virtual {v0}, Lcom/android/launcher3/bd;->mv()Z

    move-result v0

    if-nez v0, :cond_4

    .line 182
    iget-object v0, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->rw:Lcom/android/launcher3/h;

    invoke-virtual {v0}, Lcom/android/launcher3/h;->hO()V

    .line 184
    :cond_4
    invoke-virtual {p1, p0}, Lcom/android/launcher3/dragndrop/DragLayer;->setTouchCompleteListener(Lcom/android/launcher3/dragndrop/DragLayer$a;)V

    :cond_5
    :goto_0
    const/4 p1, 0x0

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 288
    iget-boolean v0, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->BU:Z

    if-nez v0, :cond_0

    const/16 v0, 0x42

    if-ne p1, v0, :cond_0

    .line 289
    invoke-virtual {p2}, Landroid/view/KeyEvent;->startTracking()V

    const/4 p1, 0x1

    return p1

    .line 292
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/appwidget/AppWidgetHostView;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 4

    .line 297
    invoke-virtual {p2}, Landroid/view/KeyEvent;->isTracking()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 298
    iget-boolean v0, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->BU:Z

    if-nez v0, :cond_1

    const/16 v0, 0x42

    if-ne p1, v0, :cond_1

    const/4 v0, 0x1

    .line 299
    iput-boolean v0, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->BU:Z

    const/4 v1, 0x2

    .line 300
    invoke-virtual {p0, v1}, Lcom/android/launcher3/LauncherAppWidgetHostView;->getFocusables(I)Ljava/util/ArrayList;

    move-result-object v1

    .line 301
    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 302
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    packed-switch v2, :pswitch_data_0

    goto :goto_0

    .line 308
    :pswitch_0
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherAppWidgetHostView;->getTag()Ljava/lang/Object;

    move-result-object p1

    instance-of p1, p1, Lcom/android/launcher3/aa;

    if-eqz p1, :cond_0

    .line 309
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherAppWidgetHostView;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/aa;

    .line 310
    iget p2, p1, Lcom/android/launcher3/aa;->spanX:I

    if-ne p2, v0, :cond_0

    iget p1, p1, Lcom/android/launcher3/aa;->spanY:I

    if-ne p1, v0, :cond_0

    .line 311
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    .line 312
    iput-boolean v3, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->BU:Z

    return v0

    .line 305
    :pswitch_1
    iput-boolean v3, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->BU:Z

    goto :goto_1

    .line 319
    :cond_0
    :goto_0
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    return v0

    .line 324
    :cond_1
    :goto_1
    invoke-super {p0, p1, p2}, Landroid/appwidget/AppWidgetHostView;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 369
    :try_start_0
    invoke-super/range {p0 .. p5}, Landroid/appwidget/AppWidgetHostView;->onLayout(ZIIII)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 371
    :catch_0
    new-instance p1, Lcom/android/launcher3/LauncherAppWidgetHostView$1;

    invoke-direct {p1, p0}, Lcom/android/launcher3/LauncherAppWidgetHostView$1;-><init>(Lcom/android/launcher3/LauncherAppWidgetHostView;)V

    invoke-virtual {p0, p1}, Lcom/android/launcher3/LauncherAppWidgetHostView;->post(Ljava/lang/Runnable;)Z

    .line 379
    :goto_0
    invoke-direct {p0, p0}, Lcom/android/launcher3/LauncherAppWidgetHostView;->b(Landroid/view/ViewGroup;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->BV:Z

    return-void
.end method

.method public onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 102
    iget-boolean v0, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->BV:Z

    if-eqz v0, :cond_0

    .line 103
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherAppWidgetHostView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v0

    const/4 v1, 0x0

    .line 104
    invoke-virtual {v0, v1}, Lcom/android/launcher3/dragndrop/DragLayer;->requestDisallowInterceptTouchEvent(Z)V

    .line 106
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->performLongClick()Z

    const/4 p1, 0x1

    return p1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 209
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 215
    :pswitch_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v1, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->rz:F

    invoke-static {p0, v0, p1, v1}, Lcom/android/launcher3/bf;->pointInView(Landroid/view/View;FFF)Z

    move-result p1

    if-nez p1, :cond_0

    .line 216
    iget-object p1, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->rw:Lcom/android/launcher3/h;

    invoke-virtual {p1}, Lcom/android/launcher3/h;->cancelLongPress()V

    goto :goto_0

    .line 212
    :pswitch_1
    iget-object p1, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->rw:Lcom/android/launcher3/h;

    invoke-virtual {p1}, Lcom/android/launcher3/h;->cancelLongPress()V

    :cond_0
    :goto_0
    const/4 p1, 0x0

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 0

    .line 390
    invoke-super {p0, p1}, Landroid/appwidget/AppWidgetHostView;->onWindowVisibilityChanged(I)V

    .line 391
    invoke-direct {p0}, Lcom/android/launcher3/LauncherAppWidgetHostView;->kJ()V

    return-void
.end method

.method public requestChildFocus(Landroid/view/View;Landroid/view/View;)V
    .locals 1

    .line 338
    invoke-super {p0, p1, p2}, Landroid/appwidget/AppWidgetHostView;->requestChildFocus(Landroid/view/View;Landroid/view/View;)V

    .line 339
    iget-boolean p1, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->BU:Z

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-direct {p0, p1}, Lcom/android/launcher3/LauncherAppWidgetHostView;->ai(Z)V

    if-eqz p2, :cond_1

    .line 341
    invoke-virtual {p2, v0}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    :cond_1
    return-void
.end method

.method public setScaleToFit(F)V
    .locals 0

    .line 464
    iput p1, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->BZ:F

    .line 465
    invoke-virtual {p0, p1}, Lcom/android/launcher3/LauncherAppWidgetHostView;->setScaleX(F)V

    .line 466
    invoke-virtual {p0, p1}, Lcom/android/launcher3/LauncherAppWidgetHostView;->setScaleY(F)V

    return-void
.end method

.method public setTranslationForCentering(FF)V
    .locals 1

    .line 474
    iget-object v0, p0, Lcom/android/launcher3/LauncherAppWidgetHostView;->Ca:Landroid/graphics/PointF;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/PointF;->set(FF)V

    .line 475
    invoke-virtual {p0, p1}, Lcom/android/launcher3/LauncherAppWidgetHostView;->setTranslationX(F)V

    .line 476
    invoke-virtual {p0, p2}, Lcom/android/launcher3/LauncherAppWidgetHostView;->setTranslationY(F)V

    return-void
.end method

.method public updateAppWidget(Landroid/widget/RemoteViews;)V
    .locals 0

    .line 122
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherAppWidgetHostView;->kF()V

    .line 123
    invoke-super {p0, p1}, Landroid/appwidget/AppWidgetHostView;->updateAppWidget(Landroid/widget/RemoteViews;)V

    .line 126
    invoke-direct {p0}, Lcom/android/launcher3/LauncherAppWidgetHostView;->kI()V

    return-void
.end method
