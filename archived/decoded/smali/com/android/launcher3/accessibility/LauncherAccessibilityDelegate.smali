.class public Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;
.super Landroid/view/View$AccessibilityDelegate;
.source "LauncherAccessibilityDelegate.java"

# interfaces
.implements Lcom/android/launcher3/dragndrop/b$a;


# annotations
.annotation build Landroid/annotation/TargetApi;
    value = 0x15
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$a;,
        Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$DragType;
    }
.end annotation


# static fields
.field protected static final INFO:I

.field protected static final MOVE:I

.field protected static final Nh:I

.field protected static final Ni:I

.field protected static final Nj:I

.field protected static final Nk:I

.field public static final Nl:I

.field protected static final REMOVE:I

.field private static final TAG:Ljava/lang/String; = "LauncherAccessibilityDelegate"


# instance fields
.field protected final Nm:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;",
            ">;"
        }
    .end annotation
.end field

.field private Nn:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$a;

.field final pD:Lcom/android/launcher3/Launcher;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 51
    sget v0, Lcom/android/launcher3/ba$j;->action_remove:I

    sput v0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->REMOVE:I

    .line 52
    sget v0, Lcom/android/launcher3/ba$j;->action_info:I

    sput v0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->INFO:I

    .line 53
    sget v0, Lcom/android/launcher3/ba$j;->action_uninstall:I

    sput v0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nh:I

    .line 54
    sget v0, Lcom/android/launcher3/ba$j;->action_add_to_workspace:I

    sput v0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Ni:I

    .line 55
    sget v0, Lcom/android/launcher3/ba$j;->action_move:I

    sput v0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->MOVE:I

    .line 56
    sget v0, Lcom/android/launcher3/ba$j;->action_move_to_workspace:I

    sput v0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nj:I

    .line 57
    sget v0, Lcom/android/launcher3/ba$j;->action_resize:I

    sput v0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nk:I

    .line 58
    sget v0, Lcom/android/launcher3/ba$j;->action_deep_shortcuts:I

    sput v0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nl:I

    return-void
.end method

.method public constructor <init>(Lcom/android/launcher3/Launcher;)V
    .locals 5

    .line 77
    invoke-direct {p0}, Landroid/view/View$AccessibilityDelegate;-><init>()V

    .line 72
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nm:Landroid/util/SparseArray;

    const/4 v0, 0x0

    .line 75
    iput-object v0, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nn:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$a;

    .line 78
    iput-object p1, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->pD:Lcom/android/launcher3/Launcher;

    .line 80
    iget-object v0, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nm:Landroid/util/SparseArray;

    sget v1, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->REMOVE:I

    new-instance v2, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    sget v3, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->REMOVE:I

    sget v4, Lcom/android/launcher3/ba$q;->remove_drop_target_label:I

    .line 81
    invoke-virtual {p1, v4}, Lcom/android/launcher3/Launcher;->getText(I)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    .line 80
    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 82
    iget-object v0, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nm:Landroid/util/SparseArray;

    sget v1, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->INFO:I

    new-instance v2, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    sget v3, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->INFO:I

    sget v4, Lcom/android/launcher3/ba$q;->app_info_drop_target_label:I

    .line 83
    invoke-virtual {p1, v4}, Lcom/android/launcher3/Launcher;->getText(I)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    .line 82
    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 84
    iget-object v0, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nm:Landroid/util/SparseArray;

    sget v1, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nh:I

    new-instance v2, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    sget v3, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nh:I

    sget v4, Lcom/android/launcher3/ba$q;->uninstall_drop_target_label:I

    .line 85
    invoke-virtual {p1, v4}, Lcom/android/launcher3/Launcher;->getText(I)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    .line 84
    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 86
    iget-object v0, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nm:Landroid/util/SparseArray;

    sget v1, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Ni:I

    new-instance v2, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    sget v3, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Ni:I

    sget v4, Lcom/android/launcher3/ba$q;->action_add_to_workspace:I

    .line 87
    invoke-virtual {p1, v4}, Lcom/android/launcher3/Launcher;->getText(I)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    .line 86
    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 88
    iget-object v0, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nm:Landroid/util/SparseArray;

    sget v1, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->MOVE:I

    new-instance v2, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    sget v3, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->MOVE:I

    sget v4, Lcom/android/launcher3/ba$q;->action_move:I

    .line 89
    invoke-virtual {p1, v4}, Lcom/android/launcher3/Launcher;->getText(I)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    .line 88
    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 90
    iget-object v0, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nm:Landroid/util/SparseArray;

    sget v1, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nj:I

    new-instance v2, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    sget v3, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nj:I

    sget v4, Lcom/android/launcher3/ba$q;->action_move_to_workspace:I

    .line 91
    invoke-virtual {p1, v4}, Lcom/android/launcher3/Launcher;->getText(I)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    .line 90
    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 92
    iget-object v0, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nm:Landroid/util/SparseArray;

    sget v1, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nk:I

    new-instance v2, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    sget v3, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nk:I

    sget v4, Lcom/android/launcher3/ba$q;->action_resize:I

    .line 93
    invoke-virtual {p1, v4}, Lcom/android/launcher3/Launcher;->getText(I)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    .line 92
    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 94
    iget-object v0, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nm:Landroid/util/SparseArray;

    sget v1, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nl:I

    new-instance v2, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    sget v3, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nl:I

    sget v4, Lcom/android/launcher3/ba$q;->action_deep_shortcut:I

    .line 95
    invoke-virtual {p1, v4}, Lcom/android/launcher3/Launcher;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-direct {v2, v3, p1}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    .line 94
    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method private a(Landroid/view/View;Lcom/android/launcher3/af;)Ljava/util/ArrayList;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Lcom/android/launcher3/af;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 242
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 244
    move-object v1, p1

    check-cast v1, Lcom/android/launcher3/LauncherAppWidgetHostView;

    invoke-virtual {v1}, Lcom/android/launcher3/LauncherAppWidgetHostView;->getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v1

    if-nez v1, :cond_0

    return-object v0

    .line 249
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/CellLayout;

    .line 250
    iget v2, v1, Landroid/appwidget/AppWidgetProviderInfo;->resizeMode:I

    const/4 v3, 0x1

    and-int/2addr v2, v3

    if-eqz v2, :cond_3

    .line 251
    iget v2, p2, Lcom/android/launcher3/af;->tN:I

    iget v4, p2, Lcom/android/launcher3/af;->spanX:I

    add-int/2addr v2, v4

    iget v4, p2, Lcom/android/launcher3/af;->tO:I

    iget v5, p2, Lcom/android/launcher3/af;->spanY:I

    invoke-virtual {p1, v2, v4, v3, v5}, Lcom/android/launcher3/CellLayout;->b(IIII)Z

    move-result v2

    if-nez v2, :cond_1

    iget v2, p2, Lcom/android/launcher3/af;->tN:I

    sub-int/2addr v2, v3

    iget v4, p2, Lcom/android/launcher3/af;->tO:I

    iget v5, p2, Lcom/android/launcher3/af;->spanY:I

    .line 252
    invoke-virtual {p1, v2, v4, v3, v5}, Lcom/android/launcher3/CellLayout;->b(IIII)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 253
    :cond_1
    sget v2, Lcom/android/launcher3/ba$q;->action_increase_width:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 256
    :cond_2
    iget v2, p2, Lcom/android/launcher3/af;->spanX:I

    iget v4, p2, Lcom/android/launcher3/af;->zf:I

    if-le v2, v4, :cond_3

    iget v2, p2, Lcom/android/launcher3/af;->spanX:I

    if-le v2, v3, :cond_3

    .line 257
    sget v2, Lcom/android/launcher3/ba$q;->action_decrease_width:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 261
    :cond_3
    iget v1, v1, Landroid/appwidget/AppWidgetProviderInfo;->resizeMode:I

    and-int/lit8 v1, v1, 0x2

    if-eqz v1, :cond_6

    .line 262
    iget v1, p2, Lcom/android/launcher3/af;->tN:I

    iget v2, p2, Lcom/android/launcher3/af;->tO:I

    iget v4, p2, Lcom/android/launcher3/af;->spanY:I

    add-int/2addr v2, v4

    iget v4, p2, Lcom/android/launcher3/af;->spanX:I

    invoke-virtual {p1, v1, v2, v4, v3}, Lcom/android/launcher3/CellLayout;->b(IIII)Z

    move-result v1

    if-nez v1, :cond_4

    iget v1, p2, Lcom/android/launcher3/af;->tN:I

    iget v2, p2, Lcom/android/launcher3/af;->tO:I

    sub-int/2addr v2, v3

    iget v4, p2, Lcom/android/launcher3/af;->spanX:I

    .line 263
    invoke-virtual {p1, v1, v2, v4, v3}, Lcom/android/launcher3/CellLayout;->b(IIII)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 264
    :cond_4
    sget p1, Lcom/android/launcher3/ba$q;->action_increase_height:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 267
    :cond_5
    iget p1, p2, Lcom/android/launcher3/af;->spanY:I

    iget v1, p2, Lcom/android/launcher3/af;->zg:I

    if-le p1, v1, :cond_6

    iget p1, p2, Lcom/android/launcher3/af;->spanY:I

    if-le p1, v3, :cond_6

    .line 268
    sget p1, Lcom/android/launcher3/ba$q;->action_decrease_height:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_6
    return-object v0
.end method


# virtual methods
.method protected a(Lcom/android/launcher3/aa;[I)J
    .locals 8

    .line 407
    iget-object v0, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v0

    .line 408
    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->getScreenOrder()Ljava/util/ArrayList;

    move-result-object v1

    .line 412
    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->getCurrentPage()I

    move-result v2

    .line 413
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    .line 414
    invoke-virtual {v0, v2}, Lcom/android/launcher3/Workspace;->ah(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/CellLayout;

    .line 416
    iget v5, p1, Lcom/android/launcher3/aa;->spanX:I

    iget v6, p1, Lcom/android/launcher3/aa;->spanY:I

    invoke-virtual {v2, p2, v5, v6}, Lcom/android/launcher3/CellLayout;->a([III)Z

    move-result v2

    .line 417
    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->ni()Z

    move-result v5

    :goto_0
    if-nez v2, :cond_0

    .line 418
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v5, v6, :cond_0

    .line 419
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    .line 420
    invoke-virtual {v0, v5}, Lcom/android/launcher3/Workspace;->ah(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/CellLayout;

    .line 421
    iget v6, p1, Lcom/android/launcher3/aa;->spanX:I

    iget v7, p1, Lcom/android/launcher3/aa;->spanY:I

    invoke-virtual {v2, p2, v6, v7}, Lcom/android/launcher3/CellLayout;->a([III)Z

    move-result v2

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_0
    if-eqz v2, :cond_1

    return-wide v3

    .line 429
    :cond_1
    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->mO()Z

    .line 430
    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->mS()J

    move-result-wide v1

    .line 431
    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/Workspace;->u(J)Lcom/android/launcher3/CellLayout;

    move-result-object v0

    .line 432
    iget v3, p1, Lcom/android/launcher3/aa;->spanX:I

    iget p1, p1, Lcom/android/launcher3/aa;->spanY:I

    invoke-virtual {v0, p2, v3, p1}, Lcom/android/launcher3/CellLayout;->a([III)Z

    move-result p1

    if-nez p1, :cond_2

    const-string p1, "LauncherAccessibilityDelegate"

    const-string p2, "Not enough space on an empty screen"

    .line 435
    invoke-static {p1, p2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return-wide v1
.end method

.method a(ILandroid/view/View;Lcom/android/launcher3/af;)V
    .locals 10

    .line 275
    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/CellLayout$LayoutParams;

    .line 276
    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/CellLayout;

    .line 277
    invoke-virtual {v1, p2}, Lcom/android/launcher3/CellLayout;->c(Landroid/view/View;)V

    .line 279
    sget v2, Lcom/android/launcher3/ba$q;->action_increase_width:I

    const/4 v3, 0x1

    if-ne p1, v2, :cond_3

    .line 280
    invoke-virtual {p2}, Landroid/view/View;->getLayoutDirection()I

    move-result p1

    if-ne p1, v3, :cond_0

    iget p1, p3, Lcom/android/launcher3/af;->tN:I

    sub-int/2addr p1, v3

    iget v2, p3, Lcom/android/launcher3/af;->tO:I

    iget v4, p3, Lcom/android/launcher3/af;->spanY:I

    .line 281
    invoke-virtual {v1, p1, v2, v3, v4}, Lcom/android/launcher3/CellLayout;->b(IIII)Z

    move-result p1

    if-nez p1, :cond_1

    :cond_0
    iget p1, p3, Lcom/android/launcher3/af;->tN:I

    iget v2, p3, Lcom/android/launcher3/af;->spanX:I

    add-int/2addr p1, v2

    iget v2, p3, Lcom/android/launcher3/af;->tO:I

    iget v4, p3, Lcom/android/launcher3/af;->spanY:I

    .line 282
    invoke-virtual {v1, p1, v2, v3, v4}, Lcom/android/launcher3/CellLayout;->b(IIII)Z

    move-result p1

    if-nez p1, :cond_2

    .line 283
    :cond_1
    iget p1, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    sub-int/2addr p1, v3

    iput p1, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    .line 284
    iget p1, p3, Lcom/android/launcher3/af;->tN:I

    sub-int/2addr p1, v3

    iput p1, p3, Lcom/android/launcher3/af;->tN:I

    .line 286
    :cond_2
    iget p1, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tS:I

    add-int/2addr p1, v3

    iput p1, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tS:I

    .line 287
    iget p1, p3, Lcom/android/launcher3/af;->spanX:I

    add-int/2addr p1, v3

    iput p1, p3, Lcom/android/launcher3/af;->spanX:I

    goto :goto_0

    .line 288
    :cond_3
    sget v2, Lcom/android/launcher3/ba$q;->action_decrease_width:I

    if-ne p1, v2, :cond_4

    .line 289
    iget p1, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tS:I

    sub-int/2addr p1, v3

    iput p1, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tS:I

    .line 290
    iget p1, p3, Lcom/android/launcher3/af;->spanX:I

    sub-int/2addr p1, v3

    iput p1, p3, Lcom/android/launcher3/af;->spanX:I

    goto :goto_0

    .line 291
    :cond_4
    sget v2, Lcom/android/launcher3/ba$q;->action_increase_height:I

    if-ne p1, v2, :cond_6

    .line 292
    iget p1, p3, Lcom/android/launcher3/af;->tN:I

    iget v2, p3, Lcom/android/launcher3/af;->tO:I

    iget v4, p3, Lcom/android/launcher3/af;->spanY:I

    add-int/2addr v2, v4

    iget v4, p3, Lcom/android/launcher3/af;->spanX:I

    invoke-virtual {v1, p1, v2, v4, v3}, Lcom/android/launcher3/CellLayout;->b(IIII)Z

    move-result p1

    if-nez p1, :cond_5

    .line 293
    iget p1, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    sub-int/2addr p1, v3

    iput p1, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    .line 294
    iget p1, p3, Lcom/android/launcher3/af;->tO:I

    sub-int/2addr p1, v3

    iput p1, p3, Lcom/android/launcher3/af;->tO:I

    .line 296
    :cond_5
    iget p1, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tT:I

    add-int/2addr p1, v3

    iput p1, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tT:I

    .line 297
    iget p1, p3, Lcom/android/launcher3/af;->spanY:I

    add-int/2addr p1, v3

    iput p1, p3, Lcom/android/launcher3/af;->spanY:I

    goto :goto_0

    .line 298
    :cond_6
    sget v2, Lcom/android/launcher3/ba$q;->action_decrease_height:I

    if-ne p1, v2, :cond_7

    .line 299
    iget p1, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tT:I

    sub-int/2addr p1, v3

    iput p1, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tT:I

    .line 300
    iget p1, p3, Lcom/android/launcher3/af;->spanY:I

    sub-int/2addr p1, v3

    iput p1, p3, Lcom/android/launcher3/af;->spanY:I

    .line 303
    :cond_7
    :goto_0
    invoke-virtual {v1, p2}, Lcom/android/launcher3/CellLayout;->b(Landroid/view/View;)V

    .line 304
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    .line 305
    iget-object v0, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->pD:Lcom/android/launcher3/Launcher;

    iget v1, p3, Lcom/android/launcher3/af;->spanX:I

    iget v2, p3, Lcom/android/launcher3/af;->spanY:I

    invoke-static {v0, v1, v2, p1}, Lcom/android/launcher3/AppWidgetResizeFrame;->a(Landroid/content/Context;IILandroid/graphics/Rect;)Landroid/graphics/Rect;

    .line 306
    move-object v4, p2

    check-cast v4, Lcom/android/launcher3/LauncherAppWidgetHostView;

    const/4 v5, 0x0

    iget v6, p1, Landroid/graphics/Rect;->left:I

    iget v7, p1, Landroid/graphics/Rect;->top:I

    iget v8, p1, Landroid/graphics/Rect;->right:I

    iget v9, p1, Landroid/graphics/Rect;->bottom:I

    invoke-virtual/range {v4 .. v9}, Lcom/android/launcher3/LauncherAppWidgetHostView;->updateAppWidgetSize(Landroid/os/Bundle;IIII)V

    .line 308
    invoke-virtual {p2}, Landroid/view/View;->requestLayout()V

    .line 309
    iget-object p1, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jz()Lcom/android/launcher3/model/j;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/android/launcher3/model/j;->m(Lcom/android/launcher3/aa;)V

    .line 310
    iget-object p1, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->pD:Lcom/android/launcher3/Launcher;

    sget p2, Lcom/android/launcher3/ba$q;->widget_resized:I

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    iget v2, p3, Lcom/android/launcher3/af;->spanX:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    iget p3, p3, Lcom/android/launcher3/af;->spanY:I

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    aput-object p3, v0, v3

    invoke-virtual {p1, p2, v0}, Lcom/android/launcher3/Launcher;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->aD(Ljava/lang/String;)V

    return-void
.end method

.method public a(Landroid/view/View;Landroid/graphics/Rect;Ljava/lang/String;)V
    .locals 4

    .line 337
    invoke-virtual {p0}, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->nK()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x2

    .line 339
    new-array v1, v0, [I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez p2, :cond_1

    .line 341
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p2

    div-int/2addr p2, v0

    aput p2, v1, v3

    .line 342
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p2

    div-int/2addr p2, v0

    aput p2, v1, v2

    goto :goto_0

    .line 344
    :cond_1
    invoke-virtual {p2}, Landroid/graphics/Rect;->centerX()I

    move-result v0

    aput v0, v1, v3

    .line 345
    invoke-virtual {p2}, Landroid/graphics/Rect;->centerY()I

    move-result p2

    aput p2, v1, v2

    .line 348
    :goto_0
    iget-object p2, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p2}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object p2

    invoke-virtual {p2, p1, v1}, Lcom/android/launcher3/dragndrop/DragLayer;->b(Landroid/view/View;[I)F

    .line 349
    iget-object p1, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jC()Lcom/android/launcher3/dragndrop/b;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/android/launcher3/dragndrop/b;->c([I)V

    .line 351
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 352
    invoke-virtual {p0, p3}, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->aD(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public a(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;Z)V
    .locals 5

    .line 105
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lcom/android/launcher3/aa;

    if-nez v0, :cond_0

    return-void

    .line 106
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/aa;

    if-nez p3, :cond_1

    .line 110
    invoke-static {v0}, Lcom/android/launcher3/shortcuts/a;->s(Lcom/android/launcher3/aa;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 111
    iget-object v1, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nm:Landroid/util/SparseArray;

    sget v2, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nl:I

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p2, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 114
    :cond_1
    invoke-static {v0}, Lcom/android/launcher3/DeleteDropTarget;->b(Lcom/android/launcher3/aa;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 115
    iget-object v1, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nm:Landroid/util/SparseArray;

    sget v2, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->REMOVE:I

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p2, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 117
    :cond_2
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/android/launcher3/UninstallDropTarget;->a(Landroid/content/Context;Lcom/android/launcher3/aa;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 118
    iget-object v1, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nm:Landroid/util/SparseArray;

    sget v2, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nh:I

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p2, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 120
    :cond_3
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/android/launcher3/InfoDropTarget;->a(Landroid/content/Context;Lcom/android/launcher3/aa;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 121
    iget-object v1, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nm:Landroid/util/SparseArray;

    sget v2, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->INFO:I

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p2, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    :cond_4
    if-nez p3, :cond_7

    .line 125
    instance-of p3, v0, Lcom/android/launcher3/bb;

    if-nez p3, :cond_5

    instance-of p3, v0, Lcom/android/launcher3/af;

    if-nez p3, :cond_5

    instance-of p3, v0, Lcom/android/launcher3/q;

    if-eqz p3, :cond_7

    .line 128
    :cond_5
    iget-object p3, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nm:Landroid/util/SparseArray;

    sget v1, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->MOVE:I

    invoke-virtual {p3, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p2, p3}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 130
    iget-wide v1, v0, Lcom/android/launcher3/aa;->tH:J

    const-wide/16 v3, 0x0

    cmp-long p3, v1, v3

    if-ltz p3, :cond_6

    .line 131
    iget-object p1, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nm:Landroid/util/SparseArray;

    sget p3, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nj:I

    invoke-virtual {p1, p3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p2, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    goto :goto_0

    .line 132
    :cond_6
    instance-of p3, v0, Lcom/android/launcher3/af;

    if-eqz p3, :cond_7

    .line 133
    move-object p3, v0

    check-cast p3, Lcom/android/launcher3/af;

    invoke-direct {p0, p1, p3}, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->a(Landroid/view/View;Lcom/android/launcher3/af;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_7

    .line 134
    iget-object p1, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nm:Landroid/util/SparseArray;

    sget p3, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nk:I

    invoke-virtual {p1, p3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p2, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 139
    :cond_7
    :goto_0
    instance-of p1, v0, Lcom/android/launcher3/e;

    if-nez p1, :cond_8

    instance-of p1, v0, Lcom/android/launcher3/av;

    if-eqz p1, :cond_9

    .line 140
    :cond_8
    iget-object p1, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nm:Landroid/util/SparseArray;

    sget p3, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Ni:I

    invoke-virtual {p1, p3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p2, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    :cond_9
    return-void
.end method

.method public a(Lcom/android/launcher3/m$a;Lcom/android/launcher3/dragndrop/d;)V
    .locals 0

    return-void
.end method

.method public a(Landroid/view/View;Lcom/android/launcher3/aa;I)Z
    .locals 12

    .line 154
    sget v0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->REMOVE:I

    const/4 v1, 0x1

    if-ne p3, v0, :cond_0

    .line 155
    iget-object p3, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {p3, p2, p1}, Lcom/android/launcher3/DeleteDropTarget;->a(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/aa;Landroid/view/View;)V

    return v1

    .line 157
    :cond_0
    sget v0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->INFO:I

    if-ne p3, v0, :cond_1

    .line 158
    iget-object p1, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->pD:Lcom/android/launcher3/Launcher;

    const/4 p3, 0x0

    invoke-static {p2, p1, p3}, Lcom/android/launcher3/InfoDropTarget;->a(Lcom/android/launcher3/aa;Lcom/android/launcher3/Launcher;Lcom/android/launcher3/UninstallDropTarget$a;)Z

    return v1

    .line 160
    :cond_1
    sget v0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nh:I

    if-ne p3, v0, :cond_2

    .line 161
    iget-object p1, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {p1, p2}, Lcom/android/launcher3/UninstallDropTarget;->a(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/aa;)Z

    move-result p1

    return p1

    .line 162
    :cond_2
    sget v0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->MOVE:I

    const/4 v2, 0x0

    if-ne p3, v0, :cond_3

    .line 163
    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->c(Landroid/view/View;Lcom/android/launcher3/aa;)V

    goto/16 :goto_2

    .line 164
    :cond_3
    sget v0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Ni:I

    const/4 v3, 0x2

    if-ne p3, v0, :cond_4

    .line 165
    new-array v9, v3, [I

    .line 166
    invoke-virtual {p0, p2, v9}, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->a(Lcom/android/launcher3/aa;[I)J

    move-result-wide v7

    .line 167
    iget-object p1, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->pD:Lcom/android/launcher3/Launcher;

    new-instance p3, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$1;

    move-object v4, p3

    move-object v5, p0

    move-object v6, p2

    invoke-direct/range {v4 .. v9}, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$1;-><init>(Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;Lcom/android/launcher3/aa;J[I)V

    invoke-virtual {p1, v1, p3}, Lcom/android/launcher3/Launcher;->a(ZLjava/lang/Runnable;)Z

    return v1

    .line 191
    :cond_4
    sget v0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nj:I

    if-ne p3, v0, :cond_5

    .line 192
    iget-object p1, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {p1}, Lcom/android/launcher3/folder/Folder;->g(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/folder/Folder;

    move-result-object p1

    .line 193
    invoke-virtual {p1, v1}, Lcom/android/launcher3/folder/Folder;->close(Z)V

    .line 194
    move-object v5, p2

    check-cast v5, Lcom/android/launcher3/bb;

    .line 195
    invoke-virtual {p1}, Lcom/android/launcher3/folder/Folder;->getInfo()Lcom/android/launcher3/q;

    move-result-object p1

    invoke-virtual {p1, v5, v2}, Lcom/android/launcher3/q;->c(Lcom/android/launcher3/bb;Z)V

    .line 197
    new-array p1, v3, [I

    .line 198
    invoke-virtual {p0, p2, p1}, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->a(Lcom/android/launcher3/aa;[I)J

    move-result-wide v8

    .line 199
    iget-object p3, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p3}, Lcom/android/launcher3/Launcher;->jz()Lcom/android/launcher3/model/j;

    move-result-object v4

    const-wide/16 v6, -0x64

    aget v10, p1, v2

    aget v11, p1, v1

    invoke-virtual/range {v4 .. v11}, Lcom/android/launcher3/model/j;->c(Lcom/android/launcher3/aa;JJII)V

    .line 205
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance p3, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$2;

    invoke-direct {p3, p0, p2}, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$2;-><init>(Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;Lcom/android/launcher3/aa;)V

    invoke-virtual {p1, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_2

    .line 215
    :cond_5
    sget v0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nk:I

    if-ne p3, v0, :cond_7

    .line 216
    check-cast p2, Lcom/android/launcher3/af;

    .line 217
    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->a(Landroid/view/View;Lcom/android/launcher3/af;)Ljava/util/ArrayList;

    move-result-object p3

    .line 218
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/CharSequence;

    .line 219
    :goto_0
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_6

    .line 220
    iget-object v3, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/android/launcher3/Launcher;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    aput-object v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 223
    :cond_6
    new-instance v2, Landroid/app/AlertDialog$Builder;

    iget-object v3, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->pD:Lcom/android/launcher3/Launcher;

    invoke-direct {v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget v3, Lcom/android/launcher3/ba$q;->action_resize:I

    .line 224
    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$3;

    invoke-direct {v3, p0, p3, p1, p2}, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$3;-><init>(Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;Ljava/util/ArrayList;Landroid/view/View;Lcom/android/launcher3/af;)V

    .line 225
    invoke-virtual {v2, v0, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 233
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return v1

    .line 235
    :cond_7
    sget p2, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nl:I

    if-ne p3, p2, :cond_9

    .line 236
    check-cast p1, Lcom/android/launcher3/BubbleTextView;

    invoke-static {p1}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->e(Lcom/android/launcher3/BubbleTextView;)Lcom/android/launcher3/popup/PopupContainerWithArrow;

    move-result-object p1

    if-eqz p1, :cond_8

    goto :goto_1

    :cond_8
    const/4 v1, 0x0

    :goto_1
    return v1

    :cond_9
    :goto_2
    return v2
.end method

.method aD(Ljava/lang/String;)V
    .locals 1

    .line 318
    iget-object v0, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/launcher3/dragndrop/DragLayer;->announceForAccessibility(Ljava/lang/CharSequence;)V

    return-void
.end method

.method aH(I)V
    .locals 1

    .line 314
    iget-object v0, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->aD(Ljava/lang/String;)V

    return-void
.end method

.method public c(Landroid/view/View;Lcom/android/launcher3/aa;)V
    .locals 3

    .line 357
    new-instance v0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$a;

    invoke-direct {v0}, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$a;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nn:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$a;

    .line 358
    iget-object v0, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nn:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$a;

    iput-object p2, v0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$a;->Nu:Lcom/android/launcher3/aa;

    .line 359
    iget-object v0, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nn:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$a;

    iput-object p1, v0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$a;->Nv:Landroid/view/View;

    .line 360
    iget-object v0, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nn:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$a;

    sget-object v1, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$DragType;->ICON:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$DragType;

    iput-object v1, v0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$a;->Nt:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$DragType;

    .line 361
    instance-of v0, p2, Lcom/android/launcher3/q;

    if-eqz v0, :cond_0

    .line 362
    iget-object v0, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nn:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$a;

    sget-object v1, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$DragType;->FOLDER:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$DragType;

    iput-object v1, v0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$a;->Nt:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$DragType;

    goto :goto_0

    .line 363
    :cond_0
    instance-of v0, p2, Lcom/android/launcher3/af;

    if-eqz v0, :cond_1

    .line 364
    iget-object v0, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nn:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$a;

    sget-object v1, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$DragType;->WIDGET:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$DragType;

    iput-object v1, v0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$a;->Nt:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$DragType;

    .line 367
    :cond_1
    :goto_0
    new-instance v0, Lcom/android/launcher3/CellLayout$a;

    invoke-direct {v0, p1, p2}, Lcom/android/launcher3/CellLayout$a;-><init>(Landroid/view/View;Lcom/android/launcher3/aa;)V

    .line 369
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    .line 370
    iget-object v1, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Landroid/view/View;Landroid/graphics/Rect;)F

    .line 371
    iget-object v1, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->jC()Lcom/android/launcher3/dragndrop/b;

    move-result-object v1

    invoke-virtual {p2}, Landroid/graphics/Rect;->centerX()I

    move-result v2

    invoke-virtual {p2}, Landroid/graphics/Rect;->centerY()I

    move-result p2

    invoke-virtual {v1, v2, p2}, Lcom/android/launcher3/dragndrop/b;->E(II)V

    .line 373
    iget-object p2, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {p2}, Lcom/android/launcher3/folder/Folder;->g(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/folder/Folder;

    move-result-object p2

    const/4 v1, 0x1

    if-eqz p2, :cond_2

    .line 375
    invoke-virtual {p2}, Lcom/android/launcher3/folder/Folder;->getItemsInReadingOrder()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 376
    invoke-virtual {p2, v1}, Lcom/android/launcher3/folder/Folder;->close(Z)V

    const/4 p2, 0x0

    .line 381
    :cond_2
    iget-object p1, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jC()Lcom/android/launcher3/dragndrop/b;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/android/launcher3/dragndrop/b;->a(Lcom/android/launcher3/dragndrop/b$a;)V

    .line 383
    new-instance p1, Lcom/android/launcher3/dragndrop/d;

    invoke-direct {p1}, Lcom/android/launcher3/dragndrop/d;-><init>()V

    .line 384
    iput-boolean v1, p1, Lcom/android/launcher3/dragndrop/d;->VL:Z

    if-eqz p2, :cond_3

    .line 386
    iget-object v0, v0, Lcom/android/launcher3/CellLayout$a;->tF:Landroid/view/View;

    invoke-virtual {p2, v0, p1}, Lcom/android/launcher3/folder/Folder;->a(Landroid/view/View;Lcom/android/launcher3/dragndrop/d;)Z

    goto :goto_1

    .line 388
    :cond_3
    iget-object p2, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p2}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object p2

    invoke-virtual {p2, v0, p1}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/CellLayout$a;Lcom/android/launcher3/dragndrop/d;)V

    :goto_1
    return-void
.end method

.method public hk()V
    .locals 1

    .line 399
    iget-object v0, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jC()Lcom/android/launcher3/dragndrop/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/launcher3/dragndrop/b;->b(Lcom/android/launcher3/dragndrop/b$a;)V

    const/4 v0, 0x0

    .line 400
    iput-object v0, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nn:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$a;

    return-void
.end method

.method public nK()Z
    .locals 1

    .line 323
    iget-object v0, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nn:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$a;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public nL()Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$a;
    .locals 1

    .line 327
    iget-object v0, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nn:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$a;

    return-object v0
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .locals 1

    .line 100
    invoke-super {p0, p1, p2}, Landroid/view/View$AccessibilityDelegate;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;)V

    const/4 v0, 0x0

    .line 101
    invoke-virtual {p0, p1, p2, v0}, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->a(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;Z)V

    return-void
.end method

.method public performAccessibilityAction(Landroid/view/View;ILandroid/os/Bundle;)Z
    .locals 1

    .line 146
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lcom/android/launcher3/aa;

    if-eqz v0, :cond_0

    .line 147
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/aa;

    invoke-virtual {p0, p1, v0, p2}, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->a(Landroid/view/View;Lcom/android/launcher3/aa;I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 150
    :cond_0
    invoke-super {p0, p1, p2, p3}, Landroid/view/View$AccessibilityDelegate;->performAccessibilityAction(Landroid/view/View;ILandroid/os/Bundle;)Z

    move-result p1

    return p1
.end method
